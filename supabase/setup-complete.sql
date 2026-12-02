-- Create ENUMs
CREATE TYPE property_purpose AS ENUM ('sale', 'rent');
CREATE TYPE property_status AS ENUM ('draft', 'published', 'archived', 'sold', 'rented', 'trashed');
CREATE TYPE media_type AS ENUM ('image', 'floorplan_image', 'floorplan_pdf');

-- PROFILES
CREATE TABLE profiles (
  id uuid references auth.users on delete cascade primary key,
  role text check (role in ('admin')),
  full_name text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- PROPERTY TYPES
CREATE TABLE property_types (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  slug text unique not null,
  active boolean default true,
  sort_order integer default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- CITIES
CREATE TABLE cities (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  state text not null,
  slug text not null,
  active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique(state, slug)
);

-- NEIGHBORHOODS
CREATE TABLE neighborhoods (
  id uuid default gen_random_uuid() primary key,
  city_id uuid references cities(id) on delete cascade not null,
  name text not null,
  slug text not null,
  active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  unique(city_id, slug)
);

-- FEATURES
CREATE TABLE features (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  slug text unique not null,
  active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- PROPERTIES
CREATE TABLE properties (
  id uuid default gen_random_uuid() primary key,
  internal_code text unique not null,
  title text not null,
  slug text unique not null,
  purpose property_purpose not null,
  property_type_id uuid references property_types(id) on delete restrict not null,
  status property_status default 'draft' not null,
  price numeric,
  condominium_fee numeric,
  iptu numeric,
  description text,
  street text,
  number text,
  complement text,
  neighborhood_id uuid references neighborhoods(id) on delete restrict,
  city_id uuid references cities(id) on delete restrict,
  state text,
  postal_code text,
  latitude numeric,
  longitude numeric,
  total_area numeric,
  private_area numeric,
  bedrooms integer,
  suites integer,
  bathrooms integer,
  parking_spaces integer,
  floor integer,
  furnished boolean default false,
  youtube_url text,
  virtual_tour_url text,
  featured boolean default false,
  cover_image_id uuid, -- will add FK later
  published_at timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  deleted_at timestamptz
);

-- PROPERTY FEATURES
CREATE TABLE property_features (
  property_id uuid references properties(id) on delete cascade,
  feature_id uuid references features(id) on delete cascade,
  primary key (property_id, feature_id)
);

-- PROPERTY MEDIA
CREATE TABLE property_media (
  id uuid default gen_random_uuid() primary key,
  property_id uuid references properties(id) on delete cascade not null,
  storage_path text not null,
  public_url text not null,
  media_type media_type default 'image' not null,
  alt_text text,
  width integer,
  height integer,
  file_size integer,
  sort_order integer default 0,
  is_cover boolean default false,
  created_at timestamptz default now()
);

ALTER TABLE properties ADD CONSTRAINT fk_cover_image FOREIGN KEY (cover_image_id) REFERENCES property_media(id) ON DELETE SET NULL;

-- INDEXES
CREATE INDEX idx_properties_slug ON properties(slug);
CREATE INDEX idx_properties_status ON properties(status);
CREATE INDEX idx_properties_purpose ON properties(purpose);
CREATE INDEX idx_properties_price ON properties(price);
CREATE INDEX idx_properties_total_area ON properties(total_area);
CREATE INDEX idx_properties_created_at ON properties(created_at);
CREATE INDEX idx_properties_city_id ON properties(city_id);
CREATE INDEX idx_properties_neighborhood_id ON properties(neighborhood_id);
CREATE INDEX idx_properties_property_type_id ON properties(property_type_id);
CREATE INDEX idx_properties_featured ON properties(featured);

-- RLS POLICIES
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE property_types ENABLE ROW LEVEL SECURITY;
ALTER TABLE cities ENABLE ROW LEVEL SECURITY;
ALTER TABLE neighborhoods ENABLE ROW LEVEL SECURITY;
ALTER TABLE features ENABLE ROW LEVEL SECURITY;
ALTER TABLE properties ENABLE ROW LEVEL SECURITY;
ALTER TABLE property_features ENABLE ROW LEVEL SECURITY;
ALTER TABLE property_media ENABLE ROW LEVEL SECURITY;

-- Helper to check if user is admin
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role = 'admin'
  );
$$;

-- Helper to read the caller's own role. SECURITY DEFINER bypasses RLS, which is
-- what lets a profiles policy read profiles without recursing into itself.
CREATE OR REPLACE FUNCTION public.current_profile_role()
RETURNS text
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT role
  FROM public.profiles
  WHERE id = auth.uid();
$$;

-- Profiles: users read own row; admins manage all.
-- A self-update must leave `role` untouched: every other policy in this file
-- keys off is_admin(), so a user able to set their own role to 'admin' would
-- gain write access to every table and storage bucket.
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE
  USING (auth.uid() = id)
  WITH CHECK (
    auth.uid() = id
    AND role IS NOT DISTINCT FROM public.current_profile_role()
  );
CREATE POLICY "Admins can view profiles" ON profiles FOR SELECT USING (public.is_admin());
CREATE POLICY "Admins can update profiles" ON profiles FOR UPDATE
  USING (public.is_admin())
  WITH CHECK (public.is_admin());
CREATE POLICY "Admins can insert profiles" ON profiles FOR INSERT WITH CHECK (public.is_admin());

-- Defence in depth: make `role` unwritable through PostgREST, so a permissive
-- policy added later cannot reopen the escalation path on its own.
--
-- The table-level UPDATE grant Supabase gives anon/authenticated covers every
-- column, and a column-level REVOKE does not subtract from it — the table-level
-- grant has to be dropped first and the allowed columns granted back. Mirrors
-- migrations/20260811000000_fix_profile_role_escalation.sql; keep the two in
-- sync. promote-admin.sql runs as postgres/service_role and is unaffected.
REVOKE UPDATE ON public.profiles FROM anon, authenticated;
GRANT UPDATE (full_name, updated_at) ON public.profiles TO authenticated;

-- Defence in depth: reject role changes at the table itself, whatever path the
-- write arrives through. auth.uid() is NULL for the service_role client and for
-- SQL Editor sessions (postgres); both are trusted and must keep working, which
-- is what promote-admin.sql relies on.
CREATE OR REPLACE FUNCTION public.prevent_profile_role_escalation()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.role IS DISTINCT FROM OLD.role
     AND auth.uid() IS NOT NULL
     AND NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem alterar profiles.role.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_profile_role_change ON public.profiles;

CREATE TRIGGER enforce_profile_role_change
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_profile_role_escalation();

-- properties.updated_at precisa ser verdadeiro em todo caminho de escrita: o
-- sitemap o usa como <lastmod>. Ver
-- migrations/20260902000000_properties_updated_at.sql
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS properties_set_updated_at ON public.properties;

CREATE TRIGGER properties_set_updated_at
  BEFORE UPDATE ON public.properties
  FOR EACH ROW
  EXECUTE FUNCTION public.set_updated_at();

-- Property Types: Public can read active. Admin can read/write all.
CREATE POLICY "Public can read active property types" ON property_types FOR SELECT USING (active = true);
CREATE POLICY "Admins can manage property types" ON property_types FOR ALL USING (public.is_admin());

-- Cities: Public can read active. Admin can read/write all.
CREATE POLICY "Public can read active cities" ON cities FOR SELECT USING (active = true);
CREATE POLICY "Admins can manage cities" ON cities FOR ALL USING (public.is_admin());

-- Neighborhoods: Public can read active. Admin can read/write all.
CREATE POLICY "Public can read active neighborhoods" ON neighborhoods FOR SELECT USING (active = true);
CREATE POLICY "Admins can manage neighborhoods" ON neighborhoods FOR ALL USING (public.is_admin());

-- Features: Public can read active. Admin can read/write all.
CREATE POLICY "Public can read active features" ON features FOR SELECT USING (active = true);
CREATE POLICY "Admins can manage features" ON features FOR ALL USING (public.is_admin());

-- Properties: Public can read published, sold, rented. Admin can read/write all.
CREATE POLICY "Public can read public properties" ON properties FOR SELECT USING (status IN ('published', 'sold', 'rented'));
CREATE POLICY "Admins can manage properties" ON properties FOR ALL USING (public.is_admin());

-- Property Features: Public can read if property is public. Admin can read/write all.
CREATE POLICY "Public can read property features" ON property_features FOR SELECT USING (
  EXISTS (SELECT 1 FROM properties WHERE id = property_id AND status IN ('published', 'sold', 'rented'))
);
CREATE POLICY "Admins can manage property features" ON property_features FOR ALL USING (public.is_admin());

-- Property Media: Public can read if property is public. Admin can read/write all.
CREATE POLICY "Public can read property media" ON property_media FOR SELECT USING (
  EXISTS (SELECT 1 FROM properties WHERE id = property_id AND status IN ('published', 'sold', 'rented'))
);
CREATE POLICY "Admins can manage property media" ON property_media FOR ALL USING (public.is_admin());

-- Storage policies (assuming buckets 'property-images' and 'property-floorplans' exist)
-- We will create them via seed or documentation.
-- Storage buckets
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  (
    'property-images',
    'property-images',
    true,
    10485760,
    ARRAY['image/jpeg', 'image/png', 'image/webp']::text[]
  ),
  (
    'property-floorplans',
    'property-floorplans',
    true,
    20971520,
    ARRAY['image/jpeg', 'image/png', 'image/webp', 'application/pdf']::text[]
  )
ON CONFLICT (id) DO UPDATE SET
  public = EXCLUDED.public,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

-- Storage policies
CREATE POLICY "Public can read property storage"
ON storage.objects FOR SELECT
USING (bucket_id IN ('property-images', 'property-floorplans'));

CREATE POLICY "Admins can upload property storage"
ON storage.objects FOR INSERT
WITH CHECK (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_admin()
);

CREATE POLICY "Admins can update property storage"
ON storage.objects FOR UPDATE
USING (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_admin()
);

CREATE POLICY "Admins can delete property storage"
ON storage.objects FOR DELETE
USING (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_admin()
);

-- Auto-create profile when a new auth user is created
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, role)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.email),
    NULL
  )
  ON CONFLICT (id) DO NOTHING;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

