import { SITE_URL, absoluteUrl } from "@/lib/site";
import { getYoutubeVideoId } from "@/lib/youtube";
import {
  CNM_CONDO_TIPOS,
  CNM_IMAGE_EXTENSIONS,
  CNM_LIMITS,
} from "./chavesnamao-limits";
import { cnmExclusionReason, cnmUf } from "./chavesnamao-rules";
import { imageMedia, plainText, virtualTourUrlIssue, youtubeUrlIssue } from "./rules";
import { cdata, countInt, escapeXml } from "./xml";
import type { FeedBuildResult, FeedExclusion, FeedProperty } from "./types";

/**
 * Gera o XML no formato próprio do Chaves na Mão
 * (`<Document>/<imoveis>/<imovel>`). Regras na skill `chaves-na-mao-feed`.
 *
 * Decisões que a doc deixa em aberto (ver `lacunas-e-duvidas.md` da skill):
 * - Todas as 53 tags são emitidas, vazias quando não há valor, na ordem do
 *   exemplo oficial.
 * - `destaque` é sempre 0: destaque pode consumir cota paga do plano.
 * - `valor_iptu` vai **anual** (mensal × 12). A doc não diz o período; anual
 *   é o padrão de mercado. Não confirmado pelo portal.
 * - Endereço: o portal só sabe mostrar ou esconder o endereço inteiro, então
 *   `display_address` vira: All -> tudo; Street -> rua sem número/complemento;
 *   Neighborhood -> `esconder_endereco_imovel=1` e nada que localize o imóvel.
 */

const { MAX_PHOTOS, MAX_DESCRIPTIVO, MAX_ENDERECO, MAX_NUMERO, MAX_COMPLEMENTO } = CNM_LIMITS;

type TagValue = string | number | null | undefined;

/** Tag de texto simples, escapada. Vazia vira `<tag/>`. */
function tag(name: string, value: TagValue): string {
  if (value === null || value === undefined || value === "") return `<${name}/>`;
  return `<${name}>${escapeXml(String(value))}</${name}>`;
}

/** Tag com conteúdo XML já montado (blocos e CDATA). */
function rawTag(name: string, inner: string): string {
  return inner ? `<${name}>${inner}</${name}>` : `<${name}/>`;
}

/** Float com ponto decimal e duas casas, sem separador de milhar. */
function money(value: number | null | undefined): string | null {
  if (value === null || value === undefined || !Number.isFinite(value) || value < 0) return null;
  return value.toFixed(2);
}

function area(value: number | null | undefined): string | null {
  if (value === null || value === undefined || !Number.isFinite(value) || value <= 0) return null;
  return value.toFixed(2);
}

/** Valor anual do IPTU (ver comentário do módulo). */
function annualIptu(property: FeedProperty): string | null {
  const iptu = property.iptu;
  if (iptu === null || iptu === undefined || iptu <= 0) return null;
  return money(property.iptu_period === "Monthly" ? iptu * 12 : iptu);
}

/** Corta no limite; para campos curtos de endereço, onde truncar é aceitável. */
function clip(value: string | null | undefined, max: number): string | null {
  const trimmed = (value ?? "").trim();
  return trimmed ? trimmed.slice(0, max) : null;
}

const SAO_PAULO_FORMAT = new Intl.DateTimeFormat("sv-SE", {
  timeZone: "America/Sao_Paulo",
  year: "numeric",
  month: "2-digit",
  day: "2-digit",
  hour: "2-digit",
  minute: "2-digit",
  second: "2-digit",
  hourCycle: "h23",
});

/** `AAAA-MM-DD HH:MM:SS` no horário de Brasília (a doc não aceita fuso). */
function cnmDate(iso: string | null | undefined): string | null {
  if (!iso) return null;
  const date = new Date(iso);
  if (Number.isNaN(date.getTime())) return null;
  return SAO_PAULO_FORMAT.format(date);
}

