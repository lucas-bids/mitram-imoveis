/**
 * Gera o SQL do catálogo dos portais. Não acessa o banco.
 *
 *   npx tsx scripts/build-portal-catalog.ts              # migration + setup-complete.sql
 *   npx tsx scripts/build-portal-catalog.ts --locations  # locations-NN.sql (etapa 2)
 *
 * Entradas: `supabase/catalog/*.json` (curadoria) e os catálogos oficiais em
 * `.claude/skills/<portal>/`. Um código que não existe na lista do portal, ou
 * uma característica em menos de 2 portais, aborta a geração.
 */

import { existsSync, readFileSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { generateSlug } from "../src/features/admin/properties/slug";
import { CNM_TIPOS } from "../src/features/feed/chavesnamao-limits";

type PropertyType = {
  slug: string;
  name: string;
  olx: string;
  usage: string;
  cnm: string;
  finalidade: "RE" | "CO";
  imovelweb: [string, string];
  seedId?: string;
};
type Feature = { name: string; scope: "unit" | "condo"; olx: string | null; cnm: string | null; imovelweb: string | null };
type CnmItems = { tipos_suportados: string[]; itens: Record<string, number[]> };
type Location = { id: string; nombre: string };
type Locations = { cidades: Location[]; bairrosPorCidade: Record<string, Location[]> };
type Municipality = { ibge: number; nome: string; uf: string };

const ROOT = process.cwd();
const CATALOG = join(ROOT, "supabase/catalog");
const SKILLS = join(ROOT, ".claude/skills");
const MIGRATION = join(ROOT, "supabase/migrations/20261207000000_portal_catalog.sql");
const SETUP = join(ROOT, "supabase/setup-complete.sql");

/** Cidades da migration (etapa 1). As demais entram por `--locations`. */
const LAUNCH_CITIES = [
  "Curitiba", "São José dos Pinhais", "Pinhais", "Colombo", "Araucária", "Campo Largo",
  "Almirante Tamandaré", "Fazenda Rio Grande", "Piraquara", "Campina Grande do Sul", "Quatro Barras",
];

/** Genéricas demais: só quem edita sabe se é do imóvel ou do condomínio. */
const LEGACY_FEATURE_SLUGS = ["piscina", "churrasqueira", "area-gourmet", "espaco-gourmet", "playground", "parquinho", "sauna", "lavanderia"];

/**
 * UUIDs do seed.sql. Num banco novo a migration roda antes do seed, que
 * referencia estes ids; sem reaproveitá-los, as chaves estrangeiras quebrariam.
 */
const SEED_FEATURES: Record<string, string> = {
  elevador: "cccc3333-cccc-3333-cccc-3333cccc3333",
  sacada: "cccc4444-cccc-4444-cccc-4444cccc4444",
  "area-de-servico": "cccc5555-cccc-5555-cccc-5555cccc5555",
  "portaria-24h": "cccc6666-cccc-6666-cccc-6666cccc6666",
};
const SEED_CURITIBA = "aaaa1111-aaaa-1111-aaaa-1111aaaa1111";
const SEED_NEIGHBORHOODS: Record<string, string> = {
  hauer: "bbbb1111-bbbb-1111-bbbb-1111bbbb1111",
  "santa-felicidade": "bbbb2222-bbbb-2222-bbbb-2222bbbb2222",
  guaira: "bbbb3333-bbbb-3333-bbbb-3333bbbb3333",
  bigorrilho: "bbbb4444-bbbb-4444-bbbb-4444bbbb4444",
  pilarzinho: "bbbb5555-bbbb-5555-bbbb-5555bbbb5555",
  abranches: "bbbb6666-bbbb-6666-bbbb-6666bbbb6666",
};
const CURITIBA_IBGE = 4106902;

/** As listas de itens do Chaves na Mão usam outro nome para dois tipos. */
const CNM_ITEM_TYPE: Record<string, string> = { "Barracão / Galpão": "Galpão / Depósito", Edifício: "Prédio" };

const CHUNK_BYTES = 400_000;

const json = <T>(path: string): T => JSON.parse(readFileSync(path, "utf8")) as T;
const q = (value: string | null | undefined) => (value == null ? "NULL" : `'${value.replace(/'/g, "''")}'`);
const arr = (values: string[]) => `ARRAY[${values.map(q).join(", ")}]::text[]`;
const id = (value: string | undefined) => (value ? `${q(value)}::uuid` : "gen_random_uuid()");

function fail(message: string): never {
  console.error(`ERRO: ${message}`);
  process.exit(1);
}

function olxCatalog() {
  const doc = readFileSync(join(SKILLS, "olx-zap-feed/references/detalhes-precos-caracteristicas.md"), "utf8");
  const list = (text: string | undefined) => (text ?? "").replace(/\s+/g, " ").split(",").map((item) => item.trim()).filter(Boolean);
  const residential = list(/\*\*Residential:\*\*([\s\S]*?)\n\n/.exec(doc)?.[1]).map((t) => `Residential / ${t}`);
  const commercial = list(/\*\*Commercial:\*\*([\s\S]*?)\n\n/.exec(doc)?.[1]).map((t) => `Commercial / ${t.replace(/\.$/, "")}`);
  const features = list(/```\n(Close to[\s\S]*?)```/.exec(doc)?.[1]);
  if (residential.length < 10 || commercial.length < 10 || features.length < 150) fail("não consegui ler as listas do OLX");
  return { types: new Set(residential.concat(commercial)), features: new Set(features) };
}

const olx = olxCatalog();
const cnm = {
  condo: json<CnmItems>(join(SKILLS, "chaves-na-mao-feed/data/areas-comuns.json")),
  unit: json<CnmItems>(join(SKILLS, "chaves-na-mao-feed/data/areas-privativas.json")),
};
const iwTypes = json<{ tipos: { id: string; nombre: string; subtipos: Location[] }[] }>(
  join(SKILLS, "imovelweb-feed/data/tipos-propriedade.json"),
).tipos;
const iwFeatures = json<{ porTipo: Record<string, { id: string; tipoDeCaracteristica: { tipo: string } }[]> }>(
  join(SKILLS, "imovelweb-feed/data/caracteristicas.json"),
).porTipo;
const types = json<PropertyType[]>(join(CATALOG, "property-types.json"));
const features = json<Feature[]>(join(CATALOG, "features.json"));

function typesSql(): string {
  const rows = types.map((type, index) => {
    if (!olx.types.has(type.olx)) fail(`tipo "${type.name}": "${type.olx}" não existe no OLX`);
    if (!CNM_TIPOS[type.finalidade].has(type.cnm)) fail(`tipo "${type.name}": "${type.cnm}" não existe no Chaves na Mão`);
    const iwType = iwTypes.find((item) => item.id === type.imovelweb[0]);
    const iwSubtype = iwType?.subtipos.find((item) => item.id === type.imovelweb[1]);
    if (!iwType || !iwSubtype) return fail(`tipo "${type.name}": ${type.imovelweb.join("/")} não existe no Imovelweb`);
    return `  (${[
      id(type.seedId), q(type.name), q(type.slug), index + 1, q(type.olx), q(type.usage), q(type.cnm), q(type.finalidade),
      iwType.id, q(iwType.nombre), iwSubtype.id, q(iwSubtype.nombre), "true",
    ].join(", ")})`;
  });
  return `INSERT INTO property_types (id, name, slug, sort_order, olx_property_type, olx_usage_type, cnm_tipo, cnm_finalidade,
  imovelweb_type_id, imovelweb_type_name, imovelweb_subtype_id, imovelweb_subtype_name, in_catalog)
VALUES
${rows.join(",\n")}
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name, sort_order = EXCLUDED.sort_order, active = true, in_catalog = true,
  olx_property_type = EXCLUDED.olx_property_type, olx_usage_type = EXCLUDED.olx_usage_type,
  cnm_tipo = EXCLUDED.cnm_tipo, cnm_finalidade = EXCLUDED.cnm_finalidade,
  imovelweb_type_id = EXCLUDED.imovelweb_type_id, imovelweb_type_name = EXCLUDED.imovelweb_type_name,
  imovelweb_subtype_id = EXCLUDED.imovelweb_subtype_id, imovelweb_subtype_name = EXCLUDED.imovelweb_subtype_name;`;
}

function featuresSql(): string {
  const seen = new Set<string>();
  const codes: string[] = [];
  const rows = features.map((feature) => {
    const slug = generateSlug(feature.name);
    if (seen.has(slug)) fail(`característica repetida: ${slug}`);
    if (LEGACY_FEATURE_SLUGS.includes(slug)) fail(`"${slug}" é genérica demais: diga se é do imóvel ou do condomínio`);
    seen.add(slug);

    if (feature.olx && !olx.features.has(feature.olx)) fail(`"${feature.name}": "${feature.olx}" não existe no OLX`);

    const list = cnm[feature.scope];
    const indexes = feature.cnm ? list.itens[feature.cnm] : [];
    if (!indexes) return fail(`"${feature.name}": "${feature.cnm}" não existe no Chaves na Mão (${feature.scope})`);
    const cnmAccepts = (tipo: string) => indexes.includes(list.tipos_suportados.indexOf(CNM_ITEM_TYPE[tipo] ?? tipo));

    const iwTypeIds = Object.keys(iwFeatures).filter((typeId) =>
      iwFeatures[typeId].some((item) => item.id === feature.imovelweb && item.tipoDeCaracteristica.tipo === "Checkbox"),
    );
    if (feature.imovelweb && iwTypeIds.length === 0) fail(`"${feature.name}": ${feature.imovelweb} não existe no Imovelweb`);
    iwTypeIds.forEach((typeId) => codes.push(`  (${q(slug)}, ${typeId}, ${q(feature.imovelweb)})`));

    if ([feature.olx, feature.cnm, feature.imovelweb].filter(Boolean).length < 2) fail(`"${feature.name}" está em menos de 2 portais`);

    // O OLX não publica lista por tipo: conta como aceito em todos.
    const typeSlugs = types
      .filter((type) => [!!feature.olx, cnmAccepts(type.cnm), iwTypeIds.includes(type.imovelweb[0])].filter(Boolean).length >= 2)
      .map((type) => type.slug);
    if (typeSlugs.length === 0) fail(`"${feature.name}" não serve para nenhum tipo`);
    const cnmTipos = Array.from(new Set(types.map((type) => type.cnm).filter(cnmAccepts)));

    return `  (${[
      id(SEED_FEATURES[slug]), q(feature.name), q(slug), q(feature.scope), q(feature.olx),
      q(feature.scope === "condo" ? feature.cnm : null), q(feature.scope === "unit" ? feature.cnm : null),
      arr(cnmTipos), arr(typeSlugs), "true",
    ].join(", ")})`;
  });

  return `INSERT INTO features (id, name, slug, scope, olx_code, cnm_area_comum, cnm_area_privativa, cnm_tipos, property_type_slugs, in_catalog)
VALUES
${rows.join(",\n")}
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name, scope = EXCLUDED.scope, active = true, in_catalog = true, olx_code = EXCLUDED.olx_code,
  cnm_area_comum = EXCLUDED.cnm_area_comum, cnm_area_privativa = EXCLUDED.cnm_area_privativa,
  cnm_tipos = EXCLUDED.cnm_tipos, property_type_slugs = EXCLUDED.property_type_slugs;

DELETE FROM feature_imovelweb_codes c USING features f WHERE f.id = c.feature_id AND f.in_catalog;

INSERT INTO feature_imovelweb_codes (feature_id, imovelweb_type_id, characteristic_id)
SELECT f.id, m.type_id, m.code
FROM (VALUES
${codes.join(",\n")}
) AS m(slug, type_id, code)
JOIN features f ON f.slug = m.slug
ON CONFLICT (feature_id, imovelweb_type_id) DO UPDATE SET characteristic_id = EXCLUDED.characteristic_id;`;
}

/** Um bloco de SQL por cidade. Linhas existentes casam pelo slug e mantêm o id. */
function citySql(city: Municipality, location: Location, neighborhoods: Location[]): string {
  const isCuritiba = city.ibge === CURITIBA_IBGE;
  const seen = new Set<string>();
  const rows: string[] = [];
  neighborhoods.forEach((item) => {
    const slug = generateSlug(item.nombre);
    if (!slug || seen.has(slug)) return;
    seen.add(slug);
    const seed = isCuritiba ? SEED_NEIGHBORHOODS[slug] : undefined;
    rows.push(`  (${seed ? id(seed) : "NULL::uuid"}, ${q(item.nombre.trim())}, ${q(slug)}, ${q(item.id)})`);
  });

  return `-- ${city.nome}/${city.uf}
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (${id(isCuritiba ? SEED_CURITIBA : undefined)}, ${q(city.nome)}, ${q(city.uf)}, ${q(generateSlug(city.nome))}, ${q(location.id)}, ${city.ibge}, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
${rows.join(",\n")}
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = ${city.ibge}
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;
`;
}

function locationBlocks(include: (city: Municipality) => boolean): string[] {
  const municipalities = json<Municipality[]>(join(CATALOG, "municipios-ibge.json"));
  const blocks: string[] = [];
  const unavailable: string[] = [];
  ["PR", "SC", "SP"].forEach((uf) => {
    const path = join(SKILLS, `imovelweb-feed/data/localidades-${uf.toLowerCase()}.json`);
    if (!existsSync(path)) return;
    const data = json<Locations>(path);
    const bySlug = new Map<string, Location[]>();
    data.cidades.forEach((item) => {
      const slug = generateSlug(item.nombre);
      bySlug.set(slug, (bySlug.get(slug) ?? []).concat(item));
    });
    municipalities.filter((city) => city.uf === uf && include(city)).forEach((city) => {
      const location = (bySlug.get(generateSlug(city.nome)) ?? []).find((item) => data.bairrosPorCidade[item.id]?.length);
      if (!location) unavailable.push(`${city.nome}/${uf}`);
      else blocks.push(citySql(city, location, data.bairrosPorCidade[location.id]));
    });
  });
  if (unavailable.length) console.warn(`${unavailable.length} cidade(s) sem bairros no catálogo: ${unavailable.join(", ")}`);
  return blocks;
}

function buildMigration() {
  const isLaunch = (city: Municipality) => city.uf === "PR" && LAUNCH_CITIES.includes(city.nome);
  const launch = locationBlocks(isLaunch);
  if (launch.length !== LAUNCH_CITIES.length) fail(`esperava ${LAUNCH_CITIES.length} cidades, achei ${launch.length}`);

  const body = `-- Catálogo dos portais: tipo, cidade, bairro e característica deixam de ser
-- texto livre e passam a ser escolhidos de listas que os portais aceitam.
--
-- GERADO por scripts/build-portal-catalog.ts. Não edite à mão: mude
-- supabase/catalog/ e rode o script. Idempotente.

${readFileSync(join(CATALOG, "schema.sql"), "utf8").trim()}

-- ---------------------------------------------------------------------------
-- 5. Tipos de imóvel
-- ---------------------------------------------------------------------------
${typesSql()}

-- ---------------------------------------------------------------------------
-- 6. Características
-- ---------------------------------------------------------------------------
${featuresSql()}

-- ---------------------------------------------------------------------------
-- 7. Cidades e bairros
-- ---------------------------------------------------------------------------
${launch.join("\n")}`;
  writeFileSync(MIGRATION, body);

  // Espelho no setup-complete.sql, entre marcadores e antes do seed.
  const start = "-- >>> portal_catalog (gerado)\n";
  const end = "-- <<< portal_catalog\n\n";
  const seedMarker = "-- Insert default Admin";
  let setup = readFileSync(SETUP, "utf8");
  const from = setup.indexOf(start);
  if (from !== -1) setup = setup.slice(0, from) + setup.slice(setup.indexOf(end) + end.length);
  const at = setup.indexOf(seedMarker);
  if (at === -1) fail("setup-complete.sql: não achei o início do seed");
  writeFileSync(SETUP, setup.slice(0, at) + start + body + end + setup.slice(at));
  console.log(`${types.length} tipos, ${features.length} características, ${launch.length} cidades`);
}

function buildLocations() {
  readdirSync(CATALOG).filter((file) => /^locations-\d+\.sql$/.test(file)).forEach((file) => rmSync(join(CATALOG, file)));
  const chunks: string[] = [];
  let current = "";
  locationBlocks(() => true).forEach((block) => {
    if (current && Buffer.byteLength(current) + Buffer.byteLength(block) > CHUNK_BYTES) {
      chunks.push(current);
      current = "";
    }
    current += `${block}\n`;
  });
  if (current) chunks.push(current);
  chunks.forEach((chunk, index) => {
    const name = `locations-${String(index + 1).padStart(2, "0")}.sql`;
    writeFileSync(join(CATALOG, name), `-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.\n\n${chunk}`);
    console.log(`supabase/catalog/${name}`);
  });
}

if (process.argv.includes("--locations")) buildLocations();
else buildMigration();
