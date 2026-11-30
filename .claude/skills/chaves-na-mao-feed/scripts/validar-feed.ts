/**
 * Validador do feed XML do Chaves na Mão (formato próprio: Document/imoveis/imovel).
 *
 * Valida as regras mecânicas documentadas em
 * `.claude/skills/chaves-na-mao-feed/references/` contra um arquivo XML real:
 * encoding, estrutura, obrigatórios, listas fechadas, tamanhos, formatos de
 * número/data, fotos e itens de área comum/privativa (`data/*.json`).
 *
 * Severidade:
 *   - ERRO  → viola regra explícita da doc. Faz o script sair com código 1.
 *   - AVISO → recomendação ou regra ambígua (ver references/lacunas-e-duvidas.md).
 *             Não falha.
 *
 * Não cobre o que exige rede ou dados externos: se a URL da foto responde,
 * resolução/tamanho da imagem, coerência cidade/UF/CEP. O Chaves na Mão não
 * publica validador oficial.
 *
 * Uso:
 *   npx tsx .claude/skills/chaves-na-mao-feed/scripts/validar-feed.ts caminho/para/feed.xml
 */

import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { XMLParser, XMLValidator } from "fast-xml-parser";
import { z } from "zod";

// ---------------------------------------------------------------------------
// Listas fechadas (ver references/campos-do-imovel.md e tipos-e-estados.md)
// ---------------------------------------------------------------------------

const TIPOS_POR_FINALIDADE: Record<string, readonly string[]> = {
  RE: [
    "Apartamento",
    "Casa / Sobrado",
    "Casa / Sobrado em Condomínio",
    "Cobertura",
    "Flat",
    "Kitnet / Stúdio",
    "Loft",
    "Sítio / Chácara",
    "Terreno / Lote",
    "Terreno em Condomínio",
  ],
  CO: [
    "Barracão / Galpão",
    "Casa / Sobrado Comercial",
    "Conj. Comercial / Sala",
    "Consultório",
    "Edifício",
    "Fazenda",
    "Garagem",
    "Loja / Comércio",
    "Terreno comercial",
  ],
};

const UFS = [
  "AC", "AL", "AP", "AM", "BA", "CE", "DF", "ES", "GO", "MA", "MT", "MS", "MG", "PA",
  "PB", "PR", "PE", "PI", "RJ", "RN", "RS", "RO", "RR", "SC", "SP", "SE", "TO",
] as const;

/**
 * Nome do `tipo` no XML → nome usado nas listas de itens de área, quando
 * diferem. Equivalências prováveis, não confirmadas (ver lacunas-e-duvidas.md).
 */
const TIPO_PARA_LISTA_DE_AREAS: Record<string, string> = {
  "Barracão / Galpão": "Galpão / Depósito",
  "Edifício": "Prédio",
};

/** Ordem do exemplo oficial (imovel.html). Todas devem estar presentes. */
const TAGS_IMOVEL = [
  "referencia", "codigo_cliente", "link_cliente", "titulo", "transacao", "transacao2",
  "finalidade", "finalidade2", "destaque", "tipo", "tipo2", "valor", "valor_locacao",
  "valor_iptu", "valor_condominio", "area_total", "area_util", "conservacao", "quartos",
  "suites", "garagem", "banheiro", "closet", "salas", "despensa", "bar", "cozinha",
  "quarto_empregada", "escritorio", "area_servico", "lareira", "varanda", "lavanderia",
  "aceita_pet", "estado", "cidade", "bairro", "cep", "endereco", "numero", "complemento",
  "esconder_endereco_imovel", "descritivo", "fotos_imovel", "data_atualizacao", "latitude",
  "longitude", "video", "tour_360", "area_comum", "area_privativa", "aceita_troca",
  "periodo_locacao",
] as const;

const OBRIGATORIAS = [
  "referencia", "transacao", "finalidade", "destaque", "tipo", "valor",
  "estado", "cidade", "bairro", "descritivo",
] as const;

const INTEIROS_LARGURA: Record<string, number> = {
  quartos: 3, garagem: 3, banheiro: 3,
  suites: 2, closet: 2, salas: 2, despensa: 2, bar: 2, cozinha: 2, quarto_empregada: 2,
  escritorio: 2, area_servico: 2, lareira: 2, varanda: 2, lavanderia: 2,
};

