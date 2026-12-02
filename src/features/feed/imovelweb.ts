import { IMOVELWEB, absoluteUrl } from "@/lib/site";
import { getYoutubeVideoId } from "@/lib/youtube";
import { BRAZILIAN_STATES } from "@/features/admin/properties/components/address/states";
import { IMOVELWEB_FURNISHED_TYPES, IMOVELWEB_LIMITS, IMOVELWEB_TOUR_PROVIDER_PREFIXES } from "./limits";
import {
  imageMedia,
  imovelwebExclusionReason,
  plainText,
  positiveInt,
  ruleInputFromProperty,
  virtualTourUrlIssue,
  youtubeUrlIssue,
} from "./rules";
import { cdata, escapeXml, tag } from "./xml";
import type { FeedBuildResult, FeedExclusion, FeedMedia, FeedProperty } from "./types";

/**
 * Gera o XML no formato OpenNavent consumido pelo Imovelweb.
 *
 * Regras que vêm do XSD `OpenNaventAvisoBR.xsd` e da doc (ver a skill
 * `imovelweb-feed`; onde as fontes divergem, vale a mais restritiva):
 * - O arquivo é um snapshot: anúncio ausente sai do ar no portal.
 * - Tipo, características e localidade vão como IDs dos catálogos do
 *   Imovelweb, mapeados no banco (migration 20261202000001).
 * - Condomínio e IPTU são características (`CFT6`, `CFT400`), não preços.
 * - `preco`, `multimidia`, `planta`, `video` e `tour360` são `xs:sequence`: a
 *   ordem dos filhos é obrigatória. Este arquivo emite sempre na ordem do
 *   "Esquema geral" da skill.
 * - Operação e plano usam os valores do catálogo, em espanhol (`VENTA`,
 *   `SIMPLE`), mesmo no Brasil.
 *
 * Um imóvel que não atende a alguma regra é **omitido**, nunca emitido
 * inválido. As regras vivem em `rules.ts`, compartilhadas com o painel.
 */

const STATE_NAMES = new Map<string, string>(BRAZILIAN_STATES.map(([uf, name]) => [uf, name]));

/** IDs fixos do catálogo de características (iguais em todos os tipos). */
const CHARACTERISTIC = {
  BEDROOMS: "CFT2",
  BATHROOMS: "CFT3",
  SUITES: "CFT4",
  AGE: "CFT5",
  CONDOMINIUM_FEE: "CFT6",
  PARKING: "CFT7",
  TOTAL_AREA: "CFT100",
  PRIVATE_AREA: "CFT101",
  IPTU: "CFT400",
  AREA_UNIT: "CON1",
  FURNISHED: "20126",
} as const;

/** Valor de característica "Checkbox" para "sim". */
const CHECKBOX_TRUE = "1";

/**
 * Número positivo para característica numérica aberta: ponto como decimal,
 * sem separador de milhar, no máximo duas casas.
 */
function decimalValue(value: number | null | undefined): string | null {
  if (value === null || value === undefined || !Number.isFinite(value) || value <= 0) return null;
  return String(Math.round(value * 100) / 100);
}

/** Corta em `max` caracteres; null se vazio. */
function clip(value: string | null | undefined, max: number): string | null {
  const text = plainText(value ?? "");
  return text ? text.slice(0, max).trimEnd() : null;
}

type Characteristic = { id: string; valor?: string; idValor?: string };

function characteristicXml({ id, valor, idValor }: Characteristic): string {
  // Campo aberto leva `valor`; checkbox/select leva `idValor`, nunca os dois.
  const value = valor !== undefined ? `<valor>${escapeXml(valor)}</valor>` : `<idValor>${escapeXml(idValor ?? "")}</idValor>`;
  return `<caracteristica><id>${escapeXml(id)}</id>${value}</caracteristica>`;
}

