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

-- >>> portal_catalog (gerado)
-- Catálogo dos portais: tipo, cidade, bairro e característica deixam de ser
-- texto livre e passam a ser escolhidos de listas que os portais aceitam.
--
-- GERADO por scripts/build-portal-catalog.ts. Não edite à mão: mude
-- supabase/catalog/ e rode o script. Idempotente.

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

-- ---------------------------------------------------------------------------
-- 5. Tipos de imóvel
-- ---------------------------------------------------------------------------
INSERT INTO property_types (id, name, slug, sort_order, olx_property_type, olx_usage_type, cnm_tipo, cnm_finalidade,
  imovelweb_type_id, imovelweb_type_name, imovelweb_subtype_id, imovelweb_subtype_name, in_catalog)
VALUES
  ('22222222-2222-2222-2222-222222222222'::uuid, 'Apartamento', 'apartamento', 1, 'Residential / Apartment', 'Residential', 'Apartamento', 'RE', 2, 'Apartamento', 1, 'Padrão', true),
  ('11111111-1111-1111-1111-111111111111'::uuid, 'Casa', 'casa', 2, 'Residential / Home', 'Residential', 'Casa / Sobrado', 'RE', 1, 'Casa', 5, 'Padrão', true),
  ('66666666-6666-6666-6666-666666666666'::uuid, 'Casa em condomínio', 'casa-em-condominio', 3, 'Residential / Condo', 'Residential', 'Casa / Sobrado em Condomínio', 'RE', 1, 'Casa', 6, 'Casa de Condomínio', true),
  ('33333333-3333-3333-3333-333333333333'::uuid, 'Sobrado', 'sobrado', 4, 'Residential / Sobrado', 'Residential', 'Casa / Sobrado', 'RE', 1, 'Casa', 33, 'Sobrado', true),
  (gen_random_uuid(), 'Cobertura', 'cobertura', 5, 'Residential / Penthouse', 'Residential', 'Cobertura', 'RE', 2, 'Apartamento', 26, 'Cobertura', true),
  (gen_random_uuid(), 'Flat', 'flat', 6, 'Residential / Flat', 'Residential', 'Flat', 'RE', 2, 'Apartamento', 4, 'Flat', true),
  (gen_random_uuid(), 'Kitnet', 'kitnet', 7, 'Residential / Kitnet', 'Residential', 'Kitnet / Stúdio', 'RE', 2, 'Apartamento', 2, 'Kitchenette/Studio', true),
  (gen_random_uuid(), 'Studio', 'studio', 8, 'Residential / Studio', 'Residential', 'Kitnet / Stúdio', 'RE', 2, 'Apartamento', 2, 'Kitchenette/Studio', true),
  (gen_random_uuid(), 'Loft', 'loft', 9, 'Residential / Loft', 'Residential', 'Loft', 'RE', 2, 'Apartamento', 3, 'Loft', true),
  ('44444444-4444-4444-4444-444444444444'::uuid, 'Terreno', 'terreno', 10, 'Residential / Land Lot', 'Residential', 'Terreno / Lote', 'RE', 1003, 'Terreno', 8, 'Terreno Padrão', true),
  (gen_random_uuid(), 'Terreno em condomínio', 'terreno-em-condominio', 11, 'Residential / Land Lot', 'Residential', 'Terreno em Condomínio', 'RE', 1003, 'Terreno', 9, 'Loteamento/Condomínio', true),
  (gen_random_uuid(), 'Terreno comercial', 'terreno-comercial', 12, 'Commercial / Land Lot', 'Commercial', 'Terreno comercial', 'CO', 1003, 'Terreno', 8, 'Terreno Padrão', true),
  ('55555555-5555-5555-5555-555555555555'::uuid, 'Chácara', 'chacara', 13, 'Residential / Farm Ranch', 'Residential', 'Sítio / Chácara', 'RE', 1004, 'Rurais', 10, 'Chácara', true),
  (gen_random_uuid(), 'Sítio', 'sitio', 14, 'Residential / Farm Ranch', 'Residential', 'Sítio / Chácara', 'RE', 1004, 'Rurais', 11, 'Sítio', true),
  (gen_random_uuid(), 'Fazenda', 'fazenda', 15, 'Residential / Farm Ranch', 'Residential', 'Fazenda', 'CO', 1004, 'Rurais', 12, 'Fazenda', true),
  (gen_random_uuid(), 'Sala comercial', 'sala-comercial', 16, 'Commercial / Office', 'Commercial', 'Conj. Comercial / Sala', 'CO', 1005, 'Comercial', 16, 'Conjunto Comercial/sala', true),
  (gen_random_uuid(), 'Loja', 'loja', 17, 'Commercial / Loja', 'Commercial', 'Loja / Comércio', 'CO', 1005, 'Comercial', 19, 'Loja/Salão', true),
  (gen_random_uuid(), 'Galpão', 'galpao', 18, 'Commercial / Industrial', 'Commercial', 'Barracão / Galpão', 'CO', 1005, 'Comercial', 20, 'Galpão/Depósito/Barracão', true),
  (gen_random_uuid(), 'Prédio comercial', 'predio-comercial', 19, 'Commercial / Edificio Comercial', 'Commercial', 'Edifício', 'CO', 1005, 'Comercial', 15, 'Prédio Inteiro', true),
  (gen_random_uuid(), 'Consultório', 'consultorio', 20, 'Commercial / Consultorio', 'Commercial', 'Consultório', 'CO', 1005, 'Comercial', 28, 'Consultório', true),
  (gen_random_uuid(), 'Casa comercial', 'casa-comercial', 21, 'Commercial / Business', 'Commercial', 'Casa / Sobrado Comercial', 'CO', 1005, 'Comercial', 17, 'Casa Comercial', true),
  (gen_random_uuid(), 'Garagem', 'garagem', 22, 'Commercial / Garage', 'Commercial', 'Garagem', 'CO', 1005, 'Comercial', 14, 'Box/Garagem', true)
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name, sort_order = EXCLUDED.sort_order, active = true, in_catalog = true,
  olx_property_type = EXCLUDED.olx_property_type, olx_usage_type = EXCLUDED.olx_usage_type,
  cnm_tipo = EXCLUDED.cnm_tipo, cnm_finalidade = EXCLUDED.cnm_finalidade,
  imovelweb_type_id = EXCLUDED.imovelweb_type_id, imovelweb_type_name = EXCLUDED.imovelweb_type_name,
  imovelweb_subtype_id = EXCLUDED.imovelweb_subtype_id, imovelweb_subtype_name = EXCLUDED.imovelweb_subtype_name;

