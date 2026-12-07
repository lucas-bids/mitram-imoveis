-- ---------------------------------------------------------------------------
-- 1. Colunas
-- ---------------------------------------------------------------------------
-- `in_catalog` = pode ser escolhido no cadastro de imóveis. É separado de
-- `active` de propósito: a policy pública só lê linhas ativas, e os valores
-- antigos, fora do catálogo, precisam continuar no site e nos feeds até que
-- alguém edite o imóvel.

ALTER TABLE property_types ADD COLUMN IF NOT EXISTS in_catalog boolean NOT NULL DEFAULT false;
ALTER TABLE cities         ADD COLUMN IF NOT EXISTS in_catalog boolean NOT NULL DEFAULT false;
ALTER TABLE neighborhoods  ADD COLUMN IF NOT EXISTS in_catalog boolean NOT NULL DEFAULT false;
ALTER TABLE features       ADD COLUMN IF NOT EXISTS in_catalog boolean NOT NULL DEFAULT false;

-- Código IBGE: casa a cidade com a resposta do ViaCEP sem comparar nomes.
ALTER TABLE cities ADD COLUMN IF NOT EXISTS ibge_code integer;
CREATE UNIQUE INDEX IF NOT EXISTS idx_cities_ibge_code ON cities(ibge_code);

-- scope: unit = do imóvel, condo = do condomínio; NULL = valor antigo.
-- property_type_slugs: tipos em que ao menos 2 portais aceitam a característica.
-- cnm_tipos: tipos do Chaves na Mão que aceitam o item; NULL = sem restrição.
ALTER TABLE features
  ADD COLUMN IF NOT EXISTS scope text,
  ADD COLUMN IF NOT EXISTS property_type_slugs text[] NOT NULL DEFAULT '{}',
  ADD COLUMN IF NOT EXISTS cnm_tipos text[];

ALTER TABLE features DROP CONSTRAINT IF EXISTS features_scope_check;
ALTER TABLE features ADD CONSTRAINT features_scope_check
  CHECK ((scope IS NULL OR scope IN ('unit', 'condo')) AND (NOT in_catalog OR scope IS NOT NULL));

-- Tipo selecionável precisa existir nos três portais.
ALTER TABLE property_types DROP CONSTRAINT IF EXISTS property_types_in_catalog_check;
ALTER TABLE property_types ADD CONSTRAINT property_types_in_catalog_check
  CHECK (NOT in_catalog OR (
    olx_property_type IS NOT NULL
    AND cnm_tipo IS NOT NULL AND cnm_finalidade IS NOT NULL
    AND imovelweb_type_id IS NOT NULL
  ));

-- ---------------------------------------------------------------------------
-- 2. Travas
-- ---------------------------------------------------------------------------
-- A escrita de imóveis roda no navegador, então a regra precisa estar no banco.
-- Só valores novos ou alterados são conferidos: um imóvel antigo continua
-- podendo mudar de status. auth.uid() é NULL no service_role e no SQL Editor.

CREATE OR REPLACE FUNCTION public.enforce_property_catalog()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  is_new boolean := TG_OP = 'INSERT';
  type_changed boolean;
  place_changed boolean;
BEGIN
  IF auth.uid() IS NULL THEN
    RETURN NEW;
  END IF;

  IF is_new THEN
    type_changed := true;
    place_changed := true;
  ELSE
    type_changed := NEW.property_type_id IS DISTINCT FROM OLD.property_type_id;
    place_changed := NEW.city_id IS DISTINCT FROM OLD.city_id
      OR NEW.neighborhood_id IS DISTINCT FROM OLD.neighborhood_id;
  END IF;

  IF type_changed AND NOT EXISTS (
    SELECT 1 FROM property_types WHERE id = NEW.property_type_id AND in_catalog
  ) THEN
    RAISE EXCEPTION 'Este tipo de imóvel não faz parte do catálogo dos portais.'
      USING ERRCODE = 'check_violation';
  END IF;

  IF place_changed AND NOT EXISTS (
    SELECT 1
    FROM neighborhoods n
    JOIN cities c ON c.id = n.city_id
    WHERE n.id = NEW.neighborhood_id
      AND c.id = NEW.city_id
      AND n.in_catalog
      AND c.in_catalog
  ) THEN
    RAISE EXCEPTION 'Cidade ou bairro fora do catálogo dos portais.'
      USING ERRCODE = 'check_violation';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_property_catalog ON public.properties;