const FLAGS_0_1 = ["destaque", "esconder_endereco_imovel", "aceita_troca", "aceita_pet"] as const;
const FLOATS = ["valor", "valor_locacao", "valor_iptu", "valor_condominio", "area_total", "area_util"] as const;
// `cep` (máx. 9) não entra aqui: o formato 8 dígitos / 00000-000 já garante o tamanho.
const TAMANHO_MAXIMO: Record<string, number> = { endereco: 200, numero: 10, complemento: 50 };

const DESCRITIVO_MAX = 3000;
const FOTOS_MAX = 30;
const FOTOS_MIN_RECOMENDADO = 5;
const EXTENSOES_FOTO = ["jpg", "jpeg", "png", "webp"];

// ---------------------------------------------------------------------------
// Listas de itens de área (data/*.json)
// ---------------------------------------------------------------------------

const ListaDeAreasSchema = z.object({
  tipos_suportados: z.array(z.string()),
  itens: z.record(z.string(), z.array(z.number().int().nonnegative())),
});

type ListaDeAreas = { nomes: Set<string>; porMinusculo: Map<string, string>; suporte: Map<string, Set<string>> };

function carregarLista(arquivo: string): ListaDeAreas {
  const caminho = fileURLToPath(new URL(`../data/${arquivo}`, import.meta.url));
  const dados = ListaDeAreasSchema.parse(JSON.parse(readFileSync(caminho, "utf-8")));
  const nomes = new Set<string>();
  const porMinusculo = new Map<string, string>();
  const suporte = new Map<string, Set<string>>();
  for (const nome of Object.keys(dados.itens)) {
    nomes.add(nome);
    porMinusculo.set(nome.toLocaleLowerCase("pt-BR"), nome);
    suporte.set(nome, new Set(dados.itens[nome].map((i) => dados.tipos_suportados[i])));
  }
  return { nomes, porMinusculo, suporte };
}

// ---------------------------------------------------------------------------
// Helpers de parsing
// ---------------------------------------------------------------------------

type No = Record<string, unknown>;

function asArray<T>(value: T | T[] | undefined): T[] {
  if (value === undefined) return [];
  return Array.isArray(value) ? value : [value];
}

function isNo(value: unknown): value is No {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

/** Texto de um nó: string pura, CDATA (`__cdata`) ou `#text`. Tag vazia → "". */
function textOf(node: unknown): string | undefined {
  if (node === undefined || node === null) return undefined;
  if (typeof node === "string" || typeof node === "number" || typeof node === "boolean") {
    return String(node).trim();
  }
  if (isNo(node)) {
    const partes: string[] = [];
    for (const chave of ["#text", "__cdata"]) {
      for (const parte of asArray(node[chave])) partes.push(String(parte));
    }
    return partes.join("").trim();
  }
  return undefined;
}

function temCdata(node: unknown): boolean {
  return isNo(node) && node["__cdata"] !== undefined;
}

// ---------------------------------------------------------------------------
// Coleta de erros e avisos
// ---------------------------------------------------------------------------

type Ocorrencia = { referencia: string; mensagem: string };

class Coletor {
  private erros: Ocorrencia[] = [];
  private avisos: Ocorrencia[] = [];

  erro(referencia: string, mensagem: string) {
    this.erros.push({ referencia, mensagem });
  }

  aviso(referencia: string, mensagem: string) {
    this.avisos.push({ referencia, mensagem });
  }

  get totalErros() {
    return this.erros.length;
  }

  private imprimirGrupo(titulo: string, lista: Ocorrencia[]) {
    const porReferencia = new Map<string, string[]>();
    for (const { referencia, mensagem } of lista) {
      const atual = porReferencia.get(referencia) ?? [];
      atual.push(mensagem);
      porReferencia.set(referencia, atual);
    }
    console.log(`${titulo}\n`);
    porReferencia.forEach((mensagens, referencia) => {
      console.log(`  ${referencia}:`);
      for (const mensagem of mensagens) console.log(`    - ${mensagem}`);
    });
    console.log("");
  }

  imprimir() {
    if (this.erros.length > 0) this.imprimirGrupo(`❌ ${this.erros.length} erro(s):`, this.erros);
    if (this.avisos.length > 0) this.imprimirGrupo(`⚠️  ${this.avisos.length} aviso(s):`, this.avisos);
    if (this.erros.length === 0 && this.avisos.length === 0) {
      console.log("✅ Nenhum erro ou aviso encontrado.");
    } else if (this.erros.length === 0) {
      console.log("✅ Nenhum erro (só avisos).");
    }
  }
}

// ---------------------------------------------------------------------------
// Validações de arquivo
// ---------------------------------------------------------------------------

function validarEncoding(bytes: Buffer, coletor: Coletor): string | undefined {
  let raw: string;
  try {
    raw = new TextDecoder("utf-8", { fatal: true }).decode(bytes);
  } catch {
    coletor.erro("(arquivo)", "Arquivo não é UTF-8 válido (ver references/estrutura-e-encoding.md)");
    return undefined;
  }
  if (raw.charCodeAt(0) === 0xfeff) {
    coletor.aviso("(arquivo)", "Arquivo começa com BOM UTF-8. Prefira gerar sem BOM.");
    raw = raw.slice(1);
  }
  const primeiraLinha = raw.split(/\r?\n/, 1)[0] ?? "";
  const match = primeiraLinha.match(/^<\?xml\s+version="1\.0"\s+encoding="([^"]+)"\s*\?>/);
  if (!match) {
    coletor.erro(
      "(arquivo)",
      'Primeira linha deve ser <?xml version="1.0" encoding="UTF-8"?> (ver references/estrutura-e-encoding.md)',
    );
  } else if (match[1].toUpperCase() !== "UTF-8") {
    coletor.erro("(arquivo)", `Encoding "${match[1]}" não aceito. O Chaves na Mão exige UTF-8.`);
  }
  return raw;
}

