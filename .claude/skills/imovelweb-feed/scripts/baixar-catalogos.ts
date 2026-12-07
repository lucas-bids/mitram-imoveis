/**
 * Baixa os catálogos da API Open (Imovelweb / Grupo QuintoAndar, Brasil) e
 * grava snapshots em `.claude/skills/imovelweb-feed/data/`.
 *
 * A integração é via XML, mas o XSD exige IDs (`idTipo`, `caracteristica/id`,
 * `idValor`, `idLocalidade`) que só existem nos catálogos da API. Este script
 * só faz login (POST /v1/application/login) e requisições **GET** de
 * catálogo: não cria, altera nem remove nada no portal.
 *
 * Credenciais vêm de variáveis de ambiente e **nunca** são impressas nem
 * gravadas. Não coloque credenciais em arquivo versionado.
 *
 *   IMOVELWEB_CLIENT_ID      (obrigatória) client_id ("User" no e-mail do suporte)
 *   IMOVELWEB_CLIENT_SECRET  (obrigatória) client_secret ("Password")
 *   IMOVELWEB_API_BASE       (opcional)    default: sandbox BR
 *
 * Uso:
 *   IMOVELWEB_CLIENT_ID=... IMOVELWEB_CLIENT_SECRET=... \
 *     npx tsx .claude/skills/imovelweb-feed/scripts/baixar-catalogos.ts [--cidades "Curitiba,Pinhais"]
 *
 * `--cidades` define de quais cidades do PR baixar os bairros (nível D).
 * Default: Curitiba e núcleo da Região Metropolitana (ver CIDADES_PADRAO).
 *
 * `--ufs PR,SC,SP` baixa só localidades: os bairros de todos os municípios (lista
 * do IBGE em `supabase/catalog/municipios-ibge.json`) para
 * `data/localidades-<uf>.json`. Demora; grava aos poucos e, se cair, basta rodar
 * de novo que continua de onde parou.
 */

import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const BASE_SANDBOX = "https://api-br-sandbox-open.navent.com";
const USER_AGENT = "MitramFeedCatalog/1.0";
const ID_PARANA = "V1-B-256";
const CIDADES_PADRAO = [
  "Curitiba",
  "São José dos Pinhais",
  "Pinhais",
  "Colombo",
  "Araucária",
  "Campo Largo",
  "Almirante Tamandaré",
  "Fazenda Rio Grande",
  "Piraquara",
  "Campina Grande do Sul",
  "Quatro Barras",
];

/** Nomes do modelo da API (em espanhol), não das tags do XML. */
const CAMPOS_INFO = [
  "codigoAviso",
  "titulo",
  "descripcion",
  "tipoDePropiedad",
  "caracteristicas",
  "precios",
  "multimedia",
  "localizacion",
  "publicacion",
  "publicador",
];

const DATA_DIR = fileURLToPath(new URL("../data/", import.meta.url));

type Localidade = { id: string; nombre: string; nombreCompleto: string };

function erro(msg: string): never {
  console.error(`ERRO: ${msg}`);
  process.exit(1);
}

function argCidades(): string[] {
  const i = process.argv.indexOf("--cidades");
  if (i === -1) return CIDADES_PADRAO;
  const valor = process.argv[i + 1];
  if (!valor) erro("--cidades exige uma lista separada por vírgula");
  return valor.split(",").map((c) => c.trim()).filter(Boolean);
}

const INTERVALO_MS = 250;
const TENTATIVAS = 4;
const GRAVAR_A_CADA = 25;

const esperar = (ms: number) => new Promise((resolve) => setTimeout(resolve, ms));

const normalizar = (texto: string) =>
  texto.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim();

function argUfs(): string[] | null {
  const i = process.argv.indexOf("--ufs");
  if (i === -1) return null;
  const valor = process.argv[i + 1];
  if (!valor) erro("--ufs exige uma lista separada por vírgula, ex.: PR,SC,SP");
  return valor.split(",").map((uf) => uf.trim().toUpperCase()).filter(Boolean);
}

