import { createClient } from "@/lib/supabase/client";

export type FeatureScope = "unit" | "condo";

export type FeatureOption = {
  id: string;
  name: string;
  /** null = característica antiga, de antes do catálogo. */
  scope: FeatureScope | null;
  in_catalog: boolean;
  /** Slugs dos tipos de imóvel em que ela pode ser usada. */
  property_type_slugs: string[];
};

export const FEATURE_FIELDS = "id, name, scope, in_catalog, property_type_slugs";

/** Por que a característica não pode ficar no imóvel, ou null se pode. */
export function featureIssue(feature: FeatureOption, typeSlug: string | undefined): string | null {
  if (!feature.in_catalog) return "está fora do catálogo dos portais";
  if (typeSlug && !feature.property_type_slugs.includes(typeSlug)) return "não se aplica a este tipo de imóvel";
  return null;
}

const UNIQUE_VIOLATION = "23505";

export async function addPropertyFeature(propertyId: string, featureId: string): Promise<void> {
  const supabase = createClient();
  const { error } = await supabase
    .from("property_features")
    .insert({ property_id: propertyId, feature_id: featureId });
  if (error && error.code !== UNIQUE_VIOLATION) throw error;
}

export async function removePropertyFeature(propertyId: string, featureId: string): Promise<void> {
  const supabase = createClient();
  const { error } = await supabase
    .from("property_features")
    .delete()
    .eq("property_id", propertyId)
    .eq("feature_id", featureId);
  if (error) throw error;
}

export async function addPropertyFeatures(propertyId: string, featureIds: string[]): Promise<void> {
  if (featureIds.length === 0) return;
  const supabase = createClient();
  const { error } = await supabase
    .from("property_features")
    .insert(featureIds.map((featureId) => ({ property_id: propertyId, feature_id: featureId })));
  if (error) throw error;
}