function characteristics(property: FeedProperty, typeId: number, now: Date): Characteristic[] {
  const list: Characteristic[] = [];
  const numeric = (id: string, value: string | null) => {
    if (value !== null) list.push({ id, valor: value });
  };

  numeric(CHARACTERISTIC.BEDROOMS, decimalValue(positiveInt(property.bedrooms)));
  numeric(CHARACTERISTIC.BATHROOMS, decimalValue(positiveInt(property.bathrooms)));
  // CFT4 tem alias MEDIOS_BANOS no catálogo, mas o nome é PRINCIPALES|SUITE e a
  // skill adota suítes (ver `lacunas-e-conflitos.md`).
  numeric(CHARACTERISTIC.SUITES, decimalValue(positiveInt(property.suites)));
  numeric(CHARACTERISTIC.PARKING, decimalValue(positiveInt(property.parking_spaces)));

  const yearBuilt = positiveInt(property.year_built);
  if (yearBuilt !== null) numeric(CHARACTERISTIC.AGE, decimalValue(now.getUTCFullYear() - yearBuilt));

  numeric(CHARACTERISTIC.CONDOMINIUM_FEE, decimalValue(property.condominium_fee));
  // A doc não diz o período; a convenção brasileira é IPTU anual.
  const iptu = property.iptu_period === "Monthly" && property.iptu ? property.iptu * 12 : property.iptu;
  numeric(CHARACTERISTIC.IPTU, decimalValue(iptu));

  const totalArea = decimalValue(property.total_area);
  const privateArea = decimalValue(property.private_area);
  numeric(CHARACTERISTIC.TOTAL_AREA, totalArea);
  numeric(CHARACTERISTIC.PRIVATE_AREA, privateArea);
  if (totalArea !== null || privateArea !== null) list.push({ id: CHARACTERISTIC.AREA_UNIT, idValor: "M2" });

  if (property.furnished && IMOVELWEB_FURNISHED_TYPES.has(typeId)) {
    list.push({ id: CHARACTERISTIC.FURNISHED, idValor: CHECKBOX_TRUE });
  }

  // Característica sem código para este tipo é apenas omitida. `parquinho` e
  // `playground` caem no mesmo código, daí o Set.
  const featureCodes = new Set<string>();
  for (const entry of property.property_features ?? []) {
    for (const code of entry.features?.feature_imovelweb_codes ?? []) {
      if (code.imovelweb_type_id === typeId) featureCodes.add(code.characteristic_id);
    }
  }
  featureCodes.forEach((id) => list.push({ id, idValor: CHECKBOX_TRUE }));

  return list;
}

/** Plantas baixas em imagem (PDF não é aceito), na ordem do painel. */
function floorPlanMedia(media: FeedMedia[] | null): FeedMedia[] {
  return (media ?? [])
    .filter((item) => item.media_type === "floorplan_image" && !!item.public_url)
    .sort((a, b) => a.sort_order - b.sort_order);
}