/** URL absoluta da foto, ou null se o formato não for aceito pelo portal. */
function photoUrl(rawUrl: string): string | null {
  let url: URL;
  try {
    url = new URL(rawUrl, SITE_URL);
  } catch {
    return null;
  }
  const match = url.pathname.toLowerCase().match(/\.([a-z0-9]+)$/);
  // Sem extensão não dá para afirmar o formato; o portal decide pelo conteúdo.
  if (match && !CNM_IMAGE_EXTENSIONS.has(match[1])) return null;
  return url.toString();
}

function photosBlock(property: FeedProperty): string {
  const urls = imageMedia(property.property_media)
    .map((image) => photoUrl(image.public_url))
    .filter((url): url is string => !!url)
    .slice(0, MAX_PHOTOS);

  // A primeira foto é a capa: `imageMedia` já ordena a capa primeiro.
  return urls.map((url) => `<foto><url>${escapeXml(url)}</url><data_atualizacao/></foto>`).join("");
}

/** Link `watch?v=` que abre no navegador; o portal não aceita embed. */
function videoUrl(property: FeedProperty): string | null {
  if (!property.youtube_url || youtubeUrlIssue(property.youtube_url)) return null;
  const id = getYoutubeVideoId(property.youtube_url);
  return id ? `https://www.youtube.com/watch?v=${id}` : null;
}

function tourUrl(property: FeedProperty): string | null {
  if (!property.virtual_tour_url || virtualTourUrlIssue(property.virtual_tour_url)) return null;
  return property.virtual_tour_url;
}

/**
 * Distribui as características entre `<area_comum>` e `<area_privativa>`.
 * Uma característica mapeada nas duas listas vai para uma só, decidida pelo
 * tipo, o que também garante a regra "piscina não pode estar nas duas".
 */
function areaItems(property: FeedProperty, tipo: string): { comum: string[]; privativa: string[] } {
  const comum = new Set<string>();
  const privativa = new Set<string>();
  const isCondo = CNM_CONDO_TIPOS.has(tipo);

  for (const entry of property.property_features ?? []) {
    const feature = entry.features;
    if (!feature) continue;
    if (feature.cnm_tipos && !feature.cnm_tipos.includes(tipo)) continue;
    const { cnm_area_comum: inComum, cnm_area_privativa: inPrivativa } = feature;

    if (inComum && inPrivativa) {
      if (isCondo) comum.add(inComum);
      else privativa.add(inPrivativa);
    } else if (inComum) {
      comum.add(inComum);
    } else if (inPrivativa) {
      privativa.add(inPrivativa);
    }
  }

  // O portal não aceita piscina nas duas áreas: a do imóvel prevalece.
  const isPool = (item: string) => /piscina/i.test(item);
  const hasPrivatePool = Array.from(privativa).some(isPool);

  return {
    comum: Array.from(comum).filter((item) => !hasPrivatePool || !isPool(item)),
    privativa: Array.from(privativa),
  };
}

function itemsBlock(items: string[]): string {
  return items.map((item) => `<item>${escapeXml(item)}</item>`).join("");
}

