import { createClient } from "@/lib/supabase/client";
import type { CityOption, NeighborhoodOption } from "./types";

export const CITY_FIELDS = "id, name, state, ibge_code, in_catalog";
export const NEIGHBORHOOD_FIELDS = "id, name, city_id, in_catalog";

/** Teto de linhas por resposta do Supabase. São Paulo pode passar disso em bairros. */
const PAGE_SIZE = 1000;

/** Memoiza por chave. Uma falha sai do cache, para a próxima chamada tentar de novo. */
function memoize<V>(load: (key: string) => Promise<V>) {
  const cache = new Map<string, Promise<V>>();
  return (key: string): Promise<V> => {
    const cached = cache.get(key);
    if (cached) return cached;
    const pending = load(key).catch((error) => {
      cache.delete(key);
      throw error;
    });
    cache.set(key, pending);
    return pending;
  };
}

async function fetchAll<T>(
  page: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>,
): Promise<T[]> {
  const rows: T[] = [];
  for (;;) {
    const { data, error } = await page(rows.length, rows.length + PAGE_SIZE - 1);
    if (error) throw error;
    rows.push(...(data ?? []));
    if (!data || data.length < PAGE_SIZE) return rows;
  }
}

/** Cidades do catálogo num estado, sob demanda. */
export const loadCities = memoize((state) =>
  fetchAll<CityOption>((from, to) =>
    createClient()
      .from("cities")
      .select(CITY_FIELDS)
      .eq("state", state)
      .eq("in_catalog", true)
      .eq("active", true)
      .order("name")
      .order("id")
      .range(from, to),
  ),
);

/** Bairros do catálogo numa cidade, sob demanda. */
export const loadNeighborhoods = memoize((cityId) =>
  fetchAll<NeighborhoodOption>((from, to) =>
    createClient()
      .from("neighborhoods")
      .select(NEIGHBORHOOD_FIELDS)
      .eq("city_id", cityId)
      .eq("in_catalog", true)
      .eq("active", true)
      .order("name")
      .order("id")
      .range(from, to),
  ),
);