-- Sequence for internal property codes (MIT-0001, MIT-0002, ...)
CREATE SEQUENCE IF NOT EXISTS property_internal_code_seq START 1;

CREATE OR REPLACE FUNCTION public.generate_internal_code()
RETURNS text
LANGUAGE plpgsql
AS $$
DECLARE
  next_value integer;
BEGIN
  next_value := nextval('property_internal_code_seq');
  RETURN 'MIT-' || lpad(next_value::text, 4, '0');
END;
$$;

-- ===========================================================================
-- Campos do feed OLX/ZAP/VivaReal (VrSync)
-- Espelho de supabase/migrations/20260922000000_olx_feed_fields.sql e
-- 20261001000000_drop_olx_enabled.sql (o resultado final das duas).
-- O mapeamento de tipos/características fica no fim do arquivo, depois do
-- seed, porque depende das linhas que o seed insere.
-- ===========================================================================

ALTER TABLE property_types
  ADD COLUMN IF NOT EXISTS olx_property_type text,
  ADD COLUMN IF NOT EXISTS olx_usage_type text;

ALTER TABLE property_types
  DROP CONSTRAINT IF EXISTS property_types_olx_usage_type_check;
ALTER TABLE property_types
  ADD CONSTRAINT property_types_olx_usage_type_check
  CHECK (olx_usage_type IS NULL OR olx_usage_type IN ('Residential', 'Commercial', 'Residential / Commercial'));