// ---------------------------------------------------------------------------
// Validações de campo
// ---------------------------------------------------------------------------

function validarFloat(valor: string, campo: string, ref: string, coletor: Coletor) {
  if (/^\d+(\.\d+)?$/.test(valor)) return;
  if (/^\d{1,3}(\.\d{3})+(,\d+)?$/.test(valor) || /^\d+,\d+$/.test(valor)) {
    coletor.erro(ref, `<${campo}> "${valor}" usa vírgula ou separador de milhar. Use ponto decimal, ex: 350000.00`);
  } else {
    coletor.erro(ref, `<${campo}> "${valor}" não é um número válido (float com ponto decimal, sem símbolos)`);
  }
}

function validarDataHora(valor: string, campo: string, ref: string, coletor: Coletor) {
  const match = valor.match(/^(\d{4})-(\d{2})-(\d{2}) (\d{2}):(\d{2}):(\d{2})$/);
  if (!match) {
    coletor.erro(ref, `<${campo}> "${valor}" deve estar no formato AAAA-MM-DD HH:MM:SS (com espaço, sem T/fuso)`);
    return;
  }
  const [, a, m, d, h, mi, s] = match.map(Number);
  const data = new Date(Date.UTC(a, m - 1, d, h, mi, s));
  if (
    data.getUTCFullYear() !== a || data.getUTCMonth() !== m - 1 || data.getUTCDate() !== d ||
    h > 23 || mi > 59 || s > 59
  ) {
    coletor.erro(ref, `<${campo}> "${valor}" não é uma data/hora válida`);
  }
}

function hostPrivado(host: string): boolean {
  const h = host.replace(/^\[|\]$/g, "").toLowerCase();
  if (h === "localhost" || h.endsWith(".localhost") || h === "::1") return true;
  const ip = h.match(/^(\d+)\.(\d+)\.(\d+)\.(\d+)$/);
  if (!ip) return false;
  const [a, b] = [Number(ip[1]), Number(ip[2])];
  return a === 10 || a === 127 || a === 0 || (a === 169 && b === 254) ||
    (a === 172 && b >= 16 && b <= 31) || (a === 192 && b === 168);
}

