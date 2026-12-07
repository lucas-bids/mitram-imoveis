import type { SupabaseClient } from "@supabase/supabase-js";
import { createClient } from "@/lib/supabase/client";
import { logError } from "@/lib/logger";
import type { CityOption, NeighborhoodOption } from "@/features/admin/properties/components/address/types";
import { CITY_FIELDS, NEIGHBORHOOD_FIELDS } from "@/features/admin/properties/components/address/locations";
import { FEATURE_FIELDS, type FeatureOption } from "@/features/admin/properties/components/features/mutations";

/**
 * Tipo de imóvel no formulário. Os do catálogo existem nos três portais;
 * `in_catalog: false` só aparece quando é o tipo atual de um imóvel antigo.
 */
export type PropertyTypeOption = {
  id: string;
  name: string;
  slug: string;
  in_catalog: boolean;
  olx_property_type: string | null;
  imovelweb_type_id: number | null;
};

export type PropertyFormLookups = {
  propertyTypes: PropertyTypeOption[];
  features: FeatureOption[];
  /** UFs com cidades no catálogo. */
  states: string[];
  /** Cidade e bairro atuais do imóvel; as listas completas carregam sob demanda. */
  city: CityOption | null;
  neighborhood: NeighborhoodOption | null;
};

const PROPERTY_TYPE_FIELDS = "id, name, slug, in_catalog, olx_property_type, imovelweb_type_id";

type CurrentProperty = { property_type_id?: string | null; city_id?: string | null; neighborhood_id?: string | null };

/** Opções do formulário. `current` traz também os valores atuais do imóvel, mesmo fora do catálogo. */
export async function getPropertyFormLookups(current: CurrentProperty = {}): Promise<PropertyFormLookups> {
  const supabase = createClient();
  const none = Promise.resolve({ data: null, error: null });
  const typeFilter = current.property_type_id ? `in_catalog.eq.true,id.eq.${current.property_type_id}` : "in_catalog.eq.true";

  const [types, features, states, city, neighborhood] = await Promise.all([
    supabase.from("property_types").select(PROPERTY_TYPE_FIELDS).eq("active", true).or(typeFilter).order("sort_order").order("name"),
    supabase.from("features").select(FEATURE_FIELDS).eq("active", true).eq("in_catalog", true).order("name"),
    supabase.rpc("get_catalog_states"),
    current.city_id ? supabase.from("cities").select(CITY_FIELDS).eq("id", current.city_id).maybeSingle() : none,
    current.neighborhood_id
      ? supabase.from("neighborhoods").select(NEIGHBORHOOD_FIELDS).eq("id", current.neighborhood_id).maybeSingle()
      : none,
  ]);

  for (const { error } of [types, features, states, city, neighborhood]) {
    if (error) logError("admin/getPropertyFormLookups", error);
  }

  return {
    propertyTypes: (types.data ?? []) as PropertyTypeOption[],
    features: (features.data ?? []) as FeatureOption[],
    states: (states.data ?? []) as string[],
    city: city.data as CityOption | null,
    neighborhood: neighborhood.data as NeighborhoodOption | null,
  };
}

/**
 * Caminhos no bucket das fotos de um imóvel. Recebe o client porque é chamado
 * pela server action de exclusão definitiva, que precisa ler os caminhos antes
 * de apagar o imóvel — depois disso o cascade leva as linhas embora e não há
 * mais como saber quais arquivos eram dele (a pasta nem sempre é o id do
 * imóvel: fotos de um imóvel novo sobem numa pasta com id provisório).
 */
export async function getPropertyMediaStoragePaths(
  supabase: SupabaseClient,
  propertyId: string,
): Promise<string[]> {
  const { data, error } = await supabase
    .from("property_media")
    .select("storage_path")
    .eq("property_id", propertyId);

  if (error) throw error;
  return (data ?? []).map((row) => row.storage_path as string);
}
