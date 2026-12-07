import type { DisplayAddress, IptuPeriod, PropertyPurpose } from "@/features/properties/types";

/** Uma mídia do imóvel (foto ou planta), no formato que os feeds consomem. */
export type FeedMedia = {
  public_url: string;
  is_cover: boolean;
  sort_order: number;
  media_type: string | null;
  alt_text: string | null;
};

/**
 * O que a consulta do feed devolve por imóvel. É um recorte proposital de
 * `properties`: só os campos que viram XML, mais os mapeamentos de cada
 * portal (OLX e Imovelweb) das tabelas de apoio.
 */
export type FeedProperty = {
  id: string;
  internal_code: string;
  title: string;
  slug: string;
  featured: boolean;
  purpose: PropertyPurpose;
  price: number | null;
  condominium_fee: number | null;
  iptu: number | null;
  iptu_period: IptuPeriod;
  description: string | null;
  street: string | null;
  number: string | null;
  complement: string | null;
  state: string | null;
  postal_code: string | null;
  latitude: number | null;
  longitude: number | null;
  display_address: DisplayAddress;
  total_area: number | null;
  private_area: number | null;
  bedrooms: number | null;
  suites: number | null;
  bathrooms: number | null;
  parking_spaces: number | null;
  floor: number | null;
  building_floors: number | null;
  year_built: number | null;
  furnished: boolean | null;
  youtube_url: string | null;
  virtual_tour_url: string | null;
  property_types: {
    name: string;
    olx_property_type: string | null;
    olx_usage_type: string | null;
    imovelweb_type_id: number | null;
    imovelweb_type_name: string | null;
    imovelweb_subtype_id: number | null;
    imovelweb_subtype_name: string | null;
    /** `tipo` do Chaves na Mão; null = tipo sem mapeamento naquele portal. */
    cnm_tipo: string | null;
    cnm_finalidade: "RE" | "CO" | null;
  } | null;
  neighborhoods: {
    name: string;
    imovelweb_location_id: string | null;
    cities: { name: string; state: string; imovelweb_location_id: string | null } | null;
  } | null;
  property_media: FeedMedia[] | null;
  property_features: { features: FeedFeature | null }[] | null;
  /** ISO, de `properties.updated_at`. Vira `<data_atualizacao>` no Chaves na Mão. */
  updated_at: string;
};

/** Uma característica e seus códigos nos portais. */
export type FeedFeature = {
  olx_code: string | null;
  cnm_area_comum: string | null;
  cnm_area_privativa: string | null;
  /** Tipos do Chaves na Mão que aceitam o item; null = sem restrição conhecida. */
  cnm_tipos: string[] | null;
  /** O catálogo do Imovelweb é por idTipo: um código por tipo em que existe. */
  feature_imovelweb_codes: { imovelweb_type_id: number; characteristic_id: string }[] | null;
};

/**
 * Por que um imóvel publicado não entrou no arquivo. Serve tanto
 * para o log da rota quanto para explicar a ausência a quem cadastrou.
 */
export type FeedExclusion = {
  internal_code: string;
  title: string;
  reason: string;
};

export type FeedBuildResult = {
  xml: string;
  included: number;
  excluded: FeedExclusion[];
};
