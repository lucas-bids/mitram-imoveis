/**
 * Validador do feed XML do Imovelweb (formato OpenNavent, Brasil).
 *
 * Valida as regras de `.claude/skills/imovelweb-feed/references/` contra um
 * arquivo XML real: regras do XSD oficial `OpenNaventAvisoBR.xsd` (v1.1),
 * regras da documentação em prosa e os catálogos em `data/*.json`. Onde XSD e
 * prosa divergem, aplica a regra **mais restritiva** (ver
 * references/lacunas-e-conflitos.md).
 *
 * Severidade:
 *   - ERRO  → viola regra do XSD, da doc ou do catálogo. Sai com código 1.
 *   - AVISO → recomendação (qualidade do anúncio) ou ponto ambíguo. Não falha.
 *
 * Não cobre o que exige rede: se as URLs de imagem respondem, Content-Type,
 * resolução (≤ 6000×6000) e tamanho (≤ 10 MB) das imagens.
 *
 * O escopo é `<Imoveis>`. `<Lancamentos>` (imóveis novos) não é validado.
 *
 * Uso:
 *   npx tsx .claude/skills/imovelweb-feed/scripts/validar-feed.ts caminho/para/feed.xml
 */

import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { XMLParser, XMLValidator } from "fast-xml-parser";
import { z } from "zod";

// ---------------------------------------------------------------------------
// Catálogos (data/*.json, gerados por scripts/baixar-catalogos.ts)
// ---------------------------------------------------------------------------

function lerData<T>(arquivo: string, schema: z.ZodType<T>): T {
  const caminho = fileURLToPath(new URL(`../data/${arquivo}`, import.meta.url));
  return schema.parse(JSON.parse(readFileSync(caminho, "utf-8")));
}

const IdNome = z.object({ id: z.string(), nombre: z.string() });

const tiposData = lerData(
  "tipos-propriedade.json",
  z.object({ tipos: z.array(IdNome.extend({ subtipos: z.array(IdNome) })) }),
);

const CaracteristicaCat = z.object({
  id: z.string(),
  nombre: z.string(),
  tipoDeCaracteristica: z.object({
    tipo: z.string(),
    valoresAdmitidos: z.array(z.object({ idValor: z.string(), nombre: z.string() })).nullable(),
  }),
});
type CaracteristicaCat = z.infer<typeof CaracteristicaCat>;

const caracData = lerData(
  "caracteristicas.json",
  z.object({ porTipo: z.record(z.string(), z.array(CaracteristicaCat)) }),
);

const OPERACOES = new Set(
  lerData("operacoes.json", z.object({ operacoes: z.array(z.object({ operacion: z.string() })) })).operacoes.map(
    (o) => o.operacion,
  ),
);
const MOEDAS = new Set(
  lerData("moedas.json", z.object({ moedas: z.array(z.object({ codigoMoneda: z.string() })) })).moedas.map(
    (m) => m.codigoMoneda,
  ),
);
const PLANOS = new Set(
  lerData("planos-publicacao.json", z.object({ planos: z.array(z.object({ nombre: z.string() })) })).planos.map(
    (p) => p.nombre,
  ),
);
const MOSTRAR_MAPA = new Set(
  lerData("mapa-visibilidade.json", z.object({ valores: z.array(z.object({ mostrarMapa: z.string() })) })).valores.map(
    (v) => v.mostrarMapa,
  ),
);
const PROVEDORES_TOUR = lerData(
  "provedores-tour360.json",
  z.object({ provedores: z.array(z.object({ nombre: z.string(), url: z.string() })) }),
).provedores;

const localidadesData = lerData(
  "localidades-pr.json",
  z.object({
    cidades: z.array(IdNome),
    bairrosPorCidade: z.record(z.string(), z.array(IdNome)),
  }),
);
const LOCALIDADES_CONHECIDAS = new Set<string>([
  ...localidadesData.cidades.map((c) => c.id),
  ...Object.values(localidadesData.bairrosPorCidade).flatMap((b) => b.map((x) => x.id)),
]);

const TIPOS = new Map(tiposData.tipos.map((t) => [t.id, t]));
const CARAC_POR_TIPO = new Map<string, Map<string, CaracteristicaCat>>(
  Object.entries(caracData.porTipo).map(([tipo, lista]) => [tipo, new Map(lista.map((c) => [c.id, c]))]),
);