ALTER TABLE features ADD COLUMN IF NOT EXISTS olx_code text;

ALTER TABLE properties ADD COLUMN IF NOT EXISTS display_address text NOT NULL DEFAULT 'Street';
ALTER TABLE properties DROP CONSTRAINT IF EXISTS properties_display_address_check;
ALTER TABLE properties
  ADD CONSTRAINT properties_display_address_check
  CHECK (display_address IN ('All', 'Street', 'Neighborhood'));

ALTER TABLE properties ADD COLUMN IF NOT EXISTS iptu_period text NOT NULL DEFAULT 'Yearly';
ALTER TABLE properties DROP CONSTRAINT IF EXISTS properties_iptu_period_check;
ALTER TABLE properties
  ADD CONSTRAINT properties_iptu_period_check
  CHECK (iptu_period IN ('Yearly', 'Monthly'));

ALTER TABLE properties ADD COLUMN IF NOT EXISTS year_built integer;
ALTER TABLE properties ADD COLUMN IF NOT EXISTS building_floors integer;

-- internal_code é o <ListingID> do feed: renomear exclui e recria o anúncio no
-- portal. A escrita de imóveis roda client-side sob RLS, então a trava precisa
-- estar no banco. auth.uid() é NULL para service_role/SQL Editor.
CREATE OR REPLACE FUNCTION public.prevent_internal_code_change()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.internal_code IS DISTINCT FROM OLD.internal_code
     AND auth.uid() IS NOT NULL THEN
    RAISE EXCEPTION 'O código do imóvel não pode ser alterado depois do cadastro.'
      USING ERRCODE = 'integrity_constraint_violation';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_internal_code_immutable ON public.properties;

CREATE TRIGGER enforce_internal_code_immutable
  BEFORE UPDATE ON public.properties
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_internal_code_change();

-- ===========================================================================
-- Campos do feed Chaves na Mão
-- Espelho de supabase/migrations/20261202000000_chaves_na_mao_feed_fields.sql
-- (só as colunas: os valores vêm direto nos INSERTs do seed, mais abaixo).
-- ===========================================================================

ALTER TABLE property_types
  ADD COLUMN IF NOT EXISTS cnm_tipo text,
  ADD COLUMN IF NOT EXISTS cnm_finalidade text;

ALTER TABLE property_types
  DROP CONSTRAINT IF EXISTS property_types_cnm_finalidade_check;
ALTER TABLE property_types
  ADD CONSTRAINT property_types_cnm_finalidade_check
  CHECK (cnm_finalidade IS NULL OR cnm_finalidade IN ('RE', 'CO'));

ALTER TABLE features
  ADD COLUMN IF NOT EXISTS cnm_area_comum text,
  ADD COLUMN IF NOT EXISTS cnm_area_privativa text;

-- ===========================================================================
-- Papéis admin/editor, desativação e auditoria de usuários
-- Espelho de supabase/migrations/20261116000000_user_roles.sql. Substitui as
-- policies "Admins can manage ..." acima por "Staff can manage ..." (is_staff)
-- e redefine is_admin() para exigir conta ativa.
-- ===========================================================================

ALTER TABLE public.profiles DROP CONSTRAINT IF EXISTS profiles_role_check;
ALTER TABLE public.profiles
  ADD CONSTRAINT profiles_role_check CHECK (role IN ('admin', 'editor'));

ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS deactivated_at timestamptz;

REVOKE UPDATE ON public.profiles FROM anon, authenticated;
GRANT UPDATE (full_name, updated_at) ON public.profiles TO authenticated;

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role = 'admin'
      AND deactivated_at IS NULL
  );
$$;

CREATE OR REPLACE FUNCTION public.is_staff()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role IN ('admin', 'editor')
      AND deactivated_at IS NULL
  );
$$;

REVOKE ALL ON FUNCTION public.is_staff() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_staff() TO anon, authenticated, service_role;

DROP POLICY IF EXISTS "Admins can manage property types" ON public.property_types;
DROP POLICY IF EXISTS "Staff can manage property types" ON public.property_types;
CREATE POLICY "Staff can manage property types" ON public.property_types FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage cities" ON public.cities;
DROP POLICY IF EXISTS "Staff can manage cities" ON public.cities;
CREATE POLICY "Staff can manage cities" ON public.cities FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage neighborhoods" ON public.neighborhoods;
DROP POLICY IF EXISTS "Staff can manage neighborhoods" ON public.neighborhoods;
CREATE POLICY "Staff can manage neighborhoods" ON public.neighborhoods FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage features" ON public.features;
DROP POLICY IF EXISTS "Staff can manage features" ON public.features;
CREATE POLICY "Staff can manage features" ON public.features FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage properties" ON public.properties;
DROP POLICY IF EXISTS "Staff can manage properties" ON public.properties;
CREATE POLICY "Staff can manage properties" ON public.properties FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage property features" ON public.property_features;
DROP POLICY IF EXISTS "Staff can manage property features" ON public.property_features;
CREATE POLICY "Staff can manage property features" ON public.property_features FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can manage property media" ON public.property_media;
DROP POLICY IF EXISTS "Staff can manage property media" ON public.property_media;
CREATE POLICY "Staff can manage property media" ON public.property_media FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

DROP POLICY IF EXISTS "Admins can upload property storage" ON storage.objects;
DROP POLICY IF EXISTS "Staff can upload property storage" ON storage.objects;
CREATE POLICY "Staff can upload property storage"
ON storage.objects FOR INSERT
WITH CHECK (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_staff()
);

DROP POLICY IF EXISTS "Admins can update property storage" ON storage.objects;
DROP POLICY IF EXISTS "Staff can update property storage" ON storage.objects;
CREATE POLICY "Staff can update property storage"
ON storage.objects FOR UPDATE
USING (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_staff()
)
WITH CHECK (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_staff()
);

