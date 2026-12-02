/**
 * Limites que os feeds impõem a cada anúncio.
 *
 * Vivem aqui, e não nos geradores, porque o cadastro no painel valida os
 * mesmos números (`propertySchema`, upload de fotos). Se as cópias
 * divergissem, o painel aceitaria um imóvel que o feed depois descartaria.
 */

/** VrSync (OLX/ZAP/VivaReal). */
export const OLX_LIMITS = {
  MIN_IMAGES: 5,
  MIN_TITLE: 10,
  MAX_TITLE: 100,
  MIN_DESCRIPTION: 50,
  MAX_DESCRIPTION: 3000,
} as const;

/**
 * OpenNavent (Imovelweb). Onde a prosa e o XSD divergem, vale o mais
 * restritivo (skill `imovelweb-feed`, `lacunas-e-conflitos.md`).
 */
export const IMOVELWEB_LIMITS = {
  MIN_IMAGES: 5,
  MAX_IMAGES: 50,
  MIN_TITLE: 10,
  MAX_TITLE: 80,
  MIN_DESCRIPTION: 50,
  MAX_DESCRIPTION: 10000,
  MAX_LISTING_CODE: 100,
  MAX_ADDRESS: 200,
  MAX_MEDIA_TITLE: 80,
} as const;

/**
 * O que o painel exige para publicar: o mais restritivo dos portais, porque
 * todo imóvel publicado vai para todos os feeds.
 */
export const PUBLISH_LIMITS = {
  MIN_IMAGES: Math.max(OLX_LIMITS.MIN_IMAGES, IMOVELWEB_LIMITS.MIN_IMAGES),
  MIN_TITLE: Math.max(OLX_LIMITS.MIN_TITLE, IMOVELWEB_LIMITS.MIN_TITLE),
  MAX_TITLE: Math.min(OLX_LIMITS.MAX_TITLE, IMOVELWEB_LIMITS.MAX_TITLE),
  MIN_DESCRIPTION: Math.max(OLX_LIMITS.MIN_DESCRIPTION, IMOVELWEB_LIMITS.MIN_DESCRIPTION),
  MAX_DESCRIPTION: Math.min(OLX_LIMITS.MAX_DESCRIPTION, IMOVELWEB_LIMITS.MAX_DESCRIPTION),
} as const;

/** Tipos cuja área relevante é a do lote (`LotArea`), não a área útil. */
export const LOT_AREA_TYPES: ReadonlySet<string> = new Set([
  "Residential / Land Lot",
  "Residential / Farm Ranch",
  "Residential / Agricultural",
  "Commercial / Land Lot",
  "Commercial / Industrial",
]);

/**
 * Tipos residenciais em que o portal exige `Bedrooms` e `Bathrooms`. Kitnet
 * fica de fora de propósito: a doc aceita quartos = 0 (default) para ela.
 */
export const ROOMS_REQUIRED_TYPES: ReadonlySet<string> = new Set([
  "Residential / Apartment",
  "Residential / Home",
  "Residential / Condo",
  "Residential / Penthouse",
  "Residential / Loft",
  "Residential / Studio",
  "Residential / Flat",
  "Residential / Village House",
  "Residential / Sobrado",
]);

/** Studio precisa declarar ao menos um quarto. */
export const MIN_BEDROOMS_BY_TYPE: Readonly<Record<string, number>> = {
  "Residential / Studio": 1,
};

/** O único vídeo aceito no `<Media>` é do YouTube. */
export const YOUTUBE_HOSTS: ReadonlySet<string> = new Set([
  "youtube.com",
  "www.youtube.com",
  "m.youtube.com",
  "youtu.be",
]);

/** `VirtualTourLink` não pode ser encurtador de URL. Lista dos mais comuns. */
export const URL_SHORTENER_HOSTS: ReadonlySet<string> = new Set([
  "bit.ly",
  "tinyurl.com",
  "goo.gl",
  "t.co",
  "ow.ly",
  "is.gd",
  "buff.ly",
  "cutt.ly",
  "rebrand.ly",
  "shorturl.at",
  "encurtador.com.br",
]);

/** idTipo do Imovelweb em que a característica MOBILIADO (`20126`) existe. */
export const IMOVELWEB_FURNISHED_TYPES: ReadonlySet<number> = new Set([1, 2]);

/**
 * Prefixos de URL dos provedores de tour 360 aceitos pelo Imovelweb
 * (`/v1/multimedia/proveedores`, catálogo do sandbox em 2026-12-02), sem
 * protocolo e sem `www.`. Tour de outro provedor é omitido do anúncio.
 */
export const IMOVELWEB_TOUR_PROVIDER_PREFIXES: readonly string[] = [
  "360magictour.com/projects/",
  "3dexplora.com.br/",
  "3doficina.com.br/",
  "3dprop.com.ar/",
  "achei360.com.br",
  "america.360magictour.com/projects/",
  "ammax.com.br/",
  "app.cloudpano.com/",
  "app.lapentor.com/",
  "banibconecta.com/site/tour/",
  "bosqueperdizes.com.br/",
  "boulevardsudoeste.com/",
  "brasil360graus.com.br/",
  "casasfloripa.com/",
  "conartes.com.br/",
  "consthruir.com.br/",
  "decengenharia.com.br/",
  "estudioonzeonze.com.br/",
  "eyespy360.vr-360-tour.com/e/",
  "floorfy.com/tour/",
  "gafisa.com.br/",
  "gyro.com.br/",
  "imersao.online/",
  "imovelvirtual360.com.br/",
  "insidemaps.com/app/walkthrough/embedded/?projectId=",
  "insidemaps.com/app/walkthrough/embedded/?projectId=/",
  "invexo.com.br/",
  "iteleport.com.br/",
  "klapty.com/",
  "kuula.co/share/",
  "livetour.istaging.com/",
  "lopeshome-sede",
  "lopeshome-sede.s3-sa-east-1.amazonaws.com/",
  "mac.com.br/",
  "meupasseiovirtual.com/",
  "meutour360.com/",
  "midas360.imb.br/",
  "mirandaimagem.com.br/",
  "mpembed.com/",
  "my.matterport.com/show/?m=",
  "my.smartconect360.com.br/",
  "my360.com.br/",
  "npossibilidades.com.br/",
  "players.cupix.com/",
  "recorrido360.com.ar/",
  "remconstrutora.com.br/tourvirtual/",
  "roundme.com/",
  "setin.com.br/",
  "sferica.com.br/",
  "skylineip.s3.sa-east-1.amazonaws.com/",
  "sparcvr.azurewebsites.net/",
  "spinattic.com/",
  "spot360.com.ar/",
  "storage.net-fs.com/hosting/",
  "tegraincorporadora.com.br/assets/tour360/",
  "theasys.io/viewer/",
  "ths.li/",
  "tierup.com.br/",
  "tour.ceu360.com.br/",
  "tour.meupasseiovirtual.com/",
  "tour.somattos.com.br",
  "tour.ultratour.com.br/",
  "tour360.imoveislazarotto.com.br/",
  "tour360.meupasseiovirtual.com/",
  "tour360.superetecnologia.com.br/",
  "tourbrasil360.com/",
  "tourmkr.com/",
  "tourvirtual360.com.br/",
  "tpot360.ml/",
  "transported.co/t/",
  "view.ricohtours.com/",
  "villa360.com.br/",
  "virtualitour.es/tours/",
  "visita360.com.ar/",
  "visita360.de/",
  "vlook.com.br/",
  "vr360.com.br/",
  "ws.hvr360.net/",
];
