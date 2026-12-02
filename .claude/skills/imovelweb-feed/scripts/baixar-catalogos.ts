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
 */

import { mkdirSync, writeFileSync } from "node:fs";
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
  const bairros: Record<string, Localidade[]> = {};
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