DROP POLICY IF EXISTS "Admins can delete property storage" ON storage.objects;
DROP POLICY IF EXISTS "Staff can delete property storage" ON storage.objects;
CREATE POLICY "Staff can delete property storage"
ON storage.objects FOR DELETE
USING (
  bucket_id IN ('property-images', 'property-floorplans')
  AND public.is_staff()
);

CREATE OR REPLACE FUNCTION public.prevent_profile_role_escalation()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (NEW.role IS DISTINCT FROM OLD.role
      OR NEW.deactivated_at IS DISTINCT FROM OLD.deactivated_at)
     AND auth.uid() IS NOT NULL
     AND NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem alterar papel ou status de usuários.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_profile_role_change ON public.profiles;
CREATE TRIGGER enforce_profile_role_change
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_profile_role_escalation();

CREATE OR REPLACE FUNCTION public.protect_last_admin()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  remaining integer;
BEGIN
  IF OLD.role = 'admin'
     AND OLD.deactivated_at IS NULL
     AND (
       TG_OP = 'DELETE'
       OR NEW.role IS DISTINCT FROM 'admin'
       OR NEW.deactivated_at IS NOT NULL
     ) THEN
    PERFORM pg_advisory_xact_lock(hashtext('public.profiles:last_admin'));

    SELECT count(*) INTO remaining
    FROM public.profiles
    WHERE role = 'admin'
      AND deactivated_at IS NULL
      AND id <> OLD.id;

    IF remaining = 0 THEN
      RAISE EXCEPTION 'Não é possível remover, rebaixar ou desativar o último administrador ativo.'
        USING ERRCODE = 'check_violation', HINT = 'last_admin';
    END IF;
  END IF;

  IF TG_OP = 'DELETE' THEN
    RETURN OLD;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS enforce_last_admin ON public.profiles;
CREATE TRIGGER enforce_last_admin
  BEFORE UPDATE OR DELETE ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.protect_last_admin();

-- Única porta para admins alterarem role/deactivated_at (o grant por coluna
-- continua travando as duas para authenticated). Triggers seguem valendo.
CREATE OR REPLACE FUNCTION public.admin_update_profile(
  target_id uuid,
  new_full_name text DEFAULT NULL,
  new_role text DEFAULT NULL,
  set_deactivated boolean DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL OR NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem gerenciar usuários.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  IF new_role IS NOT NULL AND new_role NOT IN ('admin', 'editor') THEN
    RAISE EXCEPTION 'Papel inválido.' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  IF new_full_name IS NOT NULL AND length(btrim(new_full_name)) NOT BETWEEN 2 AND 100 THEN
    RAISE EXCEPTION 'Nome inválido.' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  UPDATE public.profiles
  SET
    full_name = COALESCE(btrim(new_full_name), full_name),
    role = COALESCE(new_role, role),
    deactivated_at = CASE
      WHEN set_deactivated IS NULL THEN deactivated_at
      WHEN set_deactivated THEN COALESCE(deactivated_at, now())
      ELSE NULL
    END,
    updated_at = now()
  WHERE id = target_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Perfil não encontrado.' USING ERRCODE = 'no_data_found';
  END IF;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_update_profile(uuid, text, text, boolean) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_update_profile(uuid, text, text, boolean) TO authenticated;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'user_management_action') THEN
    CREATE TYPE public.user_management_action AS ENUM (
      'invited',
      'updated',
      'email_changed',
      'password_reset_sent',
      'deactivated',
      'reactivated',
      'deleted',
      'created',
      'password_set'
    );
  END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.user_management_events (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  actor_id uuid,
  actor_email text,
  target_id uuid,
  target_email text,
  action public.user_management_action NOT NULL,
  details jsonb NOT NULL DEFAULT '{}'::jsonb,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_user_management_events_created_at
  ON public.user_management_events (created_at DESC);

ALTER TABLE public.user_management_events ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON public.user_management_events FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.user_management_events TO authenticated;

DROP POLICY IF EXISTS "Admins can read user management events" ON public.user_management_events;
CREATE POLICY "Admins can read user management events"
  ON public.user_management_events FOR SELECT
  USING (public.is_admin());

CREATE OR REPLACE FUNCTION public.prevent_audit_mutation()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  RAISE EXCEPTION 'O log de auditoria é somente inclusão.'
    USING ERRCODE = 'insufficient_privilege';
END;
$$;

DROP TRIGGER IF EXISTS enforce_audit_append_only ON public.user_management_events;
CREATE TRIGGER enforce_audit_append_only
  BEFORE UPDATE OR DELETE ON public.user_management_events
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_audit_mutation();

-- ===========================================================================
-- Senhas definidas pelo admin (sem e-mail) e corte instantâneo de sessões
-- Espelho de supabase/migrations/20261117000000_admin_managed_passwords.sql.
-- Redefine is_admin()/is_staff() acima para recusar tokens anteriores ao corte.
-- ===========================================================================

ALTER TYPE public.user_management_action ADD VALUE IF NOT EXISTS 'created';
ALTER TYPE public.user_management_action ADD VALUE IF NOT EXISTS 'password_set';

ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS sessions_valid_after timestamptz;

REVOKE UPDATE ON public.profiles FROM anon, authenticated;
GRANT UPDATE (full_name, updated_at) ON public.profiles TO authenticated;

CREATE OR REPLACE FUNCTION public.current_session_auth_time()
RETURNS bigint
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT max((entry ->> 'timestamp')::bigint)
  FROM jsonb_array_elements(coalesce(auth.jwt() -> 'amr', '[]'::jsonb)) AS entry;
$$;

CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role = 'admin'
      AND deactivated_at IS NULL
      AND (
        sessions_valid_after IS NULL
        OR public.current_session_auth_time() >= extract(epoch FROM sessions_valid_after)
      )
  );
$$;