// ---------------------------------------------------------------------------
// Regras (strictest of XSD × prosa; ver references/campos-do-anuncio.md)
// ---------------------------------------------------------------------------

const TAGS_IMOVEL = [
  "codigoAnuncio", "tipoPropriedade", "caracteristicas", "codigoReferencia", "titulo",
  "descricao", "precos", "multimidia", "localizacao", "publicacao", "publicador",
] as const;

/** Filhos em `xs:sequence` no XSD: a ordem importa. */
const ORDEM_PRECO = ["quantidade", "moeda", "operacao"];
const ORDEM_MULTIMIDIA = ["plantas", "imagens", "videos", "tours360"];
const ORDEM_TITULADO: Record<string, string[]> = {
  planta: ["urlImagem", "titulo"],
  video: ["codigoVideo", "titulo"],
  tour360: ["codigoTour360", "titulo"],
};

const TAGS_TIPO = ["idTipo", "tipo", "idSubTipo", "subTipo"];
const TAGS_CARAC = ["id", "nome", "valor", "idValor"];
const TAGS_IMAGEM = ["urlImagem", "titulo"];
const TAGS_LOCALIZACAO = [
  "endereco", "localidade", "idLocalidade", "codigoPostal", "mostrarMapa", "longitude", "latitude",
];
const TAGS_PUBLICADOR = [
  "codigoImobiliaria", "emailUsuario", "emailContato", "nomeContato", "telefoneContato", "callbackTokenClient",
];

const LIMITES: Record<string, [number, number]> = {
  codigoAnuncio: [1, 100],
  codigoReferencia: [1, 99],
  titulo: [10, 80], // prosa: mín. 10; XSD/API: máx. 80
  descricao: [50, 10000],
  endereco: [1, 200],
  emailUsuario: [1, 200],
  emailContato: [1, 255],
  nomeContato: [1, 255],
  telefoneContato: [1, 255],
};
const TITULO_MIDIA_MAX = 80;
const CODIGO_POSTAL_MAX = 100;
const IMAGENS_MIN = 5;
const IMAGENS_MAX = 50;
const EXTENSOES_IMAGEM = ["jpeg", "jpg", "png", "webp", "heic"];

/** Sugeridas pela doc da API para evitar warnings de qualidade. */
const CARAC_SUGERIDAS: Record<string, string> = {
  CFT100: "MEDIDAS|AREA_TOTAL (SUPERFICIE_TOTAL)",
  CFT4: "PRINCIPALES|SUITE (alias MEDIOS_BANOS)",
  CFT7: "PRINCIPALES|VAGA (alias GARAGE)",
};

// ---------------------------------------------------------------------------
// Árvore XML com ordem preservada
// ---------------------------------------------------------------------------

type No = { nome: string; filhos: No[]; texto: string };

type Bruto = Record<string, unknown>;

function converter(lista: Bruto[]): No[] {
  const nos: No[] = [];
  for (const item of lista) {
    const nome = Object.keys(item).find((k) => k !== ":@");
    if (!nome || nome === "#text" || nome.startsWith("?")) continue;
    const filhosBrutos = item[nome] as Bruto[];
    const texto = filhosBrutos
      .filter((f) => "#text" in f)
      .map((f) => String(f["#text"]))
      .join("");
    nos.push({ nome, filhos: converter(filhosBrutos), texto });
  }
  return nos;
}

const filhos = (no: No, nome: string) => no.filhos.filter((f) => f.nome === nome);
const filho = (no: No, nome: string) => no.filhos.find((f) => f.nome === nome);
const textoDe = (no: No | undefined) => (no ? no.texto.trim() : "");

// ---------------------------------------------------------------------------
// Relatório
// ---------------------------------------------------------------------------

const erros: string[] = [];
const avisos: string[] = [];
const erro = (onde: string, msg: string) => erros.push(`${onde}: ${msg}`);
const aviso = (onde: string, msg: string) => avisos.push(`${onde}: ${msg}`);

function tagsPermitidas(no: No, permitidas: readonly string[], onde: string) {
  const vistos = new Set<string>();
  for (const f of no.filhos) {
    if (!permitidas.includes(f.nome)) erro(onde, `tag <${f.nome}> não existe em <${no.nome}> no XSD`);
    else if (vistos.has(f.nome)) erro(onde, `<${f.nome}> repetida em <${no.nome}>`);
    vistos.add(f.nome);
  }
}