async function login(base: string): Promise<string> {
  const id = process.env.IMOVELWEB_CLIENT_ID;
  const secret = process.env.IMOVELWEB_CLIENT_SECRET;
  if (!id || !secret) erro("defina IMOVELWEB_CLIENT_ID e IMOVELWEB_CLIENT_SECRET");
  const url = new URL("/v1/application/login", base);
  url.searchParams.set("grant_type", "client_credentials");
  url.searchParams.set("client_id", id);
  url.searchParams.set("client_secret", secret);
  const res = await fetch(url, { method: "POST", headers: { "User-Agent": USER_AGENT } });
  // Não ecoa o corpo: pode conter dados de autenticação.
  if (!res.ok) erro(`login falhou (HTTP ${res.status}). Credenciais do sandbox são resetadas às segundas-feiras.`);
  const corpo = (await res.json()) as { access_token?: string };
  if (!corpo.access_token) erro("login sem access_token na resposta");
  return corpo.access_token;
}

function criarGet(base: string, token: string) {
  return async function get<T>(caminho: string): Promise<T> {
    const res = await fetch(new URL(caminho, base), {
      headers: { Authorization: `Bearer ${token}`, "User-Agent": USER_AGENT, Accept: "application/json" },
    });
    if (!res.ok) erro(`GET ${caminho} → HTTP ${res.status}`);
    return (await res.json()) as T;
  };
}

/** GET com repetição em falha de rede, 429 e 5xx. Refaz o login se o token expirar (401). */
function criarGetResiliente(base: string, tokenInicial: string) {
  let token = tokenInicial;
  return async function get<T>(caminho: string): Promise<T> {
    let ultimo = "";
    for (let tentativa = 0; tentativa < TENTATIVAS; tentativa++) {
      await esperar(tentativa === 0 ? INTERVALO_MS : 2000 * 2 ** tentativa);
      let res: Response;
      try {
        res = await fetch(new URL(caminho, base), {
          headers: { Authorization: `Bearer ${token}`, "User-Agent": USER_AGENT, Accept: "application/json" },
        });
      } catch (e) {
        ultimo = e instanceof Error ? e.message : String(e);
        continue;
      }
      if (res.ok) return (await res.json()) as T;
      ultimo = `HTTP ${res.status}`;
      if (res.status === 401) token = await login(base);
      else if (res.status !== 429 && res.status < 500) break;
    }
    throw new Error(`GET ${caminho} → ${ultimo}`);
  };
}

type ArquivoLocalidades = { cidades?: Localidade[]; bairrosPorCidade?: Record<string, Localidade[]> };

async function baixarUfs(base: string, token: string, meta: Record<string, unknown>, ufs: string[]) {
  const municipios = JSON.parse(
    readFileSync(new URL("../../../../supabase/catalog/municipios-ibge.json", import.meta.url), "utf-8"),
  ) as { nome: string; uf: string }[];
  const nomes: Record<string, string> = { PR: "Paraná", SC: "Santa Catarina", SP: "São Paulo" };
  const get = criarGetResiliente(base, token);
  const estados = await get<Localidade[]>("/v1/ubicaciones");

  for (const uf of ufs) {
    const estado = estados.find((e) => nomes[uf] && normalizar(e.nombre) === normalizar(nomes[uf]));
    if (!estado) erro(`UF ${uf} não suportada (inclua-a em municipios-ibge.json e em "nomes")`);
    const { localidades: cidades } = await get<{ localidades: Localidade[] }>(`/v1/ubicaciones/${estado.id}`);

    const arquivo = `localidades-${uf.toLowerCase()}.json`;
    const anterior: ArquivoLocalidades = existsSync(`${DATA_DIR}${arquivo}`)
      ? JSON.parse(readFileSync(`${DATA_DIR}${arquivo}`, "utf-8"))
      : {};
    const bairros: Record<string, Localidade[]> = { ...anterior.bairrosPorCidade };
    const salvar = () => gravar(arquivo, meta, { estados, estado, cidades, bairrosPorCidade: bairros });

    const doUf = new Set(municipios.filter((m) => m.uf === uf).map((m) => normalizar(m.nome)));
    const pendentes = cidades.filter((c) => doUf.has(normalizar(c.nombre)) && !bairros[c.id]);
    console.log(`${uf}: ${pendentes.length} cidade(s) a baixar`);
    let falhas = 0;
    for (let i = 0; i < pendentes.length; i++) {
      try {
        const detalhe = await get<{ localidades?: Localidade[] | null }>(`/v1/ubicaciones/${pendentes[i].id}`);
        bairros[pendentes[i].id] = detalhe.localidades ?? [];
      } catch (e) {
        falhas++;
        console.warn(`AVISO: ${pendentes[i].nombre}: ${e instanceof Error ? e.message : String(e)}`);
      }
      if ((i + 1) % GRAVAR_A_CADA === 0) salvar();
    }
    salvar();
    if (falhas) console.warn(`${uf}: ${falhas} falha(s). Rode de novo para completar.`);
  }
}