CREATE OR REPLACE FUNCTION public.is_staff()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1
    FROM public.profiles
    WHERE id = auth.uid()
      AND role IN ('admin', 'editor')
      AND deactivated_at IS NULL
      AND (
        sessions_valid_after IS NULL
        OR public.current_session_auth_time() >= extract(epoch FROM sessions_valid_after)
      )
  );
$$;

CREATE OR REPLACE FUNCTION public.my_access()
RETURNS TABLE (role text, active boolean, session_current boolean)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
STABLE
AS $$
  SELECT
    p.role,
    p.deactivated_at IS NULL,
    p.sessions_valid_after IS NULL
      OR coalesce(public.current_session_auth_time() >= extract(epoch FROM p.sessions_valid_after), false)
  FROM public.profiles p
  WHERE p.id = auth.uid();
$$;

REVOKE ALL ON FUNCTION public.my_access() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.my_access() TO authenticated;

CREATE OR REPLACE FUNCTION public.admin_revoke_sessions(target_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL OR NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem gerenciar usuários.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  UPDATE public.profiles
  SET sessions_valid_after = date_trunc('second', now()),
      updated_at = now()
  WHERE id = target_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Perfil não encontrado.' USING ERRCODE = 'no_data_found';
  END IF;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_revoke_sessions(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_revoke_sessions(uuid) TO authenticated;

-- Desativar também corta as sessões, na mesma escrita.
CREATE OR REPLACE FUNCTION public.admin_update_profile(
  target_id uuid,
  new_full_name text DEFAULT NULL,
  new_role text DEFAULT NULL,
  set_deactivated boolean DEFAULT NULL
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL OR NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem gerenciar usuários.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  IF new_role IS NOT NULL AND new_role NOT IN ('admin', 'editor') THEN
    RAISE EXCEPTION 'Papel inválido.' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  IF new_full_name IS NOT NULL AND length(btrim(new_full_name)) NOT BETWEEN 2 AND 100 THEN
    RAISE EXCEPTION 'Nome inválido.' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  UPDATE public.profiles
  SET
    full_name = COALESCE(btrim(new_full_name), full_name),
    role = COALESCE(new_role, role),
    deactivated_at = CASE
      WHEN set_deactivated IS NULL THEN deactivated_at
      WHEN set_deactivated THEN COALESCE(deactivated_at, now())
      ELSE NULL
    END,
    sessions_valid_after = CASE
      WHEN set_deactivated IS TRUE THEN date_trunc('second', now())
      ELSE sessions_valid_after
    END,
    updated_at = now()
  WHERE id = target_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Perfil não encontrado.' USING ERRCODE = 'no_data_found';
  END IF;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_update_profile(uuid, text, text, boolean) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_update_profile(uuid, text, text, boolean) TO authenticated;

CREATE OR REPLACE FUNCTION public.prevent_profile_role_escalation()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (NEW.role IS DISTINCT FROM OLD.role
      OR NEW.deactivated_at IS DISTINCT FROM OLD.deactivated_at
      OR NEW.sessions_valid_after IS DISTINCT FROM OLD.sessions_valid_after)
     AND auth.uid() IS NOT NULL
     AND NOT public.is_admin() THEN
    RAISE EXCEPTION 'Somente administradores podem alterar papel ou status de usuários.'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  RETURN NEW;
END;
$$;

-- ===========================================================================
-- Campos do feed Imovelweb (OpenNavent)
-- Espelho do esquema de supabase/migrations/20261202000001_imovelweb_feed_fields.sql.
-- Os IDs de catálogo das linhas do seed vêm no próprio seed, logo abaixo. O
-- casamento em massa de cidades/bairros por nome fica só na migration, porque
-- num banco novo as únicas linhas são as do seed.
-- ===========================================================================

ALTER TABLE property_types
  ADD COLUMN IF NOT EXISTS imovelweb_type_id integer,
  ADD COLUMN IF NOT EXISTS imovelweb_type_name text,
  ADD COLUMN IF NOT EXISTS imovelweb_subtype_id integer,
  ADD COLUMN IF NOT EXISTS imovelweb_subtype_name text;

ALTER TABLE property_types
  DROP CONSTRAINT IF EXISTS property_types_imovelweb_type_check;
ALTER TABLE property_types
  ADD CONSTRAINT property_types_imovelweb_type_check
  CHECK (
    (imovelweb_type_id IS NULL) = (imovelweb_type_name IS NULL)
    AND (imovelweb_subtype_id IS NULL) = (imovelweb_subtype_name IS NULL)
    AND (imovelweb_subtype_id IS NULL OR imovelweb_type_id IS NOT NULL)
  );

CREATE TABLE IF NOT EXISTS feature_imovelweb_codes (
  feature_id uuid NOT NULL REFERENCES features(id) ON DELETE CASCADE,
  imovelweb_type_id integer NOT NULL,
  characteristic_id text NOT NULL,
  PRIMARY KEY (feature_id, imovelweb_type_id)
);

ALTER TABLE feature_imovelweb_codes ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can read feature imovelweb codes" ON public.feature_imovelweb_codes;
CREATE POLICY "Public can read feature imovelweb codes" ON public.feature_imovelweb_codes
  FOR SELECT USING (true);

DROP POLICY IF EXISTS "Staff can manage feature imovelweb codes" ON public.feature_imovelweb_codes;
CREATE POLICY "Staff can manage feature imovelweb codes" ON public.feature_imovelweb_codes FOR ALL
  USING (public.is_staff()) WITH CHECK (public.is_staff());

ALTER TABLE cities ADD COLUMN IF NOT EXISTS imovelweb_location_id text;
ALTER TABLE neighborhoods ADD COLUMN IF NOT EXISTS imovelweb_location_id text;

-- Insert default Admin (password handled by Supabase Auth, but we can't create Auth easily in pure SQL without pgcrypto/extensions, usually we do it via Dashboard)
-- So the seed will insert types, cities, neighborhoods, features, and properties.

-- We assume an admin user exists or we create properties without checking auth (bypassing RLS or running as superuser)

-- Property Types
-- olx_property_type/olx_usage_type mapeiam para os enums fechados do VrSync;
-- cnm_tipo/cnm_finalidade para as listas fechadas do Chaves na Mão;
-- imovelweb_* para o catálogo de tipos/subtipos do Imovelweb (OpenNavent).
-- Tipo sem mapeamento não entra no feed daquele portal (ver migrations
-- 20260922000000, 20261202000000 e 20261202000001).
INSERT INTO property_types (id, name, slug, sort_order, olx_property_type, olx_usage_type, cnm_tipo, cnm_finalidade, imovelweb_type_id, imovelweb_type_name, imovelweb_subtype_id, imovelweb_subtype_name) VALUES
('11111111-1111-1111-1111-111111111111', 'Casa', 'casa', 1, 'Residential / Home', 'Residential', 'Casa / Sobrado', 'RE', 1, 'Casa', 5, 'Padrão'),
('22222222-2222-2222-2222-222222222222', 'Apartamento', 'apartamento', 2, 'Residential / Apartment', 'Residential', 'Apartamento', 'RE', 2, 'Apartamento', 1, 'Padrão'),
('33333333-3333-3333-3333-333333333333', 'Sobrado', 'sobrado', 3, 'Residential / Sobrado', 'Residential', 'Casa / Sobrado', 'RE', 1, 'Casa', 33, 'Sobrado'),
('44444444-4444-4444-4444-444444444444', 'Terreno', 'terreno', 4, 'Residential / Land Lot', 'Residential', 'Terreno / Lote', 'RE', 1003, 'Terreno', 8, 'Terreno Padrão'),
('55555555-5555-5555-5555-555555555555', 'Chácara', 'chacara', 5, 'Residential / Farm Ranch', 'Residential', 'Sítio / Chácara', 'RE', 1004, 'Rurais', 10, 'Chácara'),
('66666666-6666-6666-6666-666666666666', 'Casa em condomínio', 'casa-em-condominio', 6, 'Residential / Condo', 'Residential', 'Casa / Sobrado em Condomínio', 'RE', 1, 'Casa', 6, 'Casa de Condomínio')
ON CONFLICT (slug) DO NOTHING;

-- Cities
-- imovelweb_location_id é o idLocalidade do catálogo do Imovelweb.
INSERT INTO cities (id, name, state, slug, imovelweb_location_id) VALUES
('aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Curitiba', 'PR', 'curitiba', 'V1-C-106015')
ON CONFLICT (state, slug) DO NOTHING;

-- Neighborhoods
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id) VALUES
('bbbb1111-bbbb-1111-bbbb-1111bbbb1111', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Hauer', 'hauer', 'V1-D-508654'),
('bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Santa Felicidade', 'santa-felicidade', 'V1-D-508674'),
('bbbb3333-bbbb-3333-bbbb-3333bbbb3333', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Guaíra', 'guaira', 'V1-D-508653'),
('bbbb4444-bbbb-4444-bbbb-4444bbbb4444', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Bigorrilho', 'bigorrilho', 'V1-D-508629'),
('bbbb5555-bbbb-5555-bbbb-5555bbbb5555', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Pilarzinho', 'pilarzinho', 'V1-D-508667'),
('bbbb6666-bbbb-6666-bbbb-6666bbbb6666', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'Abranches', 'abranches', 'V1-D-508617')
ON CONFLICT (city_id, slug) DO NOTHING;

-- Features
-- olx_code mapeia para a lista fechada de Features do VrSync. Característica
-- sem código é apenas omitida do anúncio, não invalida o imóvel.
-- cnm_area_comum/cnm_area_privativa são os nomes exatos das listas oficiais
-- do Chaves na Mão; NULL nas duas = omitida daquele feed.
INSERT INTO features (id, name, slug, olx_code, cnm_area_comum, cnm_area_privativa) VALUES
('cccc1111-cccc-1111-cccc-1111cccc1111', 'Churrasqueira', 'churrasqueira', 'BBQ', 'Churrasqueira coletiva', 'Churrasqueira'),
('cccc2222-cccc-2222-cccc-2222cccc2222', 'Piscina', 'piscina', 'Pool', 'Piscina', 'Piscina'),
('cccc3333-cccc-3333-cccc-3333cccc3333', 'Elevador', 'elevador', 'Elevator', 'Elevador(es)', NULL),
('cccc4444-cccc-4444-cccc-4444cccc4444', 'Sacada', 'sacada', 'Balcony', NULL, 'Sacada'),
('cccc5555-cccc-5555-cccc-5555cccc5555', 'Área de serviço', 'area-de-servico', 'Laundry', NULL, 'Área de serviço'),
('cccc6666-cccc-6666-cccc-6666cccc6666', 'Portaria 24h', 'portaria-24h', 'Concierge 24h', 'Portaria 24h', NULL)
ON CONFLICT (slug) DO NOTHING;

-- Códigos de característica do Imovelweb, por idTipo (o catálogo varia por
-- tipo). Mesma regra da migration 20261202000001: Áreas Comuns quando existe
-- para o tipo, senão Área Privativa.
-- Por slug, não pelos UUIDs do seed: `npm run db:apply` também roda contra
-- um banco existente, onde as características podem ter outros ids.
INSERT INTO feature_imovelweb_codes (feature_id, imovelweb_type_id, characteristic_id)
SELECT f.id, m.type_id, m.code
FROM (VALUES
  ('churrasqueira',   2, '10048'),
  ('piscina',         2, '10140'),
  ('elevador',        2, '10071'),
  ('sacada',          2, '20199'),
  ('area-de-servico', 2, '20017'),
  ('portaria-24h',    2, '10158'),
  ('churrasqueira',   1, '20048'),
  ('piscina',         1, '10140'),
  ('elevador',        1, '20071'),
  ('sacada',          1, '20199'),
  ('area-de-servico', 1, '20017'),
  ('churrasqueira',   1004, '20048')
) AS m(slug, type_id, code)
JOIN features f ON f.slug = m.slug
ON CONFLICT (feature_id, imovelweb_type_id) DO NOTHING;

-- Properties
INSERT INTO properties (id, internal_code, title, slug, purpose, property_type_id, status, price, description, city_id, neighborhood_id, bedrooms, bathrooms, parking_spaces, total_area, featured)
VALUES
('dddd1111-dddd-1111-dddd-1111dddd1111', 'MIT-0001', 'Casa Comercial no Hauer', 'casa-comercial-no-hauer', 'sale', '11111111-1111-1111-1111-111111111111', 'published', 1000000.00, 'Excelente casa comercial', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb1111-bbbb-1111-bbbb-1111bbbb1111', 4, 3, 2, 300, true),
('dddd2222-dddd-2222-dddd-2222dddd2222', 'MIT-0002', 'Apartamento em Santa Felicidade', 'apartamento-em-santa-felicidade', 'sale', '22222222-2222-2222-2222-222222222222', 'published', 599000.00, 'Apartamento bem localizado', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 3, 2, 1, 90, true),
('dddd3333-dddd-3333-dddd-3333dddd3333', 'MIT-0003', 'Sobrado no Guaíra', 'sobrado-no-guaira', 'sale', '33333333-3333-3333-3333-333333333333', 'published', 499000.00, 'Sobrado amplo', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb3333-bbbb-3333-bbbb-3333bbbb3333', 3, 2, 2, 120, true),
('dddd4444-dddd-4444-dddd-4444dddd4444', 'MIT-0004', 'Apartamento no Bigorrilho', 'apartamento-no-bigorrilho', 'rent', '22222222-2222-2222-2222-222222222222', 'published', 4490.00, 'Excelente apartamento para alugar', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb4444-bbbb-4444-bbbb-4444bbbb4444', 2, 1, 1, 65, true),
('dddd5555-dddd-5555-dddd-5555dddd5555', 'MIT-0005', 'Casa em condomínio fechado Pilarzinho', 'casa-em-condominio-fechado-pilarzinho', 'sale', '66666666-6666-6666-6666-666666666666', 'published', 1795000.00, 'Casa alto padrão', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb5555-bbbb-5555-bbbb-5555bbbb5555', 4, 4, 3, 400, true),
('dddd6666-dddd-6666-dddd-6666dddd6666', 'MIT-0006', 'Terreno no Abranches', 'terreno-no-abranches', 'sale', '44444444-4444-4444-4444-444444444444', 'published', 730000.00, 'Excelente terreno para construção', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb6666-bbbb-6666-bbbb-6666bbbb6666', 0, 0, 0, 800, true),
('dddd7777-dddd-7777-dddd-7777dddd7777', 'MIT-0007', 'Apartamento vendido no Hauer', 'apartamento-vendido-no-hauer', 'sale', '22222222-2222-2222-2222-222222222222', 'sold', 420000.00, 'Imóvel vendido recentemente', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb1111-bbbb-1111-bbbb-1111bbbb1111', 2, 1, 1, 70, false),
('dddd8888-dddd-8888-dddd-8888dddd8888', 'MIT-0008', 'Casa alugada em Santa Felicidade', 'casa-alugada-em-santa-felicidade', 'rent', '11111111-1111-1111-1111-111111111111', 'rented', 3500.00, 'Imóvel alugado', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb2222-bbbb-2222-bbbb-2222bbbb2222', 3, 2, 2, 150, false),
('dddd9999-dddd-9999-dddd-9999dddd9999', 'MIT-0009', 'Rascunho de imóvel', 'rascunho-de-imovel', 'sale', '33333333-3333-3333-3333-333333333333', 'draft', 550000.00, 'Imóvel em rascunho para testes administrativos', 'aaaa1111-aaaa-1111-aaaa-1111aaaa1111', 'bbbb3333-bbbb-3333-bbbb-3333bbbb3333', 3, 2, 1, 110, false)
ON CONFLICT (internal_code) DO NOTHING;

-- Complete, plausible demo addresses and coordinates around each seeded Curitiba neighborhood.
UPDATE properties SET
  street = CASE internal_code
    WHEN 'MIT-0001' THEN 'Rua Anne Frank' WHEN 'MIT-0002' THEN 'Avenida Manoel Ribas'
    WHEN 'MIT-0003' THEN 'Avenida Presidente Kennedy' WHEN 'MIT-0004' THEN 'Rua Padre Anchieta'
    WHEN 'MIT-0005' THEN 'Rua Amauri Lange Silvério' WHEN 'MIT-0006' THEN 'Rua Mateus Leme'
    WHEN 'MIT-0007' THEN 'Rua Waldemar Kost' WHEN 'MIT-0008' THEN 'Rua Saturnino Miranda'
    ELSE 'Avenida Presidente Kennedy' END,
  number = CASE internal_code WHEN 'MIT-0001' THEN '2100' WHEN 'MIT-0002' THEN '4500' WHEN 'MIT-0003' THEN '1800' WHEN 'MIT-0004' THEN '1400' WHEN 'MIT-0005' THEN '600' WHEN 'MIT-0006' THEN '5200' WHEN 'MIT-0007' THEN '900' WHEN 'MIT-0008' THEN '300' ELSE '2200' END,
  postal_code = CASE internal_code WHEN 'MIT-0002' THEN '82400-000' WHEN 'MIT-0004' THEN '80730-000' WHEN 'MIT-0005' THEN '82120-000' WHEN 'MIT-0006' THEN '82130-000' ELSE '80000-000' END,
  state = 'PR',
  latitude = CASE internal_code WHEN 'MIT-0001' THEN -25.4802 WHEN 'MIT-0002' THEN -25.3952 WHEN 'MIT-0003' THEN -25.4727 WHEN 'MIT-0004' THEN -25.4324 WHEN 'MIT-0005' THEN -25.4008 WHEN 'MIT-0006' THEN -25.3746 WHEN 'MIT-0007' THEN -25.4778 WHEN 'MIT-0008' THEN -25.3918 ELSE -25.4689 END,
  longitude = CASE internal_code WHEN 'MIT-0001' THEN -49.2537 WHEN 'MIT-0002' THEN -49.3286 WHEN 'MIT-0003' THEN -49.2801 WHEN 'MIT-0004' THEN -49.2948 WHEN 'MIT-0005' THEN -49.3059 WHEN 'MIT-0006' THEN -49.2705 WHEN 'MIT-0007' THEN -49.2561 WHEN 'MIT-0008' THEN -49.3332 ELSE -49.2762 END
WHERE internal_code BETWEEN 'MIT-0001' AND 'MIT-0009';

-- Sync internal code sequence after fixed seed codes (only if migration 00001 was applied)
DO $$
BEGIN
  IF to_regclass('public.property_internal_code_seq') IS NOT NULL THEN
    PERFORM setval(
      'property_internal_code_seq',
      GREATEST(
        (SELECT COALESCE(MAX(CAST(SUBSTRING(internal_code FROM 5) AS integer)), 0) FROM properties),
        1
      ),
      true
    );
  END IF;
END $$;

-- Property Features
INSERT INTO property_features (property_id, feature_id) VALUES
('dddd2222-dddd-2222-dddd-2222dddd2222', 'cccc1111-cccc-1111-cccc-1111cccc1111'),
('dddd2222-dddd-2222-dddd-2222dddd2222', 'cccc3333-cccc-3333-cccc-3333cccc3333'),
('dddd5555-dddd-5555-dddd-5555dddd5555', 'cccc1111-cccc-1111-cccc-1111cccc1111'),
('dddd5555-dddd-5555-dddd-5555dddd5555', 'cccc2222-cccc-2222-cccc-2222cccc2222'),
('dddd5555-dddd-5555-dddd-5555dddd5555', 'cccc6666-cccc-6666-cccc-6666cccc6666')
ON CONFLICT DO NOTHING;

-- Insert bucket if we could (must be done in console or through API usually, but SQL can be used if extension pg_net is available or direct insert to storage.buckets)
-- INSERT INTO storage.buckets (id, name, public) VALUES ('property-images', 'property-images', true) ON CONFLICT DO NOTHING;

-- Property Media
-- Seis fotos por imóvel publicado. O número não é decorativo: o feed
-- OLX/ZAP/VivaReal exige no mínimo 5 imagens por anúncio, então sem estas
-- linhas nenhum imóvel local passaria na geração do feed e o XML sairia vazio.
--
-- As URLs apontam para um placeholder do próprio site — em desenvolvimento não
-- há objetos no bucket, e o que importa aqui é a contagem e a ordenação.
--
-- Os imóveis são endereçados pelos UUIDs fixos do seed, e não por faixa de
-- internal_code: `npm run db:apply` também roda em produção, e lá pode existir
-- um imóvel real com código MIT-0001. Casar por UUID é o que garante que este
-- bloco só toca as linhas de demonstração.
INSERT INTO property_media (property_id, storage_path, public_url, media_type, alt_text, sort_order, is_cover)
SELECT
  p.id,
  'seed/' || p.internal_code || '-' || g.n || '.jpg',
  '/images/keys-on-table.jpg',
  'image',
  'Foto ' || g.n || ' de ' || p.title,
  g.n - 1,
  g.n = 1
FROM properties p
CROSS JOIN generate_series(1, 6) AS g(n)
WHERE p.id IN (
  'dddd1111-dddd-1111-dddd-1111dddd1111', 'dddd2222-dddd-2222-dddd-2222dddd2222',
  'dddd3333-dddd-3333-dddd-3333dddd3333', 'dddd4444-dddd-4444-dddd-4444dddd4444',
  'dddd5555-dddd-5555-dddd-5555dddd5555', 'dddd6666-dddd-6666-dddd-6666dddd6666',
  'dddd7777-dddd-7777-dddd-7777dddd7777', 'dddd8888-dddd-8888-dddd-8888dddd8888',
  'dddd9999-dddd-9999-dddd-9999dddd9999'
)
  AND NOT EXISTS (SELECT 1 FROM property_media m WHERE m.property_id = p.id);

-- A capa também é referenciada por properties.cover_image_id.
UPDATE properties p
SET cover_image_id = m.id
FROM property_media m
WHERE m.property_id = p.id
  AND m.is_cover
  AND p.cover_image_id IS NULL
  AND m.storage_path LIKE 'seed/%';

-- Descrições do seed tinham ~20 caracteres, abaixo do mínimo de 50 exigido
-- pelo feed (e agora pelo propertySchema). Completa as curtas.
UPDATE properties
SET description = description ||
  ' Imóvel de demonstração cadastrado pelo seed, com texto longo o suficiente para atender ao mínimo exigido pelos portais.'
WHERE id IN (
  'dddd1111-dddd-1111-dddd-1111dddd1111', 'dddd2222-dddd-2222-dddd-2222dddd2222',
  'dddd3333-dddd-3333-dddd-3333dddd3333', 'dddd4444-dddd-4444-dddd-4444dddd4444',
  'dddd5555-dddd-5555-dddd-5555dddd5555', 'dddd6666-dddd-6666-dddd-6666dddd6666',
  'dddd7777-dddd-7777-dddd-7777dddd7777', 'dddd8888-dddd-8888-dddd-8888dddd8888',
  'dddd9999-dddd-9999-dddd-9999dddd9999'
)
  AND length(coalesce(description, '')) < 50;
