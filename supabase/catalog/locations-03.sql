-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Maravilha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maravilha', 'SC', 'maravilha', 'V1-C-108549', 4210506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536133')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marema/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marema', 'SC', 'marema', 'V1-C-108552', 4210555, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538069')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210555
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Massaranduba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Massaranduba', 'SC', 'massaranduba', 'V1-C-108556', 4210605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Benjamin Constant', 'benjamin-constant', 'V1-D-491114'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536302')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Matos Costa/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Matos Costa', 'SC', 'matos-costa', 'V1-C-108557', 4210704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538070')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Meleiro/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Meleiro', 'SC', 'meleiro', 'V1-C-108558', 4210803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536290')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mirim Doce/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirim Doce', 'SC', 'mirim-doce', 'V1-C-108561', 4210852, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535238')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210852
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Modelo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Modelo', 'SC', 'modelo', 'V1-C-108562', 4210902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536134')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mondaí/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mondaí', 'SC', 'mondai', 'V1-C-108563', 4211009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536135')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Carlo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Carlo', 'SC', 'monte-carlo', 'V1-C-108565', 4211058, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534861')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211058
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Castelo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Castelo', 'SC', 'monte-castelo', 'V1-C-108566', 4211108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538071'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494246')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Morro da Fumaça/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Morro da Fumaça', 'SC', 'morro-da-fumaca', 'V1-C-108568', 4211207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536261')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Morro Grande/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Morro Grande', 'SC', 'morro-grande', 'V1-C-108570', 4211256, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535415')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211256
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Navegantes/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Navegantes', 'SC', 'navegantes', 'V1-C-108571', 4211306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Carvão', 'carvao', 'V1-D-495130'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536186'),
  (NULL::uuid, 'Escalvado', 'escalvado', 'V1-D-499351'),
  (NULL::uuid, 'Escalvados', 'escalvados', 'V1-D-556861'),
  (NULL::uuid, 'Gravatá', 'gravata', 'V1-D-499792'),
  (NULL::uuid, 'Jardim Paranaense', 'jardim-paranaense', 'V1-D-495529'),
  (NULL::uuid, 'Machados', 'machados', 'V1-D-499398'),
  (NULL::uuid, 'Meia Praia', 'meia-praia', 'V1-D-499616'),
  (NULL::uuid, 'Nossa Senhora das Graças', 'nossa-senhora-das-gracas', 'V1-D-499308'),
  (NULL::uuid, 'Pedra de Amolar', 'pedra-de-amolar', 'V1-D-495528'),
  (NULL::uuid, 'Pedreiras', 'pedreiras', 'V1-D-499307'),
  (NULL::uuid, 'Porto das Balsas', 'porto-das-balsas', 'V1-D-499306'),
  (NULL::uuid, 'Sao Domingos', 'sao-domingos', 'V1-D-499540'),
  (NULL::uuid, 'São Paulo', 'sao-paulo', 'V1-D-495527'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-499196'),
  (NULL::uuid, 'Volta Grande', 'volta-grande', 'V1-D-499276')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Erechim/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Erechim', 'SC', 'nova-erechim', 'V1-C-108574', 4211405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536136')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Itaberaba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Itaberaba', 'SC', 'nova-itaberaba', 'V1-C-108576', 4211454, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534863')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211454
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Trento/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Trento', 'SC', 'nova-trento', 'V1-C-108579', 4211504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aguti', 'aguti', 'V1-D-491457'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536179'),
  (NULL::uuid, 'Claraiba', 'claraiba', 'V1-D-556159'),
  (NULL::uuid, 'Ponta Fina Sul', 'ponta-fina-sul', 'V1-D-495322'),
  (NULL::uuid, 'Trinta Reis', 'trinta-reis', 'V1-D-494531'),
  (NULL::uuid, 'Vigolo', 'vigolo', 'V1-D-494338')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Veneza/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Veneza', 'SC', 'nova-veneza', 'V1-C-108580', 4211603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536269')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Novo Horizonte/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Novo Horizonte', 'SC', 'novo-horizonte', 'V1-C-108581', 4211652, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534865')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211652
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Orleans/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Orleans', 'SC', 'orleans', 'V1-C-108582', 4211702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536271')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Otacílio Costa/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Otacílio Costa', 'SC', 'otacilio-costa', 'V1-C-108583', 4211751, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496559'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-536212')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211751
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ouro/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ouro', 'SC', 'ouro', 'V1-C-108584', 4211801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536138')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ouro Verde/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ouro Verde', 'SC', 'ouro-verde', 'V1-C-108586', 4211850, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-550361')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211850
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paial/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paial', 'SC', 'paial', 'V1-C-108587', 4211876, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534867')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211876
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Painel/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Painel', 'SC', 'painel', 'V1-C-108588', 4211892, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535419')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211892
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palhoça/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palhoça', 'SC', 'palhoca', 'V1-C-108589', 4211900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alaor I', 'alaor-i', 'V1-D-499091'),
  (NULL::uuid, 'Alaor II', 'alaor-ii', 'V1-D-499090'),
  (NULL::uuid, 'Alaor Silveira', 'alaor-silveira', 'V1-D-494658'),
  (NULL::uuid, 'Albardão', 'albardao', 'V1-D-499447'),
  (NULL::uuid, 'Alto Aririu', 'alto-aririu', 'V1-D-514126'),
  (NULL::uuid, 'Araçatuba', 'aracatuba', 'V1-D-499446'),
  (NULL::uuid, 'Aririu', 'aririu', 'V1-D-514127'),
  (NULL::uuid, 'Aririú da Formiga', 'aririu-da-formiga', 'V1-D-514128'),
  (NULL::uuid, 'Balneário Ponta do Papagaio (Ens Brito)', 'balneario-ponta-do-papagaio-ens-brito', 'V1-D-551874'),
  (NULL::uuid, 'Barra do Aririú', 'barra-do-aririu', 'V1-D-514129'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-514130'),
  (NULL::uuid, 'Belmar', 'belmar', 'V1-D-499445'),
  (NULL::uuid, 'Brejarú', 'brejaru', 'V1-D-514131'),
  (NULL::uuid, 'Caminho Novo', 'caminho-novo', 'V1-D-514132'),
  (NULL::uuid, 'Casqueiro', 'casqueiro', 'V1-D-499444'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514133'),
  (NULL::uuid, 'Coloninha', 'coloninha', 'V1-D-499443'),
  (NULL::uuid, 'Enseada do Brito (Ens Brito)', 'enseada-do-brito-ens-brito', 'V1-D-545958'),
  (NULL::uuid, 'Fazenda Santa Cruz', 'fazenda-santa-cruz', 'V1-D-499442'),
  (NULL::uuid, 'Frei Damião', 'frei-damiao', 'V1-D-499441'),
  (NULL::uuid, 'Furadinho', 'furadinho', 'V1-D-499440'),
  (NULL::uuid, 'Guarda do Cubatão', 'guarda-do-cubatao', 'V1-D-514134'),
  (NULL::uuid, 'Guarda do Embaú (Ens Brito)', 'guarda-do-embau-ens-brito', 'V1-D-551875'),
  (NULL::uuid, 'Jaqueira', 'jaqueira', 'V1-D-499439'),
  (NULL::uuid, 'Jardim Aquarius', 'jardim-aquarius', 'V1-D-552599'),
  (NULL::uuid, 'Jardim Coqueiros', 'jardim-coqueiros', 'V1-D-552600'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-552601'),
  (NULL::uuid, 'Jardim Eucalipto', 'jardim-eucalipto', 'V1-D-499438'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-552598'),
  (NULL::uuid, 'Maciambu Grande', 'maciambu-grande', 'V1-D-499435'),
  (NULL::uuid, 'Maciambu Pequeno', 'maciambu-pequeno', 'V1-D-499434'),
  (NULL::uuid, 'Maciambú (Ens Brito)', 'maciambu-ens-brito', 'V1-D-551870'),
  (NULL::uuid, 'Madrid', 'madrid', 'V1-D-499436'),
  (NULL::uuid, 'Mar Azul (Ens Brito)', 'mar-azul-ens-brito', 'V1-D-551872'),
  (NULL::uuid, 'Morretes (Ens Brito)', 'morretes-ens-brito', 'V1-D-551876'),
  (NULL::uuid, 'Morro do Cedro', 'morro-do-cedro', 'V1-D-499433'),
  (NULL::uuid, 'Morro do Gato', 'morro-do-gato', 'V1-D-499432'),
  (NULL::uuid, 'Nova Palhoça', 'nova-palhoca', 'V1-D-494078'),
  (NULL::uuid, 'Pacheco', 'pacheco', 'V1-D-514135'),
  (NULL::uuid, 'Pagani', 'pagani', 'V1-D-499431'),
  (NULL::uuid, 'Pagará', 'pagara', 'V1-D-499430'),
  (NULL::uuid, 'Passa Vinte', 'passa-vinte', 'V1-D-514136'),
  (NULL::uuid, 'Passagem do Maciambú', 'passagem-do-maciambu', 'V1-D-499429'),
  (NULL::uuid, 'Pedra Branca', 'pedra-branca', 'V1-D-499478'),
  (NULL::uuid, 'Pinheira (Ens Brito)', 'pinheira-ens-brito', 'V1-D-551855'),
  (NULL::uuid, 'Ponte do Imaruim', 'ponte-do-imaruim', 'V1-D-514137'),
  (NULL::uuid, 'Portal da Barra', 'portal-da-barra', 'V1-D-495526'),
  (NULL::uuid, 'Praia de Fora', 'praia-de-fora', 'V1-D-514138'),
  (NULL::uuid, 'Praia do Meio (Ens Brito)', 'praia-do-meio-ens-brito', 'V1-D-551873'),
  (NULL::uuid, 'Praia do Pontal', 'praia-do-pontal', 'V1-D-499428'),
  (NULL::uuid, 'Praia do Sonho (Ens Brito)', 'praia-do-sonho-ens-brito', 'V1-D-551871'),
  (NULL::uuid, 'Rincão', 'rincao', 'V1-D-499424'),
  (NULL::uuid, 'Rio Grande', 'rio-grande', 'V1-D-514139'),
  (NULL::uuid, 'Sertão do Aririú', 'sertao-do-aririu', 'V1-D-499427'),
  (NULL::uuid, 'Sertão do Campo', 'sertao-do-campo', 'V1-D-499426'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-514140'),
  (NULL::uuid, 'Terra Fraca', 'terra-fraca', 'V1-D-514141'),
  (NULL::uuid, 'Três Barras', 'tres-barras', 'V1-D-499425'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-499001')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4211900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palma Sola/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palma Sola', 'SC', 'palma-sola', 'V1-C-108590', 4212007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536139')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmeira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmeira', 'SC', 'palmeira', 'V1-C-108591', 4212056, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535420')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212056
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmitos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmitos', 'SC', 'palmitos', 'V1-C-108592', 4212106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536140')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Papanduva/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Papanduva', 'SC', 'papanduva', 'V1-C-108594', 4212205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538072'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494245')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paraíso/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paraíso', 'SC', 'paraiso', 'V1-C-108595', 4212239, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534876')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212239
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Passo de Torres/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Passo de Torres', 'SC', 'passo-de-torres', 'V1-C-108596', 4212254, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Feliz', 'alto-feliz', 'V1-D-1558245'),
  (NULL::uuid, 'Balneário Caravelle', 'balneario-caravelle', 'V1-D-1558227'),
  (NULL::uuid, 'Balneário Pérola', 'balneario-perola', 'V1-D-1558236'),
  (NULL::uuid, 'Balneário Rosa do Mar', 'balneario-rosa-do-mar', 'V1-D-554189'),
  (NULL::uuid, 'Balneário Rosa do Sol', 'balneario-rosa-do-sol', 'V1-D-1558238'),
  (NULL::uuid, 'Balneário Tapera', 'balneario-tapera', 'V1-D-1558234'),
  (NULL::uuid, 'Bela Torres', 'bela-torres', 'V1-D-493416'),
  (NULL::uuid, 'Bella', 'bella', 'V1-D-1558237'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535421'),
  (NULL::uuid, 'Condomínio Vilas do Mar', 'condominio-vilas-do-mar', 'V1-D-1558240'),
  (NULL::uuid, 'Costa do Rio', 'costa-do-rio', 'V1-D-1558239'),
  (NULL::uuid, 'Estaleiro', 'estaleiro', 'V1-D-1558242'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-1558243'),
  (NULL::uuid, 'Lindomar', 'lindomar', 'V1-D-1558247'),
  (NULL::uuid, 'Passárgada', 'passargada', 'V1-D-1558244'),
  (NULL::uuid, 'Praia Azul', 'praia-azul', 'V1-D-1558224'),
  (NULL::uuid, 'Praia Ribeiro', 'praia-ribeiro', 'V1-D-1558226'),
  (NULL::uuid, 'Praia de Miratorres', 'praia-de-miratorres', 'V1-D-1558225'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-1558241'),
  (NULL::uuid, 'Vila Silveira', 'vila-silveira', 'V1-D-1558246'),
  (NULL::uuid, 'Xangri', 'xangri', 'V1-D-1558235')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212254
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Passos Maia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Passos Maia', 'SC', 'passos-maia', 'V1-C-108598', 4212270, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534877')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212270
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulo Lopes/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulo Lopes', 'SC', 'paulo-lopes', 'V1-C-108600', 4212304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536207')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedras Grandes/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedras Grandes', 'SC', 'pedras-grandes', 'V1-C-108601', 4212403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536231')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Penha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Penha', 'SC', 'penha', 'V1-C-108602', 4212502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Armação', 'armacao', 'V1-D-548766'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536189'),
  (NULL::uuid, 'Gravatá', 'gravata', 'V1-D-499383'),
  (NULL::uuid, 'Itapocoroi', 'itapocoroi', 'V1-D-544201'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-499014'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-317749'),
  (NULL::uuid, 'Praia Alegre', 'praia-alegre', 'V1-D-499548'),
  (NULL::uuid, 'Praia Grande', 'praia-grande', 'V1-D-499549'),
  (NULL::uuid, 'Praia Vermelha', 'praia-vermelha', 'V1-D-490818'),
  (NULL::uuid, 'Praia da Saudade', 'praia-da-saudade', 'V1-D-495525'),
  (NULL::uuid, 'Praia de São Miguel', 'praia-de-sao-miguel', 'V1-D-499546'),
  (NULL::uuid, 'Praia do Quilombo', 'praia-do-quilombo', 'V1-D-499547'),
  (NULL::uuid, 'Santa Lídia', 'santa-lidia', 'V1-D-499376'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-499195'),
  (NULL::uuid, 'São Nicolau', 'sao-nicolau', 'V1-D-491012')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Peritiba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Peritiba', 'SC', 'peritiba', 'V1-C-108604', 4212601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536141')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pescaria Brava/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pescaria Brava', 'SC', 'pescaria-brava', 'V1-C-108605', 4212650, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496556'),
  (NULL::uuid, 'Pescaria Brava', 'pescaria-brava', 'V1-D-534365')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212650
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Petrolândia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Petrolândia', 'SC', 'petrolandia', 'V1-C-108606', 4212700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536195')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Piçarras/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Piçarras', 'SC', 'balneario-picarras', 'V1-C-108607', 4212809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536187'),
  (NULL::uuid, 'Itacolomi', 'itacolomi', 'V1-D-494882'),
  (NULL::uuid, 'Morretes', 'morretes', 'V1-D-495252'),
  (NULL::uuid, 'Morro Alto', 'morro-alto', 'V1-D-492672'),
  (NULL::uuid, 'Nossa Senhora da Conceição', 'nossa-senhora-da-conceicao', 'V1-D-495593'),
  (NULL::uuid, 'Nossa Senhora da Paz', 'nossa-senhora-da-paz', 'V1-D-499388'),
  (NULL::uuid, 'Ponta Jaques', 'ponta-jaques', 'V1-D-499204'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-499314'),
  (NULL::uuid, 'São Bráz', 'sao-braz', 'V1-D-499416')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinhalzinho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhalzinho', 'SC', 'pinhalzinho', 'V1-C-108609', 4212908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536142')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4212908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinheiro Preto/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinheiro Preto', 'SC', 'pinheiro-preto', 'V1-C-108611', 4213005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536143')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piratuba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piratuba', 'SC', 'piratuba', 'V1-C-108614', 4213104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536144'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490592')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Planalto Alegre/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Planalto Alegre', 'SC', 'planalto-alegre', 'V1-C-108616', 4213153, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534878')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213153
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pomerode/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pomerode', 'SC', 'pomerode', 'V1-C-108618', 4213203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535320'),
  (NULL::uuid, 'Testo Central', 'testo-central', 'V1-D-491224'),
  (NULL::uuid, 'Testo Rega', 'testo-rega', 'V1-D-490865')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ponte Alta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ponte Alta', 'SC', 'ponte-alta', 'V1-C-108619', 4213302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536214')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ponte Alta do Norte/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ponte Alta do Norte', 'SC', 'ponte-alta-do-norte', 'V1-C-108620', 4213351, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534879')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213351
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ponte Serrada/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ponte Serrada', 'SC', 'ponte-serrada', 'V1-C-108621', 4213401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536145')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Belo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Belo', 'SC', 'porto-belo', 'V1-C-108622', 4213500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Araçá', 'araca', 'V1-D-499556'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536173'),
  (NULL::uuid, 'Enseada Encantada', 'enseada-encantada', 'V1-D-495524'),
  (NULL::uuid, 'Gian e Giovani', 'gian-e-giovani', 'V1-D-499305'),
  (NULL::uuid, 'Jardim Dourado', 'jardim-dourado', 'V1-D-499499'),
  (NULL::uuid, 'Pereque', 'pereque', 'V1-D-499798'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-499555'),
  (NULL::uuid, 'Sertão', 'sertao', 'V1-D-499494'),
  (NULL::uuid, 'Sertão do Valongo', 'sertao-do-valongo', 'V1-D-495232'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-499603')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto União/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto União', 'SC', 'porto-uniao', 'V1-C-108623', 4213609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538073'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-495523'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-491426'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-490572'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-495522')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pouso Redondo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pouso Redondo', 'SC', 'pouso-redondo', 'V1-C-108624', 4213708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Águas Verdes', 'alto-aguas-verdes', 'V1-D-495147'),
  (NULL::uuid, 'Arno Sieverdt', 'arno-sieverdt', 'V1-D-495521'),
  (NULL::uuid, 'Aterrado', 'aterrado', 'V1-D-495301'),
  (NULL::uuid, 'Barra do Aterrado', 'barra-do-aterrado', 'V1-D-495520'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-495519'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535321'),
  (NULL::uuid, 'Corruchel', 'corruchel', 'V1-D-495518'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-499223'),
  (NULL::uuid, 'Lageado Grande', 'lageado-grande', 'V1-D-495517'),
  (NULL::uuid, 'Leopoldo Mees', 'leopoldo-mees', 'V1-D-495516'),
  (NULL::uuid, 'Pinheiro', 'pinheiro', 'V1-D-495515'),
  (NULL::uuid, 'Pombinhas', 'pombinhas', 'V1-D-493162'),
  (NULL::uuid, 'Pouso da Caixa', 'pouso-da-caixa', 'V1-D-495514'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-499372'),
  (NULL::uuid, 'Ribeirão Vassoura', 'ribeirao-vassoura', 'V1-D-495146'),
  (NULL::uuid, 'Rio Novo', 'rio-novo', 'V1-D-495513'),
  (NULL::uuid, 'Rio de Traz', 'rio-de-traz', 'V1-D-499150'),
  (NULL::uuid, 'Serra dos Ilhéus', 'serra-dos-ilheus', 'V1-D-495512'),
  (NULL::uuid, 'Sítio Peters', 'sitio-peters', 'V1-D-491057'),
  (NULL::uuid, 'Vila Adelaide', 'vila-adelaide', 'V1-D-491223'),
  (NULL::uuid, 'Vila Planalto', 'vila-planalto', 'V1-D-495511')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Praia Grande/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Praia Grande', 'SC', 'praia-grande', 'V1-C-108625', 4213807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cachoeira de Fátima', 'cachoeira-de-fatima', 'V1-D-535422'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536278'),
  (NULL::uuid, 'Costão Novo', 'costao-novo', 'V1-D-493987'),
  (NULL::uuid, 'Fortaleza', 'fortaleza', 'V1-D-493988')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4213807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Getúlio/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Getúlio', 'SC', 'presidente-getulio', 'V1-C-108628', 4214003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Caminho Caçador', 'caminho-cacador', 'V1-D-495145'),
  (NULL::uuid, 'Caminho Leão', 'caminho-leao', 'V1-D-491425'),
  (NULL::uuid, 'Caminho Tamandua', 'caminho-tamandua', 'V1-D-495300'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535322'),
  (NULL::uuid, 'Lagarta', 'lagarta', 'V1-D-495144'),
  (NULL::uuid, 'Mirador', 'mirador', 'V1-D-495510'),
  (NULL::uuid, 'Mohrstifer', 'mohrstifer', 'V1-D-494779'),
  (NULL::uuid, 'Niterói', 'niteroi', 'V1-D-499387'),
  (NULL::uuid, 'Paca', 'paca', 'V1-D-494778'),
  (NULL::uuid, 'Pinheiro', 'pinheiro', 'V1-D-499408'),
  (NULL::uuid, 'Quadro Novo', 'quadro-novo', 'V1-D-491424'),
  (NULL::uuid, 'Revolver', 'revolver', 'V1-D-499326'),
  (NULL::uuid, 'Ribeirão Kraul', 'ribeirao-kraul', 'V1-D-494777'),
  (NULL::uuid, 'Ribeirão Sabiá', 'ribeirao-sabia', 'V1-D-495142'),
  (NULL::uuid, 'Ribeirão Tucano', 'ribeirao-tucano', 'V1-D-499334'),
  (NULL::uuid, 'Ribeirão Urú', 'ribeirao-uru', 'V1-D-493161'),
  (NULL::uuid, 'Ribeirão da Onça', 'ribeirao-da-onca', 'V1-D-495143'),
  (NULL::uuid, 'Rio Ferro', 'rio-ferro', 'V1-D-499365'),
  (NULL::uuid, 'Salto Grahl', 'salto-grahl', 'V1-D-495129'),
  (NULL::uuid, 'Santa Rosa', 'santa-rosa', 'V1-D-491739'),
  (NULL::uuid, 'Serra Vencida', 'serra-vencida', 'V1-D-495509'),
  (NULL::uuid, 'Índio Esquerdo', 'indio-esquerdo', 'V1-D-499335')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Nereu/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Nereu', 'SC', 'presidente-nereu', 'V1-C-108631', 4214102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto da Serra', 'alto-da-serra', 'V1-D-495231'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535324')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Princesa/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Princesa', 'SC', 'princesa', 'V1-C-108632', 4214151, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534880')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214151
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quilombo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quilombo', 'SC', 'quilombo', 'V1-C-108634', 4214201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536147')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rancho Queimado/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rancho Queimado', 'SC', 'rancho-queimado', 'V1-C-108636', 4214300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536201'),
  (NULL::uuid, 'Invernadinha', 'invernadinha', 'V1-D-491864'),
  (NULL::uuid, 'Rio das Antas', 'rio-das-antas', 'V1-D-491277'),
  (NULL::uuid, 'Taquaras', 'taquaras', 'V1-D-490584'),
  (NULL::uuid, 'Vargedo', 'vargedo', 'V1-D-491569')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio das Antas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio das Antas', 'SC', 'rio-das-antas', 'V1-C-108646', 4214409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536148')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio do Campo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio do Campo', 'SC', 'rio-do-campo', 'V1-C-108648', 4214508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538074')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio do Oeste', 'SC', 'rio-do-oeste', 'V1-C-108649', 4214607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535325')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio dos Cedros/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio dos Cedros', 'SC', 'rio-dos-cedros', 'V1-C-108652', 4214706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535327'),
  (NULL::uuid, 'Centro (Rio Rosinha)', 'centro-rio-rosinha', 'V1-D-550536')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio do Sul', 'SC', 'rio-do-sul', 'V1-C-108650', 4214805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Albertina', 'albertina', 'V1-D-499591'),
  (NULL::uuid, 'Barra Itoupava', 'barra-itoupava', 'V1-D-493160'),
  (NULL::uuid, 'Barragem', 'barragem', 'V1-D-499598'),
  (NULL::uuid, 'Bela Aliança', 'bela-alianca', 'V1-D-499590'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-499149'),
  (NULL::uuid, 'Bremer', 'bremer', 'V1-D-499592'),
  (NULL::uuid, 'Budag', 'budag', 'V1-D-499594'),
  (NULL::uuid, 'Canoas', 'canoas', 'V1-D-499596'),
  (NULL::uuid, 'Canta Galo', 'canta-galo', 'V1-D-499601'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535326'),
  (NULL::uuid, 'Eugênio Schneider', 'eugenio-schneider', 'V1-D-499656'),
  (NULL::uuid, 'Fundo Canoas', 'fundo-canoas', 'V1-D-499597'),
  (NULL::uuid, 'Jardim Alexandro', 'jardim-alexandro', 'V1-D-495230'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-499600'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-499537'),
  (NULL::uuid, 'Navegantes', 'navegantes', 'V1-D-499148'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-499595'),
  (NULL::uuid, 'Rainha', 'rainha', 'V1-D-495508'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-499147'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-499599'),
  (NULL::uuid, 'Sumare', 'sumare', 'V1-D-499602'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-499593'),
  (NULL::uuid, 'Valada Itoupava', 'valada-itoupava', 'V1-D-495229'),
  (NULL::uuid, 'Valada São Paulo', 'valada-sao-paulo', 'V1-D-495507')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Fortuna/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Fortuna', 'SC', 'rio-fortuna', 'V1-C-108653', 4214904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536243')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4214904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Negrinho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Negrinho', 'SC', 'rio-negrinho', 'V1-C-108655', 4215000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alegre', 'alegre', 'V1-D-495506'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538075'),
  (NULL::uuid, 'Distrito de Volta Grande', 'distrito-de-volta-grande', 'V1-D-494724'),
  (NULL::uuid, 'Jardim Hantschel', 'jardim-hantschel', 'V1-D-495505'),
  (NULL::uuid, 'Queimados', 'queimados', 'V1-D-492569'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-499486'),
  (NULL::uuid, 'São Rafael', 'sao-rafael', 'V1-D-495504')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Rufino/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Rufino', 'SC', 'rio-rufino', 'V1-C-108657', 4215059, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536224')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215059
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Riqueza/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Riqueza', 'SC', 'riqueza', 'V1-C-108658', 4215075, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534881')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215075
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rodeio/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rodeio', 'SC', 'rodeio', 'V1-C-108659', 4215109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535328')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Romelândia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Romelândia', 'SC', 'romelandia', 'V1-C-108660', 4215208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536149')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salete/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salete', 'SC', 'salete', 'V1-C-108662', 4215307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535329')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Saltinho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Saltinho', 'SC', 'saltinho', 'V1-C-108663', 4215356, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534882')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215356
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto Veloso/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto Veloso', 'SC', 'salto-veloso', 'V1-C-108664', 4215406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536150')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sangão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sangão', 'SC', 'sangao', 'V1-C-108666', 4215455, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campo do Sangão', 'campo-do-sangao', 'V1-D-556581'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536238'),
  (NULL::uuid, 'Distrito de Morro Grande', 'distrito-de-morro-grande', 'V1-D-536230'),
  (NULL::uuid, 'Garganta', 'garganta', 'V1-D-556582'),
  (NULL::uuid, 'Indefinido', 'indefinido', 'V1-D-556583'),
  (NULL::uuid, 'Loteamento Souza', 'loteamento-souza', 'V1-D-556584'),
  (NULL::uuid, 'Morro Azul', 'morro-azul', 'V1-D-556585'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-535423'),
  (NULL::uuid, 'Morro Grandes', 'morro-grandes', 'V1-D-556586'),
  (NULL::uuid, 'Orvalho 2', 'orvalho-2', 'V1-D-556587'),
  (NULL::uuid, 'Orvalho I', 'orvalho-i', 'V1-D-556588'),
  (NULL::uuid, 'Sangaozinho', 'sangaozinho', 'V1-D-556590'),
  (NULL::uuid, 'Sangão', 'sangao', 'V1-D-556589'),
  (NULL::uuid, 'Santa Apolônia', 'santa-apolonia', 'V1-D-556591'),
  (NULL::uuid, 'Santa Polônia', 'santa-polonia', 'V1-D-556592'),
  (NULL::uuid, 'Água Boa', 'agua-boa', 'V1-D-556580')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215455
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cecília/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cecília', 'SC', 'santa-cecilia', 'V1-C-108667', 4215505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536151')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Helena/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Helena', 'SC', 'santa-helena', 'V1-C-108670', 4215554, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496533'),
  (NULL::uuid, 'Santa Helena', 'santa-helena', 'V1-D-534857')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215554
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Rosa de Lima/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Rosa de Lima', 'SC', 'santa-rosa-de-lima', 'V1-C-108675', 4215604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536244')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Rosa do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Rosa do Sul', 'SC', 'santa-rosa-do-sul', 'V1-C-108676', 4215653, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536298'),
  (NULL::uuid, 'Parque Rosita', 'parque-rosita', 'V1-D-499627'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-538104')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215653
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Terezinha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Terezinha', 'SC', 'santa-terezinha', 'V1-C-108677', 4215679, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535240'),
  (NULL::uuid, 'Craveiro', 'craveiro', 'V1-D-548738')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215679
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Terezinha do Progresso/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Terezinha do Progresso', 'SC', 'santa-terezinha-do-progresso', 'V1-C-108678', 4215687, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534884')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215687
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santiago do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santiago do Sul', 'SC', 'santiago-do-sul', 'V1-C-108680', 4215695, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-552623')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215695
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Amaro da Imperatriz/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Amaro da Imperatriz', 'SC', 'santo-amaro-da-imperatriz', 'V1-C-108681', 4215703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536121'),
  (NULL::uuid, 'Pagará', 'pagara', 'V1-D-491401'),
  (NULL::uuid, 'Sertão', 'sertao', 'V1-D-494723'),
  (NULL::uuid, 'Sul do Rio', 'sul-do-rio', 'V1-D-494657'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-491053'),
  (NULL::uuid, 'Vargem Pinheiros', 'vargem-pinheiros', 'V1-D-491400')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Bernardino/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Bernardino', 'SC', 'sao-bernardino', 'V1-C-108685', 4215752, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534885')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215752
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Bento do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Bento do Sul', 'SC', 'sao-bento-do-sul', 'V1-C-108684', 4215802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '25 de Julho', '25-de-julho', 'V1-D-552946'),
  (NULL::uuid, 'Alpino', 'alpino', 'V1-D-552950'),
  (NULL::uuid, 'Bela Aliança', 'bela-alianca', 'V1-D-552937'),
  (NULL::uuid, 'Boehmerwald', 'boehmerwald', 'V1-D-552942'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-552935'),
  (NULL::uuid, 'Centenário', 'centenario', 'V1-D-552936'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538076'),
  (NULL::uuid, 'Colonial', 'colonial', 'V1-D-552943'),
  (NULL::uuid, 'Cruzeiro', 'cruzeiro', 'V1-D-552940'),
  (NULL::uuid, 'Dona Francisca', 'dona-francisca', 'V1-D-552938'),
  (NULL::uuid, 'Industrial Sudoeste', 'industrial-sudoeste', 'V1-D-552945'),
  (NULL::uuid, 'Lençol', 'lencol', 'V1-D-552944'),
  (NULL::uuid, 'Mato Preto', 'mato-preto', 'V1-D-552939'),
  (NULL::uuid, 'Oxford', 'oxford', 'V1-D-539653'),
  (NULL::uuid, 'Parque Mariane', 'parque-mariane', 'V1-D-499304'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-552934'),
  (NULL::uuid, 'Rio Natal', 'rio-natal', 'V1-D-492568'),
  (NULL::uuid, 'Rio Negro', 'rio-negro', 'V1-D-552941'),
  (NULL::uuid, 'Rio Vermelho Estação', 'rio-vermelho-estacao', 'V1-D-552948'),
  (NULL::uuid, 'Rio Vermelho Povoado', 'rio-vermelho-povoado', 'V1-D-552949'),
  (NULL::uuid, 'Schramm', 'schramm', 'V1-D-552933'),
  (NULL::uuid, 'Serra Alta', 'serra-alta', 'V1-D-552947'),
  (NULL::uuid, 'Urca', 'urca', 'V1-D-498899'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-498900')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Bonifácio/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Bonifácio', 'SC', 'sao-bonifacio', 'V1-C-108686', 4215901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536206')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4215901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Carlos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Carlos', 'SC', 'sao-carlos', 'V1-C-108687', 4216008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536152')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Cristóvão do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Cristóvão do Sul', 'SC', 'sao-cristovao-do-sul', 'V1-C-108689', 4216057, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536153')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216057
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Domingos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Domingos', 'SC', 'sao-domingos', 'V1-C-108691', 4216107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536154')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Francisco do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Francisco do Sul', 'SC', 'sao-francisco-do-sul', 'V1-C-108692', 4216206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acarai', 'acarai', 'V1-D-499466'),
  (NULL::uuid, 'Balneário Enseada', 'balneario-enseada', 'V1-D-549380'),
  (NULL::uuid, 'Capri', 'capri', 'V1-D-499071'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538077'),
  (NULL::uuid, 'Enseada', 'enseada', 'V1-D-499465'),
  (NULL::uuid, 'Forte', 'forte', 'V1-D-549184'),
  (NULL::uuid, 'Iperoba', 'iperoba', 'V1-D-499464'),
  (NULL::uuid, 'Itaguaçú', 'itaguacu', 'V1-D-499463'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-499462'),
  (NULL::uuid, 'Majorca', 'majorca', 'V1-D-499093'),
  (NULL::uuid, 'Miranda', 'miranda', 'V1-D-492981'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-499459'),
  (NULL::uuid, 'Morro da Mina', 'morro-da-mina', 'V1-D-499461'),
  (NULL::uuid, 'Morro da Palha', 'morro-da-palha', 'V1-D-499460'),
  (NULL::uuid, 'Paulas', 'paulas', 'V1-D-499458'),
  (NULL::uuid, 'Praia Grande', 'praia-grande', 'V1-D-499741'),
  (NULL::uuid, 'Praia do Ervino', 'praia-do-ervino', 'V1-D-499146'),
  (NULL::uuid, 'Prainha', 'prainha', 'V1-D-499073'),
  (NULL::uuid, 'Reta', 'reta', 'V1-D-499457'),
  (NULL::uuid, 'Rocio Grande', 'rocio-grande', 'V1-D-499456'),
  (NULL::uuid, 'Rocio Pequeno', 'rocio-pequeno', 'V1-D-499455'),
  (NULL::uuid, 'Sandra Regina', 'sandra-regina', 'V1-D-499454'),
  (NULL::uuid, 'Tapera', 'tapera', 'V1-D-499453'),
  (NULL::uuid, 'Ubatuba', 'ubatuba', 'V1-D-544204'),
  (NULL::uuid, 'Vila da Glória', 'vila-da-gloria', 'V1-D-492980'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-499422')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Oeste', 'SC', 'sao-joao-do-oeste', 'V1-C-108696', 4216255, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534886'),
  (NULL::uuid, 'Distrito de Cristo Rei', 'distrito-de-cristo-rei', 'V1-D-554943')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216255
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João Batista/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João Batista', 'SC', 'sao-joao-batista', 'V1-C-108694', 4216305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536177'),
  (NULL::uuid, 'Fernandes', 'fernandes', 'V1-D-493469')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Itaperiú/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Itaperiú', 'SC', 'sao-joao-do-itaperiu', 'V1-C-108695', 4216354, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538105'),
  (NULL::uuid, 'Limoeiro', 'limoeiro', 'V1-D-493279'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-493278')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216354
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Sul', 'SC', 'sao-joao-do-sul', 'V1-C-108698', 4216404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536299')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Joaquim/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Joaquim', 'SC', 'sao-joaquim', 'V1-C-108699', 4216503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536219'),
  (NULL::uuid, 'Santa Izabel', 'santa-izabel', 'V1-D-549734'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-549733'),
  (NULL::uuid, 'São Sebastião do Arvoredo', 'sao-sebastiao-do-arvoredo', 'V1-D-549778')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José', 'SC', 'sao-jose', 'V1-C-108700', 4216602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areias', 'areias', 'V1-D-514142'),
  (NULL::uuid, 'Barreiros', 'barreiros', 'V1-D-514143'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-514144'),
  (NULL::uuid, 'Bosque das Mansões', 'bosque-das-mansoes', 'V1-D-545007'),
  (NULL::uuid, 'Campinas', 'campinas', 'V1-D-514145'),
  (NULL::uuid, 'Ceniro Martins', 'ceniro-martins', 'V1-D-495140'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514146'),
  (NULL::uuid, 'Colônia Santana', 'colonia-santana', 'V1-D-530594'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-548804'),
  (NULL::uuid, 'Estreito', 'estreito', 'V1-D-499500'),
  (NULL::uuid, 'Fazenda Santo Antônio', 'fazenda-santo-antonio', 'V1-D-514148'),
  (NULL::uuid, 'Flor de Nápolis', 'flor-de-napolis', 'V1-D-543128'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-499275'),
  (NULL::uuid, 'Forquilhas', 'forquilhas', 'V1-D-514149'),
  (NULL::uuid, 'Forquilhinha', 'forquilhinha', 'V1-D-543127'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-514150'),
  (NULL::uuid, 'Jardim Cidade de Florianópolis', 'jardim-cidade-de-florianopolis', 'V1-D-514147'),
  (NULL::uuid, 'Jardim Santiago', 'jardim-santiago', 'V1-D-548819'),
  (NULL::uuid, 'Jardim Zanelatto', 'jardim-zanelatto', 'V1-D-495228'),
  (NULL::uuid, 'Kobrasol', 'kobrasol', 'V1-D-514151'),
  (NULL::uuid, 'Lisboa', 'lisboa', 'V1-D-499089'),
  (NULL::uuid, 'Loteamento Dona Vanda', 'loteamento-dona-vanda', 'V1-D-495139'),
  (NULL::uuid, 'Loteamento San Marino', 'loteamento-san-marino', 'V1-D-493303'),
  (NULL::uuid, 'Loteamento Santa Felicidade', 'loteamento-santa-felicidade', 'V1-D-493302'),
  (NULL::uuid, 'Nossa Senhora do Rosário', 'nossa-senhora-do-rosario', 'V1-D-514153'),
  (NULL::uuid, 'Pedregal', 'pedregal', 'V1-D-548847'),
  (NULL::uuid, 'Picadas do Sul', 'picadas-do-sul', 'V1-D-514155'),
  (NULL::uuid, 'Ponta de Baixo', 'ponta-de-baixo', 'V1-D-514156'),
  (NULL::uuid, 'Potecas', 'potecas', 'V1-D-548809'),
  (NULL::uuid, 'Praia Comprida', 'praia-comprida', 'V1-D-514157'),
  (NULL::uuid, 'Real Parque', 'real-parque', 'V1-D-514158'),
  (NULL::uuid, 'Roçado', 'rocado', 'V1-D-514159'),
  (NULL::uuid, 'Santos Saraiva', 'santos-saraiva', 'V1-D-534326'),
  (NULL::uuid, 'Serraria', 'serraria', 'V1-D-514162'),
  (NULL::uuid, 'Sertão do Maruim', 'sertao-do-maruim', 'V1-D-530593'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-514152')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José do Cedro/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José do Cedro', 'SC', 'sao-jose-do-cedro', 'V1-C-108701', 4216701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-554225'),
  (NULL::uuid, 'Padre Reus', 'padre-reus', 'V1-D-536155')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José do Cerrito/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José do Cerrito', 'SC', 'sao-jose-do-cerrito', 'V1-C-108702', 4216800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536215'),
  (NULL::uuid, 'Estrada Geral', 'estrada-geral', 'V1-D-495299'),
  (NULL::uuid, 'Pinheiro Ralo', 'pinheiro-ralo', 'V1-D-495141')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Lourenço do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Lourenço do Oeste', 'SC', 'sao-lourenco-do-oeste', 'V1-C-108705', 4216909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536156')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4216909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Ludgero/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Ludgero', 'SC', 'sao-ludgero', 'V1-C-108706', 4217006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536233')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Martinho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Martinho', 'SC', 'sao-martinho', 'V1-C-108707', 4217105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536245')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Miguel da Boa Vista/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Miguel da Boa Vista', 'SC', 'sao-miguel-da-boa-vista', 'V1-C-108709', 4217154, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-548109')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217154
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Miguel do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Miguel do Oeste', 'SC', 'sao-miguel-do-oeste', 'V1-C-108708', 4217204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536157'),
  (NULL::uuid, 'Estrela', 'estrela', 'V1-D-492089'),
  (NULL::uuid, 'São Jorge', 'sao-jorge', 'V1-D-492088')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Pedro de Alcântara/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Pedro de Alcântara', 'SC', 'sao-pedro-de-alcantara', 'V1-C-108711', 4217253, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533471'),
  (NULL::uuid, 'Santa Teresa', 'santa-teresa', 'V1-D-543691')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217253
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Saudades/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Saudades', 'SC', 'saudades', 'V1-C-108717', 4217303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536158')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Schroeder/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Schroeder', 'SC', 'schroeder', 'V1-C-108718', 4217402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538078'),
  (NULL::uuid, 'Centro Norte', 'centro-norte', 'V1-D-491092'),
  (NULL::uuid, 'Duas Mamas', 'duas-mamas', 'V1-D-491091'),
  (NULL::uuid, 'Rio Hern', 'rio-hern', 'V1-D-491090'),
  (NULL::uuid, 'Schroeder I', 'schroeder-i', 'V1-D-490685'),
  (NULL::uuid, 'Schroeder III', 'schroeder-iii', 'V1-D-491089'),
  (NULL::uuid, 'Sossego', 'sossego', 'V1-D-556280'),
  (NULL::uuid, 'Tomazelli', 'tomazelli', 'V1-D-490864')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Seara/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Seara', 'SC', 'seara', 'V1-C-108719', 4217501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536159')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Serra Alta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Serra Alta', 'SC', 'serra-alta', 'V1-C-108721', 4217550, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536160')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217550
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Siderópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Siderópolis', 'SC', 'sideropolis', 'V1-C-108723', 4217600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536267'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-551235')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sombrio/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sombrio', 'SC', 'sombrio', 'V1-C-108724', 4217709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Esperança', 'boa-esperanca', 'V1-D-494026'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536285'),
  (NULL::uuid, 'Furnas', 'furnas', 'V1-D-494054'),
  (NULL::uuid, 'Guarita', 'guarita', 'V1-D-491748'),
  (NULL::uuid, 'Januária', 'januaria', 'V1-D-499222'),
  (NULL::uuid, 'Nova Brasília', 'nova-brasilia', 'V1-D-499658'),
  (NULL::uuid, 'Nova Guarita', 'nova-guarita', 'V1-D-494052'),
  (NULL::uuid, 'Parque das Avenidas', 'parque-das-avenidas', 'V1-D-494050'),
  (NULL::uuid, 'Raizeira', 'raizeira', 'V1-D-499626'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-494053'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-494051'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-499145'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-494049')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sul Brasil/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sul Brasil', 'SC', 'sul-brasil', 'V1-C-108726', 4217758, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534887')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217758
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taió/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taió', 'SC', 'taio', 'V1-C-108727', 4217808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-495503'),
  (NULL::uuid, 'Bracatinga', 'bracatinga', 'V1-D-495502'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-495471'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535330'),
  (NULL::uuid, 'Gramado', 'gramado', 'V1-D-494722'),
  (NULL::uuid, 'João Paulo II', 'joao-paulo-ii', 'V1-D-495138'),
  (NULL::uuid, 'Margem Direita', 'margem-direita', 'V1-D-495470'),
  (NULL::uuid, 'Padre Eduardo', 'padre-eduardo', 'V1-D-499392'),
  (NULL::uuid, 'Passo Manso', 'passo-manso', 'V1-D-499144'),
  (NULL::uuid, 'Ribeirão Pinheiro', 'ribeirao-pinheiro', 'V1-D-492567'),
  (NULL::uuid, 'Ribeirão do Salto', 'ribeirao-do-salto', 'V1-D-495469'),
  (NULL::uuid, 'Ribeirão dos Lobos', 'ribeirao-dos-lobos', 'V1-D-493159'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-499143'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-499389'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-499489'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-499364'),
  (NULL::uuid, 'Víctor Konder', 'victor-konder', 'V1-D-499325')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tangará/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tangará', 'SC', 'tangara', 'V1-C-108728', 4217907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536161')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tigrinhos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tigrinhos', 'SC', 'tigrinhos', 'V1-C-108732', 4217956, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534888')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4217956
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tijucas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tijucas', 'SC', 'tijucas', 'V1-C-108733', 4218004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536172'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-495468'),
  (NULL::uuid, 'Morretes', 'morretes', 'V1-D-495467'),
  (NULL::uuid, 'Nova Descoberta', 'nova-descoberta', 'V1-D-495466'),
  (NULL::uuid, 'Praça', 'praca', 'V1-D-495465'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-499142'),
  (NULL::uuid, 'Terra Nova', 'terra-nova', 'V1-D-490887'),
  (NULL::uuid, 'Timbé', 'timbe', 'V1-D-495464'),
  (NULL::uuid, 'Universitario', 'universitario', 'V1-D-499536'),
  (NULL::uuid, 'XV De Novembro', 'xv-de-novembro', 'V1-D-491862')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Timbé do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Timbé do Sul', 'SC', 'timbe-do-sul', 'V1-C-108734', 4218103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536297')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Timbó/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Timbó', 'SC', 'timbo', 'V1-C-108735', 4218202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535331'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-495463'),
  (NULL::uuid, 'Imigrantes', 'imigrantes', 'V1-D-495222'),
  (NULL::uuid, 'Pomeranos', 'pomeranos', 'V1-D-495462')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Timbó Grande/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Timbó Grande', 'SC', 'timbo-grande', 'V1-C-108736', 4218251, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536162')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218251
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Três Barras/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Três Barras', 'SC', 'tres-barras', 'V1-C-108737', 4218301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538079')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Treviso/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Treviso', 'SC', 'treviso', 'V1-C-108738', 4218350, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535426')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218350
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Treze de Maio/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Treze de Maio', 'SC', 'treze-de-maio', 'V1-C-108739', 4218400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536228')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Treze Tílias/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Treze Tílias', 'SC', 'treze-tilias', 'V1-C-108740', 4218509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536163')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Trombudo Central/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Trombudo Central', 'SC', 'trombudo-central', 'V1-C-108741', 4218608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bracatinga', 'bracatinga', 'V1-D-495461'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535332'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-491423'),
  (NULL::uuid, 'Liberdade', 'liberdade', 'V1-D-491422'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-495460')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tubarão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tubarão', 'SC', 'tubarao', 'V1-C-108742', 4218707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-514163'),
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-514164'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514165'),
  (NULL::uuid, 'Comasa', 'comasa', 'V1-D-514166'),
  (NULL::uuid, 'Congonhas', 'congonhas', 'V1-D-514167'),
  (NULL::uuid, 'Cruzeiro', 'cruzeiro', 'V1-D-553930'),
  (NULL::uuid, 'Dehon', 'dehon', 'V1-D-514168'),
  (NULL::uuid, 'Fábio Silva', 'fabio-silva', 'V1-D-514169'),
  (NULL::uuid, 'Guarda', 'guarda', 'V1-D-514170'),
  (NULL::uuid, 'Humaitá', 'humaita', 'V1-D-514171'),
  (NULL::uuid, 'Humaitá de Cima', 'humaita-de-cima', 'V1-D-514172'),
  (NULL::uuid, 'Kilômetro 60', 'kilometro-60', 'V1-D-530624'),
  (NULL::uuid, 'Madre', 'madre', 'V1-D-514173'),
  (NULL::uuid, 'Monte Castelo', 'monte-castelo', 'V1-D-514174'),
  (NULL::uuid, 'Morrotes', 'morrotes', 'V1-D-514175'),
  (NULL::uuid, 'Oficinas', 'oficinas', 'V1-D-514176'),
  (NULL::uuid, 'Passagem', 'passagem', 'V1-D-514177'),
  (NULL::uuid, 'Passo do Gado', 'passo-do-gado', 'V1-D-514178'),
  (NULL::uuid, 'Praia Redonda', 'praia-redonda', 'V1-D-544076'),
  (NULL::uuid, 'Recife', 'recife', 'V1-D-514179'),
  (NULL::uuid, 'Revoredo', 'revoredo', 'V1-D-514180'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-544077'),
  (NULL::uuid, 'Santo Antônio de Pádua', 'santo-antonio-de-padua', 'V1-D-514181'),
  (NULL::uuid, 'Sertão dos Correias', 'sertao-dos-correias', 'V1-D-514188'),
  (NULL::uuid, 'São Bernardo', 'sao-bernardo', 'V1-D-514182'),
  (NULL::uuid, 'São Clemente', 'sao-clemente', 'V1-D-514183'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-514184'),
  (NULL::uuid, 'São João (Margem Direita)', 'sao-joao-margem-direita', 'V1-D-514186'),
  (NULL::uuid, 'São João (Margem Esquerda)', 'sao-joao-margem-esquerda', 'V1-D-514185'),
  (NULL::uuid, 'São Martinho', 'sao-martinho', 'V1-D-514187'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-514189'),
  (NULL::uuid, 'Vila Moema', 'vila-moema', 'V1-D-514190')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tunápolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tunápolis', 'SC', 'tunapolis', 'V1-C-108743', 4218756, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536164')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218756
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Turvo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Turvo', 'SC', 'turvo', 'V1-C-108745', 4218806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536292')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- União do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'União do Oeste', 'SC', 'uniao-do-oeste', 'V1-C-108746', 4218855, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536165')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218855
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Urubici/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Urubici', 'SC', 'urubici', 'V1-C-108747', 4218905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536222')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Urupema/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Urupema', 'SC', 'urupema', 'V1-C-108749', 4218954, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536220')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4218954
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Urussanga/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Urussanga', 'SC', 'urussanga', 'V1-C-108750', 4219002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535428'),
  (NULL::uuid, 'Povoado Rio América', 'povoado-rio-america', 'V1-D-536263'),
  (NULL::uuid, 'Povoado de Santana', 'povoado-de-santana', 'V1-D-535429')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargeão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargeão', 'SC', 'vargeao', 'V1-C-108751', 4219101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536166')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargem/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargem', 'SC', 'vargem', 'V1-C-108752', 4219150, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534889')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219150
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargem Bonita/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargem Bonita', 'SC', 'vargem-bonita', 'V1-C-108753', 4219176, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campina da Alegria', 'campina-da-alegria', 'V1-D-555278'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534890')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219176
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vidal Ramos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vidal Ramos', 'SC', 'vidal-ramos', 'V1-C-108755', 4219200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536197'),
  (NULL::uuid, 'Interior', 'interior', 'V1-D-494445')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Videira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Videira', 'SC', 'videira', 'V1-C-108756', 4219309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Boa Vista', 'alto-boa-vista', 'V1-D-494327'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-499350'),
  (NULL::uuid, 'Amarante', 'amarante', 'V1-D-495459'),
  (NULL::uuid, 'Campo Experimental', 'campo-experimental', 'V1-D-495008'),
  (NULL::uuid, 'Carboni', 'carboni', 'V1-D-499375'),
  (NULL::uuid, 'Carelli', 'carelli', 'V1-D-494530'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536167'),
  (NULL::uuid, 'Cetrevi', 'cetrevi', 'V1-D-492705'),
  (NULL::uuid, 'Cibrazém', 'cibrazem', 'V1-D-498914'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-499647'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-499141'),
  (NULL::uuid, 'Dois Pinheiros', 'dois-pinheiros', 'V1-D-499363'),
  (NULL::uuid, 'Farroupilha', 'farroupilha', 'V1-D-499274'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-499303'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-498920'),
  (NULL::uuid, 'Linha São José', 'linha-sao-jose', 'V1-D-498913'),
  (NULL::uuid, 'Loteamento Vinhedo do Velho Antônio', 'loteamento-vinhedo-do-velho-antonio', 'V1-D-495458'),
  (NULL::uuid, 'Marafon', 'marafon', 'V1-D-499140'),
  (NULL::uuid, 'Martelli', 'martelli', 'V1-D-498917'),
  (NULL::uuid, 'Matriz', 'matriz', 'V1-D-499324'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-498918'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-499139'),
  (NULL::uuid, 'Panazzolo', 'panazzolo', 'V1-D-498919'),
  (NULL::uuid, 'Portal', 'portal', 'V1-D-493158'),
  (NULL::uuid, 'Quartel', 'quartel', 'V1-D-495457'),
  (NULL::uuid, 'Rio das Pedras', 'rio-das-pedras', 'V1-D-499221'),
  (NULL::uuid, 'Santa Gema', 'santa-gema', 'V1-D-499138'),
  (NULL::uuid, 'Santa Lúcia', 'santa-lucia', 'V1-D-494326'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-499660'),
  (NULL::uuid, 'Santos Dumont', 'santos-dumont', 'V1-D-499005'),
  (NULL::uuid, 'Sesi', 'sesi', 'V1-D-499273'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-498915'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-498912'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-499302'),
  (NULL::uuid, 'Vila De Carli', 'vila-de-carli', 'V1-D-498916')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vitor Meireles/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vitor Meireles', 'SC', 'vitor-meireles', 'V1-C-108761', 4219358, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535333'),
  (NULL::uuid, 'Serra da Abelha', 'serra-da-abelha', 'V1-D-494244')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219358
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Witmarsum/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Witmarsum', 'SC', 'witmarsum', 'V1-C-108762', 4219408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535334')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Xanxerê/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Xanxerê', 'SC', 'xanxere', 'V1-C-108763', 4219507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-495456'),
  (NULL::uuid, 'Bagatini', 'bagatini', 'V1-D-495455'),
  (NULL::uuid, 'Bairro dos Esportes', 'bairro-dos-esportes', 'V1-D-495454'),
  (NULL::uuid, 'Bortolon', 'bortolon', 'V1-D-495453'),
  (NULL::uuid, 'Castelo Branco', 'castelo-branco', 'V1-D-492087'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536168'),
  (NULL::uuid, 'Colatto', 'colatto', 'V1-D-495452'),
  (NULL::uuid, 'Jardim Tarumã', 'jardim-taruma', 'V1-D-491737'),
  (NULL::uuid, 'La Salle', 'la-salle', 'V1-D-492086'),
  (NULL::uuid, 'Nossa Senhora Fátima', 'nossa-senhora-fatima', 'V1-D-492085'),
  (NULL::uuid, 'Santo Dias', 'santo-dias', 'V1-D-495451'),
  (NULL::uuid, 'Sufiatti', 'sufiatti', 'V1-D-495450'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-495449')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Xavantina/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Xavantina', 'SC', 'xavantina', 'V1-C-108764', 4219606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536169')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Xaxim/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Xaxim', 'SC', 'xaxim', 'V1-C-108765', 4219705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536170'),
  (NULL::uuid, 'Doutor Ari Lunardi', 'doutor-ari-lunardi', 'V1-D-493157'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-492918')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Zortéa/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Zortéa', 'SC', 'zortea', 'V1-C-108766', 4219853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534891'),
  (NULL::uuid, 'Imigrantes', 'imigrantes', 'V1-D-552810')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4219853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Rincão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Rincão', 'SC', 'balneario-rincao', 'V1-C-112844', 4220000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-1559783')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4220000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Adamantina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Adamantina', 'SP', 'adamantina', 'V1-C-108853', 3500105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530734')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Adolfo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Adolfo', 'SP', 'adolfo', 'V1-C-108854', 3500204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535900')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aguaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aguaí', 'SP', 'aguai', 'V1-C-108857', 3500303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535680')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas da Prata/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas da Prata', 'SP', 'aguas-da-prata', 'V1-C-108858', 3500402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cascata', 'cascata', 'V1-D-537897'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534173'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-492335')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas de Lindóia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas de Lindóia', 'SP', 'aguas-de-lindoia', 'V1-C-108859', 3500501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Assunção', 'assuncao', 'V1-D-493832'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535556'),
  (NULL::uuid, 'Jardim Alpino', 'jardim-alpino', 'V1-D-492055'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-491502'),
  (NULL::uuid, 'Jardim Meridien', 'jardim-meridien', 'V1-D-491158'),
  (NULL::uuid, 'Jardim Mirante', 'jardim-mirante', 'V1-D-493050'),
  (NULL::uuid, 'Jardim Nova Lindóia', 'jardim-nova-lindoia', 'V1-D-491760'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-491478'),
  (NULL::uuid, 'Nova Lindóia Residence', 'nova-lindoia-residence', 'V1-D-493620'),
  (NULL::uuid, 'Pimentéis', 'pimenteis', 'V1-D-537843')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas de Santa Bárbara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas de Santa Bárbara', 'SP', 'aguas-de-santa-barbara', 'V1-C-108860', 3500550, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Altos do Vale', 'altos-do-vale', 'V1-D-1559724'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535624'),
  (NULL::uuid, 'Irineu Malícia', 'irineu-malicia', 'V1-D-1559729'),
  (NULL::uuid, 'Jardim de Adônis', 'jardim-de-adonis', 'V1-D-1559727'),
  (NULL::uuid, 'Melhado', 'melhado', 'V1-D-1559719'),
  (NULL::uuid, 'Mirante do Vale', 'mirante-do-vale', 'V1-D-1559721'),
  (NULL::uuid, 'Thermas de Santa Barbara', 'thermas-de-santa-barbara', 'V1-D-1559716'),
  (NULL::uuid, 'Vila Cantizani', 'vila-cantizani', 'V1-D-1559722')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500550
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas de São Pedro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas de São Pedro', 'SP', 'aguas-de-sao-pedro', 'V1-C-108861', 3500600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535634'),
  (NULL::uuid, 'Chácara Camargo', 'chacara-camargo', 'V1-D-490656'),
  (NULL::uuid, 'Jardim Porangaba', 'jardim-porangaba', 'V1-D-493292'),
  (NULL::uuid, 'Loteamento Águas Claras', 'loteamento-aguas-claras', 'V1-D-490655'),
  (NULL::uuid, 'Vertentes Águas', 'vertentes-aguas', 'V1-D-491869')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Agudos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Agudos', 'SP', 'agudos', 'V1-C-108862', 3500709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535576')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alambari/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alambari', 'SP', 'alambari', 'V1-C-108865', 3500758, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534331'),
  (NULL::uuid, 'Cerrado', 'cerrado', 'V1-D-491756'),
  (NULL::uuid, 'Condomínio Pinheiros do Lago', 'condominio-pinheiros-do-lago', 'V1-D-493843')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500758
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alfredo Marcondes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alfredo Marcondes', 'SP', 'alfredo-marcondes', 'V1-C-108870', 3500808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535859')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Altair/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Altair', 'SP', 'altair', 'V1-C-108871', 3500907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535901')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3500907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Altinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Altinópolis', 'SP', 'altinopolis', 'V1-C-108872', 3501004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537494')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alto Alegre/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alto Alegre', 'SP', 'alto-alegre', 'V1-C-108873', 3501103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535640')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alumínio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alumínio', 'SP', 'aluminio', 'V1-C-108875', 3501152, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Carafá', 'carafa', 'V1-D-493058'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496488'),
  (NULL::uuid, 'Jardim Pedágio', 'jardim-pedagio', 'V1-D-490626'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-490766'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-553671'),
  (NULL::uuid, 'Vila Alpha', 'vila-alpha', 'V1-D-493581'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-535602')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501152
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Álvares Florence/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Álvares Florence', 'SP', 'alvares-florence', 'V1-C-108876', 3501202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535902')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Álvares Machado/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Álvares Machado', 'SP', 'alvares-machado', 'V1-C-108877', 3501301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535798'),
  (NULL::uuid, 'Parque dos Pinheiros', 'parque-dos-pinheiros', 'V1-D-549125')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Álvaro de Carvalho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Álvaro de Carvalho', 'SP', 'alvaro-de-carvalho', 'V1-C-108878', 3501400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535641')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alvinlândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alvinlândia', 'SP', 'alvinlandia', 'V1-C-108879', 3501509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535642')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Americana/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Americana', 'SP', 'americana', 'V1-C-108883', 3501608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Antônio Zanaga', 'antonio-zanaga', 'V1-D-514230'),
  (NULL::uuid, 'Antônio Zanaga I', 'antonio-zanaga-i', 'V1-D-514231'),
  (NULL::uuid, 'Antônio Zanaga II', 'antonio-zanaga-ii', 'V1-D-514232'),
  (NULL::uuid, 'Bairro da Lagoa', 'bairro-da-lagoa', 'V1-D-533618'),
  (NULL::uuid, 'Balneário Riviera', 'balneario-riviera', 'V1-D-514233'),
  (NULL::uuid, 'Balneário Salto Grande', 'balneario-salto-grande', 'V1-D-514234'),
  (NULL::uuid, 'Barra do Cisne', 'barra-do-cisne', 'V1-D-491080'),
  (NULL::uuid, 'Barroca', 'barroca', 'V1-D-491297'),
  (NULL::uuid, 'Bom Recreio', 'bom-recreio', 'V1-D-514236'),
  (NULL::uuid, 'Bosque da Saúde', 'bosque-da-saude', 'V1-D-514237'),
  (NULL::uuid, 'Bosque dos Ipês', 'bosque-dos-ipes', 'V1-D-514238'),
  (NULL::uuid, 'Brieds', 'brieds', 'V1-D-514239'),
  (NULL::uuid, 'Campo Limpo', 'campo-limpo', 'V1-D-514240'),
  (NULL::uuid, 'Campo Verde', 'campo-verde', 'V1-D-514241'),
  (NULL::uuid, 'Carioba', 'carioba', 'V1-D-514242'),
  (NULL::uuid, 'Cariobinha', 'cariobinha', 'V1-D-514243'),
  (NULL::uuid, 'Catharina Zanaga', 'catharina-zanaga', 'V1-D-514244'),
  (NULL::uuid, 'Cechino', 'cechino', 'V1-D-514245'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514246'),
  (NULL::uuid, 'Chácara Altos da Represa', 'chacara-altos-da-represa', 'V1-D-491083'),
  (NULL::uuid, 'Chácara Letônia', 'chacara-letonia', 'V1-D-514247'),
  (NULL::uuid, 'Chácara Lucília', 'chacara-lucilia', 'V1-D-514248'),
  (NULL::uuid, 'Chácara Machadinho I', 'chacara-machadinho-i', 'V1-D-514249'),
  (NULL::uuid, 'Chácara Machadinho II', 'chacara-machadinho-ii', 'V1-D-534895'),
  (NULL::uuid, 'Chácara Machado', 'chacara-machado', 'V1-D-514250'),
  (NULL::uuid, 'Chácara Mantovani', 'chacara-mantovani', 'V1-D-514251'),
  (NULL::uuid, 'Chácara Rodrigues', 'chacara-rodrigues', 'V1-D-514252'),
  (NULL::uuid, 'Cidade Jardim I', 'cidade-jardim-i', 'V1-D-514253'),
  (NULL::uuid, 'Cidade Jardim II', 'cidade-jardim-ii', 'V1-D-534894'),
  (NULL::uuid, 'Condomínio Terras do Imperador', 'condominio-terras-do-imperador', 'V1-D-492870'),
  (NULL::uuid, 'Conserva', 'conserva', 'V1-D-514254'),
  (NULL::uuid, 'Fazenda Santa Lúcia', 'fazenda-santa-lucia', 'V1-D-514255'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-514256'),
  (NULL::uuid, 'Iate Clube de Americana', 'iate-clube-de-americana', 'V1-D-514257'),
  (NULL::uuid, 'Iate Clube de Campinas', 'iate-clube-de-campinas', 'V1-D-514258'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-514259'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-514260'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-514261'),
  (NULL::uuid, 'Jardim América II', 'jardim-america-ii', 'V1-D-534928'),
  (NULL::uuid, 'Jardim Bazanelli', 'jardim-bazanelli', 'V1-D-514262'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-514263'),
  (NULL::uuid, 'Jardim Bertoni', 'jardim-bertoni', 'V1-D-550160'),
  (NULL::uuid, 'Jardim Boer I', 'jardim-boer-i', 'V1-D-549276'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-514264'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-514265'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-514266'),
  (NULL::uuid, 'Jardim Colina', 'jardim-colina', 'V1-D-514267'),
  (NULL::uuid, 'Jardim Dona Judith', 'jardim-dona-judith', 'V1-D-550092'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-555841'),
  (NULL::uuid, 'Jardim Girassol', 'jardim-girassol', 'V1-D-514271'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-514272'),
  (NULL::uuid, 'Jardim Governador Mário Covas II', 'jardim-governador-mario-covas-ii', 'V1-D-545886'),
  (NULL::uuid, 'Jardim Governador Mário Covas III', 'jardim-governador-mario-covas-iii', 'V1-D-545887'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-514273'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-514274'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-545876'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-514275'),
  (NULL::uuid, 'Jardim Jacyra', 'jardim-jacyra', 'V1-D-514276'),
  (NULL::uuid, 'Jardim Lizandra', 'jardim-lizandra', 'V1-D-514277'),
  (NULL::uuid, 'Jardim Luciane', 'jardim-luciane', 'V1-D-514278'),
  (NULL::uuid, 'Jardim Marcia Cristina', 'jardim-marcia-cristina', 'V1-D-514279'),
  (NULL::uuid, 'Jardim Mirandola', 'jardim-mirandola', 'V1-D-533617'),
  (NULL::uuid, 'Jardim Miriam', 'jardim-miriam', 'V1-D-514280'),
  (NULL::uuid, 'Jardim Nielsen Ville', 'jardim-nielsen-ville', 'V1-D-533594'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-514281'),
  (NULL::uuid, 'Jardim Nossa Senhora do Carmo', 'jardim-nossa-senhora-do-carmo', 'V1-D-514282'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-550117'),
  (NULL::uuid, 'Jardim Novo Paraíso', 'jardim-novo-paraiso', 'V1-D-549442'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-514283'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-514284'),
  (NULL::uuid, 'Jardim Paz', 'jardim-paz', 'V1-D-514268'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-514285'),
  (NULL::uuid, 'Jardim Portal da Colina', 'jardim-portal-da-colina', 'V1-D-491024'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-514286'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-514287'),
  (NULL::uuid, 'Jardim Recanto', 'jardim-recanto', 'V1-D-491078'),
  (NULL::uuid, 'Jardim Residencial Dona Rosa', 'jardim-residencial-dona-rosa', 'V1-D-555016'),
  (NULL::uuid, 'Jardim Santa Eliza', 'jardim-santa-eliza', 'V1-D-514288'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-514289'),
  (NULL::uuid, 'Jardim Santarosa', 'jardim-santarosa', 'V1-D-514290'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-514291'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-514292'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-514293'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-514294'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-493006'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-514295'),
  (NULL::uuid, 'Jardim São Vito', 'jardim-sao-vito', 'V1-D-514296'),
  (NULL::uuid, 'Jardim Terramérica I', 'jardim-terramerica-i', 'V1-D-554687'),
  (NULL::uuid, 'Jardim Terramérica II', 'jardim-terramerica-ii', 'V1-D-554688'),
  (NULL::uuid, 'Jardim Terramérica III', 'jardim-terramerica-iii', 'V1-D-554689'),
  (NULL::uuid, 'Jardim Thelja', 'jardim-thelja', 'V1-D-514297'),
  (NULL::uuid, 'Jardim Trípoli', 'jardim-tripoli', 'V1-D-553809'),
  (NULL::uuid, 'Jardim Werner Plaas', 'jardim-werner-plaas', 'V1-D-514298'),
  (NULL::uuid, 'Jardim Werner Plaas VII', 'jardim-werner-plaas-vii', 'V1-D-554448'),
  (NULL::uuid, 'Jardim da Balsa I', 'jardim-da-balsa-i', 'V1-D-550266'),
  (NULL::uuid, 'Jardim da Balsa II', 'jardim-da-balsa-ii', 'V1-D-550267'),
  (NULL::uuid, 'Jardim da Mata', 'jardim-da-mata', 'V1-D-550105'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-533596'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-553563'),
  (NULL::uuid, 'Jardim dos Ipês Amarelos', 'jardim-dos-ipes-amarelos', 'V1-D-491079'),
  (NULL::uuid, 'Jardim dos Lírios', 'jardim-dos-lirios', 'V1-D-533595'),
  (NULL::uuid, 'Loteamento Industrial Machadinho', 'loteamento-industrial-machadinho', 'V1-D-534896'),
  (NULL::uuid, 'Loteamento Industrial Nossa Senhora de Fátima', 'loteamento-industrial-nossa-senhora-de-fatima', 'V1-D-514299'),
  (NULL::uuid, 'Loteamento Industrial Prefeito Abdo Najar I', 'loteamento-industrial-prefeito-abdo-najar-i', 'V1-D-491081'),
  (NULL::uuid, 'Loteamento Industrial Salto Grande I', 'loteamento-industrial-salto-grande-i', 'V1-D-514301'),
  (NULL::uuid, 'Loteamento Jardim Progresso', 'loteamento-jardim-progresso', 'V1-D-550125'),
  (NULL::uuid, 'Loteamento Residencial Industrial João Santarosa', 'loteamento-residencial-industrial-joao-santarosa', 'V1-D-514303'),
  (NULL::uuid, 'Loteamento Residencial Jardim Esperança', 'loteamento-residencial-jardim-esperanca', 'V1-D-555812'),
  (NULL::uuid, 'Loteamento Residencial Jardim Jacyra', 'loteamento-residencial-jardim-jacyra', 'V1-D-553016'),
  (NULL::uuid, 'Maria Crivellone Abrão', 'maria-crivellone-abrao', 'V1-D-514304'),
  (NULL::uuid, 'Monte Carlo', 'monte-carlo', 'V1-D-514305'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-514306'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-514307'),
  (NULL::uuid, 'Nova Americana', 'nova-americana', 'V1-D-514308'),
  (NULL::uuid, 'Paraíso', 'paraiso', 'V1-D-514309'),
  (NULL::uuid, 'Parque Dom Pedro II', 'parque-dom-pedro-ii', 'V1-D-514312'),
  (NULL::uuid, 'Parque Gramado', 'parque-gramado', 'V1-D-514313'),
  (NULL::uuid, 'Parque Liberdade', 'parque-liberdade', 'V1-D-514310'),
  (NULL::uuid, 'Parque Mangueira', 'parque-mangueira', 'V1-D-514314'),
  (NULL::uuid, 'Parque Nova Carioba', 'parque-nova-carioba', 'V1-D-549131'),
  (NULL::uuid, 'Parque Novo Mundo', 'parque-novo-mundo', 'V1-D-514315'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-514316'),
  (NULL::uuid, 'Parque Residencial Jaguari', 'parque-residencial-jaguari', 'V1-D-514317'),
  (NULL::uuid, 'Parque Residencial Nardini', 'parque-residencial-nardini', 'V1-D-514318'),
  (NULL::uuid, 'Parque Residencial Tancredi', 'parque-residencial-tancredi', 'V1-D-514319'),
  (NULL::uuid, 'Parque São Jerônimo', 'parque-sao-jeronimo', 'V1-D-514320'),
  (NULL::uuid, 'Parque Universitário', 'parque-universitario', 'V1-D-551539'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-514311'),
  (NULL::uuid, 'Portal dos Nobres', 'portal-dos-nobres', 'V1-D-514321'),
  (NULL::uuid, 'Praia Azul', 'praia-azul', 'V1-D-493001'),
  (NULL::uuid, 'Praia dos Namorados', 'praia-dos-namorados', 'V1-D-514322'),
  (NULL::uuid, 'Recanto Azul', 'recanto-azul', 'V1-D-514324'),
  (NULL::uuid, 'Recanto Jatobá', 'recanto-jatoba', 'V1-D-514325'),
  (NULL::uuid, 'Recanto Vista Alegre', 'recanto-vista-alegre', 'V1-D-514326'),
  (NULL::uuid, 'Remanso Azul', 'remanso-azul', 'V1-D-514327'),
  (NULL::uuid, 'Residencial Boa Vista', 'residencial-boa-vista', 'V1-D-514328'),
  (NULL::uuid, 'Residencial Horto Florestal Jacyra I', 'residencial-horto-florestal-jacyra-i', 'V1-D-549711'),
  (NULL::uuid, 'Residencial Praia dos Namorados', 'residencial-praia-dos-namorados', 'V1-D-514330'),
  (NULL::uuid, 'Residencial Santa Paula', 'residencial-santa-paula', 'V1-D-514331'),
  (NULL::uuid, 'Residencial Vale das Nogueiras', 'residencial-vale-das-nogueiras', 'V1-D-514332'),
  (NULL::uuid, 'Riviera Tamborlim', 'riviera-tamborlim', 'V1-D-514333'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-514334'),
  (NULL::uuid, 'Santa Sofia', 'santa-sofia', 'V1-D-514335'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-514336'),
  (NULL::uuid, 'São Benedito', 'sao-benedito', 'V1-D-514337'),
  (NULL::uuid, 'São Jerônimo', 'sao-jeronimo', 'V1-D-514338'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-514339'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-514340'),
  (NULL::uuid, 'São Manoel', 'sao-manoel', 'V1-D-514341'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-514342'),
  (NULL::uuid, 'Vale das Paineiras', 'vale-das-paineiras', 'V1-D-514344'),
  (NULL::uuid, 'Vila Amorim', 'vila-amorim', 'V1-D-514345'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-514346'),
  (NULL::uuid, 'Vila Belvedere', 'vila-belvedere', 'V1-D-514347'),
  (NULL::uuid, 'Vila Bertini', 'vila-bertini', 'V1-D-514348'),
  (NULL::uuid, 'Vila Biasi', 'vila-biasi', 'V1-D-514349'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-491082'),
  (NULL::uuid, 'Vila Conquista', 'vila-conquista', 'V1-D-550425'),
  (NULL::uuid, 'Vila Cordenonsi', 'vila-cordenonsi', 'V1-D-514350'),
  (NULL::uuid, 'Vila Dainese', 'vila-dainese', 'V1-D-514351'),
  (NULL::uuid, 'Vila Frezzarin', 'vila-frezzarin', 'V1-D-514352'),
  (NULL::uuid, 'Vila Galo', 'vila-galo', 'V1-D-514353'),
  (NULL::uuid, 'Vila Israel', 'vila-israel', 'V1-D-514354'),
  (NULL::uuid, 'Vila Jones', 'vila-jones', 'V1-D-514355'),
  (NULL::uuid, 'Vila Louricilda', 'vila-louricilda', 'V1-D-514356'),
  (NULL::uuid, 'Vila Margarida', 'vila-margarida', 'V1-D-514357'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-514358'),
  (NULL::uuid, 'Vila Massucheto', 'vila-massucheto', 'V1-D-514359'),
  (NULL::uuid, 'Vila Mathiesen', 'vila-mathiesen', 'V1-D-514360'),
  (NULL::uuid, 'Vila Medon', 'vila-medon', 'V1-D-514361'),
  (NULL::uuid, 'Vila Molon', 'vila-molon', 'V1-D-514362'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-533616'),
  (NULL::uuid, 'Vila Omar', 'vila-omar', 'V1-D-514363'),
  (NULL::uuid, 'Vila Pavan', 'vila-pavan', 'V1-D-514364'),
  (NULL::uuid, 'Vila Pântano', 'vila-pantano', 'V1-D-491077'),
  (NULL::uuid, 'Vila Rasmussen', 'vila-rasmussen', 'V1-D-514365'),
  (NULL::uuid, 'Vila Rehder', 'vila-rehder', 'V1-D-514366'),
  (NULL::uuid, 'Vila Rio Branco', 'vila-rio-branco', 'V1-D-514367'),
  (NULL::uuid, 'Vila Santa Catarina', 'vila-santa-catarina', 'V1-D-514368'),
  (NULL::uuid, 'Vila Santa Inês', 'vila-santa-ines', 'V1-D-514369'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-514370'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-514371'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-550894'),
  (NULL::uuid, 'Werner Plaas', 'werner-plaas', 'V1-D-514372')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Américo Brasiliense/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Américo Brasiliense', 'SP', 'americo-brasiliense', 'V1-C-108884', 3501707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496485'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-537495')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Américo de Campos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Américo de Campos', 'SP', 'americo-de-campos', 'V1-C-108885', 3501806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535709')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Amparo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Amparo', 'SP', 'amparo', 'V1-C-108886', 3501905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arruda', 'arruda', 'V1-D-514373'),
  (NULL::uuid, 'Brumado', 'brumado', 'V1-D-514374'),
  (NULL::uuid, 'Castelo', 'castelo', 'V1-D-514375'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514376'),
  (NULL::uuid, 'Centro (Arcadas)', 'centro-arcadas', 'V1-D-514377'),
  (NULL::uuid, 'Centro (Três Pontes)', 'centro-tres-pontes', 'V1-D-514378'),
  (NULL::uuid, 'Chácara Abdalla', 'chacara-abdalla', 'V1-D-514379'),
  (NULL::uuid, 'Chácara Ancona (Arcadas)', 'chacara-ancona-arcadas', 'V1-D-514380'),
  (NULL::uuid, 'Chácara Bocaina', 'chacara-bocaina', 'V1-D-514381'),
  (NULL::uuid, 'Chácara Brumado', 'chacara-brumado', 'V1-D-514382'),
  (NULL::uuid, 'Chácara Flor da Porcelana (Arcadas)', 'chacara-flor-da-porcelana-arcadas', 'V1-D-514383'),
  (NULL::uuid, 'Chácara São Francisco', 'chacara-sao-francisco', 'V1-D-514384'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-514385'),
  (NULL::uuid, 'Chácara Vitória', 'chacara-vitoria', 'V1-D-514386'),
  (NULL::uuid, 'Chácara das Águas (Três Pontes)', 'chacara-das-aguas-tres-pontes', 'V1-D-530618'),
  (NULL::uuid, 'Conjunto Habitacional Alberto Marques', 'conjunto-habitacional-alberto-marques', 'V1-D-514387'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Attílio Mazzini (Arcadas)', 'conjunto-habitacional-doutor-attilio-mazzini-arcadas', 'V1-D-548685'),
  (NULL::uuid, 'Conjunto Habitacional Vereador Hermínio Gerbi', 'conjunto-habitacional-vereador-herminio-gerbi', 'V1-D-514388'),
  (NULL::uuid, 'Dos Almeidas', 'dos-almeidas', 'V1-D-493535'),
  (NULL::uuid, 'Dos Rosas', 'dos-rosas', 'V1-D-492111'),
  (NULL::uuid, 'Eucalíptos', 'eucaliptos', 'V1-D-530852'),
  (NULL::uuid, 'Fazenda São José (Arcadas)', 'fazenda-sao-jose-arcadas', 'V1-D-514390'),
  (NULL::uuid, 'Fazenda Tamburi', 'fazenda-tamburi', 'V1-D-514391'),
  (NULL::uuid, 'Fazenda do Túnel (Arcadas)', 'fazenda-do-tunel-arcadas', 'V1-D-514389'),
  (NULL::uuid, 'Figueira', 'figueira', 'V1-D-548684'),
  (NULL::uuid, 'Jardim Adélia', 'jardim-adelia', 'V1-D-514392'),
  (NULL::uuid, 'Jardim Alberto', 'jardim-alberto', 'V1-D-514393'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-514394'),
  (NULL::uuid, 'Jardim Andréia', 'jardim-andreia', 'V1-D-514395'),
  (NULL::uuid, 'Jardim Bandeirantes (Arcadas)', 'jardim-bandeirantes-arcadas', 'V1-D-514396'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-514397'),
  (NULL::uuid, 'Jardim Bela Vista (Arcadas)', 'jardim-bela-vista-arcadas', 'V1-D-548686'),
  (NULL::uuid, 'Jardim Bianca', 'jardim-bianca', 'V1-D-514398'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-514399'),
  (NULL::uuid, 'Jardim Cachoeira', 'jardim-cachoeira', 'V1-D-514400'),
  (NULL::uuid, 'Jardim Camandocaia', 'jardim-camandocaia', 'V1-D-514401'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-553041'),
  (NULL::uuid, 'Jardim Figueira', 'jardim-figueira', 'V1-D-514404'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-514405'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-514406'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-514407'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-514408'),
  (NULL::uuid, 'Jardim Moreirinha', 'jardim-moreirinha', 'V1-D-514409'),
  (NULL::uuid, 'Jardim Nova Era', 'jardim-nova-era', 'V1-D-514411'),
  (NULL::uuid, 'Jardim Novo Amparo', 'jardim-novo-amparo', 'V1-D-514412'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-514414'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-514415'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-514416'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-514417'),
  (NULL::uuid, 'Jardim Santa Júlia', 'jardim-santa-julia', 'V1-D-514418'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-514419'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-514420'),
  (NULL::uuid, 'Jardim Seabra', 'jardim-seabra', 'V1-D-514427'),
  (NULL::uuid, 'Jardim Serra das Estâncias', 'jardim-serra-das-estancias', 'V1-D-514428'),
  (NULL::uuid, 'Jardim Silmara', 'jardim-silmara', 'V1-D-514429'),
  (NULL::uuid, 'Jardim Silvana', 'jardim-silvana', 'V1-D-514430'),
  (NULL::uuid, 'Jardim Silvestre I', 'jardim-silvestre-i', 'V1-D-514431'),
  (NULL::uuid, 'Jardim Silvestre II', 'jardim-silvestre-ii', 'V1-D-514432'),
  (NULL::uuid, 'Jardim Silvestre IV', 'jardim-silvestre-iv', 'V1-D-530621'),
  (NULL::uuid, 'Jardim São Dimas', 'jardim-sao-dimas', 'V1-D-514421'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-514422'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-514423'),
  (NULL::uuid, 'Jardim São Lourenço', 'jardim-sao-lourenco', 'V1-D-514424'),
  (NULL::uuid, 'Jardim São Roberto', 'jardim-sao-roberto', 'V1-D-514425'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-530853'),
  (NULL::uuid, 'Jardim São Sebastião (Arcadas)', 'jardim-sao-sebastiao-arcadas', 'V1-D-514426'),
  (NULL::uuid, 'Jardim Vila Rica', 'jardim-vila-rica', 'V1-D-514433'),
  (NULL::uuid, 'Jardim Vista Alegre (Arcadas)', 'jardim-vista-alegre-arcadas', 'V1-D-514434'),
  (NULL::uuid, 'Jardim das Aves', 'jardim-das-aves', 'V1-D-514402'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-514403'),
  (NULL::uuid, 'Loteamento Alto da Serra', 'loteamento-alto-da-serra', 'V1-D-514435'),
  (NULL::uuid, 'Loteamento Estância Netinho', 'loteamento-estancia-netinho', 'V1-D-514436'),
  (NULL::uuid, 'Loteamento Marson', 'loteamento-marson', 'V1-D-514438'),
  (NULL::uuid, 'Loteamento Nardini', 'loteamento-nardini', 'V1-D-514437'),
  (NULL::uuid, 'Loteamento Panorama Tropical', 'loteamento-panorama-tropical', 'V1-D-514413'),
  (NULL::uuid, 'Parque Cecap', 'parque-cecap', 'V1-D-514439'),
  (NULL::uuid, 'Parque Dona Virgínia', 'parque-dona-virginia', 'V1-D-514441'),
  (NULL::uuid, 'Parque Flamboyant', 'parque-flamboyant', 'V1-D-514442'),
  (NULL::uuid, 'Parque Modelo', 'parque-modelo', 'V1-D-530619'),
  (NULL::uuid, 'Parque Rodrigues', 'parque-rodrigues', 'V1-D-514443'),
  (NULL::uuid, 'Parque do Sol', 'parque-do-sol', 'V1-D-514440'),
  (NULL::uuid, 'Planalto da Serra', 'planalto-da-serra', 'V1-D-514444'),
  (NULL::uuid, 'Recanto Haydee', 'recanto-haydee', 'V1-D-514446'),
  (NULL::uuid, 'Recanto do Lago', 'recanto-do-lago', 'V1-D-514445'),
  (NULL::uuid, 'Residencial Paulistano', 'residencial-paulistano', 'V1-D-530851'),
  (NULL::uuid, 'Residencial Santa Maria Amparo', 'residencial-santa-maria-amparo', 'V1-D-530854'),
  (NULL::uuid, 'Residencial Villaggio di Fiori', 'residencial-villaggio-di-fiori', 'V1-D-554106'),
  (NULL::uuid, 'Retiro Luiz Cenati', 'retiro-luiz-cenati', 'V1-D-514447'),
  (NULL::uuid, 'Ribeirão', 'ribeirao', 'V1-D-514448'),
  (NULL::uuid, 'Silvestre', 'silvestre', 'V1-D-514450'),
  (NULL::uuid, 'São Judas', 'sao-judas', 'V1-D-514449'),
  (NULL::uuid, 'São Roque (Três Pontes)', 'sao-roque-tres-pontes', 'V1-D-554521'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-530620'),
  (NULL::uuid, 'Velhobol', 'velhobol', 'V1-D-514451'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-514452'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494341')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3501905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Analândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Analândia', 'SP', 'analandia', 'V1-C-108888', 3502002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535635'),
  (NULL::uuid, 'Nova Analandia', 'nova-analandia', 'V1-D-493619')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Andradina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Andradina', 'SP', 'andradina', 'V1-C-108891', 3502101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro São Francisco', 'bairro-sao-francisco', 'V1-D-553424'),
  (NULL::uuid, 'Benfica', 'benfica', 'V1-D-514453'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514454'),
  (NULL::uuid, 'Conjunto Habitacional Antônio Ricardo Pegoraro', 'conjunto-habitacional-antonio-ricardo-pegoraro', 'V1-D-529954'),
  (NULL::uuid, 'Conjunto Habitacional Antônio Silvio da Cunha Bueno', 'conjunto-habitacional-antonio-silvio-da-cunha-bueno', 'V1-D-514458'),
  (NULL::uuid, 'Conjunto Habitacional Belmiro Brunello', 'conjunto-habitacional-belmiro-brunello', 'V1-D-514459'),
  (NULL::uuid, 'Conjunto Habitacional Bonfiglio Barbarotto', 'conjunto-habitacional-bonfiglio-barbarotto', 'V1-D-514460'),
  (NULL::uuid, 'Conjunto Habitacional Lourival Rabelo dos Santos', 'conjunto-habitacional-lourival-rabelo-dos-santos', 'V1-D-514461'),
  (NULL::uuid, 'Conjunto Habitacional Provido Bernardoni', 'conjunto-habitacional-provido-bernardoni', 'V1-D-514462'),
  (NULL::uuid, 'Conjunto Habitacional Álvaro Gasparelli I', 'conjunto-habitacional-alvaro-gasparelli-i', 'V1-D-514455'),
  (NULL::uuid, 'Conjunto Habitacional Álvaro Gasparelli II', 'conjunto-habitacional-alvaro-gasparelli-ii', 'V1-D-514456'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-514463'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-514464'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-543487'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-514465'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-514467'),
  (NULL::uuid, 'Jardim Pedrina', 'jardim-pedrina', 'V1-D-514468'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-514469'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-514470'),
  (NULL::uuid, 'Jardim das Tulipas', 'jardim-das-tulipas', 'V1-D-554559'),
  (NULL::uuid, 'Jardim das Águas', 'jardim-das-aguas', 'V1-D-514466'),
  (NULL::uuid, 'Loteamento Residencial Morada do Sol', 'loteamento-residencial-morada-do-sol', 'V1-D-554860'),
  (NULL::uuid, 'Loteamento Residencial Nova Esperança', 'loteamento-residencial-nova-esperanca', 'V1-D-554874'),
  (NULL::uuid, 'Parque Morumbi', 'parque-morumbi', 'V1-D-514471'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-514472'),
  (NULL::uuid, 'Parque São Gabriel', 'parque-sao-gabriel', 'V1-D-514473'),
  (NULL::uuid, 'Parque Urubupungá', 'parque-urubupunga', 'V1-D-514474'),
  (NULL::uuid, 'Residencial Nova Canaã', 'residencial-nova-canaa', 'V1-D-543486'),
  (NULL::uuid, 'Stella Maris', 'stella-maris', 'V1-D-514476'),
  (NULL::uuid, 'Vila Alpina', 'vila-alpina', 'V1-D-514477'),
  (NULL::uuid, 'Vila Botega', 'vila-botega', 'V1-D-514478'),
  (NULL::uuid, 'Vila Delmond', 'vila-delmond', 'V1-D-514479'),
  (NULL::uuid, 'Vila Feltrini', 'vila-feltrini', 'V1-D-514480'),
  (NULL::uuid, 'Vila Messias', 'vila-messias', 'V1-D-514482'),
  (NULL::uuid, 'Vila Mineira', 'vila-mineira', 'V1-D-514483'),
  (NULL::uuid, 'Vila Passarelli', 'vila-passarelli', 'V1-D-514484'),
  (NULL::uuid, 'Vila Peliciari', 'vila-peliciari', 'V1-D-514485'),
  (NULL::uuid, 'Vila Pereira Jordão', 'vila-pereira-jordao', 'V1-D-514486'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-514487'),
  (NULL::uuid, 'Vila Rondon', 'vila-rondon', 'V1-D-514481'),
  (NULL::uuid, 'Vila Sanches', 'vila-sanches', 'V1-D-514488'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-514489'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-514490')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Angatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Angatuba', 'SP', 'angatuba', 'V1-C-108892', 3502200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-494710'),
  (NULL::uuid, 'Bombom', 'bombom', 'V1-D-492895'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535584'),
  (NULL::uuid, 'Nho Ribeiro', 'nho-ribeiro', 'V1-D-494674')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anhembi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anhembi', 'SP', 'anhembi', 'V1-C-108893', 3502309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535574'),
  (NULL::uuid, 'Pirambóia', 'piramboia', 'V1-D-495498'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490886')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anhumas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anhumas', 'SP', 'anhumas', 'V1-C-108894', 3502408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535860')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aparecida/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aparecida', 'SP', 'aparecida', 'V1-C-108896', 3502507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535536'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-556424')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aparecida d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aparecida d''Oeste', 'SP', 'aparecida-doeste', 'V1-C-108897', 3502606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535740')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Apiaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Apiaí', 'SP', 'apiai', 'V1-C-108901', 3502705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535704'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-549532')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araçariguama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araçariguama', 'SP', 'aracariguama', 'V1-C-108906', 3502754, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos Meirelles', 'bairro-dos-meirelles', 'V1-D-498879'),
  (NULL::uuid, 'Bom Jardim', 'bom-jardim', 'V1-D-490702'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537496'),
  (NULL::uuid, 'Chácara Paiol Esmeril', 'chacara-paiol-esmeril', 'V1-D-491903'),
  (NULL::uuid, 'Cintra Gordinho', 'cintra-gordinho', 'V1-D-490743'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-492033'),
  (NULL::uuid, 'Ecoville', 'ecoville', 'V1-D-492028'),
  (NULL::uuid, 'Pousada Bandeirantes', 'pousada-bandeirantes', 'V1-D-491885'),
  (NULL::uuid, 'Santaella', 'santaella', 'V1-D-492032'),
  (NULL::uuid, 'Terra Baixa', 'terra-baixa', 'V1-D-491325'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-492299'),
  (NULL::uuid, 'Viçoso', 'vicoso', 'V1-D-492300')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502754
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araçatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araçatuba', 'SP', 'aracatuba', 'V1-C-108907', 3502804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-514491'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-514537'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-514538'),
  (NULL::uuid, 'Amizade', 'amizade', 'V1-D-531088'),
  (NULL::uuid, 'Avenida', 'avenida', 'V1-D-532856'),
  (NULL::uuid, 'Aviação', 'aviacao', 'V1-D-514493'),
  (NULL::uuid, 'Bairro das Bandeiras', 'bairro-das-bandeiras', 'V1-D-514494'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-514495'),
  (NULL::uuid, 'Campus Universitário', 'campus-universitario', 'V1-D-514496'),
  (NULL::uuid, 'Casa Nova', 'casa-nova', 'V1-D-514544'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514497'),
  (NULL::uuid, 'Chácaras Arco-Íris', 'chacaras-arco-iris', 'V1-D-514498'),
  (NULL::uuid, 'Chácaras Bandeirantes', 'chacaras-bandeirantes', 'V1-D-514499'),
  (NULL::uuid, 'Chácaras Califórnia', 'chacaras-california', 'V1-D-514500'),
  (NULL::uuid, 'Chácaras Moema', 'chacaras-moema', 'V1-D-514505'),
  (NULL::uuid, 'Chácaras Osaka', 'chacaras-osaka', 'V1-D-514508'),
  (NULL::uuid, 'Chácaras Paraíso', 'chacaras-paraiso', 'V1-D-514509'),
  (NULL::uuid, 'Chácaras Patrimônio Santana', 'chacaras-patrimonio-santana', 'V1-D-531071'),
  (NULL::uuid, 'Chácaras Sossego', 'chacaras-sossego', 'V1-D-514510'),
  (NULL::uuid, 'Chácaras TV', 'chacaras-tv', 'V1-D-514511'),
  (NULL::uuid, 'Chácaras Versalhes', 'chacaras-versalhes', 'V1-D-514512'),
  (NULL::uuid, 'Chácaras de Recreio Alvorada', 'chacaras-de-recreio-alvorada', 'V1-D-514501'),
  (NULL::uuid, 'Chácaras de Recreio Monteiro', 'chacaras-de-recreio-monteiro', 'V1-D-514502'),
  (NULL::uuid, 'Chácaras de Recreio Tropical', 'chacaras-de-recreio-tropical', 'V1-D-514503'),
  (NULL::uuid, 'Concórdia I', 'concordia-i', 'V1-D-529956'),
  (NULL::uuid, 'Concórdia II', 'concordia-ii', 'V1-D-529955'),
  (NULL::uuid, 'Concórdia III', 'concordia-iii', 'V1-D-530686'),
  (NULL::uuid, 'Condomínio Residencial Delta Norte', 'condominio-residencial-delta-norte', 'V1-D-552911'),
  (NULL::uuid, 'Conjunto Habitacional Antônio Pagan', 'conjunto-habitacional-antonio-pagan', 'V1-D-514514'),
  (NULL::uuid, 'Conjunto Habitacional Castelo Branco', 'conjunto-habitacional-castelo-branco', 'V1-D-514595'),
  (NULL::uuid, 'Conjunto Habitacional Claudionor Cinti', 'conjunto-habitacional-claudionor-cinti', 'V1-D-514515'),
  (NULL::uuid, 'Conjunto Habitacional Clóvis Valentin Picolotto', 'conjunto-habitacional-clovis-valentin-picolotto', 'V1-D-514516'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Antônio Villela Silva', 'conjunto-habitacional-doutor-antonio-villela-silva', 'V1-D-514517'),
  (NULL::uuid, 'Conjunto Habitacional Elias Stefan', 'conjunto-habitacional-elias-stefan', 'V1-D-549898'),
  (NULL::uuid, 'Conjunto Habitacional Etheocle Turrini', 'conjunto-habitacional-etheocle-turrini', 'V1-D-514518'),
  (NULL::uuid, 'Conjunto Habitacional Ezequiel Barbosa', 'conjunto-habitacional-ezequiel-barbosa', 'V1-D-514519'),
  (NULL::uuid, 'Conjunto Habitacional Hilda Mandarino', 'conjunto-habitacional-hilda-mandarino', 'V1-D-514520'),
  (NULL::uuid, 'Conjunto Habitacional Ivo Tozzi', 'conjunto-habitacional-ivo-tozzi', 'V1-D-529958'),
  (NULL::uuid, 'Conjunto Habitacional José Saran', 'conjunto-habitacional-jose-saran', 'V1-D-514523'),
  (NULL::uuid, 'Conjunto Habitacional João Batista Botelho', 'conjunto-habitacional-joao-batista-botelho', 'V1-D-514521'),
  (NULL::uuid, 'Conjunto Habitacional Manoel Pires', 'conjunto-habitacional-manoel-pires', 'V1-D-514524'),
  (NULL::uuid, 'Conjunto Habitacional Mão Divina', 'conjunto-habitacional-mao-divina', 'V1-D-514525'),
  (NULL::uuid, 'Conjunto Habitacional Nossa Senhora Aparecida', 'conjunto-habitacional-nossa-senhora-aparecida', 'V1-D-514578'),
  (NULL::uuid, 'Conjunto Habitacional Pedro Perri', 'conjunto-habitacional-pedro-perri', 'V1-D-514526'),
  (NULL::uuid, 'Conjunto Habitacional Taane Andraus', 'conjunto-habitacional-taane-andraus', 'V1-D-514528'),
  (NULL::uuid, 'Conjunto Habitacional Vicente Luiz Grosso', 'conjunto-habitacional-vicente-luiz-grosso', 'V1-D-514529'),
  (NULL::uuid, 'Conjunto Residencial Toyokazu Kawata', 'conjunto-residencial-toyokazu-kawata', 'V1-D-529957'),
  (NULL::uuid, 'Distrito Industrial Alexandre Biagi', 'distrito-industrial-alexandre-biagi', 'V1-D-514532'),
  (NULL::uuid, 'Dona Amélia', 'dona-amelia', 'V1-D-514549'),
  (NULL::uuid, 'Engenheiro Taveira', 'engenheiro-taveira', 'V1-D-514533'),
  (NULL::uuid, 'Esplanada', 'esplanada', 'V1-D-514550'),
  (NULL::uuid, 'Fazenda do Estado', 'fazenda-do-estado', 'V1-D-514534'),
  (NULL::uuid, 'Guanabara', 'guanabara', 'V1-D-514551'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-514535'),
  (NULL::uuid, 'Icaray', 'icaray', 'V1-D-514552'),
  (NULL::uuid, 'Ipanema', 'ipanema', 'V1-D-514553'),
  (NULL::uuid, 'Iporã', 'ipora', 'V1-D-514554'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-514536'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-514539'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-514541'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-514542'),
  (NULL::uuid, 'Jardim Etharari', 'jardim-etharari', 'V1-D-552868'),
  (NULL::uuid, 'Jardim Moreira', 'jardim-moreira', 'V1-D-552869'),
  (NULL::uuid, 'Jardim Nova Yorque', 'jardim-nova-yorque', 'V1-D-514561'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-514565'),
  (NULL::uuid, 'Jardim Residencial Etemp', 'jardim-residencial-etemp', 'V1-D-530691'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-514574'),
  (NULL::uuid, 'Jardim Universo', 'jardim-universo', 'V1-D-529962'),
  (NULL::uuid, 'Jardim das Oliveiras', 'jardim-das-oliveiras', 'V1-D-529963'),
  (NULL::uuid, 'Jardim do Prado', 'jardim-do-prado', 'V1-D-514547'),
  (NULL::uuid, 'Jardim do Trevo', 'jardim-do-trevo', 'V1-D-514548'),
  (NULL::uuid, 'Jussara', 'jussara', 'V1-D-514555'),
  (NULL::uuid, 'Lago Azul', 'lago-azul', 'V1-D-514556'),
  (NULL::uuid, 'Machado de Mello', 'machado-de-mello', 'V1-D-543593'),
  (NULL::uuid, 'Mini Distrito Industrial Alexandre Biagi', 'mini-distrito-industrial-alexandre-biagi', 'V1-D-530689'),
  (NULL::uuid, 'Monte Carlo', 'monte-carlo', 'V1-D-514558'),
  (NULL::uuid, 'Monterrey', 'monterrey', 'V1-D-514559'),
  (NULL::uuid, 'Morada dos Nobres', 'morada-dos-nobres', 'V1-D-514577'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-514560'),
  (NULL::uuid, 'Novo Paraíso', 'novo-paraiso', 'V1-D-514562'),
  (NULL::uuid, 'Novo Umuarama', 'novo-umuarama', 'V1-D-514563'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-514546'),
  (NULL::uuid, 'Panorama', 'panorama', 'V1-D-514600'),
  (NULL::uuid, 'Paraíso', 'paraiso', 'V1-D-514579'),
  (NULL::uuid, 'Parque Baguaçu', 'parque-baguacu', 'V1-D-514580'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-514581'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-514583'),
  (NULL::uuid, 'Parque Industrial Maria Isabel de Almeida Prado', 'parque-industrial-maria-isabel-de-almeida-prado', 'V1-D-514585'),
  (NULL::uuid, 'Parque Industrial de Grandes Resíduos', 'parque-industrial-de-grandes-residuos', 'V1-D-530690'),
  (NULL::uuid, 'Parque Residencial Aeroporto', 'parque-residencial-aeroporto', 'V1-D-514586'),
  (NULL::uuid, 'Petit-Trianon', 'petit-trianon', 'V1-D-514566'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-514567'),
  (NULL::uuid, 'Planalto', 'planalto', 'V1-D-514568'),
  (NULL::uuid, 'Porto Real I', 'porto-real-i', 'V1-D-555648'),
  (NULL::uuid, 'Presidente', 'presidente', 'V1-D-514569'),
  (NULL::uuid, 'Primavera', 'primavera', 'V1-D-514570'),
  (NULL::uuid, 'Residencial Jardim Atlântico', 'residencial-jardim-atlantico', 'V1-D-535915'),
  (NULL::uuid, 'Residencial Jardim Centenário', 'residencial-jardim-centenario', 'V1-D-553634'),
  (NULL::uuid, 'Residencial Nobreville', 'residencial-nobreville', 'V1-D-529981'),
  (NULL::uuid, 'Residencial Vista Verde', 'residencial-vista-verde', 'V1-D-529961'),
  (NULL::uuid, 'Residencial e Comercial Carazza', 'residencial-e-comercial-carazza', 'V1-D-543535'),
  (NULL::uuid, 'Rosele', 'rosele', 'V1-D-514571'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-532855'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-514587'),
  (NULL::uuid, 'Saudade', 'saudade', 'V1-D-514591'),
  (NULL::uuid, 'São Joaquim', 'sao-joaquim', 'V1-D-514589'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-514572'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-514588'),
  (NULL::uuid, 'São Rafael', 'sao-rafael', 'V1-D-514573'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-531086'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-514590'),
  (NULL::uuid, 'TV', 'tv', 'V1-D-514575'),
  (NULL::uuid, 'Umuarama', 'umuarama', 'V1-D-514576'),
  (NULL::uuid, 'Verde Parque', 'verde-parque', 'V1-D-529966'),
  (NULL::uuid, 'Vila Aeronáutica', 'vila-aeronautica', 'V1-D-514592'),
  (NULL::uuid, 'Vila Alba', 'vila-alba', 'V1-D-514593'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-514540'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-514594'),
  (NULL::uuid, 'Vila Estádio', 'vila-estadio', 'V1-D-514596'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-514597'),
  (NULL::uuid, 'Vila Mendonça', 'vila-mendonca', 'V1-D-514598'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-514599'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-514601'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-514602'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-514603'),
  (NULL::uuid, 'Água Branca I', 'agua-branca-i', 'V1-D-531084'),
  (NULL::uuid, 'Água Branca II', 'agua-branca-ii', 'V1-D-531085'),
  (NULL::uuid, 'Água Branca III', 'agua-branca-iii', 'V1-D-531139')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araçoiaba da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araçoiaba da Serra', 'SP', 'aracoiaba-da-serra', 'V1-C-108908', 3502903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alcides Vieira', 'alcides-vieira', 'V1-D-491900'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-494672'),
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-493607'),
  (NULL::uuid, 'Aracoiabinha', 'aracoiabinha', 'V1-D-494717'),
  (NULL::uuid, 'Barreirinho', 'barreirinho', 'V1-D-537740'),
  (NULL::uuid, 'Barreiro', 'barreiro', 'V1-D-494652'),
  (NULL::uuid, 'Bosque dos Eucaliptos', 'bosque-dos-eucaliptos', 'V1-D-494791'),
  (NULL::uuid, 'Campininha', 'campininha', 'V1-D-493606'),
  (NULL::uuid, 'Campo do Meio', 'campo-do-meio', 'V1-D-494671'),
  (NULL::uuid, 'Capanema', 'capanema', 'V1-D-494626'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534157'),
  (NULL::uuid, 'Cercado', 'cercado', 'V1-D-494670'),
  (NULL::uuid, 'Chácara Primavera', 'chacara-primavera', 'V1-D-493549'),
  (NULL::uuid, 'Colinas Araçoiaba II', 'colinas-aracoiaba-ii', 'V1-D-492593'),
  (NULL::uuid, 'Colégio Velho', 'colegio-velho', 'V1-D-493605'),
  (NULL::uuid, 'Condominio Village Araçoiaba', 'condominio-village-aracoiaba', 'V1-D-494838'),
  (NULL::uuid, 'Condominio Village da Serra', 'condominio-village-da-serra', 'V1-D-494477'),
  (NULL::uuid, 'Condomínio Aquarius', 'condominio-aquarius', 'V1-D-494441'),
  (NULL::uuid, 'Condomínio Evidence Residencial', 'condominio-evidence-residencial', 'V1-D-493382'),
  (NULL::uuid, 'Condomínio Lago Azul', 'condominio-lago-azul', 'V1-D-494837'),
  (NULL::uuid, 'Condomínio Lago da Serra', 'condominio-lago-da-serra', 'V1-D-494809'),
  (NULL::uuid, 'Condomínio Portal Do Sabiá', 'condominio-portal-do-sabia', 'V1-D-494808'),
  (NULL::uuid, 'Condomínio Portal das Laranjeiras', 'condominio-portal-das-laranjeiras', 'V1-D-491939'),
  (NULL::uuid, 'Condomínio Quintas de Campo Largo', 'condominio-quintas-de-campo-largo', 'V1-D-494440'),
  (NULL::uuid, 'Condomínio Riacho Fundo', 'condominio-riacho-fundo', 'V1-D-493680'),
  (NULL::uuid, 'Condomínio Village Ipanema', 'condominio-village-ipanema', 'V1-D-495447'),
  (NULL::uuid, 'Condomínio Village Saint Charbel', 'condominio-village-saint-charbel', 'V1-D-493842'),
  (NULL::uuid, 'Cristovaos', 'cristovaos', 'V1-D-492592'),
  (NULL::uuid, 'Farias', 'farias', 'V1-D-490725'),
  (NULL::uuid, 'Fazenda Oeste I', 'fazenda-oeste-i', 'V1-D-492591'),
  (NULL::uuid, 'Fazenda Oeste II', 'fazenda-oeste-ii', 'V1-D-492590'),
  (NULL::uuid, 'Ipatinga', 'ipatinga', 'V1-D-493291'),
  (NULL::uuid, 'Iperó Mirim', 'ipero-mirim', 'V1-D-491898'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-494651'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-494807'),
  (NULL::uuid, 'Jardim Dalila', 'jardim-dalila', 'V1-D-491899'),
  (NULL::uuid, 'Jardim Maria da Gloria', 'jardim-maria-da-gloria', 'V1-D-491938'),
  (NULL::uuid, 'Jardim Master', 'jardim-master', 'V1-D-493841'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-493604'),
  (NULL::uuid, 'Jardim Salete', 'jardim-salete', 'V1-D-494711'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-493330'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-491937'),
  (NULL::uuid, 'Jundiacanga', 'jundiacanga', 'V1-D-493603'),
  (NULL::uuid, 'Jundiaquara', 'jundiaquara', 'V1-D-492206'),
  (NULL::uuid, 'Leoncio Martins', 'leoncio-martins', 'V1-D-494712'),
  (NULL::uuid, 'Loteamento Santo Antônio', 'loteamento-santo-antonio', 'V1-D-493547'),
  (NULL::uuid, 'Mirante do Ipanema', 'mirante-do-ipanema', 'V1-D-494625'),
  (NULL::uuid, 'Monte Líbano', 'monte-libano', 'V1-D-493957'),
  (NULL::uuid, 'Nova Araçoiaba', 'nova-aracoiaba', 'V1-D-492589'),
  (NULL::uuid, 'Parque Monte Bianco', 'parque-monte-bianco', 'V1-D-494790'),
  (NULL::uuid, 'Perlamar', 'perlamar', 'V1-D-493975'),
  (NULL::uuid, 'Povoado de Jundiaqua', 'povoado-de-jundiaqua', 'V1-D-537724'),
  (NULL::uuid, 'Recanto Ipanema do Meio', 'recanto-ipanema-do-meio', 'V1-D-494669'),
  (NULL::uuid, 'Residencial Jardim Santa Mônica', 'residencial-jardim-santa-monica', 'V1-D-1557433'),
  (NULL::uuid, 'Retiro', 'retiro', 'V1-D-493679'),
  (NULL::uuid, 'Rio Verde', 'rio-verde', 'V1-D-494536'),
  (NULL::uuid, 'San Conrado', 'san-conrado', 'V1-D-493548'),
  (NULL::uuid, 'Terras Alto Belli', 'terras-alto-belli', 'V1-D-1557436'),
  (NULL::uuid, 'Terras Camapuã', 'terras-camapua', 'V1-D-556252'),
  (NULL::uuid, 'Toledopolis', 'toledopolis', 'V1-D-493546'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-492205'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492384')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3502903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aramina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aramina', 'SP', 'aramina', 'V1-C-108909', 3503000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537497')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arandu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arandu', 'SP', 'arandu', 'V1-C-108910', 3503109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535577'),
  (NULL::uuid, 'Condomínio Riviera de Santa Cristina I', 'condominio-riviera-de-santa-cristina-i', 'V1-D-1561022'),
  (NULL::uuid, 'Terras de Santa Cristina IV', 'terras-de-santa-cristina-iv', 'V1-D-491752')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arapeí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arapeí', 'SP', 'arapei', 'V1-C-108911', 3503158, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campo Alegre', 'campo-alegre', 'V1-D-1561024'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537895')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503158
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araraquara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araraquara', 'SP', 'araraquara', 'V1-C-108912', 3503208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '1° Distrito Industrial (Albert Geoges Karam)', '1-distrito-industrial-albert-geoges-karam', 'V1-D-514619'),
  (NULL::uuid, '2° Distrito Industrial (Domingos Ferrari)', '2-distrito-industrial-domingos-ferrari', 'V1-D-514620'),
  (NULL::uuid, '3° Distrito Industrial (Virgílio Ometto Pavan)', '3-distrito-industrial-virgilio-ometto-pavan', 'V1-D-514621'),
  (NULL::uuid, '7º Distrito Industrial (Antonio Zanin)', '7-distrito-industrial-antonio-zanin', 'V1-D-530538'),
  (NULL::uuid, '8º Distrito Industrial', '8-distrito-industrial', 'V1-D-530252'),
  (NULL::uuid, 'Altos do Jaraguá', 'altos-do-jaragua', 'V1-D-549407'),
  (NULL::uuid, 'Campos Ville', 'campos-ville', 'V1-D-514606'),
  (NULL::uuid, 'Central Park Morada do Sol', 'central-park-morada-do-sol', 'V1-D-1560146'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514607'),
  (NULL::uuid, 'Centro Empresarial e Industrial Omar Maksoud', 'centro-empresarial-e-industrial-omar-maksoud', 'V1-D-514608'),
  (NULL::uuid, 'Chácara Bela Vista do Chibarro', 'chacara-bela-vista-do-chibarro', 'V1-D-535928'),
  (NULL::uuid, 'Chácara Flora Araraquara', 'chacara-flora-araraquara', 'V1-D-514609'),
  (NULL::uuid, 'Chácara Velosa', 'chacara-velosa', 'V1-D-514611'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-514612'),
  (NULL::uuid, 'Cociza', 'cociza', 'V1-D-514613'),
  (NULL::uuid, 'Condomínio Buona Vita', 'condominio-buona-vita', 'V1-D-555688'),
  (NULL::uuid, 'Condomínio Manoela', 'condominio-manoela', 'V1-D-549292'),
  (NULL::uuid, 'Condomínio Parque dos Sabiás', 'condominio-parque-dos-sabias', 'V1-D-514615'),
  (NULL::uuid, 'Condomínio Portal das Tipuanas', 'condominio-portal-das-tipuanas', 'V1-D-1558478'),
  (NULL::uuid, 'Condomínio Quinta das Tipuanas', 'condominio-quinta-das-tipuanas', 'V1-D-1560042'),
  (NULL::uuid, 'Condomínio Satélite', 'condominio-satelite', 'V1-D-530253'),
  (NULL::uuid, 'Condomínio Vale das Rosas II', 'condominio-vale-das-rosas-ii', 'V1-D-1560356'),
  (NULL::uuid, 'Conjunto Habitacional Victório de Santi', 'conjunto-habitacional-victorio-de-santi', 'V1-D-514618'),
  (NULL::uuid, 'Doutor Tancredo de Almeida Neves', 'doutor-tancredo-de-almeida-neves', 'V1-D-514729'),
  (NULL::uuid, 'Estrela e Kanashiro', 'estrela-e-kanashiro', 'V1-D-530511'),
  (NULL::uuid, 'Fonte Luminosa', 'fonte-luminosa', 'V1-D-1560210'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-514625'),
  (NULL::uuid, 'Jardim Acácias', 'jardim-acacias', 'V1-D-555383'),
  (NULL::uuid, 'Jardim Adalberto Frederico de Oliveira Roxo I', 'jardim-adalberto-frederico-de-oliveira-roxo-i', 'V1-D-514626'),
  (NULL::uuid, 'Jardim Adalberto Frederico de Oliveira Roxo II', 'jardim-adalberto-frederico-de-oliveira-roxo-ii', 'V1-D-514627'),
  (NULL::uuid, 'Jardim Adalgisa', 'jardim-adalgisa', 'V1-D-514628'),
  (NULL::uuid, 'Jardim Almeida', 'jardim-almeida', 'V1-D-514631'),
  (NULL::uuid, 'Jardim Altos de Pinheiros I e II', 'jardim-altos-de-pinheiros-i-e-ii', 'V1-D-550170'),
  (NULL::uuid, 'Jardim Altos de Pinheiros III', 'jardim-altos-de-pinheiros-iii', 'V1-D-554794'),
  (NULL::uuid, 'Jardim Altos do Cecap I e II', 'jardim-altos-do-cecap-i-e-ii', 'V1-D-550261'),
  (NULL::uuid, 'Jardim América (Vila Xavier)', 'jardim-america-vila-xavier', 'V1-D-514634'),
  (NULL::uuid, 'Jardim Ana Adelaide', 'jardim-ana-adelaide', 'V1-D-514635'),
  (NULL::uuid, 'Jardim Arangá', 'jardim-aranga', 'V1-D-514636'),
  (NULL::uuid, 'Jardim Araraquara', 'jardim-araraquara', 'V1-D-514637'),
  (NULL::uuid, 'Jardim Arco-Íris', 'jardim-arco-iris', 'V1-D-514638'),
  (NULL::uuid, 'Jardim Athenas', 'jardim-athenas', 'V1-D-550263'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-550591'),
  (NULL::uuid, 'Jardim Biagioni', 'jardim-biagioni', 'V1-D-514641'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-556406'),
  (NULL::uuid, 'Jardim Boa Vista II', 'jardim-boa-vista-ii', 'V1-D-1560135'),
  (NULL::uuid, 'Jardim Boa Vista III', 'jardim-boa-vista-iii', 'V1-D-1560181'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-514642'),
  (NULL::uuid, 'Jardim Bounganville', 'jardim-bounganville', 'V1-D-552610'),
  (NULL::uuid, 'Jardim Brasil (Vila Xavier)', 'jardim-brasil-vila-xavier', 'V1-D-514643'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-530549'),
  (NULL::uuid, 'Jardim Brasília (Vila Xavier)', 'jardim-brasilia-vila-xavier', 'V1-D-514644'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-539555'),
  (NULL::uuid, 'Jardim Celiamar', 'jardim-celiamar', 'V1-D-514645'),
  (NULL::uuid, 'Jardim Cristo Rei (Vila Xavier)', 'jardim-cristo-rei-vila-xavier', 'V1-D-514646'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul I', 'jardim-cruzeiro-do-sul-i', 'V1-D-514647'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul I e II', 'jardim-cruzeiro-do-sul-i-e-ii', 'V1-D-550262'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul II', 'jardim-cruzeiro-do-sul-ii', 'V1-D-514648'),
  (NULL::uuid, 'Jardim Del Rei', 'jardim-del-rei', 'V1-D-514654'),
  (NULL::uuid, 'Jardim Diamante', 'jardim-diamante', 'V1-D-556407'),
  (NULL::uuid, 'Jardim Dom Pedro I', 'jardim-dom-pedro-i', 'V1-D-514656'),
  (NULL::uuid, 'Jardim Domingos Sávio', 'jardim-domingos-savio', 'V1-D-514657'),
  (NULL::uuid, 'Jardim Dumont', 'jardim-dumont', 'V1-D-514661'),
  (NULL::uuid, 'Jardim Eliana', 'jardim-eliana', 'V1-D-514663'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-1560154'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-514664'),
  (NULL::uuid, 'Jardim Estância das Rosas', 'jardim-estancia-das-rosas', 'V1-D-1560239'),
  (NULL::uuid, 'Jardim Europa (Vila Xavier)', 'jardim-europa-vila-xavier', 'V1-D-514665'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-552661'),
  (NULL::uuid, 'Jardim Floridiana (Vila Xavier)', 'jardim-floridiana-vila-xavier', 'V1-D-514667'),
  (NULL::uuid, 'Jardim Gardênias', 'jardim-gardenias', 'V1-D-544292'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-514668'),
  (NULL::uuid, 'Jardim Higienópolis', 'jardim-higienopolis', 'V1-D-514669'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-514670'),
  (NULL::uuid, 'Jardim Imperador II', 'jardim-imperador-ii', 'V1-D-548683'),
  (NULL::uuid, 'Jardim Imperatriz', 'jardim-imperatriz', 'V1-D-552609'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-514671'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-514672'),
  (NULL::uuid, 'Jardim Jacarandá', 'jardim-jacaranda', 'V1-D-1560193'),
  (NULL::uuid, 'Jardim Magnólias', 'jardim-magnolias', 'V1-D-548478'),
  (NULL::uuid, 'Jardim Magnólias II', 'jardim-magnolias-ii', 'V1-D-1560142'),
  (NULL::uuid, 'Jardim Mangiacapra', 'jardim-mangiacapra', 'V1-D-514675'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-514676'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-1560265'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-514677'),
  (NULL::uuid, 'Jardim Maria Luiza II', 'jardim-maria-luiza-ii', 'V1-D-1560094'),
  (NULL::uuid, 'Jardim Maria Luiza III', 'jardim-maria-luiza-iii', 'V1-D-548681'),
  (NULL::uuid, 'Jardim Maria Luiza IV', 'jardim-maria-luiza-iv', 'V1-D-514678'),
  (NULL::uuid, 'Jardim Maria Luiza V', 'jardim-maria-luiza-v', 'V1-D-555689'),
  (NULL::uuid, 'Jardim Marialice', 'jardim-marialice', 'V1-D-1560090'),
  (NULL::uuid, 'Jardim Marivan', 'jardim-marivan', 'V1-D-514679'),
  (NULL::uuid, 'Jardim Martinez', 'jardim-martinez', 'V1-D-514680'),
  (NULL::uuid, 'Jardim Morada do Sol (Vila Xavier)', 'jardim-morada-do-sol-vila-xavier', 'V1-D-514681'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-514682'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-514683'),
  (NULL::uuid, 'Jardim Nova Araraquara', 'jardim-nova-araraquara', 'V1-D-514684'),
  (NULL::uuid, 'Jardim Nova Época', 'jardim-nova-epoca', 'V1-D-514685'),
  (NULL::uuid, 'Jardim Padre Anchieta', 'jardim-padre-anchieta', 'V1-D-514686'),
  (NULL::uuid, 'Jardim Palmares', 'jardim-palmares', 'V1-D-514687'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-514688'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-530544'),
  (NULL::uuid, 'Jardim Paulistano (Vila Xavier)', 'jardim-paulistano-vila-xavier', 'V1-D-514689'),
  (NULL::uuid, 'Jardim Paulo Freire', 'jardim-paulo-freire', 'V1-D-1560357'),
  (NULL::uuid, 'Jardim Pinheiros (Vila Xavier)', 'jardim-pinheiros-vila-xavier', 'V1-D-514690'),
  (NULL::uuid, 'Jardim Pinheiros II', 'jardim-pinheiros-ii', 'V1-D-530548'),
  (NULL::uuid, 'Jardim Portugal', 'jardim-portugal', 'V1-D-514691'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-514692'),
  (NULL::uuid, 'Jardim Primor', 'jardim-primor', 'V1-D-514693'),
  (NULL::uuid, 'Jardim Quitandinha', 'jardim-quitandinha', 'V1-D-514694'),
  (NULL::uuid, 'Jardim Quitandinha II', 'jardim-quitandinha-ii', 'V1-D-1560059'),
  (NULL::uuid, 'Jardim Rafaela Amoroso Micelli', 'jardim-rafaela-amoroso-micelli', 'V1-D-514695'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-514696'),
  (NULL::uuid, 'Jardim Residencial Elvio Lupo', 'jardim-residencial-elvio-lupo', 'V1-D-530522'),
  (NULL::uuid, 'Jardim Residencial Iedda', 'jardim-residencial-iedda', 'V1-D-514699'),
  (NULL::uuid, 'Jardim Residencial Itália', 'jardim-residencial-italia', 'V1-D-514673'),
  (NULL::uuid, 'Jardim Residencial Lupo II', 'jardim-residencial-lupo-ii', 'V1-D-530524'),
  (NULL::uuid, 'Jardim Residencial Maggiore', 'jardim-residencial-maggiore', 'V1-D-551935'),
  (NULL::uuid, 'Jardim Residencial Paraíso', 'jardim-residencial-paraiso', 'V1-D-514700'),
  (NULL::uuid, 'Jardim Residencial Quinta dos Oitis', 'jardim-residencial-quinta-dos-oitis', 'V1-D-553742'),
  (NULL::uuid, 'Jardim Residencial Santa Mônica', 'jardim-residencial-santa-monica', 'V1-D-514701'),
  (NULL::uuid, 'Jardim Residencial Silvestre', 'jardim-residencial-silvestre', 'V1-D-514702'),
  (NULL::uuid, 'Jardim Residencial Vale do Campo', 'jardim-residencial-vale-do-campo', 'V1-D-1560074'),
  (NULL::uuid, 'Jardim Residencial Água Branca', 'jardim-residencial-agua-branca', 'V1-D-514697'),
  (NULL::uuid, 'Jardim Roberto Selmi Dei', 'jardim-roberto-selmi-dei', 'V1-D-514703'),
  (NULL::uuid, 'Jardim Salto Grande', 'jardim-salto-grande', 'V1-D-554443'),
  (NULL::uuid, 'Jardim Salto Grande IV', 'jardim-salto-grande-iv', 'V1-D-1560299'),
  (NULL::uuid, 'Jardim Santa Adélia', 'jardim-santa-adelia', 'V1-D-514704'),
  (NULL::uuid, 'Jardim Santa Angelina', 'jardim-santa-angelina', 'V1-D-514705'),
  (NULL::uuid, 'Jardim Santa Clara (Vila Xavier)', 'jardim-santa-clara-vila-xavier', 'V1-D-514706'),
  (NULL::uuid, 'Jardim Santa Júlia (Vila Xavier)', 'jardim-santa-julia-vila-xavier', 'V1-D-514707'),
  (NULL::uuid, 'Jardim Santa Júlia II', 'jardim-santa-julia-ii', 'V1-D-1560121'),
  (NULL::uuid, 'Jardim Santa Júlia III', 'jardim-santa-julia-iii', 'V1-D-530545'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-514708'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-514709'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-514710'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-514711'),
  (NULL::uuid, 'Jardim Santa Thereza', 'jardim-santa-thereza', 'V1-D-553311'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-514712'),
  (NULL::uuid, 'Jardim Serra Azul', 'jardim-serra-azul', 'V1-D-550619'),
  (NULL::uuid, 'Jardim Silvânia (Vila Xavier)', 'jardim-silvania-vila-xavier', 'V1-D-514715'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-1560112'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-1558486'),
  (NULL::uuid, 'Jardim São Camilo II', 'jardim-sao-camilo-ii', 'V1-D-1560151'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-553010'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-514713'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-552720'),
  (NULL::uuid, 'Jardim São Rafael I', 'jardim-sao-rafael-i', 'V1-D-552611'),
  (NULL::uuid, 'Jardim São Rafael II', 'jardim-sao-rafael-ii', 'V1-D-514714'),
  (NULL::uuid, 'Jardim Tabapuã (Vila Xavier)', 'jardim-tabapua-vila-xavier', 'V1-D-514716'),
  (NULL::uuid, 'Jardim Tamoio', 'jardim-tamoio', 'V1-D-514717'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-514718'),
  (NULL::uuid, 'Jardim Tinen', 'jardim-tinen', 'V1-D-514719'),
  (NULL::uuid, 'Jardim Uirapuru', 'jardim-uirapuru', 'V1-D-530546'),
  (NULL::uuid, 'Jardim Uirapuru II', 'jardim-uirapuru-ii', 'V1-D-543663'),
  (NULL::uuid, 'Jardim Universal', 'jardim-universal', 'V1-D-514720'),
  (NULL::uuid, 'Jardim Vale das Rosas', 'jardim-vale-das-rosas', 'V1-D-514721'),
  (NULL::uuid, 'Jardim Vale das Rosas II', 'jardim-vale-das-rosas-ii', 'V1-D-552608'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-535936'),
  (NULL::uuid, 'Jardim Viaduto (Vila Xavier)', 'jardim-viaduto-vila-xavier', 'V1-D-514722'),
  (NULL::uuid, 'Jardim Victório Antônio de Santi II', 'jardim-victorio-antonio-de-santi-ii', 'V1-D-543664'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-514724'),
  (NULL::uuid, 'Jardim Zavanella', 'jardim-zavanella', 'V1-D-514725'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-1560083'),
  (NULL::uuid, 'Jardim das Acácias II', 'jardim-das-acacias-ii', 'V1-D-1560212'),
  (NULL::uuid, 'Jardim das Estações (Vila Xavier)', 'jardim-das-estacoes-vila-xavier', 'V1-D-514649'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-535929'),
  (NULL::uuid, 'Jardim das Gaivotas', 'jardim-das-gaivotas', 'V1-D-514650'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-514651'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-514652'),
  (NULL::uuid, 'Jardim das Roseiras', 'jardim-das-roseiras', 'V1-D-1560110'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-530520'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-514655'),
  (NULL::uuid, 'Jardim dos Flamboyants', 'jardim-dos-flamboyants', 'V1-D-530547'),
  (NULL::uuid, 'Jardim dos Industriários', 'jardim-dos-industriarios', 'V1-D-530249'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-514659'),
  (NULL::uuid, 'Jardim dos Manacás', 'jardim-dos-manacas', 'V1-D-514660'),
  (NULL::uuid, 'Jardim dos Oitis', 'jardim-dos-oitis', 'V1-D-1560105'),
  (NULL::uuid, 'Jardim Águas do Paiol', 'jardim-aguas-do-paiol', 'V1-D-514629'),
  (NULL::uuid, 'Jardim Ártico', 'jardim-artico', 'V1-D-514639'),
  (NULL::uuid, 'Machados', 'machados', 'V1-D-550410'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-514728'),
  (NULL::uuid, 'Parque Atlanta', 'parque-atlanta', 'V1-D-1560022'),
  (NULL::uuid, 'Parque Gramado (Vila Xavier)', 'parque-gramado-vila-xavier', 'V1-D-514732'),
  (NULL::uuid, 'Parque Gramado II', 'parque-gramado-ii', 'V1-D-530246'),
  (NULL::uuid, 'Parque Igaçaba', 'parque-igacaba', 'V1-D-530521'),
  (NULL::uuid, 'Parque Laranjeiras', 'parque-laranjeiras', 'V1-D-514735'),
  (NULL::uuid, 'Parque Planalto', 'parque-planalto', 'V1-D-514736'),
  (NULL::uuid, 'Parque Residencial Damha', 'parque-residencial-damha', 'V1-D-552487'),
  (NULL::uuid, 'Parque Residencial Iguatemi', 'parque-residencial-iguatemi', 'V1-D-514734'),
  (NULL::uuid, 'Parque Residencial Jatobá', 'parque-residencial-jatoba', 'V1-D-1560148'),
  (NULL::uuid, 'Parque Residencial Laura Molina', 'parque-residencial-laura-molina', 'V1-D-1560330'),
  (NULL::uuid, 'Parque Residencial Vale do Sol', 'parque-residencial-vale-do-sol', 'V1-D-514737'),
  (NULL::uuid, 'Parque Residencial Valle Verde', 'parque-residencial-valle-verde', 'V1-D-1560171'),
  (NULL::uuid, 'Parque São Paulo (Vila Xavier)', 'parque-sao-paulo-vila-xavier', 'V1-D-514739'),
  (NULL::uuid, 'Parque Tropical', 'parque-tropical', 'V1-D-514740'),
  (NULL::uuid, 'Parque das Hortências', 'parque-das-hortencias', 'V1-D-514730'),
  (NULL::uuid, 'Portal das Araucárias', 'portal-das-araucarias', 'V1-D-543665'),
  (NULL::uuid, 'Portal das Laranjeiras', 'portal-das-laranjeiras', 'V1-D-514742'),
  (NULL::uuid, 'Quinta do Salto Residence', 'quinta-do-salto-residence', 'V1-D-1560089'),
  (NULL::uuid, 'Recanto dos Nobres', 'recanto-dos-nobres', 'V1-D-543666'),
  (NULL::uuid, 'Recreio Campestre Idanorma', 'recreio-campestre-idanorma', 'V1-D-514743'),
  (NULL::uuid, 'Recreio Campestre Imperador', 'recreio-campestre-imperador', 'V1-D-1560316'),
  (NULL::uuid, 'Residencial Acapulco', 'residencial-acapulco', 'V1-D-514744'),
  (NULL::uuid, 'Residencial Alamedas', 'residencial-alamedas', 'V1-D-1560064'),
  (NULL::uuid, 'Residencial Alamedas II', 'residencial-alamedas-ii', 'V1-D-1560173'),
  (NULL::uuid, 'Residencial Cambuy', 'residencial-cambuy', 'V1-D-514745'),
  (NULL::uuid, 'Residencial Campos de Piemonte', 'residencial-campos-de-piemonte', 'V1-D-1560023'),
  (NULL::uuid, 'Residencial Monte Carlo', 'residencial-monte-carlo', 'V1-D-1560114'),
  (NULL::uuid, 'Residencial Portal dos Oitis', 'residencial-portal-dos-oitis', 'V1-D-553743'),
  (NULL::uuid, 'Residencial Ravena', 'residencial-ravena', 'V1-D-1560055'),
  (NULL::uuid, 'Residencial Santa Luzia', 'residencial-santa-luzia', 'V1-D-1560130'),
  (NULL::uuid, 'Residencial Stephanie Merissa', 'residencial-stephanie-merissa', 'V1-D-554799'),
  (NULL::uuid, 'Residencial Tivoli', 'residencial-tivoli', 'V1-D-1560091'),
  (NULL::uuid, 'Residencial Veredas do Campo', 'residencial-veredas-do-campo', 'V1-D-1560120'),
  (NULL::uuid, 'Residencial Vila das Cerejeiras', 'residencial-vila-das-cerejeiras', 'V1-D-1558480'),
  (NULL::uuid, 'Residencial Village Damha', 'residencial-village-damha', 'V1-D-552486'),
  (NULL::uuid, 'Residencial Village Damha II', 'residencial-village-damha-ii', 'V1-D-1560019'),
  (NULL::uuid, 'Residencial Village Damha III', 'residencial-village-damha-iii', 'V1-D-1560038'),
  (NULL::uuid, 'Residencial Vista do Horto', 'residencial-vista-do-horto', 'V1-D-1560088'),
  (NULL::uuid, 'Residencial Volpi', 'residencial-volpi', 'V1-D-1558487'),
  (NULL::uuid, 'Residencial e Comercial Quinta das Laranjeiras', 'residencial-e-comercial-quinta-das-laranjeiras', 'V1-D-1560084'),
  (NULL::uuid, 'Sesmaria Ouro', 'sesmaria-ouro', 'V1-D-1560360'),
  (NULL::uuid, 'Solidariedade', 'solidariedade', 'V1-D-1560103'),
  (NULL::uuid, 'São Geraldo', 'sao-geraldo', 'V1-D-514746'),
  (NULL::uuid, 'Vila Aracoara', 'vila-aracoara', 'V1-D-1560255'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-514749'),
  (NULL::uuid, 'Vila Biagioni (Vila Xavier)', 'vila-biagioni-vila-xavier', 'V1-D-514750'),
  (NULL::uuid, 'Vila Cidade Industrial (Vila Xavier)', 'vila-cidade-industrial-vila-xavier', 'V1-D-514751'),
  (NULL::uuid, 'Vila DER', 'vila-der', 'V1-D-514752'),
  (NULL::uuid, 'Vila Donofre (Vila Xavier)', 'vila-donofre-vila-xavier', 'V1-D-514754'),
  (NULL::uuid, 'Vila Esperança (Vila Xavier)', 'vila-esperanca-vila-xavier', 'V1-D-514755'),
  (NULL::uuid, 'Vila Ferroviária', 'vila-ferroviaria', 'V1-D-514756'),
  (NULL::uuid, 'Vila Flórida', 'vila-florida', 'V1-D-545959'),
  (NULL::uuid, 'Vila Furlan', 'vila-furlan', 'V1-D-514757'),
  (NULL::uuid, 'Vila Galli', 'vila-galli', 'V1-D-1560359'),
  (NULL::uuid, 'Vila Gaspar (Vila Xavier)', 'vila-gaspar-vila-xavier', 'V1-D-514758'),
  (NULL::uuid, 'Vila Girassol', 'vila-girassol', 'V1-D-514759'),
  (NULL::uuid, 'Vila Guaianazes', 'vila-guaianazes', 'V1-D-514760'),
  (NULL::uuid, 'Vila Harmonia', 'vila-harmonia', 'V1-D-514761'),
  (NULL::uuid, 'Vila Higia', 'vila-higia', 'V1-D-514762'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-514763'),
  (NULL::uuid, 'Vila Joinville (Vila Xavier)', 'vila-joinville-vila-xavier', 'V1-D-514765'),
  (NULL::uuid, 'Vila José Bonifácio', 'vila-jose-bonifacio', 'V1-D-514766'),
  (NULL::uuid, 'Vila João Godói', 'vila-joao-godoi', 'V1-D-514764'),
  (NULL::uuid, 'Vila Kátia', 'vila-katia', 'V1-D-514768'),
  (NULL::uuid, 'Vila Melhado', 'vila-melhado', 'V1-D-514769'),
  (NULL::uuid, 'Vila Nice', 'vila-nice', 'V1-D-514770'),
  (NULL::uuid, 'Vila Normanda', 'vila-normanda', 'V1-D-514772'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-548682'),
  (NULL::uuid, 'Vila Nossa Senhora do Carmo', 'vila-nossa-senhora-do-carmo', 'V1-D-514774'),
  (NULL::uuid, 'Vila Oriente', 'vila-oriente', 'V1-D-514775'),
  (NULL::uuid, 'Vila Popular (Vila Xavier)', 'vila-popular-vila-xavier', 'V1-D-514776'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-514777'),
  (NULL::uuid, 'Vila Renata (Vila Xavier)', 'vila-renata-vila-xavier', 'V1-D-514778'),
  (NULL::uuid, 'Vila Santa Maria (Vila Xavier)', 'vila-santa-maria-vila-xavier', 'V1-D-514780'),
  (NULL::uuid, 'Vila Santa Marta', 'vila-santa-marta', 'V1-D-1560358'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-514781'),
  (NULL::uuid, 'Vila Santo Malara (Vila Xavier)', 'vila-santo-malara-vila-xavier', 'V1-D-514782'),
  (NULL::uuid, 'Vila Sedenho', 'vila-sedenho', 'V1-D-514783'),
  (NULL::uuid, 'Vila Standard', 'vila-standard', 'V1-D-514784'),
  (NULL::uuid, 'Vila Suconasa', 'vila-suconasa', 'V1-D-514785'),
  (NULL::uuid, 'Vila Tito de Carvalho (Vila Xavier)', 'vila-tito-de-carvalho-vila-xavier', 'V1-D-514786'),
  (NULL::uuid, 'Vila Velosa', 'vila-velosa', 'V1-D-514787'),
  (NULL::uuid, 'Vila Vieira (Vila Xavier)', 'vila-vieira-vila-xavier', 'V1-D-514788'),
  (NULL::uuid, 'Vila Xavier (Vila Xavier)', 'vila-xavier-vila-xavier', 'V1-D-514789'),
  (NULL::uuid, 'Vila Yamada', 'vila-yamada', 'V1-D-514790'),
  (NULL::uuid, 'Vila de Aracoara', 'vila-de-aracoara', 'V1-D-1558481'),
  (NULL::uuid, 'Vila do Servidor', 'vila-do-servidor', 'V1-D-514753'),
  (NULL::uuid, 'Villa Dei Fiori Residencial', 'villa-dei-fiori-residencial', 'V1-D-1560355'),
  (NULL::uuid, 'Yolanda Opice', 'yolanda-opice', 'V1-D-514791'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1560291'),
  (NULL::uuid, 'Área Rural de Araraquara', 'area-rural-de-araraquara', 'V1-D-1560189')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araras', 'SP', 'araras', 'V1-C-108913', 3503307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-514792'),
  (NULL::uuid, 'Campinho', 'campinho', 'V1-D-514793'),
  (NULL::uuid, 'Cascata', 'cascata', 'V1-D-493831'),
  (NULL::uuid, 'Center Martini', 'center-martini', 'V1-D-514794'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514795'),
  (NULL::uuid, 'Chácara Daltro', 'chacara-daltro', 'V1-D-514797'),
  (NULL::uuid, 'Chácara Heitor Villa Lobos', 'chacara-heitor-villa-lobos', 'V1-D-514798'),
  (NULL::uuid, 'Chácara Morada do Sol', 'chacara-morada-do-sol', 'V1-D-539558'),
  (NULL::uuid, 'Chácara Recreio Vila Rica', 'chacara-recreio-vila-rica', 'V1-D-553309'),
  (NULL::uuid, 'Chácaras Granja São Francisco', 'chacaras-granja-sao-francisco', 'V1-D-550226'),
  (NULL::uuid, 'Chácaras de Recreio Colina Verde', 'chacaras-de-recreio-colina-verde', 'V1-D-549348'),
  (NULL::uuid, 'Conjunto Habitacional Narciso Gomes', 'conjunto-habitacional-narciso-gomes', 'V1-D-514800'),
  (NULL::uuid, 'Desmembramento Fachini', 'desmembramento-fachini', 'V1-D-544231'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-531056'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-514801'),
  (NULL::uuid, 'Distrito Industrial III', 'distrito-industrial-iii', 'V1-D-531059'),
  (NULL::uuid, 'Distrito Industrial IV', 'distrito-industrial-iv', 'V1-D-548474'),
  (NULL::uuid, 'Distrito Industrial V', 'distrito-industrial-v', 'V1-D-550625'),
  (NULL::uuid, 'Distrito Industrial VI', 'distrito-industrial-vi', 'V1-D-550626'),
  (NULL::uuid, 'Jardim 15 de Agosto', 'jardim-15-de-agosto', 'V1-D-514851'),
  (NULL::uuid, 'Jardim 8 de Abril', 'jardim-8-de-abril', 'V1-D-514852'),
  (NULL::uuid, 'Jardim Abolição de Lourenço Dias', 'jardim-abolicao-de-lourenco-dias', 'V1-D-514802'),
  (NULL::uuid, 'Jardim Alto da Colina', 'jardim-alto-da-colina', 'V1-D-553142'),
  (NULL::uuid, 'Jardim Alto das Araras', 'jardim-alto-das-araras', 'V1-D-514803'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-514804'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-535073'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-514805'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-514815'),
  (NULL::uuid, 'Jardim Buzolin', 'jardim-buzolin', 'V1-D-514806'),
  (NULL::uuid, 'Jardim Campestre', 'jardim-campestre', 'V1-D-531057'),
  (NULL::uuid, 'Jardim Celina', 'jardim-celina', 'V1-D-514809'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-514810'),
  (NULL::uuid, 'Jardim Costa Verde', 'jardim-costa-verde', 'V1-D-543077'),
  (NULL::uuid, 'Jardim Cândida', 'jardim-candida', 'V1-D-514861'),
  (NULL::uuid, 'Jardim Dalla Costa', 'jardim-dalla-costa', 'V1-D-550610'),
  (NULL::uuid, 'Jardim Dom Bosco', 'jardim-dom-bosco', 'V1-D-535077'),
  (NULL::uuid, 'Jardim Filtro', 'jardim-filtro', 'V1-D-514816'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-535078'),
  (NULL::uuid, 'Jardim Francisco Buzolin', 'jardim-francisco-buzolin', 'V1-D-514817'),
  (NULL::uuid, 'Jardim Geny Mercatelli', 'jardim-geny-mercatelli', 'V1-D-514818'),
  (NULL::uuid, 'Jardim Haise Maria', 'jardim-haise-maria', 'V1-D-543079'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-551214'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-514820'),
  (NULL::uuid, 'Jardim José Ometto I', 'jardim-jose-ometto-i', 'V1-D-514821'),
  (NULL::uuid, 'Jardim José Ometto II', 'jardim-jose-ometto-ii', 'V1-D-514822'),
  (NULL::uuid, 'Jardim José Ometto III', 'jardim-jose-ometto-iii', 'V1-D-514823'),
  (NULL::uuid, 'Jardim José Ometto IV', 'jardim-jose-ometto-iv', 'V1-D-535069'),
  (NULL::uuid, 'Jardim José Ometto V', 'jardim-jose-ometto-v', 'V1-D-535070'),
  (NULL::uuid, 'Jardim Luiza Maria', 'jardim-luiza-maria', 'V1-D-514824'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-514825'),
  (NULL::uuid, 'Jardim Maria Lúcia', 'jardim-maria-lucia', 'V1-D-514826'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-514827'),
  (NULL::uuid, 'Jardim Monte Verde', 'jardim-monte-verde', 'V1-D-535068'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-548473'),
  (NULL::uuid, 'Jardim Mário Leite de Castro', 'jardim-mario-leite-de-castro', 'V1-D-514828'),
  (NULL::uuid, 'Jardim Nicolau', 'jardim-nicolau', 'V1-D-514829'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-514830'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-514831'),
  (NULL::uuid, 'Jardim Nova Araras', 'jardim-nova-araras', 'V1-D-514832'),
  (NULL::uuid, 'Jardim Nova Cândida', 'jardim-nova-candida', 'V1-D-514833'),
  (NULL::uuid, 'Jardim Nova Europa', 'jardim-nova-europa', 'V1-D-543080'),
  (NULL::uuid, 'Jardim Nova Olinda', 'jardim-nova-olinda', 'V1-D-514834'),
  (NULL::uuid, 'Jardim Nova Suiça', 'jardim-nova-suica', 'V1-D-514835'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-543082'),
  (NULL::uuid, 'Jardim Ouro Verde II', 'jardim-ouro-verde-ii', 'V1-D-535075'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-514837'),
  (NULL::uuid, 'Jardim Portal do Parque', 'jardim-portal-do-parque', 'V1-D-551208'),
  (NULL::uuid, 'Jardim Presidente Tancredo Neves', 'jardim-presidente-tancredo-neves', 'V1-D-514838'),
  (NULL::uuid, 'Jardim Residencial Alvorada', 'jardim-residencial-alvorada', 'V1-D-535066'),
  (NULL::uuid, 'Jardim Residencial Flamboyant', 'jardim-residencial-flamboyant', 'V1-D-550609'),
  (NULL::uuid, 'Jardim Residencial Itapuã', 'jardim-residencial-itapua', 'V1-D-514839'),
  (NULL::uuid, 'Jardim Residencial Lago Azul', 'jardim-residencial-lago-azul', 'V1-D-551761'),
  (NULL::uuid, 'Jardim Residencial Pedras Preciosas', 'jardim-residencial-pedras-preciosas', 'V1-D-543074'),
  (NULL::uuid, 'Jardim Rollo', 'jardim-rollo', 'V1-D-514840'),
  (NULL::uuid, 'Jardim Rosana', 'jardim-rosana', 'V1-D-514841'),
  (NULL::uuid, 'Jardim Samantha', 'jardim-samantha', 'V1-D-539559'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-552669'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-514842'),
  (NULL::uuid, 'Jardim Santa Efigênia', 'jardim-santa-efigenia', 'V1-D-543083'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-514843'),
  (NULL::uuid, 'Jardim Santa Olívia II', 'jardim-santa-olivia-ii', 'V1-D-549349'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-514844'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-543076'),
  (NULL::uuid, 'Jardim Sobradinho', 'jardim-sobradinho', 'V1-D-514848'),
  (NULL::uuid, 'Jardim Sobradinho e Furnas', 'jardim-sobradinho-e-furnas', 'V1-D-553315'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-550584'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-514845'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-514846'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-514847'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-535074'),
  (NULL::uuid, 'Jardim Tarumã', 'jardim-taruma', 'V1-D-514849'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-514850'),
  (NULL::uuid, 'Jardim da Colina', 'jardim-da-colina', 'V1-D-553082'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-514811'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-543078'),
  (NULL::uuid, 'Jardim das Nações II', 'jardim-das-nacoes-ii', 'V1-D-543075'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-514812'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-550368'),
  (NULL::uuid, 'Jardim dos Eucalíptos', 'jardim-dos-eucaliptos', 'V1-D-514813'),
  (NULL::uuid, 'Jardim dos Ypês', 'jardim-dos-ypes', 'V1-D-514814'),
  (NULL::uuid, 'Jardins de Samantha II', 'jardins-de-samantha-ii', 'V1-D-553560'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-514853'),
  (NULL::uuid, 'Parque Cidade Jardim', 'parque-cidade-jardim', 'V1-D-514854'),
  (NULL::uuid, 'Parque Dom Pedro', 'parque-dom-pedro', 'V1-D-535071'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-514856'),
  (NULL::uuid, 'Parque Santa Cândida', 'parque-santa-candida', 'V1-D-514857'),
  (NULL::uuid, 'Parque Terras de Santa Olívia', 'parque-terras-de-santa-olivia', 'V1-D-535076'),
  (NULL::uuid, 'Parque Tiradentes', 'parque-tiradentes', 'V1-D-514858'),
  (NULL::uuid, 'Parque das Árvores', 'parque-das-arvores', 'V1-D-514855'),
  (NULL::uuid, 'Residencial Bosque de Versalles', 'residencial-bosque-de-versalles', 'V1-D-514859'),
  (NULL::uuid, 'Residencial Santa Mônica', 'residencial-santa-monica', 'V1-D-550634'),
  (NULL::uuid, 'Residêncial Morada do Sol', 'residencial-morada-do-sol', 'V1-D-535067'),
  (NULL::uuid, 'Sítios de Recreio Independência', 'sitios-de-recreio-independencia', 'V1-D-550815'),
  (NULL::uuid, 'Vila Bressan', 'vila-bressan', 'V1-D-514860'),
  (NULL::uuid, 'Vila Candinha', 'vila-candinha', 'V1-D-550816'),
  (NULL::uuid, 'Vila Dona Rosa Zurita', 'vila-dona-rosa-zurita', 'V1-D-514862'),
  (NULL::uuid, 'Vila Europa', 'vila-europa', 'V1-D-514863'),
  (NULL::uuid, 'Vila Madalena de Canossa', 'vila-madalena-de-canossa', 'V1-D-514864'),
  (NULL::uuid, 'Vila Michelin', 'vila-michelin', 'V1-D-514865'),
  (NULL::uuid, 'Vila Pastorello', 'vila-pastorello', 'V1-D-514866'),
  (NULL::uuid, 'Vila Queiroz', 'vila-queiroz', 'V1-D-514867'),
  (NULL::uuid, 'Vila Rodini', 'vila-rodini', 'V1-D-514868'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-514869'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-514870')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arco-Íris/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arco-Íris', 'SP', 'arco-iris', 'V1-C-108916', 3503356, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535534')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503356
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arealva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arealva', 'SP', 'arealva', 'V1-C-108917', 3503406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535643'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-1557875'),
  (NULL::uuid, 'Santa Izabel', 'santa-izabel', 'V1-D-551209')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Areias/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Areias', 'SP', 'areias', 'V1-C-108918', 3503505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535540')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Areiópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Areiópolis', 'SP', 'areiopolis', 'V1-C-108919', 3503604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535579')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ariranha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ariranha', 'SP', 'ariranha', 'V1-C-108920', 3503703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535795')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Artur Nogueira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Artur Nogueira', 'SP', 'artur-nogueira', 'V1-C-108923', 3503802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496474'),
  (NULL::uuid, 'Jardim Arrivabene III', 'jardim-arrivabene-iii', 'V1-D-493139'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-493830'),
  (NULL::uuid, 'Jardim Rezek II', 'jardim-rezek-ii', 'V1-D-493829'),
  (NULL::uuid, 'Jardim Ricardo Duzzi', 'jardim-ricardo-duzzi', 'V1-D-491133'),
  (NULL::uuid, 'Jardim Sacilotto I', 'jardim-sacilotto-i', 'V1-D-493343'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-493618'),
  (NULL::uuid, 'Jardim de Fáveri', 'jardim-de-faveri', 'V1-D-492054'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-491532'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-492511'),
  (NULL::uuid, 'Parque Industrial Batistela', 'parque-industrial-batistela', 'V1-D-491721'),
  (NULL::uuid, 'Petrolina', 'petrolina', 'V1-D-493342'),
  (NULL::uuid, 'Santa Cruz Boa Vista', 'santa-cruz-boa-vista', 'V1-D-495279'),
  (NULL::uuid, 'Sítio Novo', 'sitio-novo', 'V1-D-491213'),
  (NULL::uuid, 'Vila Queiroz', 'vila-queiroz', 'V1-D-535557'),
  (NULL::uuid, 'Wada', 'wada', 'V1-D-492986')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arujá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arujá', 'SP', 'aruja', 'V1-C-108924', 3503901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aruja Center Ville', 'aruja-center-ville', 'V1-D-490861'),
  (NULL::uuid, 'Arujamerica', 'arujamerica', 'V1-D-492972'),
  (NULL::uuid, 'Arujazinho I', 'arujazinho-i', 'V1-D-1558722'),
  (NULL::uuid, 'Arujazinho II', 'arujazinho-ii', 'V1-D-1558723'),
  (NULL::uuid, 'Arujazinho III', 'arujazinho-iii', 'V1-D-1558724'),
  (NULL::uuid, 'Arujazinho IV', 'arujazinho-iv', 'V1-D-492970'),
  (NULL::uuid, 'Arujázinho I, II e III', 'arujazinho-i-ii-e-iii', 'V1-D-1558730'),
  (NULL::uuid, 'Bairro dos Fontes', 'bairro-dos-fontes', 'V1-D-490993'),
  (NULL::uuid, 'Canjicas', 'canjicas', 'V1-D-491858'),
  (NULL::uuid, 'Caputera', 'caputera', 'V1-D-493011'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530736'),
  (NULL::uuid, 'Centro Industrial', 'centro-industrial', 'V1-D-490860'),
  (NULL::uuid, 'Centro Residencial', 'centro-residencial', 'V1-D-490994'),
  (NULL::uuid, 'Chácara Bananal', 'chacara-bananal', 'V1-D-491375'),
  (NULL::uuid, 'Chácara Copaco', 'chacara-copaco', 'V1-D-492969'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-492959'),
  (NULL::uuid, 'Chácaras Vista Alegre', 'chacaras-vista-alegre', 'V1-D-491262'),
  (NULL::uuid, 'Cidade Nova Arujá', 'cidade-nova-aruja', 'V1-D-492968'),
  (NULL::uuid, 'Condomínio Arujazinho III', 'condominio-arujazinho-iii', 'V1-D-492369'),
  (NULL::uuid, 'Condomínio Arujá 5', 'condominio-aruja-5', 'V1-D-493059'),
  (NULL::uuid, 'Condomínio Arujá Country Club', 'condominio-aruja-country-club', 'V1-D-492971'),
  (NULL::uuid, 'Fazenda Velha', 'fazenda-velha', 'V1-D-490859'),
  (NULL::uuid, 'Granja Urupês', 'granja-urupes', 'V1-D-491854'),
  (NULL::uuid, 'Jardim Arujá', 'jardim-aruja', 'V1-D-491855'),
  (NULL::uuid, 'Jardim Cerejeiras', 'jardim-cerejeiras', 'V1-D-1558728'),
  (NULL::uuid, 'Jardim Cury', 'jardim-cury', 'V1-D-491856'),
  (NULL::uuid, 'Jardim Fazenda Rincão', 'jardim-fazenda-rincao', 'V1-D-492911'),
  (NULL::uuid, 'Jardim Florenca', 'jardim-florenca', 'V1-D-314694'),
  (NULL::uuid, 'Jardim Imperial Hills III', 'jardim-imperial-hills-iii', 'V1-D-491372'),
  (NULL::uuid, 'Jardim Jóia', 'jardim-joia', 'V1-D-491509'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-490752'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-492967'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-491374'),
  (NULL::uuid, 'Jardim Renata', 'jardim-renata', 'V1-D-492958'),
  (NULL::uuid, 'Jardim Rincão', 'jardim-rincao', 'V1-D-491852'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-492966'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-492965'),
  (NULL::uuid, 'Jardim Tupi', 'jardim-tupi', 'V1-D-492957'),
  (NULL::uuid, 'Jordanópolis', 'jordanopolis', 'V1-D-492964'),
  (NULL::uuid, 'Mirante', 'mirante', 'V1-D-491853'),
  (NULL::uuid, 'Parque Jacarandás', 'parque-jacarandas', 'V1-D-492963'),
  (NULL::uuid, 'Parque Maringá', 'parque-maringa', 'V1-D-491052'),
  (NULL::uuid, 'Parque Nossa Senhora do Carmo', 'parque-nossa-senhora-do-carmo', 'V1-D-492962'),
  (NULL::uuid, 'Parque Rodrigo Barreto', 'parque-rodrigo-barreto', 'V1-D-495128'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-491857'),
  (NULL::uuid, 'Perová', 'perova', 'V1-D-492334'),
  (NULL::uuid, 'Portão', 'portao', 'V1-D-491373'),
  (NULL::uuid, 'Pólo Industrial', 'polo-industrial', 'V1-D-492545'),
  (NULL::uuid, 'Retiro', 'retiro', 'V1-D-491851'),
  (NULL::uuid, 'São Bento', 'sao-bento', 'V1-D-491859'),
  (NULL::uuid, 'Sítio dos Fernandes', 'sitio-dos-fernandes', 'V1-D-491281'),
  (NULL::uuid, 'Vila Pilar', 'vila-pilar', 'V1-D-492961'),
  (NULL::uuid, 'Vila Riman', 'vila-riman', 'V1-D-490816')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aspásia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aspásia', 'SP', 'aspasia', 'V1-C-108925', 3503950, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537490')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3503950
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Assis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Assis', 'SP', 'assis', 'V1-C-108926', 3504008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-514871'),
  (NULL::uuid, 'BNH', 'bnh', 'V1-D-514873'),
  (NULL::uuid, 'CDA', 'cda', 'V1-D-514874'),
  (NULL::uuid, 'CDA 3', 'cda-3', 'V1-D-514876'),
  (NULL::uuid, 'Cdhu', 'cdhu', 'V1-D-535881'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514877'),
  (NULL::uuid, 'Centro de Desenvolvimento de Assis', 'centro-de-desenvolvimento-de-assis', 'V1-D-553435'),
  (NULL::uuid, 'Chácara Alvorada', 'chacara-alvorada', 'V1-D-514879'),
  (NULL::uuid, 'Chácara das Rosas', 'chacara-das-rosas', 'V1-D-514880'),
  (NULL::uuid, 'Conjunto Habitacional Assis IV', 'conjunto-habitacional-assis-iv', 'V1-D-514882'),
  (NULL::uuid, 'Conjunto Habitacional Irmã Catarina', 'conjunto-habitacional-irma-catarina', 'V1-D-514884'),
  (NULL::uuid, 'Conjunto Habitacional Nelson Marcondes', 'conjunto-habitacional-nelson-marcondes', 'V1-D-514885'),
  (NULL::uuid, 'D''Ville Residencial', 'dville-residencial', 'V1-D-550611'),
  (NULL::uuid, 'Jardim 3 Américas I', 'jardim-3-americas-i', 'V1-D-514900'),
  (NULL::uuid, 'Jardim 3 Américas II', 'jardim-3-americas-ii', 'V1-D-514901'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-551278'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-514887'),
  (NULL::uuid, 'Jardim Amaury', 'jardim-amaury', 'V1-D-514888'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-514889'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-514890'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-514891'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-514892'),
  (NULL::uuid, 'Jardim Faria', 'jardim-faria', 'V1-D-514893'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-535829'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-535840'),
  (NULL::uuid, 'Jardim Nova Olinda', 'jardim-nova-olinda', 'V1-D-550614'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-514895'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-514896'),
  (NULL::uuid, 'Jardim Santa Amélia', 'jardim-santa-amelia', 'V1-D-514897'),
  (NULL::uuid, 'Jardim São Nicolau', 'jardim-sao-nicolau', 'V1-D-514898'),
  (NULL::uuid, 'Jardim Taquaral', 'jardim-taquaral', 'V1-D-514899'),
  (NULL::uuid, 'Nova Assis', 'nova-assis', 'V1-D-535890'),
  (NULL::uuid, 'Núcleo Habitacional Dirceu Gomes Cervilha', 'nucleo-habitacional-dirceu-gomes-cervilha', 'V1-D-514902'),
  (NULL::uuid, 'Park Residencial Colinas', 'park-residencial-colinas', 'V1-D-554492'),
  (NULL::uuid, 'Parque Acácias', 'parque-acacias', 'V1-D-535896'),
  (NULL::uuid, 'Parque Universitário', 'parque-universitario', 'V1-D-514905'),
  (NULL::uuid, 'Parque das Acácias', 'parque-das-acacias', 'V1-D-514903'),
  (NULL::uuid, 'Parque das Flores', 'parque-das-flores', 'V1-D-514904'),
  (NULL::uuid, 'Patrimônio Bispado', 'patrimonio-bispado', 'V1-D-535894'),
  (NULL::uuid, 'Posto Modelo', 'posto-modelo', 'V1-D-514906'),
  (NULL::uuid, 'Quinta dos Flamboyants', 'quinta-dos-flamboyants', 'V1-D-514907'),
  (NULL::uuid, 'Residencial Esmeralda Park', 'residencial-esmeralda-park', 'V1-D-554493'),
  (NULL::uuid, 'San Fernando Valley', 'san-fernando-valley', 'V1-D-514908'),
  (NULL::uuid, 'Vila Adileta', 'vila-adileta', 'V1-D-514909'),
  (NULL::uuid, 'Vila Arlindo Luz', 'vila-arlindo-luz', 'V1-D-514910'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-514911'),
  (NULL::uuid, 'Vila Brasileira', 'vila-brasileira', 'V1-D-514912'),
  (NULL::uuid, 'Vila Cambuí', 'vila-cambui', 'V1-D-514914'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-514915'),
  (NULL::uuid, 'Vila Central', 'vila-central', 'V1-D-514916'),
  (NULL::uuid, 'Vila Claudia', 'vila-claudia', 'V1-D-514917'),
  (NULL::uuid, 'Vila Clementina', 'vila-clementina', 'V1-D-514918'),
  (NULL::uuid, 'Vila Ebenezer', 'vila-ebenezer', 'V1-D-514920'),
  (NULL::uuid, 'Vila Fabiano', 'vila-fabiano', 'V1-D-514921'),
  (NULL::uuid, 'Vila Fiuza', 'vila-fiuza', 'V1-D-514922'),
  (NULL::uuid, 'Vila Fortuna', 'vila-fortuna', 'V1-D-514923'),
  (NULL::uuid, 'Vila Funari', 'vila-funari', 'V1-D-514924'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-514926'),
  (NULL::uuid, 'Vila Jardim Aeroporto', 'vila-jardim-aeroporto', 'V1-D-514886'),
  (NULL::uuid, 'Vila Lúcia Maria', 'vila-lucia-maria', 'V1-D-514927'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-514928'),
  (NULL::uuid, 'Vila Maria Izabel', 'vila-maria-izabel', 'V1-D-514929'),
  (NULL::uuid, 'Vila Marialves', 'vila-marialves', 'V1-D-514930'),
  (NULL::uuid, 'Vila Mercedes', 'vila-mercedes', 'V1-D-514931'),
  (NULL::uuid, 'Vila Moraes Pinto', 'vila-moraes-pinto', 'V1-D-514932'),
  (NULL::uuid, 'Vila Nova Florínea', 'vila-nova-florinea', 'V1-D-514933'),
  (NULL::uuid, 'Vila Nova Santana', 'vila-nova-santana', 'V1-D-514934'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-514935'),
  (NULL::uuid, 'Vila Orestes', 'vila-orestes', 'V1-D-514936'),
  (NULL::uuid, 'Vila Ouro Verde', 'vila-ouro-verde', 'V1-D-514937'),
  (NULL::uuid, 'Vila Palhares', 'vila-palhares', 'V1-D-514938'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-514939'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-514941'),
  (NULL::uuid, 'Vila Prudenciana', 'vila-prudenciana', 'V1-D-514942'),
  (NULL::uuid, 'Vila Ribeiro', 'vila-ribeiro', 'V1-D-514943'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-514944'),
  (NULL::uuid, 'Vila Rosangela', 'vila-rosangela', 'V1-D-514945'),
  (NULL::uuid, 'Vila Santa Cecília', 'vila-santa-cecilia', 'V1-D-514946'),
  (NULL::uuid, 'Vila Santa Elisa', 'vila-santa-elisa', 'V1-D-514947'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-514948'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-514949'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-514950'),
  (NULL::uuid, 'Vila Silvestre', 'vila-silvestre', 'V1-D-514955'),
  (NULL::uuid, 'Vila Soubhie', 'vila-soubhie', 'V1-D-514956'),
  (NULL::uuid, 'Vila Souza', 'vila-souza', 'V1-D-514957'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-514951'),
  (NULL::uuid, 'Vila São Cristóvão', 'vila-sao-cristovao', 'V1-D-514952'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-514954'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-514953'),
  (NULL::uuid, 'Vila Triângulo', 'vila-triangulo', 'V1-D-514960'),
  (NULL::uuid, 'Vila Tênis Clube', 'vila-tenis-clube', 'V1-D-514958'),
  (NULL::uuid, 'Vila Xavier', 'vila-xavier', 'V1-D-514961'),
  (NULL::uuid, 'Vila Zulmira', 'vila-zulmira', 'V1-D-514962'),
  (NULL::uuid, 'Vila dos Comerciários', 'vila-dos-comerciarios', 'V1-D-514919'),
  (NULL::uuid, 'Vl Glória', 'vl-gloria', 'V1-D-514963'),
  (NULL::uuid, 'Água do Pavão', 'agua-do-pavao', 'V1-D-514872')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Atibaia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Atibaia', 'SP', 'atibaia', 'V1-C-108928', 3504107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alpes de Atibaia', 'alpes-de-atibaia', 'V1-D-514965'),
  (NULL::uuid, 'Altos da Floresta', 'altos-da-floresta', 'V1-D-552007'),
  (NULL::uuid, 'Alvinópolis', 'alvinopolis', 'V1-D-514966'),
  (NULL::uuid, 'Atibaia Belvedere', 'atibaia-belvedere', 'V1-D-514967'),
  (NULL::uuid, 'Atibaia Jardim', 'atibaia-jardim', 'V1-D-514968'),
  (NULL::uuid, 'Atibaia Vista da Montanha', 'atibaia-vista-da-montanha', 'V1-D-514969'),
  (NULL::uuid, 'Bairro dos Pires', 'bairro-dos-pires', 'V1-D-495341'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-554668'),
  (NULL::uuid, 'Bosque dos Eucalíptos', 'bosque-dos-eucaliptos', 'V1-D-514972'),
  (NULL::uuid, 'CTB', 'ctb', 'V1-D-550570'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-555154'),
  (NULL::uuid, 'Caetetuba', 'caetetuba', 'V1-D-514975'),
  (NULL::uuid, 'Campininha', 'campininha', 'V1-D-492035'),
  (NULL::uuid, 'Campos de Atibaia', 'campos-de-atibaia', 'V1-D-552392'),
  (NULL::uuid, 'Casas Populares', 'casas-populares', 'V1-D-550302'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514978'),
  (NULL::uuid, 'Chácara Brisa da serra', 'chacara-brisa-da-serra', 'V1-D-552394'),
  (NULL::uuid, 'Chácara Parque São Pedro', 'chacara-parque-sao-pedro', 'V1-D-555263'),
  (NULL::uuid, 'Chácara da Colina', 'chacara-da-colina', 'V1-D-554909'),
  (NULL::uuid, 'Chácara do Camilo', 'chacara-do-camilo', 'V1-D-514982'),
  (NULL::uuid, 'Chácaras Fernão Dias', 'chacaras-fernao-dias', 'V1-D-514987'),
  (NULL::uuid, 'Chácaras Maringá', 'chacaras-maringa', 'V1-D-514990'),
  (NULL::uuid, 'Chácaras Pizelli', 'chacaras-pizelli', 'V1-D-514996'),
  (NULL::uuid, 'Chácaras Recreativas Bemge', 'chacaras-recreativas-bemge', 'V1-D-1557484'),
  (NULL::uuid, 'Cidade Satélite', 'cidade-satelite', 'V1-D-515001'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-515002'),
  (NULL::uuid, 'Condominio Quintas da Boa Vista', 'condominio-quintas-da-boa-vista', 'V1-D-1558030'),
  (NULL::uuid, 'Condomínio Aclimação', 'condominio-aclimacao', 'V1-D-490741'),
  (NULL::uuid, 'Condomínio Atibaia Park II', 'condominio-atibaia-park-ii', 'V1-D-1557879'),
  (NULL::uuid, 'Condomínio Buona Vita', 'condominio-buona-vita', 'V1-D-1557887'),
  (NULL::uuid, 'Condomínio Buona Vita Atibaia I', 'condominio-buona-vita-atibaia-i', 'V1-D-1557888'),
  (NULL::uuid, 'Condomínio Buona Vita Atibaia II', 'condominio-buona-vita-atibaia-ii', 'V1-D-1557889'),
  (NULL::uuid, 'Condomínio Buona Vita Gold', 'condominio-buona-vita-gold', 'V1-D-1557890'),
  (NULL::uuid, 'Condomínio Figueira Garden', 'condominio-figueira-garden', 'V1-D-491408'),
  (NULL::uuid, 'Condomínio Grêmio Lynce', 'condominio-gremio-lynce', 'V1-D-490739'),
  (NULL::uuid, 'Condomínio Palavra da Vida', 'condominio-palavra-da-vida', 'V1-D-490738'),
  (NULL::uuid, 'Condomínio Parque das Garças I', 'condominio-parque-das-garcas-i', 'V1-D-550840'),
  (NULL::uuid, 'Condomínio Parque das Garças II', 'condominio-parque-das-garcas-ii', 'V1-D-490737'),
  (NULL::uuid, 'Condomínio Portal dos Nobres', 'condominio-portal-dos-nobres', 'V1-D-491407'),
  (NULL::uuid, 'Condomínio Residencial Reserva Ecológica Atibaia', 'condominio-residencial-reserva-ecologica-atibaia', 'V1-D-1557878'),
  (NULL::uuid, 'Condomínio Residencial Reserva de Atibaia', 'condominio-residencial-reserva-de-atibaia', 'V1-D-1557877'),
  (NULL::uuid, 'Condomínio Residencial Água Verde', 'condominio-residencial-agua-verde', 'V1-D-1558047'),
  (NULL::uuid, 'Condomínio Serra da Estrela', 'condominio-serra-da-estrela', 'V1-D-556795'),
  (NULL::uuid, 'Condomínio Terras da Fazenda Santana', 'condominio-terras-da-fazenda-santana', 'V1-D-490735'),
  (NULL::uuid, 'Condomínio Terras de Atibaia I', 'condominio-terras-de-atibaia-i', 'V1-D-1557891'),
  (NULL::uuid, 'Condomínio da Represa', 'condominio-da-represa', 'V1-D-551175'),
  (NULL::uuid, 'Conjunto Habitacional José Barnet Y Vives', 'conjunto-habitacional-jose-barnet-y-vives', 'V1-D-553506'),
  (NULL::uuid, 'Estância Lynce', 'estancia-lynce', 'V1-D-490740'),
  (NULL::uuid, 'Estância Parque de Atibaia', 'estancia-parque-de-atibaia', 'V1-D-515009'),
  (NULL::uuid, 'Estância San Remo', 'estancia-san-remo', 'V1-D-550443'),
  (NULL::uuid, 'Estância Santa Maria do Laranjal', 'estancia-santa-maria-do-laranjal', 'V1-D-515011'),
  (NULL::uuid, 'Estância Santa Maria do Portão', 'estancia-santa-maria-do-portao', 'V1-D-515012'),
  (NULL::uuid, 'Fazenda do Tanque', 'fazenda-do-tanque', 'V1-D-515013'),
  (NULL::uuid, 'Guaxinduva', 'guaxinduva', 'V1-D-548712'),
  (NULL::uuid, 'Iara', 'iara', 'V1-D-556254'),
  (NULL::uuid, 'Itapetinga', 'itapetinga', 'V1-D-1557483'),
  (NULL::uuid, 'Itapetininga', 'itapetininga', 'V1-D-551217'),
  (NULL::uuid, 'Jardim Alvinópolis', 'jardim-alvinopolis', 'V1-D-515027'),
  (NULL::uuid, 'Jardim Alvinópolis II', 'jardim-alvinopolis-ii', 'V1-D-550304'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-515015'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-515016'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-515018'),
  (NULL::uuid, 'Jardim Brisa', 'jardim-brisa', 'V1-D-553278'),
  (NULL::uuid, 'Jardim Brogotá', 'jardim-brogota', 'V1-D-515020'),
  (NULL::uuid, 'Jardim Cambarás', 'jardim-cambaras', 'V1-D-515021'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-515022'),
  (NULL::uuid, 'Jardim Cilar', 'jardim-cilar', 'V1-D-515023'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-549790'),
  (NULL::uuid, 'Jardim Eneide', 'jardim-eneide', 'V1-D-515034'),
  (NULL::uuid, 'Jardim Estância Brasil', 'jardim-estancia-brasil', 'V1-D-515036'),
  (NULL::uuid, 'Jardim Flamboyant-B', 'jardim-flamboyant-b', 'V1-D-515038'),
  (NULL::uuid, 'Jardim Floresta', 'jardim-floresta', 'V1-D-515039'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-515040'),
  (NULL::uuid, 'Jardim Itaperi', 'jardim-itaperi', 'V1-D-549893'),
  (NULL::uuid, 'Jardim Jaraguá', 'jardim-jaragua', 'V1-D-515042'),
  (NULL::uuid, 'Jardim Kanimar', 'jardim-kanimar', 'V1-D-515043'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-515044'),
  (NULL::uuid, 'Jardim Maristela', 'jardim-maristela', 'V1-D-515045'),
  (NULL::uuid, 'Jardim Maristela II', 'jardim-maristela-ii', 'V1-D-550405'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-550335'),
  (NULL::uuid, 'Jardim Paraíso da Usina', 'jardim-paraiso-da-usina', 'V1-D-549461'),
  (NULL::uuid, 'Jardim Paraíso do Tanque', 'jardim-paraiso-do-tanque', 'V1-D-515051'),
  (NULL::uuid, 'Jardim Parque Real Atibaia', 'jardim-parque-real-atibaia', 'V1-D-515052'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-515053'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-515054'),
  (NULL::uuid, 'Jardim Planalto do Tanque', 'jardim-planalto-do-tanque', 'V1-D-553286'),
  (NULL::uuid, 'Jardim Residencial Santa Luiza', 'jardim-residencial-santa-luiza', 'V1-D-548713'),
  (NULL::uuid, 'Jardim Roseli', 'jardim-roseli', 'V1-D-549627'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-515057'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-515058'),
  (NULL::uuid, 'Jardim Shangri-Lá', 'jardim-shangri-la', 'V1-D-515063'),
  (NULL::uuid, 'Jardim Siriema', 'jardim-siriema', 'V1-D-515064'),
  (NULL::uuid, 'Jardim Solaris', 'jardim-solaris', 'V1-D-515065'),
  (NULL::uuid, 'Jardim Suely', 'jardim-suely', 'V1-D-515066'),
  (NULL::uuid, 'Jardim Suiça', 'jardim-suica', 'V1-D-551139'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-556430'),
  (NULL::uuid, 'Jardim São Bento do Tanque', 'jardim-sao-bento-do-tanque', 'V1-D-515060'),
  (NULL::uuid, 'Jardim São Felipe', 'jardim-sao-felipe', 'V1-D-552391'),
  (NULL::uuid, 'Jardim Tapajós', 'jardim-tapajos', 'V1-D-554908'),
  (NULL::uuid, 'Jardim Terceiro Centenário', 'jardim-terceiro-centenario', 'V1-D-550573'),
  (NULL::uuid, 'Jardim das Cerejeiras', 'jardim-das-cerejeiras', 'V1-D-515025'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-515026'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-550303'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-515029'),
  (NULL::uuid, 'Jardim do Trevo', 'jardim-do-trevo', 'V1-D-550572'),
  (NULL::uuid, 'Jardim dos Cambaras', 'jardim-dos-cambaras', 'V1-D-515032'),
  (NULL::uuid, 'Jardim dos Pinheiros', 'jardim-dos-pinheiros', 'V1-D-515033'),
  (NULL::uuid, 'Laranja Azeda', 'laranja-azeda', 'V1-D-548545'),
  (NULL::uuid, 'Loanda', 'loanda', 'V1-D-515073'),
  (NULL::uuid, 'Loteamento Atibaia Park I', 'loteamento-atibaia-park-i', 'V1-D-491409'),
  (NULL::uuid, 'Loteamento Chácara Val Paraiso', 'loteamento-chacara-val-paraiso', 'V1-D-1557485'),
  (NULL::uuid, 'Loteamento Green Ville', 'loteamento-green-ville', 'V1-D-556762'),
  (NULL::uuid, 'Loteamento Loanda', 'loteamento-loanda', 'V1-D-515135'),
  (NULL::uuid, 'Loteamento Quadra dos Príncipes', 'loteamento-quadra-dos-principes', 'V1-D-554669'),
  (NULL::uuid, 'Loteamento Retiro Recanto Tranquilo', 'loteamento-retiro-recanto-tranquilo', 'V1-D-515109'),
  (NULL::uuid, 'Loteamento Vale das Flores', 'loteamento-vale-das-flores', 'V1-D-549709'),
  (NULL::uuid, 'Marmeleiro', 'marmeleiro', 'V1-D-549758'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-555646'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-556253'),
  (NULL::uuid, 'Nirvana Parque Residencial', 'nirvana-parque-residencial', 'V1-D-490719'),
  (NULL::uuid, 'Nova Atibaia', 'nova-atibaia', 'V1-D-490829'),
  (NULL::uuid, 'Nova Cerejeira', 'nova-cerejeira', 'V1-D-553354'),
  (NULL::uuid, 'Nova Gardênia', 'nova-gardenia', 'V1-D-515079'),
  (NULL::uuid, 'Panorama Parque Residencial', 'panorama-parque-residencial', 'V1-D-515080'),
  (NULL::uuid, 'Parque Arco Iris', 'parque-arco-iris', 'V1-D-548467'),
  (NULL::uuid, 'Parque Fernão Dias', 'parque-fernao-dias', 'V1-D-515091'),
  (NULL::uuid, 'Parque Piracema', 'parque-piracema', 'V1-D-552211'),
  (NULL::uuid, 'Parque Residencial Itaguaçu', 'parque-residencial-itaguacu', 'V1-D-515096'),
  (NULL::uuid, 'Parque Residencial Shambala II', 'parque-residencial-shambala-ii', 'V1-D-1557883'),
  (NULL::uuid, 'Parque Residencial Shambala III', 'parque-residencial-shambala-iii', 'V1-D-1557884'),
  (NULL::uuid, 'Parque Residential Shambala I', 'parque-residential-shambala-i', 'V1-D-1557882'),
  (NULL::uuid, 'Parque Rio Abaixo', 'parque-rio-abaixo', 'V1-D-515097'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-515088'),
  (NULL::uuid, 'Parque dos Coqueiros', 'parque-dos-coqueiros', 'V1-D-515090'),
  (NULL::uuid, 'Pau Arcado', 'pau-arcado', 'V1-D-552393'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-491866'),
  (NULL::uuid, 'Pinheiral I', 'pinheiral-i', 'V1-D-515100'),
  (NULL::uuid, 'Pinheiral II', 'pinheiral-ii', 'V1-D-515101'),
  (NULL::uuid, 'Planalto Atibaia', 'planalto-atibaia', 'V1-D-549441'),
  (NULL::uuid, 'Ponte', 'ponte', 'V1-D-550571'),
  (NULL::uuid, 'Ponte Alta', 'ponte-alta', 'V1-D-537596'),
  (NULL::uuid, 'Portão', 'portao', 'V1-D-550430'),
  (NULL::uuid, 'Pousada Paiol', 'pousada-paiol', 'V1-D-1557886'),
  (NULL::uuid, 'Quinta Verdes de Atibaia', 'quinta-verdes-de-atibaia', 'V1-D-515105'),
  (NULL::uuid, 'Rancho Maringá II', 'rancho-maringa-ii', 'V1-D-490736'),
  (NULL::uuid, 'Recanto dos Palmares', 'recanto-dos-palmares', 'V1-D-515108'),
  (NULL::uuid, 'Recreio Estoril', 'recreio-estoril', 'V1-D-515110'),
  (NULL::uuid, 'Recreio Maristela', 'recreio-maristela', 'V1-D-515111'),
  (NULL::uuid, 'Recreio São Vicente', 'recreio-sao-vicente', 'V1-D-552212'),
  (NULL::uuid, 'Refúgio', 'refugio', 'V1-D-515113'),
  (NULL::uuid, 'Residencial Green Ville', 'residencial-green-ville', 'V1-D-1557892'),
  (NULL::uuid, 'Residencial Horto Ivan', 'residencial-horto-ivan', 'V1-D-1557885'),
  (NULL::uuid, 'Ressaca', 'ressaca', 'V1-D-546682'),
  (NULL::uuid, 'Retiro das Fontes', 'retiro-das-fontes', 'V1-D-515115'),
  (NULL::uuid, 'Ribeirão dos Porcos', 'ribeirao-dos-porcos', 'V1-D-550404'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-1557876'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-552657'),
  (NULL::uuid, 'Rosário', 'rosario', 'V1-D-549274'),
  (NULL::uuid, 'Samambaia Parque Residencial', 'samambaia-parque-residencial', 'V1-D-549623'),
  (NULL::uuid, 'San Fernando Valley', 'san-fernando-valley', 'V1-D-550403'),
  (NULL::uuid, 'Tanque', 'tanque', 'V1-D-548708'),
  (NULL::uuid, 'Terra Preta', 'terra-preta', 'V1-D-494476'),
  (NULL::uuid, 'Usina', 'usina', 'V1-D-490830'),
  (NULL::uuid, 'Vale das Flores', 'vale-das-flores', 'V1-D-515122'),
  (NULL::uuid, 'Vale dos Pinheiros', 'vale-dos-pinheiros', 'V1-D-515123'),
  (NULL::uuid, 'Vila Boa Esperança', 'vila-boa-esperanca', 'V1-D-550484'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-515125'),
  (NULL::uuid, 'Vila Dom Pedro', 'vila-dom-pedro', 'V1-D-515132'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-551264'),
  (NULL::uuid, 'Vila Esperia ou Giglio', 'vila-esperia-ou-giglio', 'V1-D-551140'),
  (NULL::uuid, 'Vila Gardênia', 'vila-gardenia', 'V1-D-549535'),
  (NULL::uuid, 'Vila Helena', 'vila-helena', 'V1-D-551009'),
  (NULL::uuid, 'Vila Junqueira', 'vila-junqueira', 'V1-D-550336'),
  (NULL::uuid, 'Vila Mira', 'vila-mira', 'V1-D-551213'),
  (NULL::uuid, 'Vila Olga', 'vila-olga', 'V1-D-556279'),
  (NULL::uuid, 'Vila Petrópolis', 'vila-petropolis', 'V1-D-515141'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-548674'),
  (NULL::uuid, 'Vila Salles', 'vila-salles', 'V1-D-552183'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-515144'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-550483'),
  (NULL::uuid, 'Vila Santista', 'vila-santista', 'V1-D-515145'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-550312'),
  (NULL::uuid, 'Vila Thais', 'vila-thais', 'V1-D-515147'),
  (NULL::uuid, 'Vila Vomero', 'vila-vomero', 'V1-D-1557881'),
  (NULL::uuid, 'Vila dos Netos', 'vila-dos-netos', 'V1-D-548673'),
  (NULL::uuid, 'Vitória Régia', 'vitoria-regia', 'V1-D-515149')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Auriflama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Auriflama', 'SP', 'auriflama', 'V1-C-108930', 3504206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535711')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Avaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Avaí', 'SP', 'avai', 'V1-C-108931', 3504305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535645')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Avanhandava/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Avanhandava', 'SP', 'avanhandava', 'V1-C-108932', 3504404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535646')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Avaré/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Avaré', 'SP', 'avare', 'V1-C-108933', 3504503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto', 'alto', 'V1-D-515151'),
  (NULL::uuid, 'Alto da Colina I', 'alto-da-colina-i', 'V1-D-515152'),
  (NULL::uuid, 'Alto da Colina II', 'alto-da-colina-ii', 'V1-D-530883'),
  (NULL::uuid, 'Altos da Boa Vista', 'altos-da-boa-vista', 'V1-D-530916'),
  (NULL::uuid, 'Avaré Golf Country', 'avare-golf-country', 'V1-D-530884'),
  (NULL::uuid, 'Baixada do Glicério', 'baixada-do-glicerio', 'V1-D-515154'),
  (NULL::uuid, 'Braz I', 'braz-i', 'V1-D-530890'),
  (NULL::uuid, 'Braz II', 'braz-ii', 'V1-D-530869'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515156'),
  (NULL::uuid, 'Chácara Barrocão', 'chacara-barrocao', 'V1-D-515157'),
  (NULL::uuid, 'Chácara Rancho Alegre', 'chacara-rancho-alegre', 'V1-D-515158'),
  (NULL::uuid, 'Chácara Recanto da Vó Pepina', 'chacara-recanto-da-vo-pepina', 'V1-D-515159'),
  (NULL::uuid, 'Chácara Santa Cecília', 'chacara-santa-cecilia', 'V1-D-515160'),
  (NULL::uuid, 'Chácara Tinoco', 'chacara-tinoco', 'V1-D-515161'),
  (NULL::uuid, 'Chácara Varginha', 'chacara-varginha', 'V1-D-515162'),
  (NULL::uuid, 'Cid Ferreira', 'cid-ferreira', 'V1-D-552750'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-515165'),
  (NULL::uuid, 'Colina da Boa Vista', 'colina-da-boa-vista', 'V1-D-515164'),
  (NULL::uuid, 'Conjunto Brasil Novo', 'conjunto-brasil-novo', 'V1-D-515166'),
  (NULL::uuid, 'Conjunto Habitacional Altos da Boa Vista', 'conjunto-habitacional-altos-da-boa-vista', 'V1-D-515167'),
  (NULL::uuid, 'Conjunto Habitacional Camargo', 'conjunto-habitacional-camargo', 'V1-D-548462'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Antônio Francisco Inocêncio', 'conjunto-habitacional-doutor-antonio-francisco-inocencio', 'V1-D-515168'),
  (NULL::uuid, 'Conjunto Habitacional Duílio Contrucci Gambini', 'conjunto-habitacional-duilio-contrucci-gambini', 'V1-D-515169'),
  (NULL::uuid, 'Conjunto Habitacional Egydio Martins da Costa', 'conjunto-habitacional-egydio-martins-da-costa', 'V1-D-515170'),
  (NULL::uuid, 'Conjunto Habitacional Padre Emílio Immos', 'conjunto-habitacional-padre-emilio-immos', 'V1-D-515171'),
  (NULL::uuid, 'Conjunto Habitacional Água Branca', 'conjunto-habitacional-agua-branca', 'V1-D-530870'),
  (NULL::uuid, 'Conjunto Residencial Doutor Cecílio Jorge Neto', 'conjunto-residencial-doutor-cecilio-jorge-neto', 'V1-D-515172'),
  (NULL::uuid, 'Costa Azul I', 'costa-azul-i', 'V1-D-550256'),
  (NULL::uuid, 'Costa Azul II', 'costa-azul-ii', 'V1-D-550257'),
  (NULL::uuid, 'Costa Azul III', 'costa-azul-iii', 'V1-D-550258'),
  (NULL::uuid, 'Distrito Industrial Nova Avaré', 'distrito-industrial-nova-avare', 'V1-D-530882'),
  (NULL::uuid, 'Distrito Industrial Primavera', 'distrito-industrial-primavera', 'V1-D-530886'),
  (NULL::uuid, 'Estância Brabância', 'estancia-brabancia', 'V1-D-515175'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-515176'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-515177'),
  (NULL::uuid, 'Jardim América II', 'jardim-america-ii', 'V1-D-553655'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-515178'),
  (NULL::uuid, 'Jardim Bom Sucesso I', 'jardim-bom-sucesso-i', 'V1-D-515179'),
  (NULL::uuid, 'Jardim Bom Sucesso II', 'jardim-bom-sucesso-ii', 'V1-D-530876'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-530881'),
  (NULL::uuid, 'Jardim Brabância', 'jardim-brabancia', 'V1-D-515180'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-515181'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-553656'),
  (NULL::uuid, 'Jardim Di Fiori', 'jardim-di-fiori', 'V1-D-553654'),
  (NULL::uuid, 'Jardim Europa I', 'jardim-europa-i', 'V1-D-515182'),
  (NULL::uuid, 'Jardim Europa II', 'jardim-europa-ii', 'V1-D-530885'),
  (NULL::uuid, 'Jardim Europa III', 'jardim-europa-iii', 'V1-D-530887'),
  (NULL::uuid, 'Jardim Jubran', 'jardim-jubran', 'V1-D-530888'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-515183'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-515184'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-515185'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-515186'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-515187'),
  (NULL::uuid, 'Jardim Presidencial', 'jardim-presidencial', 'V1-D-515189'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-515190'),
  (NULL::uuid, 'Jardim Rino e Rino', 'jardim-rino-e-rino', 'V1-D-530872'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-515191'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-535899'),
  (NULL::uuid, 'Jardim Santa Mônica II', 'jardim-santa-monica-ii', 'V1-D-544251'),
  (NULL::uuid, 'Jardim Santa Mônica III', 'jardim-santa-monica-iii', 'V1-D-544250'),
  (NULL::uuid, 'Jardim Santa Mônica IV', 'jardim-santa-monica-iv', 'V1-D-544249'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-515193'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-515194'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-515195'),
  (NULL::uuid, 'Jardim Vera Cruz', 'jardim-vera-cruz', 'V1-D-515196'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-549675'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-554173'),
  (NULL::uuid, 'Loteamento Porto Seguro', 'loteamento-porto-seguro', 'V1-D-535898'),
  (NULL::uuid, 'Loteamento São Judas Tadeu II', 'loteamento-sao-judas-tadeu-ii', 'V1-D-552825'),
  (NULL::uuid, 'Loteamento São Judas Tadeu IV', 'loteamento-sao-judas-tadeu-iv', 'V1-D-552744'),
  (NULL::uuid, 'Loteamento Terras de São José', 'loteamento-terras-de-sao-jose', 'V1-D-515197'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-515198'),
  (NULL::uuid, 'Parque Industrial Jurumirim', 'parque-industrial-jurumirim', 'V1-D-515201'),
  (NULL::uuid, 'Parque Residencial Brabância I', 'parque-residencial-brabancia-i', 'V1-D-515202'),
  (NULL::uuid, 'Parque Residencial Gilberto Filgueiras I', 'parque-residencial-gilberto-filgueiras-i', 'V1-D-515203'),
  (NULL::uuid, 'Parque Residencial Gilberto Filgueiras II', 'parque-residencial-gilberto-filgueiras-ii', 'V1-D-530880'),
  (NULL::uuid, 'Parque Santa Elizabeth I', 'parque-santa-elizabeth-i', 'V1-D-530892'),
  (NULL::uuid, 'Parque Santa Elizabeth II', 'parque-santa-elizabeth-ii', 'V1-D-535192'),
  (NULL::uuid, 'Parque Santa Elizabeth III', 'parque-santa-elizabeth-iii', 'V1-D-530879'),
  (NULL::uuid, 'Parque Santa Elizabeth IV', 'parque-santa-elizabeth-iv', 'V1-D-530877'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-515206'),
  (NULL::uuid, 'Parque de Exposições Doutor Fernando Cruz Pimentel', 'parque-de-exposicoes-doutor-fernando-cruz-pimentel', 'V1-D-515200'),
  (NULL::uuid, 'Pinheiro Machado', 'pinheiro-machado', 'V1-D-515207'),
  (NULL::uuid, 'Pouso do Vale Verde II', 'pouso-do-vale-verde-ii', 'V1-D-492917'),
  (NULL::uuid, 'Recanto Vereda do Sol', 'recanto-vereda-do-sol', 'V1-D-515209'),
  (NULL::uuid, 'Recanto dos Bem-Te-Vis', 'recanto-dos-bem-te-vis', 'V1-D-515208'),
  (NULL::uuid, 'Reserva do Horto', 'reserva-do-horto', 'V1-D-551503'),
  (NULL::uuid, 'Residencial Armando Paula Assis', 'residencial-armando-paula-assis', 'V1-D-515210'),
  (NULL::uuid, 'Residencial Avaré I', 'residencial-avare-i', 'V1-D-515211'),
  (NULL::uuid, 'Residencial Nova Avaré', 'residencial-nova-avare', 'V1-D-530889'),
  (NULL::uuid, 'Residencial Park Ipiranga', 'residencial-park-ipiranga', 'V1-D-515213'),
  (NULL::uuid, 'Residencial Village', 'residencial-village', 'V1-D-515214'),
  (NULL::uuid, 'Royal Park', 'royal-park', 'V1-D-515204'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-515215'),
  (NULL::uuid, 'São Judas Tadeu V', 'sao-judas-tadeu-v', 'V1-D-553712'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-515216'),
  (NULL::uuid, 'Vila Aires', 'vila-aires', 'V1-D-515217'),
  (NULL::uuid, 'Vila Cidade Jardim', 'vila-cidade-jardim', 'V1-D-515218'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-515219'),
  (NULL::uuid, 'Vila Jussara Maria', 'vila-jussara-maria', 'V1-D-515220'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-515221'),
  (NULL::uuid, 'Vila Martins I', 'vila-martins-i', 'V1-D-530871'),
  (NULL::uuid, 'Vila Martins II', 'vila-martins-ii', 'V1-D-530891'),
  (NULL::uuid, 'Vila Martins III', 'vila-martins-iii', 'V1-D-530875'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-515224'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-515225'),
  (NULL::uuid, 'Vila Piagentino', 'vila-piagentino', 'V1-D-515226'),
  (NULL::uuid, 'Vila Rio Novo', 'vila-rio-novo', 'V1-D-515227'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-515228'),
  (NULL::uuid, 'Vila São Felipe', 'vila-sao-felipe', 'V1-D-515230'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-515231'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-515232'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-515233'),
  (NULL::uuid, 'Vila Timóteo', 'vila-timoteo', 'V1-D-515235'),
  (NULL::uuid, 'Vila Três Marias', 'vila-tres-marias', 'V1-D-515236'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492031'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-515150')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bady Bassitt/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bady Bassitt', 'SP', 'bady-bassitt', 'V1-C-108937', 3504602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535710'),
  (NULL::uuid, 'Condomínio Jardim Botânico', 'condominio-jardim-botanico', 'V1-D-490928'),
  (NULL::uuid, 'Condomínio Paraty', 'condominio-paraty', 'V1-D-1559589'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-1559585'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-1559600'),
  (NULL::uuid, 'Jardim Cristina de Freitas', 'jardim-cristina-de-freitas', 'V1-D-1559587'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-491605'),
  (NULL::uuid, 'Jardim San Remo', 'jardim-san-remo', 'V1-D-1559579'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-490618'),
  (NULL::uuid, 'Lago Sul', 'lago-sul', 'V1-D-1559575'),
  (NULL::uuid, 'Lago Sul 2', 'lago-sul-2', 'V1-D-1559577'),
  (NULL::uuid, 'Nova Bady', 'nova-bady', 'V1-D-490927'),
  (NULL::uuid, 'Residencial Avenida Parque', 'residencial-avenida-parque', 'V1-D-1559595'),
  (NULL::uuid, 'Residencial Borboleta I', 'residencial-borboleta-i', 'V1-D-490619'),
  (NULL::uuid, 'Residencial Catelani', 'residencial-catelani', 'V1-D-1559599'),
  (NULL::uuid, 'Residencial D´Itália', 'residencial-ditalia', 'V1-D-1559596'),
  (NULL::uuid, 'Residencial Estrela do Oriente', 'residencial-estrela-do-oriente', 'V1-D-1559591'),
  (NULL::uuid, 'Residencial Por do Sol', 'residencial-por-do-sol', 'V1-D-1559593'),
  (NULL::uuid, 'Residencial Portal do Sul', 'residencial-portal-do-sul', 'V1-D-1559578'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490926')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balbinos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balbinos', 'SP', 'balbinos', 'V1-C-108940', 3504701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535654')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bálsamo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bálsamo', 'SP', 'balsamo', 'V1-C-108941', 3504800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535713')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bananal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bananal', 'SP', 'bananal', 'V1-C-108942', 3504909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535537'),
  (NULL::uuid, 'Rancho Grande', 'rancho-grande', 'V1-D-537926')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3504909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barão de Antonina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barão de Antonina', 'SP', 'barao-de-antonina', 'V1-C-108945', 3505005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535587')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barbosa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barbosa', 'SP', 'barbosa', 'V1-C-108947', 3505104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535657')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bariri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bariri', 'SP', 'bariri', 'V1-C-108948', 3505203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535787')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra Bonita/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra Bonita', 'SP', 'barra-bonita', 'V1-C-108949', 3505302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530752'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-543698'),
  (NULL::uuid, 'Vila Narcisa', 'vila-narcisa', 'V1-D-549204'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-491014')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra do Chapéu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra do Chapéu', 'SP', 'barra-do-chapeu', 'V1-C-108950', 3505351, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537492')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505351
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra do Turvo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra do Turvo', 'SP', 'barra-do-turvo', 'V1-C-108951', 3505401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-490712'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531655')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barretos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barretos', 'SP', 'barretos', 'V1-C-108954', 3505500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-515237'),
  (NULL::uuid, 'Alpa', 'alpa', 'V1-D-515238'),
  (NULL::uuid, 'Alto Sumaré', 'alto-sumare', 'V1-D-515240'),
  (NULL::uuid, 'América', 'america', 'V1-D-515241'),
  (NULL::uuid, 'Baroni', 'baroni', 'V1-D-515242'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-515243'),
  (NULL::uuid, 'Benedito Realindo Corrêa', 'benedito-realindo-correa', 'V1-D-515244'),
  (NULL::uuid, 'Boa Esperança', 'boa-esperanca', 'V1-D-515245'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-515246'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-515247'),
  (NULL::uuid, 'Cecapinha', 'cecapinha', 'V1-D-515248'),
  (NULL::uuid, 'Celina', 'celina', 'V1-D-555359'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515251'),
  (NULL::uuid, 'City Barretos', 'city-barretos', 'V1-D-515252'),
  (NULL::uuid, 'Condomínio Residencial Batista Anania', 'condominio-residencial-batista-anania', 'V1-D-555137'),
  (NULL::uuid, 'Conjunto Habitacional Helly Pimenta', 'conjunto-habitacional-helly-pimenta', 'V1-D-515262'),
  (NULL::uuid, 'Conjunto Habitacional José Eugênio Abrão Miziara - Jone Miziara', 'conjunto-habitacional-jose-eugenio-abrao-miziara-jone-miziara', 'V1-D-515290'),
  (NULL::uuid, 'Conjunto Habitacional Michel Jorge Naben', 'conjunto-habitacional-michel-jorge-naben', 'V1-D-549130'),
  (NULL::uuid, 'Conjunto Habitacional Newton Siqueira Sopa', 'conjunto-habitacional-newton-siqueira-sopa', 'V1-D-549389'),
  (NULL::uuid, 'Cristiano de Carvalho', 'cristiano-de-carvalho', 'V1-D-515256'),
  (NULL::uuid, 'Derby Clube', 'derby-clube', 'V1-D-515257'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-515258'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-515259'),
  (NULL::uuid, 'Diva', 'diva', 'V1-D-515260'),
  (NULL::uuid, 'Dom João Bosco', 'dom-joao-bosco', 'V1-D-515261'),
  (NULL::uuid, 'Doutor Paulo Prata', 'doutor-paulo-prata', 'V1-D-515281'),
  (NULL::uuid, 'Exposição', 'exposicao', 'V1-D-515264'),
  (NULL::uuid, 'Fortaleza', 'fortaleza', 'V1-D-515266'),
  (NULL::uuid, 'Frigorífico', 'frigorifico', 'V1-D-515267'),
  (NULL::uuid, 'Gomes', 'gomes', 'V1-D-515268'),
  (NULL::uuid, 'Gonçalves', 'goncalves', 'V1-D-515269'),
  (NULL::uuid, 'Haddad', 'haddad', 'V1-D-515270'),
  (NULL::uuid, 'Henriqueta', 'henriqueta', 'V1-D-515271'),
  (NULL::uuid, 'Hussein Gemha', 'hussein-gemha', 'V1-D-532984'),
  (NULL::uuid, 'Ibirapuera', 'ibirapuera', 'V1-D-515272'),
  (NULL::uuid, 'Ibitu (Ibitu)', 'ibitu-ibitu', 'V1-D-553568'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-515273'),
  (NULL::uuid, 'Jardim Allah', 'jardim-allah', 'V1-D-515274'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-515275'),
  (NULL::uuid, 'Jardim Arizona', 'jardim-arizona', 'V1-D-515276'),
  (NULL::uuid, 'Jardim Caiçara', 'jardim-caicara', 'V1-D-515277'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-515278'),
  (NULL::uuid, 'Jardim Campo Redondo', 'jardim-campo-redondo', 'V1-D-515279'),
  (NULL::uuid, 'Jardim Estância', 'jardim-estancia', 'V1-D-515280'),
  (NULL::uuid, 'Jardim Luis Spina', 'jardim-luis-spina', 'V1-D-555139'),
  (NULL::uuid, 'Jardim Nova Barretos', 'jardim-nova-barretos', 'V1-D-515282'),
  (NULL::uuid, 'Jardim Ramos', 'jardim-ramos', 'V1-D-515283'),
  (NULL::uuid, 'Jardim Residencial ETEMP', 'jardim-residencial-etemp', 'V1-D-550027'),
  (NULL::uuid, 'Jardim Silvia', 'jardim-silvia', 'V1-D-515285'),
  (NULL::uuid, 'Jardim Soares', 'jardim-soares', 'V1-D-515286'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-515284'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-555138'),
  (NULL::uuid, 'Jardim Vale do Verde', 'jardim-vale-do-verde', 'V1-D-549388'),
  (NULL::uuid, 'Joaquim Pereira Mococa', 'joaquim-pereira-mococa', 'V1-D-515288'),
  (NULL::uuid, 'Jockey Club', 'jockey-club', 'V1-D-515289'),
  (NULL::uuid, 'Los Angeles', 'los-angeles', 'V1-D-515292'),
  (NULL::uuid, 'Lícia', 'licia', 'V1-D-515291'),
  (NULL::uuid, 'Marchi', 'marchi', 'V1-D-515293'),
  (NULL::uuid, 'Marieta', 'marieta', 'V1-D-515294'),
  (NULL::uuid, 'Marília', 'marilia', 'V1-D-515295'),
  (NULL::uuid, 'Monte Alegre', 'monte-alegre', 'V1-D-515297'),
  (NULL::uuid, 'Monte Castelo', 'monte-castelo', 'V1-D-515298'),
  (NULL::uuid, 'Nadir Kenan', 'nadir-kenan', 'V1-D-515299'),
  (NULL::uuid, 'Nogueira', 'nogueira', 'V1-D-515300'),
  (NULL::uuid, 'Nova América', 'nova-america', 'V1-D-515301'),
  (NULL::uuid, 'Nova Clementina', 'nova-clementina', 'V1-D-515302'),
  (NULL::uuid, 'Nova Esplanada', 'nova-esplanada', 'V1-D-515303'),
  (NULL::uuid, 'Oriente', 'oriente', 'V1-D-515306'),
  (NULL::uuid, 'Ortega', 'ortega', 'V1-D-515307'),
  (NULL::uuid, 'Parque Residencial Minerva', 'parque-residencial-minerva', 'V1-D-515308'),
  (NULL::uuid, 'Pedro Cavalini', 'pedro-cavalini', 'V1-D-515310'),
  (NULL::uuid, 'Pereira', 'pereira', 'V1-D-515311'),
  (NULL::uuid, 'Pimenta', 'pimenta', 'V1-D-515312'),
  (NULL::uuid, 'Primavera', 'primavera', 'V1-D-515313'),
  (NULL::uuid, 'Residencial Grande Horizonte', 'residencial-grande-horizonte', 'V1-D-549390'),
  (NULL::uuid, 'Residencial Ide Daher', 'residencial-ide-daher', 'V1-D-545976'),
  (NULL::uuid, 'Residencial Parque das Flores', 'residencial-parque-das-flores', 'V1-D-515314'),
  (NULL::uuid, 'Rios', 'rios', 'V1-D-515315'),
  (NULL::uuid, 'Santa Cecília', 'santa-cecilia', 'V1-D-515316'),
  (NULL::uuid, 'Santa Helena', 'santa-helena', 'V1-D-515317'),
  (NULL::uuid, 'Santa Izabel', 'santa-izabel', 'V1-D-515318'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-515319'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-515320'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-515322'),
  (NULL::uuid, 'São Jorge', 'sao-jorge', 'V1-D-515323'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-515324'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-515325'),
  (NULL::uuid, 'São Salvador', 'sao-salvador', 'V1-D-515326'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-515327'),
  (NULL::uuid, 'Zequinha Amêndola', 'zequinha-amendola', 'V1-D-515330')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barrinha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barrinha', 'SP', 'barrinha', 'V1-C-108955', 3505609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537493')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barueri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barueri', 'SP', 'barueri', 'V1-C-108956', 3505708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia', 'aldeia', 'V1-D-1560048'),
  (NULL::uuid, 'Aldeia da Serra', 'aldeia-da-serra', 'V1-D-556554'),
  (NULL::uuid, 'Alphagran Alphaville', 'alphagran-alphaville', 'V1-D-1560087'),
  (NULL::uuid, 'Alphaville', 'alphaville', 'V1-D-499437'),
  (NULL::uuid, 'Alphaville Centro Industrial e Empresarial/Alphaville.', 'alphaville-centro-industrial-e-empresarialalphaville', 'V1-D-1560004'),
  (NULL::uuid, 'Alphaville Centro de Apoio I', 'alphaville-centro-de-apoio-i', 'V1-D-515331'),
  (NULL::uuid, 'Alphaville Comercial', 'alphaville-comercial', 'V1-D-515333'),
  (NULL::uuid, 'Alphaville Conde I', 'alphaville-conde-i', 'V1-D-1557934'),
  (NULL::uuid, 'Alphaville Conde II', 'alphaville-conde-ii', 'V1-D-1560475'),
  (NULL::uuid, 'Alphaville Empresarial', 'alphaville-empresarial', 'V1-D-1558475'),
  (NULL::uuid, 'Alphaville Industrial', 'alphaville-industrial', 'V1-D-1557930'),
  (NULL::uuid, 'Alphaville Residencial Plus', 'alphaville-residencial-plus', 'V1-D-1560821'),
  (NULL::uuid, 'Alphaville Residencial Um', 'alphaville-residencial-um', 'V1-D-1559782'),
  (NULL::uuid, 'Alphaville Residencial Zero', 'alphaville-residencial-zero', 'V1-D-1560603'),
  (NULL::uuid, 'Bethaville I', 'bethaville-i', 'V1-D-1557672'),
  (NULL::uuid, 'Bethaville II', 'bethaville-ii', 'V1-D-1557673'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515350'),
  (NULL::uuid, 'Centro Comercial', 'centro-comercial', 'V1-D-515351'),
  (NULL::uuid, 'Centro Comercial Jubran', 'centro-comercial-jubran', 'V1-D-535990'),
  (NULL::uuid, 'Centro Empresarial Tamboré', 'centro-empresarial-tambore', 'V1-D-515353'),
  (NULL::uuid, 'Chácara do Peroba', 'chacara-do-peroba', 'V1-D-515354'),
  (NULL::uuid, 'Chácaras Marco', 'chacaras-marco', 'V1-D-515355'),
  (NULL::uuid, 'Cidade Industrial Maria Elisa', 'cidade-industrial-maria-elisa', 'V1-D-515356'),
  (NULL::uuid, 'Condominio Nova Barueri', 'condominio-nova-barueri', 'V1-D-556647'),
  (NULL::uuid, 'Condomínio Centro Comercial Alphaville', 'condominio-centro-comercial-alphaville', 'V1-D-1560028'),
  (NULL::uuid, 'Conjunto Habitacional Mirante dos Altos', 'conjunto-habitacional-mirante-dos-altos', 'V1-D-1560297'),
  (NULL::uuid, 'Conjunto Industrial Capia', 'conjunto-industrial-capia', 'V1-D-515358'),
  (NULL::uuid, 'Cruz Preta', 'cruz-preta', 'V1-D-492990'),
  (NULL::uuid, 'Dezoito do Forte Empresarial / Alphaville', 'dezoito-do-forte-empresarial-alphaville', 'V1-D-1560010'),
  (NULL::uuid, 'Empresarial 18 do Forte', 'empresarial-18-do-forte', 'V1-D-515359'),
  (NULL::uuid, 'Fazenda Itaquiti', 'fazenda-itaquiti', 'V1-D-530714'),
  (NULL::uuid, 'Fazenda Tamboré', 'fazenda-tambore', 'V1-D-1560344'),
  (NULL::uuid, 'Green Valley Alphaville', 'green-valley-alphaville', 'V1-D-1560017'),
  (NULL::uuid, 'Jardim Alberto', 'jardim-alberto', 'V1-D-515360'),
  (NULL::uuid, 'Jardim Alberto / Silveira', 'jardim-alberto-silveira', 'V1-D-1560295'),
  (NULL::uuid, 'Jardim Ana Cristina (Votupoca)', 'jardim-ana-cristina-votupoca', 'V1-D-1560209'),
  (NULL::uuid, 'Jardim Audir', 'jardim-audir', 'V1-D-515361'),
  (NULL::uuid, 'Jardim Barueri', 'jardim-barueri', 'V1-D-515362'),
  (NULL::uuid, 'Jardim Belval', 'jardim-belval', 'V1-D-515363'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-515364'),
  (NULL::uuid, 'Jardim Comind', 'jardim-comind', 'V1-D-515365'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-515368'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-515369'),
  (NULL::uuid, 'Jardim Gabriela', 'jardim-gabriela', 'V1-D-515370'),
  (NULL::uuid, 'Jardim Graziela', 'jardim-graziela', 'V1-D-549063'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-515371'),
  (NULL::uuid, 'Jardim Iracema/Aldeia', 'jardim-iracemaaldeia', 'V1-D-1560015'),
  (NULL::uuid, 'Jardim Itaparica', 'jardim-itaparica', 'V1-D-515372'),
  (NULL::uuid, 'Jardim Itaquiti', 'jardim-itaquiti', 'V1-D-515373'),
  (NULL::uuid, 'Jardim Júlio', 'jardim-julio', 'V1-D-515374'),
  (NULL::uuid, 'Jardim Maria Cristina', 'jardim-maria-cristina', 'V1-D-515375'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-515376'),
  (NULL::uuid, 'Jardim Maria Tereza', 'jardim-maria-tereza', 'V1-D-515377'),
  (NULL::uuid, 'Jardim Mutinga', 'jardim-mutinga', 'V1-D-515378'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-515379'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-515380'),
  (NULL::uuid, 'Jardim Regina Alice', 'jardim-regina-alice', 'V1-D-515381'),
  (NULL::uuid, 'Jardim Reginalice', 'jardim-reginalice', 'V1-D-493156'),
  (NULL::uuid, 'Jardim San Diego', 'jardim-san-diego', 'V1-D-515382'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-515383'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-515384'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-515385'),
  (NULL::uuid, 'Jardim Silveira', 'jardim-silveira', 'V1-D-515390'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-515386'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-493402'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-515387'),
  (NULL::uuid, 'Jardim São Silvestre', 'jardim-sao-silvestre', 'V1-D-515388'),
  (NULL::uuid, 'Jardim São Vicente de Paula', 'jardim-sao-vicente-de-paula', 'V1-D-515389'),
  (NULL::uuid, 'Jardim Tatiana', 'jardim-tatiana', 'V1-D-515391'),
  (NULL::uuid, 'Jardim Timbauhy', 'jardim-timbauhy', 'V1-D-515392'),
  (NULL::uuid, 'Jardim Timbauhy / Aldeia', 'jardim-timbauhy-aldeia', 'V1-D-1560076'),
  (NULL::uuid, 'Jardim Tupan', 'jardim-tupan', 'V1-D-515394'),
  (NULL::uuid, 'Jardim Tupanci', 'jardim-tupanci', 'V1-D-515395'),
  (NULL::uuid, 'Jardim Tupanci / Cruz Preta', 'jardim-tupanci-cruz-preta', 'V1-D-1560271'),
  (NULL::uuid, 'Jardim Tupã', 'jardim-tupa', 'V1-D-515393'),
  (NULL::uuid, 'Jardim do Líbano', 'jardim-do-libano', 'V1-D-515366'),
  (NULL::uuid, 'Jardim dos Camargos', 'jardim-dos-camargos', 'V1-D-515367'),
  (NULL::uuid, 'Loteamento Malavari', 'loteamento-malavari', 'V1-D-515396'),
  (NULL::uuid, 'Melville Empresarial I e II', 'melville-empresarial-i-e-ii', 'V1-D-1560011'),
  (NULL::uuid, 'Melville Empresarial II', 'melville-empresarial-ii', 'V1-D-543096'),
  (NULL::uuid, 'Morada dos Lagos', 'morada-dos-lagos', 'V1-D-515397'),
  (NULL::uuid, 'Morada dos Pássaros', 'morada-dos-passaros', 'V1-D-515398'),
  (NULL::uuid, 'Nova Aldeinha', 'nova-aldeinha', 'V1-D-515399'),
  (NULL::uuid, 'Nova Aldeinha/Aldeia', 'nova-aldeinhaaldeia', 'V1-D-1560082'),
  (NULL::uuid, 'Núcleo Residencial Célia Mota', 'nucleo-residencial-celia-mota', 'V1-D-515400'),
  (NULL::uuid, 'Outeiro de São Fernando', 'outeiro-de-sao-fernando', 'V1-D-515401'),
  (NULL::uuid, 'Parque Esmeralda', 'parque-esmeralda', 'V1-D-548592'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-515403'),
  (NULL::uuid, 'Parque Ribeiro de Lima', 'parque-ribeiro-de-lima', 'V1-D-553368'),
  (NULL::uuid, 'Parque Santa Luzia', 'parque-santa-luzia', 'V1-D-515404'),
  (NULL::uuid, 'Parque Viana', 'parque-viana', 'V1-D-515405'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-548476'),
  (NULL::uuid, 'Parque dos Camargos', 'parque-dos-camargos', 'V1-D-515402'),
  (NULL::uuid, 'Praça da Aldeia da Serra 1- Aldeia da Serra', 'praca-da-aldeia-da-serra-1-aldeia-da-serra', 'V1-D-1560205'),
  (NULL::uuid, 'Praça da Aldeia da Serra I', 'praca-da-aldeia-da-serra-i', 'V1-D-543019'),
  (NULL::uuid, 'Recanto Phrynea', 'recanto-phrynea', 'V1-D-515407'),
  (NULL::uuid, 'Recanto das Mimosas', 'recanto-das-mimosas', 'V1-D-515406'),
  (NULL::uuid, 'Recreio Cachoeira', 'recreio-cachoeira', 'V1-D-515408'),
  (NULL::uuid, 'Residencial 18 do Forte', 'residencial-18-do-forte', 'V1-D-515413'),
  (NULL::uuid, 'Residencial Alphaville Cinco', 'residencial-alphaville-cinco', 'V1-D-499079'),
  (NULL::uuid, 'Residencial Alphaville Dois', 'residencial-alphaville-dois', 'V1-D-1559564'),
  (NULL::uuid, 'Residencial Alphaville Onze', 'residencial-alphaville-onze', 'V1-D-499081'),
  (NULL::uuid, 'Residencial Alphaville Seis', 'residencial-alphaville-seis', 'V1-D-499078'),
  (NULL::uuid, 'Residencial Alphaville Três', 'residencial-alphaville-tres', 'V1-D-499080'),
  (NULL::uuid, 'Residencial Mel Ville', 'residencial-mel-ville', 'V1-D-529186'),
  (NULL::uuid, 'Residencial Morada das Estrelas (Aldeia da Serra)', 'residencial-morada-das-estrelas-aldeia-da-serra', 'V1-D-1560016'),
  (NULL::uuid, 'Residencial Morada dos Lagos', 'residencial-morada-dos-lagos', 'V1-D-515410'),
  (NULL::uuid, 'Residencial Tamboré', 'residencial-tambore', 'V1-D-515412'),
  (NULL::uuid, 'Residencial das Estrelas', 'residencial-das-estrelas', 'V1-D-515409'),
  (NULL::uuid, 'São Fernando Residência', 'sao-fernando-residencia', 'V1-D-515411'),
  (NULL::uuid, 'Sítio Tamboré / Jubran', 'sitio-tambore-jubran', 'V1-D-1560345'),
  (NULL::uuid, 'Sítio Tamboré Alphaville', 'sitio-tambore-alphaville', 'V1-D-1560013'),
  (NULL::uuid, 'Sítio das Paineiras / California', 'sitio-das-paineiras-california', 'V1-D-1560066'),
  (NULL::uuid, 'Tamboré', 'tambore', 'V1-D-515414'),
  (NULL::uuid, 'Tamboré Dez', 'tambore-dez', 'V1-D-499077'),
  (NULL::uuid, 'Tamboré Dois', 'tambore-dois', 'V1-D-499076'),
  (NULL::uuid, 'Tamboré Quatro', 'tambore-quatro', 'V1-D-499075'),
  (NULL::uuid, 'Tamboré Residencial Três', 'tambore-residencial-tres', 'V1-D-515415'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-515416'),
  (NULL::uuid, 'Valville', 'valville', 'V1-D-499074'),
  (NULL::uuid, 'Vila Aires', 'vila-aires', 'V1-D-515418'),
  (NULL::uuid, 'Vila Barbosa', 'vila-barbosa', 'V1-D-515419'),
  (NULL::uuid, 'Vila Barros', 'vila-barros', 'V1-D-515420'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-515421'),
  (NULL::uuid, 'Vila Ceres', 'vila-ceres', 'V1-D-515422'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-515423'),
  (NULL::uuid, 'Vila Creti', 'vila-creti', 'V1-D-515424'),
  (NULL::uuid, 'Vila Engenho Novo', 'vila-engenho-novo', 'V1-D-515425'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-515426'),
  (NULL::uuid, 'Vila Iracema', 'vila-iracema', 'V1-D-515427'),
  (NULL::uuid, 'Vila Iracema-Belval', 'vila-iracema-belval', 'V1-D-1560070'),
  (NULL::uuid, 'Vila Londrina Votupoca', 'vila-londrina-votupoca', 'V1-D-1560308'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-515428'),
  (NULL::uuid, 'Vila Morellato', 'vila-morellato', 'V1-D-515429'),
  (NULL::uuid, 'Vila Nilva', 'vila-nilva', 'V1-D-515430'),
  (NULL::uuid, 'Vila Nossa Senhora da Escada', 'vila-nossa-senhora-da-escada', 'V1-D-515431'),
  (NULL::uuid, 'Vila Nossa Senhora da Escada / Aldeia', 'vila-nossa-senhora-da-escada-aldeia', 'V1-D-1560134'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-515432'),
  (NULL::uuid, 'Vila Nova Barueri', 'vila-nova-barueri', 'V1-D-515433'),
  (NULL::uuid, 'Vila Osmany', 'vila-osmany', 'V1-D-515434'),
  (NULL::uuid, 'Vila Pindorama', 'vila-pindorama', 'V1-D-515435'),
  (NULL::uuid, 'Vila Porto', 'vila-porto', 'V1-D-515436'),
  (NULL::uuid, 'Vila Pouso Alegre', 'vila-pouso-alegre', 'V1-D-515437'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-515438'),
  (NULL::uuid, 'Vila Sargento José de Paula', 'vila-sargento-jose-de-paula', 'V1-D-515447'),
  (NULL::uuid, 'Vila Silveira', 'vila-silveira', 'V1-D-515448'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-515439'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-515441'),
  (NULL::uuid, 'Vila São Jorge (Jardim Silveira)', 'vila-sao-jorge-jardim-silveira', 'V1-D-515442'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-515440'),
  (NULL::uuid, 'Vila São Luiz (Centro)', 'vila-sao-luiz-centro', 'V1-D-515443'),
  (NULL::uuid, 'Vila São Luiz (Valparaízo)', 'vila-sao-luiz-valparaizo', 'V1-D-515444'),
  (NULL::uuid, 'Vila São Miguel', 'vila-sao-miguel', 'V1-D-515445'),
  (NULL::uuid, 'Vila São Silvestre', 'vila-sao-silvestre', 'V1-D-515446'),
  (NULL::uuid, 'Vila Universal', 'vila-universal', 'V1-D-515449'),
  (NULL::uuid, 'Vila Viana', 'vila-viana', 'V1-D-1560143'),
  (NULL::uuid, 'Vila do Conde', 'vila-do-conde', 'V1-D-492790'),
  (NULL::uuid, 'Votupoca', 'votupoca', 'V1-D-553367')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bastos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bastos', 'SP', 'bastos', 'V1-C-108957', 3505807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535586')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Batatais/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Batatais', 'SP', 'batatais', 'V1-C-108958', 3505906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Castelo', 'castelo', 'V1-D-491594'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530744')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3505906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bauru/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bauru', 'SP', 'bauru', 'V1-C-108961', 3506003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Higienópolis', 'alto-higienopolis', 'V1-D-515450'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515451'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-515454'),
  (NULL::uuid, 'Chácara Terra Branca', 'chacara-terra-branca', 'V1-D-515455'),
  (NULL::uuid, 'Chácara das Flores', 'chacara-das-flores', 'V1-D-515452'),
  (NULL::uuid, 'Chácaras Bauruenses', 'chacaras-bauruenses', 'V1-D-515456'),
  (NULL::uuid, 'Chácaras Cardoso', 'chacaras-cardoso', 'V1-D-515458'),
  (NULL::uuid, 'Chácaras Cornélia', 'chacaras-cornelia', 'V1-D-515459'),
  (NULL::uuid, 'Chácaras Odete', 'chacaras-odete', 'V1-D-551668'),
  (NULL::uuid, 'Chácaras Urupês', 'chacaras-urupes', 'V1-D-515460'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-515461'),
  (NULL::uuid, 'Conjunto Habitacional Darcy César Improta', 'conjunto-habitacional-darcy-cesar-improta', 'V1-D-515463'),
  (NULL::uuid, 'Conjunto Habitacional Engenheiro Otávio Rasi', 'conjunto-habitacional-engenheiro-otavio-rasi', 'V1-D-515464'),
  (NULL::uuid, 'Conjunto Habitacional Isaura Pitta Garms', 'conjunto-habitacional-isaura-pitta-garms', 'V1-D-530897'),
  (NULL::uuid, 'Conjunto Habitacional Joaquim Guilherme de Oliveira', 'conjunto-habitacional-joaquim-guilherme-de-oliveira', 'V1-D-515465'),
  (NULL::uuid, 'Conjunto Habitacional Pastor Arlindo Lopes Viana', 'conjunto-habitacional-pastor-arlindo-lopes-viana', 'V1-D-515467'),
  (NULL::uuid, 'Conjunto Habitacional Presidente Eurico Gaspar Dutra', 'conjunto-habitacional-presidente-eurico-gaspar-dutra', 'V1-D-515468'),
  (NULL::uuid, 'Conjunto Habitacional Primavera', 'conjunto-habitacional-primavera', 'V1-D-515469'),
  (NULL::uuid, 'Distrito Industrial Domingos Biancardi', 'distrito-industrial-domingos-biancardi', 'V1-D-515470'),
  (NULL::uuid, 'Distrito Industrial III', 'distrito-industrial-iii', 'V1-D-515472'),
  (NULL::uuid, 'Distrito Industrial Marcus Vinícius Feliz Machado', 'distrito-industrial-marcus-vinicius-feliz-machado', 'V1-D-515471'),
  (NULL::uuid, 'Estoril Centreville', 'estoril-centreville', 'V1-D-515474'),
  (NULL::uuid, 'Estância Balneária Águas Virtuosas', 'estancia-balnearia-aguas-virtuosas', 'V1-D-515473'),
  (NULL::uuid, 'Ferradura Mirim', 'ferradura-mirim', 'V1-D-515475'),
  (NULL::uuid, 'Fundação Casas Populares Salvador Filardi', 'fundacao-casas-populares-salvador-filardi', 'V1-D-515476'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-515477'),
  (NULL::uuid, 'Jardim Alto Bauru', 'jardim-alto-bauru', 'V1-D-515478'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-515479'),
  (NULL::uuid, 'Jardim Amália', 'jardim-amalia', 'V1-D-515480'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-515481'),
  (NULL::uuid, 'Jardim Ana Lúcia', 'jardim-ana-lucia', 'V1-D-515482'),
  (NULL::uuid, 'Jardim Andorfato', 'jardim-andorfato', 'V1-D-515483'),
  (NULL::uuid, 'Jardim Araruna', 'jardim-araruna', 'V1-D-515485'),
  (NULL::uuid, 'Jardim Auri Verde', 'jardim-auri-verde', 'V1-D-515486'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-515488'),
  (NULL::uuid, 'Jardim Benícia', 'jardim-benicia', 'V1-D-515489'),
  (NULL::uuid, 'Jardim Bom Samaritano', 'jardim-bom-samaritano', 'V1-D-515490'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-515491'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-515492'),
  (NULL::uuid, 'Jardim Carvalho', 'jardim-carvalho', 'V1-D-515493'),
  (NULL::uuid, 'Jardim Cecap', 'jardim-cecap', 'V1-D-515494'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-515495'),
  (NULL::uuid, 'Jardim Chapadão', 'jardim-chapadao', 'V1-D-515496'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-515497'),
  (NULL::uuid, 'Jardim Contorno', 'jardim-contorno', 'V1-D-515498'),
  (NULL::uuid, 'Jardim Coral', 'jardim-coral', 'V1-D-515499'),
  (NULL::uuid, 'Jardim Country Club', 'jardim-country-club', 'V1-D-515500'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-515501'),
  (NULL::uuid, 'Jardim Dalila', 'jardim-dalila', 'V1-D-515503'),
  (NULL::uuid, 'Jardim Dona Lili', 'jardim-dona-lili', 'V1-D-515507'),
  (NULL::uuid, 'Jardim Dona Sarah', 'jardim-dona-sarah', 'V1-D-515508'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-515509'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-515510'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-515511'),
  (NULL::uuid, 'Jardim Estoril II', 'jardim-estoril-ii', 'V1-D-515512'),
  (NULL::uuid, 'Jardim Estoril III', 'jardim-estoril-iii', 'V1-D-515513'),
  (NULL::uuid, 'Jardim Estoril IV', 'jardim-estoril-iv', 'V1-D-515514'),
  (NULL::uuid, 'Jardim Estrela D''Alva', 'jardim-estrela-dalva', 'V1-D-515515'),
  (NULL::uuid, 'Jardim Eugênia', 'jardim-eugenia', 'V1-D-515516'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-515517'),
  (NULL::uuid, 'Jardim Faria', 'jardim-faria', 'V1-D-515518'),
  (NULL::uuid, 'Jardim Ferraz', 'jardim-ferraz', 'V1-D-515519'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-515520'),
  (NULL::uuid, 'Jardim Fonte do Castelo', 'jardim-fonte-do-castelo', 'V1-D-515521'),
  (NULL::uuid, 'Jardim Gaivota', 'jardim-gaivota', 'V1-D-515522'),
  (NULL::uuid, 'Jardim Gerson França', 'jardim-gerson-franca', 'V1-D-515523'),
  (NULL::uuid, 'Jardim Godoy', 'jardim-godoy', 'V1-D-515524'),
  (NULL::uuid, 'Jardim Guadalajara', 'jardim-guadalajara', 'V1-D-515525'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-533952'),
  (NULL::uuid, 'Jardim Hojas', 'jardim-hojas', 'V1-D-515526'),
  (NULL::uuid, 'Jardim Imperatriz', 'jardim-imperatriz', 'V1-D-549268'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-515528'),
  (NULL::uuid, 'Jardim Infante Dom Henrique', 'jardim-infante-dom-henrique', 'V1-D-515529'),
  (NULL::uuid, 'Jardim Ivone', 'jardim-ivone', 'V1-D-515530'),
  (NULL::uuid, 'Jardim Jacyra', 'jardim-jacyra', 'V1-D-515531'),
  (NULL::uuid, 'Jardim Jamil', 'jardim-jamil', 'V1-D-515532'),
  (NULL::uuid, 'Jardim Jandira', 'jardim-jandira', 'V1-D-515533'),
  (NULL::uuid, 'Jardim José Kalil', 'jardim-jose-kalil', 'V1-D-515534'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-515536'),
  (NULL::uuid, 'Jardim Marambá', 'jardim-maramba', 'V1-D-515537'),
  (NULL::uuid, 'Jardim Maravilha', 'jardim-maravilha', 'V1-D-515538'),
  (NULL::uuid, 'Jardim Maria Angélica', 'jardim-maria-angelica', 'V1-D-515539'),
  (NULL::uuid, 'Jardim Maria Célia', 'jardim-maria-celia', 'V1-D-515540'),
  (NULL::uuid, 'Jardim Marilu', 'jardim-marilu', 'V1-D-515542'),
  (NULL::uuid, 'Jardim Marise', 'jardim-marise', 'V1-D-515543'),
  (NULL::uuid, 'Jardim Mary', 'jardim-mary', 'V1-D-515544'),
  (NULL::uuid, 'Jardim Marília', 'jardim-marilia', 'V1-D-515541'),
  (NULL::uuid, 'Jardim Mendonça', 'jardim-mendonca', 'V1-D-515545'),
  (NULL::uuid, 'Jardim Nasralla', 'jardim-nasralla', 'V1-D-515546'),
  (NULL::uuid, 'Jardim Nicéia', 'jardim-niceia', 'V1-D-515547'),
  (NULL::uuid, 'Jardim Nossa Senhora de Lourdes', 'jardim-nossa-senhora-de-lourdes', 'V1-D-515549'),
  (NULL::uuid, 'Jardim Nova Bauru', 'jardim-nova-bauru', 'V1-D-515550'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-515551'),
  (NULL::uuid, 'Jardim Olímpico', 'jardim-olimpico', 'V1-D-515552'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-515553'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-515555'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-515556'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-515557'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-515558'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-515559'),
  (NULL::uuid, 'Jardim Prudência', 'jardim-prudencia', 'V1-D-515560'),
  (NULL::uuid, 'Jardim Redentor', 'jardim-redentor', 'V1-D-515561'),
  (NULL::uuid, 'Jardim Rosa Branca', 'jardim-rosa-branca', 'V1-D-515562'),
  (NULL::uuid, 'Jardim Rosas do Sul', 'jardim-rosas-do-sul', 'V1-D-515563'),
  (NULL::uuid, 'Jardim Samburá', 'jardim-sambura', 'V1-D-515564'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-515565'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-515566'),
  (NULL::uuid, 'Jardim Shangri-Lá', 'jardim-shangri-la', 'V1-D-515569'),
  (NULL::uuid, 'Jardim Silvestri', 'jardim-silvestri', 'V1-D-515570'),
  (NULL::uuid, 'Jardim Silvestri II', 'jardim-silvestri-ii', 'V1-D-549290'),
  (NULL::uuid, 'Jardim Solange', 'jardim-solange', 'V1-D-515571'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-530907'),
  (NULL::uuid, 'Jardim São Judas', 'jardim-sao-judas', 'V1-D-515568'),
  (NULL::uuid, 'Jardim TV', 'jardim-tv', 'V1-D-515573'),
  (NULL::uuid, 'Jardim Terra Branca', 'jardim-terra-branca', 'V1-D-515572'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-515575'),
  (NULL::uuid, 'Jardim Vânia Maria', 'jardim-vania-maria', 'V1-D-515574'),
  (NULL::uuid, 'Jardim Yolanda', 'jardim-yolanda', 'V1-D-515576'),
  (NULL::uuid, 'Jardim da Grama', 'jardim-da-grama', 'V1-D-515502'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-515504'),
  (NULL::uuid, 'Jardim de Allah', 'jardim-de-allah', 'V1-D-515505'),
  (NULL::uuid, 'Loteamento Chácaras Vale do São Luiz', 'loteamento-chacaras-vale-do-sao-luiz', 'V1-D-557004'),
  (NULL::uuid, 'Loteamento Mário Luiz Rodrigues do Prado', 'loteamento-mario-luiz-rodrigues-do-prado', 'V1-D-515578'),
  (NULL::uuid, 'Madureira', 'madureira', 'V1-D-515579'),
  (NULL::uuid, 'Novo Jardim Pagani', 'novo-jardim-pagani', 'V1-D-515581'),
  (NULL::uuid, 'Núcleo Eldorado', 'nucleo-eldorado', 'V1-D-515582'),
  (NULL::uuid, 'Núcleo Habitacional Fortunato Rocha Lima', 'nucleo-habitacional-fortunato-rocha-lima', 'V1-D-515583'),
  (NULL::uuid, 'Núcleo Habitacional José Regino', 'nucleo-habitacional-jose-regino', 'V1-D-515584'),
  (NULL::uuid, 'Núcleo Habitacional Mary Dota', 'nucleo-habitacional-mary-dota', 'V1-D-515585'),
  (NULL::uuid, 'Núcleo Habitacional Nobuji Nagasawa', 'nucleo-habitacional-nobuji-nagasawa', 'V1-D-530896'),
  (NULL::uuid, 'Núcleo Habitacional Vanuire', 'nucleo-habitacional-vanuire', 'V1-D-515587'),
  (NULL::uuid, 'Núcleo Habitacional Vereador Edson Francisco da Silva', 'nucleo-habitacional-vereador-edson-francisco-da-silva', 'V1-D-515588'),
  (NULL::uuid, 'Núcleo Leão XIII', 'nucleo-leao-xiii', 'V1-D-515466'),
  (NULL::uuid, 'Núcleo Nove de Julho', 'nucleo-nove-de-julho', 'V1-D-515589'),
  (NULL::uuid, 'Núcleo Residencial Alto Alegre', 'nucleo-residencial-alto-alegre', 'V1-D-515590'),
  (NULL::uuid, 'Núcleo Residencial Beija-Flor', 'nucleo-residencial-beija-flor', 'V1-D-515591'),
  (NULL::uuid, 'Núcleo Residencial Edison Bastos Gasparini', 'nucleo-residencial-edison-bastos-gasparini', 'V1-D-515592'),
  (NULL::uuid, 'Núcleo Residencial Perdizes', 'nucleo-residencial-perdizes', 'V1-D-515593'),
  (NULL::uuid, 'Núcleo Residencial Presidente Geisel', 'nucleo-residencial-presidente-geisel', 'V1-D-515594'),
  (NULL::uuid, 'Panorama Parque', 'panorama-parque', 'V1-D-515595'),
  (NULL::uuid, 'Parque Alto Sumaré', 'parque-alto-sumare', 'V1-D-515596'),
  (NULL::uuid, 'Parque Bauru', 'parque-bauru', 'V1-D-515597'),
  (NULL::uuid, 'Parque Baurulândia', 'parque-baurulandia', 'V1-D-515599'),
  (NULL::uuid, 'Parque Boa Vista', 'parque-boa-vista', 'V1-D-515600'),
  (NULL::uuid, 'Parque City', 'parque-city', 'V1-D-515601'),
  (NULL::uuid, 'Parque Continental', 'parque-continental', 'V1-D-515602'),
  (NULL::uuid, 'Parque Floresta', 'parque-floresta', 'V1-D-515605'),
  (NULL::uuid, 'Parque Fortaleza', 'parque-fortaleza', 'V1-D-515606'),
  (NULL::uuid, 'Parque Giansante', 'parque-giansante', 'V1-D-515607'),
  (NULL::uuid, 'Parque Hipódromo', 'parque-hipodromo', 'V1-D-515608'),
  (NULL::uuid, 'Parque Industrial Manchester', 'parque-industrial-manchester', 'V1-D-515609'),
  (NULL::uuid, 'Parque Jandaia', 'parque-jandaia', 'V1-D-515610'),
  (NULL::uuid, 'Parque Jaraguá', 'parque-jaragua', 'V1-D-515611'),
  (NULL::uuid, 'Parque Jardim Europa', 'parque-jardim-europa', 'V1-D-515612'),
  (NULL::uuid, 'Parque Júlio Nóbrega', 'parque-julio-nobrega', 'V1-D-515613'),
  (NULL::uuid, 'Parque Novo São Geraldo', 'parque-novo-sao-geraldo', 'V1-D-515615'),
  (NULL::uuid, 'Parque Paulista', 'parque-paulista', 'V1-D-515616'),
  (NULL::uuid, 'Parque Paulistano', 'parque-paulistano', 'V1-D-515617'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-515618'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-515619'),
  (NULL::uuid, 'Parque Residencial Castelo', 'parque-residencial-castelo', 'V1-D-515620'),
  (NULL::uuid, 'Parque Residencial Jardim Araruna', 'parque-residencial-jardim-araruna', 'V1-D-515623'),
  (NULL::uuid, 'Parque Residencial Paineiras', 'parque-residencial-paineiras', 'V1-D-515624'),
  (NULL::uuid, 'Parque Residencial das Camélias', 'parque-residencial-das-camelias', 'V1-D-515621'),
  (NULL::uuid, 'Parque Roosevelt', 'parque-roosevelt', 'V1-D-515625'),
  (NULL::uuid, 'Parque Rossi', 'parque-rossi', 'V1-D-550875'),
  (NULL::uuid, 'Parque Santa Cecília', 'parque-santa-cecilia', 'V1-D-515627'),
  (NULL::uuid, 'Parque Santa Cândida', 'parque-santa-candida', 'V1-D-515626'),
  (NULL::uuid, 'Parque Santa Edwiges', 'parque-santa-edwiges', 'V1-D-515628'),
  (NULL::uuid, 'Parque Santa Rita', 'parque-santa-rita', 'V1-D-515629'),
  (NULL::uuid, 'Parque Santa Terezinha', 'parque-santa-terezinha', 'V1-D-515630'),
  (NULL::uuid, 'Parque Sergipe', 'parque-sergipe', 'V1-D-515635'),
  (NULL::uuid, 'Parque São Cristóvão', 'parque-sao-cristovao', 'V1-D-515631'),
  (NULL::uuid, 'Parque São Geraldo', 'parque-sao-geraldo', 'V1-D-515632'),
  (NULL::uuid, 'Parque São João', 'parque-sao-joao', 'V1-D-515633'),
  (NULL::uuid, 'Parque União', 'parque-uniao', 'V1-D-515636'),
  (NULL::uuid, 'Parque Val de Palmas', 'parque-val-de-palmas', 'V1-D-515637'),
  (NULL::uuid, 'Parque Viaduto', 'parque-viaduto', 'V1-D-515638'),
  (NULL::uuid, 'Parque Vista Alegre', 'parque-vista-alegre', 'V1-D-515639'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-515603'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-515604'),
  (NULL::uuid, 'Pousada da Esperança I', 'pousada-da-esperanca-i', 'V1-D-515640'),
  (NULL::uuid, 'Pousada da Esperança II', 'pousada-da-esperanca-ii', 'V1-D-530905'),
  (NULL::uuid, 'Quinta Ranieri', 'quinta-ranieri', 'V1-D-550017'),
  (NULL::uuid, 'Quinta da Bela Olinda', 'quinta-da-bela-olinda', 'V1-D-515641'),
  (NULL::uuid, 'Recanto Aprazível', 'recanto-aprazivel', 'V1-D-515642'),
  (NULL::uuid, 'Recanto Maricel', 'recanto-maricel', 'V1-D-515643'),
  (NULL::uuid, 'Residencial Doutor Manoel Lopes', 'residencial-doutor-manoel-lopes', 'V1-D-515645'),
  (NULL::uuid, 'Residencial Francisco Lemos de Almeida', 'residencial-francisco-lemos-de-almeida', 'V1-D-549269'),
  (NULL::uuid, 'Residencial Ilha de Capri', 'residencial-ilha-de-capri', 'V1-D-551671'),
  (NULL::uuid, 'Residencial Jardim Estoril V', 'residencial-jardim-estoril-v', 'V1-D-553645'),
  (NULL::uuid, 'Residencial Jardim Jussara', 'residencial-jardim-jussara', 'V1-D-515646'),
  (NULL::uuid, 'Residencial Jardins do Sul', 'residencial-jardins-do-sul', 'V1-D-534302'),
  (NULL::uuid, 'Residencial Lago Sul', 'residencial-lago-sul', 'V1-D-530899'),
  (NULL::uuid, 'Residencial Nova Bauru', 'residencial-nova-bauru', 'V1-D-515647'),
  (NULL::uuid, 'Residencial Nova Flórida', 'residencial-nova-florida', 'V1-D-530895'),
  (NULL::uuid, 'Residencial Parque Colina Verde', 'residencial-parque-colina-verde', 'V1-D-515650'),
  (NULL::uuid, 'Residencial Parque Granja Cecília A', 'residencial-parque-granja-cecilia-a', 'V1-D-515653'),
  (NULL::uuid, 'Residencial Parque Granja Cecília B', 'residencial-parque-granja-cecilia-b', 'V1-D-515654'),
  (NULL::uuid, 'Residencial Sauípe', 'residencial-sauipe', 'V1-D-551670'),
  (NULL::uuid, 'Residencial Tavano', 'residencial-tavano', 'V1-D-551669'),
  (NULL::uuid, 'Residencial Tivoli', 'residencial-tivoli', 'V1-D-515655'),
  (NULL::uuid, 'Residencial Tivoli II', 'residencial-tivoli-ii', 'V1-D-548519'),
  (NULL::uuid, 'Residencial Vanessa', 'residencial-vanessa', 'V1-D-530901'),
  (NULL::uuid, 'Residencial Villa Lobos', 'residencial-villa-lobos', 'V1-D-552740'),
  (NULL::uuid, 'Residencial Village Campo Novo', 'residencial-village-campo-novo', 'V1-D-530898'),
  (NULL::uuid, 'Residencial Village Via Verde', 'residencial-village-via-verde', 'V1-D-533286'),
  (NULL::uuid, 'Residencial Villaggio', 'residencial-villaggio', 'V1-D-530893'),
  (NULL::uuid, 'Residencial do Bosque', 'residencial-do-bosque', 'V1-D-515644'),
  (NULL::uuid, 'Rio Verde', 'rio-verde', 'V1-D-530894'),
  (NULL::uuid, 'Samambaia Parque Residencial', 'samambaia-parque-residencial', 'V1-D-515656'),
  (NULL::uuid, 'Santa Fé', 'santa-fe', 'V1-D-515657'),
  (NULL::uuid, 'Sítios Village Paineiras', 'sitios-village-paineiras', 'V1-D-515658'),
  (NULL::uuid, 'Tangarás', 'tangaras', 'V1-D-515659'),
  (NULL::uuid, 'Vale do Igapó', 'vale-do-igapo', 'V1-D-515660'),
  (NULL::uuid, 'Vila Aeroporto Bauru', 'vila-aeroporto-bauru', 'V1-D-515661'),
  (NULL::uuid, 'Vila Aimorés', 'vila-aimores', 'V1-D-515662'),
  (NULL::uuid, 'Vila Altinópolis', 'vila-altinopolis', 'V1-D-515663'),
  (NULL::uuid, 'Vila Alto Paraíso', 'vila-alto-paraiso', 'V1-D-515664'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-515665'),
  (NULL::uuid, 'Vila Antártica', 'vila-antartica', 'V1-D-515666'),
  (NULL::uuid, 'Vila Aviação', 'vila-aviacao', 'V1-D-515668'),
  (NULL::uuid, 'Vila Aviação B', 'vila-aviacao-b', 'V1-D-515669'),
  (NULL::uuid, 'Vila Becheli', 'vila-becheli', 'V1-D-515670'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-515671'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-515673'),
  (NULL::uuid, 'Vila Bonfim', 'vila-bonfim', 'V1-D-515674'),
  (NULL::uuid, 'Vila Brunhari', 'vila-brunhari', 'V1-D-515675'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-515676'),
  (NULL::uuid, 'Vila Cardia', 'vila-cardia', 'V1-D-515677'),
  (NULL::uuid, 'Vila Carmem', 'vila-carmem', 'V1-D-515678'),
  (NULL::uuid, 'Vila Carolina', 'vila-carolina', 'V1-D-515679'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-515680'),
  (NULL::uuid, 'Vila Cidade Universitária', 'vila-cidade-universitaria', 'V1-D-515681'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-515682'),
  (NULL::uuid, 'Vila Coralina', 'vila-coralina', 'V1-D-515683'),
  (NULL::uuid, 'Vila Cordeiro', 'vila-cordeiro', 'V1-D-515684'),
  (NULL::uuid, 'Vila D''Aro', 'vila-daro', 'V1-D-515685'),
  (NULL::uuid, 'Vila Dutra', 'vila-dutra', 'V1-D-515687'),
  (NULL::uuid, 'Vila Engler', 'vila-engler', 'V1-D-515688'),
  (NULL::uuid, 'Vila Falcão', 'vila-falcao', 'V1-D-515690'),
  (NULL::uuid, 'Vila Flores', 'vila-flores', 'V1-D-515692'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-515693'),
  (NULL::uuid, 'Vila Frutuoso Dias', 'vila-frutuoso-dias', 'V1-D-515694'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-515695'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-515696'),
  (NULL::uuid, 'Vila Gimenes', 'vila-gimenes', 'V1-D-515697'),
  (NULL::uuid, 'Vila Giunta', 'vila-giunta', 'V1-D-515698'),
  (NULL::uuid, 'Vila Gonçalves', 'vila-goncalves', 'V1-D-515699'),
  (NULL::uuid, 'Vila Guedes de Azevedo', 'vila-guedes-de-azevedo', 'V1-D-515701'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-515702'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-515703'),
  (NULL::uuid, 'Vila Ipiranga', 'vila-ipiranga', 'V1-D-515704'),
  (NULL::uuid, 'Vila Jardim Celina', 'vila-jardim-celina', 'V1-D-515705'),
  (NULL::uuid, 'Vila Leme da Silva', 'vila-leme-da-silva', 'V1-D-515706'),
  (NULL::uuid, 'Vila Lemos', 'vila-lemos', 'V1-D-515707'),
  (NULL::uuid, 'Vila Maracy', 'vila-maracy', 'V1-D-515708'),
  (NULL::uuid, 'Vila Marajoara', 'vila-marajoara', 'V1-D-515709'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-515710'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-515711'),
  (NULL::uuid, 'Vila Martha', 'vila-martha', 'V1-D-515713'),
  (NULL::uuid, 'Vila Mesquita', 'vila-mesquita', 'V1-D-515714'),
  (NULL::uuid, 'Vila Monlevade', 'vila-monlevade', 'V1-D-515715'),
  (NULL::uuid, 'Vila Nipônica', 'vila-niponica', 'V1-D-515716'),
  (NULL::uuid, 'Vila Noemy', 'vila-noemy', 'V1-D-515717'),
  (NULL::uuid, 'Vila Noroeste', 'vila-noroeste', 'V1-D-515718'),
  (NULL::uuid, 'Vila Nova Cidade Universitária', 'vila-nova-cidade-universitaria', 'V1-D-515719'),
  (NULL::uuid, 'Vila Nova Nipônica', 'vila-nova-niponica', 'V1-D-515720'),
  (NULL::uuid, 'Vila Nova Nise', 'vila-nova-nise', 'V1-D-530902'),
  (NULL::uuid, 'Vila Nova Paulista', 'vila-nova-paulista', 'V1-D-515721'),
  (NULL::uuid, 'Vila Nova Santa Clara', 'vila-nova-santa-clara', 'V1-D-515722'),
  (NULL::uuid, 'Vila Nova Santa Luzia', 'vila-nova-santa-luzia', 'V1-D-515724'),
  (NULL::uuid, 'Vila Nove de Julho', 'vila-nove-de-julho', 'V1-D-515725'),
  (NULL::uuid, 'Vila Pacífico', 'vila-pacifico', 'V1-D-515726'),
  (NULL::uuid, 'Vila Pacífico II', 'vila-pacifico-ii', 'V1-D-530906'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-554074'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-515728'),
  (NULL::uuid, 'Vila Pelegrina', 'vila-pelegrina', 'V1-D-515729'),
  (NULL::uuid, 'Vila Perroca', 'vila-perroca', 'V1-D-515730'),
  (NULL::uuid, 'Vila Popular', 'vila-popular', 'V1-D-515731'),
  (NULL::uuid, 'Vila Quaggio', 'vila-quaggio', 'V1-D-515732'),
  (NULL::uuid, 'Vila Razuk', 'vila-razuk', 'V1-D-515733'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-515734'),
  (NULL::uuid, 'Vila Riachuelo', 'vila-riachuelo', 'V1-D-515737'),
  (NULL::uuid, 'Vila Rocha', 'vila-rocha', 'V1-D-515738'),
  (NULL::uuid, 'Vila Samaritana', 'vila-samaritana', 'V1-D-515739'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-530904'),
  (NULL::uuid, 'Vila Santa Filomena', 'vila-santa-filomena', 'V1-D-515740'),
  (NULL::uuid, 'Vila Santa Inês', 'vila-santa-ines', 'V1-D-515741'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-515742'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-515744'),
  (NULL::uuid, 'Vila Santa Lúcia', 'vila-santa-lucia', 'V1-D-515743'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-515745'),
  (NULL::uuid, 'Vila Santa Tereza', 'vila-santa-tereza', 'V1-D-515746'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-515747'),
  (NULL::uuid, 'Vila Santista', 'vila-santista', 'V1-D-515748'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-515749'),
  (NULL::uuid, 'Vila Seabra', 'vila-seabra', 'V1-D-515757'),
  (NULL::uuid, 'Vila Serrão', 'vila-serrao', 'V1-D-515758'),
  (NULL::uuid, 'Vila Silva Pinto', 'vila-silva-pinto', 'V1-D-515759'),
  (NULL::uuid, 'Vila Souto', 'vila-souto', 'V1-D-515760'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-515750'),
  (NULL::uuid, 'Vila São João da Boa Vista', 'vila-sao-joao-da-boa-vista', 'V1-D-515752'),
  (NULL::uuid, 'Vila São João do Ipiranga', 'vila-sao-joao-do-ipiranga', 'V1-D-515753'),
  (NULL::uuid, 'Vila São Manoel', 'vila-sao-manoel', 'V1-D-515754'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-515755'),
  (NULL::uuid, 'Vila Tecnológica Engenheiro José Queda', 'vila-tecnologica-engenheiro-jose-queda', 'V1-D-515762'),
  (NULL::uuid, 'Vila Triagem', 'vila-triagem', 'V1-D-515764'),
  (NULL::uuid, 'Vila Vergueiro', 'vila-vergueiro', 'V1-D-515765'),
  (NULL::uuid, 'Vila Zillo', 'vila-zillo', 'V1-D-515768')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bebedouro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bebedouro', 'SP', 'bebedouro', 'V1-C-108962', 3506102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Andes', 'andes', 'V1-D-554488'),
  (NULL::uuid, 'Botafogo', 'botafogo', 'V1-D-554489'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515769'),
  (NULL::uuid, 'Chácaras Parati', 'chacaras-parati', 'V1-D-515770'),
  (NULL::uuid, 'Cidade Coração', 'cidade-coracao', 'V1-D-515771'),
  (NULL::uuid, 'Condomínio João Ismael', 'condominio-joao-ismael', 'V1-D-554703'),
  (NULL::uuid, 'Conjunto Primavera', 'conjunto-primavera', 'V1-D-515773'),
  (NULL::uuid, 'Conjunto Residencial Vila das Laranjeiras', 'conjunto-residencial-vila-das-laranjeiras', 'V1-D-554704'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-515774'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-515775'),
  (NULL::uuid, 'Distrito Industrial III', 'distrito-industrial-iii', 'V1-D-515776'),
  (NULL::uuid, 'Distrito Industrial IV', 'distrito-industrial-iv', 'V1-D-532101'),
  (NULL::uuid, 'Estância Vila Verde', 'estancia-vila-verde', 'V1-D-532099'),
  (NULL::uuid, 'Jardim 3 Marias', 'jardim-3-marias', 'V1-D-515812'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-515777'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-515778'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-515779'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-515780'),
  (NULL::uuid, 'Jardim Casagrande', 'jardim-casagrande', 'V1-D-515781'),
  (NULL::uuid, 'Jardim Ciranda', 'jardim-ciranda', 'V1-D-515782'),
  (NULL::uuid, 'Jardim Claudia I', 'jardim-claudia-i', 'V1-D-515783'),
  (NULL::uuid, 'Jardim Claudia II', 'jardim-claudia-ii', 'V1-D-515784'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-515785'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-515791'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-515792'),
  (NULL::uuid, 'Jardim Júlia', 'jardim-julia', 'V1-D-515793'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-515795'),
  (NULL::uuid, 'Jardim Marajá', 'jardim-maraja', 'V1-D-515796'),
  (NULL::uuid, 'Jardim Menino Deus I', 'jardim-menino-deus-i', 'V1-D-515797'),
  (NULL::uuid, 'Jardim Menino Deus II', 'jardim-menino-deus-ii', 'V1-D-515798'),
  (NULL::uuid, 'Jardim Parati II', 'jardim-parati-ii', 'V1-D-515801'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-515800'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-515802'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-515803'),
  (NULL::uuid, 'Jardim Recanto', 'jardim-recanto', 'V1-D-515804'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-515805'),
  (NULL::uuid, 'Jardim Souza Lima', 'jardim-souza-lima', 'V1-D-515809'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-532100'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-532097'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-515807'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-515808'),
  (NULL::uuid, 'Jardim Talarico', 'jardim-talarico', 'V1-D-515810'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-515811'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-515786'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-515787'),
  (NULL::uuid, 'Jardim de Lúcia', 'jardim-de-lucia', 'V1-D-515788'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-515789'),
  (NULL::uuid, 'Jardim do Sonho', 'jardim-do-sonho', 'V1-D-515790'),
  (NULL::uuid, 'Parque Residencial Eldorado', 'parque-residencial-eldorado', 'V1-D-515813'),
  (NULL::uuid, 'Parque Residencial Irmãos Furquim', 'parque-residencial-irmaos-furquim', 'V1-D-515814'),
  (NULL::uuid, 'Parque Residencial Santo Antônio', 'parque-residencial-santo-antonio', 'V1-D-515815'),
  (NULL::uuid, 'Residencial Antonia Santaella', 'residencial-antonia-santaella', 'V1-D-515816'),
  (NULL::uuid, 'Residencial Bebedouro', 'residencial-bebedouro', 'V1-D-515817'),
  (NULL::uuid, 'Residencial Candinho', 'residencial-candinho', 'V1-D-515818'),
  (NULL::uuid, 'Residencial Centenário', 'residencial-centenario', 'V1-D-515819'),
  (NULL::uuid, 'Residencial Doutor Hércules Pereira Hortal', 'residencial-doutor-hercules-pereira-hortal', 'V1-D-532096'),
  (NULL::uuid, 'Residencial Doutor Pedro Paschoal', 'residencial-doutor-pedro-paschoal', 'V1-D-554628'),
  (NULL::uuid, 'Residencial Franciscano', 'residencial-franciscano', 'V1-D-515820'),
  (NULL::uuid, 'Residencial Parati', 'residencial-parati', 'V1-D-515821'),
  (NULL::uuid, 'Residencial Parati III', 'residencial-parati-iii', 'V1-D-554629'),
  (NULL::uuid, 'Residencial Pedro Maia', 'residencial-pedro-maia', 'V1-D-515822'),
  (NULL::uuid, 'Residencial Rassim Dibe', 'residencial-rassim-dibe', 'V1-D-515823'),
  (NULL::uuid, 'Residencial San Conrado', 'residencial-san-conrado', 'V1-D-532098'),
  (NULL::uuid, 'Residencial União', 'residencial-uniao', 'V1-D-515824'),
  (NULL::uuid, 'Residencial Vale do Sol', 'residencial-vale-do-sol', 'V1-D-515825'),
  (NULL::uuid, 'Turvínea', 'turvinea', 'V1-D-554490'),
  (NULL::uuid, 'Vila Alto do Sumaré', 'vila-alto-do-sumare', 'V1-D-515827'),
  (NULL::uuid, 'Vila Bom Retiro', 'vila-bom-retiro', 'V1-D-515828'),
  (NULL::uuid, 'Vila Califórnia', 'vila-california', 'V1-D-515829'),
  (NULL::uuid, 'Vila Elisabeth', 'vila-elisabeth', 'V1-D-515830'),
  (NULL::uuid, 'Vila Irmã Antonieta Farani', 'vila-irma-antonieta-farani', 'V1-D-515831'),
  (NULL::uuid, 'Vila Julieta', 'vila-julieta', 'V1-D-515832'),
  (NULL::uuid, 'Vila Lourdes Hortal', 'vila-lourdes-hortal', 'V1-D-515833'),
  (NULL::uuid, 'Vila Major Cícero de Carvalho', 'vila-major-cicero-de-carvalho', 'V1-D-515834'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-515835'),
  (NULL::uuid, 'Vila Monte Castelo', 'vila-monte-castelo', 'V1-D-515836'),
  (NULL::uuid, 'Vila Novo Lar', 'vila-novo-lar', 'V1-D-515837'),
  (NULL::uuid, 'Vila Paula', 'vila-paula', 'V1-D-515838'),
  (NULL::uuid, 'Vila Sanderson', 'vila-sanderson', 'V1-D-515840')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bento de Abreu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bento de Abreu', 'SP', 'bento-de-abreu', 'V1-C-108965', 3506201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535794')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bernardino de Campos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bernardino de Campos', 'SP', 'bernardino-de-campos', 'V1-C-108966', 3506300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535831')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bertioga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bertioga', 'SP', 'bertioga', 'V1-C-108967', 3506359, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Albatróz', 'albatroz', 'V1-D-1560097'),
  (NULL::uuid, 'Bairro Chácaras', 'bairro-chacaras', 'V1-D-556515'),
  (NULL::uuid, 'Balneario Mogiano', 'balneario-mogiano', 'V1-D-1557479'),
  (NULL::uuid, 'Bertioga', 'bertioga', 'V1-D-313071'),
  (NULL::uuid, 'Boracéia', 'boraceia', 'V1-D-499678'),
  (NULL::uuid, 'Buriqui Costa Nativa', 'buriqui-costa-nativa', 'V1-D-556514'),
  (NULL::uuid, 'Caiubura', 'caiubura', 'V1-D-494340'),
  (NULL::uuid, 'Canto do Itaguá', 'canto-do-itagua', 'V1-D-1560300'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531674'),
  (NULL::uuid, 'Chácaras', 'chacaras', 'V1-D-1560056'),
  (NULL::uuid, 'Condominio Hanga Roa', 'condominio-hanga-roa', 'V1-D-1557300'),
  (NULL::uuid, 'Condomínio Costa do Sol', 'condominio-costa-do-sol', 'V1-D-1559970'),
  (NULL::uuid, 'Costa do Sol', 'costa-do-sol', 'V1-D-1559972'),
  (NULL::uuid, 'Enseada', 'enseada', 'V1-D-492374'),
  (NULL::uuid, 'Guaratuba', 'guaratuba', 'V1-D-498964'),
  (NULL::uuid, 'Indaiá', 'indaia', 'V1-D-1557706'),
  (NULL::uuid, 'Jardim Albatroz', 'jardim-albatroz', 'V1-D-498959'),
  (NULL::uuid, 'Jardim Ana Paula', 'jardim-ana-paula', 'V1-D-498958'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-499065'),
  (NULL::uuid, 'Jardim Lido', 'jardim-lido', 'V1-D-498961'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-490917'),
  (NULL::uuid, 'Jardim Rafael', 'jardim-rafael', 'V1-D-499062'),
  (NULL::uuid, 'Jardim Raphael', 'jardim-raphael', 'V1-D-1560072'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-494368'),
  (NULL::uuid, 'Jardim São Lourenço', 'jardim-sao-lourenco', 'V1-D-498960'),
  (NULL::uuid, 'Jardim Veleiros', 'jardim-veleiros', 'V1-D-498954'),
  (NULL::uuid, 'Jardim Vicente de Carvalho', 'jardim-vicente-de-carvalho', 'V1-D-556513'),
  (NULL::uuid, 'Jardim Vista Linda', 'jardim-vista-linda', 'V1-D-499066'),
  (NULL::uuid, 'Jardim das Canções', 'jardim-das-cancoes', 'V1-D-499064'),
  (NULL::uuid, 'Loteamento Balneário Mogiano', 'loteamento-balneario-mogiano', 'V1-D-1560332'),
  (NULL::uuid, 'Maitinga', 'maitinga', 'V1-D-499605'),
  (NULL::uuid, 'Morada da Praia', 'morada-da-praia', 'V1-D-493526'),
  (NULL::uuid, 'Parque Bertioga', 'parque-bertioga', 'V1-D-1557595'),
  (NULL::uuid, 'Parque Estoril', 'parque-estoril', 'V1-D-498957'),
  (NULL::uuid, 'Rio da Praia', 'rio-da-praia', 'V1-D-499063'),
  (NULL::uuid, 'Rio da Prata', 'rio-da-prata', 'V1-D-493082'),
  (NULL::uuid, 'Riviera', 'riviera', 'V1-D-1560003'),
  (NULL::uuid, 'Riviera de São Lourenço', 'riviera-de-sao-lourenco', 'V1-D-531675'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-1560174'),
  (NULL::uuid, 'São Lourenço', 'sao-lourenco', 'V1-D-1560025'),
  (NULL::uuid, 'Terras Indígenas do Rio Silveira', 'terras-indigenas-do-rio-silveira', 'V1-D-556516'),
  (NULL::uuid, 'Vicente de Carvalho', 'vicente-de-carvalho', 'V1-D-1557709'),
  (NULL::uuid, 'Vicente de Carvalho II', 'vicente-de-carvalho-ii', 'V1-D-498955'),
  (NULL::uuid, 'Vila Agaó', 'vila-agao', 'V1-D-498963'),
  (NULL::uuid, 'Vila Itapanhaú', 'vila-itapanhau', 'V1-D-498962'),
  (NULL::uuid, 'Vila Tamoios', 'vila-tamoios', 'V1-D-491463'),
  (NULL::uuid, 'Vila Tupi', 'vila-tupi', 'V1-D-498956'),
  (NULL::uuid, 'Vista Linda', 'vista-linda', 'V1-D-1560009')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506359
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bilac/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bilac', 'SP', 'bilac', 'V1-C-108968', 3506409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535796')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Birigui/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Birigui', 'SP', 'birigui', 'V1-C-108969', 3506508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Colinas', 'alto-colinas', 'V1-D-530352'),
  (NULL::uuid, 'Bosque da Saúde', 'bosque-da-saude', 'V1-D-515842'),
  (NULL::uuid, 'Bosque da Saúde II', 'bosque-da-saude-ii', 'V1-D-552819'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515843'),
  (NULL::uuid, 'Chácara de Recreio Santo Antônio', 'chacara-de-recreio-santo-antonio', 'V1-D-515845'),
  (NULL::uuid, 'Chácara de Recreio Terence', 'chacara-de-recreio-terence', 'V1-D-515848'),
  (NULL::uuid, 'Chácara de Recreio Vila Rica', 'chacara-de-recreio-vila-rica', 'V1-D-552820'),
  (NULL::uuid, 'Chácaras Caiçara', 'chacaras-caicara', 'V1-D-515844'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-515850'),
  (NULL::uuid, 'Colinas Park II', 'colinas-park-ii', 'V1-D-530350'),
  (NULL::uuid, 'Colinas Park Residencial', 'colinas-park-residencial', 'V1-D-530349'),
  (NULL::uuid, 'Condomínio Chácaras Villa Verde', 'condominio-chacaras-villa-verde', 'V1-D-554900'),
  (NULL::uuid, 'Condomínio Residencial Guatambu Park', 'condominio-residencial-guatambu-park', 'V1-D-555531'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-515853'),
  (NULL::uuid, 'Jandaia II Residencial Parque', 'jandaia-ii-residencial-parque', 'V1-D-551019'),
  (NULL::uuid, 'Jandaia Residencial Parque', 'jandaia-residencial-parque', 'V1-D-515854'),
  (NULL::uuid, 'Jardim Arco-Íris', 'jardim-arco-iris', 'V1-D-515856'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-515857'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-530347'),
  (NULL::uuid, 'Jardim Costa Rica', 'jardim-costa-rica', 'V1-D-515860'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-515863'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-515864'),
  (NULL::uuid, 'Jardim Flamengo', 'jardim-flamengo', 'V1-D-515865'),
  (NULL::uuid, 'Jardim Icaray', 'jardim-icaray', 'V1-D-515867'),
  (NULL::uuid, 'Jardim Jussara Maria', 'jardim-jussara-maria', 'V1-D-515869'),
  (NULL::uuid, 'Jardim Klayton', 'jardim-klayton', 'V1-D-515870'),
  (NULL::uuid, 'Jardim Marister', 'jardim-marister', 'V1-D-515871'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-515873'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-515874'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-515877'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-515878'),
  (NULL::uuid, 'Jardim Popi', 'jardim-popi', 'V1-D-515879'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-515881'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-515876'),
  (NULL::uuid, 'Jardim Recanto dos Pássaros', 'jardim-recanto-dos-passaros', 'V1-D-515882'),
  (NULL::uuid, 'Jardim Sant''Ana', 'jardim-santana', 'V1-D-530840'),
  (NULL::uuid, 'Jardim Stábile', 'jardim-stabile', 'V1-D-515891'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-515892'),
  (NULL::uuid, 'Jardim São Braz', 'jardim-sao-braz', 'V1-D-515885'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-515886'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-515887'),
  (NULL::uuid, 'Jardim São Genaro', 'jardim-sao-genaro', 'V1-D-515888'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-515890'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-515893'),
  (NULL::uuid, 'Jardim Toselar', 'jardim-toselar', 'V1-D-515895'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-515896'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-515897'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-530841'),
  (NULL::uuid, 'Jardim da Fonte', 'jardim-da-fonte', 'V1-D-515861'),
  (NULL::uuid, 'João Crevelaro', 'joao-crevelaro', 'V1-D-530346'),
  (NULL::uuid, 'Novo Jardim Stábile', 'novo-jardim-stabile', 'V1-D-515898'),
  (NULL::uuid, 'Novo Jardim Toselar', 'novo-jardim-toselar', 'V1-D-515899'),
  (NULL::uuid, 'Novo Parque São Vicente', 'novo-parque-sao-vicente', 'V1-D-515900'),
  (NULL::uuid, 'Nucleo Habitacional Ivone Alves Palma', 'nucleo-habitacional-ivone-alves-palma', 'V1-D-515902'),
  (NULL::uuid, 'Núcleo Habitacional Thereza Maria Barbieri', 'nucleo-habitacional-thereza-maria-barbieri', 'V1-D-515903'),
  (NULL::uuid, 'Parque Residencial América', 'parque-residencial-america', 'V1-D-515906'),
  (NULL::uuid, 'Parque Residencial Laluce', 'parque-residencial-laluce', 'V1-D-515907'),
  (NULL::uuid, 'Parque Residencial Laluce II', 'parque-residencial-laluce-ii', 'V1-D-550941'),
  (NULL::uuid, 'Parque Residencial Nelson Calixto', 'parque-residencial-nelson-calixto', 'V1-D-515908'),
  (NULL::uuid, 'Parque São Vicente', 'parque-sao-vicente', 'V1-D-515910'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-515904'),
  (NULL::uuid, 'Parque das Paineiras', 'parque-das-paineiras', 'V1-D-515905'),
  (NULL::uuid, 'Passaredo Residencial', 'passaredo-residencial', 'V1-D-1558414'),
  (NULL::uuid, 'Patrimônio Santo Antônio', 'patrimonio-santo-antonio', 'V1-D-515911'),
  (NULL::uuid, 'Patrimônio Silvares', 'patrimonio-silvares', 'V1-D-515912'),
  (NULL::uuid, 'Perdizes Residencial Parque', 'perdizes-residencial-parque', 'V1-D-515913'),
  (NULL::uuid, 'Quemil', 'quemil', 'V1-D-530341'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-515914'),
  (NULL::uuid, 'Residencial Alvorada', 'residencial-alvorada', 'V1-D-515915'),
  (NULL::uuid, 'Residencial Art Ville', 'residencial-art-ville', 'V1-D-552052'),
  (NULL::uuid, 'Residencial Atenas', 'residencial-atenas', 'V1-D-535958'),
  (NULL::uuid, 'Residencial Capuano', 'residencial-capuano', 'V1-D-515917'),
  (NULL::uuid, 'Residencial Cristo Redentor', 'residencial-cristo-redentor', 'V1-D-530845'),
  (NULL::uuid, 'Residencial De Colores', 'residencial-de-colores', 'V1-D-553232'),
  (NULL::uuid, 'Residencial Eurico Caetano', 'residencial-eurico-caetano', 'V1-D-530348'),
  (NULL::uuid, 'Residencial Ibisa', 'residencial-ibisa', 'V1-D-515918'),
  (NULL::uuid, 'Residencial Ipê', 'residencial-ipe', 'V1-D-530836'),
  (NULL::uuid, 'Residencial Jardim Santa Luzia', 'residencial-jardim-santa-luzia', 'V1-D-530837'),
  (NULL::uuid, 'Residencial Jardim do Trevo', 'residencial-jardim-do-trevo', 'V1-D-530343'),
  (NULL::uuid, 'Residencial Manuela', 'residencial-manuela', 'V1-D-515919'),
  (NULL::uuid, 'Residencial Modelo', 'residencial-modelo', 'V1-D-543489'),
  (NULL::uuid, 'Residencial Monte Líbano', 'residencial-monte-libano', 'V1-D-515920'),
  (NULL::uuid, 'Residencial Pedro Marin Berbel', 'residencial-pedro-marin-berbel', 'V1-D-530342'),
  (NULL::uuid, 'Residencial Portal da Pérola', 'residencial-portal-da-perola', 'V1-D-530345'),
  (NULL::uuid, 'Residencial Portal da Pérola II', 'residencial-portal-da-perola-ii', 'V1-D-535960'),
  (NULL::uuid, 'Residencial Prado', 'residencial-prado', 'V1-D-530344'),
  (NULL::uuid, 'Residencial Prefeito Mário Crêm dos Santos', 'residencial-prefeito-mario-crem-dos-santos', 'V1-D-534241'),
  (NULL::uuid, 'Residencial Simões', 'residencial-simoes', 'V1-D-530839'),
  (NULL::uuid, 'Residencial São Francisco', 'residencial-sao-francisco', 'V1-D-515921'),
  (NULL::uuid, 'Residencial São José', 'residencial-sao-jose', 'V1-D-515922'),
  (NULL::uuid, 'Residencial São Pedro', 'residencial-sao-pedro', 'V1-D-530838'),
  (NULL::uuid, 'Residencial Veneza', 'residencial-veneza', 'V1-D-555854'),
  (NULL::uuid, 'Residencial das Aroeiras', 'residencial-das-aroeiras', 'V1-D-530842'),
  (NULL::uuid, 'Residencial e Comercial Vitória', 'residencial-e-comercial-vitoria', 'V1-D-1558412'),
  (NULL::uuid, 'Sítio de Recreio Passaredo', 'sitio-de-recreio-passaredo', 'V1-D-515923'),
  (NULL::uuid, 'Vila Angélica', 'vila-angelica', 'V1-D-515925'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-515926'),
  (NULL::uuid, 'Vila Cortellazi', 'vila-cortellazi', 'V1-D-515928'),
  (NULL::uuid, 'Vila Gardenal', 'vila-gardenal', 'V1-D-515929'),
  (NULL::uuid, 'Vila Germano', 'vila-germano', 'V1-D-515930'),
  (NULL::uuid, 'Vila Giampietro', 'vila-giampietro', 'V1-D-515931'),
  (NULL::uuid, 'Vila Guanabara', 'vila-guanabara', 'V1-D-515932'),
  (NULL::uuid, 'Vila Guarujá', 'vila-guaruja', 'V1-D-515933'),
  (NULL::uuid, 'Vila Isabel Marin', 'vila-isabel-marin', 'V1-D-515935'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-515936'),
  (NULL::uuid, 'Vila Moimaz', 'vila-moimaz', 'V1-D-515937'),
  (NULL::uuid, 'Vila Pontes', 'vila-pontes', 'V1-D-515939'),
  (NULL::uuid, 'Vila Roberto', 'vila-roberto', 'V1-D-515940'),
  (NULL::uuid, 'Vila Saudades', 'vila-saudades', 'V1-D-515941'),
  (NULL::uuid, 'Vila Silvares', 'vila-silvares', 'V1-D-515942'),
  (NULL::uuid, 'Vila Staff', 'vila-staff', 'V1-D-515943'),
  (NULL::uuid, 'Vila Xavier', 'vila-xavier', 'V1-D-515945'),
  (NULL::uuid, 'Villa do Chafariz', 'villa-do-chafariz', 'V1-D-551508')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Biritiba Mirim/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Biritiba Mirim', 'SP', 'biritiba-mirim', 'V1-C-108970', 3506607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530765'),
  (NULL::uuid, 'Cruz das Almas', 'cruz-das-almas', 'V1-D-491254'),
  (NULL::uuid, 'Parque Residencial Castellano', 'parque-residencial-castellano', 'V1-D-490664')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boa Esperança do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boa Esperança do Sul', 'SP', 'boa-esperanca-do-sul', 'V1-C-108972', 3506706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535797')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bocaina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bocaina', 'SP', 'bocaina', 'V1-C-108975', 3506805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535785')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bofete/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bofete', 'SP', 'bofete', 'V1-C-108976', 3506904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535583'),
  (NULL::uuid, 'São Roque Novo', 'sao-roque-novo', 'V1-D-549166'),
  (NULL::uuid, 'Vila Santo Inácio', 'vila-santo-inacio', 'V1-D-493066')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3506904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boituva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boituva', 'SP', 'boituva', 'V1-C-108977', 3507001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Americaninha', 'americaninha', 'V1-D-494439'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535535'),
  (NULL::uuid, 'Chácara Gerson Ferriello', 'chacara-gerson-ferriello', 'V1-D-491314'),
  (NULL::uuid, 'Chácara Labronici', 'chacara-labronici', 'V1-D-492144'),
  (NULL::uuid, 'Colina Nova Boituva', 'colina-nova-boituva', 'V1-D-492143'),
  (NULL::uuid, 'Condomínio Chácara Rancho dos Arcos', 'condominio-chacara-rancho-dos-arcos', 'V1-D-493397'),
  (NULL::uuid, 'Condomínio Residencial Saint Claire', 'condominio-residencial-saint-claire', 'V1-D-1560649'),
  (NULL::uuid, 'Correias', 'correias', 'V1-D-492145'),
  (NULL::uuid, 'Flora Ville', 'flora-ville', 'V1-D-494017'),
  (NULL::uuid, 'Green Ville II', 'green-ville-ii', 'V1-D-494012'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-492140'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-492139'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-492138'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-492136'),
  (NULL::uuid, 'Jardim Hermínia', 'jardim-herminia', 'V1-D-492135'),
  (NULL::uuid, 'Jardim Maria Paulina', 'jardim-maria-paulina', 'V1-D-492134'),
  (NULL::uuid, 'Jardim Marialice', 'jardim-marialice', 'V1-D-491269'),
  (NULL::uuid, 'Jardim Oreana', 'jardim-oreana', 'V1-D-493587'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-492137'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-492074'),
  (NULL::uuid, 'Jardim Planetário', 'jardim-planetario', 'V1-D-492133'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-491585'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-492588'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-491034'),
  (NULL::uuid, 'Jardim Valparaiso', 'jardim-valparaiso', 'V1-D-492132'),
  (NULL::uuid, 'Jardim Águia Castelo', 'jardim-aguia-castelo', 'V1-D-493974'),
  (NULL::uuid, 'Jerivá', 'jeriva', 'V1-D-492072'),
  (NULL::uuid, 'Loteamento Fazenda Castelo', 'loteamento-fazenda-castelo', 'V1-D-492142'),
  (NULL::uuid, 'Loteamento Reserva dos Ipês', 'loteamento-reserva-dos-ipes', 'V1-D-1560643'),
  (NULL::uuid, 'Nova Rheata', 'nova-rheata', 'V1-D-494016'),
  (NULL::uuid, 'Novo Mundo', 'novo-mundo', 'V1-D-551141'),
  (NULL::uuid, 'Parque Campestre I', 'parque-campestre-i', 'V1-D-1560645'),
  (NULL::uuid, 'Parque Campestre II', 'parque-campestre-ii', 'V1-D-1560647'),
  (NULL::uuid, 'Parque Nossa Senhora das Graças', 'parque-nossa-senhora-das-gracas', 'V1-D-491282'),
  (NULL::uuid, 'Parque Novo Mundo', 'parque-novo-mundo', 'V1-D-492130'),
  (NULL::uuid, 'Parque Residencial Esplanada', 'parque-residencial-esplanada', 'V1-D-492129'),
  (NULL::uuid, 'Parque São Camilo', 'parque-sao-camilo', 'V1-D-492062'),
  (NULL::uuid, 'Parque Árvores', 'parque-arvores', 'V1-D-492131'),
  (NULL::uuid, 'Pau D Alho', 'pau-d-alho', 'V1-D-493545'),
  (NULL::uuid, 'Pinhais', 'pinhais', 'V1-D-491326'),
  (NULL::uuid, 'Pinhal Morro Grande', 'pinhal-morro-grande', 'V1-D-492071'),
  (NULL::uuid, 'Portal Das Estrelas I', 'portal-das-estrelas-i', 'V1-D-494015'),
  (NULL::uuid, 'Portal Dos Lagos', 'portal-dos-lagos', 'V1-D-498882'),
  (NULL::uuid, 'Portal Ville Azaleia', 'portal-ville-azaleia', 'V1-D-1557716'),
  (NULL::uuid, 'Portal Ville Gardênia', 'portal-ville-gardenia', 'V1-D-1557717'),
  (NULL::uuid, 'Portal Ville Jardins', 'portal-ville-jardins', 'V1-D-1557715'),
  (NULL::uuid, 'Portal dos Pássaros', 'portal-dos-passaros', 'V1-D-494014'),
  (NULL::uuid, 'Recanto Maravilha II', 'recanto-maravilha-ii', 'V1-D-492128'),
  (NULL::uuid, 'Recanto das Primaveras', 'recanto-das-primaveras', 'V1-D-491023'),
  (NULL::uuid, 'Reserva Campos de Boituva', 'reserva-campos-de-boituva', 'V1-D-492061'),
  (NULL::uuid, 'Residencial Campo Belo', 'residencial-campo-belo', 'V1-D-1557983'),
  (NULL::uuid, 'Residencial De Lorenzi', 'residencial-de-lorenzi', 'V1-D-494013'),
  (NULL::uuid, 'Residencial Faculdade', 'residencial-faculdade', 'V1-D-1557982'),
  (NULL::uuid, 'Residencial Green Ville', 'residencial-green-ville', 'V1-D-492141'),
  (NULL::uuid, 'Residencial Haras Inga Mirim', 'residencial-haras-inga-mirim', 'V1-D-1557928'),
  (NULL::uuid, 'Residencial Luvizotto', 'residencial-luvizotto', 'V1-D-491313'),
  (NULL::uuid, 'Residencial Primo', 'residencial-primo', 'V1-D-490611'),
  (NULL::uuid, 'Residencial São José de Boituva', 'residencial-sao-jose-de-boituva', 'V1-D-1557718'),
  (NULL::uuid, 'Residencial Vicente Laureano', 'residencial-vicente-laureano', 'V1-D-494624'),
  (NULL::uuid, 'Saint Claire', 'saint-claire', 'V1-D-494011'),
  (NULL::uuid, 'Santa Adélia', 'santa-adelia', 'V1-D-492073'),
  (NULL::uuid, 'Santa Rita de Cássia', 'santa-rita-de-cassia', 'V1-D-492012'),
  (NULL::uuid, 'Santo Antonio', 'santo-antonio', 'V1-D-553577'),
  (NULL::uuid, 'Santo Antônio Velho', 'santo-antonio-velho', 'V1-D-491355'),
  (NULL::uuid, 'Sítio Grande', 'sitio-grande', 'V1-D-492060'),
  (NULL::uuid, 'Terras de São Francisco', 'terras-de-sao-francisco', 'V1-D-1557985'),
  (NULL::uuid, 'Tropicália Park', 'tropicalia-park', 'V1-D-494010'),
  (NULL::uuid, 'Vila Ginasial', 'vila-ginasial', 'V1-D-492127'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-492126'),
  (NULL::uuid, 'Vitassay', 'vitassay', 'V1-D-493065'),
  (NULL::uuid, 'Vivendas do Parque', 'vivendas-do-parque', 'V1-D-1557984'),
  (NULL::uuid, 'Zona Industrial', 'zona-industrial', 'V1-D-494623'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494339'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-492146')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Jesus dos Perdões/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Jesus dos Perdões', 'SP', 'bom-jesus-dos-perdoes', 'V1-C-108979', 3507100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alpes D Ouro', 'alpes-d-ouro', 'V1-D-1557488'),
  (NULL::uuid, 'Cachoeirinha', 'cachoeirinha', 'V1-D-491406'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534155'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-494055'),
  (NULL::uuid, 'Guaxinduva', 'guaxinduva', 'V1-D-493049'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-493124'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-556964'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-493125'),
  (NULL::uuid, 'Marf I', 'marf-i', 'V1-D-493126'),
  (NULL::uuid, 'Marf II', 'marf-ii', 'V1-D-491404'),
  (NULL::uuid, 'Residencial Country Félix', 'residencial-country-felix', 'V1-D-491405'),
  (NULL::uuid, 'Serra Negra', 'serra-negra', 'V1-D-490908'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-556965'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-493123'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-491239')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Sucesso de Itararé/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Sucesso de Itararé', 'SP', 'bom-sucesso-de-itarare', 'V1-C-108981', 3507159, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537499')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507159
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Borá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Borá', 'SP', 'bora', 'V1-C-108983', 3507209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535861')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boracéia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boracéia', 'SP', 'boraceia', 'V1-C-108984', 3507308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535661')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Borborema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Borborema', 'SP', 'borborema', 'V1-C-108985', 3507407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535799')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Borebi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Borebi', 'SP', 'borebi', 'V1-C-108986', 3507456, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537501')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507456
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