CREATE TRIGGER enforce_property_catalog
  BEFORE INSERT OR UPDATE ON public.properties
  FOR EACH ROW EXECUTE FUNCTION public.enforce_property_catalog();

CREATE OR REPLACE FUNCTION public.enforce_property_feature_catalog()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM features WHERE id = NEW.feature_id AND in_catalog
  ) THEN
    RAISE EXCEPTION 'Esta característica não faz parte do catálogo dos portais.'
      USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_property_feature_catalog ON public.property_features;
CREATE TRIGGER enforce_property_feature_catalog
  BEFORE INSERT OR UPDATE ON public.property_features
  FOR EACH ROW EXECUTE FUNCTION public.enforce_property_feature_catalog();

-- ---------------------------------------------------------------------------
-- 3. RLS: as tabelas de apoio só mudam por SQL
-- ---------------------------------------------------------------------------

DROP POLICY IF EXISTS "Staff can manage property types" ON public.property_types;
DROP POLICY IF EXISTS "Staff can read property types" ON public.property_types;
CREATE POLICY "Staff can read property types" ON public.property_types FOR SELECT USING (public.is_staff());

DROP POLICY IF EXISTS "Staff can manage cities" ON public.cities;
DROP POLICY IF EXISTS "Staff can read cities" ON public.cities;
CREATE POLICY "Staff can read cities" ON public.cities FOR SELECT USING (public.is_staff());

DROP POLICY IF EXISTS "Staff can manage neighborhoods" ON public.neighborhoods;
DROP POLICY IF EXISTS "Staff can read neighborhoods" ON public.neighborhoods;
CREATE POLICY "Staff can read neighborhoods" ON public.neighborhoods FOR SELECT USING (public.is_staff());

DROP POLICY IF EXISTS "Staff can manage features" ON public.features;
DROP POLICY IF EXISTS "Staff can read features" ON public.features;
CREATE POLICY "Staff can read features" ON public.features FOR SELECT USING (public.is_staff());

-- A leitura pública desta já é irrestrita.
DROP POLICY IF EXISTS "Staff can manage feature imovelweb codes" ON public.feature_imovelweb_codes;

-- ---------------------------------------------------------------------------
-- 4. Consultas de apoio
-- ---------------------------------------------------------------------------
-- Filtros da busca pública: só opções com ao menos um imóvel visível. O status
-- é filtrado aqui, e não só pela RLS, porque a equipe logada também lê rascunhos.

CREATE OR REPLACE FUNCTION public.get_public_filter_lookups()
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = public
AS $$
  WITH visible AS (
    SELECT id, property_type_id, city_id, neighborhood_id
    FROM properties
    WHERE status IN ('published', 'sold', 'rented')
  )
  SELECT jsonb_build_object(
    'propertyTypes', (
      SELECT coalesce(jsonb_agg(jsonb_build_object('id', t.id, 'name', t.name) ORDER BY t.name), '[]'::jsonb)
      FROM property_types t
      WHERE t.active AND t.id IN (SELECT property_type_id FROM visible)
    ),
    'cities', (
      SELECT coalesce(jsonb_agg(jsonb_build_object('id', c.id, 'name', c.name) ORDER BY c.name), '[]'::jsonb)
      FROM cities c
      WHERE c.active AND c.id IN (SELECT city_id FROM visible)
    ),
    'neighborhoods', (
      SELECT coalesce(jsonb_agg(jsonb_build_object('id', n.id, 'city_id', n.city_id, 'name', n.name) ORDER BY n.name), '[]'::jsonb)
      FROM neighborhoods n
      WHERE n.active AND n.id IN (SELECT neighborhood_id FROM visible)
    ),
    'features', (
      SELECT coalesce(jsonb_agg(jsonb_build_object('id', f.id, 'name', f.name) ORDER BY f.name), '[]'::jsonb)
      FROM features f
      WHERE f.active AND f.id IN (
        SELECT pf.feature_id FROM property_features pf JOIN visible v ON v.id = pf.property_id
      )
    )
  );
$$;

-- Estados com cidades no catálogo, para o select do cadastro.
CREATE OR REPLACE FUNCTION public.get_catalog_states()
RETURNS text[]
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = public
AS $$
  SELECT coalesce(array_agg(DISTINCT state ORDER BY state), '{}') FROM cities WHERE in_catalog AND active;
$$;

GRANT EXECUTE ON FUNCTION public.get_public_filter_lookups() TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_catalog_states() TO anon, authenticated;