/** O tour só vai se for de um provedor do catálogo; senão o portal recusaria. */
function isCatalogTour(url: string): boolean {
  const bare = url.replace(/^https?:\/\//i, "").replace(/^www\./i, "");
  return IMOVELWEB_TOUR_PROVIDER_PREFIXES.some((prefix) => bare.startsWith(prefix));
}

function multimediaBlock(property: FeedProperty, images: FeedMedia[]): string {
  const { MAX_IMAGES, MAX_MEDIA_TITLE } = IMOVELWEB_LIMITS;
  const parts: string[] = [];

  // Ordem obrigatória (xs:sequence): plantas, imagens, videos, tours360.
  const plans = floorPlanMedia(property.property_media);
  if (plans.length) {
    const items = plans.map(
      (plan, index) =>
        `<planta><urlImagem>${cdata(absoluteUrl(plan.public_url))}</urlImagem>` +
        `<titulo>${cdata(clip(plan.alt_text, MAX_MEDIA_TITLE) ?? `Planta ${index + 1}`)}</titulo></planta>`,
    );
    parts.push(`<plantas>${items.join("")}</plantas>`);
  }

  // A ordenação de `imageMedia` já põe a capa primeiro.
  const imageItems = images.slice(0, MAX_IMAGES).map((image) => {
    const title = clip(image.alt_text, MAX_MEDIA_TITLE);
    return `<imagem><urlImagem>${cdata(absoluteUrl(image.public_url))}</urlImagem>${
      title ? `<titulo>${cdata(title)}</titulo>` : ""
    }</imagem>`;
  });
  parts.push(`<imagens>${imageItems.join("")}</imagens>`);

  const videoId =
    property.youtube_url && !youtubeUrlIssue(property.youtube_url) ? getYoutubeVideoId(property.youtube_url) : null;
  if (videoId) {
    parts.push(
      `<videos><video><codigoVideo>${cdata(videoId)}</codigoVideo><titulo>${cdata("Vídeo do imóvel")}</titulo></video></videos>`,
    );
  }

  const tour = property.virtual_tour_url;
  if (tour && !virtualTourUrlIssue(tour) && isCatalogTour(tour)) {
    parts.push(
      `<tours360><tour360><codigoTour360>${cdata(tour)}</codigoTour360><titulo>${cdata("Tour virtual")}</titulo></tour360></tours360>`,
    );
  }

  return `<multimidia>${parts.join("")}</multimidia>`;
}

function locationBlock(property: FeedProperty): string {
  const neighborhood = property.neighborhoods;
  const city = neighborhood?.cities;
  const uf = (city?.state || property.state || "").toUpperCase();
  const stateName = STATE_NAMES.get(uf) ?? uf;

  // `endereco` é obrigatório. Sem rua, o bairro e a cidade bastam: com mapa
  // APROXIMADO o portal nem exibe o endereço.
  const street = [property.street, property.number].filter(Boolean).join(", ");
  const address = street || [neighborhood?.name, city?.name].filter(Boolean).join(", ");

  // `idLocalidade` (bairro, senão cidade) é o preferido pelo portal, que
  // ignora o texto quando os dois vêm juntos. O texto "Bairro,Cidade,Estado,
  // País" só vai quando nem bairro nem cidade têm ID mapeado.
  const locationId = neighborhood?.imovelweb_location_id || city?.imovelweb_location_id || null;
  const locality = [neighborhood?.name, city?.name, stateName, "Brasil"].filter(Boolean).join(",");

  const parts = [
    `<endereco>${cdata(address.slice(0, IMOVELWEB_LIMITS.MAX_ADDRESS))}</endereco>`,
    locationId ? tag("idLocalidade", escapeXml(locationId)) : `<localidade>${cdata(locality)}</localidade>`,
    property.postal_code ? tag("codigoPostal", escapeXml(property.postal_code)) : "",
    // `All` mostra o endereço exato; os demais só a região (sem o endereço).
    tag("mostrarMapa", property.display_address === "All" ? "EXACTO" : "APROXIMADO"),
  ];

  // Só as duas juntas: uma sem a outra não localiza nada.
  if (property.latitude !== null && property.longitude !== null) {
    parts.push(tag("latitude", property.latitude), tag("longitude", property.longitude));
  }

  return `<localizacao>${parts.join("")}</localizacao>`;
}

function listingXml(property: FeedProperty, images: FeedMedia[], now: Date): string {
  const type = property.property_types!;
  const typeId = type.imovelweb_type_id!;

  const typeParts = [tag("idTipo", typeId), `<tipo>${cdata(type.imovelweb_type_name ?? "")}</tipo>`];
  if (type.imovelweb_subtype_id && type.imovelweb_subtype_name) {
    typeParts.push(tag("idSubTipo", type.imovelweb_subtype_id), `<subTipo>${cdata(type.imovelweb_subtype_name)}</subTipo>`);
  }

  const operation = property.purpose === "sale" ? "VENTA" : "ALQUILER";
  // Ordem obrigatória (xs:sequence): quantidade, moeda, operacao.
  const price = `<preco>${tag("quantidade", positiveInt(property.price))}<moeda>BRL</moeda><operacao>${operation}</operacao></preco>`;

  return [
    "<Imovel>",
    `<codigoAnuncio>${escapeXml(property.internal_code)}</codigoAnuncio>`,
    `<codigoReferencia>${escapeXml(property.internal_code)}</codigoReferencia>`,
    `<titulo>${cdata(plainText(property.title))}</titulo>`,
    `<descricao>${cdata(plainText(property.description ?? ""))}</descricao>`,
    `<tipoPropriedade>${typeParts.join("")}</tipoPropriedade>`,
    `<caracteristicas>${characteristics(property, typeId, now).map(characteristicXml).join("")}</caracteristicas>`,
    `<precos>${price}</precos>`,
    multimediaBlock(property, images),
    locationBlock(property),
    // Destaque no site vira DESTACADO no portal; o resto, plano simples.
    `<publicacao><tipoPublicacao>${property.featured ? "DESTACADO" : "SIMPLE"}</tipoPublicacao></publicacao>`,
    // Só o código: qualquer contato enviado aqui substituiria o do painel.
    `<publicador><codigoImobiliaria>${escapeXml(IMOVELWEB.agencyCode)}</codigoImobiliaria></publicador>`,
    "</Imovel>",
  ].join("");
}

export function buildImovelwebFeed(properties: FeedProperty[], now = new Date()): FeedBuildResult {
  const listings: string[] = [];
  const excluded: FeedExclusion[] = [];

  for (const property of properties) {
    const images = imageMedia(property.property_media);
    const reason = imovelwebExclusionReason(ruleInputFromProperty(property));

    if (reason) {
      excluded.push({ internal_code: property.internal_code, title: property.title, reason });
      continue;
    }

    try {
      listings.push(listingXml(property, images, now));
    } catch (error) {
      // Um imóvel malformado nunca pode derrubar o arquivo inteiro.
      excluded.push({
        internal_code: property.internal_code,
        title: property.title,
        reason: `erro ao gerar o anúncio: ${error instanceof Error ? error.message : "desconhecido"}`,
      });
    }
  }

  // `dataModificacao` em Unix **ms**: anúncios editados no painel do Imovelweb
  // depois deste instante não são sobrescritos pelo XML.
  const xml =
    `<?xml version="1.0" encoding="UTF-8"?>` +
    `<OpenNavent>` +
    `<dataModificacao>${now.getTime()}</dataModificacao>` +
    `<Imoveis>${listings.join("")}</Imoveis>` +
    `</OpenNavent>`;

  return { xml, included: listings.length, excluded };
}
