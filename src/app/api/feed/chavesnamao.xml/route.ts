import { buildChavesNaMaoFeed } from "@/features/feed/chavesnamao";
import { getFeedProperties } from "@/features/feed/queries";
import { logError, logWarn } from "@/lib/logger";

/**
 * Feed XML consumido pelo Chaves na Mão (formato próprio, não VrSync).
 *
 * A doc não informa a frequência de leitura, só pede que o arquivo esteja
 * disponível "a qualquer momento" e seja gerado dinamicamente. Mesmo esquema
 * de cache do feed OLX: `force-dynamic` + `s-maxage` de 1h no CDN, que nunca
 * guarda uma resposta de erro (ver `api/feed/olx.xml/route.ts`).
 */
export const dynamic = "force-dynamic";

export async function GET() {
  try {
    const properties = await getFeedProperties();
    const { xml, included, excluded } = buildChavesNaMaoFeed(properties);

    // O portal não tem relatório de erros: este log é a única forma de saber
    // que um imóvel publicado ficou fora (quase sempre tipo sem `cnm_tipo`).
    if (excluded.length > 0) {
      logWarn("feed/chavesnamao", `${excluded.length} imóvel(is) publicado(s) ficaram fora do feed`, {
        included,
        excluded,
      });
    }

    return new Response(xml, {
      headers: {
        "Content-Type": "application/xml; charset=utf-8",
        "Cache-Control": "public, max-age=0, s-maxage=3600, stale-while-revalidate=86400",
      },
    });
  } catch (error) {
    logError("feed/chavesnamao", error);

    // 500 sem corpo XML: um arquivo vazio poderia ser lido como "zero anúncios".
    return new Response("Erro ao gerar o feed.", {
      status: 500,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store",
      },
    });
  }
}