function ordem(no: No, esperada: readonly string[], onde: string) {
  const presentes = no.filhos.map((f) => f.nome).filter((n) => esperada.includes(n));
  const ordenada = [...presentes].sort((a, b) => esperada.indexOf(a) - esperada.indexOf(b));
  if (presentes.join() !== ordenada.join()) {
    erro(onde, `ordem dos filhos de <${no.nome}> é ${presentes.join(", ")}; o XSD (xs:sequence) exige ${ordenada.join(", ")}`);
  }
}

function tamanho(valor: string, tag: string, onde: string) {
  const lim = LIMITES[tag];
  if (!lim) return;
  const n = [...valor].length;
  if (n < lim[0] || n > lim[1]) erro(onde, `<${tag}> tem ${n} caracteres; permitido ${lim[0]}–${lim[1]}`);
}

function obrigatorio(no: No, tag: string, onde: string): string | undefined {
  const f = filho(no, tag);
  if (!f) {
    erro(onde, `<${tag}> é obrigatória`);
    return undefined;
  }
  const v = textoDe(f);
  if (!v && f.filhos.length === 0) erro(onde, `<${tag}> está vazia`);
  return v;
}

// ---------------------------------------------------------------------------
// Validações por bloco
// ---------------------------------------------------------------------------

function validarTipo(imovel: No, onde: string): string | undefined {
  const tp = filho(imovel, "tipoPropriedade");
  if (!tp) return undefined; // já reportado como obrigatório
  const o = `${onde} > tipoPropriedade`;
  tagsPermitidas(tp, TAGS_TIPO, o);
  const idTipo = obrigatorio(tp, "idTipo", o);
  const tipo = obrigatorio(tp, "tipo", o);
  if (!idTipo) return undefined;
  const cat = TIPOS.get(idTipo);
  if (!cat) {
    erro(o, `idTipo "${idTipo}" não existe no catálogo (${[...TIPOS.values()].map((t) => `${t.id}=${t.nombre}`).join(", ")})`);
    return undefined;
  }
  if (tipo && tipo !== cat.nombre) erro(o, `<tipo> "${tipo}" não corresponde a idTipo ${idTipo} ("${cat.nombre}")`);
  const idSub = textoDe(filho(tp, "idSubTipo"));
  const sub = textoDe(filho(tp, "subTipo"));
  if (idSub) {
    const s = cat.subtipos.find((x) => x.id === idSub);
    if (!s) erro(o, `idSubTipo "${idSub}" não é subtipo de ${cat.nombre} (${cat.subtipos.map((x) => `${x.id}=${x.nombre}`).join(", ")})`);
    else if (sub && sub !== s.nombre) erro(o, `<subTipo> "${sub}" não corresponde a idSubTipo ${idSub} ("${s.nombre}")`);
  } else if (sub) {
    aviso(o, "<subTipo> sem <idSubTipo>; envie o ID (a doc recomenda o formato com IDs)");
  } else if (cat.subtipos.length > 0) {
    aviso(o, `${cat.nombre} tem subtipos no catálogo; enviar idSubTipo melhora a classificação`);
  }
  return idTipo;
}

