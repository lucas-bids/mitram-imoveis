/** `in_catalog: false` = valor antigo, que o imóvel ainda usa mas não pode ser escolhido de novo. */
export type CityOption = { id: string; name: string; state: string; ibge_code: number | null; in_catalog: boolean };
export type NeighborhoodOption = { id: string; name: string; city_id: string; in_catalog: boolean };