function validarFotos(node: unknown, ref: string, coletor: Coletor) {
  if (node === undefined) return; // ausência já reportada como tag faltante
  const conteudo = textOf(node);
  if (!isNo(node)) {
    if (conteudo) coletor.erro(ref, "<fotos_imovel> deve conter elementos <foto>, não texto");
    coletor.aviso(ref, `Imóvel sem fotos. Mínimo recomendado: ${FOTOS_MIN_RECOMENDADO}.`);
    return;
  }
  const fotos = asArray(node["foto"]);
  if (fotos.length > FOTOS_MAX) {
    coletor.erro(ref, `<fotos_imovel> tem ${fotos.length} fotos. Máximo: ${FOTOS_MAX}.`);
  } else if (fotos.length < FOTOS_MIN_RECOMENDADO) {
    coletor.aviso(ref, `<fotos_imovel> tem ${fotos.length} foto(s). Mínimo recomendado: ${FOTOS_MIN_RECOMENDADO}.`);
  }
  const vistas = new Set<string>();
  fotos.forEach((foto, i) => {
    const pos = `<foto> #${i + 1}`;
    if (!isNo(foto)) {
      coletor.erro(ref, `${pos}: <url> deve ser elemento filho de <foto> (não texto solto nem atributo)`);
      return;
    }
    const url = textOf(foto["url"]);
    if (!url) {
      coletor.erro(ref, `${pos}: <url> ausente ou vazia (obrigatória)`);
    } else {
      let parsed: URL | undefined;
      try {
        parsed = new URL(url);
      } catch {
        coletor.erro(ref, `${pos}: <url> "${url}" não é uma URL absoluta válida`);
      }
      if (parsed) {
        if (parsed.protocol !== "https:" && parsed.protocol !== "http:") {
          coletor.erro(ref, `${pos}: <url> deve ser http(s), recebido "${parsed.protocol}"`);
        } else if (parsed.protocol === "http:") {
          coletor.aviso(ref, `${pos}: <url> usa http. Prefira HTTPS.`);
        }
        if (hostPrivado(parsed.hostname)) {
          coletor.erro(ref, `${pos}: <url> aponta para localhost/IP privado (${parsed.hostname}). Deve ser pública.`);
        }
        const ext = parsed.pathname.match(/\.([a-z0-9]+)$/i)?.[1]?.toLowerCase();
        if (!ext) {
          coletor.aviso(ref, `${pos}: <url> sem extensão. Confirme que responde JPEG/PNG/WEBP diretamente.`);
        } else if (!EXTENSOES_FOTO.includes(ext)) {
          coletor.erro(ref, `${pos}: extensão ".${ext}" não aceita. Use ${EXTENSOES_FOTO.join(", ")}.`);
        }
      }
      if (vistas.has(url)) coletor.aviso(ref, `${pos}: <url> repetida no mesmo imóvel`);
      vistas.add(url);
    }
    const data = textOf(foto["data_atualizacao"]);
    if (data) validarDataHora(data, "foto/data_atualizacao", ref, coletor);
  });
}

function validarVideoOuTour(valor: string, campo: "video" | "tour_360", ref: string, coletor: Coletor) {
  if (/<\s*iframe/i.test(valor)) {
    coletor.erro(ref, `<${campo}> contém <iframe>. Envie o link que abre no navegador, não código de embed.`);
    return;
  }
  let url: URL;
  try {
    url = new URL(valor);
  } catch {
    coletor.erro(ref, `<${campo}> "${valor}" não é uma URL válida`);
    return;
  }
  if (campo === "video") {
    const host = url.hostname.replace(/^www\.|^m\./, "");
    if (host !== "youtube.com" && host !== "youtu.be") {
      coletor.aviso(ref, `<video> não é link do YouTube (${url.hostname}). A doc só cita YouTube.`);
    }
    if (url.pathname.startsWith("/embed/")) {
      coletor.aviso(ref, "<video> é URL de embed (/embed/). Use youtube.com/watch?v=... ou youtu.be/...");
    }
  }
}

function validarDescritivo(node: unknown, ref: string, coletor: Coletor) {
  const texto = textOf(node);
  if (!texto) return; // obrigatoriedade já checada
  const tamanho = Array.from(texto).length;
  if (tamanho > DESCRITIVO_MAX) {
    coletor.erro(ref, `<descritivo> tem ${tamanho} caracteres. Máximo: ${DESCRITIVO_MAX}.`);
  }
  if (!temCdata(node)) {
    coletor.aviso(ref, "<descritivo> sem CDATA. A doc recomenda <![CDATA[ ... ]]>.");
  }
  const letras = texto.replace(/<[^>]*>/g, "").match(/\p{L}/gu) ?? [];
  const maiusculas = letras.filter((c) => c !== c.toLocaleLowerCase("pt-BR")).length;
  if (letras.length >= 20 && maiusculas / letras.length > 0.7) {
    coletor.aviso(ref, "<descritivo> está quase todo em MAIÚSCULAS. A doc pede para evitar.");
  }
  const tags = texto.match(/<\s*([a-z][a-z0-9]*)\b/gi) ?? [];
  const naoBr = tags.filter((t) => !/^<\s*br$/i.test(t));
  if (naoBr.length > 0) {
    coletor.aviso(ref, `<descritivo> contém HTML além de <br> (${naoBr.slice(0, 3).join(", ")}). Evite HTML complexo.`);
  }
}