function validarCaracteristicas(imovel: No, idTipo: string | undefined, onde: string) {
  const cs = filho(imovel, "caracteristicas");
  if (!cs) return;
  const o = `${onde} > caracteristicas`;
  for (const f of cs.filhos) if (f.nome !== "caracteristica") erro(o, `tag <${f.nome}> não existe em <caracteristicas>`);
  const lista = filhos(cs, "caracteristica");
  if (lista.length === 0) erro(o, "pelo menos uma <caracteristica> é obrigatória (XSD)");
  const catalogo = idTipo ? CARAC_POR_TIPO.get(idTipo) : undefined;
  const ids = new Set<string>();
  lista.forEach((c, i) => {
    const oc = `${o} > caracteristica[${i + 1}]`;
    tagsPermitidas(c, TAGS_CARAC, oc);
    const id = obrigatorio(c, "id", oc);
    const valor = filho(c, "valor") ? textoDe(filho(c, "valor")) : undefined;
    const idValor = filho(c, "idValor") ? textoDe(filho(c, "idValor")) : undefined;
    if (valor === undefined && idValor === undefined) erro(oc, "exige <valor> ou <idValor> (assert do XSD)");
    if (!id) return;
    if (ids.has(id)) aviso(oc, `característica ${id} repetida no mesmo imóvel`);
    ids.add(id);
    if (!catalogo) return;
    const cat = catalogo.get(id);
    if (!cat) {
      erro(oc, `id "${id}" não existe no catálogo de características do idTipo ${idTipo}`);
      return;
    }
    const tipo = cat.tipoDeCaracteristica.tipo;
    const aberto = tipo === "Campo numerico abierto" || tipo === "Campo abierto";
    if (aberto) {
      if (idValor !== undefined) erro(oc, `${id} (${cat.nombre}) é "${tipo}": use só <valor>, sem <idValor>`);
      if (!valor) erro(oc, `${id} (${cat.nombre}) é "${tipo}": <valor> é obrigatório`);
      else if (tipo === "Campo numerico abierto" && !/^\d+(\.\d+)?$/.test(valor)) {
        erro(oc, `${id} (${cat.nombre}) exige número sem separador de milhar (ponto como decimal); recebido "${valor}"`);
      }
    } else {
      const admitidos = cat.tipoDeCaracteristica.valoresAdmitidos ?? [];
      if (!idValor) erro(oc, `${id} (${cat.nombre}) é "${tipo}": <idValor> é obrigatório (${admitidos.map((a) => `${a.idValor}=${a.nombre}`).join(", ")})`);
      else if (!admitidos.some((a) => a.idValor === idValor)) {
        erro(oc, `idValor "${idValor}" não admitido para ${id} (${admitidos.map((a) => `${a.idValor}=${a.nombre}`).join(", ")})`);
      }
    }
  });
  if (catalogo) {
    for (const [id, nome] of Object.entries(CARAC_SUGERIDAS)) {
      if (catalogo.has(id) && !ids.has(id)) aviso(o, `característica sugerida ausente: ${id} ${nome} (evita warnings de qualidade)`);
    }
  }
}

function validarPrecos(imovel: No, onde: string) {
  const ps = filho(imovel, "precos");
  if (!ps) return;
  const o = `${onde} > precos`;
  const lista = filhos(ps, "preco");
  if (lista.length === 0) erro(o, "pelo menos um <preco> é obrigatório");
  for (const f of ps.filhos) if (f.nome !== "preco") erro(o, `tag <${f.nome}> não existe em <precos>`);
  const ops = new Set<string>();
  lista.forEach((p, i) => {
    const op = `${o} > preco[${i + 1}]`;
    tagsPermitidas(p, ORDEM_PRECO, op);
    ordem(p, ORDEM_PRECO, op);
    const qtd = obrigatorio(p, "quantidade", op);
    const moeda = obrigatorio(p, "moeda", op);
    const operacao = obrigatorio(p, "operacao", op);
    if (qtd !== undefined && qtd !== "") {
      if (!/^\d+$/.test(qtd)) erro(op, `<quantidade> deve ser inteiro sem separadores nem decimais; recebido "${qtd}"`);
      else if (Number(qtd) <= 0) erro(op, "<quantidade> deve ser > 0 (preço 0 não é aceito no Brasil)");
    }
    if (moeda && !MOEDAS.has(moeda)) erro(op, `<moeda> "${moeda}" não está no catálogo (${[...MOEDAS].join(", ")})`);
    if (operacao) {
      if (!OPERACOES.has(operacao)) erro(op, `<operacao> "${operacao}" não está no catálogo (${[...OPERACOES].join(", ")})`);
      if (ops.has(operacao)) erro(op, `<operacao> ${operacao} repetida no mesmo imóvel`);
      ops.add(operacao);
    }
  });
}

