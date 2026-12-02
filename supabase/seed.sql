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