function itensDeArea(node: unknown, campo: string, ref: string, coletor: Coletor): string[] {
  if (node === undefined) return [];
  if (!isNo(node)) {
    if (textOf(node)) coletor.erro(ref, `<${campo}> deve conter elementos <item>, não texto solto`);
    return [];
  }
  const itens = asArray(node["item"]).map((i) => textOf(i) ?? "");
  if (itens.length === 0) {
    coletor.erro(ref, `<${campo}> com conteúdo precisa de pelo menos um <item>. Sem itens, use <${campo}/>.`);
  }
  return itens;
}

function validarAreas(
  imovel: No,
  tiposDoImovel: string[],
  listas: { comum: ListaDeAreas; privativa: ListaDeAreas },
  ref: string,
  coletor: Coletor,
) {
  const tiposNaLista = tiposDoImovel.map((t) => TIPO_PARA_LISTA_DE_AREAS[t] ?? t);
  const porCampo = {
    area_comum: { itens: itensDeArea(imovel["area_comum"], "area_comum", ref, coletor), lista: listas.comum },
    area_privativa: { itens: itensDeArea(imovel["area_privativa"], "area_privativa", ref, coletor), lista: listas.privativa },
  };

  for (const [campo, { itens, lista }] of Object.entries(porCampo)) {
    const vistos = new Set<string>();
    for (const item of itens) {
      if (!item) {
        coletor.erro(ref, `<${campo}><item> vazio`);
        continue;
      }
      if (vistos.has(item)) coletor.aviso(ref, `<${campo}> repete o item "${item}"`);
      vistos.add(item);
      if (!lista.nomes.has(item)) {
        const sugestao = lista.porMinusculo.get(item.toLocaleLowerCase("pt-BR"));
        coletor.erro(
          ref,
          `<${campo}> item "${item}" não existe na lista oficial` +
            (sugestao ? `. Grafia correta: "${sugestao}"` : " (ver data/ e references/areas-comum-e-privativa.md)"),
        );
        continue;
      }
      const suportados = lista.suporte.get(item);
      if (suportados && tiposNaLista.length > 0 && !tiposNaLista.some((t) => suportados.has(t))) {
        coletor.aviso(ref, `<${campo}> item "${item}" não é listado como suportado para o tipo "${tiposDoImovel.join(" / ")}"`);
      }
    }
  }

  const piscinas = (itens: string[]) => itens.filter((i) => /piscina/i.test(i));
  const pc = piscinas(porCampo.area_comum.itens);
  const pp = piscinas(porCampo.area_privativa.itens);
  if (pc.length > 0 && pp.length > 0) {
    coletor.erro(
      ref,
      `Piscina informada em <area_comum> (${pc.join(", ")}) e em <area_privativa> (${pp.join(", ")}). A doc permite só uma das duas.`,
    );
  }
}