function validarUrlImagem(url: string, onde: string) {
  if (!/^https?:\/\/\S+$/i.test(url)) {
    erro(onde, `<urlImagem> não é uma URL http(s) válida: "${url}"`);
    return;
  }
  const caminho = url.split(/[?#]/)[0].toLowerCase();
  const ext = caminho.includes(".") ? caminho.slice(caminho.lastIndexOf(".") + 1) : "";
  if (!EXTENSOES_IMAGEM.includes(ext)) {
    aviso(onde, `extensão ".${ext}" fora de ${EXTENSOES_IMAGEM.join("/")}; confirme o Content-Type real da imagem`);
  }
}

function validarTitulado(no: No, onde: string, obrigatorioTitulo: boolean) {
  const t = filho(no, "titulo");
  if (!t) {
    if (obrigatorioTitulo) erro(onde, "<titulo> é obrigatório");
    return;
  }
  const n = [...textoDe(t)].length;
  if (n < 1 || n > TITULO_MIDIA_MAX) erro(onde, `<titulo> tem ${n} caracteres; permitido 1–${TITULO_MIDIA_MAX}`);
}

function validarMultimidia(imovel: No, onde: string) {
  const m = filho(imovel, "multimidia");
  if (!m) return;
  const o = `${onde} > multimidia`;
  tagsPermitidas(m, ORDEM_MULTIMIDIA, o);
  ordem(m, ORDEM_MULTIMIDIA, o);

  const imagens = filho(m, "imagens");
  if (!imagens) erro(o, "<imagens> é obrigatório");
  else {
    const lista = filhos(imagens, "imagem");
    for (const f of imagens.filhos) if (f.nome !== "imagem") erro(`${o} > imagens`, `tag <${f.nome}> não existe em <imagens>`);
    if (lista.length < IMAGENS_MIN || lista.length > IMAGENS_MAX) {
      erro(`${o} > imagens`, `${lista.length} imagens; o XSD exige ${IMAGENS_MIN}–${IMAGENS_MAX}`);
    }
    const urls = new Set<string>();
    lista.forEach((img, i) => {
      const oi = `${o} > imagens > imagem[${i + 1}]`;
      tagsPermitidas(img, TAGS_IMAGEM, oi);
      const url = obrigatorio(img, "urlImagem", oi);
      if (url) {
        validarUrlImagem(url, oi);
        if (urls.has(url)) aviso(oi, "URL de imagem repetida no mesmo imóvel");
        urls.add(url);
      }
      validarTitulado(img, oi, false);
    });
  }

  const blocos: [string, string, string][] = [
    ["plantas", "planta", "urlImagem"],
    ["videos", "video", "codigoVideo"],
    ["tours360", "tour360", "codigoTour360"],
  ];
  for (const [container, item, chave] of blocos) {
    const c = filho(m, container);
    if (!c) continue;
    const lista = filhos(c, item);
    if (lista.length === 0) erro(`${o} > ${container}`, `<${container}> presente sem nenhum <${item}>`);
    for (const f of c.filhos) if (f.nome !== item) erro(`${o} > ${container}`, `tag <${f.nome}> não existe em <${container}>`);
    lista.forEach((it, i) => {
      const oi = `${o} > ${container} > ${item}[${i + 1}]`;
      tagsPermitidas(it, ORDEM_TITULADO[item], oi);
      ordem(it, ORDEM_TITULADO[item], oi);
      const valor = obrigatorio(it, chave, oi);
      validarTitulado(it, oi, true);
      if (!valor) return;
      if (item === "planta") validarUrlImagem(valor, oi);
      if (item === "video" && !/^[A-Za-z0-9_-]{11}$/.test(valor)) {
        aviso(oi, `<codigoVideo> deve ser só o ID do YouTube (11 caracteres), não a URL; recebido "${valor}"`);
      }
      if (item === "tour360") {
        const semProtocolo = valor.replace(/^https?:\/\//i, "");
        if (!PROVEDORES_TOUR.some((p) => semProtocolo.startsWith(p.url))) {
          aviso(oi, `<codigoTour360> não corresponde a nenhum provedor do catálogo (data/provedores-tour360.json)`);
        }
      }
    });
  }
}

function validarLocalizacao(imovel: No, onde: string) {
  const l = filho(imovel, "localizacao");
  if (!l) return;
  const o = `${onde} > localizacao`;
  tagsPermitidas(l, TAGS_LOCALIZACAO, o);
  const endereco = obrigatorio(l, "endereco", o);
  if (endereco) tamanho(endereco, "endereco", o);
  const mapa = obrigatorio(l, "mostrarMapa", o);
  if (mapa && !MOSTRAR_MAPA.has(mapa)) erro(o, `<mostrarMapa> "${mapa}" inválido (${[...MOSTRAR_MAPA].join(", ")})`);

  const idLoc = textoDe(filho(l, "idLocalidade"));
  const loc = textoDe(filho(l, "localidade"));
  if (!idLoc && !loc) erro(o, "envie <idLocalidade> (recomendado) ou <localidade>");
  if (idLoc) {
    const m = /^V1-([A-Z])-\d+$/.exec(idLoc);
    if (!m) erro(o, `<idLocalidade> "${idLoc}" fora do formato V1-<nível>-<número>`);
    else if (m[1] < "C") erro(o, `<idLocalidade> "${idLoc}" é nível ${m[1]}; publicar exige nível C (cidade) ou inferior`);
    else if (!LOCALIDADES_CONHECIDAS.has(idLoc)) {
      aviso(o, `<idLocalidade> "${idLoc}" não está no snapshot data/localidades-pr.json (fora do PR ou de cidade sem bairros baixados)`);
    } else if (m[1] === "C") {
      aviso(o, "<idLocalidade> no nível de cidade (C); se o bairro existir no catálogo, prefira o nível D");
    }
  }
  if (loc && loc.split(",").length < 3) aviso(o, `<localidade> "${loc}" deveria seguir "Bairro,Cidade,Estado,País"`);
  if (idLoc && loc) aviso(o, "<idLocalidade> e <localidade> juntos: o portal prioriza idLocalidade");

  const cp = textoDe(filho(l, "codigoPostal"));
  if (cp.length > CODIGO_POSTAL_MAX) erro(o, `<codigoPostal> excede ${CODIGO_POSTAL_MAX} caracteres`);

  const lat = textoDe(filho(l, "latitude"));
  const lon = textoDe(filho(l, "longitude"));
  if (lat && !(Number.isFinite(Number(lat)) && Math.abs(Number(lat)) <= 90)) erro(o, `<latitude> "${lat}" fora de -90..90`);
  if (lon && !(Number.isFinite(Number(lon)) && Math.abs(Number(lon)) <= 180)) erro(o, `<longitude> "${lon}" fora de -180..180`);
  if (Boolean(lat) !== Boolean(lon)) erro(o, "envie <latitude> e <longitude> juntas");
  if (!lat && !lon) {
    aviso(o, mapa === "EXACTO" ? "mostrarMapa=EXACTO sem latitude/longitude: o geocoding pode falhar" : "sem latitude/longitude: o portal tenta geocodificar o endereço e pode falhar");
  }
  if (lat && lon && Number(lat) > 0) aviso(o, "latitude positiva: imóveis no Brasil (PR) têm latitude negativa");
  if (lat && lon && Number(lon) > 0) aviso(o, "longitude positiva: imóveis no Brasil têm longitude negativa (o exemplo oficial erra o sinal)");
}

function validarPublicacao(imovel: No, onde: string) {
  const p = filho(imovel, "publicacao");
  if (!p) return;
  const o = `${onde} > publicacao`;
  tagsPermitidas(p, ["tipoPublicacao"], o);
  const plano = obrigatorio(p, "tipoPublicacao", o);
  if (!plano) return;
  if (!PLANOS.has(plano)) erro(o, `<tipoPublicacao> "${plano}" não está no catálogo (${[...PLANOS].join(", ")})`);
  else if (plano.startsWith("DESARROLLOS_")) aviso(o, `${plano} é plano de lançamento; em <Imovel> use HOME/DESTACADO/SIMPLE/…`);
}

function validarPublicador(imovel: No, onde: string) {
  const p = filho(imovel, "publicador");
  if (!p) return;
  const o = `${onde} > publicador`;
  tagsPermitidas(p, TAGS_PUBLICADOR, o);
  obrigatorio(p, "codigoImobiliaria", o);
  for (const tag of ["emailUsuario", "emailContato", "nomeContato", "telefoneContato"]) {
    const f = filho(p, tag);
    if (!f) continue;
    const v = textoDe(f);
    tamanho(v, tag, o);
    if (tag.startsWith("email") && v && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v)) erro(o, `<${tag}> "${v}" não é um e-mail válido`);
  }
}

function validarImovel(imovel: No, indice: number, codigos: Map<string, number>) {
  const codigo = textoDe(filho(imovel, "codigoAnuncio"));
  const onde = `Imovel[${indice}]${codigo ? ` (${codigo})` : ""}`;

  tagsPermitidas(imovel, TAGS_IMOVEL, onde);
  for (const tag of TAGS_IMOVEL) obrigatorio(imovel, tag, onde);

  if (codigo) {
    tamanho(codigo, "codigoAnuncio", onde);
    if (/[^\x00-\x7F]/.test(codigo)) erro(onde, `<codigoAnuncio> "${codigo}" tem acento/caractere não-ASCII`);
    if (/\s/.test(codigo)) aviso(onde, "<codigoAnuncio> com espaço em branco; prefira só letras, números, - e _");
    const anterior = codigos.get(codigo);
    if (anterior) erro(onde, `<codigoAnuncio> "${codigo}" repetido (também em Imovel[${anterior}])`);
    else codigos.set(codigo, indice);
  }
  for (const tag of ["codigoReferencia", "titulo", "descricao"] as const) {
    const v = textoDe(filho(imovel, tag));
    if (v) tamanho(v, tag, onde);
  }

  const idTipo = validarTipo(imovel, onde);
  validarCaracteristicas(imovel, idTipo, onde);
  validarPrecos(imovel, onde);
  validarMultimidia(imovel, onde);
  validarLocalizacao(imovel, onde);
  validarPublicacao(imovel, onde);
  validarPublicador(imovel, onde);
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------

function main() {
  const arquivo = process.argv[2];
  if (!arquivo) {
    console.error("Uso: npx tsx .claude/skills/imovelweb-feed/scripts/validar-feed.ts caminho/para/feed.xml");
    process.exit(2);
  }
  const xml = readFileSync(arquivo, "utf-8");

  const declaracao = /^﻿?<\?xml[^>]*\?>/.exec(xml);
  if (!declaracao) erro("arquivo", 'falta a declaração <?xml version="1.0" encoding="UTF-8"?> na primeira linha');
  else if (!/encoding=["']UTF-8["']/i.test(declaracao[0])) erro("arquivo", "a declaração XML deve usar encoding=\"UTF-8\"");

  const valido = XMLValidator.validate(xml);
  if (valido !== true) {
    erro("arquivo", `XML malformado: ${valido.err.msg} (linha ${valido.err.line})`);
    return relatar();
  }

  const parser = new XMLParser({ preserveOrder: true, ignoreAttributes: false, parseTagValue: false, trimValues: false });
  const raizes = converter(parser.parse(xml) as Bruto[]);
  const raiz = raizes[0];
  if (!raiz || raiz.nome !== "OpenNavent") {
    erro("arquivo", `elemento raiz deve ser <OpenNavent>; encontrado <${raiz?.nome ?? "nenhum"}>`);
    return relatar();
  }
  tagsPermitidas(raiz, ["dataModificacao", "Lancamentos", "Imoveis"], "OpenNavent");
  ordem(raiz, ["dataModificacao", "Lancamentos", "Imoveis"], "OpenNavent");

  const data = obrigatorio(raiz, "dataModificacao", "OpenNavent");
  if (data) {
    if (!/^\d{13}$/.test(data)) {
      erro("OpenNavent", `<dataModificacao> "${data}" deve ser Unix timestamp em milissegundos (13 dígitos); em segundos vira 1970 e anula a proteção contra edições via painel/API`);
    } else if (Number(data) > Date.now() + 24 * 3600 * 1000) {
      aviso("OpenNavent", "<dataModificacao> está no futuro: edições feitas no painel/API seriam sobrescritas pelo XML");
    }
  }
  if (filho(raiz, "Lancamentos")) aviso("OpenNavent", "<Lancamentos> presente: fora do escopo deste validador (não checado)");

  const imoveis = filho(raiz, "Imoveis");
  if (!imoveis) erro("OpenNavent", "<Imoveis> é obrigatório");
  else {
    const lista = filhos(imoveis, "Imovel");
    for (const f of imoveis.filhos) if (f.nome !== "Imovel") erro("Imoveis", `tag <${f.nome}> não existe em <Imoveis>`);
    if (lista.length === 0) {
      erro("Imoveis", "nenhum <Imovel>: o XSD exige ao menos um, e um feed vazio tiraria do ar todos os anúncios da integração");
    }
    const codigos = new Map<string, number>();
    lista.forEach((im, i) => validarImovel(im, i + 1, codigos));
    console.log(`${lista.length} imóvel(is) verificado(s).`);
  }
  relatar();
}

function relatar() {
  for (const a of avisos) console.log(`AVISO  ${a}`);
  for (const e of erros) console.log(`ERRO   ${e}`);
  console.log(`\n${erros.length} erro(s), ${avisos.length} aviso(s).`);
  process.exit(erros.length > 0 ? 1 : 0);
}

main();