-- ---------------------------------------------------------------------------
-- 6. Características
-- ---------------------------------------------------------------------------
INSERT INTO features (id, name, slug, scope, olx_code, cnm_area_comum, cnm_area_privativa, cnm_tipos, property_type_slugs, in_catalog)
VALUES
  (gen_random_uuid(), 'Aceita animais', 'aceita-animais', 'unit', 'Pets Allowed', NULL, 'Aceita Pet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft']::text[], true),
  (gen_random_uuid(), 'Alarme', 'alarme', 'unit', 'Alarm System', NULL, 'Alarme', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial', 'Garagem']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'terreno-comercial', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Ambientes integrados', 'ambientes-integrados', 'unit', 'Integrated Environments', NULL, 'Ambientes integrados', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Aquecedor', 'aquecedor', 'unit', 'Heating', NULL, 'Aquecedor', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Consultório', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Ar-condicionado', 'ar-condicionado', 'unit', 'Cooling', NULL, 'Ar Condicionado', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  ('cccc5555-cccc-5555-cccc-5555cccc5555'::uuid, 'Área de serviço', 'area-de-servico', 'unit', 'Laundry', NULL, 'Área de serviço', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Armários embutidos', 'armarios-embutidos', 'unit', 'Builtin Wardrobe', NULL, 'Armário(s) embutido(s)', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Armários na cozinha', 'armarios-na-cozinha', 'unit', 'Kitchen Cabinets', NULL, 'Cozinha com armário(s)', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Armários no banheiro', 'armarios-no-banheiro', 'unit', 'Bathroom Cabinets', NULL, 'Banheiro(s) com armário(s)', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Armários no quarto', 'armarios-no-quarto', 'unit', 'Bedroom Wardrobe', NULL, 'Quarto(s) com armário(s)', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'loft', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'Árvores frutíferas', 'arvores-frutiferas', 'unit', 'Fruit Trees', NULL, 'Árvores frutíferas', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Terreno / Lote', 'Sítio / Chácara', 'Fazenda', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'terreno', 'chacara', 'sitio', 'fazenda', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Banheira', 'banheira', 'unit', 'Bathtub', NULL, 'Banheira', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'loft']::text[], true),
  (gen_random_uuid(), 'Banheiro de serviço', 'banheiro-de-servico', 'unit', 'Service Bathroom', NULL, 'Banheiro funcionária(o)', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Biblioteca', 'biblioteca', 'unit', 'Library', NULL, 'Biblioteca', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft']::text[], true),
  (gen_random_uuid(), 'Box blindex', 'box-blindex', 'unit', 'Blindex Box', NULL, 'Banheiro com box blindex', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Câmeras de segurança no imóvel', 'cameras-de-seguranca-no-imovel', 'unit', 'Security Camera', NULL, 'Câmeras de segurança', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Canil', 'canil', 'unit', 'Dog Kennel', NULL, 'Canil', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Barracão / Galpão']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'galpao']::text[], true),
  (gen_random_uuid(), 'Carpete', 'carpete', 'unit', 'Carpet', NULL, 'Carpete', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Carregador para carro elétrico privativo', 'carregador-para-carro-eletrico-privativo', 'unit', 'Electric Charger', NULL, 'Carregador para carro elétrico', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Barracão / Galpão', 'Casa / Sobrado Comercial', 'Garagem']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'galpao', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Casa de caseiro', 'casa-de-caseiro', 'unit', 'Caretaker House', NULL, 'Casa para caseiro', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Casa nos fundos', 'casa-nos-fundos', 'unit', 'Background House', NULL, 'Casa nos fundos', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Casa sede', 'casa-sede', 'unit', 'Headquarters', NULL, 'Casa sede', ARRAY['Fazenda']::text[], ARRAY['fazenda']::text[], true),
  (gen_random_uuid(), 'Celeiro', 'celeiro', 'unit', 'Barn', NULL, 'Celeiro', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Churrasqueira privativa', 'churrasqueira-privativa', 'unit', 'BBQ', NULL, 'Churrasqueira', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Closet', 'closet', 'unit', 'Closet', NULL, 'Closet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Copa', 'copa', 'unit', 'Copa', NULL, 'Copa', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'loft', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Cozinha americana', 'cozinha-americana', 'unit', 'American Kitchen', NULL, 'Cozinha americana', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'Cozinha ampla', 'cozinha-ampla', 'unit', 'Large Kitchen', NULL, 'Cozinha ampla', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'galpao', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Cozinha gourmet', 'cozinha-gourmet', 'unit', 'Gourmet Kitchen', NULL, 'Cozinha gourmet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Cozinha independente', 'cozinha-independente', 'unit', NULL, NULL, 'Cozinha independente', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Barracão / Galpão', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'loft']::text[], true),
  (gen_random_uuid(), 'Curral', 'curral', 'unit', 'Corral', NULL, 'Curral', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Deck', 'deck', 'unit', 'Deck', NULL, 'Deck', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Dependência de empregados', 'dependencia-de-empregados', 'unit', 'Employee Dependency', NULL, 'Dependência de empregada', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Despensa', 'despensa', 'unit', 'Pantry', NULL, 'Despensa', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Loja / Comércio', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'loja', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Edícula', 'edicula', 'unit', 'Edicule', NULL, 'Edícula', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'Elevador privativo', 'elevador-privativo', 'unit', 'Elevator', NULL, 'Elevador privativo', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura']::text[], true),
  (gen_random_uuid(), 'Energia solar', 'energia-solar', 'unit', 'Solar Energy', NULL, 'Painel solar', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Entrada de serviço', 'entrada-de-servico', 'unit', 'Service Entrance', NULL, 'Entrada de serviço', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Entrada independente', 'entrada-independente', 'unit', NULL, NULL, 'Entrada independente', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado']::text[], true),
  (gen_random_uuid(), 'Escritório', 'escritorio', 'unit', 'Home Office', NULL, 'Escritório', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Loja / Comércio', 'Barracão / Galpão']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'loja', 'galpao']::text[], true),
  (gen_random_uuid(), 'Espaço gourmet privativo', 'espaco-gourmet-privativo', 'unit', 'Gourmet Area', NULL, 'Espaço gourmet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Esquina', 'esquina', 'unit', 'Corner Property', NULL, 'Esquina', ARRAY['Terreno / Lote', 'Terreno em Condomínio', 'Terreno comercial']::text[], ARRAY['terreno', 'terreno-em-condominio', 'terreno-comercial']::text[], true),
  (gen_random_uuid(), 'Fechadura digital', 'fechadura-digital', 'unit', 'Digital Locker', NULL, 'Fechadura digital', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Forno a lenha', 'forno-a-lenha', 'unit', 'Pizza Oven', NULL, 'Forno a lenha', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Hidromassagem', 'hidromassagem', 'unit', 'Whirlpool', NULL, 'Hidromassagem', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Horta', 'horta', 'unit', 'Vegetable Garden', NULL, 'Horta', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Internet', 'internet', 'unit', 'Internet Connection', NULL, 'Internet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno / Lote', 'Terreno em Condomínio', 'Terreno comercial', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'terreno-comercial', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Isolamento acústico', 'isolamento-acustico', 'unit', 'Soundproofing', NULL, 'Isolamento acústico', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Janelas amplas', 'janelas-amplas', 'unit', 'Large Window', NULL, 'Janelas amplas', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Janelas de alumínio', 'janelas-de-aluminio', 'unit', 'Aluminium Window', NULL, 'Janelas em alumínio', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'loft', 'chacara', 'sitio', 'sala-comercial', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Jardim', 'jardim', 'unit', 'Garden Area', NULL, 'Jardim', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Lago', 'lago', 'unit', 'Lake', NULL, 'Lago', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Lareira', 'lareira', 'unit', 'Fireplace', NULL, 'Lareira', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Lavabo', 'lavabo', 'unit', 'Lavabo', NULL, 'Lavabo', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio', 'fazenda', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Lavanderia privativa', 'lavanderia-privativa', 'unit', 'Laundry', NULL, 'Lavanderia', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Mezanino', 'mezanino', 'unit', 'Mezzanine', NULL, 'Mezanino', ARRAY['Loja / Comércio', 'Barracão / Galpão']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Móveis planejados', 'moveis-planejados', 'unit', 'Planned Furniture', NULL, 'Móveis planejados', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Ofurô', 'ofuro', 'unit', 'Hot Tub', NULL, 'Ofurô', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Pé-direito alto', 'pe-direito-alto', 'unit', 'High Ceiling Height', NULL, 'Pé direito alto', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Piscina privativa', 'piscina-privativa', 'unit', 'Private Pool', NULL, 'Piscina', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Piso de madeira', 'piso-de-madeira', 'unit', 'Wood Floor', NULL, 'Piso de madeira', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício', 'Consultório', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'predio-comercial', 'consultorio', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Piso elevado', 'piso-elevado', 'unit', 'Raised Floor', NULL, 'Piso elevado', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Barracão / Galpão', 'Consultório']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'galpao', 'consultorio']::text[], true),
  (gen_random_uuid(), 'Piso frio', 'piso-frio', 'unit', 'Cold Floor', NULL, 'Piso frio', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Kitnet / Stúdio', 'Conj. Comercial / Sala', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'kitnet', 'studio', 'sala-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Piso laminado', 'piso-laminado', 'unit', 'Laminated Floor', NULL, 'Piso laminado', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Piso vinílico', 'piso-vinilico', 'unit', 'Vinyl Floor', NULL, 'Piso vinílico', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno / Lote', 'Terreno em Condomínio', 'Terreno comercial', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial', 'Garagem']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'terreno-comercial', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Playground privativo', 'playground-privativo', 'unit', 'Playground', NULL, 'Playground', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Poço', 'poco', 'unit', 'Well', NULL, 'Poço', ARRAY['Sítio / Chácara', 'Fazenda']::text[], ARRAY['chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Porcelanato', 'porcelanato', 'unit', 'Porcelain', NULL, 'Piso porcelanato', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Consultório', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'sala-comercial', 'loja', 'consultorio', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Portão eletrônico', 'portao-eletronico', 'unit', 'Electronic Gate', NULL, 'Portão automático', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Sítio / Chácara', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'chacara', 'sitio', 'fazenda', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Quintal', 'quintal', 'unit', 'Backyard', NULL, 'Quintal', ARRAY['Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Casa / Sobrado Comercial']::text[], ARRAY['casa', 'casa-em-condominio', 'sobrado', 'casa-comercial']::text[], true),
  ('cccc4444-cccc-4444-cccc-4444cccc4444'::uuid, 'Sacada', 'sacada', 'unit', 'Balcony', NULL, 'Sacada', ARRAY['Apartamento', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Sacada com churrasqueira', 'sacada-com-churrasqueira', 'unit', 'Barbecue Balcony', NULL, 'Sacada com churrasqueira', ARRAY['Apartamento', 'Cobertura', 'Loft']::text[], ARRAY['apartamento', 'cobertura', 'loft']::text[], true),
  (gen_random_uuid(), 'Sala de jantar', 'sala-de-jantar', 'unit', 'Dinner Room', NULL, 'Sala de jantar', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Sítio / Chácara']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'Sanca', 'sanca', 'unit', 'Sanca', NULL, 'Sanca em gesso', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Sauna privativa', 'sauna-privativa', 'unit', 'Sauna', NULL, 'Sauna', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'TV a cabo', 'tv-a-cabo', 'unit', 'Cable Television', NULL, 'TV a cabo', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Varanda gourmet', 'varanda-gourmet', 'unit', 'Gourmet Balcony', NULL, 'Varanda gourmet', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'chacara', 'sitio']::text[], true),
  (gen_random_uuid(), 'Ventilação natural', 'ventilacao-natural', 'unit', 'Natural Ventilation', NULL, 'Ventilação natural', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial', 'Garagem']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Vista panorâmica', 'vista-panoramica', 'unit', 'Panoramic View', NULL, 'Vista panorâmica', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Edifício', 'Consultório', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'predio-comercial', 'consultorio', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Vista para o mar', 'vista-para-o-mar', 'unit', 'Ocean View', NULL, 'Vista para o mar', ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno / Lote', 'Terreno em Condomínio', 'Loja / Comércio', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'loja', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Academia', 'academia', 'condo', 'Gym', 'Academia', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Acessibilidade', 'acessibilidade', 'condo', 'Disabled Access', 'Acessibilidade', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Aquecimento central', 'aquecimento-central', 'condo', NULL, 'Aquecimento central', NULL, ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Área de lazer', 'area-de-lazer', 'condo', 'Recreation Area', 'Área de lazer', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft']::text[], true),
  (gen_random_uuid(), 'Área verde', 'area-verde', 'condo', 'Green space / Park', 'Área verde', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial']::text[], true),
  (gen_random_uuid(), 'Bar na piscina', 'bar-na-piscina', 'condo', 'Pool Bar', 'Piscina com bar', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Bicicletário', 'bicicletario', 'condo', 'Bicycles Place', 'Bicicletário', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Brinquedoteca', 'brinquedoteca', 'condo', 'Toys Place', 'Brinquedoteca', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Terreno em Condomínio']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio']::text[], true),
  (gen_random_uuid(), 'Câmeras de segurança do condomínio', 'cameras-de-seguranca-do-condominio', 'condo', 'Security Camera', 'Câmeras de segurança', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Garagem']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'terreno-comercial', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Campo de futebol', 'campo-de-futebol', 'condo', 'Football Field', 'Campo de futebol', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Campo de golfe', 'campo-de-golfe', 'condo', 'Golf Field', 'Campo de golfe', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Terreno em Condomínio', 'Sítio / Chácara', 'Fazenda']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'fazenda']::text[], true),
  (gen_random_uuid(), 'Carregador para carro elétrico do condomínio', 'carregador-para-carro-eletrico-do-condominio', 'condo', 'Electric Charger', 'Carregador para carro elétrico', NULL, ARRAY['Apartamento', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício']::text[], ARRAY['apartamento', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Churrasqueira do condomínio', 'churrasqueira-do-condominio', 'condo', 'BBQ', 'Churrasqueira coletiva', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Cinema', 'cinema', 'condo', 'Media Room', 'Cinema', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Coleta seletiva de lixo', 'coleta-seletiva-de-lixo', 'condo', 'Eco Garbage Collector', 'Coleta seletiva de lixo', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Coworking', 'coworking', 'condo', 'Coworking', 'Coworking', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft']::text[], true),
  ('cccc3333-cccc-3333-cccc-3333cccc3333'::uuid, 'Elevador', 'elevador', 'condo', 'Elevator', 'Elevador(es)', NULL, ARRAY['Apartamento', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício']::text[], ARRAY['apartamento', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'loja', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Espaço gourmet do condomínio', 'espaco-gourmet-do-condominio', 'condo', 'Gourmet Area', 'Espaço gourmet', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Espaço jovem', 'espaco-jovem', 'condo', 'Teen Space', 'Espaço jovem', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Espaço pet', 'espaco-pet', 'condo', 'Pet Space', 'Área para pets', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio']::text[], true),
  (gen_random_uuid(), 'Espaço zen', 'espaco-zen', 'condo', 'Zen Space', 'Espaço zen', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'kitnet', 'studio', 'loft', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Espelho d''água', 'espelho-dagua', 'condo', 'Reflective Pool', 'Espelho d''água', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Gerador de energia', 'gerador-de-energia', 'condo', 'Generator', 'Gerador de energia', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Guarita', 'guarita', 'condo', NULL, 'Guarita', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Heliponto', 'heliponto', 'condo', 'Helipad', 'Heliponto', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Terreno em Condomínio', 'Fazenda', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'loft', 'terreno-em-condominio', 'fazenda', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Interfone', 'interfone', 'condo', 'Intercom', 'Interfone', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Lavanderia do condomínio', 'lavanderia-do-condominio', 'condo', 'Laundry', 'Lavanderia compartilhada', NULL, ARRAY['Apartamento', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Edifício']::text[], ARRAY['apartamento', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Manobrista', 'manobrista', 'condo', 'Valet Parking', 'Manobrista', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Edifício', 'Consultório', 'Garagem']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'predio-comercial', 'consultorio', 'garagem']::text[], true),
  (gen_random_uuid(), 'Marina', 'marina', 'condo', 'Marina', 'Marina para barcos', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Terreno em Condomínio']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'terreno-em-condominio']::text[], true),
  (gen_random_uuid(), 'Piscina do condomínio', 'piscina-do-condominio', 'condo', 'Pool', 'Piscina', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Piscina aquecida do condomínio', 'piscina-aquecida-do-condominio', 'condo', 'Heated Pool', 'Piscina aquecida', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Piscina coberta do condomínio', 'piscina-coberta-do-condominio', 'condo', 'Covered Pool', 'Piscina coberta', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Piscina infantil do condomínio', 'piscina-infantil-do-condominio', 'condo', 'Childrens Pool', 'Piscina infantil', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Pista de caminhada', 'pista-de-caminhada', 'condo', 'Jogging track', 'Pista de corrida/caminhada', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Pista de skate', 'pista-de-skate', 'condo', 'Skate Lane', 'Pista de skate', NULL, ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Playground do condomínio', 'playground-do-condominio', 'condo', 'Playground', 'Playground', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'fazenda', 'predio-comercial']::text[], true),
  ('cccc6666-cccc-6666-cccc-6666cccc6666'::uuid, 'Portaria 24h', 'portaria-24h', 'condo', 'Concierge 24h', 'Portaria 24h', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício', 'Garagem']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Quadra de areia', 'quadra-de-areia', 'condo', 'Sand Pit', 'Quadra de areia', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Sítio / Chácara', 'Fazenda', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'chacara', 'sitio', 'fazenda', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Quadra de squash', 'quadra-de-squash', 'condo', 'Squash', 'Quadra squash', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Quadra de tênis', 'quadra-de-tenis', 'condo', 'Tennis court', 'Quadra de tênis', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício', 'Consultório']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'predio-comercial', 'consultorio']::text[], true),
  (gen_random_uuid(), 'Quadra poliesportiva', 'quadra-poliesportiva', 'condo', 'Sports Court', 'Quadra poliesportiva', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Redário', 'redario', 'condo', 'Redario', 'Espaço redário', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Restaurante', 'restaurante', 'condo', 'Restaurant', 'Restaurante privativo', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Ronda', 'ronda', 'condo', 'Patrol', 'Ronda/Vigilância', NULL, ARRAY['Casa / Sobrado em Condomínio', 'Terreno em Condomínio']::text[], ARRAY['casa-em-condominio', 'terreno-em-condominio']::text[], true),
  (gen_random_uuid(), 'Sala de beleza', 'sala-de-beleza', 'condo', 'Beauty Room', 'Sala de beleza', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Conj. Comercial / Sala', 'Edifício', 'Consultório']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'sala-comercial', 'predio-comercial', 'consultorio']::text[], true),
  (gen_random_uuid(), 'Sala de convenções', 'sala-de-convencoes', 'condo', 'Convention Hall', 'Sala(s) de convenções', NULL, ARRAY['Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['sala-comercial', 'galpao', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Sala de massagem', 'sala-de-massagem', 'condo', 'Massage Room', 'Sala de massagem', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Sala de reuniões', 'sala-de-reunioes', 'condo', 'Meeting Room', 'Sala reuniões', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Loft', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'loft', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Salão de festas', 'salao-de-festas', 'condo', 'Party Room', 'Salão de festas', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Salão de jogos', 'salao-de-jogos', 'condo', 'Game room', 'Salão de jogos', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Sauna do condomínio', 'sauna-do-condominio', 'condo', 'Sauna', 'Sauna', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Serviços pay-per-use', 'servicos-pay-per-use', 'condo', 'Pay-per-use Services', 'Serviços pay per use', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Solário', 'solario', 'condo', 'Solarium', 'Solárium', NULL, ARRAY['Apartamento', 'Casa / Sobrado', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno / Lote', 'Terreno em Condomínio', 'Sítio / Chácara', 'Fazenda', 'Conj. Comercial / Sala', 'Barracão / Galpão', 'Edifício', 'Casa / Sobrado Comercial']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'galpao', 'predio-comercial', 'casa-comercial']::text[], true),
  (gen_random_uuid(), 'Spa', 'spa', 'condo', 'Spa', 'Spa', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Edifício', 'Consultório']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'predio-comercial', 'consultorio']::text[], true),
  (gen_random_uuid(), 'Vagas para visitantes', 'vagas-para-visitantes', 'condo', 'Guest Parking', 'Vaga(s) para visitantes', NULL, ARRAY['Apartamento', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno-em-condominio', 'sala-comercial', 'predio-comercial']::text[], true),
  (gen_random_uuid(), 'Vestiário', 'vestiario', 'condo', NULL, 'Vestiário', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Conj. Comercial / Sala', 'Edifício']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'flat', 'kitnet', 'studio', 'loft']::text[], true),
  (gen_random_uuid(), 'Vigilância 24h', 'vigilancia-24h', 'condo', 'Security Guard on Duty', 'Segurança 24h', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Flat', 'Kitnet / Stúdio', 'Loft', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Loja / Comércio', 'Barracão / Galpão', 'Edifício']::text[], ARRAY['apartamento', 'casa', 'casa-em-condominio', 'sobrado', 'cobertura', 'flat', 'kitnet', 'studio', 'loft', 'terreno', 'terreno-em-condominio', 'terreno-comercial', 'chacara', 'sitio', 'fazenda', 'sala-comercial', 'loja', 'galpao', 'predio-comercial', 'consultorio', 'casa-comercial', 'garagem']::text[], true),
  (gen_random_uuid(), 'Zelador', 'zelador', 'condo', 'Caretaker', 'Zelador', NULL, ARRAY['Apartamento', 'Casa / Sobrado em Condomínio', 'Cobertura', 'Terreno em Condomínio', 'Sítio / Chácara', 'Conj. Comercial / Sala', 'Consultório']::text[], ARRAY['apartamento', 'casa-em-condominio', 'cobertura', 'terreno-em-condominio', 'chacara', 'sitio', 'sala-comercial', 'consultorio']::text[], true)
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name, scope = EXCLUDED.scope, active = true, in_catalog = true, olx_code = EXCLUDED.olx_code,
  cnm_area_comum = EXCLUDED.cnm_area_comum, cnm_area_privativa = EXCLUDED.cnm_area_privativa,
  cnm_tipos = EXCLUDED.cnm_tipos, property_type_slugs = EXCLUDED.property_type_slugs;

DELETE FROM feature_imovelweb_codes c USING features f WHERE f.id = c.feature_id AND f.in_catalog;

INSERT INTO feature_imovelweb_codes (feature_id, imovelweb_type_id, characteristic_id)
SELECT f.id, m.type_id, m.code
FROM (VALUES
  ('aceita-animais', 1, '20135'),
  ('aceita-animais', 2, '20135'),
  ('alarme', 1, '20184'),
  ('alarme', 2, '20184'),
  ('alarme', 1003, '20184'),
  ('alarme', 1004, '20184'),
  ('alarme', 1005, '20184'),
  ('aquecedor', 1, '20010'),
  ('aquecedor', 2, '20010'),
  ('aquecedor', 1005, '20010'),
  ('ar-condicionado', 1, '20012'),
  ('ar-condicionado', 2, '20012'),
  ('ar-condicionado', 1005, '20012'),
  ('area-de-servico', 1, '20017'),
  ('area-de-servico', 2, '20017'),
  ('biblioteca', 1, '20026'),
  ('biblioteca', 2, '20026'),
  ('celeiro', 1004, '20042'),
  ('churrasqueira-privativa', 1, '20048'),
  ('churrasqueira-privativa', 2, '20048'),
  ('churrasqueira-privativa', 1004, '20048'),
  ('closet', 1, '20050'),
  ('closet', 2, '20050'),
  ('cozinha-americana', 1, '20056'),
  ('cozinha-americana', 2, '20056'),
  ('cozinha-gourmet', 1, '20057'),
  ('cozinha-gourmet', 2, '20057'),
  ('cozinha-independente', 1, '20058'),
  ('cozinha-independente', 2, '20058'),
  ('curral', 1004, '20059'),
  ('dependencia-de-empregados', 1, '20062'),
  ('dependencia-de-empregados', 2, '20062'),
  ('despensa', 1, '20065'),
  ('despensa', 2, '20065'),
  ('elevador-privativo', 1, '20071'),
  ('entrada-de-servico', 2, '20074'),
  ('entrada-independente', 1, '20228'),
  ('escritorio', 1, '20077'),
  ('escritorio', 2, '20077'),
  ('espaco-gourmet-privativo', 1, '20080'),
  ('espaco-gourmet-privativo', 2, '20080'),
  ('hidromassagem', 1, '20106'),
  ('hidromassagem', 2, '20106'),
  ('horta', 1004, '20107'),
  ('internet', 1, '20109'),
  ('internet', 2, '20109'),
  ('internet', 1005, '20109'),
  ('jardim', 1, '20110'),
  ('lareira', 1, '20114'),
  ('lareira', 2, '20114'),
  ('lavanderia-privativa', 1, '20117'),
  ('lavanderia-privativa', 2, '20117'),
  ('mezanino', 1, '20124'),
  ('mezanino', 2, '20124'),
  ('mezanino', 1005, '20124'),
  ('piscina-privativa', 1, '20140'),
  ('piscina-privativa', 2, '20140'),
  ('playground-privativo', 1, '20152'),
  ('playground-privativo', 2, '20152'),
  ('portao-eletronico', 1004, '10157'),
  ('quintal', 1, '20166'),
  ('sacada', 1, '20199'),
  ('sacada', 2, '20199'),
  ('sala-de-jantar', 1, '20177'),
  ('sala-de-jantar', 2, '20177'),
  ('vista-para-o-mar', 2, '10095'),
  ('academia', 1, '10090'),
  ('academia', 2, '10090'),
  ('acessibilidade', 2, '10005'),
  ('aquecimento-central', 1, '20011'),
  ('aquecimento-central', 2, '20011'),
  ('aquecimento-central', 1005, '20011'),
  ('area-de-lazer', 1, '10016'),
  ('area-de-lazer', 2, '10016'),
  ('area-verde', 1, '10018'),
  ('area-verde', 2, '10018'),
  ('bicicletario', 2, '10027'),
  ('brinquedoteca', 1, '10028'),
  ('brinquedoteca', 2, '10028'),
  ('cameras-de-seguranca-do-condominio', 1, '10030'),
  ('cameras-de-seguranca-do-condominio', 2, '10030'),
  ('cameras-de-seguranca-do-condominio', 1003, '10030'),
  ('cameras-de-seguranca-do-condominio', 1004, '10030'),
  ('cameras-de-seguranca-do-condominio', 1005, '10030'),
  ('campo-de-futebol', 1, '10031'),
  ('campo-de-futebol', 2, '10031'),
  ('campo-de-golfe', 1, '10032'),
  ('campo-de-golfe', 2, '10032'),
  ('churrasqueira-do-condominio', 2, '10048'),
  ('elevador', 2, '10071'),
  ('espaco-gourmet-do-condominio', 2, '10080'),
  ('guarita', 1, '10103'),
  ('guarita', 2, '10103'),
  ('guarita', 1003, '10103'),
  ('guarita', 1004, '10103'),
  ('guarita', 1005, '10103'),
  ('lavanderia-do-condominio', 2, '10117'),
  ('piscina-do-condominio', 1, '10140'),
  ('piscina-do-condominio', 2, '10140'),
  ('playground-do-condominio', 1, '10152'),
  ('playground-do-condominio', 2, '10152'),
  ('playground-do-condominio', 1004, '10152'),
  ('portaria-24h', 2, '10158'),
  ('quadra-de-tenis', 2, '10164'),
  ('quadra-de-tenis', 1004, '10164'),
  ('quadra-poliesportiva', 1, '10165'),
  ('quadra-poliesportiva', 2, '10165'),
  ('salao-de-festas', 1, '10181'),
  ('salao-de-festas', 2, '10181'),
  ('salao-de-jogos', 1, '10182'),
  ('salao-de-jogos', 2, '10182'),
  ('sauna-do-condominio', 1, '10183'),
  ('sauna-do-condominio', 2, '10183'),
  ('solario', 1, '10187'),
  ('solario', 2, '10187'),
  ('spa', 1, '10189'),
  ('spa', 2, '10189'),
  ('vagas-para-visitantes', 2, '10084'),
  ('vestiario', 1, '10206'),
  ('vestiario', 2, '10206'),
  ('vigilancia-24h', 1, '10208'),
  ('vigilancia-24h', 2, '10208'),
  ('vigilancia-24h', 1003, '10208'),
  ('vigilancia-24h', 1004, '10208'),
  ('vigilancia-24h', 1005, '10208')
) AS m(slug, type_id, code)
JOIN features f ON f.slug = m.slug
ON CONFLICT (feature_id, imovelweb_type_id) DO UPDATE SET characteristic_id = EXCLUDED.characteristic_id;

-- ---------------------------------------------------------------------------
-- 7. Cidades e bairros
-- ---------------------------------------------------------------------------
-- Almirante Tamandaré/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Almirante Tamandaré', 'PR', 'almirante-tamandare', 'V1-C-105746', 4100400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areias', 'areias', 'V1-D-507573'),
  (NULL::uuid, 'Boichininga', 'boichininga', 'V1-D-507564'),
  (NULL::uuid, 'Bonfim', 'bonfim', 'V1-D-551137'),
  (NULL::uuid, 'Botiatuba', 'botiatuba', 'V1-D-530075'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-551504'),
  (NULL::uuid, 'Campina do Arruda', 'campina-do-arruda', 'V1-D-553292'),
  (NULL::uuid, 'Campo Grande', 'campo-grande', 'V1-D-537829'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-507565'),
  (NULL::uuid, 'Chácara Santo Antônio', 'chacara-santo-antonio', 'V1-D-507566'),
  (NULL::uuid, 'Colonia Santa Gabriela', 'colonia-santa-gabriela', 'V1-D-553275'),
  (NULL::uuid, 'Colônia Antônio Prado', 'colonia-antonio-prado', 'V1-D-507567'),
  (NULL::uuid, 'Colônia São Venâncio', 'colonia-sao-venancio', 'V1-D-554899'),
  (NULL::uuid, 'Colônia Vila Prado', 'colonia-vila-prado', 'V1-D-490622'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-507568'),
  (NULL::uuid, 'Jardim Alvorada II', 'jardim-alvorada-ii', 'V1-D-530127'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-507569'),
  (NULL::uuid, 'Jardim Anita Garibaldi', 'jardim-anita-garibaldi', 'V1-D-507570'),
  (NULL::uuid, 'Jardim Apucarana', 'jardim-apucarana', 'V1-D-507571'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-507572'),
  (NULL::uuid, 'Jardim Arnaldo Buzato', 'jardim-arnaldo-buzato', 'V1-D-507574'),
  (NULL::uuid, 'Jardim Arvoredo', 'jardim-arvoredo', 'V1-D-507575'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-507576'),
  (NULL::uuid, 'Jardim Benfica', 'jardim-benfica', 'V1-D-507577'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-507578'),
  (NULL::uuid, 'Jardim Bom Pastor', 'jardim-bom-pastor', 'V1-D-507579'),
  (NULL::uuid, 'Jardim Buenos Aires', 'jardim-buenos-aires', 'V1-D-507580'),
  (NULL::uuid, 'Jardim Campo Verde', 'jardim-campo-verde', 'V1-D-507581'),
  (NULL::uuid, 'Jardim Cecília', 'jardim-cecilia', 'V1-D-507584'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-507586'),
  (NULL::uuid, 'Jardim Cristiane', 'jardim-cristiane', 'V1-D-507587'),
  (NULL::uuid, 'Jardim D''Agua Boa', 'jardim-dagua-boa', 'V1-D-507588'),
  (NULL::uuid, 'Jardim Dalma', 'jardim-dalma', 'V1-D-507589'),
  (NULL::uuid, 'Jardim Dona Belizaria', 'jardim-dona-belizaria', 'V1-D-507594'),
  (NULL::uuid, 'Jardim Dona Luiza', 'jardim-dona-luiza', 'V1-D-507595'),
  (NULL::uuid, 'Jardim Dourados', 'jardim-dourados', 'V1-D-507597'),
  (NULL::uuid, 'Jardim Dragão Verde', 'jardim-dragao-verde', 'V1-D-507598'),
  (NULL::uuid, 'Jardim Giannini', 'jardim-giannini', 'V1-D-507601'),
  (NULL::uuid, 'Jardim Gineste', 'jardim-gineste', 'V1-D-507602'),
  (NULL::uuid, 'Jardim Graziele', 'jardim-graziele', 'V1-D-507604'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-507605'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-507606'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-507607'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-507608'),
  (NULL::uuid, 'Jardim Kokot', 'jardim-kokot', 'V1-D-507611'),
  (NULL::uuid, 'Jardim Lorenza', 'jardim-lorenza', 'V1-D-549499'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-507612'),
  (NULL::uuid, 'Jardim Marize', 'jardim-marize', 'V1-D-507614'),
  (NULL::uuid, 'Jardim Miragem', 'jardim-miragem', 'V1-D-507616'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-507618'),
  (NULL::uuid, 'Jardim Monterrey', 'jardim-monterrey', 'V1-D-507619'),
  (NULL::uuid, 'Jardim Mônica', 'jardim-monica', 'V1-D-507617'),
  (NULL::uuid, 'Jardim Napole', 'jardim-napole', 'V1-D-507620'),
  (NULL::uuid, 'Jardim Natal', 'jardim-natal', 'V1-D-507621'),
  (NULL::uuid, 'Jardim Naturama', 'jardim-naturama', 'V1-D-507622'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-507623'),
  (NULL::uuid, 'Jardim Novo Horizonte da Cachoeira', 'jardim-novo-horizonte-da-cachoeira', 'V1-D-507625'),
  (NULL::uuid, 'Jardim Novos Horizontes', 'jardim-novos-horizontes', 'V1-D-507626'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-507627'),
  (NULL::uuid, 'Jardim Paraiso', 'jardim-paraiso', 'V1-D-495027'),
  (NULL::uuid, 'Jardim Parati', 'jardim-parati', 'V1-D-507629'),
  (NULL::uuid, 'Jardim Patrícia', 'jardim-patricia', 'V1-D-507631'),
  (NULL::uuid, 'Jardim Pioneiro', 'jardim-pioneiro', 'V1-D-507632'),
  (NULL::uuid, 'Jardim Por do Sol', 'jardim-por-do-sol', 'V1-D-507634'),
  (NULL::uuid, 'Jardim Rafaela', 'jardim-rafaela', 'V1-D-507636'),
  (NULL::uuid, 'Jardim Roma', 'jardim-roma', 'V1-D-507637'),
  (NULL::uuid, 'Jardim Rosana', 'jardim-rosana', 'V1-D-507638'),
  (NULL::uuid, 'Jardim Sandra Regina', 'jardim-sandra-regina', 'V1-D-507639'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-493761'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-507643'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-507644'),
  (NULL::uuid, 'Jardim Suécia', 'jardim-suecia', 'V1-D-543135'),
  (NULL::uuid, 'Jardim São Caetano', 'jardim-sao-caetano', 'V1-D-533115'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-507645'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-507646'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-507647'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-507648'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-507649'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-529452'),
  (NULL::uuid, 'Jardim Tamboara', 'jardim-tamboara', 'V1-D-507652'),
  (NULL::uuid, 'Jardim Tatiana', 'jardim-tatiana', 'V1-D-507653'),
  (NULL::uuid, 'Jardim Taíza', 'jardim-taiza', 'V1-D-507651'),
  (NULL::uuid, 'Jardim Valma', 'jardim-valma', 'V1-D-507655'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-507656'),
  (NULL::uuid, 'Jardim Viviane', 'jardim-viviane', 'V1-D-507658'),
  (NULL::uuid, 'Jardim das Alterosas', 'jardim-das-alterosas', 'V1-D-507590'),
  (NULL::uuid, 'Jardim das Oliveiras', 'jardim-das-oliveiras', 'V1-D-507591'),
  (NULL::uuid, 'Jardim do Norte', 'jardim-do-norte', 'V1-D-507592'),
  (NULL::uuid, 'Jardim do Rocio', 'jardim-do-rocio', 'V1-D-507593'),
  (NULL::uuid, 'Jardim Água Boa', 'jardim-agua-boa', 'V1-D-530094'),
  (NULL::uuid, 'Juruqui', 'juruqui', 'V1-D-493663'),
  (NULL::uuid, 'Lamenha Grande', 'lamenha-grande', 'V1-D-553640'),
  (NULL::uuid, 'Lamenha Pequena', 'lamenha-pequena', 'V1-D-554901'),
  (NULL::uuid, 'Loteamento Chico Mendes', 'loteamento-chico-mendes', 'V1-D-529449'),
  (NULL::uuid, 'Loteamento Industrial', 'loteamento-industrial', 'V1-D-538035'),
  (NULL::uuid, 'Loteamento Maria Cláudia', 'loteamento-maria-claudia', 'V1-D-507661'),
  (NULL::uuid, 'Loteamento Marinoni', 'loteamento-marinoni', 'V1-D-533116'),
  (NULL::uuid, 'Loteamento Mont Marte', 'loteamento-mont-marte', 'V1-D-507662'),
  (NULL::uuid, 'Loteamento Montparnasse', 'loteamento-montparnasse', 'V1-D-507663'),
  (NULL::uuid, 'Loteamento Nova Morada', 'loteamento-nova-morada', 'V1-D-529448'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-553398'),
  (NULL::uuid, 'Morro Azul', 'morro-azul', 'V1-D-530095'),
  (NULL::uuid, 'Pacotuba', 'pacotuba', 'V1-D-507665'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-507666'),
  (NULL::uuid, 'Planta Almirante', 'planta-almirante', 'V1-D-507669'),
  (NULL::uuid, 'Planta Bela Vista', 'planta-bela-vista', 'V1-D-507670'),
  (NULL::uuid, 'Planta Formoso', 'planta-formoso', 'V1-D-507671'),
  (NULL::uuid, 'Planta Santo Antônio', 'planta-santo-antonio', 'V1-D-507676'),
  (NULL::uuid, 'Planta Schultz', 'planta-schultz', 'V1-D-507678'),
  (NULL::uuid, 'Planta São Venâncio', 'planta-sao-venancio', 'V1-D-529442'),
  (NULL::uuid, 'Planta Vila Rica', 'planta-vila-rica', 'V1-D-1558472'),
  (NULL::uuid, 'Restinga Seca', 'restinga-seca', 'V1-D-554739'),
  (NULL::uuid, 'Sumidouro', 'sumidouro', 'V1-D-507585'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-507680'),
  (NULL::uuid, 'Tanguá', 'tangua', 'V1-D-507681'),
  (NULL::uuid, 'Tranqueira', 'tranqueira', 'V1-D-507682'),
  (NULL::uuid, 'Venda Velha', 'venda-velha', 'V1-D-554744'),
  (NULL::uuid, 'Vila Alto Pinheiros', 'vila-alto-pinheiros', 'V1-D-507684'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-507685'),
  (NULL::uuid, 'Vila Colômbia', 'vila-colombia', 'V1-D-507687'),
  (NULL::uuid, 'Vila Emerentina', 'vila-emerentina', 'V1-D-507689'),
  (NULL::uuid, 'Vila Feliz', 'vila-feliz', 'V1-D-507690'),
  (NULL::uuid, 'Vila Graziela', 'vila-graziela', 'V1-D-507692'),
  (NULL::uuid, 'Vila Grécia', 'vila-grecia', 'V1-D-507693'),
  (NULL::uuid, 'Vila Marta', 'vila-marta', 'V1-D-556350'),
  (NULL::uuid, 'Vila Otília', 'vila-otilia', 'V1-D-507698'),
  (NULL::uuid, 'Vila Rachel', 'vila-rachel', 'V1-D-507703'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-507705'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-507707'),
  (NULL::uuid, 'Vila Tefé', 'vila-tefe', 'V1-D-507709'),
  (NULL::uuid, 'Vila da Glória', 'vila-da-gloria', 'V1-D-529454')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araucária/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araucária', 'PR', 'araucaria', 'V1-C-105789', 4101804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barigui', 'barigui', 'V1-D-508047'),
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-508048'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-508049'),
  (NULL::uuid, 'Campina da Barra', 'campina-da-barra', 'V1-D-508050'),
  (NULL::uuid, 'Campo Redondo', 'campo-redondo', 'V1-D-494881'),
  (NULL::uuid, 'Capela Velha', 'capela-velha', 'V1-D-508051'),
  (NULL::uuid, 'Capoeira Grande', 'capoeira-grande', 'V1-D-556182'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508052'),
  (NULL::uuid, 'Chapada', 'chapada', 'V1-D-508053'),
  (NULL::uuid, 'Cidade Industrial', 'cidade-industrial', 'V1-D-491611'),
  (NULL::uuid, 'Colônia Cristina', 'colonia-cristina', 'V1-D-556181'),
  (NULL::uuid, 'Costeira', 'costeira', 'V1-D-508054'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-508055'),
  (NULL::uuid, 'Fazenda Velha', 'fazenda-velha', 'V1-D-508056'),
  (NULL::uuid, 'Formigueiro', 'formigueiro', 'V1-D-556180'),
  (NULL::uuid, 'Guajuvira', 'guajuvira', 'V1-D-495026'),
  (NULL::uuid, 'Iguaçu', 'iguacu', 'V1-D-508057'),
  (NULL::uuid, 'Itaipu', 'itaipu', 'V1-D-492331'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-495005'),
  (NULL::uuid, 'Jardim Fonte Nova', 'jardim-fonte-nova', 'V1-D-490633'),
  (NULL::uuid, 'Jardim Ipês', 'jardim-ipes', 'V1-D-493760'),
  (NULL::uuid, 'Jardim Jatobá', 'jardim-jatoba', 'V1-D-493355'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-494584'),
  (NULL::uuid, 'Jardim Moteleski', 'jardim-moteleski', 'V1-D-490701'),
  (NULL::uuid, 'Jardim Tupy', 'jardim-tupy', 'V1-D-494635'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-492690'),
  (NULL::uuid, 'Palomar', 'palomar', 'V1-D-494481'),
  (NULL::uuid, 'Passaúna', 'passauna', 'V1-D-508058'),
  (NULL::uuid, 'Porto das Laranjeiras', 'porto-das-laranjeiras', 'V1-D-508059'),
  (NULL::uuid, 'Rio Abaixinho', 'rio-abaixinho', 'V1-D-494880'),
  (NULL::uuid, 'Roça Velha', 'roca-velha', 'V1-D-492774'),
  (NULL::uuid, 'Sabiá', 'sabia', 'V1-D-508060'),
  (NULL::uuid, 'Santa Regina', 'santa-regina', 'V1-D-494019'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-493994'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-508061'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-490907'),
  (NULL::uuid, 'Taquarova', 'taquarova', 'V1-D-493995'),
  (NULL::uuid, 'Thomaz Coelho', 'thomaz-coelho', 'V1-D-508062'),
  (NULL::uuid, 'Tietê', 'tiete', 'V1-D-555262'),
  (NULL::uuid, 'Tindiquera', 'tindiquera', 'V1-D-508063'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-508065'),
  (NULL::uuid, 'faxinal', 'faxinal', 'V1-D-499086')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campina Grande do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campina Grande do Sul', 'PR', 'campina-grande-do-sul', 'V1-C-105906', 4104006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cacaiguera', 'cacaiguera', 'V1-D-494734'),
  (NULL::uuid, 'Campo do Fundo', 'campo-do-fundo', 'V1-D-494946'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532472'),
  (NULL::uuid, 'Cotovelo', 'cotovelo', 'V1-D-494335'),
  (NULL::uuid, 'Jardim Araçatuba', 'jardim-aracatuba', 'V1-D-491308'),
  (NULL::uuid, 'Jardim Ceccon', 'jardim-ceccon', 'V1-D-492579'),
  (NULL::uuid, 'Jardim Colina', 'jardim-colina', 'V1-D-491318'),
  (NULL::uuid, 'Jardim Diamante', 'jardim-diamante', 'V1-D-498911'),
  (NULL::uuid, 'Jardim Eugênia Maria', 'jardim-eugenia-maria', 'V1-D-495258'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-490661'),
  (NULL::uuid, 'Jardim Graciosa', 'jardim-graciosa', 'V1-D-495386'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-495025'),
  (NULL::uuid, 'Jardim Jacob Ceccon', 'jardim-jacob-ceccon', 'V1-D-492100'),
  (NULL::uuid, 'Jardim João Paulo II', 'jardim-joao-paulo-ii', 'V1-D-491273'),
  (NULL::uuid, 'Jardim Nesita', 'jardim-nesita', 'V1-D-495348'),
  (NULL::uuid, 'Jardim Nezita', 'jardim-nezita', 'V1-D-491196'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-541413'),
  (NULL::uuid, 'Jardim Santa Angelina', 'jardim-santa-angelina', 'V1-D-495257'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-495256'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-495389'),
  (NULL::uuid, 'Jardim Água Doce', 'jardim-agua-doce', 'V1-D-491274'),
  (NULL::uuid, 'Mandaçaia', 'mandacaia', 'V1-D-493693'),
  (NULL::uuid, 'Moradias Timbu', 'moradias-timbu', 'V1-D-491271'),
  (NULL::uuid, 'Nossa Senhora das Graças', 'nossa-senhora-das-gracas', 'V1-D-491272'),
  (NULL::uuid, 'Olhos D`Água', 'olhos-dagua', 'V1-D-495401'),
  (NULL::uuid, 'Rancho Alegre', 'rancho-alegre', 'V1-D-494879'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-492380'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-498986'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-494169'),
  (NULL::uuid, 'Timbu Velho', 'timbu-velho', 'V1-D-495347'),
  (NULL::uuid, 'Vila Chacrinhas', 'vila-chacrinhas', 'V1-D-491270'),
  (NULL::uuid, 'Vila Santa Cecília', 'vila-santa-cecilia', 'V1-D-491195'),
  (NULL::uuid, 'Vila Santa Fé', 'vila-santa-fe', 'V1-D-556193'),
  (NULL::uuid, 'Vila São Cosme', 'vila-sao-cosme', 'V1-D-490845')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Largo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Largo', 'PR', 'campo-largo', 'V1-C-105911', 4104204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-508138'),
  (NULL::uuid, 'Butiatuva', 'butiatuva', 'V1-D-508139'),
  (NULL::uuid, 'Campo do Meio', 'campo-do-meio', 'V1-D-508140'),
  (NULL::uuid, 'Caratuva', 'caratuva', 'V1-D-494666'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508141'),
  (NULL::uuid, 'Cercadinho', 'cercadinho', 'V1-D-508142'),
  (NULL::uuid, 'Chacrinha Nossa Senhora do Rocio', 'chacrinha-nossa-senhora-do-rocio', 'V1-D-554692'),
  (NULL::uuid, 'Colonia Mariana', 'colonia-mariana', 'V1-D-508143'),
  (NULL::uuid, 'Colônia Antônio Rebouças', 'colonia-antonio-reboucas', 'V1-D-541414'),
  (NULL::uuid, 'Colônia Balbino Cunha', 'colonia-balbino-cunha', 'V1-D-543573'),
  (NULL::uuid, 'Colônia Dom Pedro II', 'colonia-dom-pedro-ii', 'V1-D-541416'),
  (NULL::uuid, 'Colônia Revier', 'colonia-revier', 'V1-D-552658'),
  (NULL::uuid, 'Conjunto Bom Jesus', 'conjunto-bom-jesus', 'V1-D-508145'),
  (NULL::uuid, 'Conjunto Doutor Abranches Guimarães', 'conjunto-doutor-abranches-guimaraes', 'V1-D-508146'),
  (NULL::uuid, 'Conjunto Habitacional Joaquim Celestino Ferreira', 'conjunto-habitacional-joaquim-celestino-ferreira', 'V1-D-508218'),
  (NULL::uuid, 'Conjunto Habitacional Monsenhor Francisco Gorski', 'conjunto-habitacional-monsenhor-francisco-gorski', 'V1-D-548559'),
  (NULL::uuid, 'Conjunto Habitacional Partenope', 'conjunto-habitacional-partenope', 'V1-D-508147'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-549500'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-534317'),
  (NULL::uuid, 'Ferrari', 'ferrari', 'V1-D-508239'),
  (NULL::uuid, 'Ferraria', 'ferraria', 'V1-D-508150'),
  (NULL::uuid, 'Guabiroba', 'guabiroba', 'V1-D-499052'),
  (NULL::uuid, 'Iguacu', 'iguacu', 'V1-D-508151'),
  (NULL::uuid, 'Itaqui de Cima', 'itaqui-de-cima', 'V1-D-508153'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-543331'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-508154'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-508155'),
  (NULL::uuid, 'Jardim Busmayer', 'jardim-busmayer', 'V1-D-508156'),
  (NULL::uuid, 'Jardim Carli', 'jardim-carli', 'V1-D-508157'),
  (NULL::uuid, 'Jardim Carmela', 'jardim-carmela', 'V1-D-508158'),
  (NULL::uuid, 'Jardim Clímax', 'jardim-climax', 'V1-D-508159'),
  (NULL::uuid, 'Jardim Céu Azul', 'jardim-ceu-azul', 'V1-D-550708'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-508165'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-508166'),
  (NULL::uuid, 'Jardim Florestal', 'jardim-florestal', 'V1-D-508167'),
  (NULL::uuid, 'Jardim Guairacá', 'jardim-guairaca', 'V1-D-508168'),
  (NULL::uuid, 'Jardim Guarany', 'jardim-guarany', 'V1-D-543158'),
  (NULL::uuid, 'Jardim Guarany I', 'jardim-guarany-i', 'V1-D-508243'),
  (NULL::uuid, 'Jardim Iruama', 'jardim-iruama', 'V1-D-552755'),
  (NULL::uuid, 'Jardim Itaqui', 'jardim-itaqui', 'V1-D-508169'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-543163'),
  (NULL::uuid, 'Jardim Keli Cristina', 'jardim-keli-cristina', 'V1-D-508170'),
  (NULL::uuid, 'Jardim Lise', 'jardim-lise', 'V1-D-508171'),
  (NULL::uuid, 'Jardim Lorenzete', 'jardim-lorenzete', 'V1-D-508172'),
  (NULL::uuid, 'Jardim Melyane', 'jardim-melyane', 'V1-D-543162'),
  (NULL::uuid, 'Jardim Nossa Senhora do Perpétuo Socorro', 'jardim-nossa-senhora-do-perpetuo-socorro', 'V1-D-508173'),
  (NULL::uuid, 'Jardim Padre José de Anchieta', 'jardim-padre-jose-de-anchieta', 'V1-D-508174'),
  (NULL::uuid, 'Jardim Paraíso Mineral', 'jardim-paraiso-mineral', 'V1-D-508175'),
  (NULL::uuid, 'Jardim Rivabem', 'jardim-rivabem', 'V1-D-508176'),
  (NULL::uuid, 'Jardim Rondinha', 'jardim-rondinha', 'V1-D-508177'),
  (NULL::uuid, 'Jardim Santa Angela', 'jardim-santa-angela', 'V1-D-508178'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-508179'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-508181'),
  (NULL::uuid, 'Jardim Social', 'jardim-social', 'V1-D-508184'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-508182'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-508183'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-508186'),
  (NULL::uuid, 'Jardim Três Rios', 'jardim-tres-rios', 'V1-D-508185'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-508160'),
  (NULL::uuid, 'Jardim das Américas', 'jardim-das-americas', 'V1-D-508161'),
  (NULL::uuid, 'Jardim das Camelias', 'jardim-das-camelias', 'V1-D-508162'),
  (NULL::uuid, 'Jardim das Palmas', 'jardim-das-palmas', 'V1-D-508163'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-508164'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-555533'),
  (NULL::uuid, 'Loteamento Adalberto Miranda', 'loteamento-adalberto-miranda', 'V1-D-508187'),
  (NULL::uuid, 'Loteamento Bieda', 'loteamento-bieda', 'V1-D-508197'),
  (NULL::uuid, 'Loteamento Boleslau Druzik', 'loteamento-boleslau-druzik', 'V1-D-508188'),
  (NULL::uuid, 'Loteamento Cavalin', 'loteamento-cavalin', 'V1-D-508210'),
  (NULL::uuid, 'Loteamento Chulik', 'loteamento-chulik', 'V1-D-508189'),
  (NULL::uuid, 'Loteamento Divaldo Vaz da Silva', 'loteamento-divaldo-vaz-da-silva', 'V1-D-508190'),
  (NULL::uuid, 'Loteamento Gilberto Schiavon', 'loteamento-gilberto-schiavon', 'V1-D-508191'),
  (NULL::uuid, 'Loteamento Helvídia', 'loteamento-helvidia', 'V1-D-508192'),
  (NULL::uuid, 'Loteamento Itaboa', 'loteamento-itaboa', 'V1-D-508193'),
  (NULL::uuid, 'Loteamento José Gionedes', 'loteamento-jose-gionedes', 'V1-D-508195'),
  (NULL::uuid, 'Loteamento José Gionedis', 'loteamento-jose-gionedis', 'V1-D-508196'),
  (NULL::uuid, 'Loteamento João Druzik', 'loteamento-joao-druzik', 'V1-D-508194'),
  (NULL::uuid, 'Loteamento Leal', 'loteamento-leal', 'V1-D-542257'),
  (NULL::uuid, 'Loteamento Mina Clara Huber', 'loteamento-mina-clara-huber', 'V1-D-508198'),
  (NULL::uuid, 'Loteamento Miranda', 'loteamento-miranda', 'V1-D-530133'),
  (NULL::uuid, 'Loteamento Nelson Lopes', 'loteamento-nelson-lopes', 'V1-D-508199'),
  (NULL::uuid, 'Loteamento Orleans', 'loteamento-orleans', 'V1-D-508200'),
  (NULL::uuid, 'Loteamento Ouro Verde II', 'loteamento-ouro-verde-ii', 'V1-D-508202'),
  (NULL::uuid, 'Loteamento Santa Ana', 'loteamento-santa-ana', 'V1-D-508203'),
  (NULL::uuid, 'Loteamento Santa Fé', 'loteamento-santa-fe', 'V1-D-508204'),
  (NULL::uuid, 'Loteamento Santa Rita', 'loteamento-santa-rita', 'V1-D-508205'),
  (NULL::uuid, 'Loteamento Santo André', 'loteamento-santo-andre', 'V1-D-543329'),
  (NULL::uuid, 'Loteamento São Francisco de Assis', 'loteamento-sao-francisco-de-assis', 'V1-D-508206'),
  (NULL::uuid, 'Loteamento São Gerônimo', 'loteamento-sao-geronimo', 'V1-D-508207'),
  (NULL::uuid, 'Loteamento São José', 'loteamento-sao-jose', 'V1-D-508208'),
  (NULL::uuid, 'Loteamento Vila Verde', 'loteamento-vila-verde', 'V1-D-542947'),
  (NULL::uuid, 'Loteamento Vista Alegre', 'loteamento-vista-alegre', 'V1-D-543330'),
  (NULL::uuid, 'Loteamento Yara', 'loteamento-yara', 'V1-D-508209'),
  (NULL::uuid, 'Moradias Bom Jesus', 'moradias-bom-jesus', 'V1-D-508213'),
  (NULL::uuid, 'Nova Trento', 'nova-trento', 'V1-D-550709'),
  (NULL::uuid, 'Nova Trento II', 'nova-trento-ii', 'V1-D-551036'),
  (NULL::uuid, 'Núcleo Habitacional Doutor Abranches Guimarães', 'nucleo-habitacional-doutor-abranches-guimaraes', 'V1-D-508219'),
  (NULL::uuid, 'Núcleo Habitacional Mathias Batista', 'nucleo-habitacional-mathias-batista', 'V1-D-508149'),
  (NULL::uuid, 'Ouro Verde', 'ouro-verde', 'V1-D-508201'),
  (NULL::uuid, 'Parque Bom Jesus', 'parque-bom-jesus', 'V1-D-508214'),
  (NULL::uuid, 'Parque Lagoa', 'parque-lagoa', 'V1-D-529602'),
  (NULL::uuid, 'Passauna', 'passauna', 'V1-D-533105'),
  (NULL::uuid, 'Planta Cyro Marques', 'planta-cyro-marques', 'V1-D-508215'),
  (NULL::uuid, 'Planta José Miotto', 'planta-jose-miotto', 'V1-D-508216'),
  (NULL::uuid, 'Planta Vila Gloria', 'planta-vila-gloria', 'V1-D-508217'),
  (NULL::uuid, 'Popular Nova', 'popular-nova', 'V1-D-499774'),
  (NULL::uuid, 'Popular Velha', 'popular-velha', 'V1-D-499773'),
  (NULL::uuid, 'Ratada', 'ratada', 'V1-D-553676'),
  (NULL::uuid, 'Região Thomás Coelho', 'regiao-thomas-coelho', 'V1-D-498985'),
  (NULL::uuid, 'Rondinha', 'rondinha', 'V1-D-508220'),
  (NULL::uuid, 'Salgadinho', 'salgadinho', 'V1-D-543161'),
  (NULL::uuid, 'Santa Nely', 'santa-nely', 'V1-D-508180'),
  (NULL::uuid, 'Sitio Santa Ana', 'sitio-santa-ana', 'V1-D-508221'),
  (NULL::uuid, 'São Caetano', 'sao-caetano', 'V1-D-492389'),
  (NULL::uuid, 'São João I', 'sao-joao-i', 'V1-D-553287'),
  (NULL::uuid, 'São Marcos', 'sao-marcos', 'V1-D-533103'),
  (NULL::uuid, 'Timbotuva', 'timbotuva', 'V1-D-553507'),
  (NULL::uuid, 'Três Córregos', 'tres-corregos', 'V1-D-494334'),
  (NULL::uuid, 'Vila Alvorada', 'vila-alvorada', 'V1-D-508222'),
  (NULL::uuid, 'Vila Alzira', 'vila-alzira', 'V1-D-508223'),
  (NULL::uuid, 'Vila Andreassa Miranda', 'vila-andreassa-miranda', 'V1-D-508224'),
  (NULL::uuid, 'Vila Antares', 'vila-antares', 'V1-D-553405'),
  (NULL::uuid, 'Vila Antônio Seguro', 'vila-antonio-seguro', 'V1-D-508225'),
  (NULL::uuid, 'Vila Bancária', 'vila-bancaria', 'V1-D-508226'),
  (NULL::uuid, 'Vila Bom Jardim', 'vila-bom-jardim', 'V1-D-508227'),
  (NULL::uuid, 'Vila Campesi', 'vila-campesi', 'V1-D-508228'),
  (NULL::uuid, 'Vila Cilka', 'vila-cilka', 'V1-D-508229'),
  (NULL::uuid, 'Vila Cirene', 'vila-cirene', 'V1-D-508230'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-508231'),
  (NULL::uuid, 'Vila David Antônio', 'vila-david-antonio', 'V1-D-508232'),
  (NULL::uuid, 'Vila Delurdes', 'vila-delurdes', 'V1-D-552679'),
  (NULL::uuid, 'Vila Dom Pedro', 'vila-dom-pedro', 'V1-D-508235'),
  (NULL::uuid, 'Vila Dom Pedro II', 'vila-dom-pedro-ii', 'V1-D-508236'),
  (NULL::uuid, 'Vila Dona Fina', 'vila-dona-fina', 'V1-D-508237'),
  (NULL::uuid, 'Vila Déa', 'vila-dea', 'V1-D-508234'),
  (NULL::uuid, 'Vila Elizabeth', 'vila-elizabeth', 'V1-D-508238'),
  (NULL::uuid, 'Vila Ferrari II', 'vila-ferrari-ii', 'V1-D-508240'),
  (NULL::uuid, 'Vila Gilcy', 'vila-gilcy', 'V1-D-508241'),
  (NULL::uuid, 'Vila Glória', 'vila-gloria', 'V1-D-508242'),
  (NULL::uuid, 'Vila Guarany II', 'vila-guarany-ii', 'V1-D-508244'),
  (NULL::uuid, 'Vila Itaqui', 'vila-itaqui', 'V1-D-508246'),
  (NULL::uuid, 'Vila Kuster', 'vila-kuster', 'V1-D-508247'),
  (NULL::uuid, 'Vila Mariano Torres', 'vila-mariano-torres', 'V1-D-508248'),
  (NULL::uuid, 'Vila Miotto', 'vila-miotto', 'V1-D-508249'),
  (NULL::uuid, 'Vila Nossa Senhora do Carmo', 'vila-nossa-senhora-do-carmo', 'V1-D-508250'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-508251'),
  (NULL::uuid, 'Vila Nova 2', 'vila-nova-2', 'V1-D-508252'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-508253'),
  (NULL::uuid, 'Vila Otto', 'vila-otto', 'V1-D-508254'),
  (NULL::uuid, 'Vila Pompéia', 'vila-pompeia', 'V1-D-508255'),
  (NULL::uuid, 'Vila Rivabem', 'vila-rivabem', 'V1-D-508256'),
  (NULL::uuid, 'Vila Rondinha', 'vila-rondinha', 'V1-D-508257'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-508258'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-508259'),
  (NULL::uuid, 'Vila Santo Onofre', 'vila-santo-onofre', 'V1-D-508261'),
  (NULL::uuid, 'Vila Solene', 'vila-solene', 'V1-D-508263'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-508262'),
  (NULL::uuid, 'Vila Torres', 'vila-torres', 'V1-D-508264'),
  (NULL::uuid, 'Vila Vista Alegre', 'vila-vista-alegre', 'V1-D-508266'),
  (NULL::uuid, 'Águas Claras', 'aguas-claras', 'V1-D-508144')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Colombo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Colombo', 'PR', 'colombo', 'V1-C-105964', 4105805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arruda', 'arruda', 'V1-D-552589'),
  (NULL::uuid, 'Atuba', 'atuba', 'V1-D-552591'),
  (NULL::uuid, 'Bacaetava', 'bacaetava', 'V1-D-552641'),
  (NULL::uuid, 'Boicininga', 'boicininga', 'V1-D-508414'),
  (NULL::uuid, 'Butiatumirim', 'butiatumirim', 'V1-D-552642'),
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-508415'),
  (NULL::uuid, 'Campo Alto', 'campo-alto', 'V1-D-499778'),
  (NULL::uuid, 'Campo Pequeno', 'campo-pequeno', 'V1-D-508416'),
  (NULL::uuid, 'Canguiri', 'canguiri', 'V1-D-552594'),
  (NULL::uuid, 'Capivari', 'capivari', 'V1-D-508417'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508418'),
  (NULL::uuid, 'Colônia Antônio Prado', 'colonia-antonio-prado', 'V1-D-552604'),
  (NULL::uuid, 'Colônia Faria', 'colonia-faria', 'V1-D-508421'),
  (NULL::uuid, 'Das Graças', 'das-gracas', 'V1-D-508456'),
  (NULL::uuid, 'Embu', 'embu', 'V1-D-552597'),
  (NULL::uuid, 'Fátima', 'fatima', 'V1-D-552612'),
  (NULL::uuid, 'Gabirobal', 'gabirobal', 'V1-D-552639'),
  (NULL::uuid, 'Guaraituba', 'guaraituba', 'V1-D-552613'),
  (NULL::uuid, 'Guarani', 'guarani', 'V1-D-552622'),
  (NULL::uuid, 'Imbuial', 'imbuial', 'V1-D-530843'),
  (NULL::uuid, 'Itajacuru', 'itajacuru', 'V1-D-530873'),
  (NULL::uuid, 'Jardim Arapongas', 'jardim-arapongas', 'V1-D-499775'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-499060'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-499767'),
  (NULL::uuid, 'Jardim Cristina II', 'jardim-cristina-ii', 'V1-D-495003'),
  (NULL::uuid, 'Jardim Das Flores', 'jardim-das-flores', 'V1-D-499059'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-556250'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-499058'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-556191'),
  (NULL::uuid, 'Jardim Jalisco', 'jardim-jalisco', 'V1-D-499758'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-494074'),
  (NULL::uuid, 'Jardim Moinho Velho', 'jardim-moinho-velho', 'V1-D-499760'),
  (NULL::uuid, 'Jardim Nossa Senhora Fátima', 'jardim-nossa-senhora-fatima', 'V1-D-493187'),
  (NULL::uuid, 'Jardim Nossa Senhora Graças', 'jardim-nossa-senhora-gracas', 'V1-D-493186'),
  (NULL::uuid, 'Jardim Osasco', 'jardim-osasco', 'V1-D-552602'),
  (NULL::uuid, 'Jardim Palmares', 'jardim-palmares', 'V1-D-499777'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-492674'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-495265'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-493237'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-499759'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-491382'),
  (NULL::uuid, 'Maracanã', 'maracana', 'V1-D-552625'),
  (NULL::uuid, 'Mauá', 'maua', 'V1-D-552634'),
  (NULL::uuid, 'Monza', 'monza', 'V1-D-508502'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-552643'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-552631'),
  (NULL::uuid, 'Paloma', 'paloma', 'V1-D-552627'),
  (NULL::uuid, 'Parque Monte Castelo', 'parque-monte-castelo', 'V1-D-499781'),
  (NULL::uuid, 'Parque do Embu', 'parque-do-embu', 'V1-D-492773'),
  (NULL::uuid, 'Parque dos Lagos', 'parque-dos-lagos', 'V1-D-492378'),
  (NULL::uuid, 'Planta Bom Jesus', 'planta-bom-jesus', 'V1-D-498969'),
  (NULL::uuid, 'Planta Boros', 'planta-boros', 'V1-D-508545'),
  (NULL::uuid, 'Planta Maracanã', 'planta-maracana', 'V1-D-490642'),
  (NULL::uuid, 'Planta Rio Negro', 'planta-rio-negro', 'V1-D-499769'),
  (NULL::uuid, 'Planta Santa Tereza', 'planta-santa-tereza', 'V1-D-490643'),
  (NULL::uuid, 'Poço Negro', 'poco-negro', 'V1-D-552644'),
  (NULL::uuid, 'Ribeirão das Onças', 'ribeirao-das-oncas', 'V1-D-552645'),
  (NULL::uuid, 'Rincão', 'rincao', 'V1-D-552630'),
  (NULL::uuid, 'Rio Verde', 'rio-verde', 'V1-D-508517'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-508567'),
  (NULL::uuid, 'Roça Grande', 'roca-grande', 'V1-D-508566'),
  (NULL::uuid, 'Santa Gema', 'santa-gema', 'V1-D-508568'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-499018'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-508541'),
  (NULL::uuid, 'Sapopema', 'sapopema', 'V1-D-508530'),
  (NULL::uuid, 'Serrinha', 'serrinha', 'V1-D-508574'),
  (NULL::uuid, 'São Dimas', 'sao-dimas', 'V1-D-552628'),
  (NULL::uuid, 'São Gabriel', 'sao-gabriel', 'V1-D-508571'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-508572'),
  (NULL::uuid, 'Uvarana', 'uvarana', 'V1-D-508576'),
  (NULL::uuid, 'Vila Florestal Grajaú', 'vila-florestal-grajau', 'V1-D-492370'),
  (NULL::uuid, 'Vila Guaraci', 'vila-guaraci', 'V1-D-508591'),
  (NULL::uuid, 'Vila Marcelina', 'vila-marcelina', 'V1-D-490764'),
  (NULL::uuid, 'Vila Maria do Rosário', 'vila-maria-do-rosario', 'V1-D-490879'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-490988'),
  (NULL::uuid, 'Vila São Lucas', 'vila-sao-lucas', 'V1-D-492842'),
  (NULL::uuid, 'Vila Vale Verde', 'vila-vale-verde', 'V1-D-499768'),
  (NULL::uuid, 'Vila Yara', 'vila-yara', 'V1-D-492306'),
  (NULL::uuid, 'Vila Zumbi', 'vila-zumbi', 'V1-D-494333'),
  (NULL::uuid, 'Águas Fervidas', 'aguas-fervidas', 'V1-D-552595')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Curitiba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES ('aaaa1111-aaaa-1111-aaaa-1111aaaa1111'::uuid, 'Curitiba', 'PR', 'curitiba', 'V1-C-106015', 4106902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  ('bbbb6666-bbbb-6666-bbbb-6666bbbb6666'::uuid, 'Abranches', 'abranches', 'V1-D-508617'),
  (NULL::uuid, 'Ahú', 'ahu', 'V1-D-508619'),
  (NULL::uuid, 'Alphaville', 'alphaville', 'V1-D-499051'),
  (NULL::uuid, 'Alto Boqueirão', 'alto-boqueirao', 'V1-D-508620'),
  (NULL::uuid, 'Alto da Glória', 'alto-da-gloria', 'V1-D-508621'),
  (NULL::uuid, 'Alto da XV', 'alto-da-xv', 'V1-D-508622'),
  (NULL::uuid, 'Atuba', 'atuba', 'V1-D-508623'),
  (NULL::uuid, 'Augusta', 'augusta', 'V1-D-508624'),
  (NULL::uuid, 'Bacacheri', 'bacacheri', 'V1-D-508625'),
  (NULL::uuid, 'Bairro Alto', 'bairro-alto', 'V1-D-508626'),
  (NULL::uuid, 'Bairro Novo', 'bairro-novo', 'V1-D-499317'),
  (NULL::uuid, 'Barigui', 'barigui', 'V1-D-499639'),
  (NULL::uuid, 'Barreirinha', 'barreirinha', 'V1-D-508627'),
  (NULL::uuid, 'Batel', 'batel', 'V1-D-508628'),
  ('bbbb4444-bbbb-4444-bbbb-4444bbbb4444'::uuid, 'Bigorrilho', 'bigorrilho', 'V1-D-508629'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-508630'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-508631'),
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-508632'),
  (NULL::uuid, 'Butiatuvinha', 'butiatuvinha', 'V1-D-508633'),
  (NULL::uuid, 'CIC', 'cic', 'V1-D-499085'),
  (NULL::uuid, 'Cabral', 'cabral', 'V1-D-508634'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-508635'),
  (NULL::uuid, 'Caiuá', 'caiua', 'V1-D-495388'),
  (NULL::uuid, 'Cajuru', 'cajuru', 'V1-D-508636'),
  (NULL::uuid, 'Campina do Siqueira', 'campina-do-siqueira', 'V1-D-508637'),
  (NULL::uuid, 'Campo Comprido', 'campo-comprido', 'V1-D-508638'),
  (NULL::uuid, 'Campo de Santana', 'campo-de-santana', 'V1-D-508639'),
  (NULL::uuid, 'Capão Raso', 'capao-raso', 'V1-D-508642'),
  (NULL::uuid, 'Capão da Imbuia', 'capao-da-imbuia', 'V1-D-508641'),
  (NULL::uuid, 'Cascatinha', 'cascatinha', 'V1-D-508643'),
  (NULL::uuid, 'Caximba', 'caximba', 'V1-D-508644'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508645'),
  (NULL::uuid, 'Centro Cívico', 'centro-civico', 'V1-D-508646'),
  (NULL::uuid, 'Champagnat', 'champagnat', 'V1-D-499989'),
  (NULL::uuid, 'Cidade Industrial', 'cidade-industrial', 'V1-D-508647'),
  (NULL::uuid, 'Cotolengo', 'cotolengo', 'V1-D-499084'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-508648'),
  (NULL::uuid, 'Ecoville', 'ecoville', 'V1-D-499990'),
  (NULL::uuid, 'Eucalipto', 'eucalipto', 'V1-D-494945'),
  (NULL::uuid, 'Fanny', 'fanny', 'V1-D-508649'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-508650'),
  (NULL::uuid, 'Ganchinho', 'ganchinho', 'V1-D-508651'),
  (NULL::uuid, 'Guabirotuba', 'guabirotuba', 'V1-D-508652'),
  ('bbbb3333-bbbb-3333-bbbb-3333bbbb3333'::uuid, 'Guaíra', 'guaira', 'V1-D-508653'),
  ('bbbb1111-bbbb-1111-bbbb-1111bbbb1111'::uuid, 'Hauer', 'hauer', 'V1-D-508654'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-494956'),
  (NULL::uuid, 'Hugo Lange', 'hugo-lange', 'V1-D-508655'),
  (NULL::uuid, 'Itatiaia', 'itatiaia', 'V1-D-492330'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-508656'),
  (NULL::uuid, 'Jardim Gabineto', 'jardim-gabineto', 'V1-D-491613'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-494030'),
  (NULL::uuid, 'Jardim Mercúrio', 'jardim-mercurio', 'V1-D-494668'),
  (NULL::uuid, 'Jardim Querencia', 'jardim-querencia', 'V1-D-494583'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-494852'),
  (NULL::uuid, 'Jardim Schaffer', 'jardim-schaffer', 'V1-D-498984'),
  (NULL::uuid, 'Jardim Social', 'jardim-social', 'V1-D-508658'),
  (NULL::uuid, 'Jardim das Américas', 'jardim-das-americas', 'V1-D-508657'),
  (NULL::uuid, 'Juvevê', 'juveve', 'V1-D-508659'),
  (NULL::uuid, 'Lamenha Pequena', 'lamenha-pequena', 'V1-D-508660'),
  (NULL::uuid, 'Lindóia', 'lindoia', 'V1-D-508661'),
  (NULL::uuid, 'Mercês', 'merces', 'V1-D-508662'),
  (NULL::uuid, 'Mossunguê', 'mossungue', 'V1-D-508663'),
  (NULL::uuid, 'Neoville', 'neoville', 'V1-D-498965'),
  (NULL::uuid, 'Novo Mundo', 'novo-mundo', 'V1-D-508664'),
  (NULL::uuid, 'Orleans', 'orleans', 'V1-D-508665'),
  (NULL::uuid, 'Osternack', 'osternack', 'V1-D-493981'),
  (NULL::uuid, 'Parolin', 'parolin', 'V1-D-508666'),
  (NULL::uuid, 'Parque Tanguá', 'parque-tangua', 'V1-D-495346'),
  (NULL::uuid, 'Passaúna', 'passauna', 'V1-D-495041'),
  ('bbbb5555-bbbb-5555-bbbb-5555bbbb5555'::uuid, 'Pilarzinho', 'pilarzinho', 'V1-D-508667'),
  (NULL::uuid, 'Pinhais', 'pinhais', 'V1-D-495501'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-508668'),
  (NULL::uuid, 'Portão', 'portao', 'V1-D-508669'),
  (NULL::uuid, 'Prado Velho', 'prado-velho', 'V1-D-508670'),
  (NULL::uuid, 'Praia de Leste', 'praia-de-leste', 'V1-D-495403'),
  (NULL::uuid, 'Rebouças', 'reboucas', 'V1-D-508671'),
  (NULL::uuid, 'Riviera', 'riviera', 'V1-D-508672'),
  (NULL::uuid, 'Santa Cândida', 'santa-candida', 'V1-D-508673'),
  ('bbbb2222-bbbb-2222-bbbb-2222bbbb2222'::uuid, 'Santa Felicidade', 'santa-felicidade', 'V1-D-508674'),
  (NULL::uuid, 'Santa Quitéria', 'santa-quiteria', 'V1-D-508675'),
  (NULL::uuid, 'Santo Inácio', 'santo-inacio', 'V1-D-508676'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-508682'),
  (NULL::uuid, 'Sitio Cercado', 'sitio-cercado', 'V1-D-556684'),
  (NULL::uuid, 'São Braz', 'sao-braz', 'V1-D-508677'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-508678'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-508679'),
  (NULL::uuid, 'São Lourenço', 'sao-lourenco', 'V1-D-508680'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-508681'),
  (NULL::uuid, 'Sítio Cercado Vila Rio Negro', 'sitio-cercado-vila-rio-negro', 'V1-D-493354'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-508684'),
  (NULL::uuid, 'Tarumã', 'taruma', 'V1-D-508685'),
  (NULL::uuid, 'Tatuquara', 'tatuquara', 'V1-D-508686'),
  (NULL::uuid, 'Tingui', 'tingui', 'V1-D-508687'),
  (NULL::uuid, 'Uberaba', 'uberaba', 'V1-D-508688'),
  (NULL::uuid, 'Umbará', 'umbara', 'V1-D-508689'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-494733'),
  (NULL::uuid, 'Vila Izabel', 'vila-izabel', 'V1-D-508690'),
  (NULL::uuid, 'Vila Oficinas', 'vila-oficinas', 'V1-D-494479'),
  (NULL::uuid, 'Vila Sandra', 'vila-sandra', 'V1-D-494037'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-498983'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-508691'),
  (NULL::uuid, 'Vitória Régia', 'vitoria-regia', 'V1-D-499291'),
  (NULL::uuid, 'Xaxim', 'xaxim', 'V1-D-508692'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-508618')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fazenda Rio Grande/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fazenda Rio Grande', 'PR', 'fazenda-rio-grande', 'V1-C-106068', 4107652, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499749'),
  (NULL::uuid, 'Dom Bosco', 'dom-bosco', 'V1-D-494526'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-552417'),
  (NULL::uuid, 'Eucaliptos', 'eucaliptos', 'V1-D-552418'),
  (NULL::uuid, 'Gralha Azul', 'gralha-azul', 'V1-D-552419'),
  (NULL::uuid, 'Iguaçu', 'iguacu', 'V1-D-552420'),
  (NULL::uuid, 'Iguaçu II', 'iguacu-ii', 'V1-D-494073'),
  (NULL::uuid, 'Jardim Canaã', 'jardim-canaa', 'V1-D-493778'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-495024'),
  (NULL::uuid, 'Jardim Eucaliptos', 'jardim-eucaliptos', 'V1-D-493146'),
  (NULL::uuid, 'Jardim Imaculada Conceição', 'jardim-imaculada-conceicao', 'V1-D-494525'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-494955'),
  (NULL::uuid, 'Jardim das Hortências', 'jardim-das-hortencias', 'V1-D-493777'),
  (NULL::uuid, 'Nações', 'nacoes', 'V1-D-552421'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-492894'),
  (NULL::uuid, 'Parque Verde', 'parque-verde', 'V1-D-493352'),
  (NULL::uuid, 'Passo Amarelo', 'passo-amarelo', 'V1-D-495023'),
  (NULL::uuid, 'Pioneiros', 'pioneiros', 'V1-D-532858'),
  (NULL::uuid, 'Pátria Minha', 'patria-minha', 'V1-D-493351'),
  (NULL::uuid, 'Santa Fé', 'santa-fe', 'V1-D-494524'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-494667'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-552422'),
  (NULL::uuid, 'Santarém', 'santarem', 'V1-D-491505'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-555994'),
  (NULL::uuid, 'Sítio Cercado', 'sitio-cercado', 'V1-D-494523'),
  (NULL::uuid, 'Veneza', 'veneza', 'V1-D-552423'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-494522'),
  (NULL::uuid, 'Vila Carelli', 'vila-carelli', 'V1-D-494521'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-494520'),
  (NULL::uuid, 'Área Rural de Fazenda Rio Grande', 'area-rural-de-fazenda-rio-grande', 'V1-D-1557932')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107652
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinhais/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhais', 'PR', 'pinhais', 'V1-C-106445', 4119152, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alphaville Graciosa', 'alphaville-graciosa', 'V1-D-551204'),
  (NULL::uuid, 'Alphaville Pinheiros', 'alphaville-pinheiros', 'V1-D-492926'),
  (NULL::uuid, 'Alto Tarumã', 'alto-taruma', 'V1-D-551200'),
  (NULL::uuid, 'Atuba', 'atuba', 'V1-D-509904'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-551173'),
  (NULL::uuid, 'Conjunto Atuba', 'conjunto-atuba', 'V1-D-493447'),
  (NULL::uuid, 'Conjunto Residencial Inocoop', 'conjunto-residencial-inocoop', 'V1-D-491099'),
  (NULL::uuid, 'Emiliano Perneta', 'emiliano-perneta', 'V1-D-550721'),
  (NULL::uuid, 'Estância Pinhais', 'estancia-pinhais', 'V1-D-509934'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-551205'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-499013'),
  (NULL::uuid, 'Jardim Cláudia', 'jardim-claudia', 'V1-D-509909'),
  (NULL::uuid, 'Jardim Dona Joaquina I', 'jardim-dona-joaquina-i', 'V1-D-491098'),
  (NULL::uuid, 'Jardim Fênix', 'jardim-fenix', 'V1-D-490874'),
  (NULL::uuid, 'Jardim Karla', 'jardim-karla', 'V1-D-551206'),
  (NULL::uuid, 'Jardim PIO XII', 'jardim-pio-xii', 'V1-D-556373'),
  (NULL::uuid, 'Jardim Pedro Demeterco', 'jardim-pedro-demeterco', 'V1-D-494664'),
  (NULL::uuid, 'Maria Antonieta', 'maria-antonieta', 'V1-D-551207'),
  (NULL::uuid, 'Parque das Nascentes', 'parque-das-nascentes', 'V1-D-551201'),
  (NULL::uuid, 'Pineville', 'pineville', 'V1-D-551149'),
  (NULL::uuid, 'Planta Karla', 'planta-karla', 'V1-D-509951'),
  (NULL::uuid, 'Vale da Boa Esperança', 'vale-da-boa-esperanca', 'V1-D-490729'),
  (NULL::uuid, 'Vargem Grande', 'vargem-grande', 'V1-D-551176'),
  (NULL::uuid, 'Vila Amélia', 'vila-amelia', 'V1-D-556372'),
  (NULL::uuid, 'Vila Esplanada', 'vila-esplanada', 'V1-D-493304'),
  (NULL::uuid, 'Vila Irene Margarida', 'vila-irene-margarida', 'V1-D-491987'),
  (NULL::uuid, 'Vila Palmital', 'vila-palmital', 'V1-D-509975'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-494331'),
  (NULL::uuid, 'Vila Varginha', 'vila-varginha', 'V1-D-499753'),
  (NULL::uuid, 'Weissópolis', 'weissopolis', 'V1-D-551188')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119152
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piraquara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piraquara', 'PR', 'piraquara', 'V1-C-106460', 4119509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Borda do Campo', 'borda-do-campo', 'V1-D-530784'),
  (NULL::uuid, 'Cahyua', 'cahyua', 'V1-D-509983'),
  (NULL::uuid, 'Campininha', 'campininha', 'V1-D-492333'),
  (NULL::uuid, 'Capoeira dos Dinos', 'capoeira-dos-dinos', 'V1-D-509984'),
  (NULL::uuid, 'Cayva', 'cayva', 'V1-D-555124'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-509985'),
  (NULL::uuid, 'Chantecler', 'chantecler', 'V1-D-494369'),
  (NULL::uuid, 'Chácara Águas Claras', 'chacara-aguas-claras', 'V1-D-509986'),
  (NULL::uuid, 'Colônia Santa Maria', 'colonia-santa-maria', 'V1-D-554602'),
  (NULL::uuid, 'Guarituba', 'guarituba', 'V1-D-509987'),
  (NULL::uuid, 'Holandez', 'holandez', 'V1-D-509988'),
  (NULL::uuid, 'Jardim Alterosa', 'jardim-alterosa', 'V1-D-509989'),
  (NULL::uuid, 'Jardim Antonina', 'jardim-antonina', 'V1-D-509990'),
  (NULL::uuid, 'Jardim Assai', 'jardim-assai', 'V1-D-509991'),
  (NULL::uuid, 'Jardim Avaí', 'jardim-avai', 'V1-D-509992'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-509993'),
  (NULL::uuid, 'Jardim Bom Jesus dos Passos', 'jardim-bom-jesus-dos-passos', 'V1-D-509994'),
  (NULL::uuid, 'Jardim Caiçara', 'jardim-caicara', 'V1-D-509995'),
  (NULL::uuid, 'Jardim Colibri', 'jardim-colibri', 'V1-D-509996'),
  (NULL::uuid, 'Jardim Curitiba', 'jardim-curitiba', 'V1-D-509997'),
  (NULL::uuid, 'Jardim Diguimabri', 'jardim-diguimabri', 'V1-D-509998'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-510003'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-510004'),
  (NULL::uuid, 'Jardim Guarituba', 'jardim-guarituba', 'V1-D-510005'),
  (NULL::uuid, 'Jardim Itaqui', 'jardim-itaqui', 'V1-D-510007'),
  (NULL::uuid, 'Jardim Itiberê', 'jardim-itibere', 'V1-D-510008'),
  (NULL::uuid, 'Jardim Maria Alice', 'jardim-maria-alice', 'V1-D-543686'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-530818'),
  (NULL::uuid, 'Jardim Olinda', 'jardim-olinda', 'V1-D-510009'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-510010'),
  (NULL::uuid, 'Jardim Primavera de Laranjeiras', 'jardim-primavera-de-laranjeiras', 'V1-D-510011'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-510012'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-510013'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-510014'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-510015'),
  (NULL::uuid, 'Jardim Taruma III', 'jardim-taruma-iii', 'V1-D-510017'),
  (NULL::uuid, 'Jardim Taruma IV', 'jardim-taruma-iv', 'V1-D-510018'),
  (NULL::uuid, 'Jardim Taruma V', 'jardim-taruma-v', 'V1-D-510019'),
  (NULL::uuid, 'Jardim Triangulo', 'jardim-triangulo', 'V1-D-510021'),
  (NULL::uuid, 'Jardim Trianon', 'jardim-trianon', 'V1-D-510022'),
  (NULL::uuid, 'Jardim Umuarama', 'jardim-umuarama', 'V1-D-510024'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-510025'),
  (NULL::uuid, 'Jardim dos Estados 1', 'jardim-dos-estados-1', 'V1-D-509999'),
  (NULL::uuid, 'Jardim dos Estados 2', 'jardim-dos-estados-2', 'V1-D-510000'),
  (NULL::uuid, 'Jardim dos Estados 3', 'jardim-dos-estados-3', 'V1-D-510001'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-510002'),
  (NULL::uuid, 'Jardim Ísis', 'jardim-isis', 'V1-D-510006'),
  (NULL::uuid, 'Loteamento Chaune', 'loteamento-chaune', 'V1-D-510026'),
  (NULL::uuid, 'Nemari', 'nemari', 'V1-D-554379'),
  (NULL::uuid, 'Nemari V', 'nemari-v', 'V1-D-555291'),
  (NULL::uuid, 'Parque Guapira', 'parque-guapira', 'V1-D-510030'),
  (NULL::uuid, 'Parque das Andorinhas', 'parque-das-andorinhas', 'V1-D-510027'),
  (NULL::uuid, 'Parque das Araucárias', 'parque-das-araucarias', 'V1-D-553366'),
  (NULL::uuid, 'Parque das Rosas', 'parque-das-rosas', 'V1-D-510029'),
  (NULL::uuid, 'Pioneiros', 'pioneiros', 'V1-D-499082'),
  (NULL::uuid, 'Planta Amazonas', 'planta-amazonas', 'V1-D-510032'),
  (NULL::uuid, 'Planta Anchieta', 'planta-anchieta', 'V1-D-510033'),
  (NULL::uuid, 'Planta Ancora Comercial', 'planta-ancora-comercial', 'V1-D-510034'),
  (NULL::uuid, 'Planta Araçatuba', 'planta-aracatuba', 'V1-D-510035'),
  (NULL::uuid, 'Planta Belvedere', 'planta-belvedere', 'V1-D-510036'),
  (NULL::uuid, 'Planta Bosque Centenário', 'planta-bosque-centenario', 'V1-D-510038'),
  (NULL::uuid, 'Planta Campo Largo', 'planta-campo-largo', 'V1-D-510039'),
  (NULL::uuid, 'Planta Campos Gerais', 'planta-campos-gerais', 'V1-D-510040'),
  (NULL::uuid, 'Planta Cezinando Armstrong', 'planta-cezinando-armstrong', 'V1-D-510041'),
  (NULL::uuid, 'Planta Concórdia', 'planta-concordia', 'V1-D-510042'),
  (NULL::uuid, 'Planta Cruzeiro', 'planta-cruzeiro', 'V1-D-510043'),
  (NULL::uuid, 'Planta Deodoro', 'planta-deodoro', 'V1-D-510044'),
  (NULL::uuid, 'Planta Granjas Eldorado', 'planta-granjas-eldorado', 'V1-D-510046'),
  (NULL::uuid, 'Planta Guarituba II', 'planta-guarituba-ii', 'V1-D-531065'),
  (NULL::uuid, 'Planta Guarituba Pequena', 'planta-guarituba-pequena', 'V1-D-510047'),
  (NULL::uuid, 'Planta Gugelmim', 'planta-gugelmim', 'V1-D-510048'),
  (NULL::uuid, 'Planta Irmãos Michel', 'planta-irmaos-michel', 'V1-D-510049'),
  (NULL::uuid, 'Planta Jardim Tarumã', 'planta-jardim-taruma', 'V1-D-510016'),
  (NULL::uuid, 'Planta Juvenal Soares', 'planta-juvenal-soares', 'V1-D-510050'),
  (NULL::uuid, 'Planta Laranjeiras', 'planta-laranjeiras', 'V1-D-510051'),
  (NULL::uuid, 'Planta Margarida', 'planta-margarida', 'V1-D-510052'),
  (NULL::uuid, 'Planta Meireles', 'planta-meireles', 'V1-D-510053'),
  (NULL::uuid, 'Planta Meireles Sobrinho', 'planta-meireles-sobrinho', 'V1-D-510054'),
  (NULL::uuid, 'Planta Mirian', 'planta-mirian', 'V1-D-510055'),
  (NULL::uuid, 'Planta Monte Libano', 'planta-monte-libano', 'V1-D-510056'),
  (NULL::uuid, 'Planta O Recanto', 'planta-o-recanto', 'V1-D-510057'),
  (NULL::uuid, 'Planta Parque Guapira', 'planta-parque-guapira', 'V1-D-510058'),
  (NULL::uuid, 'Planta Parque Ingles', 'planta-parque-ingles', 'V1-D-510059'),
  (NULL::uuid, 'Planta Parque das Andorinhas', 'planta-parque-das-andorinhas', 'V1-D-531067'),
  (NULL::uuid, 'Planta Pontoni Filho', 'planta-pontoni-filho', 'V1-D-510060'),
  (NULL::uuid, 'Planta Ricardo Wagner', 'planta-ricardo-wagner', 'V1-D-510061'),
  (NULL::uuid, 'Planta Rita de Cássia', 'planta-rita-de-cassia', 'V1-D-510062'),
  (NULL::uuid, 'Planta Rosi', 'planta-rosi', 'V1-D-510063'),
  (NULL::uuid, 'Planta Salgueiro', 'planta-salgueiro', 'V1-D-510064'),
  (NULL::uuid, 'Planta Sant''Ana', 'planta-santana', 'V1-D-510065'),
  (NULL::uuid, 'Planta Santa Catarina', 'planta-santa-catarina', 'V1-D-510066'),
  (NULL::uuid, 'Planta Santa Clara', 'planta-santa-clara', 'V1-D-510067'),
  (NULL::uuid, 'Planta Santa Lúcia', 'planta-santa-lucia', 'V1-D-510068'),
  (NULL::uuid, 'Planta Santo Antônio', 'planta-santo-antonio', 'V1-D-510069'),
  (NULL::uuid, 'Planta Simone', 'planta-simone', 'V1-D-510073'),
  (NULL::uuid, 'Planta Suburbana', 'planta-suburbana', 'V1-D-530783'),
  (NULL::uuid, 'Planta São Jorge', 'planta-sao-jorge', 'V1-D-510070'),
  (NULL::uuid, 'Planta São Mateus', 'planta-sao-mateus', 'V1-D-510071'),
  (NULL::uuid, 'Planta São Tiago', 'planta-sao-tiago', 'V1-D-510072'),
  (NULL::uuid, 'Planta Tamoyo', 'planta-tamoyo', 'V1-D-510075'),
  (NULL::uuid, 'Planta Terezinha', 'planta-terezinha', 'V1-D-510076'),
  (NULL::uuid, 'Planta União', 'planta-uniao', 'V1-D-510077'),
  (NULL::uuid, 'Planta Urucanga', 'planta-urucanga', 'V1-D-510078'),
  (NULL::uuid, 'Planta Vera Cruz', 'planta-vera-cruz', 'V1-D-510079'),
  (NULL::uuid, 'Planta Vera Lúcia', 'planta-vera-lucia', 'V1-D-510080'),
  (NULL::uuid, 'Planta Vila Iraí', 'planta-vila-irai', 'V1-D-530782'),
  (NULL::uuid, 'Planta Vila Lory', 'planta-vila-lory', 'V1-D-531066'),
  (NULL::uuid, 'Planta Vila Nova', 'planta-vila-nova', 'V1-D-510081'),
  (NULL::uuid, 'Planta Wagner', 'planta-wagner', 'V1-D-531068'),
  (NULL::uuid, 'Planta York', 'planta-york', 'V1-D-510082'),
  (NULL::uuid, 'Planta Água Clara', 'planta-agua-clara', 'V1-D-510031'),
  (NULL::uuid, 'Recreio da Serra', 'recreio-da-serra', 'V1-D-510083'),
  (NULL::uuid, 'Roça Nova', 'roca-nova', 'V1-D-554635'),
  (NULL::uuid, 'Vargem Grande', 'vargem-grande', 'V1-D-510084'),
  (NULL::uuid, 'Vila Alves Correa', 'vila-alves-correa', 'V1-D-510085'),
  (NULL::uuid, 'Vila Capoeira Grande', 'vila-capoeira-grande', 'V1-D-510086'),
  (NULL::uuid, 'Vila Dalila', 'vila-dalila', 'V1-D-510087'),
  (NULL::uuid, 'Vila Denise', 'vila-denise', 'V1-D-543159'),
  (NULL::uuid, 'Vila Dirce', 'vila-dirce', 'V1-D-510089'),
  (NULL::uuid, 'Vila Entre Rios', 'vila-entre-rios', 'V1-D-510090'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-510091'),
  (NULL::uuid, 'Vila Esplanada', 'vila-esplanada', 'V1-D-510092'),
  (NULL::uuid, 'Vila Franca', 'vila-franca', 'V1-D-510093'),
  (NULL::uuid, 'Vila Fuck', 'vila-fuck', 'V1-D-510094'),
  (NULL::uuid, 'Vila Gardenia', 'vila-gardenia', 'V1-D-510095'),
  (NULL::uuid, 'Vila Holandeza', 'vila-holandeza', 'V1-D-510096'),
  (NULL::uuid, 'Vila Ipanema', 'vila-ipanema', 'V1-D-510097'),
  (NULL::uuid, 'Vila Irai', 'vila-irai', 'V1-D-510098'),
  (NULL::uuid, 'Vila Izabel', 'vila-izabel', 'V1-D-510099'),
  (NULL::uuid, 'Vila Juliana', 'vila-juliana', 'V1-D-510100'),
  (NULL::uuid, 'Vila Lory', 'vila-lory', 'V1-D-510101'),
  (NULL::uuid, 'Vila Macedo', 'vila-macedo', 'V1-D-510102'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-510103'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-510104'),
  (NULL::uuid, 'Vila Marumbi', 'vila-marumbi', 'V1-D-510105'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-510106'),
  (NULL::uuid, 'Vila Militar I', 'vila-militar-i', 'V1-D-510107'),
  (NULL::uuid, 'Vila Nascimento', 'vila-nascimento', 'V1-D-510108'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-510109'),
  (NULL::uuid, 'Vila Osternack', 'vila-osternack', 'V1-D-510110'),
  (NULL::uuid, 'Vila Palmas', 'vila-palmas', 'V1-D-510111'),
  (NULL::uuid, 'Vila Pinhais', 'vila-pinhais', 'V1-D-510112'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-510113'),
  (NULL::uuid, 'Vila San Remo I', 'vila-san-remo-i', 'V1-D-510123'),
  (NULL::uuid, 'Vila Santa Helena 1', 'vila-santa-helena-1', 'V1-D-510114'),
  (NULL::uuid, 'Vila Santa Helena 2', 'vila-santa-helena-2', 'V1-D-510115'),
  (NULL::uuid, 'Vila Santa Helena 3', 'vila-santa-helena-3', 'V1-D-510116'),
  (NULL::uuid, 'Vila Santa Helena 4', 'vila-santa-helena-4', 'V1-D-510117'),
  (NULL::uuid, 'Vila Santa Helena 5', 'vila-santa-helena-5', 'V1-D-510118'),
  (NULL::uuid, 'Vila Santa Helena 6', 'vila-santa-helena-6', 'V1-D-510119'),
  (NULL::uuid, 'Vila Santa Helena 7', 'vila-santa-helena-7', 'V1-D-510120'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-510121'),
  (NULL::uuid, 'Vila Santiago', 'vila-santiago', 'V1-D-499358'),
  (NULL::uuid, 'Vila Susi', 'vila-susi', 'V1-D-510125'),
  (NULL::uuid, 'Vila São Cristóvão', 'vila-sao-cristovao', 'V1-D-510122'),
  (NULL::uuid, 'Vila São Remo II', 'vila-sao-remo-ii', 'V1-D-510124'),
  (NULL::uuid, 'Vila Vicente Macedo', 'vila-vicente-macedo', 'V1-D-510126'),
  (NULL::uuid, 'Águas Claras', 'aguas-claras', 'V1-D-537953')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quatro Barras/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quatro Barras', 'PR', 'quatro-barras', 'V1-C-106501', 4120804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Borda Campo', 'borda-campo', 'V1-D-494998'),
  (NULL::uuid, 'Campininha', 'campininha', 'V1-D-498979'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532471'),
  (NULL::uuid, 'Colônia Maria José', 'colonia-maria-jose', 'V1-D-495262'),
  (NULL::uuid, 'Condominio Pousada', 'condominio-pousada', 'V1-D-494518'),
  (NULL::uuid, 'Granja das Acácias', 'granja-das-acacias', 'V1-D-491173'),
  (NULL::uuid, 'Itapira', 'itapira', 'V1-D-491190'),
  (NULL::uuid, 'Jardim Creplive', 'jardim-creplive', 'V1-D-493504'),
  (NULL::uuid, 'Jardim Graciosa', 'jardim-graciosa', 'V1-D-492752'),
  (NULL::uuid, 'Jardim Maria Alice', 'jardim-maria-alice', 'V1-D-491189'),
  (NULL::uuid, 'Jardim Orestes Tha', 'jardim-orestes-tha', 'V1-D-495159'),
  (NULL::uuid, 'Jardim Patrícia', 'jardim-patricia', 'V1-D-493505'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-491188'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-499189'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-499053'),
  (NULL::uuid, 'Menino Deus', 'menino-deus', 'V1-D-495261'),
  (NULL::uuid, 'Palmitalzinho', 'palmitalzinho', 'V1-D-495392'),
  (NULL::uuid, 'Rio do Pinhal', 'rio-do-pinhal', 'V1-D-499772'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-491287'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492751')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José dos Pinhais/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José dos Pinhais', 'PR', 'sao-jose-dos-pinhais', 'V1-C-106656', 4125506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Academia', 'academia', 'V1-D-555346'),
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-494914'),
  (NULL::uuid, 'Afonso Pena', 'afonso-pena', 'V1-D-510144'),
  (NULL::uuid, 'Agarau', 'agarau', 'V1-D-493051'),
  (NULL::uuid, 'Aristocrata', 'aristocrata', 'V1-D-510146'),
  (NULL::uuid, 'Arujá', 'aruja', 'V1-D-554483'),
  (NULL::uuid, 'Audi', 'audi', 'V1-D-499754'),
  (NULL::uuid, 'Aviação', 'aviacao', 'V1-D-555165'),
  (NULL::uuid, 'Barro Preto', 'barro-preto', 'V1-D-510147'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-510148'),
  (NULL::uuid, 'Boneca do Iguaçu', 'boneca-do-iguacu', 'V1-D-510149'),
  (NULL::uuid, 'Borda do Campo', 'borda-do-campo', 'V1-D-510170'),
  (NULL::uuid, 'Braga', 'braga', 'V1-D-510150'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-553381'),
  (NULL::uuid, 'Campestre da Faxina', 'campestre-da-faxina', 'V1-D-1557449'),
  (NULL::uuid, 'Campina', 'campina', 'V1-D-510151'),
  (NULL::uuid, 'Campina do Taquaral', 'campina-do-taquaral', 'V1-D-553131'),
  (NULL::uuid, 'Campo Largo da Roseira', 'campo-largo-da-roseira', 'V1-D-554370'),
  (NULL::uuid, 'Carioca', 'carioca', 'V1-D-510152'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-510153'),
  (NULL::uuid, 'Chácara Monte Verde', 'chacara-monte-verde', 'V1-D-494730'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-510154'),
  (NULL::uuid, 'Colonia Marcelino', 'colonia-marcelino', 'V1-D-499194'),
  (NULL::uuid, 'Colônia Mergulhão', 'colonia-mergulhao', 'V1-D-498728'),
  (NULL::uuid, 'Colônia Murici', 'colonia-murici', 'V1-D-529326'),
  (NULL::uuid, 'Colônia Rio Grande', 'colonia-rio-grande', 'V1-D-510156'),
  (NULL::uuid, 'Condomínio Conjunto Residencial Jardim Tenerife', 'condominio-conjunto-residencial-jardim-tenerife', 'V1-D-493349'),
  (NULL::uuid, 'Conjunto Apolo', 'conjunto-apolo', 'V1-D-493012'),
  (NULL::uuid, 'Contenda', 'contenda', 'V1-D-543960'),
  (NULL::uuid, 'Costeira', 'costeira', 'V1-D-510157'),
  (NULL::uuid, 'Cotia', 'cotia', 'V1-D-494731'),
  (NULL::uuid, 'Cruzeiro', 'cruzeiro', 'V1-D-510158'),
  (NULL::uuid, 'Curralinho', 'curralinho', 'V1-D-499193'),
  (NULL::uuid, 'Córrego Fundo', 'corrego-fundo', 'V1-D-493683'),
  (NULL::uuid, 'Del Rey', 'del-rey', 'V1-D-553893'),
  (NULL::uuid, 'Dom Rodrigo', 'dom-rodrigo', 'V1-D-555242'),
  (NULL::uuid, 'Faxina', 'faxina', 'V1-D-553380'),
  (NULL::uuid, 'Guaricana', 'guaricana', 'V1-D-499056'),
  (NULL::uuid, 'Guatupê', 'guatupe', 'V1-D-510160'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-499379'),
  (NULL::uuid, 'Inhaíva', 'inhaiva', 'V1-D-491986'),
  (NULL::uuid, 'Iná', 'ina', 'V1-D-551557'),
  (NULL::uuid, 'Ipê', 'ipe', 'V1-D-510161'),
  (NULL::uuid, 'Itália', 'italia', 'V1-D-555192'),
  (NULL::uuid, 'Jardim Acrópole', 'jardim-acropole', 'V1-D-494517'),
  (NULL::uuid, 'Jardim Antares', 'jardim-antares', 'V1-D-498734'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-498733'),
  (NULL::uuid, 'Jardim Carmem', 'jardim-carmem', 'V1-D-499120'),
  (NULL::uuid, 'Jardim Cristal', 'jardim-cristal', 'V1-D-494060'),
  (NULL::uuid, 'Jardim Dona Rosa', 'jardim-dona-rosa', 'V1-D-498967'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-498732'),
  (NULL::uuid, 'Jardim Elvira', 'jardim-elvira', 'V1-D-493381'),
  (NULL::uuid, 'Jardim Fabíola', 'jardim-fabiola', 'V1-D-498905'),
  (NULL::uuid, 'Jardim Fátima', 'jardim-fatima', 'V1-D-498907'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-491184'),
  (NULL::uuid, 'Jardim Letícia', 'jardim-leticia', 'V1-D-498731'),
  (NULL::uuid, 'Jardim Libanópolis', 'jardim-libanopolis', 'V1-D-493242'),
  (NULL::uuid, 'Jardim Lucy', 'jardim-lucy', 'V1-D-498730'),
  (NULL::uuid, 'Jardim Maria Cecília', 'jardim-maria-cecilia', 'V1-D-491264'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-499119'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-499346'),
  (NULL::uuid, 'Jardim Paraiso', 'jardim-paraiso', 'V1-D-494663'),
  (NULL::uuid, 'Jardim Suíça', 'jardim-suica', 'V1-D-498906'),
  (NULL::uuid, 'Jardim Toscana', 'jardim-toscana', 'V1-D-491357'),
  (NULL::uuid, 'Jardim Zenith', 'jardim-zenith', 'V1-D-491178'),
  (NULL::uuid, 'Jurema', 'jurema', 'V1-D-554484'),
  (NULL::uuid, 'Malhada', 'malhada', 'V1-D-498729'),
  (NULL::uuid, 'Miringuava', 'miringuava', 'V1-D-510162'),
  (NULL::uuid, 'Ouro Fino', 'ouro-fino', 'V1-D-510163'),
  (NULL::uuid, 'Parque Iguaçu', 'parque-iguacu', 'V1-D-499756'),
  (NULL::uuid, 'Parque São José', 'parque-sao-jose', 'V1-D-499332'),
  (NULL::uuid, 'Parque da Fonte', 'parque-da-fonte', 'V1-D-554214'),
  (NULL::uuid, 'Pedro Moro', 'pedro-moro', 'V1-D-555991'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-494729'),
  (NULL::uuid, 'Planta Roseli', 'planta-roseli', 'V1-D-498727'),
  (NULL::uuid, 'Quississana', 'quississana', 'V1-D-529320'),
  (NULL::uuid, 'Renault', 'renault', 'V1-D-499755'),
  (NULL::uuid, 'Riacho Doce', 'riacho-doce', 'V1-D-498726'),
  (NULL::uuid, 'Rio Pequeno', 'rio-pequeno', 'V1-D-510165'),
  (NULL::uuid, 'Rio da Una', 'rio-da-una', 'V1-D-498725'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-510166'),
  (NULL::uuid, 'Roseira de São Sebastião', 'roseira-de-sao-sebastiao', 'V1-D-494728'),
  (NULL::uuid, 'Roça Velha', 'roca-velha', 'V1-D-553209'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-555187'),
  (NULL::uuid, 'Santos Dumont', 'santos-dumont', 'V1-D-499289'),
  (NULL::uuid, 'Silveira da Motta', 'silveira-da-motta', 'V1-D-510171'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-510167'),
  (NULL::uuid, 'São Domingos', 'sao-domingos', 'V1-D-510168'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-498724'),
  (NULL::uuid, 'São Marcos', 'sao-marcos', 'V1-D-554482'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-510169'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-499057'),
  (NULL::uuid, 'Três Marias', 'tres-marias', 'V1-D-510172'),
  (NULL::uuid, 'Vila Concórdia', 'vila-concordia', 'V1-D-492938'),
  (NULL::uuid, 'Vila Heitor', 'vila-heitor', 'V1-D-498723'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-498722'),
  (NULL::uuid, 'Zacarias', 'zacarias', 'V1-D-530435'),
  (NULL::uuid, 'Zaniolo', 'zaniolo', 'V1-D-492750'),
  (NULL::uuid, 'Águas Belas', 'aguas-belas', 'V1-D-510145'),
  (NULL::uuid, 'Águas Claras', 'aguas-claras', 'V1-D-494018'),
  (NULL::uuid, 'Área Rural de São José dos Pinhais', 'area-rural-de-sao-jose-dos-pinhais', 'V1-D-1557450')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;
-- <<< portal_catalog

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