function validarImovel(
  imovelRaw: unknown,
  indice: number,
  listas: { comum: ListaDeAreas; privativa: ListaDeAreas },
  coletor: Coletor,
): string | undefined {
  if (!isNo(imovelRaw)) {
    coletor.erro(`(imovel #${indice + 1})`, "<imovel> vazio ou com texto solto");
    return undefined;
  }
  const imovel = imovelRaw;
  const referencia = textOf(imovel["referencia"]);
  const ref = referencia ? `referencia=${referencia}` : `(imovel #${indice + 1}, sem referencia)`;
  const conhecidas = new Set<string>(TAGS_IMOVEL);

  // Tags desconhecidas (inclui erro de caixa: <Tipo> em vez de <tipo>)
  for (const chave of Object.keys(imovel)) {
    if (chave === "#text" || chave === "__cdata") continue;
    if (!conhecidas.has(chave)) {
      const caixa = TAGS_IMOVEL.find((t) => t === chave.toLowerCase());
      coletor.aviso(ref, `Tag desconhecida <${chave}>` + (caixa ? ` (tags são case-sensitive: use <${caixa}>)` : ""));
    }
  }

  // Tags repetidas (exceto as que são blocos)
  for (const tag of TAGS_IMOVEL) {
    if (Array.isArray(imovel[tag])) coletor.erro(ref, `<${tag}> aparece mais de uma vez no mesmo <imovel>`);
  }

  // Presença: obrigatórias (erro) e "todas as tags presentes" (aviso)
  const valor = (tag: string) => (Array.isArray(imovel[tag]) ? undefined : textOf(imovel[tag])) ?? "";
  for (const tag of OBRIGATORIAS) {
    if (!valor(tag)) coletor.erro(ref, `<${tag}> ausente ou vazio (obrigatório)`);
  }
  const faltando = TAGS_IMOVEL.filter((t) => !(t in imovel) && !(OBRIGATORIAS as readonly string[]).includes(t));
  if (faltando.length > 0) {
    coletor.aviso(ref, `Tags opcionais ausentes (a doc pede todas presentes, mesmo vazias): ${faltando.join(", ")}`);
  }

  // Transação
  const transacao = valor("transacao");
  const transacao2 = valor("transacao2");
  for (const [tag, v] of [["transacao", transacao], ["transacao2", transacao2]] as const) {
    if (v && v !== "V" && v !== "L") coletor.erro(ref, `<${tag}> "${v}" inválido. Valores aceitos: V, L.`);
  }
  if (transacao2 && transacao2 === transacao) {
    coletor.erro(ref, `<transacao2> igual a <transacao> ("${transacao}"). Deixe vazio se houver só uma transação.`);
  }
  const duasTransacoes = Boolean(transacao && transacao2 && transacao !== transacao2);
  if (duasTransacoes && transacao === "L") {
    coletor.aviso(ref, "Venda+locação com transacao=L/transacao2=V não é documentado. Use transacao=V, transacao2=L.");
  }
  const valorLocacao = valor("valor_locacao");
  if (valorLocacao && !duasTransacoes) {
    coletor.erro(ref, "<valor_locacao> só deve ser usado quando o imóvel está em venda E locação (transacao2 preenchida)");
  }
  if (duasTransacoes && !valorLocacao) {
    coletor.aviso(ref, "Imóvel em venda+locação sem <valor_locacao>. <valor> é o de venda; o aluguel não será exibido.");
  }
  const temLocacao = transacao === "L" || transacao2 === "L";
  const periodo = valor("periodo_locacao");
  if (periodo) {
    if (!/^[1-4]$/.test(periodo)) {
      coletor.erro(ref, `<periodo_locacao> "${periodo}" inválido. 1=mês, 2=dia, 3=ano, 4=semana.`);
    }
    if (!temLocacao) coletor.erro(ref, "<periodo_locacao> só deve ser enviado para imóvel em locação");
  } else if (temLocacao) {
    coletor.aviso(ref, "Imóvel em locação sem <periodo_locacao> (1=mês, 2=dia, 3=ano, 4=semana)");
  }

  // Finalidade e tipo
  const finalidade = valor("finalidade");
  const finalidade2 = valor("finalidade2");
  const tipo = valor("tipo");
  const tipo2 = valor("tipo2");
  for (const [tag, v] of [["finalidade", finalidade], ["finalidade2", finalidade2]] as const) {
    if (v && !(v in TIPOS_POR_FINALIDADE)) coletor.erro(ref, `<${tag}> "${v}" inválido. Valores aceitos: RE, CO.`);
  }
  const checarTipo = (tagTipo: string, t: string, tagFin: string, f: string) => {
    if (!t) return;
    const lista = TIPOS_POR_FINALIDADE[f];
    if (!f) {
      coletor.erro(ref, `<${tagTipo}> "${t}" informado sem <${tagFin}>`);
    } else if (lista && !lista.includes(t)) {
      const outra = Object.keys(TIPOS_POR_FINALIDADE).find((k) => TIPOS_POR_FINALIDADE[k].includes(t));
      const parecido = Object.values(TIPOS_POR_FINALIDADE).flat()
        .find((x) => x.toLocaleLowerCase("pt-BR") === t.toLocaleLowerCase("pt-BR"));
      coletor.erro(
        ref,
        `<${tagTipo}> "${t}" não pertence à lista de ${tagFin}=${f}` +
          (outra ? ` (é um tipo ${outra})` : parecido ? `. Grafia correta: "${parecido}"` : " (ver references/tipos-e-estados.md)"),
      );
    }
  };
  checarTipo("tipo", tipo, "finalidade", finalidade);
  checarTipo("tipo2", tipo2, "finalidade2", finalidade2);
  if (finalidade2 && !tipo2) coletor.aviso(ref, "<finalidade2> preenchida sem <tipo2>");
  if (finalidade2 && finalidade2 === finalidade) {
    coletor.aviso(ref, `<finalidade2> igual a <finalidade> ("${finalidade}"). Deixe vazio se houver só uma.`);
  }

  // Flags, inteiros, floats, tamanhos
  for (const tag of FLAGS_0_1) {
    const v = valor(tag);
    if (v && v !== "0" && v !== "1") coletor.erro(ref, `<${tag}> "${v}" inválido. Use 0 ou 1.`);
  }
  const conservacao = valor("conservacao");
  if (conservacao && conservacao !== "N" && conservacao !== "U") {
    coletor.erro(ref, `<conservacao> "${conservacao}" inválido. Use N (novo) ou U (usado).`);
  }
  for (const [tag, largura] of Object.entries(INTEIROS_LARGURA)) {
    const v = valor(tag);
    if (v && !new RegExp(`^\\d{1,${largura}}$`).test(v)) {
      coletor.erro(ref, `<${tag}> "${v}" deve ser inteiro não negativo com até ${largura} dígito(s)`);
    }
  }
  for (const tag of FLOATS) {
    const v = valor(tag);
    if (v) validarFloat(v, tag, ref, coletor);
  }
  if (valor("valor") && Number(valor("valor")) === 0) coletor.aviso(ref, "<valor> é 0");
  for (const [tag, max] of Object.entries(TAMANHO_MAXIMO)) {
    const v = valor(tag);
    if (v && Array.from(v).length > max) {
      coletor.erro(ref, `<${tag}> tem ${Array.from(v).length} caracteres. Máximo: ${max}.`);
    }
  }

  // Localização
  const estado = valor("estado");
  if (estado && !(UFS as readonly string[]).includes(estado)) {
    coletor.erro(ref, `<estado> "${estado}" inválido. Use a sigla da UF em maiúsculas (ex: PR).`);
  }
  const cep = valor("cep");
  if (cep && !/^(\d{8}|\d{5}-\d{3})$/.test(cep)) {
    coletor.erro(ref, `<cep> "${cep}" inválido. Use 8 dígitos ou o formato 00000-000.`);
  }
  const endereco = valor("endereco");
  if (endereco && /,\s*\d+\s*$/.test(endereco)) {
    coletor.aviso(ref, `<endereco> "${endereco}" parece incluir o número. Envie só o logradouro (número vai em <numero>).`);
  }
  const lat = valor("latitude");
  const lng = valor("longitude");
  if (lat || lng) {
    const nLat = Number(lat);
    const nLng = Number(lng);
    if (!lat || !lng) {
      coletor.aviso(ref, "Envie <latitude> e <longitude> juntas");
    } else if (!/^-?\d+(\.\d+)?$/.test(lat) || !/^-?\d+(\.\d+)?$/.test(lng)) {
      coletor.erro(ref, `<latitude>/<longitude> devem ser decimais com ponto (recebido "${lat}", "${lng}")`);
    } else if (Math.abs(nLat) > 90 || Math.abs(nLng) > 180) {
      coletor.erro(ref, `<latitude> "${lat}" / <longitude> "${lng}" fora do intervalo válido`);
    } else {
      const noBrasil = (la: number, lo: number) => la >= -34 && la <= 6 && lo >= -74 && lo <= -34;
      if (!noBrasil(nLat, nLng)) {
        coletor.aviso(
          ref,
          noBrasil(nLng, nLat)
            ? "<latitude> e <longitude> parecem invertidas (o exemplo da doc também está invertido)"
            : "Coordenadas fora do Brasil",
        );
      }
    }
  }

  // Datas, mídia, texto, áreas
  const dataAtualizacao = valor("data_atualizacao");
  if (dataAtualizacao) validarDataHora(dataAtualizacao, "data_atualizacao", ref, coletor);
  const linkCliente = valor("link_cliente");
  if (linkCliente && !/^https?:\/\//i.test(linkCliente)) {
    coletor.aviso(ref, `<link_cliente> "${linkCliente}" não parece uma URL http(s)`);
  }
  validarFotos(imovel["fotos_imovel"], ref, coletor);
  const video = valor("video");
  if (video) validarVideoOuTour(video, "video", ref, coletor);
  const tour = valor("tour_360");
  if (tour) validarVideoOuTour(tour, "tour_360", ref, coletor);
  if (!Array.isArray(imovel["descritivo"])) validarDescritivo(imovel["descritivo"], ref, coletor);
  // Só tipos válidos para a própria finalidade: tipo inválido já gerou erro
  // e não deve virar uma cascata de avisos de suporte por item.
  const tiposValidos = [
    [tipo, finalidade],
    [tipo2, finalidade2],
  ].filter(([t, f]) => t && TIPOS_POR_FINALIDADE[f]?.includes(t)).map(([t]) => t);
  validarAreas(imovel, tiposValidos, listas, ref, coletor);

  return referencia;
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------

function main() {
  const caminho = process.argv[2];
  if (!caminho) {
    console.error("Uso: npx tsx validar-feed.ts caminho/para/feed.xml");
    process.exit(2);
  }

  const coletor = new Coletor();
  const raw = validarEncoding(readFileSync(caminho), coletor);
  if (raw === undefined) {
    coletor.imprimir();
    process.exit(1);
  }

  const bemFormado = XMLValidator.validate(raw);
  if (bemFormado !== true) {
    const { msg, line, col } = bemFormado.err;
    coletor.erro("(arquivo)", `XML mal formado: ${msg} (linha ${line}, coluna ${col})`);
    coletor.imprimir();
    process.exit(1);
  }

  const parser = new XMLParser({
    ignoreAttributes: true,
    parseTagValue: false,
    cdataPropName: "__cdata",
    isArray: (name, jpath) => ["Document.imoveis.imovel", "Document.imoveis.imovel.fotos_imovel.foto"].includes(String(jpath)) ||
      (name === "item" && /\.area_(comum|privativa)\.item$/.test(String(jpath))),
  });
  const parsed = parser.parse(raw) as No;

  const raizes = Object.keys(parsed).filter((k) => k !== "?xml");
  if (!raizes.includes("Document")) {
    const caixa = raizes.find((r) => r.toLowerCase() === "document");
    coletor.erro(
      "(arquivo)",
      `Raiz <Document> ausente` + (caixa ? ` (encontrado <${caixa}>; tags são case-sensitive)` : ` (encontrado: ${raizes.join(", ") || "nada"})`),
    );
    coletor.imprimir();
    process.exit(1);
  }
  if (raizes.length > 1 || textOf(parsed["?xml"])) {
    coletor.erro("(arquivo)", `Conteúdo fora de <Document>: ${raizes.filter((r) => r !== "Document").join(", ")}`);
  }

  const documento = parsed["Document"];
  if (!isNo(documento) || !isNo(documento["imoveis"])) {
    coletor.erro("(arquivo)", "<imoveis> ausente dentro de <Document>, ou com texto solto");
    coletor.imprimir();
    process.exit(1);
  }
  const extrasDocumento = Object.keys(documento).filter((k) => k !== "imoveis");
  if (extrasDocumento.length > 0) {
    coletor.aviso("(arquivo)", `Elementos não documentados dentro de <Document>: ${extrasDocumento.join(", ")}`);
  }
  const imoveisNo = documento["imoveis"];
  if (textOf(imoveisNo["#text"])) coletor.erro("(arquivo)", "<imoveis> não pode conter texto solto");
  const imoveis = asArray(imoveisNo["imovel"]);

  if (imoveis.length === 0) {
    coletor.erro("(arquivo)", "Nenhum <imovel> dentro de <imoveis> (mínimo 1)");
  } else {
    const listas = { comum: carregarLista("areas-comuns.json"), privativa: carregarLista("areas-privativas.json") };
    const referencias = imoveis.map((imovel, i) => validarImovel(imovel, i, listas, coletor));
    const contagem = new Map<string, number>();
    for (const r of referencias) if (r) contagem.set(r, (contagem.get(r) ?? 0) + 1);
    contagem.forEach((n, r) => {
      if (n > 1) coletor.erro(`referencia=${r}`, `<referencia> duplicada ${n}x. É a chave de integração e deve ser única.`);
    });
  }

  coletor.imprimir();
  process.exit(coletor.totalErros > 0 ? 1 : 0);
}

main();