function gravar(arquivo: string, meta: Record<string, unknown>, dados: Record<string, unknown>) {
  writeFileSync(`${DATA_DIR}${arquivo}`, `${JSON.stringify({ ...meta, ...dados }, null, 2)}\n`, "utf-8");
  console.log(`gravado data/${arquivo}`);
}

async function main() {
  const base = process.env.IMOVELWEB_API_BASE ?? BASE_SANDBOX;
  const token = await login(base);
  const get = criarGet(base, token);
  mkdirSync(DATA_DIR, { recursive: true });

  const meta = {
    _fonte: `${new URL(base).host} (API Open BR, endpoints /v1/*)`,
    _ambiente: base === BASE_SANDBOX || base.includes("sandbox") ? "sandbox" : "producao",
    _geradoEm: new Date().toISOString().slice(0, 10),
    _gerador: ".claude/skills/imovelweb-feed/scripts/baixar-catalogos.ts",
  };

  const ufs = argUfs();
  if (ufs) return baixarUfs(base, token, meta, ufs);

  // Tipos + subtipos
  type Tipo = { id: string; nombre: string; categoria: string; idCategoria: string };
  const tipos = await get<Tipo[]>("/v1/tipopropriedade");
  const tiposComSub = [];
  for (const t of tipos) {
    const subtipos = await get<{ id: string; nombre: string }[]>(`/v1/tipopropriedade/${t.id}/subtipos`);
    tiposComSub.push({ ...t, subtipos });
  }
  gravar("tipos-propriedade.json", meta, { tipos: tiposComSub });

  // Características por tipo
  const porTipo: Record<string, unknown> = {};
  for (const t of tipos) {
    porTipo[t.id] = await get<unknown[]>(`/v1/tipopropriedade/${t.id}/caracteristicas`);
  }
  gravar("caracteristicas.json", meta, { porTipo });

  // Enumerações simples
  gravar("operacoes.json", meta, { operacoes: await get("/v1/operaciones") });
  gravar("moedas.json", meta, { moedas: await get("/v1/monedas") });
  gravar("planos-publicacao.json", meta, { planos: await get("/v1/publicacion/planes") });
  gravar("mapa-visibilidade.json", meta, { valores: await get("/v1/mapa/visibilidad") });
  gravar("provedores-tour360.json", meta, { provedores: await get("/v1/multimedia/proveedores") });

  // Metadados de campo (limites/obrigatoriedade). A API só responde para
  // campos de primeiro nível do anúncio; subcampos devolvem 409.
  const campos: Record<string, unknown> = {};
  for (const campo of CAMPOS_INFO) {
    campos[campo] = await get(`/v1/informacion/aviso/${campo}`);
  }
  gravar("informacao-campos.json", meta, { campos });

  // Localidades: estados (B), cidades do PR (C) e bairros (D) das cidades escolhidas
  const estados = await get<Localidade[]>("/v1/ubicaciones");
  const pr = await get<Localidade & { localidades: Localidade[] }>(`/v1/ubicaciones/${ID_PARANA}`);
  // Preserva o que `--ufs` já tiver baixado.
  const anterior: ArquivoLocalidades = existsSync(`${DATA_DIR}localidades-pr.json`)
    ? JSON.parse(readFileSync(`${DATA_DIR}localidades-pr.json`, "utf-8"))
    : {};
  const bairros: Record<string, Localidade[]> = { ...anterior.bairrosPorCidade };
  for (const nome of argCidades()) {
    const cidade = pr.localidades.find((c) => c.nombre === nome);
    if (!cidade) {
      console.warn(`AVISO: cidade "${nome}" não encontrada no PR; ignorada`);
      continue;
    }
    const detalhe = await get<{ localidades?: Localidade[] | null }>(`/v1/ubicaciones/${cidade.id}`);
    bairros[cidade.id] = detalhe.localidades ?? [];
  }
  gravar("localidades-pr.json", meta, {
    estados,
    estado: { id: pr.id, nombre: pr.nombre, nombreCompleto: pr.nombreCompleto },
    cidades: pr.localidades,
    bairrosPorCidade: bairros,
  });
}

main().catch((e: unknown) => erro(e instanceof Error ? e.message : String(e)));