function imovelXml(property: FeedProperty): string {
  const tipo = property.property_types!.cnm_tipo!;
  const finalidade = property.property_types!.cnm_finalidade!;
  const isRent = property.purpose === "rent";

  const display = property.display_address;
  const showStreet = display === "All" || display === "Street";
  const showNumber = display === "All";
  const hideAddress = display === "Neighborhood";

  const postalDigits = (property.postal_code ?? "").replace(/\D/g, "");
  const numero = showNumber ? clip(property.number, MAX_NUMERO + 1) : null;
  const { comum, privativa } = areaItems(property, tipo);

  // Ordem do exemplo oficial (`estrutura-e-encoding.md` da skill): 53 tags.
  const parts = [
    tag("referencia", property.internal_code),
    tag("codigo_cliente", property.internal_code),
    tag("link_cliente", absoluteUrl(`/imovel/${property.slug}`)),
    rawTag("titulo", cdata(plainText(property.title))),
    tag("transacao", isRent ? "L" : "V"),
    // `purpose` é único (venda OU aluguel), então não há segunda transação.
    tag("transacao2", null),
    tag("finalidade", finalidade),
    tag("finalidade2", null),
    tag("destaque", 0),
    tag("tipo", tipo),
    tag("tipo2", null),
    // `cnmExclusionReason` já garantiu preço positivo.
    tag("valor", money(property.price)),
    // Só para venda + locação, que o modelo não tem.
    tag("valor_locacao", null),
    tag("valor_iptu", annualIptu(property)),
    // `0` é significativo: condomínio isento.
    tag("valor_condominio", money(property.condominium_fee)),
    tag("area_total", area(property.total_area)),
    tag("area_util", area(property.private_area)),
    tag("conservacao", null),
    tag("quartos", countInt(property.bedrooms)),
    tag("suites", countInt(property.suites)),
    tag("garagem", countInt(property.parking_spaces)),
    tag("banheiro", countInt(property.bathrooms)),
    tag("closet", null),
    tag("salas", null),
    tag("despensa", null),
    tag("bar", null),
    tag("cozinha", null),
    tag("quarto_empregada", null),
    tag("escritorio", null),
    tag("area_servico", null),
    tag("lareira", null),
    tag("varanda", null),
    tag("lavanderia", null),
    tag("aceita_pet", null),
    tag("estado", cnmUf(property)),
    tag("cidade", property.neighborhoods!.cities!.name),
    tag("bairro", property.neighborhoods!.name),
    tag("cep", postalDigits.length === 8 ? postalDigits : null),
    tag("endereco", showStreet ? clip(property.street, MAX_ENDERECO) : null),
    // Número maior que o limite é dado ruim, não algo para truncar.
    tag("numero", numero && numero.length <= MAX_NUMERO ? numero : null),
    tag("complemento", showNumber ? clip(property.complement, MAX_COMPLEMENTO) : null),
    tag("esconder_endereco_imovel", hideAddress ? 1 : 0),
    rawTag("descritivo", cdata(plainText(property.description ?? "").slice(0, MAX_DESCRIPTIVO))),
    rawTag("fotos_imovel", photosBlock(property)),
    tag("data_atualizacao", cnmDate(property.updated_at)),
    // Coordenadas reais (os exemplos da doc vêm trocados). Ocultas junto com o
    // endereço, senão o pin do mapa revelaria o que `esconder` deveria ocultar.
    tag("latitude", hideAddress ? null : property.latitude),
    tag("longitude", hideAddress ? null : property.longitude),
    tag("video", videoUrl(property)),
    tag("tour_360", tourUrl(property)),
    rawTag("area_comum", itemsBlock(comum)),
    rawTag("area_privativa", itemsBlock(privativa)),
    tag("aceita_troca", null),
    // 1 = mensal. Só com locação.
    tag("periodo_locacao", isRent ? 1 : null),
  ];

  return `<imovel>${parts.join("")}</imovel>`;
}

/**
 * Lança erro se nenhum imóvel entrar: `<imoveis>` exige ao menos um
 * `<imovel>`, e um arquivo vazio poderia ser lido como "zero anúncios" e
 * derrubar todos os anúncios do portal. A rota transforma o erro em 500.
 */
export function buildChavesNaMaoFeed(properties: FeedProperty[]): FeedBuildResult {
  const imoveis: string[] = [];
  const excluded: FeedExclusion[] = [];

  for (const property of properties) {
    const reason = cnmExclusionReason(property);
    if (reason) {
      excluded.push({ internal_code: property.internal_code, title: property.title, reason });
      continue;
    }

    try {
      imoveis.push(imovelXml(property));
    } catch (error) {
      // Um imóvel malformado nunca pode derrubar o arquivo inteiro.
      excluded.push({
        internal_code: property.internal_code,
        title: property.title,
        reason: `erro ao gerar o anúncio: ${error instanceof Error ? error.message : "desconhecido"}`,
      });
    }
  }

  if (imoveis.length === 0) {
    throw new Error(
      `Feed Chaves na Mão sem nenhum imóvel elegível (${properties.length} lido(s), ${excluded.length} excluído(s))`,
    );
  }

  const xml =
    `<?xml version="1.0" encoding="UTF-8"?>\n` +
    `<Document><imoveis>${imoveis.join("")}</imoveis></Document>`;

  return { xml, included: imoveis.length, excluded };
}
