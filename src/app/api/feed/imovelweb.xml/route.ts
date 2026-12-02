import { getFeedProperties } from "@/features/feed/queries";
import { buildImovelwebFeed } from "@/features/feed/imovelweb";
import { logError, logWarn } from "@/lib/logger";

/**
 * Feed OpenNavent consumido pelo Imovelweb.
 *
 * O Imovelweb baixa esta URL (a frequência não é documentada). Antes do
 * download ele faz um HEAD e confere o `Content-Type`; o Next responde HEAD a
 * partir do GET. Não há autenticação no fluxo XML.
 *
 * O arquivo é um snapshot completo: todo anúncio ausente sai do ar. Por isso,
 * como no feed do OLX, uma falha responde 500 em texto, nunca um XML vazio.
 *
 * `force-dynamic` + `s-maxage` pelo mesmo motivo do feed do OLX: um banco
 * indisponível no build não pode assar um 500 no output, e o CDN nunca guarda
 * uma resposta de erro.
 */
export const dynamic = "force-dynamic";

function errorResponse(): Response {
  return new Response("Erro ao gerar o feed.", {
    status: 500,
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "no-store",
    },
  });
}

export async function GET() {
  try {
    const properties = await getFeedProperties();
    const { xml, included, excluded } = buildImovelwebFeed(properties);

    if (excluded.length > 0) {
      logWarn("feed/imovelweb", `${excluded.length} imóvel(is) publicado(s) ficaram fora do feed`, {
        included,
        excluded,
      });
    }

    // O XSD exige ao menos um <Imovel>, e um arquivo sem anúncios tiraria a
    // carteira inteira do ar. Zero anúncios é quase sempre falha (mapeamento
    // ausente, migration não aplicada), não a realidade.
    if (included === 0) {
      logError("feed/imovelweb", new Error("Feed sem nenhum anúncio válido"), {
        published: properties.length,
        excluded: excluded.length,
      });
      return errorResponse();
    }

    return new Response(xml, {
      headers: {
        "Content-Type": "application/xml; charset=utf-8",
        "Cache-Control": "public, max-age=0, s-maxage=3600, stale-while-revalidate=86400",
      },
    });
  } catch (error) {
    logError("feed/imovelweb", error);
    return errorResponse();
  }
}
