-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Hortolândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Hortolândia', 'SP', 'hortolandia', 'V1-C-109189', 3519071, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496415'),
  (NULL::uuid, 'Chácara Planalto', 'chacara-planalto', 'V1-D-518918'),
  (NULL::uuid, 'Chácara Recreio Alvorada', 'chacara-recreio-alvorada', 'V1-D-518919'),
  (NULL::uuid, 'Chácara Reymar', 'chacara-reymar', 'V1-D-518920'),
  (NULL::uuid, 'Chácaras Acaraí', 'chacaras-acarai', 'V1-D-518916'),
  (NULL::uuid, 'Chácaras Assay', 'chacaras-assay', 'V1-D-518917'),
  (NULL::uuid, 'Chácaras Fazenda Coelho', 'chacaras-fazenda-coelho', 'V1-D-518921'),
  (NULL::uuid, 'Chácaras Havaí', 'chacaras-havai', 'V1-D-518922'),
  (NULL::uuid, 'Chácaras Luzitana', 'chacaras-luzitana', 'V1-D-518923'),
  (NULL::uuid, 'Chácaras Nova Boa Vista', 'chacaras-nova-boa-vista', 'V1-D-531763'),
  (NULL::uuid, 'Chácaras Panaino', 'chacaras-panaino', 'V1-D-531829'),
  (NULL::uuid, 'Chácaras de Recreio - 2000', 'chacaras-de-recreio-2000', 'V1-D-518924'),
  (NULL::uuid, 'Condomínio Chácara Grota Azul', 'condominio-chacara-grota-azul', 'V1-D-518925'),
  (NULL::uuid, 'Condomínio Golden Park', 'condominio-golden-park', 'V1-D-493616'),
  (NULL::uuid, 'Conjunto Habitacional Jardim Primavera', 'conjunto-habitacional-jardim-primavera', 'V1-D-554906'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-494362'),
  (NULL::uuid, 'Jardim Adelaide', 'jardim-adelaide', 'V1-D-518926'),
  (NULL::uuid, 'Jardim Aline', 'jardim-aline', 'V1-D-531830'),
  (NULL::uuid, 'Jardim Amanda I', 'jardim-amanda-i', 'V1-D-518927'),
  (NULL::uuid, 'Jardim Amanda II', 'jardim-amanda-ii', 'V1-D-518928'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-493979'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-531831'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-518929'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-552159'),
  (NULL::uuid, 'Jardim Campos Verdes', 'jardim-campos-verdes', 'V1-D-518930'),
  (NULL::uuid, 'Jardim Carmen Cristina', 'jardim-carmen-cristina', 'V1-D-518931'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-531832'),
  (NULL::uuid, 'Jardim Estefânia', 'jardim-estefania', 'V1-D-531833'),
  (NULL::uuid, 'Jardim Estrela', 'jardim-estrela', 'V1-D-552154'),
  (NULL::uuid, 'Jardim Everest', 'jardim-everest', 'V1-D-518939'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-552160'),
  (NULL::uuid, 'Jardim Girassol', 'jardim-girassol', 'V1-D-518940'),
  (NULL::uuid, 'Jardim Golden Park Residence', 'jardim-golden-park-residence', 'V1-D-492704'),
  (NULL::uuid, 'Jardim Green Park Residence', 'jardim-green-park-residence', 'V1-D-550627'),
  (NULL::uuid, 'Jardim Interlagos', 'jardim-interlagos', 'V1-D-550255'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-531839'),
  (NULL::uuid, 'Jardim Lírio', 'jardim-lirio', 'V1-D-518942'),
  (NULL::uuid, 'Jardim Malta', 'jardim-malta', 'V1-D-518943'),
  (NULL::uuid, 'Jardim Minda', 'jardim-minda', 'V1-D-518945'),
  (NULL::uuid, 'Jardim Mirante de Sumaré', 'jardim-mirante-de-sumare', 'V1-D-518946'),
  (NULL::uuid, 'Jardim Nossa Senhora Auxiliadora', 'jardim-nossa-senhora-auxiliadora', 'V1-D-518947'),
  (NULL::uuid, 'Jardim Nossa Senhora da Penha', 'jardim-nossa-senhora-da-penha', 'V1-D-518948'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-518949'),
  (NULL::uuid, 'Jardim Nossa Senhora de Lourdes', 'jardim-nossa-senhora-de-lourdes', 'V1-D-537489'),
  (NULL::uuid, 'Jardim Nova Alvorada', 'jardim-nova-alvorada', 'V1-D-550254'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-543284'),
  (NULL::uuid, 'Jardim Nova Boa Vista', 'jardim-nova-boa-vista', 'V1-D-518950'),
  (NULL::uuid, 'Jardim Nova Europa', 'jardim-nova-europa', 'V1-D-531834'),
  (NULL::uuid, 'Jardim Nova Hortolândia I', 'jardim-nova-hortolandia-i', 'V1-D-518951'),
  (NULL::uuid, 'Jardim Nova Hortolândia II', 'jardim-nova-hortolandia-ii', 'V1-D-531835'),
  (NULL::uuid, 'Jardim Novo Cambuí', 'jardim-novo-cambui', 'V1-D-550252'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-518953'),
  (NULL::uuid, 'Jardim Novo Ângulo', 'jardim-novo-angulo', 'V1-D-518952'),
  (NULL::uuid, 'Jardim Orestes Ongaro', 'jardim-orestes-ongaro', 'V1-D-493120'),
  (NULL::uuid, 'Jardim Paulistinha', 'jardim-paulistinha', 'V1-D-531838'),
  (NULL::uuid, 'Jardim Residencial Firenze', 'jardim-residencial-firenze', 'V1-D-543285'),
  (NULL::uuid, 'Jardim Ricardo', 'jardim-ricardo', 'V1-D-518955'),
  (NULL::uuid, 'Jardim Rosolém', 'jardim-rosolem', 'V1-D-518956'),
  (NULL::uuid, 'Jardim Santa Amélia', 'jardim-santa-amelia', 'V1-D-518957'),
  (NULL::uuid, 'Jardim Santa Clara do Lago I', 'jardim-santa-clara-do-lago-i', 'V1-D-518959'),
  (NULL::uuid, 'Jardim Santa Clara do Lago II', 'jardim-santa-clara-do-lago-ii', 'V1-D-518960'),
  (NULL::uuid, 'Jardim Santa Cândida', 'jardim-santa-candida', 'V1-D-518958'),
  (NULL::uuid, 'Jardim Santa Emília', 'jardim-santa-emilia', 'V1-D-518961'),
  (NULL::uuid, 'Jardim Santa Esmeralda', 'jardim-santa-esmeralda', 'V1-D-518962'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-518963'),
  (NULL::uuid, 'Jardim Santa Izabel', 'jardim-santa-izabel', 'V1-D-518964'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-518965'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-518966'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-518967'),
  (NULL::uuid, 'Jardim Santiago', 'jardim-santiago', 'V1-D-531840'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-518968'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-518969'),
  (NULL::uuid, 'Jardim Stella', 'jardim-stella', 'V1-D-518938'),
  (NULL::uuid, 'Jardim Sumarezinho', 'jardim-sumarezinho', 'V1-D-518976'),
  (NULL::uuid, 'Jardim São Benedito', 'jardim-sao-benedito', 'V1-D-531841'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-518970'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-518971'),
  (NULL::uuid, 'Jardim São Felipe', 'jardim-sao-felipe', 'V1-D-1558461'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-494766'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-518972'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-518974'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-518975'),
  (NULL::uuid, 'Jardim Terras de Santo Antônio', 'jardim-terras-de-santo-antonio', 'V1-D-531842'),
  (NULL::uuid, 'Jardim Viagem', 'jardim-viagem', 'V1-D-518977'),
  (NULL::uuid, 'Jardim Vila Verde', 'jardim-vila-verde', 'V1-D-1560428'),
  (NULL::uuid, 'Jardim Villagio Ghiraldelli', 'jardim-villagio-ghiraldelli', 'V1-D-531844'),
  (NULL::uuid, 'Jardim das Colinas', 'jardim-das-colinas', 'V1-D-518932'),
  (NULL::uuid, 'Jardim das Figueiras II', 'jardim-das-figueiras-ii', 'V1-D-492703'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-518933'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-518934'),
  (NULL::uuid, 'Jardim de Mônaco', 'jardim-de-monaco', 'V1-D-494951'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-518935'),
  (NULL::uuid, 'Jardim do Brás', 'jardim-do-bras', 'V1-D-518936'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-518937'),
  (NULL::uuid, 'Loteamento Adventista Campineiro', 'loteamento-adventista-campineiro', 'V1-D-518978'),
  (NULL::uuid, 'Loteamento Recanto do Sol', 'loteamento-recanto-do-sol', 'V1-D-531847'),
  (NULL::uuid, 'Loteamento Remanso Campineiro', 'loteamento-remanso-campineiro', 'V1-D-518983'),
  (NULL::uuid, 'Núcleo Santa Isabel', 'nucleo-santa-isabel', 'V1-D-531851'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-494474'),
  (NULL::uuid, 'Paraíso Novo Ângulo', 'paraiso-novo-angulo', 'V1-D-552158'),
  (NULL::uuid, 'Parque Bellaville', 'parque-bellaville', 'V1-D-1558460'),
  (NULL::uuid, 'Parque Gabriel', 'parque-gabriel', 'V1-D-550253'),
  (NULL::uuid, 'Parque Horizonte', 'parque-horizonte', 'V1-D-531855'),
  (NULL::uuid, 'Parque Hortolândia', 'parque-hortolandia', 'V1-D-495047'),
  (NULL::uuid, 'Parque Odimar', 'parque-odimar', 'V1-D-518982'),
  (NULL::uuid, 'Parque Olívio Franceschini', 'parque-olivio-franceschini', 'V1-D-1560431'),
  (NULL::uuid, 'Parque Orestes Ôngaro', 'parque-orestes-ongaro', 'V1-D-518954'),
  (NULL::uuid, 'Parque Ortolândia', 'parque-ortolandia', 'V1-D-518981'),
  (NULL::uuid, 'Parque Perón', 'parque-peron', 'V1-D-531863'),
  (NULL::uuid, 'Parque Residencial João Luiz', 'parque-residencial-joao-luiz', 'V1-D-518941'),
  (NULL::uuid, 'Parque Residencial Maria de Lourdes', 'parque-residencial-maria-de-lourdes', 'V1-D-518944'),
  (NULL::uuid, 'Parque São Miguel', 'parque-sao-miguel', 'V1-D-518973'),
  (NULL::uuid, 'Parque Terras de Santa Maria', 'parque-terras-de-santa-maria', 'V1-D-1558462'),
  (NULL::uuid, 'Parque do Horto', 'parque-do-horto', 'V1-D-518979'),
  (NULL::uuid, 'Parque dos Pinheiros', 'parque-dos-pinheiros', 'V1-D-518980'),
  (NULL::uuid, 'Portal Lótus Do Campo', 'portal-lotus-do-campo', 'V1-D-1558466'),
  (NULL::uuid, 'Portal Primavera', 'portal-primavera', 'V1-D-1558463'),
  (NULL::uuid, 'Portal das Safiras', 'portal-das-safiras', 'V1-D-1558464'),
  (NULL::uuid, 'Portal dos Cristais', 'portal-dos-cristais', 'V1-D-1558465'),
  (NULL::uuid, 'Residencial Anauá', 'residencial-anaua', 'V1-D-1560427'),
  (NULL::uuid, 'Residencial Jardim de Mônaco', 'residencial-jardim-de-monaco', 'V1-D-1560432'),
  (NULL::uuid, 'Residencial Jardim do Jatobá', 'residencial-jardim-do-jatoba', 'V1-D-1560430'),
  (NULL::uuid, 'Sítio Panorama', 'sitio-panorama', 'V1-D-551746'),
  (NULL::uuid, 'Taquara Branca', 'taquara-branca', 'V1-D-492042'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-531865'),
  (NULL::uuid, 'Vila Conquista', 'vila-conquista', 'V1-D-531866'),
  (NULL::uuid, 'Vila Guedes', 'vila-guedes', 'V1-D-531867'),
  (NULL::uuid, 'Vila Inema', 'vila-inema', 'V1-D-518984'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-518985'),
  (NULL::uuid, 'Vila Real Continuaçao', 'vila-real-continuacao', 'V1-D-543283'),
  (NULL::uuid, 'Vila Real Santista', 'vila-real-santista', 'V1-D-518986'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-518987'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-518988'),
  (NULL::uuid, 'Villa Flora', 'villa-flora', 'V1-D-495197')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519071
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iacanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iacanga', 'SP', 'iacanga', 'V1-C-109190', 3519105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535681')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iacri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iacri', 'SP', 'iacri', 'V1-C-109191', 3519204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535818')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iaras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iaras', 'SP', 'iaras', 'V1-C-109192', 3519253, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537585')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519253
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibaté/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibaté', 'SP', 'ibate', 'V1-C-109193', 3519303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537586')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibirá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibirá', 'SP', 'ibira', 'V1-C-109195', 3519402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535734')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibirarema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibirarema', 'SP', 'ibirarema', 'V1-C-109196', 3519501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535603')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibitinga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibitinga', 'SP', 'ibitinga', 'V1-C-109197', 3519600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530746')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibiúna/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibiúna', 'SP', 'ibiuna', 'V1-C-109201', 3519709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro da Ressaca', 'bairro-da-ressaca', 'V1-D-498880'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-491973'),
  (NULL::uuid, 'Campo Verde', 'campo-verde', 'V1-D-494370'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530756'),
  (NULL::uuid, 'Cocais', 'cocais', 'V1-D-494350'),
  (NULL::uuid, 'Condomínio Colinas de Ibiúna', 'condominio-colinas-de-ibiuna', 'V1-D-493678'),
  (NULL::uuid, 'Condomínio Morada Do Sabiá', 'condominio-morada-do-sabia', 'V1-D-494365'),
  (NULL::uuid, 'Condomínio Porto de Ibiúna', 'condominio-porto-de-ibiuna', 'V1-D-491920'),
  (NULL::uuid, 'Condomínio Veleiros de Ibiúna', 'condominio-veleiros-de-ibiuna', 'V1-D-491919'),
  (NULL::uuid, 'Curral', 'curral', 'V1-D-491316'),
  (NULL::uuid, 'Do Cupim', 'do-cupim', 'V1-D-498881'),
  (NULL::uuid, 'Feital', 'feital', 'V1-D-491255'),
  (NULL::uuid, 'Ibiúna Garden', 'ibiuna-garden', 'V1-D-493015'),
  (NULL::uuid, 'Itangua I', 'itangua-i', 'V1-D-494737'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-490817'),
  (NULL::uuid, 'Jardim São Silvestre', 'jardim-sao-silvestre', 'V1-D-490765'),
  (NULL::uuid, 'Lageadinho', 'lageadinho', 'V1-D-492216'),
  (NULL::uuid, 'Piaí', 'piai', 'V1-D-491759'),
  (NULL::uuid, 'Piratuba', 'piratuba', 'V1-D-492979'),
  (NULL::uuid, 'Recreio', 'recreio', 'V1-D-1557731'),
  (NULL::uuid, 'Rosarial', 'rosarial', 'V1-D-493339'),
  (NULL::uuid, 'Sara Sara', 'sara-sara', 'V1-D-494158'),
  (NULL::uuid, 'Sorocabucu', 'sorocabucu', 'V1-D-491146'),
  (NULL::uuid, 'Sorocamirim', 'sorocamirim', 'V1-D-491050'),
  (NULL::uuid, 'Verava', 'verava', 'V1-D-491902'),
  (NULL::uuid, 'Votorantim', 'votorantim', 'V1-D-493963')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Icém/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Icém', 'SP', 'icem', 'V1-C-109202', 3519808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535792')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iepê/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iepê', 'SP', 'iepe', 'V1-C-109204', 3519907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535868')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Igaraçu do Tietê/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Igaraçu do Tietê', 'SP', 'igaracu-do-tiete', 'V1-C-109206', 3520004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535682')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Igarapava/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Igarapava', 'SP', 'igarapava', 'V1-C-109208', 3520103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537601')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Igaratá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Igaratá', 'SP', 'igarata', 'V1-C-109209', 3520202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-490992'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535560'),
  (NULL::uuid, 'Igarata', 'igarata', 'V1-D-314590'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-493083'),
  (NULL::uuid, 'Jardim Rosa Helena', 'jardim-rosa-helena', 'V1-D-494655'),
  (NULL::uuid, 'Paraíso Igaratá', 'paraiso-igarata', 'V1-D-491757'),
  (NULL::uuid, 'Solar Almeida Prado', 'solar-almeida-prado', 'V1-D-556257')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iguape/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iguape', 'SP', 'iguape', 'V1-C-109210', 3520301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra do Ribeira', 'barra-do-ribeira', 'V1-D-531693'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531692'),
  (NULL::uuid, 'Icapara', 'icapara', 'V1-D-548867'),
  (NULL::uuid, 'Itimirim', 'itimirim', 'V1-D-493008'),
  (NULL::uuid, 'Rócio', 'rocio', 'V1-D-531694')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ilhabela/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ilhabela', 'SP', 'ilhabela', 'V1-C-109214', 3520400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Armação', 'armacao', 'V1-D-492741'),
  (NULL::uuid, 'Barra Velha', 'barra-velha', 'V1-D-491501'),
  (NULL::uuid, 'Barreiros', 'barreiros', 'V1-D-491466'),
  (NULL::uuid, 'Bexiga', 'bexiga', 'V1-D-492718'),
  (NULL::uuid, 'Bonete', 'bonete', 'V1-D-491500'),
  (NULL::uuid, 'Borrifos', 'borrifos', 'V1-D-491499'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535541'),
  (NULL::uuid, 'Cocaia', 'cocaia', 'V1-D-491498'),
  (NULL::uuid, 'Costa Bela II', 'costa-bela-ii', 'V1-D-491497'),
  (NULL::uuid, 'Engenho D`Água', 'engenho-dagua', 'V1-D-491465'),
  (NULL::uuid, 'Furnas', 'furnas', 'V1-D-495220'),
  (NULL::uuid, 'Itaguaçú', 'itaguacu', 'V1-D-499473'),
  (NULL::uuid, 'Itaquanduba', 'itaquanduba', 'V1-D-491496'),
  (NULL::uuid, 'Jabaquara', 'jabaquara', 'V1-D-492738'),
  (NULL::uuid, 'Loteamento Fazenda Matias', 'loteamento-fazenda-matias', 'V1-D-491865'),
  (NULL::uuid, 'Morro da Cruz', 'morro-da-cruz', 'V1-D-491476'),
  (NULL::uuid, 'Pacuíba', 'pacuiba', 'V1-D-492739'),
  (NULL::uuid, 'Pequeá', 'pequea', 'V1-D-491475'),
  (NULL::uuid, 'Perequê', 'pereque', 'V1-D-550416'),
  (NULL::uuid, 'Piúva', 'piuva', 'V1-D-491474'),
  (NULL::uuid, 'Ponta da Sela', 'ponta-da-sela', 'V1-D-499480'),
  (NULL::uuid, 'Ponta das Canas', 'ponta-das-canas', 'V1-D-492740'),
  (NULL::uuid, 'Portinho', 'portinho', 'V1-D-491473'),
  (NULL::uuid, 'Praia da Feiticeira', 'praia-da-feiticeira', 'V1-D-498910'),
  (NULL::uuid, 'Praia da Figueira', 'praia-da-figueira', 'V1-D-491464'),
  (NULL::uuid, 'Praia do Curral', 'praia-do-curral', 'V1-D-492848'),
  (NULL::uuid, 'Praia do Julião', 'praia-do-juliao', 'V1-D-492017'),
  (NULL::uuid, 'Praia do Pinto', 'praia-do-pinto', 'V1-D-492737'),
  (NULL::uuid, 'Reino', 'reino', 'V1-D-491472'),
  (NULL::uuid, 'Saco da Capela', 'saco-da-capela', 'V1-D-491471'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-491470'),
  (NULL::uuid, 'Sepituba', 'sepituba', 'V1-D-491469'),
  (NULL::uuid, 'Siriúba', 'siriuba', 'V1-D-492742'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-494473'),
  (NULL::uuid, 'Tesouro da Colina', 'tesouro-da-colina', 'V1-D-491468'),
  (NULL::uuid, 'Veloso', 'veloso', 'V1-D-491467'),
  (NULL::uuid, 'Viana', 'viana', 'V1-D-492743'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-492707')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ilha Comprida/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ilha Comprida', 'SP', 'ilha-comprida', 'V1-C-109211', 3520426, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Balneário Adriana', 'balneario-adriana', 'V1-D-493962'),
  (NULL::uuid, 'Balneário Britânia', 'balneario-britania', 'V1-D-495316'),
  (NULL::uuid, 'Balneário Mar Azul', 'balneario-mar-azul', 'V1-D-491333'),
  (NULL::uuid, 'Balneário Monte Carlo', 'balneario-monte-carlo', 'V1-D-493961'),
  (NULL::uuid, 'Balneário Sarnambi', 'balneario-sarnambi', 'V1-D-491719'),
  (NULL::uuid, 'Balneário São Martinho', 'balneario-sao-martinho', 'V1-D-493956'),
  (NULL::uuid, 'Balneário Yemar', 'balneario-yemar', 'V1-D-493978'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531695'),
  (NULL::uuid, 'Pedrinhas', 'pedrinhas', 'V1-D-531696')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520426
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ilha Solteira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ilha Solteira', 'SP', 'ilha-solteira', 'V1-C-109213', 3520442, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535765')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520442
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Indaiatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Indaiatuba', 'SP', 'indaiatuba', 'V1-C-109216', 3520509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldrovândia', 'aldrovandia', 'V1-D-518989'),
  (NULL::uuid, 'Alto da Colina', 'alto-da-colina', 'V1-D-518991'),
  (NULL::uuid, 'Altos da Bela Vista', 'altos-da-bela-vista', 'V1-D-518992'),
  (NULL::uuid, 'Américan Park Empresarial NR', 'american-park-empresarial-nr', 'V1-D-549643'),
  (NULL::uuid, 'Aqui se Vive', 'aqui-se-vive', 'V1-D-533944'),
  (NULL::uuid, 'Caldeira', 'caldeira', 'V1-D-518997'),
  (NULL::uuid, 'Caribe Village', 'caribe-village', 'V1-D-494761'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-493574'),
  (NULL::uuid, 'Cecap I', 'cecap-i', 'V1-D-493572'),
  (NULL::uuid, 'Cecap II', 'cecap-ii', 'V1-D-493571'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518998'),
  (NULL::uuid, 'Chácara Alvorada', 'chacara-alvorada', 'V1-D-518999'),
  (NULL::uuid, 'Chácara Areal', 'chacara-areal', 'V1-D-519000'),
  (NULL::uuid, 'Chácara Belvedere', 'chacara-belvedere', 'V1-D-519001'),
  (NULL::uuid, 'Chácara Polaris', 'chacara-polaris', 'V1-D-519003'),
  (NULL::uuid, 'Chácara Viracopos', 'chacara-viracopos', 'V1-D-519006'),
  (NULL::uuid, 'Chácara do Trevo', 'chacara-do-trevo', 'V1-D-519002'),
  (NULL::uuid, 'Chácaras Videiras de Itaici', 'chacaras-videiras-de-itaici', 'V1-D-533947'),
  (NULL::uuid, 'Chácaras de Recreio Ingá', 'chacaras-de-recreio-inga', 'V1-D-519004'),
  (NULL::uuid, 'Cidade Nova I', 'cidade-nova-i', 'V1-D-519007'),
  (NULL::uuid, 'Cidade Nova II', 'cidade-nova-ii', 'V1-D-519008'),
  (NULL::uuid, 'Colinas de Indaiatuba', 'colinas-de-indaiatuba', 'V1-D-519009'),
  (NULL::uuid, 'Colinas de Indaiatuba II', 'colinas-de-indaiatuba-ii', 'V1-D-548471'),
  (NULL::uuid, 'Colinas do Mosteiro de Itaici', 'colinas-do-mosteiro-de-itaici', 'V1-D-519011'),
  (NULL::uuid, 'Comercial Vitória Martini', 'comercial-vitoria-martini', 'V1-D-549642'),
  (NULL::uuid, 'Condominio Vista Verde', 'condominio-vista-verde', 'V1-D-494750'),
  (NULL::uuid, 'Condomínio Altos de Itaici', 'condominio-altos-de-itaici', 'V1-D-491849'),
  (NULL::uuid, 'Condomínio Casa Bella', 'condominio-casa-bella', 'V1-D-493573'),
  (NULL::uuid, 'Condomínio Green Village', 'condominio-green-village', 'V1-D-491848'),
  (NULL::uuid, 'Condomínio Horizontown', 'condominio-horizontown', 'V1-D-493766'),
  (NULL::uuid, 'Condomínio Jardim Figueira', 'condominio-jardim-figueira', 'V1-D-493325'),
  (NULL::uuid, 'Condomínio Maison Du Parc', 'condominio-maison-du-parc', 'V1-D-493765'),
  (NULL::uuid, 'Condomínio Montreal Residence', 'condominio-montreal-residence', 'V1-D-493764'),
  (NULL::uuid, 'Condomínio Moradas de Itaici', 'condominio-moradas-de-itaici', 'V1-D-493763'),
  (NULL::uuid, 'Condomínio Reserva Vista Verde', 'condominio-reserva-vista-verde', 'V1-D-1560615'),
  (NULL::uuid, 'Condomínio Residencial Flamboyant', 'condominio-residencial-flamboyant', 'V1-D-1560619'),
  (NULL::uuid, 'Condomínio Residencial Victória', 'condominio-residencial-victoria', 'V1-D-493532'),
  (NULL::uuid, 'Condomínio Residencial Vila Inglesa', 'condominio-residencial-vila-inglesa', 'V1-D-493531'),
  (NULL::uuid, 'Condomínio Residencial Village Azaléia', 'condominio-residencial-village-azaleia', 'V1-D-491353'),
  (NULL::uuid, 'Condomínio Spazio Illuminare', 'condominio-spazio-illuminare', 'V1-D-491847'),
  (NULL::uuid, 'Condomínio Terra Magna', 'condominio-terra-magna', 'V1-D-494001'),
  (NULL::uuid, 'Condomínio Vila Residencial Avaí', 'condominio-vila-residencial-avai', 'V1-D-491768'),
  (NULL::uuid, 'Condomínio Villa Borghese', 'condominio-villa-borghese', 'V1-D-491103'),
  (NULL::uuid, 'Condomínio Villaggio Portofino', 'condominio-villaggio-portofino', 'V1-D-493696'),
  (NULL::uuid, 'Conjunto Habitacional Residencial Veredas da Conquista', 'conjunto-habitacional-residencial-veredas-da-conquista', 'V1-D-554369'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-494992'),
  (NULL::uuid, 'Distrito Industrial Bartolomai', 'distrito-industrial-bartolomai', 'V1-D-553750'),
  (NULL::uuid, 'Distrito Industrial Domingos Giomi', 'distrito-industrial-domingos-giomi', 'V1-D-519013'),
  (NULL::uuid, 'Distrito Industrial João Narezzi', 'distrito-industrial-joao-narezzi', 'V1-D-533950'),
  (NULL::uuid, 'Distrito Industrial Nova Era', 'distrito-industrial-nova-era', 'V1-D-519015'),
  (NULL::uuid, 'Distrito Industrial Vitória Martini', 'distrito-industrial-vitoria-martini', 'V1-D-493985'),
  (NULL::uuid, 'Europark Comercial', 'europark-comercial', 'V1-D-490718'),
  (NULL::uuid, 'Green View Village', 'green-view-village', 'V1-D-555529'),
  (NULL::uuid, 'Helvétia', 'helvetia', 'V1-D-533946'),
  (NULL::uuid, 'Helvétia Country', 'helvetia-country', 'V1-D-519019'),
  (NULL::uuid, 'Helvétia Polo Country', 'helvetia-polo-country', 'V1-D-519020'),
  (NULL::uuid, 'Itaici', 'itaici', 'V1-D-519021'),
  (NULL::uuid, 'Jardim Adriana', 'jardim-adriana', 'V1-D-519023'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-519024'),
  (NULL::uuid, 'Jardim Amstalden Residence', 'jardim-amstalden-residence', 'V1-D-552367'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-519025'),
  (NULL::uuid, 'Jardim Aquarius', 'jardim-aquarius', 'V1-D-552316'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-549314'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-549086'),
  (NULL::uuid, 'Jardim Bom Princípio', 'jardim-bom-principio', 'V1-D-542981'),
  (NULL::uuid, 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'V1-D-1560445'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-519029'),
  (NULL::uuid, 'Jardim Bréscia', 'jardim-brescia', 'V1-D-556563'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-519031'),
  (NULL::uuid, 'Jardim Casablanca', 'jardim-casablanca', 'V1-D-1560437'),
  (NULL::uuid, 'Jardim Cidade Jardim', 'jardim-cidade-jardim', 'V1-D-549113'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-549644'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-519032'),
  (NULL::uuid, 'Jardim Deolinda', 'jardim-deolinda', 'V1-D-493570'),
  (NULL::uuid, 'Jardim Dom Bosco', 'jardim-dom-bosco', 'V1-D-519035'),
  (NULL::uuid, 'Jardim Doutor Carlos Augusto de Camargo Andrade', 'jardim-doutor-carlos-augusto-de-camargo-andrade', 'V1-D-519038'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-519040'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-533964'),
  (NULL::uuid, 'Jardim Esplanada II', 'jardim-esplanada-ii', 'V1-D-545956'),
  (NULL::uuid, 'Jardim Esplendor', 'jardim-esplendor', 'V1-D-549087'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-542987'),
  (NULL::uuid, 'Jardim Europa II', 'jardim-europa-ii', 'V1-D-542988'),
  (NULL::uuid, 'Jardim Feres', 'jardim-feres', 'V1-D-519041'),
  (NULL::uuid, 'Jardim Figueira', 'jardim-figueira', 'V1-D-554504'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-493569'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-519042'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-519043'),
  (NULL::uuid, 'Jardim Hubert', 'jardim-hubert', 'V1-D-542985'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-519044'),
  (NULL::uuid, 'Jardim Itamaracá', 'jardim-itamaraca', 'V1-D-519045'),
  (NULL::uuid, 'Jardim Jequitibá', 'jardim-jequitiba', 'V1-D-533934'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-519047'),
  (NULL::uuid, 'Jardim Juscelino Kubitschek', 'jardim-juscelino-kubitschek', 'V1-D-550345'),
  (NULL::uuid, 'Jardim Kioto I', 'jardim-kioto-i', 'V1-D-533935'),
  (NULL::uuid, 'Jardim Kioto II', 'jardim-kioto-ii', 'V1-D-533936'),
  (NULL::uuid, 'Jardim Laguna', 'jardim-laguna', 'V1-D-556937'),
  (NULL::uuid, 'Jardim Maison Du Parc', 'jardim-maison-du-parc', 'V1-D-553749'),
  (NULL::uuid, 'Jardim Mantova', 'jardim-mantova', 'V1-D-1560442'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-519050'),
  (NULL::uuid, 'Jardim Marina', 'jardim-marina', 'V1-D-519051'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-554364'),
  (NULL::uuid, 'Jardim Moacyr Arruda', 'jardim-moacyr-arruda', 'V1-D-519052'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-556562'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-519053'),
  (NULL::uuid, 'Jardim Moriyama', 'jardim-moriyama', 'V1-D-556660'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-519054'),
  (NULL::uuid, 'Jardim Nely', 'jardim-nely', 'V1-D-519055'),
  (NULL::uuid, 'Jardim Nova Indaiá', 'jardim-nova-indaia', 'V1-D-519056'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-542990'),
  (NULL::uuid, 'Jardim Olinda', 'jardim-olinda', 'V1-D-519057'),
  (NULL::uuid, 'Jardim Oliveira Camargo', 'jardim-oliveira-camargo', 'V1-D-519058'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-519059'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-519060'),
  (NULL::uuid, 'Jardim Park Real', 'jardim-park-real', 'V1-D-556564'),
  (NULL::uuid, 'Jardim Patricia', 'jardim-patricia', 'V1-D-493568'),
  (NULL::uuid, 'Jardim Pau Preto', 'jardim-pau-preto', 'V1-D-519062'),
  (NULL::uuid, 'Jardim Paulista I', 'jardim-paulista-i', 'V1-D-551113'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-551114'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-551115'),
  (NULL::uuid, 'Jardim Pedroso', 'jardim-pedroso', 'V1-D-519063'),
  (NULL::uuid, 'Jardim Piemonte', 'jardim-piemonte', 'V1-D-1557729'),
  (NULL::uuid, 'Jardim Pompéia', 'jardim-pompeia', 'V1-D-519064'),
  (NULL::uuid, 'Jardim Portal de Itaici', 'jardim-portal-de-itaici', 'V1-D-549641'),
  (NULL::uuid, 'Jardim Portal do Sol', 'jardim-portal-do-sol', 'V1-D-552387'),
  (NULL::uuid, 'Jardim Portal dos Ipês', 'jardim-portal-dos-ipes', 'V1-D-549639'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-519065'),
  (NULL::uuid, 'Jardim Quintas da Terracota', 'jardim-quintas-da-terracota', 'V1-D-554366'),
  (NULL::uuid, 'Jardim Recanto do Valle', 'jardim-recanto-do-valle', 'V1-D-542982'),
  (NULL::uuid, 'Jardim Regente', 'jardim-regente', 'V1-D-542989'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-533941'),
  (NULL::uuid, 'Jardim Renata', 'jardim-renata', 'V1-D-519067'),
  (NULL::uuid, 'Jardim Reserva Bom Viver de Indaiatuba', 'jardim-reserva-bom-viver-de-indaiatuba', 'V1-D-554368'),
  (NULL::uuid, 'Jardim Residencial Alto de Itaici', 'jardim-residencial-alto-de-itaici', 'V1-D-556433'),
  (NULL::uuid, 'Jardim Residencial Dona Lucilla', 'jardim-residencial-dona-lucilla', 'V1-D-556559'),
  (NULL::uuid, 'Jardim Residencial Dona Maria Candida', 'jardim-residencial-dona-maria-candida', 'V1-D-1560439'),
  (NULL::uuid, 'Jardim Residencial Dona Maria José', 'jardim-residencial-dona-maria-jose', 'V1-D-556915'),
  (NULL::uuid, 'Jardim Residencial Helvétia Park I', 'jardim-residencial-helvetia-park-i', 'V1-D-555526'),
  (NULL::uuid, 'Jardim Residencial Helvétia Park II', 'jardim-residencial-helvetia-park-ii', 'V1-D-555527'),
  (NULL::uuid, 'Jardim Residencial Helvétia Park III', 'jardim-residencial-helvetia-park-iii', 'V1-D-555528'),
  (NULL::uuid, 'Jardim Residencial Maria Dulce', 'jardim-residencial-maria-dulce', 'V1-D-493533'),
  (NULL::uuid, 'Jardim Residencial Milano', 'jardim-residencial-milano', 'V1-D-556936'),
  (NULL::uuid, 'Jardim Residencial Nova Veneza', 'jardim-residencial-nova-veneza', 'V1-D-556560'),
  (NULL::uuid, 'Jardim Residencial Santa Clara', 'jardim-residencial-santa-clara', 'V1-D-550121'),
  (NULL::uuid, 'Jardim Residencial Terra Nobre', 'jardim-residencial-terra-nobre', 'V1-D-554365'),
  (NULL::uuid, 'Jardim Residencial Veneza', 'jardim-residencial-veneza', 'V1-D-556561'),
  (NULL::uuid, 'Jardim Residencial Viena', 'jardim-residencial-viena', 'V1-D-491354'),
  (NULL::uuid, 'Jardim Residencial Villa Suíça', 'jardim-residencial-villa-suica', 'V1-D-550123'),
  (NULL::uuid, 'Jardim Rossignatti', 'jardim-rossignatti', 'V1-D-519070'),
  (NULL::uuid, 'Jardim Rêmulo Zoppi', 'jardim-remulo-zoppi', 'V1-D-519066'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-519128'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-533942'),
  (NULL::uuid, 'Jardim Santiago', 'jardim-santiago', 'V1-D-519073'),
  (NULL::uuid, 'Jardim Sevilha', 'jardim-sevilha', 'V1-D-542991'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-519075'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-519076'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-519078'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-493528'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-519082'),
  (NULL::uuid, 'Jardim Tancredo Neves', 'jardim-tancredo-neves', 'V1-D-519084'),
  (NULL::uuid, 'Jardim Toscana', 'jardim-toscana', 'V1-D-556761'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-519086'),
  (NULL::uuid, 'Jardim Turim', 'jardim-turim', 'V1-D-493550'),
  (NULL::uuid, 'Jardim Umuarama', 'jardim-umuarama', 'V1-D-533933'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-493312'),
  (NULL::uuid, 'Jardim Valença', 'jardim-valenca', 'V1-D-548470'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-493762'),
  (NULL::uuid, 'Jardim Vila Paradiso', 'jardim-vila-paradiso', 'V1-D-542983'),
  (NULL::uuid, 'Jardim Villa Romana', 'jardim-villa-romana', 'V1-D-533939'),
  (NULL::uuid, 'Jardim Villa Sapezal', 'jardim-villa-sapezal', 'V1-D-1560606'),
  (NULL::uuid, 'Jardim Vista Verde', 'jardim-vista-verde', 'V1-D-494948'),
  (NULL::uuid, 'Jardim das Esmeraldas', 'jardim-das-esmeraldas', 'V1-D-519033'),
  (NULL::uuid, 'Jardim das Gaivotas', 'jardim-das-gaivotas', 'V1-D-1560451'),
  (NULL::uuid, 'Jardim das Maritacas', 'jardim-das-maritacas', 'V1-D-491846'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-519034'),
  (NULL::uuid, 'Jardim do Vale II', 'jardim-do-vale-ii', 'V1-D-493530'),
  (NULL::uuid, 'Jardim do Valle II', 'jardim-do-valle-ii', 'V1-D-542984'),
  (NULL::uuid, 'Jardim dos Amarais', 'jardim-dos-amarais', 'V1-D-493529'),
  (NULL::uuid, 'Jardim dos Aromas', 'jardim-dos-aromas', 'V1-D-495046'),
  (NULL::uuid, 'Jardim dos Colibris', 'jardim-dos-colibris', 'V1-D-494949'),
  (NULL::uuid, 'Jardim dos Lagos', 'jardim-dos-lagos', 'V1-D-555530'),
  (NULL::uuid, 'Jardim dos Laranjais', 'jardim-dos-laranjais', 'V1-D-542986'),
  (NULL::uuid, 'Jardins Di Roma', 'jardins-di-roma', 'V1-D-556935'),
  (NULL::uuid, 'Jardins do Império', 'jardins-do-imperio', 'V1-D-491845'),
  (NULL::uuid, 'João Pioli', 'joao-pioli', 'V1-D-533937'),
  (NULL::uuid, 'Lagos de Shanadu', 'lagos-de-shanadu', 'V1-D-519087'),
  (NULL::uuid, 'Lauro Bueno de Camargo', 'lauro-bueno-de-camargo', 'V1-D-533938'),
  (NULL::uuid, 'Loteamento Aldrovândia Gleba 2', 'loteamento-aldrovandia-gleba-2', 'V1-D-518990'),
  (NULL::uuid, 'Loteamento Residencial Vila Fahl', 'loteamento-residencial-vila-fahl', 'V1-D-1560443'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-549315'),
  (NULL::uuid, 'Mirim', 'mirim', 'V1-D-493119'),
  (NULL::uuid, 'Morro Torto', 'morro-torto', 'V1-D-519096'),
  (NULL::uuid, 'Núcleo Habitacional Brigadeiro Faria Lima', 'nucleo-habitacional-brigadeiro-faria-lima', 'V1-D-519097'),
  (NULL::uuid, 'Núcleo Residencial Professor Carlos Aldrovandi', 'nucleo-residencial-professor-carlos-aldrovandi', 'V1-D-519099'),
  (NULL::uuid, 'Park Gran Reserve', 'park-gran-reserve', 'V1-D-1558155'),
  (NULL::uuid, 'Parque Aristocrático Viracopos', 'parque-aristocratico-viracopos', 'V1-D-519100'),
  (NULL::uuid, 'Parque Barnabé', 'parque-barnabe', 'V1-D-1560450'),
  (NULL::uuid, 'Parque Boa Esperança', 'parque-boa-esperanca', 'V1-D-519101'),
  (NULL::uuid, 'Parque Campo Bonito', 'parque-campo-bonito', 'V1-D-556594'),
  (NULL::uuid, 'Parque Ecológico', 'parque-ecologico', 'V1-D-494618'),
  (NULL::uuid, 'Parque Nacional de Viracopos', 'parque-nacional-de-viracopos', 'V1-D-519106'),
  (NULL::uuid, 'Parque Presidente', 'parque-presidente', 'V1-D-519107'),
  (NULL::uuid, 'Parque Residencial Indaiá', 'parque-residencial-indaia', 'V1-D-519108'),
  (NULL::uuid, 'Parque Residencial Sabiás', 'parque-residencial-sabias', 'V1-D-556659'),
  (NULL::uuid, 'Parque São Lourenço', 'parque-sao-lourenco', 'V1-D-519109'),
  (NULL::uuid, 'Parque São Tomaz de Aquino', 'parque-sao-tomaz-de-aquino', 'V1-D-519110'),
  (NULL::uuid, 'Parque da Grama', 'parque-da-grama', 'V1-D-519102'),
  (NULL::uuid, 'Parque das Bandeiras', 'parque-das-bandeiras', 'V1-D-519103'),
  (NULL::uuid, 'Parque das Bandeiras 2', 'parque-das-bandeiras-2', 'V1-D-555532'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-519105'),
  (NULL::uuid, 'Pimenta', 'pimenta', 'V1-D-552315'),
  (NULL::uuid, 'Portal das Acácias', 'portal-das-acacias', 'V1-D-550122'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 1', 'recanto-campestre-internacional-de-viracopos-gleba-1', 'V1-D-519118'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 10', 'recanto-campestre-internacional-de-viracopos-gleba-10', 'V1-D-519127'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 2', 'recanto-campestre-internacional-de-viracopos-gleba-2', 'V1-D-555993'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 3', 'recanto-campestre-internacional-de-viracopos-gleba-3', 'V1-D-519120'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 4', 'recanto-campestre-internacional-de-viracopos-gleba-4', 'V1-D-519121'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 5', 'recanto-campestre-internacional-de-viracopos-gleba-5', 'V1-D-519123'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 6', 'recanto-campestre-internacional-de-viracopos-gleba-6', 'V1-D-519124'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 7', 'recanto-campestre-internacional-de-viracopos-gleba-7', 'V1-D-533945'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 8', 'recanto-campestre-internacional-de-viracopos-gleba-8', 'V1-D-519126'),
  (NULL::uuid, 'Recanto Campestre Internacional de Viracopos Gleba 9', 'recanto-campestre-internacional-de-viracopos-gleba-9', 'V1-D-519122'),
  (NULL::uuid, 'Recanto Campestre Viracopos Gleba 1', 'recanto-campestre-viracopos-gleba-1', 'V1-D-555164'),
  (NULL::uuid, 'Recanto Campestre Viracopos Gleba 2', 'recanto-campestre-viracopos-gleba-2', 'V1-D-519119'),
  (NULL::uuid, 'Recanto Campestre Viracopos Gleba 3', 'recanto-campestre-viracopos-gleba-3', 'V1-D-555992'),
  (NULL::uuid, 'Recanto das Flores', 'recanto-das-flores', 'V1-D-533948'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-533932'),
  (NULL::uuid, 'Recreio Campestre Jóia', 'recreio-campestre-joia', 'V1-D-519113'),
  (NULL::uuid, 'Reserva Itanhangá', 'reserva-itanhanga', 'V1-D-1560617'),
  (NULL::uuid, 'Reserva Petrus', 'reserva-petrus', 'V1-D-1560608'),
  (NULL::uuid, 'Reserva da Mata', 'reserva-da-mata', 'V1-D-1560621'),
  (NULL::uuid, 'Residencial Beira da Mata', 'residencial-beira-da-mata', 'V1-D-554367'),
  (NULL::uuid, 'Residencial Belle Ville Itaycy', 'residencial-belle-ville-itaycy', 'V1-D-493552'),
  (NULL::uuid, 'Residencial Casa do Lago', 'residencial-casa-do-lago', 'V1-D-1560613'),
  (NULL::uuid, 'Residencial Duas Marias', 'residencial-duas-marias', 'V1-D-492311'),
  (NULL::uuid, 'Residencial Evidências', 'residencial-evidencias', 'V1-D-1558407'),
  (NULL::uuid, 'Residencial Maison Blanche', 'residencial-maison-blanche', 'V1-D-493567'),
  (NULL::uuid, 'Residencial Milano', 'residencial-milano', 'V1-D-1560444'),
  (NULL::uuid, 'Residencial Monte Verde', 'residencial-monte-verde', 'V1-D-533940'),
  (NULL::uuid, 'Residencial Moradas de Itaici', 'residencial-moradas-de-itaici', 'V1-D-550124'),
  (NULL::uuid, 'Residencial Parque dos Guarantãs', 'residencial-parque-dos-guarantas', 'V1-D-493553'),
  (NULL::uuid, 'Residencial Saint Germain', 'residencial-saint-germain', 'V1-D-493527'),
  (NULL::uuid, 'Sitios Itaboraí', 'sitios-itaborai', 'V1-D-492006'),
  (NULL::uuid, 'Solar de Itamaracá', 'solar-de-itamaraca', 'V1-D-519132'),
  (NULL::uuid, 'Sítios de Recreio Colina', 'sitios-de-recreio-colina', 'V1-D-519131'),
  (NULL::uuid, 'Sítios de Recreio Jardins de Itaici', 'sitios-de-recreio-jardins-de-itaici', 'V1-D-545875'),
  (NULL::uuid, 'Terras de Itaici', 'terras-de-itaici', 'V1-D-519133'),
  (NULL::uuid, 'Tombadouro', 'tombadouro', 'V1-D-549316'),
  (NULL::uuid, 'Vale das Laranjeiras', 'vale-das-laranjeiras', 'V1-D-519135'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-519136'),
  (NULL::uuid, 'Vila Almeida', 'vila-almeida', 'V1-D-519137'),
  (NULL::uuid, 'Vila Alpes Suíços', 'vila-alpes-suicos', 'V1-D-553291'),
  (NULL::uuid, 'Vila Areal', 'vila-areal', 'V1-D-519139'),
  (NULL::uuid, 'Vila Aurora', 'vila-aurora', 'V1-D-519140'),
  (NULL::uuid, 'Vila Avaí', 'vila-avai', 'V1-D-519141'),
  (NULL::uuid, 'Vila Brizzola', 'vila-brizzola', 'V1-D-519144'),
  (NULL::uuid, 'Vila Bérgamo', 'vila-bergamo', 'V1-D-492977'),
  (NULL::uuid, 'Vila Castelo Branco', 'vila-castelo-branco', 'V1-D-519145'),
  (NULL::uuid, 'Vila Costa e Silva', 'vila-costa-e-silva', 'V1-D-519146'),
  (NULL::uuid, 'Vila Furlan', 'vila-furlan', 'V1-D-519148'),
  (NULL::uuid, 'Vila Georgina', 'vila-georgina', 'V1-D-519149'),
  (NULL::uuid, 'Vila Granada', 'vila-granada', 'V1-D-519151'),
  (NULL::uuid, 'Vila Homero', 'vila-homero', 'V1-D-519152'),
  (NULL::uuid, 'Vila Inglesa', 'vila-inglesa', 'V1-D-533929'),
  (NULL::uuid, 'Vila Lopes', 'vila-lopes', 'V1-D-519153'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-519154'),
  (NULL::uuid, 'Vila Maria Helena', 'vila-maria-helena', 'V1-D-519155'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-549313'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-519156'),
  (NULL::uuid, 'Vila Nossa Senhora da Candelária', 'vila-nossa-senhora-da-candelaria', 'V1-D-519157'),
  (NULL::uuid, 'Vila Pires da Cunha', 'vila-pires-da-cunha', 'V1-D-519159'),
  (NULL::uuid, 'Vila Residencial Green Park', 'vila-residencial-green-park', 'V1-D-549640'),
  (NULL::uuid, 'Vila Residencial Park Avenida', 'vila-residencial-park-avenida', 'V1-D-554183'),
  (NULL::uuid, 'Vila Rubens', 'vila-rubens', 'V1-D-519160'),
  (NULL::uuid, 'Vila Ruz Peres', 'vila-ruz-peres', 'V1-D-519161'),
  (NULL::uuid, 'Vila Sfeir', 'vila-sfeir', 'V1-D-519163'),
  (NULL::uuid, 'Vila Soriano', 'vila-soriano', 'V1-D-519164'),
  (NULL::uuid, 'Vila Suíça', 'vila-suica', 'V1-D-519165'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-519162'),
  (NULL::uuid, 'Vila Teller', 'vila-teller', 'V1-D-519167'),
  (NULL::uuid, 'Vila Todos os Santos', 'vila-todos-os-santos', 'V1-D-519168'),
  (NULL::uuid, 'Vila Vitória I', 'vila-vitoria-i', 'V1-D-519169'),
  (NULL::uuid, 'Vila Vitória II', 'vila-vitoria-ii', 'V1-D-519170'),
  (NULL::uuid, 'Villa Helvétia', 'villa-helvetia', 'V1-D-1560611'),
  (NULL::uuid, 'Villa das Palmeiras', 'villa-das-palmeiras', 'V1-D-493551'),
  (NULL::uuid, 'Villa dos Pinheiros', 'villa-dos-pinheiros', 'V1-D-1560609'),
  (NULL::uuid, 'Village Terras de Indaiá', 'village-terras-de-indaia', 'V1-D-533497'),
  (NULL::uuid, 'Villaggio Di Itaici', 'villaggio-di-itaici', 'V1-D-551999')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Indiana/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Indiana', 'SP', 'indiana', 'V1-C-109217', 3520608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535869')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Indiaporã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Indiaporã', 'SP', 'indiapora', 'V1-C-109218', 3520707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535790')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Inúbia Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Inúbia Paulista', 'SP', 'inubia-paulista', 'V1-C-109220', 3520806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535822')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipaussu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipaussu', 'SP', 'ipaussu', 'V1-C-109221', 3520905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535834')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3520905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iperó/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iperó', 'SP', 'ipero', 'V1-C-109222', 3521002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bacaetava', 'bacaetava', 'V1-D-492585'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-494617'),
  (NULL::uuid, 'Cagerê', 'cagere', 'V1-D-492896'),
  (NULL::uuid, 'Campos Vileta', 'campos-vileta', 'V1-D-493290'),
  (NULL::uuid, 'Capoavinha', 'capoavinha', 'V1-D-492123'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535593'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-492365'),
  (NULL::uuid, 'George Oetterer', 'george-oetterer', 'V1-D-493960'),
  (NULL::uuid, 'George Oettrer', 'george-oettrer', 'V1-D-537864'),
  (NULL::uuid, 'Guarapiranga', 'guarapiranga', 'V1-D-493064'),
  (NULL::uuid, 'Iperozinho', 'iperozinho', 'V1-D-494438'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-490569'),
  (NULL::uuid, 'Jardim Irene', 'jardim-irene', 'V1-D-492122'),
  (NULL::uuid, 'Jardim Joseli', 'jardim-joseli', 'V1-D-492121'),
  (NULL::uuid, 'Jardim Monções', 'jardim-moncoes', 'V1-D-492897'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-498890'),
  (NULL::uuid, 'Jardim Sartorelli', 'jardim-sartorelli', 'V1-D-492120'),
  (NULL::uuid, 'Jardim Vitorino', 'jardim-vitorino', 'V1-D-492119'),
  (NULL::uuid, 'Jutuba', 'jutuba', 'V1-D-494616'),
  (NULL::uuid, 'Narita Park', 'narita-park', 'V1-D-490586'),
  (NULL::uuid, 'Portal de Iperó', 'portal-de-ipero', 'V1-D-492118'),
  (NULL::uuid, 'Portal do Cedro', 'portal-do-cedro', 'V1-D-492117'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-493959'),
  (NULL::uuid, 'Sapetuba', 'sapetuba', 'V1-D-493958'),
  (NULL::uuid, 'Sítio Grande', 'sitio-grande', 'V1-D-491718'),
  (NULL::uuid, 'Vale das Orquídeas', 'vale-das-orquideas', 'V1-D-492059')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipeúna/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipeúna', 'SP', 'ipeuna', 'V1-C-109223', 3521101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535647'),
  (NULL::uuid, 'Condomínio Residencial Portal dos Nobres', 'condominio-residencial-portal-dos-nobres', 'V1-D-491418')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipiguá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipiguá', 'SP', 'ipigua', 'V1-C-109224', 3521150, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537713')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521150
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iporanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iporanga', 'SP', 'iporanga', 'V1-C-109225', 3521200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535594')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipuã', 'SP', 'ipua', 'V1-C-109226', 3521309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Capelinha', 'capelinha', 'V1-D-537944'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537603')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iracemápolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iracemápolis', 'SP', 'iracemapolis', 'V1-C-109227', 3521408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535649'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-490697'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-490836')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irapuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irapuã', 'SP', 'irapua', 'V1-C-109229', 3521507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535807')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irapuru/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irapuru', 'SP', 'irapuru', 'V1-C-109230', 3521606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535677')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaberá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaberá', 'SP', 'itabera', 'V1-C-109231', 3521705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535595')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaí', 'SP', 'itai', 'V1-C-109233', 3521804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535604')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itajobi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itajobi', 'SP', 'itajobi', 'V1-C-109235', 3521903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537604'),
  (NULL::uuid, 'Nova Cardoso', 'nova-cardoso', 'V1-D-537848')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3521903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaju/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaju', 'SP', 'itaju', 'V1-C-109236', 3522000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535683')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itanhaém/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itanhaém', 'SP', 'itanhaem', 'V1-C-109237', 3522109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Baixio', 'baixio', 'V1-D-491027'),
  (NULL::uuid, 'Balneario Santa Julia', 'balneario-santa-julia', 'V1-D-499114'),
  (NULL::uuid, 'Balneário Aclimação', 'balneario-aclimacao', 'V1-D-491296'),
  (NULL::uuid, 'Balneário Beatriz', 'balneario-beatriz', 'V1-D-493821'),
  (NULL::uuid, 'Balneário Campos Eliseos', 'balneario-campos-eliseos', 'V1-D-492605'),
  (NULL::uuid, 'Balneário Gaivotas', 'balneario-gaivotas', 'V1-D-494442'),
  (NULL::uuid, 'Balneário Jequitibá', 'balneario-jequitiba', 'V1-D-491025'),
  (NULL::uuid, 'Balneário Joia do Atlântico', 'balneario-joia-do-atlantico', 'V1-D-490713'),
  (NULL::uuid, 'Balneário Laranjeiras', 'balneario-laranjeiras', 'V1-D-492500'),
  (NULL::uuid, 'Balneário Marajá', 'balneario-maraja', 'V1-D-491085'),
  (NULL::uuid, 'Balneário Maramba', 'balneario-maramba', 'V1-D-493797'),
  (NULL::uuid, 'Balneário Marazul', 'balneario-marazul', 'V1-D-493266'),
  (NULL::uuid, 'Balneário Marrocos', 'balneario-marrocos', 'V1-D-491115'),
  (NULL::uuid, 'Balneário Novaro', 'balneario-novaro', 'V1-D-493817'),
  (NULL::uuid, 'Balneário Paranapuan', 'balneario-paranapuan', 'V1-D-491084'),
  (NULL::uuid, 'Balneário Pouso Alegre', 'balneario-pouso-alegre', 'V1-D-499107'),
  (NULL::uuid, 'Balneário Raul Cury', 'balneario-raul-cury', 'V1-D-556074'),
  (NULL::uuid, 'Balneário São Jorge', 'balneario-sao-jorge', 'V1-D-534914'),
  (NULL::uuid, 'Balneário Tropical', 'balneario-tropical', 'V1-D-492564'),
  (NULL::uuid, 'Balneário Tupy', 'balneario-tupy', 'V1-D-499110'),
  (NULL::uuid, 'Balneário Walquene', 'balneario-walquene', 'V1-D-491026'),
  (NULL::uuid, 'Balneário Yuri', 'balneario-yuri', 'V1-D-490918'),
  (NULL::uuid, 'Belas Artes', 'belas-artes', 'V1-D-531698'),
  (NULL::uuid, 'Bopiranga', 'bopiranga', 'V1-D-499109'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538457'),
  (NULL::uuid, 'Chácara das Tâmaras', 'chacara-das-tamaras', 'V1-D-492604'),
  (NULL::uuid, 'Cibratel I', 'cibratel-i', 'V1-D-499522'),
  (NULL::uuid, 'Cibratel II', 'cibratel-ii', 'V1-D-499526'),
  (NULL::uuid, 'Cidade Santa Júlia', 'cidade-santa-julia', 'V1-D-493264'),
  (NULL::uuid, 'Cidade de Anchieta', 'cidade-de-anchieta', 'V1-D-1559995'),
  (NULL::uuid, 'Estância Balneária de Itanhaém', 'estancia-balnearia-de-itanhaem', 'V1-D-493263'),
  (NULL::uuid, 'Guapiranga', 'guapiranga', 'V1-D-1561384'),
  (NULL::uuid, 'Guapurá', 'guapura', 'V1-D-1557732'),
  (NULL::uuid, 'Guarda Civil', 'guarda-civil', 'V1-D-1557724'),
  (NULL::uuid, 'Jamaica Interior', 'jamaica-interior', 'V1-D-1557722'),
  (NULL::uuid, 'Jardim Aguapeú', 'jardim-aguapeu', 'V1-D-492499'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-491617'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-492602'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-493815'),
  (NULL::uuid, 'Jardim Cibratel', 'jardim-cibratel', 'V1-D-499524'),
  (NULL::uuid, 'Jardim Comendador', 'jardim-comendador', 'V1-D-499113'),
  (NULL::uuid, 'Jardim Coronel', 'jardim-coronel', 'V1-D-493265'),
  (NULL::uuid, 'Jardim Corumbá', 'jardim-corumba', 'V1-D-499518'),
  (NULL::uuid, 'Jardim Diplomata', 'jardim-diplomata', 'V1-D-493262'),
  (NULL::uuid, 'Jardim Edel', 'jardim-edel', 'V1-D-492037'),
  (NULL::uuid, 'Jardim Fazendinha', 'jardim-fazendinha', 'V1-D-499519'),
  (NULL::uuid, 'Jardim Frankel', 'jardim-frankel', 'V1-D-490808'),
  (NULL::uuid, 'Jardim Grandesp', 'jardim-grandesp', 'V1-D-499511'),
  (NULL::uuid, 'Jardim Guacira', 'jardim-guacira', 'V1-D-492789'),
  (NULL::uuid, 'Jardim Ibera', 'jardim-ibera', 'V1-D-495604'),
  (NULL::uuid, 'Jardim Ieda', 'jardim-ieda', 'V1-D-490563'),
  (NULL::uuid, 'Jardim Italmar', 'jardim-italmar', 'V1-D-493261'),
  (NULL::uuid, 'Jardim Itanhaém', 'jardim-itanhaem', 'V1-D-493260'),
  (NULL::uuid, 'Jardim Itapel', 'jardim-itapel', 'V1-D-493259'),
  (NULL::uuid, 'Jardim Ivoty', 'jardim-ivoty', 'V1-D-493258'),
  (NULL::uuid, 'Jardim Jamaica', 'jardim-jamaica', 'V1-D-499111'),
  (NULL::uuid, 'Jardim Lindomar', 'jardim-lindomar', 'V1-D-499112'),
  (NULL::uuid, 'Jardim Luíza Mar', 'jardim-luiza-mar', 'V1-D-493819'),
  (NULL::uuid, 'Jardim Luíza Mar Mirim', 'jardim-luiza-mar-mirim', 'V1-D-493818'),
  (NULL::uuid, 'Jardim Magalhães', 'jardim-magalhaes', 'V1-D-494472'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-493814'),
  (NULL::uuid, 'Jardim Marilú', 'jardim-marilu', 'V1-D-493257'),
  (NULL::uuid, 'Jardim Nossa Senhora Sion', 'jardim-nossa-senhora-sion', 'V1-D-492606'),
  (NULL::uuid, 'Jardim Oásis II', 'jardim-oasis-ii', 'V1-D-493256'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-493820'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-499520'),
  (NULL::uuid, 'Jardim Ritamar', 'jardim-ritamar', 'V1-D-491960'),
  (NULL::uuid, 'Jardim Sabaúna', 'jardim-sabauna', 'V1-D-548752'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-491075'),
  (NULL::uuid, 'Jardim Satélite', 'jardim-satelite', 'V1-D-499517'),
  (NULL::uuid, 'Jardim Suarão', 'jardim-suarao', 'V1-D-499512'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-492749'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-493816'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-492566'),
  (NULL::uuid, 'Jardim Tanise', 'jardim-tanise', 'V1-D-490842'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-499115'),
  (NULL::uuid, 'Jardim Umuarama', 'jardim-umuarama', 'V1-D-499108'),
  (NULL::uuid, 'Jardim Valéria', 'jardim-valeria', 'V1-D-491108'),
  (NULL::uuid, 'Mosteiro', 'mosteiro', 'V1-D-499525'),
  (NULL::uuid, 'Nova Itanhaém', 'nova-itanhaem', 'V1-D-499521'),
  (NULL::uuid, 'Oasis', 'oasis', 'V1-D-1557726'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-492498'),
  (NULL::uuid, 'Parque Augustus', 'parque-augustus', 'V1-D-491028'),
  (NULL::uuid, 'Parque Balneário Itanhaém', 'parque-balneario-itanhaem', 'V1-D-499513'),
  (NULL::uuid, 'Parque Jequitiba', 'parque-jequitiba', 'V1-D-495603'),
  (NULL::uuid, 'Parque Novaro Itanhaém', 'parque-novaro-itanhaem', 'V1-D-492497'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-491029'),
  (NULL::uuid, 'Parque Riomar', 'parque-riomar', 'V1-D-492601'),
  (NULL::uuid, 'Parque Vergara', 'parque-vergara', 'V1-D-491283'),
  (NULL::uuid, 'Praia Mar', 'praia-mar', 'V1-D-495295'),
  (NULL::uuid, 'Praia dos Pescadores', 'praia-dos-pescadores', 'V1-D-499516'),
  (NULL::uuid, 'Praia dos Sonhos', 'praia-dos-sonhos', 'V1-D-499523'),
  (NULL::uuid, 'Raminho', 'raminho', 'V1-D-490799'),
  (NULL::uuid, 'Recanto dos Bandeirantes', 'recanto-dos-bandeirantes', 'V1-D-499116'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-1559685'),
  (NULL::uuid, 'Satelite', 'satelite', 'V1-D-1557723'),
  (NULL::uuid, 'Savoy', 'savoy', 'V1-D-499515'),
  (NULL::uuid, 'Savoy II', 'savoy-ii', 'V1-D-499514'),
  (NULL::uuid, 'Suarão', 'suarao', 'V1-D-1557725'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-493796'),
  (NULL::uuid, 'São Rafael', 'sao-rafael', 'V1-D-492403'),
  (NULL::uuid, 'Tupy', 'tupy', 'V1-D-1558178'),
  (NULL::uuid, 'Vila Leopoldina', 'vila-leopoldina', 'V1-D-556079'),
  (NULL::uuid, 'Vila Loty', 'vila-loty', 'V1-D-492603'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-530735'),
  (NULL::uuid, 'Vila Verde Mar', 'vila-verde-mar', 'V1-D-499106')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaoca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaoca', 'SP', 'itaoca', 'V1-C-109238', 3522158, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537605')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522158
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapecerica da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapecerica da Serra', 'SP', 'itapecerica-da-serra', 'V1-C-109239', 3522208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeinha', 'aldeinha', 'V1-D-530474'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519172'),
  (NULL::uuid, 'Chácara Alice', 'chacara-alice', 'V1-D-530670'),
  (NULL::uuid, 'Chácara Alpes', 'chacara-alpes', 'V1-D-519173'),
  (NULL::uuid, 'Chácara Balbina', 'chacara-balbina', 'V1-D-529196'),
  (NULL::uuid, 'Chácara Cinco Enes', 'chacara-cinco-enes', 'V1-D-519174'),
  (NULL::uuid, 'Chácara Colorado', 'chacara-colorado', 'V1-D-530463'),
  (NULL::uuid, 'Chácara Fischer', 'chacara-fischer', 'V1-D-519177'),
  (NULL::uuid, 'Chácara Guarani', 'chacara-guarani', 'V1-D-530590'),
  (NULL::uuid, 'Chácara Guarapiranga', 'chacara-guarapiranga', 'V1-D-519178'),
  (NULL::uuid, 'Chácara Hitoshi', 'chacara-hitoshi', 'V1-D-519179'),
  (NULL::uuid, 'Chácara Iracema', 'chacara-iracema', 'V1-D-530587'),
  (NULL::uuid, 'Chácara Italago', 'chacara-italago', 'V1-D-519180'),
  (NULL::uuid, 'Chácara Jardim Flórida', 'chacara-jardim-florida', 'V1-D-530586'),
  (NULL::uuid, 'Chácara Macedo', 'chacara-macedo', 'V1-D-539517'),
  (NULL::uuid, 'Chácara Recanto Bela Vista', 'chacara-recanto-bela-vista', 'V1-D-530588'),
  (NULL::uuid, 'Chácara Santa Maria', 'chacara-santa-maria', 'V1-D-519181'),
  (NULL::uuid, 'Chácara São Jorge', 'chacara-sao-jorge', 'V1-D-519182'),
  (NULL::uuid, 'Chácara Val de Palmas', 'chacara-val-de-palmas', 'V1-D-519183'),
  (NULL::uuid, 'Chácara Vista Alegre', 'chacara-vista-alegre', 'V1-D-519184'),
  (NULL::uuid, 'Chácara da Lagoa', 'chacara-da-lagoa', 'V1-D-519175'),
  (NULL::uuid, 'Chácara das Palmeiras', 'chacara-das-palmeiras', 'V1-D-519176'),
  (NULL::uuid, 'Cidade Santa Júlia', 'cidade-santa-julia', 'V1-D-519185'),
  (NULL::uuid, 'Cidade São Pedro', 'cidade-sao-pedro', 'V1-D-519186'),
  (NULL::uuid, 'Crispim', 'crispim', 'V1-D-519187'),
  (NULL::uuid, 'Embu Mirim', 'embu-mirim', 'V1-D-519188'),
  (NULL::uuid, 'Engenho', 'engenho', 'V1-D-519189'),
  (NULL::uuid, 'Ita Park', 'ita-park', 'V1-D-530637'),
  (NULL::uuid, 'Itaquaciara', 'itaquaciara', 'V1-D-519190'),
  (NULL::uuid, 'Jaceguava', 'jaceguava', 'V1-D-530461'),
  (NULL::uuid, 'Jardim Acácias', 'jardim-acacias', 'V1-D-530460'),
  (NULL::uuid, 'Jardim Analândia', 'jardim-analandia', 'V1-D-519191'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-519192'),
  (NULL::uuid, 'Jardim Balbina', 'jardim-balbina', 'V1-D-519193'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-530639'),
  (NULL::uuid, 'Jardim Branca Flor', 'jardim-branca-flor', 'V1-D-519194'),
  (NULL::uuid, 'Jardim Cinira', 'jardim-cinira', 'V1-D-519195'),
  (NULL::uuid, 'Jardim Convento', 'jardim-convento', 'V1-D-530583'),
  (NULL::uuid, 'Jardim Dara', 'jardim-dara', 'V1-D-519196'),
  (NULL::uuid, 'Jardim Diniz', 'jardim-diniz', 'V1-D-519200'),
  (NULL::uuid, 'Jardim Elisa', 'jardim-elisa', 'V1-D-519203'),
  (NULL::uuid, 'Jardim Esther', 'jardim-esther', 'V1-D-519204'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-519206'),
  (NULL::uuid, 'Jardim Horacina', 'jardim-horacina', 'V1-D-529200'),
  (NULL::uuid, 'Jardim Horizonte Azul', 'jardim-horizonte-azul', 'V1-D-533991'),
  (NULL::uuid, 'Jardim Idemori', 'jardim-idemori', 'V1-D-519207'),
  (NULL::uuid, 'Jardim Imperatriz', 'jardim-imperatriz', 'V1-D-519208'),
  (NULL::uuid, 'Jardim Itapecerica', 'jardim-itapecerica', 'V1-D-519209'),
  (NULL::uuid, 'Jardim Jacira', 'jardim-jacira', 'V1-D-519210'),
  (NULL::uuid, 'Jardim Maria Cristina', 'jardim-maria-cristina', 'V1-D-519211'),
  (NULL::uuid, 'Jardim Maribel', 'jardim-maribel', 'V1-D-530467'),
  (NULL::uuid, 'Jardim Marilu', 'jardim-marilu', 'V1-D-519212'),
  (NULL::uuid, 'Jardim Marmarita', 'jardim-marmarita', 'V1-D-519213'),
  (NULL::uuid, 'Jardim Mirante', 'jardim-mirante', 'V1-D-519214'),
  (NULL::uuid, 'Jardim Montesano', 'jardim-montesano', 'V1-D-519215'),
  (NULL::uuid, 'Jardim Neuza', 'jardim-neuza', 'V1-D-530598'),
  (NULL::uuid, 'Jardim Nisalves', 'jardim-nisalves', 'V1-D-519216'),
  (NULL::uuid, 'Jardim Nogueira', 'jardim-nogueira', 'V1-D-529197'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-530597'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-519217'),
  (NULL::uuid, 'Jardim Pelucio', 'jardim-pelucio', 'V1-D-519218'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-519219'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-530582'),
  (NULL::uuid, 'Jardim Renata', 'jardim-renata', 'V1-D-519220'),
  (NULL::uuid, 'Jardim Sampaio', 'jardim-sampaio', 'V1-D-519221'),
  (NULL::uuid, 'Jardim Santa Isabel', 'jardim-santa-isabel', 'V1-D-519222'),
  (NULL::uuid, 'Jardim Santa Júlia', 'jardim-santa-julia', 'V1-D-519223'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-519224'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-519225'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-519226'),
  (NULL::uuid, 'Jardim Sônia Maria', 'jardim-sonia-maria', 'V1-D-519227'),
  (NULL::uuid, 'Jardim Tereza Maria', 'jardim-tereza-maria', 'V1-D-519230'),
  (NULL::uuid, 'Jardim Valo Velho', 'jardim-valo-velho', 'V1-D-519228'),
  (NULL::uuid, 'Jardim Victória', 'jardim-victoria', 'V1-D-539588'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-519229'),
  (NULL::uuid, 'Jardim das Esmeraldas', 'jardim-das-esmeraldas', 'V1-D-519197'),
  (NULL::uuid, 'Jardim das Oliveiras', 'jardim-das-oliveiras', 'V1-D-519198'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-519199'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-519201'),
  (NULL::uuid, 'Jardim do Carmo II', 'jardim-do-carmo-ii', 'V1-D-529201'),
  (NULL::uuid, 'Jardim do Édem', 'jardim-do-edem', 'V1-D-519202'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-519231'),
  (NULL::uuid, 'Lagoa da Prata', 'lagoa-da-prata', 'V1-D-519232'),
  (NULL::uuid, 'Mombaça', 'mombaca', 'V1-D-519233'),
  (NULL::uuid, 'Morro da Mandioca', 'morro-da-mandioca', 'V1-D-529198'),
  (NULL::uuid, 'Olaria', 'olaria', 'V1-D-519234'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-519235'),
  (NULL::uuid, 'Parque Delfim Verde', 'parque-delfim-verde', 'V1-D-519236'),
  (NULL::uuid, 'Parque Horizonte Azul', 'parque-horizonte-azul', 'V1-D-535993'),
  (NULL::uuid, 'Parque Jandaia', 'parque-jandaia', 'V1-D-519237'),
  (NULL::uuid, 'Parque Paraíso', 'parque-paraiso', 'V1-D-519238'),
  (NULL::uuid, 'Parque Santa Adélia', 'parque-santa-adelia', 'V1-D-530462'),
  (NULL::uuid, 'Parque Santa Amélia', 'parque-santa-amelia', 'V1-D-519239'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-529199'),
  (NULL::uuid, 'Parque São Francisco', 'parque-sao-francisco', 'V1-D-519241'),
  (NULL::uuid, 'Parque São Lourenço', 'parque-sao-lourenco', 'V1-D-519242'),
  (NULL::uuid, 'Parque Yara Cecy', 'parque-yara-cecy', 'V1-D-519243'),
  (NULL::uuid, 'Potuverá', 'potuvera', 'V1-D-519244'),
  (NULL::uuid, 'Recanto da Floresta', 'recanto-da-floresta', 'V1-D-519245'),
  (NULL::uuid, 'Recanto da Serra', 'recanto-da-serra', 'V1-D-519246'),
  (NULL::uuid, 'Recanto dos Colibris', 'recanto-dos-colibris', 'V1-D-519247'),
  (NULL::uuid, 'Recreio Campestre', 'recreio-campestre', 'V1-D-519248'),
  (NULL::uuid, 'Recreio Primavera', 'recreio-primavera', 'V1-D-519249'),
  (NULL::uuid, 'Refúgio da Serra', 'refugio-da-serra', 'V1-D-530638'),
  (NULL::uuid, 'Ressaca', 'ressaca', 'V1-D-519250'),
  (NULL::uuid, 'Royal Park', 'royal-park', 'V1-D-519251'),
  (NULL::uuid, 'Sítio Pinheiros', 'sitio-pinheiros', 'V1-D-530585'),
  (NULL::uuid, 'Valo Velho', 'valo-velho', 'V1-D-519252'),
  (NULL::uuid, 'Vila Geni', 'vila-geni', 'V1-D-519253'),
  (NULL::uuid, 'Vila João Montesano', 'vila-joao-montesano', 'V1-D-519254'),
  (NULL::uuid, 'Vila Leonor', 'vila-leonor', 'V1-D-530596'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-519255')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapetininga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapetininga', 'SP', 'itapetininga', 'V1-C-109240', 3522307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cambuí', 'cambui', 'V1-D-550301'),
  (NULL::uuid, 'Central Parque 4-L', 'central-parque-4-l', 'V1-D-519256'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519257'),
  (NULL::uuid, 'Chapada Grande', 'chapada-grande', 'V1-D-555506'),
  (NULL::uuid, 'Chapadinha', 'chapadinha', 'V1-D-519260'),
  (NULL::uuid, 'Chácaras Alvorada', 'chacaras-alvorada', 'V1-D-519258'),
  (NULL::uuid, 'Conceição', 'conceicao', 'V1-D-519261'),
  (NULL::uuid, 'Conjunto Habitacional Itapetininga F3', 'conjunto-habitacional-itapetininga-f3', 'V1-D-550515'),
  (NULL::uuid, 'Conjunto Habitacional Nisshimbo do Brasil', 'conjunto-habitacional-nisshimbo-do-brasil', 'V1-D-519262'),
  (NULL::uuid, 'Curuçá', 'curuca', 'V1-D-491896'),
  (NULL::uuid, 'Estância Conceição', 'estancia-conceicao', 'V1-D-519263'),
  (NULL::uuid, 'Gramadão', 'gramadao', 'V1-D-491421'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-519264'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-519265'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-519267'),
  (NULL::uuid, 'Jardim Casa Grande', 'jardim-casa-grande', 'V1-D-519268'),
  (NULL::uuid, 'Jardim Colombo', 'jardim-colombo', 'V1-D-519269'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-519270'),
  (NULL::uuid, 'Jardim Florestal', 'jardim-florestal', 'V1-D-519275'),
  (NULL::uuid, 'Jardim Fogaça', 'jardim-fogaca', 'V1-D-519276'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-519277'),
  (NULL::uuid, 'Jardim Leonel', 'jardim-leonel', 'V1-D-519278'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-519279'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-519280'),
  (NULL::uuid, 'Jardim Maricota', 'jardim-maricota', 'V1-D-519281'),
  (NULL::uuid, 'Jardim Mesquita', 'jardim-mesquita', 'V1-D-519282'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-519283'),
  (NULL::uuid, 'Jardim Moraes Rosa', 'jardim-moraes-rosa', 'V1-D-519284'),
  (NULL::uuid, 'Jardim Nova Aliança', 'jardim-nova-alianca', 'V1-D-550084'),
  (NULL::uuid, 'Jardim Nova Era', 'jardim-nova-era', 'V1-D-519285'),
  (NULL::uuid, 'Jardim Novo Aeroporto', 'jardim-novo-aeroporto', 'V1-D-519286'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-519287'),
  (NULL::uuid, 'Jardim Santa Inêz', 'jardim-santa-inez', 'V1-D-519288'),
  (NULL::uuid, 'Jardim Shangri-lá', 'jardim-shangri-la', 'V1-D-519289'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-550517'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-550900'),
  (NULL::uuid, 'Jardim Vieira de Moraes', 'jardim-vieira-de-moraes', 'V1-D-519290'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-519271'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-519272'),
  (NULL::uuid, 'Jardim das Rosas', 'jardim-das-rosas', 'V1-D-519274'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-543594'),
  (NULL::uuid, 'Parque Atenas do Sul', 'parque-atenas-do-sul', 'V1-D-519291'),
  (NULL::uuid, 'Parque São Bento', 'parque-sao-bento', 'V1-D-534096'),
  (NULL::uuid, 'Parque da Lagoa', 'parque-da-lagoa', 'V1-D-519292'),
  (NULL::uuid, 'Portal da Figueira', 'portal-da-figueira', 'V1-D-519294'),
  (NULL::uuid, 'Retiro Santana', 'retiro-santana', 'V1-D-519295'),
  (NULL::uuid, 'Tupy', 'tupy', 'V1-D-519297'),
  (NULL::uuid, 'Turvo Rodrigues', 'turvo-rodrigues', 'V1-D-492202'),
  (NULL::uuid, 'Vale San Fernando', 'vale-san-fernando', 'V1-D-519298'),
  (NULL::uuid, 'Vatinga', 'vatinga', 'V1-D-492364'),
  (NULL::uuid, 'Vila Aliança', 'vila-alianca', 'V1-D-519299'),
  (NULL::uuid, 'Vila Alves', 'vila-alves', 'V1-D-519300'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-519301'),
  (NULL::uuid, 'Vila Apolo', 'vila-apolo', 'V1-D-553578'),
  (NULL::uuid, 'Vila Arruda', 'vila-arruda', 'V1-D-519303'),
  (NULL::uuid, 'Vila Asem', 'vila-asem', 'V1-D-519304'),
  (NULL::uuid, 'Vila Aurora', 'vila-aurora', 'V1-D-519305'),
  (NULL::uuid, 'Vila Ayres', 'vila-ayres', 'V1-D-519306'),
  (NULL::uuid, 'Vila Barth', 'vila-barth', 'V1-D-519307'),
  (NULL::uuid, 'Vila Belo Horizonte', 'vila-belo-horizonte', 'V1-D-519308'),
  (NULL::uuid, 'Vila Camarão', 'vila-camarao', 'V1-D-519309'),
  (NULL::uuid, 'Vila Carolina', 'vila-carolina', 'V1-D-519310'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-519311'),
  (NULL::uuid, 'Vila Cubatão', 'vila-cubatao', 'V1-D-519313'),
  (NULL::uuid, 'Vila Célia', 'vila-celia', 'V1-D-519312'),
  (NULL::uuid, 'Vila Deyse', 'vila-deyse', 'V1-D-519314'),
  (NULL::uuid, 'Vila Eldorado', 'vila-eldorado', 'V1-D-519316'),
  (NULL::uuid, 'Vila Esplanada', 'vila-esplanada', 'V1-D-519317'),
  (NULL::uuid, 'Vila Francisca', 'vila-francisca', 'V1-D-519318'),
  (NULL::uuid, 'Vila Garrido', 'vila-garrido', 'V1-D-519319'),
  (NULL::uuid, 'Vila Ginez', 'vila-ginez', 'V1-D-519320'),
  (NULL::uuid, 'Vila Godói', 'vila-godoi', 'V1-D-519321'),
  (NULL::uuid, 'Vila Grace', 'vila-grace', 'V1-D-519322'),
  (NULL::uuid, 'Vila Hungria', 'vila-hungria', 'V1-D-519324'),
  (NULL::uuid, 'Vila Itapetininga', 'vila-itapetininga', 'V1-D-519325'),
  (NULL::uuid, 'Vila José Salem', 'vila-jose-salem', 'V1-D-534091'),
  (NULL::uuid, 'Vila Judite', 'vila-judite', 'V1-D-519326'),
  (NULL::uuid, 'Vila Kalil Halak', 'vila-kalil-halak', 'V1-D-519327'),
  (NULL::uuid, 'Vila La Brunetti', 'vila-la-brunetti', 'V1-D-534226'),
  (NULL::uuid, 'Vila Leonor', 'vila-leonor', 'V1-D-519330'),
  (NULL::uuid, 'Vila Luiz Antônio', 'vila-luiz-antonio', 'V1-D-519331'),
  (NULL::uuid, 'Vila Macia', 'vila-macia', 'V1-D-519332'),
  (NULL::uuid, 'Vila Maciel', 'vila-maciel', 'V1-D-519333'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-519334'),
  (NULL::uuid, 'Vila Mazarino', 'vila-mazarino', 'V1-D-519336'),
  (NULL::uuid, 'Vila Mazzei', 'vila-mazzei', 'V1-D-519337'),
  (NULL::uuid, 'Vila Monteiro', 'vila-monteiro', 'V1-D-519338'),
  (NULL::uuid, 'Vila Nastri', 'vila-nastri', 'V1-D-519339'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-519340'),
  (NULL::uuid, 'Vila Nova Itapetininga', 'vila-nova-itapetininga', 'V1-D-519341'),
  (NULL::uuid, 'Vila Novo Horizonte', 'vila-novo-horizonte', 'V1-D-519342'),
  (NULL::uuid, 'Vila Olho D''Agua', 'vila-olho-dagua', 'V1-D-519343'),
  (NULL::uuid, 'Vila Oliveira', 'vila-oliveira', 'V1-D-519344'),
  (NULL::uuid, 'Vila Orestes', 'vila-orestes', 'V1-D-519345'),
  (NULL::uuid, 'Vila Palmeira', 'vila-palmeira', 'V1-D-550516'),
  (NULL::uuid, 'Vila Piedade', 'vila-piedade', 'V1-D-519347'),
  (NULL::uuid, 'Vila Popular', 'vila-popular', 'V1-D-519348'),
  (NULL::uuid, 'Vila Prado', 'vila-prado', 'V1-D-519349'),
  (NULL::uuid, 'Vila Prestes', 'vila-prestes', 'V1-D-519350'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-519351'),
  (NULL::uuid, 'Vila Recreio', 'vila-recreio', 'V1-D-519352'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-519353'),
  (NULL::uuid, 'Vila Reis', 'vila-reis', 'V1-D-519354'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-519355'),
  (NULL::uuid, 'Vila Rio Branco', 'vila-rio-branco', 'V1-D-519356'),
  (NULL::uuid, 'Vila Rocha', 'vila-rocha', 'V1-D-519357'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-519358'),
  (NULL::uuid, 'Vila Rubens', 'vila-rubens', 'V1-D-519359'),
  (NULL::uuid, 'Vila Salém', 'vila-salem', 'V1-D-519360'),
  (NULL::uuid, 'Vila Santa Isabel', 'vila-santa-isabel', 'V1-D-519361'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-519362'),
  (NULL::uuid, 'Vila Serafim', 'vila-serafim', 'V1-D-519367'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-519368'),
  (NULL::uuid, 'Vila Sottemo', 'vila-sottemo', 'V1-D-519369'),
  (NULL::uuid, 'Vila São Gonçalo', 'vila-sao-goncalo', 'V1-D-519363'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-519365'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-519366'),
  (NULL::uuid, 'Vila Vendramini', 'vila-vendramini', 'V1-D-519370'),
  (NULL::uuid, 'Vila Visaltino Gomes', 'vila-visaltino-gomes', 'V1-D-519371'),
  (NULL::uuid, 'Vila dos Bandeirantes', 'vila-dos-bandeirantes', 'V1-D-519315')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapeva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapeva', 'SP', 'itapeva', 'V1-C-109242', 3522406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Central Park', 'central-park', 'V1-D-519372'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519373'),
  (NULL::uuid, 'Colina dos Pinheiros', 'colina-dos-pinheiros', 'V1-D-532517'),
  (NULL::uuid, 'Conjunto Habitacional Danilo Luciano Gimenez', 'conjunto-habitacional-danilo-luciano-gimenez', 'V1-D-552769'),
  (NULL::uuid, 'Conjunto Habitacional Paulo VI', 'conjunto-habitacional-paulo-vi', 'V1-D-519375'),
  (NULL::uuid, 'Conjunto Habitacional São Camilo', 'conjunto-habitacional-sao-camilo', 'V1-D-519376'),
  (NULL::uuid, 'Conjunto Habitacional Tancredo Neves', 'conjunto-habitacional-tancredo-neves', 'V1-D-519377'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-519378'),
  (NULL::uuid, 'Horto do Ipê', 'horto-do-ipe', 'V1-D-519379'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-519380'),
  (NULL::uuid, 'Jardim América I', 'jardim-america-i', 'V1-D-519381'),
  (NULL::uuid, 'Jardim América II', 'jardim-america-ii', 'V1-D-519382'),
  (NULL::uuid, 'Jardim Beija-Flor', 'jardim-beija-flor', 'V1-D-519383'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-519384'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-519385'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-519386'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-519387'),
  (NULL::uuid, 'Jardim Dona Miriam', 'jardim-dona-miriam', 'V1-D-519388'),
  (NULL::uuid, 'Jardim Doutor Pinheiro', 'jardim-doutor-pinheiro', 'V1-D-519389'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-519390'),
  (NULL::uuid, 'Jardim Ferrari', 'jardim-ferrari', 'V1-D-519391'),
  (NULL::uuid, 'Jardim Grajaú', 'jardim-grajau', 'V1-D-519392'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-519393'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-519395'),
  (NULL::uuid, 'Jardim Maringá III', 'jardim-maringa-iii', 'V1-D-519396'),
  (NULL::uuid, 'Jardim Maringá IV', 'jardim-maringa-iv', 'V1-D-519397'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-519398'),
  (NULL::uuid, 'Jardim Nova Itapeva', 'jardim-nova-itapeva', 'V1-D-519399'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-519400'),
  (NULL::uuid, 'Jardim Pilar', 'jardim-pilar', 'V1-D-519401'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-532516'),
  (NULL::uuid, 'Jardim Pôr do Sol', 'jardim-por-do-sol', 'V1-D-519402'),
  (NULL::uuid, 'Jardim Santa Marina', 'jardim-santa-marina', 'V1-D-543563'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-519403'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-519404'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-543564'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-519405'),
  (NULL::uuid, 'Loteamento Longa Vida', 'loteamento-longa-vida', 'V1-D-519406'),
  (NULL::uuid, 'Parque Cimentolândia', 'parque-cimentolandia', 'V1-D-519407'),
  (NULL::uuid, 'Parque Nova Esperança', 'parque-nova-esperanca', 'V1-D-519408'),
  (NULL::uuid, 'Parque Paineiras', 'parque-paineiras', 'V1-D-519409'),
  (NULL::uuid, 'Parque Planalto', 'parque-planalto', 'V1-D-519410'),
  (NULL::uuid, 'Parque Residencial Itapeva', 'parque-residencial-itapeva', 'V1-D-519411'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-519412'),
  (NULL::uuid, 'Parque Vista Alegre', 'parque-vista-alegre', 'V1-D-519413'),
  (NULL::uuid, 'Recanto Pilão D''Agua', 'recanto-pilao-dagua', 'V1-D-519414'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-519416'),
  (NULL::uuid, 'Vila Boava', 'vila-boava', 'V1-D-519417'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-519418'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-519419'),
  (NULL::uuid, 'Vila Dom Bosco', 'vila-dom-bosco', 'V1-D-519420'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-519421'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-519422'),
  (NULL::uuid, 'Vila Maringá', 'vila-maringa', 'V1-D-519423'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-519424'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-519425'),
  (NULL::uuid, 'Vila Ophélia', 'vila-ophelia', 'V1-D-519426'),
  (NULL::uuid, 'Vila Ribas', 'vila-ribas', 'V1-D-519427'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-519428'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-519429'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-519434'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-519430'),
  (NULL::uuid, 'Vila São Francisco de Assis', 'vila-sao-francisco-de-assis', 'V1-D-519431'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-519432'),
  (NULL::uuid, 'Vila São Miguel', 'vila-sao-miguel', 'V1-D-519433'),
  (NULL::uuid, 'Vila Taquari', 'vila-taquari', 'V1-D-519435'),
  (NULL::uuid, 'Vila dos Comerciários', 'vila-dos-comerciarios', 'V1-D-532515'),
  (NULL::uuid, 'Vista Alegre II', 'vista-alegre-ii', 'V1-D-519437')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapevi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapevi', 'SP', 'itapevi', 'V1-C-109243', 3522505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Amador Bueno', 'amador-bueno', 'V1-D-519438'),
  (NULL::uuid, 'Ambuitá', 'ambuita', 'V1-D-492310'),
  (NULL::uuid, 'Caminho do Sol', 'caminho-do-sol', 'V1-D-519440'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519441'),
  (NULL::uuid, 'Chácara Santa Cecília', 'chacara-santa-cecilia', 'V1-D-519442'),
  (NULL::uuid, 'Chácara Silene', 'chacara-silene', 'V1-D-519443'),
  (NULL::uuid, 'Chácara Vitápolis', 'chacara-vitapolis', 'V1-D-519444'),
  (NULL::uuid, 'Chácaras Goiapa', 'chacaras-goiapa', 'V1-D-519445'),
  (NULL::uuid, 'Chácaras Lagoinha', 'chacaras-lagoinha', 'V1-D-519446'),
  (NULL::uuid, 'Chácaras Monte Serrat', 'chacaras-monte-serrat', 'V1-D-519447'),
  (NULL::uuid, 'Chácaras Nossa Senhora Aparecida', 'chacaras-nossa-senhora-aparecida', 'V1-D-519448'),
  (NULL::uuid, 'Chácaras Primavera', 'chacaras-primavera', 'V1-D-519449'),
  (NULL::uuid, 'Chácaras Santa Marina', 'chacaras-santa-marina', 'V1-D-519450'),
  (NULL::uuid, 'Chácaras Selva', 'chacaras-selva', 'V1-D-519451'),
  (NULL::uuid, 'Cidade da Saúde', 'cidade-da-saude', 'V1-D-519452'),
  (NULL::uuid, 'Cidade do Sol', 'cidade-do-sol', 'V1-D-519453'),
  (NULL::uuid, 'Condomínio Nova São Paulo', 'condominio-nova-sao-paulo', 'V1-D-519457'),
  (NULL::uuid, 'Condomínio Refúgio dos Pinheiros', 'condominio-refugio-dos-pinheiros', 'V1-D-519458'),
  (NULL::uuid, 'Conjunto Habitacional - Setor A', 'conjunto-habitacional-setor-a', 'V1-D-519454'),
  (NULL::uuid, 'Conjunto Habitacional - Setor B', 'conjunto-habitacional-setor-b', 'V1-D-519455'),
  (NULL::uuid, 'Conjunto Habitacional - Setor D', 'conjunto-habitacional-setor-d', 'V1-D-519456'),
  (NULL::uuid, 'Estrela Dalva', 'estrela-dalva', 'V1-D-519461'),
  (NULL::uuid, 'Estância São Francisco', 'estancia-sao-francisco', 'V1-D-519460'),
  (NULL::uuid, 'Granja Leda', 'granja-leda', 'V1-D-519462'),
  (NULL::uuid, 'Ingahi', 'ingahi', 'V1-D-519463'),
  (NULL::uuid, 'Itaparica', 'itaparica', 'V1-D-519464'),
  (NULL::uuid, 'Itapevi', 'itapevi', 'V1-D-519465'),
  (NULL::uuid, 'Itaqui', 'itaqui', 'V1-D-519466'),
  (NULL::uuid, 'J', 'j', 'V1-D-519439'),
  (NULL::uuid, 'Jacucai', 'jacucai', 'V1-D-519467'),
  (NULL::uuid, 'Jardim Alabama', 'jardim-alabama', 'V1-D-519468'),
  (NULL::uuid, 'Jardim Beatriz', 'jardim-beatriz', 'V1-D-519469'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-519470'),
  (NULL::uuid, 'Jardim Briquet', 'jardim-briquet', 'V1-D-519471'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-519473'),
  (NULL::uuid, 'Jardim Dona Elvira', 'jardim-dona-elvira', 'V1-D-519475'),
  (NULL::uuid, 'Jardim Dorotéia', 'jardim-doroteia', 'V1-D-519476'),
  (NULL::uuid, 'Jardim Gioia', 'jardim-gioia', 'V1-D-519477'),
  (NULL::uuid, 'Jardim Hokkaido', 'jardim-hokkaido', 'V1-D-519478'),
  (NULL::uuid, 'Jardim Itacolomi', 'jardim-itacolomi', 'V1-D-519479'),
  (NULL::uuid, 'Jardim Itaguassu', 'jardim-itaguassu', 'V1-D-519480'),
  (NULL::uuid, 'Jardim Itapevi', 'jardim-itapevi', 'V1-D-519481'),
  (NULL::uuid, 'Jardim Itapoã', 'jardim-itapoa', 'V1-D-519482'),
  (NULL::uuid, 'Jardim Julieta', 'jardim-julieta', 'V1-D-519483'),
  (NULL::uuid, 'Jardim Jurema', 'jardim-jurema', 'V1-D-519484'),
  (NULL::uuid, 'Jardim Maria Cecília', 'jardim-maria-cecilia', 'V1-D-519485'),
  (NULL::uuid, 'Jardim Maria Judite', 'jardim-maria-judite', 'V1-D-519486'),
  (NULL::uuid, 'Jardim Marina', 'jardim-marina', 'V1-D-519487'),
  (NULL::uuid, 'Jardim Maristela', 'jardim-maristela', 'V1-D-519488'),
  (NULL::uuid, 'Jardim Mirador', 'jardim-mirador', 'V1-D-519489'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-519490'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-519491'),
  (NULL::uuid, 'Jardim Nova Cotia', 'jardim-nova-cotia', 'V1-D-519492'),
  (NULL::uuid, 'Jardim Nova Itapevi', 'jardim-nova-itapevi', 'V1-D-519493'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-519494'),
  (NULL::uuid, 'Jardim Portela', 'jardim-portela', 'V1-D-519496'),
  (NULL::uuid, 'Jardim Portão Vermelho', 'jardim-portao-vermelho', 'V1-D-519495'),
  (NULL::uuid, 'Jardim Rosemary', 'jardim-rosemary', 'V1-D-519497'),
  (NULL::uuid, 'Jardim Ruth', 'jardim-ruth', 'V1-D-519498'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-519499'),
  (NULL::uuid, 'Jardim Santa Rita - 2a Parte', 'jardim-santa-rita-2a-parte', 'V1-D-519500'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-554858'),
  (NULL::uuid, 'Jardim Santo Américo', 'jardim-santo-americo', 'V1-D-519501'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-519502'),
  (NULL::uuid, 'Jardim Sorocabana', 'jardim-sorocabana', 'V1-D-519509'),
  (NULL::uuid, 'Jardim São Benedito', 'jardim-sao-benedito', 'V1-D-519503'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-519504'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-519505'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-519506'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-519507'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-519508'),
  (NULL::uuid, 'Jardim V Grande', 'jardim-v-grande', 'V1-D-519510'),
  (NULL::uuid, 'Jardim Vitápolis', 'jardim-vitapolis', 'V1-D-519511'),
  (NULL::uuid, 'Jardim da Rainha', 'jardim-da-rainha', 'V1-D-519474'),
  (NULL::uuid, 'Morada Da Serra', 'morada-da-serra', 'V1-D-494645'),
  (NULL::uuid, 'Morada das Nuvens', 'morada-das-nuvens', 'V1-D-519512'),
  (NULL::uuid, 'Parque Boa Esperança', 'parque-boa-esperanca', 'V1-D-519513'),
  (NULL::uuid, 'Parque Ciras', 'parque-ciras', 'V1-D-519514'),
  (NULL::uuid, 'Parque Itamarati', 'parque-itamarati', 'V1-D-519515'),
  (NULL::uuid, 'Parque Mira Flores', 'parque-mira-flores', 'V1-D-519516'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-519517'),
  (NULL::uuid, 'Parque Suburbano', 'parque-suburbano', 'V1-D-519518'),
  (NULL::uuid, 'Parque Wey', 'parque-wey', 'V1-D-549094'),
  (NULL::uuid, 'Polo Industrial', 'polo-industrial', 'V1-D-530579'),
  (NULL::uuid, 'Quatro Encruzilhadas', 'quatro-encruzilhadas', 'V1-D-493014'),
  (NULL::uuid, 'Recanto Camargo Ribeiro', 'recanto-camargo-ribeiro', 'V1-D-519519'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-519521'),
  (NULL::uuid, 'Recanto Verde dos Lagos', 'recanto-verde-dos-lagos', 'V1-D-519522'),
  (NULL::uuid, 'Recanto do Sossego', 'recanto-do-sossego', 'V1-D-519520'),
  (NULL::uuid, 'Residencial Colinas de São José', 'residencial-colinas-de-sao-jose', 'V1-D-549440'),
  (NULL::uuid, 'Residencial Parque Itamarati', 'residencial-parque-itamarati', 'V1-D-519523'),
  (NULL::uuid, 'Residencial Vale do Sol', 'residencial-vale-do-sol', 'V1-D-549772'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-519524'),
  (NULL::uuid, 'Transurb', 'transurb', 'V1-D-519525'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-519526'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-519527'),
  (NULL::uuid, 'Vila Aurora', 'vila-aurora', 'V1-D-519529'),
  (NULL::uuid, 'Vila Belmira', 'vila-belmira', 'V1-D-519530'),
  (NULL::uuid, 'Vila Dolores', 'vila-dolores', 'V1-D-519533'),
  (NULL::uuid, 'Vila Dona Paulina', 'vila-dona-paulina', 'V1-D-519534'),
  (NULL::uuid, 'Vila Doutor Cardoso', 'vila-doutor-cardoso', 'V1-D-519535'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-519536'),
  (NULL::uuid, 'Vila Iracema', 'vila-iracema', 'V1-D-519537'),
  (NULL::uuid, 'Vila Licia', 'vila-licia', 'V1-D-519538'),
  (NULL::uuid, 'Vila Lucila', 'vila-lucila', 'V1-D-519539'),
  (NULL::uuid, 'Vila Maria Christina', 'vila-maria-christina', 'V1-D-519540'),
  (NULL::uuid, 'Vila Maria de Jesus', 'vila-maria-de-jesus', 'V1-D-519541'),
  (NULL::uuid, 'Vila Neofarm', 'vila-neofarm', 'V1-D-519542'),
  (NULL::uuid, 'Vila Nova Esperança', 'vila-nova-esperanca', 'V1-D-519543'),
  (NULL::uuid, 'Vila Olinda', 'vila-olinda', 'V1-D-519545'),
  (NULL::uuid, 'Vila Olímpia', 'vila-olimpia', 'V1-D-519544'),
  (NULL::uuid, 'Vila Recanto Paulistano', 'vila-recanto-paulistano', 'V1-D-519546'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-519547'),
  (NULL::uuid, 'Vila Santa Flora', 'vila-santa-flora', 'V1-D-519548'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-519549'),
  (NULL::uuid, 'Vila Santo Antônio da Boa Vista', 'vila-santo-antonio-da-boa-vista', 'V1-D-519550'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-519551'),
  (NULL::uuid, 'Vila São Francisco (Glebas 1 A 3)', 'vila-sao-francisco-glebas-1-a-3', 'V1-D-519552'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-519553'),
  (NULL::uuid, 'Vila Verde', 'vila-verde', 'V1-D-493106'),
  (NULL::uuid, 'Vila das Chácaras', 'vila-das-chacaras', 'V1-D-519531'),
  (NULL::uuid, 'Vila das Flores', 'vila-das-flores', 'V1-D-519532'),
  (NULL::uuid, 'Vila Áurea', 'vila-aurea', 'V1-D-519528'),
  (NULL::uuid, 'dos Abreus', 'dos-abreus', 'V1-D-519459')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapira', 'SP', 'itapira', 'V1-C-109244', 3522604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-519555'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519556'),
  (NULL::uuid, 'Chácara Freitas', 'chacara-freitas', 'V1-D-519557'),
  (NULL::uuid, 'Chácara Santa Fé', 'chacara-santa-fe', 'V1-D-519558'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Achiles Galdi', 'conjunto-habitacional-doutor-achiles-galdi', 'V1-D-519560'),
  (NULL::uuid, 'Conjunto Habitacional Doutor José Secchi', 'conjunto-habitacional-doutor-jose-secchi', 'V1-D-519561'),
  (NULL::uuid, 'Conjunto Habitacional General Euclides Figueiredo', 'conjunto-habitacional-general-euclides-figueiredo', 'V1-D-519562'),
  (NULL::uuid, 'Conjunto Habitacional Humberto Carlos Passarela', 'conjunto-habitacional-humberto-carlos-passarela', 'V1-D-534313'),
  (NULL::uuid, 'Conjunto Habitacional Hélio Nicolai', 'conjunto-habitacional-helio-nicolai', 'V1-D-555816'),
  (NULL::uuid, 'Conjunto Habitacional Juscelino Kubitschek de Oliveira', 'conjunto-habitacional-juscelino-kubitschek-de-oliveira', 'V1-D-519563'),
  (NULL::uuid, 'Cubatão', 'cubatao', 'V1-D-519564'),
  (NULL::uuid, 'Estâncias de Recreio Santa Fé', 'estancias-de-recreio-santa-fe', 'V1-D-519598'),
  (NULL::uuid, 'Flávio Zacchi', 'flavio-zacchi', 'V1-D-534314'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-519565'),
  (NULL::uuid, 'Jardim Bonfim', 'jardim-bonfim', 'V1-D-519566'),
  (NULL::uuid, 'Jardim Camboriú', 'jardim-camboriu', 'V1-D-519567'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-519568'),
  (NULL::uuid, 'Jardim Galego', 'jardim-galego', 'V1-D-530323'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-519569'),
  (NULL::uuid, 'Jardim Isaura', 'jardim-isaura', 'V1-D-519570'),
  (NULL::uuid, 'Jardim Itamaracá', 'jardim-itamaraca', 'V1-D-519613'),
  (NULL::uuid, 'Jardim Itapema', 'jardim-itapema', 'V1-D-519571'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-519572'),
  (NULL::uuid, 'Jardim Ivete', 'jardim-ivete', 'V1-D-519573'),
  (NULL::uuid, 'Jardim Lindóia', 'jardim-lindoia', 'V1-D-519574'),
  (NULL::uuid, 'Jardim Macucos', 'jardim-macucos', 'V1-D-519575'),
  (NULL::uuid, 'Jardim Magali', 'jardim-magali', 'V1-D-519576'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-519577'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-519578'),
  (NULL::uuid, 'Jardim Raquel', 'jardim-raquel', 'V1-D-534064'),
  (NULL::uuid, 'Jardim Soares', 'jardim-soares', 'V1-D-519580'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-519581'),
  (NULL::uuid, 'Jardim Yara', 'jardim-yara', 'V1-D-519582'),
  (NULL::uuid, 'José Tonolli', 'jose-tonolli', 'V1-D-548783'),
  (NULL::uuid, 'Loteamento Conjunto Habitacional Antônio Assad Alcici', 'loteamento-conjunto-habitacional-antonio-assad-alcici', 'V1-D-519583'),
  (NULL::uuid, 'Loteamento Della Rocha', 'loteamento-della-rocha', 'V1-D-519584'),
  (NULL::uuid, 'Loteamento Elizeu do Espírito Santo', 'loteamento-elizeu-do-espirito-santo', 'V1-D-519585'),
  (NULL::uuid, 'Loteamento Habitacional Haldi', 'loteamento-habitacional-haldi', 'V1-D-519586'),
  (NULL::uuid, 'Loteamento José Casimiro Rodrigues', 'loteamento-jose-casimiro-rodrigues', 'V1-D-552876'),
  (NULL::uuid, 'Loteamento João de Barros', 'loteamento-joao-de-barros', 'V1-D-519587'),
  (NULL::uuid, 'Loteamento Nações Unidas', 'loteamento-nacoes-unidas', 'V1-D-519588'),
  (NULL::uuid, 'Loteamento Popular Istor Luppi', 'loteamento-popular-istor-luppi', 'V1-D-543576'),
  (NULL::uuid, 'Macumbé', 'macumbe', 'V1-D-519589'),
  (NULL::uuid, 'Mário Cega', 'mario-cega', 'V1-D-552038'),
  (NULL::uuid, 'Nenê Cega', 'nene-cega', 'V1-D-552039'),
  (NULL::uuid, 'Nova Itapira', 'nova-itapira', 'V1-D-519590'),
  (NULL::uuid, 'Parque Felicidade', 'parque-felicidade', 'V1-D-519591'),
  (NULL::uuid, 'Parque Fortaleza', 'parque-fortaleza', 'V1-D-519592'),
  (NULL::uuid, 'Parque Industrial Juvenal Leite', 'parque-industrial-juvenal-leite', 'V1-D-530326'),
  (NULL::uuid, 'Parque Progresso', 'parque-progresso', 'V1-D-530325'),
  (NULL::uuid, 'Parque Residencial Braz Cavenaghi', 'parque-residencial-braz-cavenaghi', 'V1-D-543575'),
  (NULL::uuid, 'Parque Santa Bárbara', 'parque-santa-barbara', 'V1-D-543577'),
  (NULL::uuid, 'Parque São Francisco', 'parque-sao-francisco', 'V1-D-519593'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-519594'),
  (NULL::uuid, 'Parque São Lucas', 'parque-sao-lucas', 'V1-D-519595'),
  (NULL::uuid, 'Pires', 'pires', 'V1-D-519596'),
  (NULL::uuid, 'Ponte Nova', 'ponte-nova', 'V1-D-553777'),
  (NULL::uuid, 'Prados', 'prados', 'V1-D-519597'),
  (NULL::uuid, 'Residencial Alonso Carmona Ortiz', 'residencial-alonso-carmona-ortiz', 'V1-D-554541'),
  (NULL::uuid, 'Salgados', 'salgados', 'V1-D-519599'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-519600'),
  (NULL::uuid, 'Santa Fé', 'santa-fe', 'V1-D-519601'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-519602'),
  (NULL::uuid, 'São Benedito', 'sao-benedito', 'V1-D-519603'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-519604'),
  (NULL::uuid, 'Vila Bazani', 'vila-bazani', 'V1-D-519605'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-519606'),
  (NULL::uuid, 'Vila Ilze', 'vila-ilze', 'V1-D-519607'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-519608'),
  (NULL::uuid, 'Vila Penha do Rio do Peixe', 'vila-penha-do-rio-do-peixe', 'V1-D-519609'),
  (NULL::uuid, 'Vila Pereira', 'vila-pereira', 'V1-D-519610'),
  (NULL::uuid, 'Vila Santa Marta', 'vila-santa-marta', 'V1-D-519611'),
  (NULL::uuid, 'Vila Vieira', 'vila-vieira', 'V1-D-519612')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapirapuã Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapirapuã Paulista', 'SP', 'itapirapua-paulista', 'V1-C-109245', 3522653, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536785'),
  (NULL::uuid, 'Ribeirão da Várzea', 'ribeirao-da-varzea', 'V1-D-537653')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522653
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itápolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itápolis', 'SP', 'itapolis', 'V1-C-109246', 3522703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537608'),
  (NULL::uuid, 'Quadro', 'quadro', 'V1-D-537901')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaporanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaporanga', 'SP', 'itaporanga', 'V1-C-109247', 3522802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535596')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapuí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapuí', 'SP', 'itapui', 'V1-C-109248', 3522901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535684'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-491013')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3522901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapura/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapura', 'SP', 'itapura', 'V1-C-109249', 3523008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535750')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaquaquecetuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaquaquecetuba', 'SP', 'itaquaquecetuba', 'V1-C-109250', 3523107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arujá Country Club', 'aruja-country-club', 'V1-D-519615'),
  (NULL::uuid, 'Campo da Venda', 'campo-da-venda', 'V1-D-519616'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519617'),
  (NULL::uuid, 'Chácara Coqueiro', 'chacara-coqueiro', 'V1-D-519619'),
  (NULL::uuid, 'Chácara Cuiabá', 'chacara-cuiaba', 'V1-D-519620'),
  (NULL::uuid, 'Chácara Dona Escolástica', 'chacara-dona-escolastica', 'V1-D-519621'),
  (NULL::uuid, 'Chácara Holiday', 'chacara-holiday', 'V1-D-519622'),
  (NULL::uuid, 'Chácara Maracanã', 'chacara-maracana', 'V1-D-519623'),
  (NULL::uuid, 'Chácara Progresso', 'chacara-progresso', 'V1-D-519624'),
  (NULL::uuid, 'Chácara São Joaquim', 'chacara-sao-joaquim', 'V1-D-519625'),
  (NULL::uuid, 'Chácara São Miguel', 'chacara-sao-miguel', 'V1-D-519626'),
  (NULL::uuid, 'Chácara Águas da Pedra', 'chacara-aguas-da-pedra', 'V1-D-519618'),
  (NULL::uuid, 'Cidade Kemel', 'cidade-kemel', 'V1-D-519627'),
  (NULL::uuid, 'Cidade Nova Louzada', 'cidade-nova-louzada', 'V1-D-519628'),
  (NULL::uuid, 'Condomínio  Arujazinho III Parte', 'condominio-arujazinho-iii-parte', 'V1-D-519629'),
  (NULL::uuid, 'Condomínio Arujazinho IV Parte', 'condominio-arujazinho-iv-parte', 'V1-D-519630'),
  (NULL::uuid, 'Condomínio Vilage', 'condominio-vilage', 'V1-D-519631'),
  (NULL::uuid, 'Conjunto Habitacional Jardim Odete II', 'conjunto-habitacional-jardim-odete-ii', 'V1-D-540588'),
  (NULL::uuid, 'Corredor', 'corredor', 'V1-D-519632'),
  (NULL::uuid, 'Cuiabá', 'cuiaba', 'V1-D-519633'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-519634'),
  (NULL::uuid, 'Estância Fraternidade', 'estancia-fraternidade', 'V1-D-519635'),
  (NULL::uuid, 'Estância Guatambu', 'estancia-guatambu', 'V1-D-519636'),
  (NULL::uuid, 'Estância Paraíso', 'estancia-paraiso', 'V1-D-519637'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-519638'),
  (NULL::uuid, 'Jaguari', 'jaguari', 'V1-D-519639'),
  (NULL::uuid, 'Jardim Adriana', 'jardim-adriana', 'V1-D-519640'),
  (NULL::uuid, 'Jardim Adriane', 'jardim-adriane', 'V1-D-519641'),
  (NULL::uuid, 'Jardim Alpes de Itaquá', 'jardim-alpes-de-itaqua', 'V1-D-519643'),
  (NULL::uuid, 'Jardim Altos de Itaquá', 'jardim-altos-de-itaqua', 'V1-D-519644'),
  (NULL::uuid, 'Jardim Amanda Caiubi', 'jardim-amanda-caiubi', 'V1-D-519645'),
  (NULL::uuid, 'Jardim Amaral', 'jardim-amaral', 'V1-D-519646'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-530394'),
  (NULL::uuid, 'Jardim Americano', 'jardim-americano', 'V1-D-519648'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-519647'),
  (NULL::uuid, 'Jardim Anita', 'jardim-anita', 'V1-D-519649'),
  (NULL::uuid, 'Jardim Aracaré', 'jardim-aracare', 'V1-D-519650'),
  (NULL::uuid, 'Jardim Belém', 'jardim-belem', 'V1-D-519651'),
  (NULL::uuid, 'Jardim Caiubi', 'jardim-caiubi', 'V1-D-519652'),
  (NULL::uuid, 'Jardim Campo Limpo', 'jardim-campo-limpo', 'V1-D-519653'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-519654'),
  (NULL::uuid, 'Jardim Coqueiro', 'jardim-coqueiro', 'V1-D-519655'),
  (NULL::uuid, 'Jardim Cristiano', 'jardim-cristiano', 'V1-D-519656'),
  (NULL::uuid, 'Jardim Deliy', 'jardim-deliy', 'V1-D-519659'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-519663'),
  (NULL::uuid, 'Jardim Fiorelo', 'jardim-fiorelo', 'V1-D-519665'),
  (NULL::uuid, 'Jardim Félix e Milton', 'jardim-felix-e-milton', 'V1-D-519664'),
  (NULL::uuid, 'Jardim Gonçalves', 'jardim-goncalves', 'V1-D-519666'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-519667'),
  (NULL::uuid, 'Jardim Horto do Ipê', 'jardim-horto-do-ipe', 'V1-D-549047'),
  (NULL::uuid, 'Jardim Ikes', 'jardim-ikes', 'V1-D-519668'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-519669'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-519670'),
  (NULL::uuid, 'Jardim Itaquá', 'jardim-itaqua', 'V1-D-519671'),
  (NULL::uuid, 'Jardim Japão', 'jardim-japao', 'V1-D-519672'),
  (NULL::uuid, 'Jardim Joandra', 'jardim-joandra', 'V1-D-519673'),
  (NULL::uuid, 'Jardim Josely', 'jardim-josely', 'V1-D-519674'),
  (NULL::uuid, 'Jardim Karine', 'jardim-karine', 'V1-D-519675'),
  (NULL::uuid, 'Jardim Luana', 'jardim-luana', 'V1-D-519676'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-519677'),
  (NULL::uuid, 'Jardim Lucinda', 'jardim-lucinda', 'V1-D-519678'),
  (NULL::uuid, 'Jardim Maragojipe', 'jardim-maragojipe', 'V1-D-519679'),
  (NULL::uuid, 'Jardim Marcelo', 'jardim-marcelo', 'V1-D-519680'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-519681'),
  (NULL::uuid, 'Jardim Maria Eliza', 'jardim-maria-eliza', 'V1-D-519682'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-545899'),
  (NULL::uuid, 'Jardim Maria Rosa II', 'jardim-maria-rosa-ii', 'V1-D-545900'),
  (NULL::uuid, 'Jardim Miray', 'jardim-miray', 'V1-D-519683'),
  (NULL::uuid, 'Jardim Morada Feliz', 'jardim-morada-feliz', 'V1-D-548479'),
  (NULL::uuid, 'Jardim Moraes', 'jardim-moraes', 'V1-D-530985'),
  (NULL::uuid, 'Jardim Mossapyra', 'jardim-mossapyra', 'V1-D-519685'),
  (NULL::uuid, 'Jardim Mônica', 'jardim-monica', 'V1-D-519684'),
  (NULL::uuid, 'Jardim Nascente', 'jardim-nascente', 'V1-D-519688'),
  (NULL::uuid, 'Jardim Nicea', 'jardim-nicea', 'V1-D-519689'),
  (NULL::uuid, 'Jardim Nossa Senhora D''Ajuda', 'jardim-nossa-senhora-dajuda', 'V1-D-519690'),
  (NULL::uuid, 'Jardim Nova Itaquá', 'jardim-nova-itaqua', 'V1-D-519691'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-519692'),
  (NULL::uuid, 'Jardim Nápoli', 'jardim-napoli', 'V1-D-519686'),
  (NULL::uuid, 'Jardim Nápoli I', 'jardim-napoli-i', 'V1-D-519687'),
  (NULL::uuid, 'Jardim Odete', 'jardim-odete', 'V1-D-519693'),
  (NULL::uuid, 'Jardim Odete II', 'jardim-odete-ii', 'V1-D-550316'),
  (NULL::uuid, 'Jardim Paineira', 'jardim-paineira', 'V1-D-519694'),
  (NULL::uuid, 'Jardim Patrícia', 'jardim-patricia', 'V1-D-519695'),
  (NULL::uuid, 'Jardim Piata A', 'jardim-piata-a', 'V1-D-519696'),
  (NULL::uuid, 'Jardim Piata B', 'jardim-piata-b', 'V1-D-519697'),
  (NULL::uuid, 'Jardim Pinheirinho', 'jardim-pinheirinho', 'V1-D-519698'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-519699'),
  (NULL::uuid, 'Jardim Rio Negro', 'jardim-rio-negro', 'V1-D-529318'),
  (NULL::uuid, 'Jardim Roseli', 'jardim-roseli', 'V1-D-545898'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-519700'),
  (NULL::uuid, 'Jardim Santa Luzia de Poa', 'jardim-santa-luzia-de-poa', 'V1-D-519701'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-541051'),
  (NULL::uuid, 'Jardim Santa Rita II', 'jardim-santa-rita-ii', 'V1-D-554865'),
  (NULL::uuid, 'Jardim Santo Antonio', 'jardim-santo-antonio', 'V1-D-519702'),
  (NULL::uuid, 'Jardim Serra Dourada', 'jardim-serra-dourada', 'V1-D-548480'),
  (NULL::uuid, 'Jardim Silvestre', 'jardim-silvestre', 'V1-D-519707'),
  (NULL::uuid, 'Jardim São Armando', 'jardim-sao-armando', 'V1-D-519703'),
  (NULL::uuid, 'Jardim São Jerônimo', 'jardim-sao-jeronimo', 'V1-D-519704'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-519705'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-519706'),
  (NULL::uuid, 'Jardim Tamem', 'jardim-tamem', 'V1-D-545901'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-519708'),
  (NULL::uuid, 'Jardim Valparaíso', 'jardim-valparaiso', 'V1-D-519709'),
  (NULL::uuid, 'Jardim Viana', 'jardim-viana', 'V1-D-519710'),
  (NULL::uuid, 'Jardim Zélia', 'jardim-zelia', 'V1-D-519711'),
  (NULL::uuid, 'Jardim da Estação', 'jardim-da-estacao', 'V1-D-519657'),
  (NULL::uuid, 'Jardim da Fonte', 'jardim-da-fonte', 'V1-D-519658'),
  (NULL::uuid, 'Jardim do Algarve', 'jardim-do-algarve', 'V1-D-519642'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-519660'),
  (NULL::uuid, 'Jardim do Vale', 'jardim-do-vale', 'V1-D-519661'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-519662'),
  (NULL::uuid, 'Mandi', 'mandi', 'V1-D-519712'),
  (NULL::uuid, 'Merenda', 'merenda', 'V1-D-519713'),
  (NULL::uuid, 'Morro Branco', 'morro-branco', 'V1-D-519714'),
  (NULL::uuid, 'O Pequeno Coração', 'o-pequeno-coracao', 'V1-D-519715'),
  (NULL::uuid, 'Parque Dirce', 'parque-dirce', 'V1-D-519716'),
  (NULL::uuid, 'Parque Macedo', 'parque-macedo', 'V1-D-519717'),
  (NULL::uuid, 'Parque Nossa Senhora das Graças', 'parque-nossa-senhora-das-gracas', 'V1-D-519718'),
  (NULL::uuid, 'Parque Novo Horizonte', 'parque-novo-horizonte', 'V1-D-519719'),
  (NULL::uuid, 'Parque Piratininga', 'parque-piratininga', 'V1-D-519720'),
  (NULL::uuid, 'Parque Piratininga II', 'parque-piratininga-ii', 'V1-D-519721'),
  (NULL::uuid, 'Parque Recanto Mônica', 'parque-recanto-monica', 'V1-D-519722'),
  (NULL::uuid, 'Parque Residencial Califórnia', 'parque-residencial-california', 'V1-D-519723'),
  (NULL::uuid, 'Parque Residencial Marengo', 'parque-residencial-marengo', 'V1-D-519724'),
  (NULL::uuid, 'Parque Residencial Scaffid', 'parque-residencial-scaffid', 'V1-D-519725'),
  (NULL::uuid, 'Parque Residencial Scaffid II', 'parque-residencial-scaffid-ii', 'V1-D-519726'),
  (NULL::uuid, 'Parque Residencial Souza Campos', 'parque-residencial-souza-campos', 'V1-D-519727'),
  (NULL::uuid, 'Parque São Pedro', 'parque-sao-pedro', 'V1-D-519728'),
  (NULL::uuid, 'Parque Viviane', 'parque-viviane', 'V1-D-519729'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-519730'),
  (NULL::uuid, 'Perobal', 'perobal', 'V1-D-519731'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-519732'),
  (NULL::uuid, 'Pium', 'pium', 'V1-D-519733'),
  (NULL::uuid, 'Quinta da Boa Vista (Industrial)', 'quinta-da-boa-vista-industrial', 'V1-D-519734'),
  (NULL::uuid, 'Quinta da Boa Vista (Residencial)', 'quinta-da-boa-vista-residencial', 'V1-D-519735'),
  (NULL::uuid, 'Residencial Furtuna', 'residencial-furtuna', 'V1-D-519737'),
  (NULL::uuid, 'Residencial Novo Horizonte', 'residencial-novo-horizonte', 'V1-D-519738'),
  (NULL::uuid, 'Residencial Palmas de Itaquá', 'residencial-palmas-de-itaqua', 'V1-D-519739'),
  (NULL::uuid, 'Residencial Pamela', 'residencial-pamela', 'V1-D-519740'),
  (NULL::uuid, 'Residencial Rancho Grande', 'residencial-rancho-grande', 'V1-D-519741'),
  (NULL::uuid, 'Ribeiro', 'ribeiro', 'V1-D-519742'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-519743'),
  (NULL::uuid, 'Sítio São Francisco', 'sitio-sao-francisco', 'V1-D-550276'),
  (NULL::uuid, 'Terra Prometida', 'terra-prometida', 'V1-D-530395'),
  (NULL::uuid, 'Tipoia', 'tipoia', 'V1-D-519744'),
  (NULL::uuid, 'Una', 'una', 'V1-D-519745'),
  (NULL::uuid, 'Veraneio Maracanã', 'veraneio-maracana', 'V1-D-519746'),
  (NULL::uuid, 'Vila Arizona', 'vila-arizona', 'V1-D-519747'),
  (NULL::uuid, 'Vila Augusta', 'vila-augusta', 'V1-D-519748'),
  (NULL::uuid, 'Vila Bartira', 'vila-bartira', 'V1-D-519749'),
  (NULL::uuid, 'Vila Bruno', 'vila-bruno', 'V1-D-519750'),
  (NULL::uuid, 'Vila Celeste', 'vila-celeste', 'V1-D-519751'),
  (NULL::uuid, 'Vila Dolores', 'vila-dolores', 'V1-D-519752'),
  (NULL::uuid, 'Vila Ercília', 'vila-ercilia', 'V1-D-519753'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-519754'),
  (NULL::uuid, 'Vila Ferlópolis', 'vila-ferlopolis', 'V1-D-519755'),
  (NULL::uuid, 'Vila Ferreira', 'vila-ferreira', 'V1-D-519756'),
  (NULL::uuid, 'Vila Florindo', 'vila-florindo', 'V1-D-519757'),
  (NULL::uuid, 'Vila Geni', 'vila-geni', 'V1-D-519758'),
  (NULL::uuid, 'Vila Gepina', 'vila-gepina', 'V1-D-519759'),
  (NULL::uuid, 'Vila Itaquassu', 'vila-itaquassu', 'V1-D-519761'),
  (NULL::uuid, 'Vila Itaquá Mirim', 'vila-itaqua-mirim', 'V1-D-519760'),
  (NULL::uuid, 'Vila Japão', 'vila-japao', 'V1-D-519762'),
  (NULL::uuid, 'Vila Londrina', 'vila-londrina', 'V1-D-519763'),
  (NULL::uuid, 'Vila Maria Augusta', 'vila-maria-augusta', 'V1-D-519764'),
  (NULL::uuid, 'Vila Menezes', 'vila-menezes', 'V1-D-519765'),
  (NULL::uuid, 'Vila Miranda', 'vila-miranda', 'V1-D-519766'),
  (NULL::uuid, 'Vila Monte Belo', 'vila-monte-belo', 'V1-D-519767'),
  (NULL::uuid, 'Vila Nely', 'vila-nely', 'V1-D-519768'),
  (NULL::uuid, 'Vila Passalacqua', 'vila-passalacqua', 'V1-D-519769'),
  (NULL::uuid, 'Vila Popular', 'vila-popular', 'V1-D-519770'),
  (NULL::uuid, 'Vila Rolândia', 'vila-rolandia', 'V1-D-519771'),
  (NULL::uuid, 'Vila Santa Bárbara', 'vila-santa-barbara', 'V1-D-519772'),
  (NULL::uuid, 'Vila São Carlos', 'vila-sao-carlos', 'V1-D-519773'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-519774'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-519775'),
  (NULL::uuid, 'Vila São Roberto', 'vila-sao-roberto', 'V1-D-519776'),
  (NULL::uuid, 'Vila Sônia', 'vila-sonia', 'V1-D-519777'),
  (NULL::uuid, 'Vila Ursulina', 'vila-ursulina', 'V1-D-519778'),
  (NULL::uuid, 'Vila Vermont', 'vila-vermont', 'V1-D-519779'),
  (NULL::uuid, 'Vila Virgínia', 'vila-virginia', 'V1-D-519780'),
  (NULL::uuid, 'Vila Zeferina', 'vila-zeferina', 'V1-D-519781'),
  (NULL::uuid, 'Vila Zesuína', 'vila-zesuina', 'V1-D-519782'),
  (NULL::uuid, 'residencial Flamboyant', 'residencial-flamboyant', 'V1-D-553869')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itararé/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itararé', 'SP', 'itarare', 'V1-C-109252', 3523206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530757'),
  (NULL::uuid, 'Cerrado', 'cerrado', 'V1-D-537674'),
  (NULL::uuid, 'Santa Bárbara', 'santa-barbara', 'V1-D-537679')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itariri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itariri', 'SP', 'itariri', 'V1-C-109253', 3523305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531700'),
  (NULL::uuid, 'Continental', 'continental', 'V1-D-494644')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itatiba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itatiba', 'SP', 'itatiba', 'V1-C-109254', 3523404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro Itapema', 'bairro-itapema', 'V1-D-519795'),
  (NULL::uuid, 'Bairro Morro Azul', 'bairro-morro-azul', 'V1-D-533556'),
  (NULL::uuid, 'Bairro Pedras de Ouro', 'bairro-pedras-de-ouro', 'V1-D-549680'),
  (NULL::uuid, 'Bairro Tapera Grande', 'bairro-tapera-grande', 'V1-D-533558'),
  (NULL::uuid, 'Bairro da Aparecidinha', 'bairro-da-aparecidinha', 'V1-D-533559'),
  (NULL::uuid, 'Bairro da Ponte', 'bairro-da-ponte', 'V1-D-519869'),
  (NULL::uuid, 'Bairro das Brotas', 'bairro-das-brotas', 'V1-D-533566'),
  (NULL::uuid, 'Bairro do Engenho', 'bairro-do-engenho', 'V1-D-519793'),
  (NULL::uuid, 'Bairro do Morro', 'bairro-do-morro', 'V1-D-551047'),
  (NULL::uuid, 'Bairro do Pinhal', 'bairro-do-pinhal', 'V1-D-519867'),
  (NULL::uuid, 'Bairro dos Baldos', 'bairro-dos-baldos', 'V1-D-549683'),
  (NULL::uuid, 'Bairro dos Machados', 'bairro-dos-machados', 'V1-D-533563'),
  (NULL::uuid, 'Bairro dos Pintos', 'bairro-dos-pintos', 'V1-D-533555'),
  (NULL::uuid, 'Bairro dos Pires', 'bairro-dos-pires', 'V1-D-491598'),
  (NULL::uuid, 'Cachoeiras do Imaratá', 'cachoeiras-do-imarata', 'V1-D-519783'),
  (NULL::uuid, 'Capela do Barreiro', 'capela-do-barreiro', 'V1-D-519784'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519785'),
  (NULL::uuid, 'Chácara San Martin I', 'chacara-san-martin-i', 'V1-D-519786'),
  (NULL::uuid, 'Chácara San Martin II', 'chacara-san-martin-ii', 'V1-D-519787'),
  (NULL::uuid, 'Chácara Santa Cruz dos Pires', 'chacara-santa-cruz-dos-pires', 'V1-D-519788'),
  (NULL::uuid, 'Chácaras Bredariol', 'chacaras-bredariol', 'V1-D-533548'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-519789'),
  (NULL::uuid, 'Cocais', 'cocais', 'V1-D-519790'),
  (NULL::uuid, 'Condomínio Itaembu', 'condominio-itaembu', 'V1-D-519794'),
  (NULL::uuid, 'Condomínio Residencial Beija-Flor', 'condominio-residencial-beija-flor', 'V1-D-519791'),
  (NULL::uuid, 'Condomínio San Giovanni', 'condominio-san-giovanni', 'V1-D-1558564'),
  (NULL::uuid, 'Condomínio Village das Palmeiras', 'condominio-village-das-palmeiras', 'V1-D-1558125'),
  (NULL::uuid, 'Condomínio Villagio Paradiso', 'condominio-villagio-paradiso', 'V1-D-493827'),
  (NULL::uuid, 'Distrito Industrial Alfredo Relo', 'distrito-industrial-alfredo-relo', 'V1-D-533545'),
  (NULL::uuid, 'Encosta do Sol', 'encosta-do-sol', 'V1-D-519792'),
  (NULL::uuid, 'Fazenda Malabar', 'fazenda-malabar', 'V1-D-533550'),
  (NULL::uuid, 'Giardino D'' Itália', 'giardino-d-italia', 'V1-D-533565'),
  (NULL::uuid, 'Jardim Alto de Santa Cruz', 'jardim-alto-de-santa-cruz', 'V1-D-519796'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-519798'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-519799'),
  (NULL::uuid, 'Jardim Arizona', 'jardim-arizona', 'V1-D-519800'),
  (NULL::uuid, 'Jardim Belém', 'jardim-belem', 'V1-D-519801'),
  (NULL::uuid, 'Jardim Carlos Borella', 'jardim-carlos-borella', 'V1-D-519802'),
  (NULL::uuid, 'Jardim Coronel Peroba', 'jardim-coronel-peroba', 'V1-D-519803'),
  (NULL::uuid, 'Jardim Delforno', 'jardim-delforno', 'V1-D-519807'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-519811'),
  (NULL::uuid, 'Jardim Ester', 'jardim-ester', 'V1-D-519812'),
  (NULL::uuid, 'Jardim Galetto', 'jardim-galetto', 'V1-D-519813'),
  (NULL::uuid, 'Jardim Harmonia', 'jardim-harmonia', 'V1-D-519814'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-519815'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-519816'),
  (NULL::uuid, 'Jardim Lúcia', 'jardim-lucia', 'V1-D-519817'),
  (NULL::uuid, 'Jardim Maria', 'jardim-maria', 'V1-D-519818'),
  (NULL::uuid, 'Jardim Mateus', 'jardim-mateus', 'V1-D-519819'),
  (NULL::uuid, 'Jardim Monte Verde', 'jardim-monte-verde', 'V1-D-519821'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-519822'),
  (NULL::uuid, 'Jardim México', 'jardim-mexico', 'V1-D-519820'),
  (NULL::uuid, 'Jardim Nardin', 'jardim-nardin', 'V1-D-519823'),
  (NULL::uuid, 'Jardim Nice', 'jardim-nice', 'V1-D-519824'),
  (NULL::uuid, 'Jardim Nossa Senhora das Graças', 'jardim-nossa-senhora-das-gracas', 'V1-D-519825'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-519826'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-519827'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-549682'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-519828'),
  (NULL::uuid, 'Jardim Palladino', 'jardim-palladino', 'V1-D-519829'),
  (NULL::uuid, 'Jardim Salessi', 'jardim-salessi', 'V1-D-519830'),
  (NULL::uuid, 'Jardim Santa Filomena', 'jardim-santa-filomena', 'V1-D-519831'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-519834'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-519835'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-519837'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-519836'),
  (NULL::uuid, 'Jardim São Luiz II', 'jardim-sao-luiz-ii', 'V1-D-519838'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-519839'),
  (NULL::uuid, 'Jardim Tereza', 'jardim-tereza', 'V1-D-519841'),
  (NULL::uuid, 'Jardim Verona', 'jardim-verona', 'V1-D-490722'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-519842'),
  (NULL::uuid, 'Jardim da Luz', 'jardim-da-luz', 'V1-D-533544'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-519804'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-519805'),
  (NULL::uuid, 'Jardim de Lucca', 'jardim-de-lucca', 'V1-D-519806'),
  (NULL::uuid, 'Jardim do Leste', 'jardim-do-leste', 'V1-D-519809'),
  (NULL::uuid, 'Jardim dos Lagos', 'jardim-dos-lagos', 'V1-D-519810'),
  (NULL::uuid, 'Loteamento Aída Haddad Jafet', 'loteamento-aida-haddad-jafet', 'V1-D-549529'),
  (NULL::uuid, 'Loteamento Caminhos do Sol', 'loteamento-caminhos-do-sol', 'V1-D-519844'),
  (NULL::uuid, 'Loteamento Fazenda Dona Carolina', 'loteamento-fazenda-dona-carolina', 'V1-D-1557873'),
  (NULL::uuid, 'Loteamento Fernando Momentel', 'loteamento-fernando-momentel', 'V1-D-519845'),
  (NULL::uuid, 'Loteamento Itatiba Country Club', 'loteamento-itatiba-country-club', 'V1-D-553579'),
  (NULL::uuid, 'Loteamento Itatiba Park', 'loteamento-itatiba-park', 'V1-D-533557'),
  (NULL::uuid, 'Loteamento Morrão da Força', 'loteamento-morrao-da-forca', 'V1-D-491328'),
  (NULL::uuid, 'Loteamento Padovani', 'loteamento-padovani', 'V1-D-533547'),
  (NULL::uuid, 'Loteamento Parque Empresarial Adelelmo Corradini', 'loteamento-parque-empresarial-adelelmo-corradini', 'V1-D-549501'),
  (NULL::uuid, 'Loteamento Parque da Colina II', 'loteamento-parque-da-colina-ii', 'V1-D-549650'),
  (NULL::uuid, 'Loteamento Rei de Ouro', 'loteamento-rei-de-ouro', 'V1-D-519846'),
  (NULL::uuid, 'Loteamento Residencial Central Park I', 'loteamento-residencial-central-park-i', 'V1-D-550821'),
  (NULL::uuid, 'Loteamento Residencial Central Park II', 'loteamento-residencial-central-park-ii', 'V1-D-549684'),
  (NULL::uuid, 'Loteamento Residencial Dolce Vita', 'loteamento-residencial-dolce-vita', 'V1-D-550053'),
  (NULL::uuid, 'Loteamento Residencial Terra Nova', 'loteamento-residencial-terra-nova', 'V1-D-549681'),
  (NULL::uuid, 'Loteamento Residencial Vale das Águas', 'loteamento-residencial-vale-das-aguas', 'V1-D-1558121'),
  (NULL::uuid, 'Loteamento Santo Antônio', 'loteamento-santo-antonio', 'V1-D-519847'),
  (NULL::uuid, 'Loteamento Vila Real', 'loteamento-vila-real', 'V1-D-533560'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-494991'),
  (NULL::uuid, 'Mombuca', 'mombuca', 'V1-D-519848'),
  (NULL::uuid, 'Monte Acropolis', 'monte-acropolis', 'V1-D-492041'),
  (NULL::uuid, 'Morada das Fontes', 'morada-das-fontes', 'V1-D-519849'),
  (NULL::uuid, 'Morada dos Pássaros', 'morada-dos-passaros', 'V1-D-519850'),
  (NULL::uuid, 'Nova Itatiba', 'nova-itatiba', 'V1-D-519851'),
  (NULL::uuid, 'Nova Suiça', 'nova-suica', 'V1-D-493118'),
  (NULL::uuid, 'Novo Cruzeiro', 'novo-cruzeiro', 'V1-D-519852'),
  (NULL::uuid, 'Núcleo Habitacional Pedro Costa', 'nucleo-habitacional-pedro-costa', 'V1-D-553830'),
  (NULL::uuid, 'Núcleo Habitacional Prefeito Erasmo Chrispim', 'nucleo-habitacional-prefeito-erasmo-chrispim', 'V1-D-533567'),
  (NULL::uuid, 'Núcleo Habitacional Roberto Panzarin', 'nucleo-habitacional-roberto-panzarin', 'V1-D-533546'),
  (NULL::uuid, 'Núcleo Residencial Abramo Delforno', 'nucleo-residencial-abramo-delforno', 'V1-D-519853'),
  (NULL::uuid, 'Núcleo Residencial Afonso Zupardo', 'nucleo-residencial-afonso-zupardo', 'V1-D-519854'),
  (NULL::uuid, 'Núcleo Residencial Doutor Luiz de Mattos Pimenta', 'nucleo-residencial-doutor-luiz-de-mattos-pimenta', 'V1-D-519855'),
  (NULL::uuid, 'Núcleo Residencial João Corradini', 'nucleo-residencial-joao-corradini', 'V1-D-519856'),
  (NULL::uuid, 'Núcleo Residencial Pedro Fumachi', 'nucleo-residencial-pedro-fumachi', 'V1-D-519857'),
  (NULL::uuid, 'Núcleo Residencial Porto Seguro', 'nucleo-residencial-porto-seguro', 'V1-D-519858'),
  (NULL::uuid, 'Núcleo Residencial Vale Verde', 'nucleo-residencial-vale-verde', 'V1-D-519859'),
  (NULL::uuid, 'Paraíso das Aves', 'paraiso-das-aves', 'V1-D-550241'),
  (NULL::uuid, 'Parque Industrial San Francisco', 'parque-industrial-san-francisco', 'V1-D-554891'),
  (NULL::uuid, 'Parque Nova Xampirra', 'parque-nova-xampirra', 'V1-D-519862'),
  (NULL::uuid, 'Parque São Francisco', 'parque-sao-francisco', 'V1-D-519863'),
  (NULL::uuid, 'Parque São Gabriel', 'parque-sao-gabriel', 'V1-D-519864'),
  (NULL::uuid, 'Parque São Vicente', 'parque-sao-vicente', 'V1-D-519865'),
  (NULL::uuid, 'Parque Tescarollo', 'parque-tescarollo', 'V1-D-519866'),
  (NULL::uuid, 'Parque da Colina', 'parque-da-colina', 'V1-D-533554'),
  (NULL::uuid, 'Parque da Fazenda', 'parque-da-fazenda', 'V1-D-519860'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-519861'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-491327'),
  (NULL::uuid, 'Pomar São Jorge', 'pomar-sao-jorge', 'V1-D-519868'),
  (NULL::uuid, 'Ponte Nova', 'ponte-nova', 'V1-D-519870'),
  (NULL::uuid, 'Portal da Colina', 'portal-da-colina', 'V1-D-519871'),
  (NULL::uuid, 'Portal de Itá', 'portal-de-ita', 'V1-D-1558565'),
  (NULL::uuid, 'Posse', 'posse', 'V1-D-491827'),
  (NULL::uuid, 'Real Parque Dom Pedro I', 'real-parque-dom-pedro-i', 'V1-D-519872'),
  (NULL::uuid, 'Recanto Beira Rio', 'recanto-beira-rio', 'V1-D-519873'),
  (NULL::uuid, 'Recanto Princesa da Colina', 'recanto-princesa-da-colina', 'V1-D-519877'),
  (NULL::uuid, 'Recanto da Paz', 'recanto-da-paz', 'V1-D-519874'),
  (NULL::uuid, 'Recanto das Estrelas', 'recanto-das-estrelas', 'V1-D-519875'),
  (NULL::uuid, 'Recanto do Parque', 'recanto-do-parque', 'V1-D-543635'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-519876'),
  (NULL::uuid, 'Recreio Costa Verde', 'recreio-costa-verde', 'V1-D-519878'),
  (NULL::uuid, 'Reserva Santa Rosa', 'reserva-santa-rosa', 'V1-D-494349'),
  (NULL::uuid, 'Residencial Fazenda Serrinha', 'residencial-fazenda-serrinha', 'V1-D-533553'),
  (NULL::uuid, 'Residencial Flamboyant', 'residencial-flamboyant', 'V1-D-533552'),
  (NULL::uuid, 'Residencial Grêmio', 'residencial-gremio', 'V1-D-519879'),
  (NULL::uuid, 'Residencial Itatiba Country Club', 'residencial-itatiba-country-club', 'V1-D-1558566'),
  (NULL::uuid, 'Residencial Moenda', 'residencial-moenda', 'V1-D-519880'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-554890'),
  (NULL::uuid, 'Summertime Barreiro', 'summertime-barreiro', 'V1-D-519882'),
  (NULL::uuid, 'Sítio da Moenda', 'sitio-da-moenda', 'V1-D-519881'),
  (NULL::uuid, 'Terras de San Marco', 'terras-de-san-marco', 'V1-D-519883'),
  (NULL::uuid, 'Terras de Santa Cruz', 'terras-de-santa-cruz', 'V1-D-533549'),
  (NULL::uuid, 'Terras de Savion', 'terras-de-savion', 'V1-D-519885'),
  (NULL::uuid, 'Terras de São Sebastião', 'terras-de-sao-sebastiao', 'V1-D-519884'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-519886'),
  (NULL::uuid, 'Vila Brasileira', 'vila-brasileira', 'V1-D-519887'),
  (NULL::uuid, 'Vila Capelletto', 'vila-capelletto', 'V1-D-519888'),
  (NULL::uuid, 'Vila Cassaro', 'vila-cassaro', 'V1-D-519889'),
  (NULL::uuid, 'Vila Centenário', 'vila-centenario', 'V1-D-519890'),
  (NULL::uuid, 'Vila Cremonesi', 'vila-cremonesi', 'V1-D-519891'),
  (NULL::uuid, 'Vila Cristo Redentor', 'vila-cristo-redentor', 'V1-D-519892'),
  (NULL::uuid, 'Vila Cruzeiro', 'vila-cruzeiro', 'V1-D-519893'),
  (NULL::uuid, 'Vila Fassina', 'vila-fassina', 'V1-D-519894'),
  (NULL::uuid, 'Vila Mutton', 'vila-mutton', 'V1-D-519895'),
  (NULL::uuid, 'Vila Penteado', 'vila-penteado', 'V1-D-519896'),
  (NULL::uuid, 'Vila Prudente de Moraes', 'vila-prudente-de-moraes', 'V1-D-519897'),
  (NULL::uuid, 'Vila Rita', 'vila-rita', 'V1-D-533551'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-519898'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-519899'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-519833'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-519900'),
  (NULL::uuid, 'Vila São Caetano', 'vila-sao-caetano', 'V1-D-519901'),
  (NULL::uuid, 'Village de Piemonte', 'village-de-piemonte', 'V1-D-491567'),
  (NULL::uuid, 'Village do Sol', 'village-do-sol', 'V1-D-534976'),
  (NULL::uuid, 'Ville Chamonix', 'ville-chamonix', 'V1-D-519902'),
  (NULL::uuid, 'Ville de France', 'ville-de-france', 'V1-D-533561'),
  (NULL::uuid, 'Vivendas do Engenho D''Água', 'vivendas-do-engenho-dagua', 'V1-D-519903'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494348')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itatinga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itatinga', 'SP', 'itatinga', 'V1-C-109255', 3523503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-553166'),
  (NULL::uuid, 'Engenheiro Serra', 'engenheiro-serra', 'V1-D-537617'),
  (NULL::uuid, 'Vila Nova Itatinga', 'vila-nova-itatinga', 'V1-D-535835')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itirapina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itirapina', 'SP', 'itirapina', 'V1-C-109256', 3523602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535652')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itirapuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itirapuã', 'SP', 'itirapua', 'V1-C-109257', 3523701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537613')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itobi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itobi', 'SP', 'itobi', 'V1-C-109258', 3523800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535655')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itu', 'SP', 'itu', 'V1-C-109260', 3523909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alphaville Itu', 'alphaville-itu', 'V1-D-1560077'),
  (NULL::uuid, 'Alto', 'alto', 'V1-D-519904'),
  (NULL::uuid, 'Alto da Vila Nova', 'alto-da-vila-nova', 'V1-D-519905'),
  (NULL::uuid, 'Alto das Palmeiras', 'alto-das-palmeiras', 'V1-D-519906'),
  (NULL::uuid, 'Altos de Itu', 'altos-de-itu', 'V1-D-554848'),
  (NULL::uuid, 'Apotribu', 'apotribu', 'V1-D-494434'),
  (NULL::uuid, 'Apotribu de Cima', 'apotribu-de-cima', 'V1-D-1560304'),
  (NULL::uuid, 'Bairro Campos de Santo Antônio', 'bairro-campos-de-santo-antonio', 'V1-D-519908'),
  (NULL::uuid, 'Beira Rio', 'beira-rio', 'V1-D-1560396'),
  (NULL::uuid, 'Bethaville 3 Empresarial', 'bethaville-3-empresarial', 'V1-D-1560397'),
  (NULL::uuid, 'Braiaia', 'braiaia', 'V1-D-550505'),
  (NULL::uuid, 'Brasil', 'brasil', 'V1-D-519907'),
  (NULL::uuid, 'Caiacatinga', 'caiacatinga', 'V1-D-492698'),
  (NULL::uuid, 'Canguiri', 'canguiri', 'V1-D-491300'),
  (NULL::uuid, 'Canjica', 'canjica', 'V1-D-1560275'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519909'),
  (NULL::uuid, 'Chafaris', 'chafaris', 'V1-D-519920'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-519910'),
  (NULL::uuid, 'Chácara Carolina', 'chacara-carolina', 'V1-D-534945'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-519913'),
  (NULL::uuid, 'Chácara Flórida', 'chacara-florida', 'V1-D-519914'),
  (NULL::uuid, 'Chácara Harmonia I', 'chacara-harmonia-i', 'V1-D-533692'),
  (NULL::uuid, 'Chácara Harmonia II', 'chacara-harmonia-ii', 'V1-D-533693'),
  (NULL::uuid, 'Chácara Palma', 'chacara-palma', 'V1-D-534935'),
  (NULL::uuid, 'Chácara Paraíso', 'chacara-paraiso', 'V1-D-519915'),
  (NULL::uuid, 'Chácara Residencial Paraíso Marriot', 'chacara-residencial-paraiso-marriot', 'V1-D-533686'),
  (NULL::uuid, 'Chácara Sete Quedas', 'chacara-sete-quedas', 'V1-D-534944'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-519917'),
  (NULL::uuid, 'Chácara dos Eucaliptos', 'chacara-dos-eucaliptos', 'V1-D-519912'),
  (NULL::uuid, 'Chácaras Agrícolas Bandeirantes', 'chacaras-agricolas-bandeirantes', 'V1-D-543473'),
  (NULL::uuid, 'Chácaras Berro D''Água', 'chacaras-berro-dagua', 'V1-D-533589'),
  (NULL::uuid, 'Chácaras Leonardi', 'chacaras-leonardi', 'V1-D-1560124'),
  (NULL::uuid, 'Chácaras Monte Verde', 'chacaras-monte-verde', 'V1-D-1560257'),
  (NULL::uuid, 'Chácaras Primavera', 'chacaras-primavera', 'V1-D-519916'),
  (NULL::uuid, 'Chácaras Reunidas Ipê', 'chacaras-reunidas-ipe', 'V1-D-534937'),
  (NULL::uuid, 'Chácaras Rincão', 'chacaras-rincao', 'V1-D-533685'),
  (NULL::uuid, 'Chácaras do Machado', 'chacaras-do-machado', 'V1-D-491954'),
  (NULL::uuid, 'Cidade Nova I', 'cidade-nova-i', 'V1-D-519921'),
  (NULL::uuid, 'Cidade Nova II', 'cidade-nova-ii', 'V1-D-519922'),
  (NULL::uuid, 'City Castello', 'city-castello', 'V1-D-519923'),
  (NULL::uuid, 'Condominio Residencial Ilha de Murano', 'condominio-residencial-ilha-de-murano', 'V1-D-1557911'),
  (NULL::uuid, 'Condominio Residencial Villaggios D'' Itália', 'condominio-residencial-villaggios-d-italia', 'V1-D-1557904'),
  (NULL::uuid, 'Condomínio Aldeia de Espanha', 'condominio-aldeia-de-espanha', 'V1-D-491576'),
  (NULL::uuid, 'Condomínio Bothanica Itu', 'condominio-bothanica-itu', 'V1-D-491952'),
  (NULL::uuid, 'Condomínio Campos de Santo Antônio', 'condominio-campos-de-santo-antonio', 'V1-D-492697'),
  (NULL::uuid, 'Condomínio Fazenda Kurumin', 'condominio-fazenda-kurumin', 'V1-D-493117'),
  (NULL::uuid, 'Condomínio Fazenda Vila Real de Itu', 'condominio-fazenda-vila-real-de-itu', 'V1-D-519926'),
  (NULL::uuid, 'Condomínio Fechado Bothanica Itu', 'condominio-fechado-bothanica-itu', 'V1-D-1560062'),
  (NULL::uuid, 'Condomínio Plaza Athénée', 'condominio-plaza-athenee', 'V1-D-492696'),
  (NULL::uuid, 'Condomínio Portal de Itu', 'condominio-portal-de-itu', 'V1-D-519924'),
  (NULL::uuid, 'Condomínio Portela', 'condominio-portela', 'V1-D-491953'),
  (NULL::uuid, 'Condomínio Residencial Bosque Santa Rosa', 'condominio-residencial-bosque-santa-rosa', 'V1-D-1557907'),
  (NULL::uuid, 'Condomínio Residencial Mont Blanc', 'condominio-residencial-mont-blanc', 'V1-D-1557909'),
  (NULL::uuid, 'Condomínio Terras Di Leonardi', 'condominio-terras-di-leonardi', 'V1-D-492695'),
  (NULL::uuid, 'Condomínio Terras de Santa Maria', 'condominio-terras-de-santa-maria', 'V1-D-494615'),
  (NULL::uuid, 'Condomínio Terras de São José', 'condominio-terras-de-sao-jose', 'V1-D-519972'),
  (NULL::uuid, 'Condomínio Village Castelo', 'condominio-village-castelo', 'V1-D-493116'),
  (NULL::uuid, 'Condomínio Villas do Golfe', 'condominio-villas-do-golfe', 'V1-D-1557432'),
  (NULL::uuid, 'Condomínio Xapada Parque Ytu', 'condominio-xapada-parque-ytu', 'V1-D-495437'),
  (NULL::uuid, 'Conjunto Habitacional União', 'conjunto-habitacional-uniao', 'V1-D-533687'),
  (NULL::uuid, 'Cruz das Almas', 'cruz-das-almas', 'V1-D-519925'),
  (NULL::uuid, 'Estância Vila Verde', 'estancia-vila-verde', 'V1-D-533962'),
  (NULL::uuid, 'Fazenda Vila Real de Itu', 'fazenda-vila-real-de-itu', 'V1-D-1560008'),
  (NULL::uuid, 'Fazenda da Mata', 'fazenda-da-mata', 'V1-D-533588'),
  (NULL::uuid, 'Granjas Bela Vista', 'granjas-bela-vista', 'V1-D-549755'),
  (NULL::uuid, 'Itaim', 'itaim', 'V1-D-519927'),
  (NULL::uuid, 'Itaim Guaçu', 'itaim-guacu', 'V1-D-550866'),
  (NULL::uuid, 'Itaim Mirim', 'itaim-mirim', 'V1-D-555975'),
  (NULL::uuid, 'Itu Novo Centro', 'itu-novo-centro', 'V1-D-1560030'),
  (NULL::uuid, 'Jardim Aeroporto I', 'jardim-aeroporto-i', 'V1-D-519928'),
  (NULL::uuid, 'Jardim Aeroporto II', 'jardim-aeroporto-ii', 'V1-D-519929'),
  (NULL::uuid, 'Jardim Agarussi', 'jardim-agarussi', 'V1-D-519930'),
  (NULL::uuid, 'Jardim Alberto Gomes', 'jardim-alberto-gomes', 'V1-D-519931'),
  (NULL::uuid, 'Jardim Convenção', 'jardim-convencao', 'V1-D-519932'),
  (NULL::uuid, 'Jardim Corazza', 'jardim-corazza', 'V1-D-519933'),
  (NULL::uuid, 'Jardim Emicol', 'jardim-emicol', 'V1-D-533959'),
  (NULL::uuid, 'Jardim Encanto do Jacuhu', 'jardim-encanto-do-jacuhu', 'V1-D-1560311'),
  (NULL::uuid, 'Jardim Eridano', 'jardim-eridano', 'V1-D-519938'),
  (NULL::uuid, 'Jardim Estância Bom Viver', 'jardim-estancia-bom-viver', 'V1-D-533957'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-533690'),
  (NULL::uuid, 'Jardim Faculdade', 'jardim-faculdade', 'V1-D-519939'),
  (NULL::uuid, 'Jardim Madre Paulina', 'jardim-madre-paulina', 'V1-D-1558207'),
  (NULL::uuid, 'Jardim Monte Rei', 'jardim-monte-rei', 'V1-D-1558209'),
  (NULL::uuid, 'Jardim Novo Itu', 'jardim-novo-itu', 'V1-D-519940'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-533689'),
  (NULL::uuid, 'Jardim Oliveira', 'jardim-oliveira', 'V1-D-519941'),
  (NULL::uuid, 'Jardim Padre Bento', 'jardim-padre-bento', 'V1-D-519942'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-519943'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-519944'),
  (NULL::uuid, 'Jardim Paraíso II', 'jardim-paraiso-ii', 'V1-D-533579'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-550489'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-491951'),
  (NULL::uuid, 'Jardim Paulista III', 'jardim-paulista-iii', 'V1-D-1560192'),
  (NULL::uuid, 'Jardim Pedreira', 'jardim-pedreira', 'V1-D-533956'),
  (NULL::uuid, 'Jardim Penha de França', 'jardim-penha-de-franca', 'V1-D-1560196'),
  (NULL::uuid, 'Jardim Plaza Athénée', 'jardim-plaza-athenee', 'V1-D-553836'),
  (NULL::uuid, 'Jardim Residencial Garden Ville', 'jardim-residencial-garden-ville', 'V1-D-1557906'),
  (NULL::uuid, 'Jardim Residencial Itaim', 'jardim-residencial-itaim', 'V1-D-533953'),
  (NULL::uuid, 'Jardim Residencial Mont Blanc', 'jardim-residencial-mont-blanc', 'V1-D-1557910'),
  (NULL::uuid, 'Jardim Rosinha', 'jardim-rosinha', 'V1-D-519946'),
  (NULL::uuid, 'Jardim Santa Laura', 'jardim-santa-laura', 'V1-D-533587'),
  (NULL::uuid, 'Jardim Santa Monica', 'jardim-santa-monica', 'V1-D-553806'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-1560068'),
  (NULL::uuid, 'Jardim Santa Tereza', 'jardim-santa-tereza', 'V1-D-519947'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-519948'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-552152'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-533581'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-519949'),
  (NULL::uuid, 'Jardim Theodora', 'jardim-theodora', 'V1-D-533578'),
  (NULL::uuid, 'Jardim Vila Verde I', 'jardim-vila-verde-i', 'V1-D-533960'),
  (NULL::uuid, 'Jardim Vila Verde II', 'jardim-vila-verde-ii', 'V1-D-533961'),
  (NULL::uuid, 'Jardim da Vitória', 'jardim-da-vitoria', 'V1-D-519934'),
  (NULL::uuid, 'Jardim das Indústrias', 'jardim-das-industrias', 'V1-D-519935'),
  (NULL::uuid, 'Jardim das Rosas', 'jardim-das-rosas', 'V1-D-519936'),
  (NULL::uuid, 'Jardim do Estádio', 'jardim-do-estadio', 'V1-D-519937'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-549523'),
  (NULL::uuid, 'Kurumin', 'kurumin', 'V1-D-553805'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-495313'),
  (NULL::uuid, 'Liberdade', 'liberdade', 'V1-D-519951'),
  (NULL::uuid, 'Loteamento Eldorado', 'loteamento-eldorado', 'V1-D-1561728'),
  (NULL::uuid, 'Loteamento Parque Chapada de Itu', 'loteamento-parque-chapada-de-itu', 'V1-D-1560122'),
  (NULL::uuid, 'Loteamento Residencial Parque Terras de Santa Cecília', 'loteamento-residencial-parque-terras-de-santa-cecilia', 'V1-D-1560051'),
  (NULL::uuid, 'Loteamento Residencial Una', 'loteamento-residencial-una', 'V1-D-1558211'),
  (NULL::uuid, 'Loteamento Residencial Vila das Hortênsias', 'loteamento-residencial-vila-das-hortensias', 'V1-D-1560272'),
  (NULL::uuid, 'Mangueiras de Itu', 'mangueiras-de-itu', 'V1-D-519952'),
  (NULL::uuid, 'Maria Fernanda', 'maria-fernanda', 'V1-D-495312'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-493110'),
  (NULL::uuid, 'Melissa', 'melissa', 'V1-D-537928'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-519953'),
  (NULL::uuid, 'Núcleo Habitacional São Judas Tadeu', 'nucleo-habitacional-sao-judas-tadeu', 'V1-D-519954'),
  (NULL::uuid, 'Núcleo Industrial Jardim Porto Seguro', 'nucleo-industrial-jardim-porto-seguro', 'V1-D-1560238'),
  (NULL::uuid, 'Parque América', 'parque-america', 'V1-D-533580'),
  (NULL::uuid, 'Parque Chapada de Itu', 'parque-chapada-de-itu', 'V1-D-1558210'),
  (NULL::uuid, 'Parque Ilha do Sol', 'parque-ilha-do-sol', 'V1-D-1558208'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-519957'),
  (NULL::uuid, 'Parque Nossa Senhora da Candelária', 'parque-nossa-senhora-da-candelaria', 'V1-D-519958'),
  (NULL::uuid, 'Parque Residencial Guitti', 'parque-residencial-guitti', 'V1-D-519959'),
  (NULL::uuid, 'Parque Residencial Mayard', 'parque-residencial-mayard', 'V1-D-519960'),
  (NULL::uuid, 'Parque Residencial Potiguara', 'parque-residencial-potiguara', 'V1-D-533958'),
  (NULL::uuid, 'Parque Residencial Presidente Médici', 'parque-residencial-presidente-medici', 'V1-D-519961'),
  (NULL::uuid, 'Parque Residencial Quinta das Laranjeiras', 'parque-residencial-quinta-das-laranjeiras', 'V1-D-550378'),
  (NULL::uuid, 'Parque São Camilo', 'parque-sao-camilo', 'V1-D-533949'),
  (NULL::uuid, 'Parque Village Castelo', 'parque-village-castelo', 'V1-D-533691'),
  (NULL::uuid, 'Parque das Indústrias', 'parque-das-industrias', 'V1-D-519955'),
  (NULL::uuid, 'Parque das Rosas', 'parque-das-rosas', 'V1-D-519956'),
  (NULL::uuid, 'Parque do Varvito', 'parque-do-varvito', 'V1-D-551347'),
  (NULL::uuid, 'Pedregulho', 'pedregulho', 'V1-D-494433'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-519962'),
  (NULL::uuid, 'Pirapitingui', 'pirapitingui', 'V1-D-519963'),
  (NULL::uuid, 'Portal Santiago', 'portal-santiago', 'V1-D-492898'),
  (NULL::uuid, 'Portal da Vila Rica', 'portal-da-vila-rica', 'V1-D-519964'),
  (NULL::uuid, 'Portal do Éden', 'portal-do-eden', 'V1-D-519965'),
  (NULL::uuid, 'Portal dos Sabiás', 'portal-dos-sabias', 'V1-D-1560054'),
  (NULL::uuid, 'Porto Seguro', 'porto-seguro', 'V1-D-495311'),
  (NULL::uuid, 'Potribu de Cima', 'potribu-de-cima', 'V1-D-1560211'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-534940'),
  (NULL::uuid, 'Rancho Grande', 'rancho-grande', 'V1-D-519945'),
  (NULL::uuid, 'Res Parque Campos de Santo Antônio I', 'res-parque-campos-de-santo-antonio-i', 'V1-D-1557905'),
  (NULL::uuid, 'Residencial Dona Lila', 'residencial-dona-lila', 'V1-D-534938'),
  (NULL::uuid, 'Residencial Dona Tonica', 'residencial-dona-tonica', 'V1-D-549899'),
  (NULL::uuid, 'Residencial Itaim II', 'residencial-itaim-ii', 'V1-D-549710'),
  (NULL::uuid, 'Residencial Parque Campos de Santo Antônio I', 'residencial-parque-campos-de-santo-antonio-i', 'V1-D-1560393'),
  (NULL::uuid, 'Residencial Parque Campos de Santo Antônio II', 'residencial-parque-campos-de-santo-antonio-ii', 'V1-D-1557903'),
  (NULL::uuid, 'Residencial Rio Araguaia', 'residencial-rio-araguaia', 'V1-D-534942'),
  (NULL::uuid, 'Residencial Saint Paul', 'residencial-saint-paul', 'V1-D-1557431'),
  (NULL::uuid, 'Residencial Santo Inácio', 'residencial-santo-inacio', 'V1-D-553807'),
  (NULL::uuid, 'Residencial Sete Quedas', 'residencial-sete-quedas', 'V1-D-534943'),
  (NULL::uuid, 'Residencial Venêto', 'residencial-veneto', 'V1-D-1557908'),
  (NULL::uuid, 'Residencial Vila Dos Manacás', 'residencial-vila-dos-manacas', 'V1-D-1557437'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-519968'),
  (NULL::uuid, 'Santa Inês', 'santa-ines', 'V1-D-519969'),
  (NULL::uuid, 'Shamballa Village', 'shamballa-village', 'V1-D-533694'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-519970'),
  (NULL::uuid, 'Tapera Grande', 'tapera-grande', 'V1-D-1560326'),
  (NULL::uuid, 'Taperinha', 'taperinha', 'V1-D-493332'),
  (NULL::uuid, 'Taquaral', 'taquaral', 'V1-D-491936'),
  (NULL::uuid, 'Terras de Santa Carolina', 'terras-de-santa-carolina', 'V1-D-553808'),
  (NULL::uuid, 'Terras de Santa Carolina II', 'terras-de-santa-carolina-ii', 'V1-D-1560293'),
  (NULL::uuid, 'Terras de Santa Maria I', 'terras-de-santa-maria-i', 'V1-D-1560392'),
  (NULL::uuid, 'Terras de Santa Maria II', 'terras-de-santa-maria-ii', 'V1-D-1560394'),
  (NULL::uuid, 'Terras de São José Urbano Portella', 'terras-de-sao-jose-urbano-portella', 'V1-D-519973'),
  (NULL::uuid, 'Varejão', 'varejao', 'V1-D-495439'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-534934'),
  (NULL::uuid, 'Vila Cleto', 'vila-cleto', 'V1-D-519975'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-519976'),
  (NULL::uuid, 'Vila Fragnani', 'vila-fragnani', 'V1-D-533955'),
  (NULL::uuid, 'Vila Gardiman', 'vila-gardiman', 'V1-D-519977'),
  (NULL::uuid, 'Vila Gatti', 'vila-gatti', 'V1-D-519978'),
  (NULL::uuid, 'Vila Guido', 'vila-guido', 'V1-D-519979'),
  (NULL::uuid, 'Vila Ianni', 'vila-ianni', 'V1-D-519980'),
  (NULL::uuid, 'Vila Leis', 'vila-leis', 'V1-D-519981'),
  (NULL::uuid, 'Vila Livia', 'vila-livia', 'V1-D-495310'),
  (NULL::uuid, 'Vila Lucinda/Romana', 'vila-lucindaromana', 'V1-D-519982'),
  (NULL::uuid, 'Vila Mariáh', 'vila-mariah', 'V1-D-553556'),
  (NULL::uuid, 'Vila Martins', 'vila-martins', 'V1-D-519983'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-519984'),
  (NULL::uuid, 'Vila Padre Bento', 'vila-padre-bento', 'V1-D-519985'),
  (NULL::uuid, 'Vila Prudente de Moraes', 'vila-prudente-de-moraes', 'V1-D-519986'),
  (NULL::uuid, 'Vila Residencial São Domingos', 'vila-residencial-sao-domingos', 'V1-D-543474'),
  (NULL::uuid, 'Vila Roma', 'vila-roma', 'V1-D-519987'),
  (NULL::uuid, 'Vila Roma Brasileira', 'vila-roma-brasileira', 'V1-D-495438'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-533582'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-519988'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-519989'),
  (NULL::uuid, 'Vila Swevia', 'vila-swevia', 'V1-D-533954'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-519990'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-519991'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-533583'),
  (NULL::uuid, 'Vila Vivenda', 'vila-vivenda', 'V1-D-533688'),
  (NULL::uuid, 'Vila da Paz', 'vila-da-paz', 'V1-D-1560395'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1560032'),
  (NULL::uuid, 'Área Rural de Itu', 'area-rural-de-itu', 'V1-D-1560140')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3523909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itupeva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itupeva', 'SP', 'itupeva', 'V1-C-109261', 3524006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Almerinda Chaves', 'almerinda-chaves', 'V1-D-492038'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-493523'),
  (NULL::uuid, 'Bairro da Mina', 'bairro-da-mina', 'V1-D-492797'),
  (NULL::uuid, 'Bom Jardim', 'bom-jardim', 'V1-D-491943'),
  (NULL::uuid, 'Bomfim', 'bomfim', 'V1-D-493524'),
  (NULL::uuid, 'Cafezal I', 'cafezal-i', 'V1-D-493522'),
  (NULL::uuid, 'Cafezal III', 'cafezal-iii', 'V1-D-491525'),
  (NULL::uuid, 'Cafezal IV', 'cafezal-iv', 'V1-D-493521'),
  (NULL::uuid, 'Cafezal VI', 'cafezal-vi', 'V1-D-492935'),
  (NULL::uuid, 'Cafezal VII', 'cafezal-vii', 'V1-D-493520'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535561'),
  (NULL::uuid, 'Chácara Vista Alegre', 'chacara-vista-alegre', 'V1-D-490909'),
  (NULL::uuid, 'Colinas de Inhandjara', 'colinas-de-inhandjara', 'V1-D-493519'),
  (NULL::uuid, 'Condomínio Reserva Santa Monica', 'condominio-reserva-santa-monica', 'V1-D-1558393'),
  (NULL::uuid, 'Condomínio Terras de Santa Teresa', 'condominio-terras-de-santa-teresa', 'V1-D-1558135'),
  (NULL::uuid, 'Condomínio Vivendas do Japi', 'condominio-vivendas-do-japi', 'V1-D-491905'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-491942'),
  (NULL::uuid, 'Fazenda da Grama', 'fazenda-da-grama', 'V1-D-494454'),
  (NULL::uuid, 'Girassol', 'girassol', 'V1-D-490889'),
  (NULL::uuid, 'Guacuri', 'guacuri', 'V1-D-493518'),
  (NULL::uuid, 'Horizonte Azul', 'horizonte-azul', 'V1-D-493517'),
  (NULL::uuid, 'Ibi Aram', 'ibi-aram', 'V1-D-494795'),
  (NULL::uuid, 'Itupeva', 'itupeva', 'V1-D-310183'),
  (NULL::uuid, 'Jardim Alegria', 'jardim-alegria', 'V1-D-491526'),
  (NULL::uuid, 'Jardim Ana Luíza', 'jardim-ana-luiza', 'V1-D-491914'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-491913'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-490801'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-493516'),
  (NULL::uuid, 'Jardim Buriti', 'jardim-buriti', 'V1-D-490991'),
  (NULL::uuid, 'Jardim Cristiane', 'jardim-cristiane', 'V1-D-1561020'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-491524'),
  (NULL::uuid, 'Jardim Nova Itupeva', 'jardim-nova-itupeva', 'V1-D-490800'),
  (NULL::uuid, 'Jardim Nova Tuiuty', 'jardim-nova-tuiuty', 'V1-D-493507'),
  (NULL::uuid, 'Jardim Patelli', 'jardim-patelli', 'V1-D-491343'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-493514'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-493515'),
  (NULL::uuid, 'Jardim Ribeirão II', 'jardim-ribeirao-ii', 'V1-D-495336'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-491523'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-491912'),
  (NULL::uuid, 'Jardim das Minas', 'jardim-das-minas', 'V1-D-1561010'),
  (NULL::uuid, 'Loteamento Jardim Itália', 'loteamento-jardim-italia', 'V1-D-490662'),
  (NULL::uuid, 'Medeiros', 'medeiros', 'V1-D-491733'),
  (NULL::uuid, 'Moinho', 'moinho', 'V1-D-491097'),
  (NULL::uuid, 'Mont Serrat', 'mont-serrat', 'V1-D-491522'),
  (NULL::uuid, 'Montes Claros', 'montes-claros', 'V1-D-493513'),
  (NULL::uuid, 'Moradia do Sol', 'moradia-do-sol', 'V1-D-491565'),
  (NULL::uuid, 'Nova Era', 'nova-era', 'V1-D-495309'),
  (NULL::uuid, 'Nova Mont Serrat', 'nova-mont-serrat', 'V1-D-491911'),
  (NULL::uuid, 'Outeiro das Flores', 'outeiro-das-flores', 'V1-D-493512'),
  (NULL::uuid, 'Parque Amarylis', 'parque-amarylis', 'V1-D-491521'),
  (NULL::uuid, 'Parque Das Hortênsias', 'parque-das-hortensias', 'V1-D-1561018'),
  (NULL::uuid, 'Parque Santa Isabel', 'parque-santa-isabel', 'V1-D-492934'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-493369'),
  (NULL::uuid, 'Parque das Vinhas', 'parque-das-vinhas', 'V1-D-490663'),
  (NULL::uuid, 'Parque dos Cafezais', 'parque-dos-cafezais', 'V1-D-494347'),
  (NULL::uuid, 'Parque dos Resedás', 'parque-dos-resedas', 'V1-D-493511'),
  (NULL::uuid, 'Phytus Itupeva', 'phytus-itupeva', 'V1-D-494514'),
  (NULL::uuid, 'Portal Santa Fé', 'portal-santa-fe', 'V1-D-491909'),
  (NULL::uuid, 'Residencial Barão da Boa Vista', 'residencial-barao-da-boa-vista', 'V1-D-1558395'),
  (NULL::uuid, 'Residencial Itália', 'residencial-italia', 'V1-D-1561017'),
  (NULL::uuid, 'Residencial Pacaembu', 'residencial-pacaembu', 'V1-D-1561014'),
  (NULL::uuid, 'Residencial Pacaembu II', 'residencial-pacaembu-ii', 'V1-D-491908'),
  (NULL::uuid, 'Residencial Paineiras', 'residencial-paineiras', 'V1-D-491910'),
  (NULL::uuid, 'Residencial Santa Teresa', 'residencial-santa-teresa', 'V1-D-491208'),
  (NULL::uuid, 'Residencial Santo Antônio II', 'residencial-santo-antonio-ii', 'V1-D-493508'),
  (NULL::uuid, 'Residencial São José', 'residencial-sao-jose', 'V1-D-491906'),
  (NULL::uuid, 'Residencial dos Lagos', 'residencial-dos-lagos', 'V1-D-493510'),
  (NULL::uuid, 'Rio das Pedras', 'rio-das-pedras', 'V1-D-491907'),
  (NULL::uuid, 'Santa Eliza', 'santa-eliza', 'V1-D-494346'),
  (NULL::uuid, 'Santa Júlia', 'santa-julia', 'V1-D-493509'),
  (NULL::uuid, 'Serra Azul', 'serra-azul', 'V1-D-492057'),
  (NULL::uuid, 'São Roque da Chave', 'sao-roque-da-chave', 'V1-D-492933'),
  (NULL::uuid, 'São Venâncio', 'sao-venancio', 'V1-D-1557205'),
  (NULL::uuid, 'Terra Brasilis', 'terra-brasilis', 'V1-D-491059'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-1561012'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-490990'),
  (NULL::uuid, 'Village Morro Alto', 'village-morro-alto', 'V1-D-493506'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491779')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ituverava/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ituverava', 'SP', 'ituverava', 'V1-C-109262', 3524105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aparecida do Alto', 'aparecida-do-alto', 'V1-D-537651'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537609')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaborandi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaborandi', 'SP', 'jaborandi', 'V1-C-109264', 3524204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537610')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaboticabal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaboticabal', 'SP', 'jaboticabal', 'V1-C-109265', 3524303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-519992'),
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-519993'),
  (NULL::uuid, 'Barreiro', 'barreiro', 'V1-D-519994'),
  (NULL::uuid, 'Capalbo Neto', 'capalbo-neto', 'V1-D-519996'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-519997'),
  (NULL::uuid, 'Cerradinho', 'cerradinho', 'V1-D-554532'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-519998'),
  (NULL::uuid, 'Cidade Jardim (Zagalo)', 'cidade-jardim-zagalo', 'V1-D-519999'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-530267'),
  (NULL::uuid, 'Condomínio Parque dos Girassóis', 'condominio-parque-dos-girassois', 'V1-D-554531'),
  (NULL::uuid, 'Conjunto Habitacional Carlos Augusto Heiland (Córrego Rico)', 'conjunto-habitacional-carlos-augusto-heiland-corrego-rico', 'V1-D-553385'),
  (NULL::uuid, 'Conjunto Habitacional Hugo Lacorte Vitalle I', 'conjunto-habitacional-hugo-lacorte-vitalle-i', 'V1-D-520000'),
  (NULL::uuid, 'Conjunto Habitacional Hugo Lacorte Vitalle II', 'conjunto-habitacional-hugo-lacorte-vitalle-ii', 'V1-D-520001'),
  (NULL::uuid, 'Conjunto Habitacional Margarida Raymundo Berchieri', 'conjunto-habitacional-margarida-raymundo-berchieri', 'V1-D-520002'),
  (NULL::uuid, 'Conjunto Habitacional Ulisses Guimarães', 'conjunto-habitacional-ulisses-guimaraes', 'V1-D-520003'),
  (NULL::uuid, 'Córrego Rico', 'corrego-rico', 'V1-D-553383'),
  (NULL::uuid, 'Distrito Industrial José Aparecido Tomé', 'distrito-industrial-jose-aparecido-tome', 'V1-D-554165'),
  (NULL::uuid, 'Ferreira', 'ferreira', 'V1-D-520005'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520006'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-520007'),
  (NULL::uuid, 'Jardim Aroeira', 'jardim-aroeira', 'V1-D-553693'),
  (NULL::uuid, 'Jardim Barcelona', 'jardim-barcelona', 'V1-D-554161'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-520008'),
  (NULL::uuid, 'Jardim Boa Ventura', 'jardim-boa-ventura', 'V1-D-553657'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-520009'),
  (NULL::uuid, 'Jardim Bom Jesus', 'jardim-bom-jesus', 'V1-D-520010'),
  (NULL::uuid, 'Jardim Bothânico', 'jardim-bothanico', 'V1-D-550644'),
  (NULL::uuid, 'Jardim Brandi', 'jardim-brandi', 'V1-D-520011'),
  (NULL::uuid, 'Jardim Ebenezer', 'jardim-ebenezer', 'V1-D-520015'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-520016'),
  (NULL::uuid, 'Jardim Grajaú', 'jardim-grajau', 'V1-D-520017'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-549745'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-520018'),
  (NULL::uuid, 'Jardim Kennedy', 'jardim-kennedy', 'V1-D-520019'),
  (NULL::uuid, 'Jardim Mariana', 'jardim-mariana', 'V1-D-549883'),
  (NULL::uuid, 'Jardim Morada Nova', 'jardim-morada-nova', 'V1-D-553692'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-520020'),
  (NULL::uuid, 'Jardim Nova Aparecida', 'jardim-nova-aparecida', 'V1-D-520021'),
  (NULL::uuid, 'Jardim Paraty', 'jardim-paraty', 'V1-D-551292'),
  (NULL::uuid, 'Jardim Patriarca', 'jardim-patriarca', 'V1-D-520022'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-520023'),
  (NULL::uuid, 'Jardim Pedroso', 'jardim-pedroso', 'V1-D-520024'),
  (NULL::uuid, 'Jardim Perina', 'jardim-perina', 'V1-D-520025'),
  (NULL::uuid, 'Jardim Pery', 'jardim-pery', 'V1-D-530271'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-520026'),
  (NULL::uuid, 'Jardim Primavera (Córrego Rico)', 'jardim-primavera-corrego-rico', 'V1-D-554334'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-520027'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-520028'),
  (NULL::uuid, 'Jardim Solar do Cedro', 'jardim-solar-do-cedro', 'V1-D-530261'),
  (NULL::uuid, 'Jardim São Marcos I', 'jardim-sao-marcos-i', 'V1-D-520029'),
  (NULL::uuid, 'Jardim São Marcos II', 'jardim-sao-marcos-ii', 'V1-D-520030'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-543675'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-520031'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-520032'),
  (NULL::uuid, 'Jardim das Cigarras', 'jardim-das-cigarras', 'V1-D-520012'),
  (NULL::uuid, 'Jardim das Rosas', 'jardim-das-rosas', 'V1-D-520014'),
  (NULL::uuid, 'João Costa', 'joao-costa', 'V1-D-520033'),
  (NULL::uuid, 'Loteamento Monte Bianco', 'loteamento-monte-bianco', 'V1-D-530259'),
  (NULL::uuid, 'Loteamento Santo Antônio', 'loteamento-santo-antonio', 'V1-D-530272'),
  (NULL::uuid, 'Lusitânia', 'lusitania', 'V1-D-553386'),
  (NULL::uuid, 'Maria Marconato', 'maria-marconato', 'V1-D-520035'),
  (NULL::uuid, 'Maria de Lourdes', 'maria-de-lourdes', 'V1-D-520034'),
  (NULL::uuid, 'Niero', 'niero', 'V1-D-520036'),
  (NULL::uuid, 'Nova Jaboticabal', 'nova-jaboticabal', 'V1-D-520037'),
  (NULL::uuid, 'Parque Industrial Bruno Verardino', 'parque-industrial-bruno-verardino', 'V1-D-535897'),
  (NULL::uuid, 'Parque Industrial Carlos Tonnani', 'parque-industrial-carlos-tonnani', 'V1-D-554166'),
  (NULL::uuid, 'Parque Jaqueline', 'parque-jaqueline', 'V1-D-520041'),
  (NULL::uuid, 'Parque Primeiro de Maio', 'parque-primeiro-de-maio', 'V1-D-520042'),
  (NULL::uuid, 'Parque das Araras', 'parque-das-araras', 'V1-D-550599'),
  (NULL::uuid, 'Parque do Trevo', 'parque-do-trevo', 'V1-D-520038'),
  (NULL::uuid, 'Parque dos Laranjais', 'parque-dos-laranjais', 'V1-D-520039'),
  (NULL::uuid, 'Pedro Morello', 'pedro-morello', 'V1-D-520043'),
  (NULL::uuid, 'Perina', 'perina', 'V1-D-520044'),
  (NULL::uuid, 'Planalto Itália', 'planalto-italia', 'V1-D-520046'),
  (NULL::uuid, 'Planalto do Bosque', 'planalto-do-bosque', 'V1-D-520045'),
  (NULL::uuid, 'Ponte Seca', 'ponte-seca', 'V1-D-520047'),
  (NULL::uuid, 'Recanto do Barreiro', 'recanto-do-barreiro', 'V1-D-520048'),
  (NULL::uuid, 'Recreio dos Bandeirantes', 'recreio-dos-bandeirantes', 'V1-D-520049'),
  (NULL::uuid, 'Residencial Bom Jesus', 'residencial-bom-jesus', 'V1-D-554164'),
  (NULL::uuid, 'Residencial Jaboticabal', 'residencial-jaboticabal', 'V1-D-530270'),
  (NULL::uuid, 'Residencial Mário Petrassi (Córrego Rico)', 'residencial-mario-petrassi-corrego-rico', 'V1-D-553384'),
  (NULL::uuid, 'Residencial Royal Park', 'residencial-royal-park', 'V1-D-550837'),
  (NULL::uuid, 'Residencial São Judas Tadeu', 'residencial-sao-judas-tadeu', 'V1-D-530510'),
  (NULL::uuid, 'Residencial Verdeville', 'residencial-verdeville', 'V1-D-550836'),
  (NULL::uuid, 'Residencial dos Ipês', 'residencial-dos-ipes', 'V1-D-554163'),
  (NULL::uuid, 'Santa Izabel', 'santa-izabel', 'V1-D-520050'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-520051'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-520052'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-520053'),
  (NULL::uuid, 'Solar Corinthiano', 'solar-corinthiano', 'V1-D-520055'),
  (NULL::uuid, 'Sorocabano', 'sorocabano', 'V1-D-520056'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-520054'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-520057'),
  (NULL::uuid, 'Vila Buenos Aires', 'vila-buenos-aires', 'V1-D-520058'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-520059'),
  (NULL::uuid, 'Vila Patrício dos Santos', 'vila-patricio-dos-santos', 'V1-D-520060'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-520061'),
  (NULL::uuid, 'Vila Santa Tereza', 'vila-santa-tereza', 'V1-D-520062'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-520063'),
  (NULL::uuid, 'Vila Saul Borsari', 'vila-saul-borsari', 'V1-D-520065'),
  (NULL::uuid, 'Vila Serra', 'vila-serra', 'V1-D-520066'),
  (NULL::uuid, 'Vila Simoni', 'vila-simoni', 'V1-D-520067'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-520064'),
  (NULL::uuid, 'Vila Toto', 'vila-toto', 'V1-D-520068'),
  (NULL::uuid, 'X', 'x', 'V1-D-520069'),
  (NULL::uuid, 'Yukio Nakagi (Lusitânia)', 'yukio-nakagi-lusitania', 'V1-D-553387')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jacareí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jacareí', 'SP', 'jacarei', 'V1-C-109267', 3524402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Angola de Baixo', 'angola-de-baixo', 'V1-D-520071'),
  (NULL::uuid, 'Bandeira Branca', 'bandeira-branca', 'V1-D-520076'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-520079'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520087'),
  (NULL::uuid, 'Chácara Itapoã', 'chacara-itapoa', 'V1-D-520090'),
  (NULL::uuid, 'Chácaras Condomínio Recanto Pássaros II', 'chacaras-condominio-recanto-passaros-ii', 'V1-D-520091'),
  (NULL::uuid, 'Chácaras Reunidas Bela Vista', 'chacaras-reunidas-bela-vista', 'V1-D-520093'),
  (NULL::uuid, 'Chácaras Reunidas Igarapés', 'chacaras-reunidas-igarapes', 'V1-D-520094'),
  (NULL::uuid, 'Chácaras Rurais Bela Vista I', 'chacaras-rurais-bela-vista-i', 'V1-D-554624'),
  (NULL::uuid, 'Chácaras Rurais Bela Vista II', 'chacaras-rurais-bela-vista-ii', 'V1-D-554623'),
  (NULL::uuid, 'Chácaras Rurais Guararema (São Silvestre)', 'chacaras-rurais-guararema-sao-silvestre', 'V1-D-520096'),
  (NULL::uuid, 'Chácaras Rurais Santa Maria', 'chacaras-rurais-santa-maria', 'V1-D-520097'),
  (NULL::uuid, 'Chácaras Rurais de Guararema', 'chacaras-rurais-de-guararema', 'V1-D-520095'),
  (NULL::uuid, 'Chácaras Santa Maria', 'chacaras-santa-maria', 'V1-D-520098'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-520100'),
  (NULL::uuid, 'Cidade Nova Jacareí', 'cidade-nova-jacarei', 'V1-D-520101'),
  (NULL::uuid, 'Cidade Salvador', 'cidade-salvador', 'V1-D-520102'),
  (NULL::uuid, 'Condominio Residencial Esmeralda', 'condominio-residencial-esmeralda', 'V1-D-1559738'),
  (NULL::uuid, 'Condomínio Lagoinha', 'condominio-lagoinha', 'V1-D-520104'),
  (NULL::uuid, 'Condomínio Residencial Mirante do Vale', 'condominio-residencial-mirante-do-vale', 'V1-D-1558049'),
  (NULL::uuid, 'Condomínio Vem Viver Jacareí', 'condominio-vem-viver-jacarei', 'V1-D-1558050'),
  (NULL::uuid, 'Condomínio das Palmeiras', 'condominio-das-palmeiras', 'V1-D-1558053'),
  (NULL::uuid, 'Conjunto Habitacional Marinho', 'conjunto-habitacional-marinho', 'V1-D-549714'),
  (NULL::uuid, 'Conjunto Residencial Vinte e Dois de Abril', 'conjunto-residencial-vinte-e-dois-de-abril', 'V1-D-520109'),
  (NULL::uuid, 'Conjunto São Benedito', 'conjunto-sao-benedito', 'V1-D-520110'),
  (NULL::uuid, 'Da Cerejeira', 'da-cerejeira', 'V1-D-550684'),
  (NULL::uuid, 'Estância Porto Velho', 'estancia-porto-velho', 'V1-D-551787'),
  (NULL::uuid, 'Jardim Altos de Santana I', 'jardim-altos-de-santana-i', 'V1-D-539545'),
  (NULL::uuid, 'Jardim Altos de Santana II', 'jardim-altos-de-santana-ii', 'V1-D-550048'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520120'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-548939'),
  (NULL::uuid, 'Jardim Beira Rio', 'jardim-beira-rio', 'V1-D-552397'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-520123'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-520125'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-520127'),
  (NULL::uuid, 'Jardim Coleginho', 'jardim-coleginho', 'V1-D-552163'),
  (NULL::uuid, 'Jardim Colinas', 'jardim-colinas', 'V1-D-520129'),
  (NULL::uuid, 'Jardim Colônia', 'jardim-colonia', 'V1-D-520130'),
  (NULL::uuid, 'Jardim Conquista', 'jardim-conquista', 'V1-D-550251'),
  (NULL::uuid, 'Jardim Crystal Park', 'jardim-crystal-park', 'V1-D-554438'),
  (NULL::uuid, 'Jardim Didinha', 'jardim-didinha', 'V1-D-548760'),
  (NULL::uuid, 'Jardim Elza Maria', 'jardim-elza-maria', 'V1-D-548940'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-520140'),
  (NULL::uuid, 'Jardim Esper', 'jardim-esper', 'V1-D-520141'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-520142'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-520143'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-556104'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-548943'),
  (NULL::uuid, 'Jardim Jacinto', 'jardim-jacinto', 'V1-D-520146'),
  (NULL::uuid, 'Jardim Leblon', 'jardim-leblon', 'V1-D-556105'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-556106'),
  (NULL::uuid, 'Jardim Luiza', 'jardim-luiza', 'V1-D-555298'),
  (NULL::uuid, 'Jardim Marcondes', 'jardim-marcondes', 'V1-D-545880'),
  (NULL::uuid, 'Jardim Maria Amélia', 'jardim-maria-amelia', 'V1-D-520151'),
  (NULL::uuid, 'Jardim Marister', 'jardim-marister', 'V1-D-549712'),
  (NULL::uuid, 'Jardim Mesquita', 'jardim-mesquita', 'V1-D-555119'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-520157'),
  (NULL::uuid, 'Jardim Novo Amanhecer', 'jardim-novo-amanhecer', 'V1-D-543268'),
  (NULL::uuid, 'Jardim Olympia', 'jardim-olympia', 'V1-D-552400'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-520159'),
  (NULL::uuid, 'Jardim Paraíba', 'jardim-paraiba', 'V1-D-520160'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-520161'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-556108'),
  (NULL::uuid, 'Jardim Pedra Mar', 'jardim-pedra-mar', 'V1-D-520164'),
  (NULL::uuid, 'Jardim Pereira do Amparo', 'jardim-pereira-do-amparo', 'V1-D-520165'),
  (NULL::uuid, 'Jardim Pitoresco', 'jardim-pitoresco', 'V1-D-552752'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-520167'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-555647'),
  (NULL::uuid, 'Jardim Residencial Golden Park', 'jardim-residencial-golden-park', 'V1-D-1558051'),
  (NULL::uuid, 'Jardim Sant''Anna do Pedregulho', 'jardim-santanna-do-pedregulho', 'V1-D-1559736'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-520169'),
  (NULL::uuid, 'Jardim Santa Marina', 'jardim-santa-marina', 'V1-D-533253'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-520172'),
  (NULL::uuid, 'Jardim Santo Antônio da Boa Vista', 'jardim-santo-antonio-da-boa-vista', 'V1-D-520173'),
  (NULL::uuid, 'Jardim Siesta', 'jardim-siesta', 'V1-D-520180'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-520174'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-554072'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-552899'),
  (NULL::uuid, 'Jardim Terras da Conceição', 'jardim-terras-da-conceicao', 'V1-D-553313'),
  (NULL::uuid, 'Jardim Terras de Santa Helena', 'jardim-terras-de-santa-helena', 'V1-D-534369'),
  (NULL::uuid, 'Jardim Terras de São João', 'jardim-terras-de-sao-joao', 'V1-D-520182'),
  (NULL::uuid, 'Jardim Vera Lúcia', 'jardim-vera-lucia', 'V1-D-556107'),
  (NULL::uuid, 'Jardim Vista Verde', 'jardim-vista-verde', 'V1-D-552396'),
  (NULL::uuid, 'Jardim Yolanda', 'jardim-yolanda', 'V1-D-552826'),
  (NULL::uuid, 'Jardim das Indústrias', 'jardim-das-industrias', 'V1-D-520132'),
  (NULL::uuid, 'Jardim das Oliveiras', 'jardim-das-oliveiras', 'V1-D-549782'),
  (NULL::uuid, 'Jardim do Marquês', 'jardim-do-marques', 'V1-D-552580'),
  (NULL::uuid, 'Jardim do Portal', 'jardim-do-portal', 'V1-D-549139'),
  (NULL::uuid, 'Jardim do Vale', 'jardim-do-vale', 'V1-D-520137'),
  (NULL::uuid, 'Lagoa Azul', 'lagoa-azul', 'V1-D-553629'),
  (NULL::uuid, 'Loteamento Jardim Sol Nascente', 'loteamento-jardim-sol-nascente', 'V1-D-1558052'),
  (NULL::uuid, 'Loteamento Vila Romana', 'loteamento-vila-romana', 'V1-D-550804'),
  (NULL::uuid, 'Loteamento Villa Branca', 'loteamento-villa-branca', 'V1-D-533254'),
  (NULL::uuid, 'Pagador de Andrade', 'pagador-de-andrade', 'V1-D-520193'),
  (NULL::uuid, 'Parateí do Meio', 'paratei-do-meio', 'V1-D-555155'),
  (NULL::uuid, 'Parque Brasil', 'parque-brasil', 'V1-D-556109'),
  (NULL::uuid, 'Parque Califórnia', 'parque-california', 'V1-D-520196'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-520198'),
  (NULL::uuid, 'Parque Itamarati', 'parque-itamarati', 'V1-D-520199'),
  (NULL::uuid, 'Parque Meia Lua', 'parque-meia-lua', 'V1-D-520200'),
  (NULL::uuid, 'Parque Mirante do Vale', 'parque-mirante-do-vale', 'V1-D-553694'),
  (NULL::uuid, 'Parque Nova América', 'parque-nova-america', 'V1-D-555692'),
  (NULL::uuid, 'Parque Residencial Jequitibá', 'parque-residencial-jequitiba', 'V1-D-554439'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-520205'),
  (NULL::uuid, 'Parque dos Príncipes', 'parque-dos-principes', 'V1-D-533260'),
  (NULL::uuid, 'Pinhal', 'pinhal', 'V1-D-491941'),
  (NULL::uuid, 'Pinho', 'pinho', 'V1-D-520209'),
  (NULL::uuid, 'Primeiro de Maio', 'primeiro-de-maio', 'V1-D-520108'),
  (NULL::uuid, 'Residencial Alto de Jequitabá', 'residencial-alto-de-jequitaba', 'V1-D-1558054'),
  (NULL::uuid, 'Residencial Parque dos Sinos', 'residencial-parque-dos-sinos', 'V1-D-553312'),
  (NULL::uuid, 'Residencial Santa Inês', 'residencial-santa-ines', 'V1-D-1558055'),
  (NULL::uuid, 'Residencial Santa Paula', 'residencial-santa-paula', 'V1-D-550305'),
  (NULL::uuid, 'Residencial São Paulo', 'residencial-sao-paulo', 'V1-D-548941'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-520214'),
  (NULL::uuid, 'Rio Comprido', 'rio-comprido', 'V1-D-520215'),
  (NULL::uuid, 'Santa Cruz dos Lázaros', 'santa-cruz-dos-lazaros', 'V1-D-548942'),
  (NULL::uuid, 'Santa Isabel', 'santa-isabel', 'V1-D-1558056'),
  (NULL::uuid, 'Santa Isaura', 'santa-isaura', 'V1-D-1558057'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-520216'),
  (NULL::uuid, 'São Silvestre (São Silvestre)', 'sao-silvestre-sao-silvestre', 'V1-D-520218'),
  (NULL::uuid, 'Terras de Sant''Anna', 'terras-de-santanna', 'V1-D-551024'),
  (NULL::uuid, 'Veraneio Ijal', 'veraneio-ijal', 'V1-D-520225'),
  (NULL::uuid, 'Veraneio Irajá', 'veraneio-iraja', 'V1-D-520226'),
  (NULL::uuid, 'Vila Aprazível', 'vila-aprazivel', 'V1-D-555851'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-520231'),
  (NULL::uuid, 'Vila Garcia (São Silvestre)', 'vila-garcia-sao-silvestre', 'V1-D-520232'),
  (NULL::uuid, 'Vila Ita', 'vila-ita', 'V1-D-553316'),
  (NULL::uuid, 'Vila Machado', 'vila-machado', 'V1-D-549715'),
  (NULL::uuid, 'Vila Nova Aliança', 'vila-nova-alianca', 'V1-D-549783'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-543267'),
  (NULL::uuid, 'Vila São João (São Silvestre)', 'vila-sao-joao-sao-silvestre', 'V1-D-520245'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-553054'),
  (NULL::uuid, 'Vila Zezé', 'vila-zeze', 'V1-D-520251'),
  (NULL::uuid, 'Águas de Igaratá', 'aguas-de-igarata', 'V1-D-491510')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaci/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaci', 'SP', 'jaci', 'V1-C-109268', 3524501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535717'),
  (NULL::uuid, 'Elvio Caneira', 'elvio-caneira', 'V1-D-495298'),
  (NULL::uuid, 'Residêncial Ipê', 'residencial-ipe', 'V1-D-494850'),
  (NULL::uuid, 'Santo Antônio das Perobas', 'santo-antonio-das-perobas', 'V1-D-491185')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jacupiranga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jacupiranga', 'SP', 'jacupiranga', 'V1-C-109271', 3524600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531702')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaguariúna/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaguariúna', 'SP', 'jaguariuna', 'V1-C-109273', 3524709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arco Íris', 'arco-iris', 'V1-D-493138'),
  (NULL::uuid, 'Barranco Alto', 'barranco-alto', 'V1-D-492050'),
  (NULL::uuid, 'Berlim', 'berlim', 'V1-D-492954'),
  (NULL::uuid, 'Capotuna', 'capotuna', 'V1-D-492303'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535562'),
  (NULL::uuid, 'Chácara Recreio Floresta', 'chacara-recreio-floresta', 'V1-D-493823'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-1560494'),
  (NULL::uuid, 'Colinas Castelo', 'colinas-castelo', 'V1-D-492509'),
  (NULL::uuid, 'Colméia', 'colmeia', 'V1-D-492985'),
  (NULL::uuid, 'Condominio Residencial Lago da Barra', 'condominio-residencial-lago-da-barra', 'V1-D-493811'),
  (NULL::uuid, 'Condomínio Ana Helena', 'condominio-ana-helena', 'V1-D-493338'),
  (NULL::uuid, 'Condomínio Fazenda Duas Marias', 'condominio-fazenda-duas-marias', 'V1-D-493845'),
  (NULL::uuid, 'Condomínio Long Island', 'condominio-long-island', 'V1-D-492984'),
  (NULL::uuid, 'Condomínio Paulista', 'condominio-paulista', 'V1-D-492517'),
  (NULL::uuid, 'Condomínio Residencial Tamboré Jaguariúna', 'condominio-residencial-tambore-jaguariuna', 'V1-D-1560498'),
  (NULL::uuid, 'Condomínio Villagio D`Itália', 'condominio-villagio-ditalia', 'V1-D-492929'),
  (NULL::uuid, 'Condomínio Vitória Residence', 'condominio-vitoria-residence', 'V1-D-492879'),
  (NULL::uuid, 'Condomínio Águas Verdes', 'condominio-aguas-verdes', 'V1-D-491843'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-493824'),
  (NULL::uuid, 'Dom Bosco', 'dom-bosco', 'V1-D-492066'),
  (NULL::uuid, 'Duas Marias', 'duas-marias', 'V1-D-494990'),
  (NULL::uuid, 'Estância das Flores', 'estancia-das-flores', 'V1-D-492931'),
  (NULL::uuid, 'Guedes', 'guedes', 'V1-D-494989'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-1559644'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-492953'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-1559631'),
  (NULL::uuid, 'Jardim Dona Irma', 'jardim-dona-irma', 'V1-D-1559639'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-494988'),
  (NULL::uuid, 'Jardim Fontanella', 'jardim-fontanella', 'V1-D-492912'),
  (NULL::uuid, 'Jardim Haruji', 'jardim-haruji', 'V1-D-1559633'),
  (NULL::uuid, 'Jardim Ik', 'jardim-ik', 'V1-D-491371'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-492955'),
  (NULL::uuid, 'Jardim Mauá', 'jardim-maua', 'V1-D-492515'),
  (NULL::uuid, 'Jardim Mauá II', 'jardim-maua-ii', 'V1-D-492327'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-1559637'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-492951'),
  (NULL::uuid, 'Jardim Roseira', 'jardim-roseira', 'V1-D-494716'),
  (NULL::uuid, 'Jardim Roseira de Baixo', 'jardim-roseira-de-baixo', 'V1-D-1559629'),
  (NULL::uuid, 'Jardim Santa Mercedes', 'jardim-santa-mercedes', 'V1-D-556962'),
  (NULL::uuid, 'Jardim Silvio Rinaldi', 'jardim-silvio-rinaldi', 'V1-D-494009'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-1559632'),
  (NULL::uuid, 'Jardim Sônia', 'jardim-sonia', 'V1-D-492952'),
  (NULL::uuid, 'Jardim Zeni', 'jardim-zeni', 'V1-D-492930'),
  (NULL::uuid, 'João Aldo Nassif', 'joao-aldo-nassif', 'V1-D-492371'),
  (NULL::uuid, 'Loteamento Chácara Primavera', 'loteamento-chacara-primavera', 'V1-D-493826'),
  (NULL::uuid, 'Loteamento Cruzeiro Sul', 'loteamento-cruzeiro-sul', 'V1-D-493825'),
  (NULL::uuid, 'Loteamento Santo Antônio', 'loteamento-santo-antonio', 'V1-D-493810'),
  (NULL::uuid, 'Nova Jaguari', 'nova-jaguari', 'V1-D-491842'),
  (NULL::uuid, 'Nova Jaguariúna', 'nova-jaguariuna', 'V1-D-493977'),
  (NULL::uuid, 'Núcleo Residencial São José', 'nucleo-residencial-sao-jose', 'V1-D-492516'),
  (NULL::uuid, 'Parque Florianópolis', 'parque-florianopolis', 'V1-D-1559634'),
  (NULL::uuid, 'Parque Helena', 'parque-helena', 'V1-D-494987'),
  (NULL::uuid, 'Parque dos Ipês', 'parque-dos-ipes', 'V1-D-491826'),
  (NULL::uuid, 'Pinhalzinho', 'pinhalzinho', 'V1-D-493614'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-492514'),
  (NULL::uuid, 'Recanto Camanducaia', 'recanto-camanducaia', 'V1-D-1559625'),
  (NULL::uuid, 'Recanto do Jaguary', 'recanto-do-jaguary', 'V1-D-1559626'),
  (NULL::uuid, 'Residencial Coração De Jesus', 'residencial-coracao-de-jesus', 'V1-D-1560500'),
  (NULL::uuid, 'Residencial Reserva da Barra', 'residencial-reserva-da-barra', 'V1-D-1559630'),
  (NULL::uuid, 'Roseira de Cima', 'roseira-de-cima', 'V1-D-491841'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-493615'),
  (NULL::uuid, 'Santa Úrsula', 'santa-ursula', 'V1-D-494986'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-493099'),
  (NULL::uuid, 'Tanquinho Velho', 'tanquinho-velho', 'V1-D-494985'),
  (NULL::uuid, 'Terras da Capela de Santo Antônio', 'terras-da-capela-de-santo-antonio', 'V1-D-1559638'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-494984'),
  (NULL::uuid, 'Vargeão', 'vargeao', 'V1-D-492513'),
  (NULL::uuid, 'Vila 12 de Setembro', 'vila-12-de-setembro', 'V1-D-491769'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-1559636'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-491121'),
  (NULL::uuid, 'Vila Jorge Zambon', 'vila-jorge-zambon', 'V1-D-1560496'),
  (NULL::uuid, 'Vila Miguel Martini', 'vila-miguel-martini', 'V1-D-1560495'),
  (NULL::uuid, 'Vila Mário Pinotelli', 'vila-mario-pinotelli', 'V1-D-1559643'),
  (NULL::uuid, 'Vila Sete de Setembro', 'vila-sete-de-setembro', 'V1-D-1559642'),
  (NULL::uuid, 'Zambon', 'zambon', 'V1-D-492512'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492065')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jales/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jales', 'SP', 'jales', 'V1-C-109274', 3524808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-552274'),
  (NULL::uuid, 'Aeroporto Municipal', 'aeroporto-municipal', 'V1-D-552249'),
  (NULL::uuid, 'Alto do Ipê', 'alto-do-ipe', 'V1-D-552279'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530750'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-552288'),
  (NULL::uuid, 'Chácaras Alto do Marimbondo', 'chacaras-alto-do-marimbondo', 'V1-D-552287'),
  (NULL::uuid, 'Chácaras Bandeirantes', 'chacaras-bandeirantes', 'V1-D-552289'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Arnaldo Silveira', 'conjunto-habitacional-doutor-arnaldo-silveira', 'V1-D-552222'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Pedro Nogueira', 'conjunto-habitacional-doutor-pedro-nogueira', 'V1-D-552303'),
  (NULL::uuid, 'Conjunto Habitacional Jardim Arapuã', 'conjunto-habitacional-jardim-arapua', 'V1-D-552302'),
  (NULL::uuid, 'Conjunto Habitacional José Antonio Caparroz Bogaz', 'conjunto-habitacional-jose-antonio-caparroz-bogaz', 'V1-D-552306'),
  (NULL::uuid, 'Conjunto Habitacional José Antonio Caparroz Bogaz II', 'conjunto-habitacional-jose-antonio-caparroz-bogaz-ii', 'V1-D-552305'),
  (NULL::uuid, 'Conjunto Habitacional Nelzia Stellutte', 'conjunto-habitacional-nelzia-stellutte', 'V1-D-552277'),
  (NULL::uuid, 'Conjunto Habitacional Renascer', 'conjunto-habitacional-renascer', 'V1-D-552276'),
  (NULL::uuid, 'Conjunto Habitacional Roque Viola', 'conjunto-habitacional-roque-viola', 'V1-D-552226'),
  (NULL::uuid, 'Conjunto Habitacional Vereador Dercilio Joaquim Carvalho', 'conjunto-habitacional-vereador-dercilio-joaquim-carvalho', 'V1-D-552227'),
  (NULL::uuid, 'Conjunto Habitacional Vereador Santo Hernandes Argentina', 'conjunto-habitacional-vereador-santo-hernandes-argentina', 'V1-D-552228'),
  (NULL::uuid, 'Córrego do Açude', 'corrego-do-acude', 'V1-D-552298'),
  (NULL::uuid, 'FACIP', 'facip', 'V1-D-552272'),
  (NULL::uuid, 'IV Centenário', 'iv-centenario', 'V1-D-552256'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-552217'),
  (NULL::uuid, 'Jardim América - Primeira Parte', 'jardim-america-primeira-parte', 'V1-D-552230'),
  (NULL::uuid, 'Jardim América - Quarta Parte', 'jardim-america-quarta-parte', 'V1-D-552232'),
  (NULL::uuid, 'Jardim América - Segunda Parte', 'jardim-america-segunda-parte', 'V1-D-552231'),
  (NULL::uuid, 'Jardim América - Terceira Parte', 'jardim-america-terceira-parte', 'V1-D-552233'),
  (NULL::uuid, 'Jardim Ana Cristina', 'jardim-ana-cristina', 'V1-D-552215'),
  (NULL::uuid, 'Jardim Arapuã', 'jardim-arapua', 'V1-D-552301'),
  (NULL::uuid, 'Jardim Bom Jesus', 'jardim-bom-jesus', 'V1-D-552262'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-552265'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-552297'),
  (NULL::uuid, 'Jardim Castelo', 'jardim-castelo', 'V1-D-552247'),
  (NULL::uuid, 'Jardim Doutor Euplhy Jalles', 'jardim-doutor-euplhy-jalles', 'V1-D-552308'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-552268'),
  (NULL::uuid, 'Jardim Estados Unidos', 'jardim-estados-unidos', 'V1-D-552218'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-552237'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-552269'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-552299'),
  (NULL::uuid, 'Jardim Maria Paula', 'jardim-maria-paula', 'V1-D-552259'),
  (NULL::uuid, 'Jardim Micena', 'jardim-micena', 'V1-D-552244'),
  (NULL::uuid, 'Jardim Monterey', 'jardim-monterey', 'V1-D-552248'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-552261'),
  (NULL::uuid, 'Jardim Municipal', 'jardim-municipal', 'V1-D-552275'),
  (NULL::uuid, 'Jardim Nova Vida', 'jardim-nova-vida', 'V1-D-552239'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-552296'),
  (NULL::uuid, 'Jardim Oiti', 'jardim-oiti', 'V1-D-552282'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-552223'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-552219'),
  (NULL::uuid, 'Jardim Paulo VI', 'jardim-paulo-vi', 'V1-D-552295'),
  (NULL::uuid, 'Jardim Pires de Andrade', 'jardim-pires-de-andrade', 'V1-D-552278'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-552285'),
  (NULL::uuid, 'Jardim Pêgolo', 'jardim-pegolo', 'V1-D-552253'),
  (NULL::uuid, 'Jardim Pêgolo II', 'jardim-pegolo-ii', 'V1-D-552290'),
  (NULL::uuid, 'Jardim Residencial Alvorada', 'jardim-residencial-alvorada', 'V1-D-552304'),
  (NULL::uuid, 'Jardim Romero', 'jardim-romero', 'V1-D-552236'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-552216'),
  (NULL::uuid, 'Jardim Santo Expedito', 'jardim-santo-expedito', 'V1-D-552214'),
  (NULL::uuid, 'Jardim Soraia', 'jardim-soraia', 'V1-D-552273'),
  (NULL::uuid, 'Jardim São Francisco de Assis', 'jardim-sao-francisco-de-assis', 'V1-D-552271'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-552220'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-552263'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-552267'),
  (NULL::uuid, 'Jardim Trianon', 'jardim-trianon', 'V1-D-552234'),
  (NULL::uuid, 'Jardim Zaffani', 'jardim-zaffani', 'V1-D-552300'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-552284'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-552251'),
  (NULL::uuid, 'Loteamento Avenida', 'loteamento-avenida', 'V1-D-552238'),
  (NULL::uuid, 'Loteamento Fassa', 'loteamento-fassa', 'V1-D-552241'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-552250'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-552307'),
  (NULL::uuid, 'Parque Industrial III', 'parque-industrial-iii', 'V1-D-552221'),
  (NULL::uuid, 'Parque São Bernardo', 'parque-sao-bernardo', 'V1-D-552270'),
  (NULL::uuid, 'Parque das Flores', 'parque-das-flores', 'V1-D-552252'),
  (NULL::uuid, 'Residencial Big Plaza', 'residencial-big-plaza', 'V1-D-552229'),
  (NULL::uuid, 'Residencial Duana', 'residencial-duana', 'V1-D-552292'),
  (NULL::uuid, 'Residencial Maria Silveira', 'residencial-maria-silveira', 'V1-D-552260'),
  (NULL::uuid, 'Residencial São Lucas', 'residencial-sao-lucas', 'V1-D-552283'),
  (NULL::uuid, 'Subida Preta', 'subida-preta', 'V1-D-552293'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-552224'),
  (NULL::uuid, 'Vila Goldoni', 'vila-goldoni', 'V1-D-552243'),
  (NULL::uuid, 'Vila Helizabeth', 'vila-helizabeth', 'V1-D-552245'),
  (NULL::uuid, 'Vila Ines', 'vila-ines', 'V1-D-552264'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-552294'),
  (NULL::uuid, 'Vila Micena', 'vila-micena', 'V1-D-552242'),
  (NULL::uuid, 'Vila Nascimento', 'vila-nascimento', 'V1-D-552280'),
  (NULL::uuid, 'Vila Norma', 'vila-norma', 'V1-D-552258'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-552225'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida da Boa Vista', 'vila-nossa-senhora-aparecida-da-boa-vista', 'V1-D-552291'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-552257'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-552240'),
  (NULL::uuid, 'Vila Santa Ignez', 'vila-santa-ignez', 'V1-D-552246'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-552286'),
  (NULL::uuid, 'Vila Stafusa', 'vila-stafusa', 'V1-D-552281'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-552254'),
  (NULL::uuid, 'Vila Talma', 'vila-talma', 'V1-D-552266'),
  (NULL::uuid, 'Vila União', 'vila-uniao', 'V1-D-552235')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jambeiro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jambeiro', 'SP', 'jambeiro', 'V1-C-109276', 3524907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Canaã', 'canaa', 'V1-D-494585'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535568'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-556114'),
  (NULL::uuid, 'Tapanhão', 'tapanhao', 'V1-D-490680')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3524907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jandira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jandira', 'SP', 'jandira', 'V1-C-109277', 3525003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Altos de São Fernando', 'altos-de-sao-fernando', 'V1-D-520254'),
  (NULL::uuid, 'Ana Cristina II', 'ana-cristina-ii', 'V1-D-1560879'),
  (NULL::uuid, 'Bosque de Jandira', 'bosque-de-jandira', 'V1-D-554941'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520255'),
  (NULL::uuid, 'Chácaras do Peroba', 'chacaras-do-peroba', 'V1-D-520256'),
  (NULL::uuid, 'Condomínio Forest Hills', 'condominio-forest-hills', 'V1-D-520257'),
  (NULL::uuid, 'Granja Alvorada', 'granja-alvorada', 'V1-D-520258'),
  (NULL::uuid, 'Granja Viana', 'granja-viana', 'V1-D-491728'),
  (NULL::uuid, 'Infant''s Garden', 'infants-garden', 'V1-D-520259'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520260'),
  (NULL::uuid, 'Jardim Analândia', 'jardim-analandia', 'V1-D-520261'),
  (NULL::uuid, 'Jardim Antônio Porto', 'jardim-antonio-porto', 'V1-D-520262'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-520263'),
  (NULL::uuid, 'Jardim Belmont', 'jardim-belmont', 'V1-D-520264'),
  (NULL::uuid, 'Jardim Bolívia', 'jardim-bolivia', 'V1-D-520265'),
  (NULL::uuid, 'Jardim Briquet', 'jardim-briquet', 'V1-D-520266'),
  (NULL::uuid, 'Jardim Brotinho', 'jardim-brotinho', 'V1-D-520267'),
  (NULL::uuid, 'Jardim Camila', 'jardim-camila', 'V1-D-555382'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-520268'),
  (NULL::uuid, 'Jardim Cristino', 'jardim-cristino', 'V1-D-520269'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-520273'),
  (NULL::uuid, 'Jardim Gabriela I', 'jardim-gabriela-i', 'V1-D-520274'),
  (NULL::uuid, 'Jardim Gabriela II', 'jardim-gabriela-ii', 'V1-D-520275'),
  (NULL::uuid, 'Jardim Gabriela III', 'jardim-gabriela-iii', 'V1-D-520276'),
  (NULL::uuid, 'Jardim Heneide', 'jardim-heneide', 'V1-D-520277'),
  (NULL::uuid, 'Jardim Jandira', 'jardim-jandira', 'V1-D-520278'),
  (NULL::uuid, 'Jardim Javaes', 'jardim-javaes', 'V1-D-520279'),
  (NULL::uuid, 'Jardim Lindomar', 'jardim-lindomar', 'V1-D-520280'),
  (NULL::uuid, 'Jardim Marília', 'jardim-marilia', 'V1-D-520281'),
  (NULL::uuid, 'Jardim Mase', 'jardim-mase', 'V1-D-520282'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-520283'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-520284'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-520285'),
  (NULL::uuid, 'Jardim Patriarca', 'jardim-patriarca', 'V1-D-520286'),
  (NULL::uuid, 'Jardim Rosa Emília', 'jardim-rosa-emilia', 'V1-D-520287'),
  (NULL::uuid, 'Jardim Sagrado Coração', 'jardim-sagrado-coracao', 'V1-D-520288'),
  (NULL::uuid, 'Jardim Sagrado Coração de Jesus', 'jardim-sagrado-coracao-de-jesus', 'V1-D-520289'),
  (NULL::uuid, 'Jardim Sol Nascente', 'jardim-sol-nascente', 'V1-D-520293'),
  (NULL::uuid, 'Jardim Sorocabano', 'jardim-sorocabano', 'V1-D-520294'),
  (NULL::uuid, 'Jardim Stella Maris', 'jardim-stella-maris', 'V1-D-520295'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-520290'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-520291'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-520292'),
  (NULL::uuid, 'Jardim Velho Sanazar', 'jardim-velho-sanazar', 'V1-D-520296'),
  (NULL::uuid, 'Jardim das Margaridas', 'jardim-das-margaridas', 'V1-D-520270'),
  (NULL::uuid, 'Jardim do Golf I', 'jardim-do-golf-i', 'V1-D-520271'),
  (NULL::uuid, 'Jardim do Líbano', 'jardim-do-libano', 'V1-D-520272'),
  (NULL::uuid, 'Lago dos Cisnes', 'lago-dos-cisnes', 'V1-D-520297'),
  (NULL::uuid, 'Mirante de Jandira', 'mirante-de-jandira', 'V1-D-549229'),
  (NULL::uuid, 'Nova Higienópolis', 'nova-higienopolis', 'V1-D-520298'),
  (NULL::uuid, 'Nova Paulista', 'nova-paulista', 'V1-D-498878'),
  (NULL::uuid, 'Núcleo Micro Industrial Presidente Wilson', 'nucleo-micro-industrial-presidente-wilson', 'V1-D-520299'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-520302'),
  (NULL::uuid, 'Parque Nova Jandira', 'parque-nova-jandira', 'V1-D-520303'),
  (NULL::uuid, 'Parque Santa Tereza', 'parque-santa-tereza', 'V1-D-520304'),
  (NULL::uuid, 'Parque das Iglesias', 'parque-das-iglesias', 'V1-D-520300'),
  (NULL::uuid, 'Parque dos Lagos', 'parque-dos-lagos', 'V1-D-520301'),
  (NULL::uuid, 'Polo Industrial', 'polo-industrial', 'V1-D-490875'),
  (NULL::uuid, 'Recreio Santa Rosa', 'recreio-santa-rosa', 'V1-D-520305'),
  (NULL::uuid, 'Reserva Santa Maria', 'reserva-santa-maria', 'V1-D-493445'),
  (NULL::uuid, 'Suite Quebra Nozes', 'suite-quebra-nozes', 'V1-D-520306'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-520307'),
  (NULL::uuid, 'Vila Anita Costa', 'vila-anita-costa', 'V1-D-520308'),
  (NULL::uuid, 'Vila Bianca', 'vila-bianca', 'V1-D-520309'),
  (NULL::uuid, 'Vila Cecília', 'vila-cecilia', 'V1-D-520310'),
  (NULL::uuid, 'Vila Diogo Balhesteiro', 'vila-diogo-balhesteiro', 'V1-D-520311'),
  (NULL::uuid, 'Vila Dolores Paschoalin', 'vila-dolores-paschoalin', 'V1-D-520312'),
  (NULL::uuid, 'Vila Ercília', 'vila-ercilia', 'V1-D-520313'),
  (NULL::uuid, 'Vila Esmeralda', 'vila-esmeralda', 'V1-D-520314'),
  (NULL::uuid, 'Vila Eugênia', 'vila-eugenia', 'V1-D-520315'),
  (NULL::uuid, 'Vila Eunice', 'vila-eunice', 'V1-D-520316'),
  (NULL::uuid, 'Vila Godinho', 'vila-godinho', 'V1-D-520317'),
  (NULL::uuid, 'Vila Ipê', 'vila-ipe', 'V1-D-520318'),
  (NULL::uuid, 'Vila Lucinda', 'vila-lucinda', 'V1-D-520319'),
  (NULL::uuid, 'Vila Makenzi', 'vila-makenzi', 'V1-D-520320'),
  (NULL::uuid, 'Vila Mercedes', 'vila-mercedes', 'V1-D-520322'),
  (NULL::uuid, 'Vila Márcia', 'vila-marcia', 'V1-D-520321'),
  (NULL::uuid, 'Vila Ouro Verde', 'vila-ouro-verde', 'V1-D-520323'),
  (NULL::uuid, 'Vila Popi', 'vila-popi', 'V1-D-520324'),
  (NULL::uuid, 'Vila Rolim', 'vila-rolim', 'V1-D-520325'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-520326'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-520327'),
  (NULL::uuid, 'Vila São Nicolau', 'vila-sao-nicolau', 'V1-D-520328'),
  (NULL::uuid, 'Vila Tolaini', 'vila-tolaini', 'V1-D-1560880')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jardinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jardinópolis', 'SP', 'jardinopolis', 'V1-C-109282', 3525102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537611'),
  (NULL::uuid, 'Santa Emília', 'santa-emilia', 'V1-D-491593'),
  (NULL::uuid, 'São Gabriel', 'sao-gabriel', 'V1-D-490745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jarinu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jarinu', 'SP', 'jarinu', 'V1-C-109283', 3525201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-556968'),
  (NULL::uuid, 'Caioçara', 'caiocara', 'V1-D-490835'),
  (NULL::uuid, 'Caiçara', 'caicara', 'V1-D-493664'),
  (NULL::uuid, 'Campo Largo', 'campo-largo', 'V1-D-492317'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535563'),
  (NULL::uuid, 'Esplanada do Carmo', 'esplanada-do-carmo', 'V1-D-556597'),
  (NULL::uuid, 'Fazenda Primavera', 'fazenda-primavera', 'V1-D-491582'),
  (NULL::uuid, 'Jardim Bonança', 'jardim-bonanca', 'V1-D-493010'),
  (NULL::uuid, 'Jardim Pinhal', 'jardim-pinhal', 'V1-D-491871'),
  (NULL::uuid, 'Jardim da Saúde', 'jardim-da-saude', 'V1-D-556970'),
  (NULL::uuid, 'Machadinho', 'machadinho', 'V1-D-556966'),
  (NULL::uuid, 'Maracanã', 'maracana', 'V1-D-537844'),
  (NULL::uuid, 'Nova Trieste', 'nova-trieste', 'V1-D-492019'),
  (NULL::uuid, 'Parque Antônio Afonso', 'parque-antonio-afonso', 'V1-D-556969'),
  (NULL::uuid, 'Parque Videiras', 'parque-videiras', 'V1-D-493470'),
  (NULL::uuid, 'Ponte Alta', 'ponte-alta', 'V1-D-491102'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-491597'),
  (NULL::uuid, 'Soares', 'soares', 'V1-D-556598'),
  (NULL::uuid, 'Vargem Grande', 'vargem-grande', 'V1-D-491380'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491972'),
  (NULL::uuid, 'Água Petra', 'agua-petra', 'V1-D-556967')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaú/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaú', 'SP', 'jau', 'V1-C-109285', 3525300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '1ª Zona Industrial', '1-zona-industrial', 'V1-D-520432'),
  (NULL::uuid, '1º Distrito Industrial', '1-distrito-industrial', 'V1-D-550727'),
  (NULL::uuid, '2ª Zona Industrial', '2-zona-industrial', 'V1-D-520433'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520329'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-520330'),
  (NULL::uuid, 'Chácara Braz Miraglia', 'chacara-braz-miraglia', 'V1-D-520331'),
  (NULL::uuid, 'Chácara Canhos', 'chacara-canhos', 'V1-D-520332'),
  (NULL::uuid, 'Chácara Doutor Lopes', 'chacara-doutor-lopes', 'V1-D-520333'),
  (NULL::uuid, 'Chácara Ferreira Dias', 'chacara-ferreira-dias', 'V1-D-520334'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-520335'),
  (NULL::uuid, 'Chácara Itaúna', 'chacara-itauna', 'V1-D-520336'),
  (NULL::uuid, 'Chácara Nunes', 'chacara-nunes', 'V1-D-520337'),
  (NULL::uuid, 'Chácara Peccioli', 'chacara-peccioli', 'V1-D-520338'),
  (NULL::uuid, 'Chácara São Joaquim', 'chacara-sao-joaquim', 'V1-D-520339'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-520340'),
  (NULL::uuid, 'Condomínio Flamboyant', 'condominio-flamboyant', 'V1-D-552749'),
  (NULL::uuid, 'Condomínio Jardim Alvorada', 'condominio-jardim-alvorada', 'V1-D-520341'),
  (NULL::uuid, 'Condomínio Residencial Bela Vista', 'condominio-residencial-bela-vista', 'V1-D-554626'),
  (NULL::uuid, 'Conjunto Habitacional Baiano da Bomba', 'conjunto-habitacional-baiano-da-bomba', 'V1-D-553265'),
  (NULL::uuid, 'Conjunto Habitacional dos Comerciários I', 'conjunto-habitacional-dos-comerciarios-i', 'V1-D-530945'),
  (NULL::uuid, 'Conjunto Residencial Bernardi', 'conjunto-residencial-bernardi', 'V1-D-543592'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-520345'),
  (NULL::uuid, 'Distrito de Potunduva (Potunduva)', 'distrito-de-potunduva-potunduva', 'V1-D-553217'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520346'),
  (NULL::uuid, 'Jardim Alvorada II', 'jardim-alvorada-ii', 'V1-D-550723'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-520347'),
  (NULL::uuid, 'Jardim Ana Carolina', 'jardim-ana-carolina', 'V1-D-520348'),
  (NULL::uuid, 'Jardim Antonina', 'jardim-antonina', 'V1-D-520349'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-520350'),
  (NULL::uuid, 'Jardim Bernardi', 'jardim-bernardi', 'V1-D-520351'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-520411'),
  (NULL::uuid, 'Jardim Campos Prado', 'jardim-campos-prado', 'V1-D-520353'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-520354'),
  (NULL::uuid, 'Jardim Chácara Auler', 'jardim-chacara-auler', 'V1-D-520355'),
  (NULL::uuid, 'Jardim Cila de Lúcio Bauab', 'jardim-cila-de-lucio-bauab', 'V1-D-520356'),
  (NULL::uuid, 'Jardim Concha de Ouro', 'jardim-concha-de-ouro', 'V1-D-520357'),
  (NULL::uuid, 'Jardim Concorde (Potunduva)', 'jardim-concorde-potunduva', 'V1-D-553216'),
  (NULL::uuid, 'Jardim Conde Pinhal I', 'jardim-conde-pinhal-i', 'V1-D-520358'),
  (NULL::uuid, 'Jardim Conde Pinhal II', 'jardim-conde-pinhal-ii', 'V1-D-530948'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-520359'),
  (NULL::uuid, 'Jardim Diamante', 'jardim-diamante', 'V1-D-520362'),
  (NULL::uuid, 'Jardim Dona Emília', 'jardim-dona-emilia', 'V1-D-551680'),
  (NULL::uuid, 'Jardim Doutor Luciano', 'jardim-doutor-luciano', 'V1-D-520364'),
  (NULL::uuid, 'Jardim Esperança (Potunduva)', 'jardim-esperanca-potunduva', 'V1-D-553218'),
  (NULL::uuid, 'Jardim Estádio', 'jardim-estadio', 'V1-D-520365'),
  (NULL::uuid, 'Jardim Ferreira Dias', 'jardim-ferreira-dias', 'V1-D-520366'),
  (NULL::uuid, 'Jardim Frei Galvão (Potunduva)', 'jardim-frei-galvao-potunduva', 'V1-D-553220'),
  (NULL::uuid, 'Jardim Ibirapuera', 'jardim-ibirapuera', 'V1-D-520367'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-520368'),
  (NULL::uuid, 'Jardim Itatiaia', 'jardim-itatiaia', 'V1-D-490986'),
  (NULL::uuid, 'Jardim Jorge Atalla', 'jardim-jorge-atalla', 'V1-D-520369'),
  (NULL::uuid, 'Jardim João Ballan', 'jardim-joao-ballan', 'V1-D-530946'),
  (NULL::uuid, 'Jardim João Ballan II', 'jardim-joao-ballan-ii', 'V1-D-537689'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-554763'),
  (NULL::uuid, 'Jardim Maria Cibele', 'jardim-maria-cibele', 'V1-D-520370'),
  (NULL::uuid, 'Jardim Maria Luiza I', 'jardim-maria-luiza-i', 'V1-D-520371'),
  (NULL::uuid, 'Jardim Maria Luiza II', 'jardim-maria-luiza-ii', 'V1-D-530940'),
  (NULL::uuid, 'Jardim Maria Luiza III', 'jardim-maria-luiza-iii', 'V1-D-530941'),
  (NULL::uuid, 'Jardim Maria Luiza IV', 'jardim-maria-luiza-iv', 'V1-D-530947'),
  (NULL::uuid, 'Jardim Netinho Prado', 'jardim-netinho-prado', 'V1-D-520372'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-520373'),
  (NULL::uuid, 'Jardim Nova Jaú', 'jardim-nova-jau', 'V1-D-520374'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-520375'),
  (NULL::uuid, 'Jardim Odete', 'jardim-odete', 'V1-D-520376'),
  (NULL::uuid, 'Jardim Olaria (Potunduva)', 'jardim-olaria-potunduva', 'V1-D-553215'),
  (NULL::uuid, 'Jardim Olímpia', 'jardim-olimpia', 'V1-D-520377'),
  (NULL::uuid, 'Jardim Orlando Chesini Ometto', 'jardim-orlando-chesini-ometto', 'V1-D-520378'),
  (NULL::uuid, 'Jardim Orlando Chesini Ometto II', 'jardim-orlando-chesini-ometto-ii', 'V1-D-551805'),
  (NULL::uuid, 'Jardim Padre Augusto Sani', 'jardim-padre-augusto-sani', 'V1-D-520380'),
  (NULL::uuid, 'Jardim Parati', 'jardim-parati', 'V1-D-520381'),
  (NULL::uuid, 'Jardim Pedro Ometto', 'jardim-pedro-ometto', 'V1-D-520382'),
  (NULL::uuid, 'Jardim Pires I', 'jardim-pires-i', 'V1-D-530944'),
  (NULL::uuid, 'Jardim Pires de Campos', 'jardim-pires-de-campos', 'V1-D-520383'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-520384'),
  (NULL::uuid, 'Jardim Rosa Branca', 'jardim-rosa-branca', 'V1-D-520385'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-520386'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-520387'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-530942'),
  (NULL::uuid, 'Jardim Santo Onofre', 'jardim-santo-onofre', 'V1-D-520388'),
  (NULL::uuid, 'Jardim Sanzovo', 'jardim-sanzovo', 'V1-D-520389'),
  (NULL::uuid, 'Jardim Sempre Verde', 'jardim-sempre-verde', 'V1-D-520394'),
  (NULL::uuid, 'Jardim São Caetano', 'jardim-sao-caetano', 'V1-D-520390'),
  (NULL::uuid, 'Jardim São Crispim', 'jardim-sao-crispim', 'V1-D-520391'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-520392'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-520393'),
  (NULL::uuid, 'Jardim Vila Maria', 'jardim-vila-maria', 'V1-D-520395'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-520361'),
  (NULL::uuid, 'Loteamento Industrial Quinta da Colina', 'loteamento-industrial-quinta-da-colina', 'V1-D-540320'),
  (NULL::uuid, 'Loteamento Residencial Maria Isabel', 'loteamento-residencial-maria-isabel', 'V1-D-552493'),
  (NULL::uuid, 'Parque Frei Galvão', 'parque-frei-galvao', 'V1-D-555514'),
  (NULL::uuid, 'Parque Residencial Primavera', 'parque-residencial-primavera', 'V1-D-530939'),
  (NULL::uuid, 'Parque Residencial Primavera II', 'parque-residencial-primavera-ii', 'V1-D-553555'),
  (NULL::uuid, 'Pouso Alegre de Baixo', 'pouso-alegre-de-baixo', 'V1-D-520398'),
  (NULL::uuid, 'Residencial Chácara Botelho', 'residencial-chacara-botelho', 'V1-D-552877'),
  (NULL::uuid, 'Residencial Marcio Soufen Redi', 'residencial-marcio-soufen-redi', 'V1-D-554505'),
  (NULL::uuid, 'Residencial Morada do Sol', 'residencial-morada-do-sol', 'V1-D-549658'),
  (NULL::uuid, 'Residencial dos Pássaros', 'residencial-dos-passaros', 'V1-D-520399'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-520400'),
  (NULL::uuid, 'Vila Alves de Almeida', 'vila-alves-de-almeida', 'V1-D-520401'),
  (NULL::uuid, 'Vila Assis', 'vila-assis', 'V1-D-520402'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-520403'),
  (NULL::uuid, 'Vila Buscariolo', 'vila-buscariolo', 'V1-D-520404'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-520405'),
  (NULL::uuid, 'Vila Franzolin', 'vila-franzolin', 'V1-D-530943'),
  (NULL::uuid, 'Vila Hilst', 'vila-hilst', 'V1-D-520408'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-520409'),
  (NULL::uuid, 'Vila Ivan', 'vila-ivan', 'V1-D-520410'),
  (NULL::uuid, 'Vila Maria Cristina', 'vila-maria-cristina', 'V1-D-520412'),
  (NULL::uuid, 'Vila Nassif Name', 'vila-nassif-name', 'V1-D-520413'),
  (NULL::uuid, 'Vila Netinho Prado', 'vila-netinho-prado', 'V1-D-520414'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-520415'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-520416'),
  (NULL::uuid, 'Vila Nova Brasil', 'vila-nova-brasil', 'V1-D-520417'),
  (NULL::uuid, 'Vila Nova Cachoeirinha (Potunduva)', 'vila-nova-cachoeirinha-potunduva', 'V1-D-553219'),
  (NULL::uuid, 'Vila Nova Jaú', 'vila-nova-jau', 'V1-D-520418'),
  (NULL::uuid, 'Vila Padre Nosso', 'vila-padre-nosso', 'V1-D-520420'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-520421'),
  (NULL::uuid, 'Vila Piragine', 'vila-piragine', 'V1-D-520422'),
  (NULL::uuid, 'Vila Pires de Campo', 'vila-pires-de-campo', 'V1-D-520423'),
  (NULL::uuid, 'Vila Quinze de Novembro', 'vila-quinze-de-novembro', 'V1-D-520424'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-550590'),
  (NULL::uuid, 'Vila Ribeiro', 'vila-ribeiro', 'V1-D-520425'),
  (NULL::uuid, 'Vila Sampaio Bueno', 'vila-sampaio-bueno', 'V1-D-520426'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-520427'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-520428'),
  (NULL::uuid, 'Vila Santo Ivo', 'vila-santo-ivo', 'V1-D-520429'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-520430'),
  (NULL::uuid, 'Vila Vicente', 'vila-vicente', 'V1-D-520431'),
  (NULL::uuid, 'Villagio Di Roma', 'villagio-di-roma', 'V1-D-538030')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jeriquara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jeriquara', 'SP', 'jeriquara', 'V1-C-109286', 3525409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537612')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Joanópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Joanópolis', 'SP', 'joanopolis', 'V1-C-109287', 3525508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Azevedo', 'azevedo', 'V1-D-491607'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535564'),
  (NULL::uuid, 'Represa', 'represa', 'V1-D-1559654'),
  (NULL::uuid, 'Residencial São Sebastião', 'residencial-sao-sebastiao', 'V1-D-1559992')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- João Ramalho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'João Ramalho', 'SP', 'joao-ramalho', 'V1-C-109288', 3525607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535870')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- José Bonifácio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'José Bonifácio', 'SP', 'jose-bonifacio', 'V1-C-109291', 3525706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alcy Sansoni II', 'alcy-sansoni-ii', 'V1-D-556166'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535737'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-537880')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Júlio Mesquita/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Júlio Mesquita', 'SP', 'julio-mesquita', 'V1-C-109293', 3525805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535687')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jumirim/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jumirim', 'SP', 'jumirim', 'V1-C-109294', 3525854, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537866')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525854
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jundiaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jundiaí', 'SP', 'jundiai', 'V1-C-109295', 3525904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agapeama', 'agapeama', 'V1-D-495436'),
  (NULL::uuid, 'Alameda dos Resedás', 'alameda-dos-resedas', 'V1-D-493244'),
  (NULL::uuid, 'Aldeia Primavera', 'aldeia-primavera', 'V1-D-543470'),
  (NULL::uuid, 'Alphaville Jundiaí', 'alphaville-jundiai', 'V1-D-1559416'),
  (NULL::uuid, 'Anhangabaú', 'anhangabau', 'V1-D-520437'),
  (NULL::uuid, 'Bairro do Moisés', 'bairro-do-moises', 'V1-D-535910'),
  (NULL::uuid, 'Bairro dos Fernandes', 'bairro-dos-fernandes', 'V1-D-530934'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-520439'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-520440'),
  (NULL::uuid, 'Bom Jardim', 'bom-jardim', 'V1-D-543613'),
  (NULL::uuid, 'Bosque dos Jacarandás', 'bosque-dos-jacarandas', 'V1-D-1560434'),
  (NULL::uuid, 'Bosque dos Pinheirinhos', 'bosque-dos-pinheirinhos', 'V1-D-534079'),
  (NULL::uuid, 'Casa Branca', 'casa-branca', 'V1-D-520441'),
  (NULL::uuid, 'Castanho', 'castanho', 'V1-D-533995'),
  (NULL::uuid, 'Caxambu', 'caxambu', 'V1-D-520443'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520444'),
  (NULL::uuid, 'Champirra', 'champirra', 'V1-D-534068'),
  (NULL::uuid, 'Chácara Aeroporto', 'chacara-aeroporto', 'V1-D-520445'),
  (NULL::uuid, 'Chácara Companheiros', 'chacara-companheiros', 'V1-D-537835'),
  (NULL::uuid, 'Chácara Itamar', 'chacara-itamar', 'V1-D-534084'),
  (NULL::uuid, 'Chácara Malota', 'chacara-malota', 'V1-D-520454'),
  (NULL::uuid, 'Chácara Monterrey', 'chacara-monterrey', 'V1-D-556170'),
  (NULL::uuid, 'Chácara Morada Mediterrânea', 'chacara-morada-mediterranea', 'V1-D-520452'),
  (NULL::uuid, 'Chácara Pai Jacó', 'chacara-pai-jaco', 'V1-D-534063'),
  (NULL::uuid, 'Chácara Planalto', 'chacara-planalto', 'V1-D-520457'),
  (NULL::uuid, 'Chácara Portão do Castanho', 'chacara-portao-do-castanho', 'V1-D-492625'),
  (NULL::uuid, 'Chácara Recreio Lagoa dos Patos', 'chacara-recreio-lagoa-dos-patos', 'V1-D-533994'),
  (NULL::uuid, 'Chácara Recreio Santa Camila', 'chacara-recreio-santa-camila', 'V1-D-534056'),
  (NULL::uuid, 'Chácara Segre', 'chacara-segre', 'V1-D-534015'),
  (NULL::uuid, 'Chácara São Felipe', 'chacara-sao-felipe', 'V1-D-520462'),
  (NULL::uuid, 'Chácara São Francisco', 'chacara-sao-francisco', 'V1-D-520463'),
  (NULL::uuid, 'Chácara São Jorge', 'chacara-sao-jorge', 'V1-D-550377'),
  (NULL::uuid, 'Chácara Terra Nova', 'chacara-terra-nova', 'V1-D-534005'),
  (NULL::uuid, 'Chácara Urbana', 'chacara-urbana', 'V1-D-520467'),
  (NULL::uuid, 'Chácara das Videiras', 'chacara-das-videiras', 'V1-D-537979'),
  (NULL::uuid, 'Chácaras Maltoni', 'chacaras-maltoni', 'V1-D-555996'),
  (NULL::uuid, 'Chácaras Saudáveis e Encantadoras', 'chacaras-saudaveis-e-encantadoras', 'V1-D-520464'),
  (NULL::uuid, 'Chácaras de Recreio Santa Terezinha', 'chacaras-de-recreio-santa-terezinha', 'V1-D-520460'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-520468'),
  (NULL::uuid, 'Cidade Luiza', 'cidade-luiza', 'V1-D-520469'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-520470'),
  (NULL::uuid, 'Cidade Santos Dumont', 'cidade-santos-dumont', 'V1-D-520471'),
  (NULL::uuid, 'Colônia', 'colonia', 'V1-D-520472'),
  (NULL::uuid, 'Condominio Terras de Genova', 'condominio-terras-de-genova', 'V1-D-494833'),
  (NULL::uuid, 'Condomínio Bosque dos Jatobás', 'condominio-bosque-dos-jatobas', 'V1-D-493248'),
  (NULL::uuid, 'Condomínio Ipês Malota', 'condominio-ipes-malota', 'V1-D-493245'),
  (NULL::uuid, 'Condomínio Piemonte', 'condominio-piemonte', 'V1-D-537834'),
  (NULL::uuid, 'Condomínio Reserva da Serra', 'condominio-reserva-da-serra', 'V1-D-1561479'),
  (NULL::uuid, 'Condomínio Vila de Jundiaí', 'condominio-vila-de-jundiai', 'V1-D-534016'),
  (NULL::uuid, 'Condomínio Village das Flores', 'condominio-village-das-flores', 'V1-D-493243'),
  (NULL::uuid, 'Condomínio Vista Alegre', 'condominio-vista-alegre', 'V1-D-537914'),
  (NULL::uuid, 'Conjunto Habitacional Vista Alegre', 'conjunto-habitacional-vista-alegre', 'V1-D-552372'),
  (NULL::uuid, 'Conjunto Residencial Iapi', 'conjunto-residencial-iapi', 'V1-D-533999'),
  (NULL::uuid, 'Corrupira', 'corrupira', 'V1-D-520504'),
  (NULL::uuid, 'Cristais', 'cristais', 'V1-D-1557219'),
  (NULL::uuid, 'Currupira', 'currupira', 'V1-D-498895'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-520474'),
  (NULL::uuid, 'Eloy Chaves', 'eloy-chaves', 'V1-D-493250'),
  (NULL::uuid, 'Engordadouro', 'engordadouro', 'V1-D-520475'),
  (NULL::uuid, 'Ermida', 'ermida', 'V1-D-1557229'),
  (NULL::uuid, 'Fazenda Campo Verde', 'fazenda-campo-verde', 'V1-D-537838'),
  (NULL::uuid, 'Fazenda Conceição', 'fazenda-conceicao', 'V1-D-1557220'),
  (NULL::uuid, 'Fazenda Grande', 'fazenda-grande', 'V1-D-533997'),
  (NULL::uuid, 'Gramadão', 'gramadao', 'V1-D-1557221'),
  (NULL::uuid, 'Horto Florestal', 'horto-florestal', 'V1-D-534067'),
  (NULL::uuid, 'Horto Santo Antonio', 'horto-santo-antonio', 'V1-D-534009'),
  (NULL::uuid, 'Ivoturucaia', 'ivoturucaia', 'V1-D-520479'),
  (NULL::uuid, 'Jardim Adélia', 'jardim-adelia', 'V1-D-520481'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-554353'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-520482'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-520483'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-520485'),
  (NULL::uuid, 'Jardim Aurélia', 'jardim-aurelia', 'V1-D-520486'),
  (NULL::uuid, 'Jardim Bandeiras', 'jardim-bandeiras', 'V1-D-520487'),
  (NULL::uuid, 'Jardim Bizarro', 'jardim-bizarro', 'V1-D-520488'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-520489'),
  (NULL::uuid, 'Jardim Bonfiglioli', 'jardim-bonfiglioli', 'V1-D-520490'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-1557228'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-520491'),
  (NULL::uuid, 'Jardim Búfalo', 'jardim-bufalo', 'V1-D-520492'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-520494'),
  (NULL::uuid, 'Jardim Campos Elísios', 'jardim-campos-elisios', 'V1-D-520495'),
  (NULL::uuid, 'Jardim Carlos Gomes', 'jardim-carlos-gomes', 'V1-D-520496'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-520497'),
  (NULL::uuid, 'Jardim Caxambu', 'jardim-caxambu', 'V1-D-520498'),
  (NULL::uuid, 'Jardim Caçula', 'jardim-cacula', 'V1-D-520493'),
  (NULL::uuid, 'Jardim Celeste', 'jardim-celeste', 'V1-D-520499'),
  (NULL::uuid, 'Jardim Cica', 'jardim-cica', 'V1-D-520500'),
  (NULL::uuid, 'Jardim Cidapel', 'jardim-cidapel', 'V1-D-520501'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-550321'),
  (NULL::uuid, 'Jardim Colônia', 'jardim-colonia', 'V1-D-520502'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-520503'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-520505'),
  (NULL::uuid, 'Jardim Danúbio', 'jardim-danubio', 'V1-D-520508'),
  (NULL::uuid, 'Jardim Dom Bosco', 'jardim-dom-bosco', 'V1-D-520515'),
  (NULL::uuid, 'Jardim Dona Donata', 'jardim-dona-donata', 'V1-D-520516'),
  (NULL::uuid, 'Jardim Dupre', 'jardim-dupre', 'V1-D-520517'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-534058'),
  (NULL::uuid, 'Jardim Ermida I', 'jardim-ermida-i', 'V1-D-520518'),
  (NULL::uuid, 'Jardim Ermida II', 'jardim-ermida-ii', 'V1-D-520519'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-520520'),
  (NULL::uuid, 'Jardim Estádio', 'jardim-estadio', 'V1-D-520521'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-520522'),
  (NULL::uuid, 'Jardim Fepasa', 'jardim-fepasa', 'V1-D-534082'),
  (NULL::uuid, 'Jardim Florestal', 'jardim-florestal', 'V1-D-520523'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-520524'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-520525'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-520526'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-492796'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-520529'),
  (NULL::uuid, 'Jardim Itatiaia', 'jardim-itatiaia', 'V1-D-556066'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-520528'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-520532'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-520533'),
  (NULL::uuid, 'Jardim Marabambaia II (Jardim Santa gertrudes)', 'jardim-marabambaia-ii-jardim-santa-gertrudes', 'V1-D-552353'),
  (NULL::uuid, 'Jardim Marajoara', 'jardim-marajoara', 'V1-D-534072'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-550324'),
  (NULL::uuid, 'Jardim Marco Leite', 'jardim-marco-leite', 'V1-D-520534'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-1557232'),
  (NULL::uuid, 'Jardim Martins', 'jardim-martins', 'V1-D-520535'),
  (NULL::uuid, 'Jardim Merci I', 'jardim-merci-i', 'V1-D-520536'),
  (NULL::uuid, 'Jardim Merci II', 'jardim-merci-ii', 'V1-D-535275'),
  (NULL::uuid, 'Jardim Messina', 'jardim-messina', 'V1-D-520537'),
  (NULL::uuid, 'Jardim Molinari', 'jardim-molinari', 'V1-D-520540'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-520541'),
  (NULL::uuid, 'Jardim Natália', 'jardim-natalia', 'V1-D-554485'),
  (NULL::uuid, 'Jardim Nogueira', 'jardim-nogueira', 'V1-D-534002'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-520543'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-520544'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-520546'),
  (NULL::uuid, 'Jardim Paulista I', 'jardim-paulista-i', 'V1-D-535276'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-520547'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-520548'),
  (NULL::uuid, 'Jardim Pitangueiras I', 'jardim-pitangueiras-i', 'V1-D-520549'),
  (NULL::uuid, 'Jardim Pitangueiras II', 'jardim-pitangueiras-ii', 'V1-D-535277'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-520550'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-520551'),
  (NULL::uuid, 'Jardim Quintas das Videiras', 'jardim-quintas-das-videiras', 'V1-D-520552'),
  (NULL::uuid, 'Jardim Rio Branco', 'jardim-rio-branco', 'V1-D-493155'),
  (NULL::uuid, 'Jardim Roma', 'jardim-roma', 'V1-D-520554'),
  (NULL::uuid, 'Jardim Rosaura', 'jardim-rosaura', 'V1-D-520555'),
  (NULL::uuid, 'Jardim Sagrado Coração de Jesus', 'jardim-sagrado-coracao-de-jesus', 'V1-D-520556'),
  (NULL::uuid, 'Jardim Sales', 'jardim-sales', 'V1-D-520557'),
  (NULL::uuid, 'Jardim Santa Adelaide', 'jardim-santa-adelaide', 'V1-D-520559'),
  (NULL::uuid, 'Jardim Santa Gertrudes', 'jardim-santa-gertrudes', 'V1-D-520560'),
  (NULL::uuid, 'Jardim Santa Júlia', 'jardim-santa-julia', 'V1-D-520561'),
  (NULL::uuid, 'Jardim Santa Lourdes', 'jardim-santa-lourdes', 'V1-D-520562'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-520563'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-554354'),
  (NULL::uuid, 'Jardim Santa Teresa', 'jardim-santa-teresa', 'V1-D-520564'),
  (NULL::uuid, 'Jardim Sarapiranga', 'jardim-sarapiranga', 'V1-D-549141'),
  (NULL::uuid, 'Jardim Scala', 'jardim-scala', 'V1-D-520573'),
  (NULL::uuid, 'Jardim Servilha', 'jardim-servilha', 'V1-D-520574'),
  (NULL::uuid, 'Jardim Shangai', 'jardim-shangai', 'V1-D-520575'),
  (NULL::uuid, 'Jardim Sorocabana', 'jardim-sorocabana', 'V1-D-534059'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-520565'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-520566'),
  (NULL::uuid, 'Jardim São Camilo Novo', 'jardim-sao-camilo-novo', 'V1-D-520567'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-520568'),
  (NULL::uuid, 'Jardim São Marcus', 'jardim-sao-marcus', 'V1-D-520569'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-520570'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-520571'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-520572'),
  (NULL::uuid, 'Jardim Tamoio', 'jardim-tamoio', 'V1-D-520576'),
  (NULL::uuid, 'Jardim Tannus', 'jardim-tannus', 'V1-D-520577'),
  (NULL::uuid, 'Jardim Tarantela', 'jardim-tarantela', 'V1-D-537839'),
  (NULL::uuid, 'Jardim Tarumã', 'jardim-taruma', 'V1-D-520578'),
  (NULL::uuid, 'Jardim Tereza Cristina', 'jardim-tereza-cristina', 'V1-D-520579'),
  (NULL::uuid, 'Jardim Tiradentes', 'jardim-tiradentes', 'V1-D-520580'),
  (NULL::uuid, 'Jardim Torres São José', 'jardim-torres-sao-jose', 'V1-D-520581'),
  (NULL::uuid, 'Jardim Trevo', 'jardim-trevo', 'V1-D-520582'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-556780'),
  (NULL::uuid, 'Jardim Vera Cruz', 'jardim-vera-cruz', 'V1-D-520583'),
  (NULL::uuid, 'Jardim da Fonte', 'jardim-da-fonte', 'V1-D-520506'),
  (NULL::uuid, 'Jardim da Serra', 'jardim-da-serra', 'V1-D-520507'),
  (NULL::uuid, 'Jardim das Carpas', 'jardim-das-carpas', 'V1-D-520509'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-520510'),
  (NULL::uuid, 'Jardim das Samambaias', 'jardim-das-samambaias', 'V1-D-520511'),
  (NULL::uuid, 'Jardim das Tulipas', 'jardim-das-tulipas', 'V1-D-520512'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-520513'),
  (NULL::uuid, 'Jardim do Lírio', 'jardim-do-lirio', 'V1-D-520514'),
  (NULL::uuid, 'Jardim Ângela', 'jardim-angela', 'V1-D-520484'),
  (NULL::uuid, 'Jundiaí Mirim', 'jundiai-mirim', 'V1-D-520584'),
  (NULL::uuid, 'Loteamento Bertaci', 'loteamento-bertaci', 'V1-D-537981'),
  (NULL::uuid, 'Loteamento Brisas do Lago', 'loteamento-brisas-do-lago', 'V1-D-1558122'),
  (NULL::uuid, 'Loteamento Capital Ville', 'loteamento-capital-ville', 'V1-D-534006'),
  (NULL::uuid, 'Loteamento Ermida', 'loteamento-ermida', 'V1-D-534011'),
  (NULL::uuid, 'Loteamento Pinheirinho', 'loteamento-pinheirinho', 'V1-D-534066'),
  (NULL::uuid, 'Loteamento Portal da Colina', 'loteamento-portal-da-colina', 'V1-D-534070'),
  (NULL::uuid, 'Loteamento Residencial Brisas da Mata', 'loteamento-residencial-brisas-da-mata', 'V1-D-1557256'),
  (NULL::uuid, 'Loteamento Residencial Quinta das Laranjeiras', 'loteamento-residencial-quinta-das-laranjeiras', 'V1-D-534000'),
  (NULL::uuid, 'Loteamento Vivenda Centenário', 'loteamento-vivenda-centenario', 'V1-D-555375'),
  (NULL::uuid, 'Malota', 'malota', 'V1-D-492795'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-499137'),
  (NULL::uuid, 'Medeiros', 'medeiros', 'V1-D-520587'),
  (NULL::uuid, 'Mirante da Colonia', 'mirante-da-colonia', 'V1-D-550045'),
  (NULL::uuid, 'Mirante de Jundiaí', 'mirante-de-jundiai', 'V1-D-534061'),
  (NULL::uuid, 'Morada das Vinhas', 'morada-das-vinhas', 'V1-D-520589'),
  (NULL::uuid, 'Nova Cidade Jardim', 'nova-cidade-jardim', 'V1-D-555997'),
  (NULL::uuid, 'Nova Odessa', 'nova-odessa', 'V1-D-1557222'),
  (NULL::uuid, 'Novo Horizonte', 'novo-horizonte', 'V1-D-553223'),
  (NULL::uuid, 'Núcleo Colonial Barão de Jundiaí', 'nucleo-colonial-barao-de-jundiai', 'V1-D-520591'),
  (NULL::uuid, 'Núcleo Residencial Dom Gabriel Paulino Bueno Couto', 'nucleo-residencial-dom-gabriel-paulino-bueno-couto', 'V1-D-520648'),
  (NULL::uuid, 'Parque Almerinda Pereira Chaves', 'parque-almerinda-pereira-chaves', 'V1-D-534012'),
  (NULL::uuid, 'Parque Brasília', 'parque-brasilia', 'V1-D-520593'),
  (NULL::uuid, 'Parque Carolina', 'parque-carolina', 'V1-D-534076'),
  (NULL::uuid, 'Parque Cecap', 'parque-cecap', 'V1-D-520594'),
  (NULL::uuid, 'Parque Centenário', 'parque-centenario', 'V1-D-520595'),
  (NULL::uuid, 'Parque Cidade Jardim', 'parque-cidade-jardim', 'V1-D-520596'),
  (NULL::uuid, 'Parque Cidade Jardim II', 'parque-cidade-jardim-ii', 'V1-D-533998'),
  (NULL::uuid, 'Parque Continental', 'parque-continental', 'V1-D-520597'),
  (NULL::uuid, 'Parque Espelho  D''Água', 'parque-espelho-dagua', 'V1-D-534069'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-1557230'),
  (NULL::uuid, 'Parque Industrial II (Fazenda Grande)', 'parque-industrial-ii-fazenda-grande', 'V1-D-550473'),
  (NULL::uuid, 'Parque Industrial III (Fazenda Grande)', 'parque-industrial-iii-fazenda-grande', 'V1-D-550474'),
  (NULL::uuid, 'Parque Morangaba', 'parque-morangaba', 'V1-D-534007'),
  (NULL::uuid, 'Parque Quinta da Boa Vista', 'parque-quinta-da-boa-vista', 'V1-D-520615'),
  (NULL::uuid, 'Parque Recanto do Parrilho', 'parque-recanto-do-parrilho', 'V1-D-520604'),
  (NULL::uuid, 'Parque Residencial Eloy Chaves', 'parque-residencial-eloy-chaves', 'V1-D-520605'),
  (NULL::uuid, 'Parque Residencial Jundiaí', 'parque-residencial-jundiai', 'V1-D-543611'),
  (NULL::uuid, 'Parque Residencial Jundiaí II', 'parque-residencial-jundiai-ii', 'V1-D-555998'),
  (NULL::uuid, 'Parque Residencial Nove de Julho', 'parque-residencial-nove-de-julho', 'V1-D-533993'),
  (NULL::uuid, 'Parque São Luiz', 'parque-sao-luiz', 'V1-D-520608'),
  (NULL::uuid, 'Parque União', 'parque-uniao', 'V1-D-520609'),
  (NULL::uuid, 'Parque da Colônia', 'parque-da-colonia', 'V1-D-550085'),
  (NULL::uuid, 'Parque da Fazenda II', 'parque-da-fazenda-ii', 'V1-D-537958'),
  (NULL::uuid, 'Parque da Represa', 'parque-da-represa', 'V1-D-520598'),
  (NULL::uuid, 'Parque do Colégio', 'parque-do-colegio', 'V1-D-520599'),
  (NULL::uuid, 'Parque dos Ingás', 'parque-dos-ingas', 'V1-D-551679'),
  (NULL::uuid, 'Ponte Alta', 'ponte-alta', 'V1-D-1557223'),
  (NULL::uuid, 'Ponte de Campinas', 'ponte-de-campinas', 'V1-D-520612'),
  (NULL::uuid, 'Ponte de São João', 'ponte-de-sao-joao', 'V1-D-520613'),
  (NULL::uuid, 'Portal do Medeiros', 'portal-do-medeiros', 'V1-D-543610'),
  (NULL::uuid, 'Portal do Paraíso I', 'portal-do-paraiso-i', 'V1-D-520603'),
  (NULL::uuid, 'Portal do Paraíso II', 'portal-do-paraiso-ii', 'V1-D-534060'),
  (NULL::uuid, 'Portal do Sol', 'portal-do-sol', 'V1-D-534071'),
  (NULL::uuid, 'Poste', 'poste', 'V1-D-520614'),
  (NULL::uuid, 'Pracatú', 'pracatu', 'V1-D-1557227'),
  (NULL::uuid, 'Quartier Les Residences', 'quartier-les-residences', 'V1-D-534085'),
  (NULL::uuid, 'Quinta da Malota II', 'quinta-da-malota-ii', 'V1-D-493246'),
  (NULL::uuid, 'Quinta das Paineiras', 'quinta-das-paineiras', 'V1-D-493247'),
  (NULL::uuid, 'Recanto Quarto Centenário', 'recanto-quarto-centenario', 'V1-D-520616'),
  (NULL::uuid, 'Recanto da Prata', 'recanto-da-prata', 'V1-D-537836'),
  (NULL::uuid, 'Reserva da Serra', 'reserva-da-serra', 'V1-D-493249'),
  (NULL::uuid, 'Residencial Canto das Aves II', 'residencial-canto-das-aves-ii', 'V1-D-549270'),
  (NULL::uuid, 'Residencial Pellizzari', 'residencial-pellizzari', 'V1-D-551053'),
  (NULL::uuid, 'Residencial Santa Giovana', 'residencial-santa-giovana', 'V1-D-555995'),
  (NULL::uuid, 'Residencial São Domingos', 'residencial-sao-domingos', 'V1-D-534078'),
  (NULL::uuid, 'Residencial Terra da Uva', 'residencial-terra-da-uva', 'V1-D-520617'),
  (NULL::uuid, 'Residencial Terras de Jundiaí', 'residencial-terras-de-jundiai', 'V1-D-1559418'),
  (NULL::uuid, 'Retiro', 'retiro', 'V1-D-520618'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-490952'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-520455'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-537837'),
  (NULL::uuid, 'Río das Pedras', 'rio-das-pedras', 'V1-D-1557225'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-534004'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-520620'),
  (NULL::uuid, 'Serra do Japi', 'serra-do-japi', 'V1-D-1557226'),
  (NULL::uuid, 'São José da Pedra Santa', 'sao-jose-da-pedra-santa', 'V1-D-1557224'),
  (NULL::uuid, 'Terras de Santa Cruz', 'terras-de-santa-cruz', 'V1-D-550442'),
  (NULL::uuid, 'Terras de São Carlos', 'terras-de-sao-carlos', 'V1-D-534081'),
  (NULL::uuid, 'Tijuco Preto', 'tijuco-preto', 'V1-D-535911'),
  (NULL::uuid, 'Toca', 'toca', 'V1-D-490989'),
  (NULL::uuid, 'Traviú', 'traviu', 'V1-D-520622'),
  (NULL::uuid, 'Uirapuru', 'uirapuru', 'V1-D-535281'),
  (NULL::uuid, 'Vale Azul', 'vale-azul', 'V1-D-534086'),
  (NULL::uuid, 'Vale Azul II', 'vale-azul-ii', 'V1-D-534083'),
  (NULL::uuid, 'Vale dos Cebrantes', 'vale-dos-cebrantes', 'V1-D-534057'),
  (NULL::uuid, 'Varjão', 'varjao', 'V1-D-535916'),
  (NULL::uuid, 'Vila Agostinho Zambom', 'vila-agostinho-zambom', 'V1-D-520626'),
  (NULL::uuid, 'Vila Agrícola', 'vila-agricola', 'V1-D-520627'),
  (NULL::uuid, 'Vila Aielo', 'vila-aielo', 'V1-D-520628'),
  (NULL::uuid, 'Vila Alati', 'vila-alati', 'V1-D-534003'),
  (NULL::uuid, 'Vila Alvorada', 'vila-alvorada', 'V1-D-520630'),
  (NULL::uuid, 'Vila Ana', 'vila-ana', 'V1-D-520631'),
  (NULL::uuid, 'Vila Anchieta', 'vila-anchieta', 'V1-D-543609'),
  (NULL::uuid, 'Vila Angélica', 'vila-angelica', 'V1-D-520632'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-520633'),
  (NULL::uuid, 'Vila Arens', 'vila-arens', 'V1-D-1557231'),
  (NULL::uuid, 'Vila Arens I', 'vila-arens-i', 'V1-D-520634'),
  (NULL::uuid, 'Vila Arens II', 'vila-arens-ii', 'V1-D-535278'),
  (NULL::uuid, 'Vila Argos Nova', 'vila-argos-nova', 'V1-D-520635'),
  (NULL::uuid, 'Vila Argos Velha', 'vila-argos-velha', 'V1-D-520636'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-520637'),
  (NULL::uuid, 'Vila Bela I', 'vila-bela-i', 'V1-D-520638'),
  (NULL::uuid, 'Vila Bela II', 'vila-bela-ii', 'V1-D-520639'),
  (NULL::uuid, 'Vila Bernardes', 'vila-bernardes', 'V1-D-520640'),
  (NULL::uuid, 'Vila Boaventura', 'vila-boaventura', 'V1-D-520641'),
  (NULL::uuid, 'Vila Cacilda', 'vila-cacilda', 'V1-D-520642'),
  (NULL::uuid, 'Vila Campos Sales', 'vila-campos-sales', 'V1-D-520643'),
  (NULL::uuid, 'Vila Caodáglio', 'vila-caodaglio', 'V1-D-520644'),
  (NULL::uuid, 'Vila Cidadania', 'vila-cidadania', 'V1-D-534073'),
  (NULL::uuid, 'Vila Comercial', 'vila-comercial', 'V1-D-520645'),
  (NULL::uuid, 'Vila Cristo Redentor', 'vila-cristo-redentor', 'V1-D-520646'),
  (NULL::uuid, 'Vila Cunha', 'vila-cunha', 'V1-D-520647'),
  (NULL::uuid, 'Vila Della Piazza', 'vila-della-piazza', 'V1-D-520732'),
  (NULL::uuid, 'Vila Didi', 'vila-didi', 'V1-D-520651'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-520653'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-520654'),
  (NULL::uuid, 'Vila Francisco Eber', 'vila-francisco-eber', 'V1-D-520655'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-520657'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-520658'),
  (NULL::uuid, 'Vila Gotardo', 'vila-gotardo', 'V1-D-520659'),
  (NULL::uuid, 'Vila Graff', 'vila-graff', 'V1-D-520660'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-520661'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-520662'),
  (NULL::uuid, 'Vila Helena', 'vila-helena', 'V1-D-520663'),
  (NULL::uuid, 'Vila Hortolândia', 'vila-hortolandia', 'V1-D-520664'),
  (NULL::uuid, 'Vila Inhamupe', 'vila-inhamupe', 'V1-D-520665'),
  (NULL::uuid, 'Vila Isabel Eber', 'vila-isabel-eber', 'V1-D-520667'),
  (NULL::uuid, 'Vila Japi I', 'vila-japi-i', 'V1-D-520669'),
  (NULL::uuid, 'Vila Japi II', 'vila-japi-ii', 'V1-D-535279'),
  (NULL::uuid, 'Vila Joana', 'vila-joana', 'V1-D-520670'),
  (NULL::uuid, 'Vila Joaquina', 'vila-joaquina', 'V1-D-520671'),
  (NULL::uuid, 'Vila Josefina', 'vila-josefina', 'V1-D-520672'),
  (NULL::uuid, 'Vila Jundiainópolis', 'vila-jundiainopolis', 'V1-D-520673'),
  (NULL::uuid, 'Vila Lacerda', 'vila-lacerda', 'V1-D-520674'),
  (NULL::uuid, 'Vila Liberdade', 'vila-liberdade', 'V1-D-520675'),
  (NULL::uuid, 'Vila Loureiro', 'vila-loureiro', 'V1-D-520676'),
  (NULL::uuid, 'Vila Loyola', 'vila-loyola', 'V1-D-520677'),
  (NULL::uuid, 'Vila M Genoveva', 'vila-m-genoveva', 'V1-D-520678'),
  (NULL::uuid, 'Vila Mafalda', 'vila-mafalda', 'V1-D-520679'),
  (NULL::uuid, 'Vila Manfredi', 'vila-manfredi', 'V1-D-520680'),
  (NULL::uuid, 'Vila Margarida', 'vila-margarida', 'V1-D-520681'),
  (NULL::uuid, 'Vila Maria Luiza', 'vila-maria-luiza', 'V1-D-520682'),
  (NULL::uuid, 'Vila Maringá', 'vila-maringa', 'V1-D-520683'),
  (NULL::uuid, 'Vila Marlene', 'vila-marlene', 'V1-D-520684'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-520685'),
  (NULL::uuid, 'Vila Moraes', 'vila-moraes', 'V1-D-520686'),
  (NULL::uuid, 'Vila Moutran', 'vila-moutran', 'V1-D-520687'),
  (NULL::uuid, 'Vila Municipal', 'vila-municipal', 'V1-D-520689'),
  (NULL::uuid, 'Vila Nambi', 'vila-nambi', 'V1-D-520691'),
  (NULL::uuid, 'Vila Nova Esperia', 'vila-nova-esperia', 'V1-D-520692'),
  (NULL::uuid, 'Vila Nova Jundiainópolis', 'vila-nova-jundiainopolis', 'V1-D-520694'),
  (NULL::uuid, 'Vila Nova Jundiaí', 'vila-nova-jundiai', 'V1-D-520693'),
  (NULL::uuid, 'Vila Nova Maringá', 'vila-nova-maringa', 'V1-D-554424'),
  (NULL::uuid, 'Vila Nova Medeiros', 'vila-nova-medeiros', 'V1-D-520695'),
  (NULL::uuid, 'Vila Nova República', 'vila-nova-republica', 'V1-D-534074'),
  (NULL::uuid, 'Vila Padre Nóbrega', 'vila-padre-nobrega', 'V1-D-520696'),
  (NULL::uuid, 'Vila Palma', 'vila-palma', 'V1-D-549271'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-520697'),
  (NULL::uuid, 'Vila Pirapora', 'vila-pirapora', 'V1-D-520698'),
  (NULL::uuid, 'Vila Pires', 'vila-pires', 'V1-D-520699'),
  (NULL::uuid, 'Vila Ponte de Campinas', 'vila-ponte-de-campinas', 'V1-D-520700'),
  (NULL::uuid, 'Vila Princesa Isabel', 'vila-princesa-isabel', 'V1-D-520701'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-520702'),
  (NULL::uuid, 'Vila Rafael de Oliveira', 'vila-rafael-de-oliveira', 'V1-D-520703'),
  (NULL::uuid, 'Vila Rami', 'vila-rami', 'V1-D-520704'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-520705'),
  (NULL::uuid, 'Vila Rio Branco', 'vila-rio-branco', 'V1-D-520706'),
  (NULL::uuid, 'Vila Rossi', 'vila-rossi', 'V1-D-520707'),
  (NULL::uuid, 'Vila Ruy Barbosa', 'vila-ruy-barbosa', 'V1-D-520708'),
  (NULL::uuid, 'Vila Salermo', 'vila-salermo', 'V1-D-520709'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-520710'),
  (NULL::uuid, 'Vila Santa Marina', 'vila-santa-marina', 'V1-D-520711'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-520712'),
  (NULL::uuid, 'Vila Santana I', 'vila-santana-i', 'V1-D-520713'),
  (NULL::uuid, 'Vila Santana II', 'vila-santana-ii', 'V1-D-535280'),
  (NULL::uuid, 'Vila Savieto', 'vila-savieto', 'V1-D-520721'),
  (NULL::uuid, 'Vila São Bento', 'vila-sao-bento', 'V1-D-520715'),
  (NULL::uuid, 'Vila São João Batista', 'vila-sao-joao-batista', 'V1-D-520716'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-520718'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-520720'),
  (NULL::uuid, 'Vila Torres Neves', 'vila-torres-neves', 'V1-D-520726'),
  (NULL::uuid, 'Vila Vianelo', 'vila-vianelo', 'V1-D-520728'),
  (NULL::uuid, 'Vila Vioto', 'vila-vioto', 'V1-D-520730'),
  (NULL::uuid, 'Vila Virgínia', 'vila-virginia', 'V1-D-520731'),
  (NULL::uuid, 'Vila das Hortências', 'vila-das-hortencias', 'V1-D-520649'),
  (NULL::uuid, 'Vila de Vecchi', 'vila-de-vecchi', 'V1-D-520727'),
  (NULL::uuid, 'Vila de Vito', 'vila-de-vito', 'V1-D-520650'),
  (NULL::uuid, 'Vivenda', 'vivenda', 'V1-D-537833'),
  (NULL::uuid, 'Água Doce', 'agua-doce', 'V1-D-543612'),
  (NULL::uuid, 'Água das Flores', 'agua-das-flores', 'V1-D-520435')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3525904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Junqueirópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Junqueirópolis', 'SP', 'junqueiropolis', 'V1-C-109298', 3526001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535685'),
  (NULL::uuid, 'Duas Barras', 'duas-barras', 'V1-D-537649')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Juquiá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Juquiá', 'SP', 'juquia', 'V1-C-109299', 3526100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531703'),
  (NULL::uuid, 'Ribeirão das Onças', 'ribeirao-das-oncas', 'V1-D-491031')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Juquitiba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Juquitiba', 'SP', 'juquitiba', 'V1-C-109301', 3526209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos Justos', 'bairro-dos-justos', 'V1-D-1559731'),
  (NULL::uuid, 'Barnabés', 'barnabes', 'V1-D-531705'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530769'),
  (NULL::uuid, 'Da Barra Mansa', 'da-barra-mansa', 'V1-D-1559769'),
  (NULL::uuid, 'Da Jacubá', 'da-jacuba', 'V1-D-1559759'),
  (NULL::uuid, 'Das Palmeiras', 'das-palmeiras', 'V1-D-1559757'),
  (NULL::uuid, 'Dos Britos', 'dos-britos', 'V1-D-1559761'),
  (NULL::uuid, 'Dos Ritas', 'dos-ritas', 'V1-D-1559765'),
  (NULL::uuid, 'Guapeva', 'guapeva', 'V1-D-1559755'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-1559753'),
  (NULL::uuid, 'Juquiá', 'juquia', 'V1-D-1559763'),
  (NULL::uuid, 'Marrecas', 'marrecas', 'V1-D-493105'),
  (NULL::uuid, 'Palestina', 'palestina', 'V1-D-1559767'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-531704'),
  (NULL::uuid, 'Ribeirão Grande', 'ribeirao-grande', 'V1-D-493104'),
  (NULL::uuid, 'Verde Jardim Shangrilá', 'verde-jardim-shangrila', 'V1-D-491971')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lagoinha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lagoinha', 'SP', 'lagoinha', 'V1-C-109309', 3526308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535542')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Laranjal Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Laranjal Paulista', 'SP', 'laranjal-paulista', 'V1-C-109310', 3526407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bicame', 'bicame', 'V1-D-491868'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535836')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lavínia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lavínia', 'SP', 'lavinia', 'V1-C-109313', 3526506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535830')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lavrinhas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lavrinhas', 'SP', 'lavrinhas', 'V1-C-109314', 3526605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535543'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-549119')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Leme/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Leme', 'SP', 'leme', 'V1-C-109315', 3526704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-520734'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520736'),
  (NULL::uuid, 'Chácara Saúde', 'chacara-saude', 'V1-D-520737'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-520738'),
  (NULL::uuid, 'Conjunto Habitacional Ferdinando Marchi', 'conjunto-habitacional-ferdinando-marchi', 'V1-D-520739'),
  (NULL::uuid, 'Conjunto Habitacional Francisco Coelho', 'conjunto-habitacional-francisco-coelho', 'V1-D-530156'),
  (NULL::uuid, 'Conjunto Habitacional Victório Bonfanti', 'conjunto-habitacional-victorio-bonfanti', 'V1-D-534995'),
  (NULL::uuid, 'Desmembramento Davi Comi', 'desmembramento-davi-comi', 'V1-D-520741'),
  (NULL::uuid, 'Desmembramento Vila Nova', 'desmembramento-vila-nova', 'V1-D-520742'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-530152'),
  (NULL::uuid, 'Estrada Municipal Caju', 'estrada-municipal-caju', 'V1-D-520744'),
  (NULL::uuid, 'Estrada Particular Ibicatu', 'estrada-particular-ibicatu', 'V1-D-520746'),
  (NULL::uuid, 'Fazenda Capitólio', 'fazenda-capitolio', 'V1-D-520747'),
  (NULL::uuid, 'Fazenda Palmeiras', 'fazenda-palmeiras', 'V1-D-520748'),
  (NULL::uuid, 'Fazenda Santo Antônio', 'fazenda-santo-antonio', 'V1-D-520749'),
  (NULL::uuid, 'Jardim Adelina', 'jardim-adelina', 'V1-D-520752'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-530159'),
  (NULL::uuid, 'Jardim Alto da Glória', 'jardim-alto-da-gloria', 'V1-D-530160'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520753'),
  (NULL::uuid, 'Jardim Amália', 'jardim-amalia', 'V1-D-520754'),
  (NULL::uuid, 'Jardim Ana Lúcia', 'jardim-ana-lucia', 'V1-D-530161'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-530138'),
  (NULL::uuid, 'Jardim Anteghini', 'jardim-anteghini', 'V1-D-550172'),
  (NULL::uuid, 'Jardim Ariana', 'jardim-ariana', 'V1-D-520755'),
  (NULL::uuid, 'Jardim Bonsucesso', 'jardim-bonsucesso', 'V1-D-520757'),
  (NULL::uuid, 'Jardim Capitólio', 'jardim-capitolio', 'V1-D-520758'),
  (NULL::uuid, 'Jardim Casarão', 'jardim-casarao', 'V1-D-548670'),
  (NULL::uuid, 'Jardim Clube do Bosque', 'jardim-clube-do-bosque', 'V1-D-530157'),
  (NULL::uuid, 'Jardim Coloninha Cláudia', 'jardim-coloninha-claudia', 'V1-D-520759'),
  (NULL::uuid, 'Jardim Dibi', 'jardim-dibi', 'V1-D-548823'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-533278'),
  (NULL::uuid, 'Jardim Eloísa', 'jardim-eloisa', 'V1-D-520761'),
  (NULL::uuid, 'Jardim Eroísi', 'jardim-eroisi', 'V1-D-520762'),
  (NULL::uuid, 'Jardim Governador', 'jardim-governador', 'V1-D-520763'),
  (NULL::uuid, 'Jardim Graminha', 'jardim-graminha', 'V1-D-555817'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-530165'),
  (NULL::uuid, 'Jardim Imperial II', 'jardim-imperial-ii', 'V1-D-550327'),
  (NULL::uuid, 'Jardim Isabel Cristina', 'jardim-isabel-cristina', 'V1-D-520764'),
  (NULL::uuid, 'Jardim Jequitibá', 'jardim-jequitiba', 'V1-D-533279'),
  (NULL::uuid, 'Jardim Juana', 'jardim-juana', 'V1-D-520765'),
  (NULL::uuid, 'Jardim Letícia', 'jardim-leticia', 'V1-D-530158'),
  (NULL::uuid, 'Jardim Lívia', 'jardim-livia', 'V1-D-520766'),
  (NULL::uuid, 'Jardim Nova Era', 'jardim-nova-era', 'V1-D-520767'),
  (NULL::uuid, 'Jardim Nova Granada', 'jardim-nova-granada', 'V1-D-520768'),
  (NULL::uuid, 'Jardim Nova Leme', 'jardim-nova-leme', 'V1-D-520769'),
  (NULL::uuid, 'Jardim Nova Santa Rita', 'jardim-nova-santa-rita', 'V1-D-520770'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-520771'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-520772'),
  (NULL::uuid, 'Jardim Portal do Bosque', 'jardim-portal-do-bosque', 'V1-D-550329'),
  (NULL::uuid, 'Jardim Presidente', 'jardim-presidente', 'V1-D-520773'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-520774'),
  (NULL::uuid, 'Jardim Primavera - Gover', 'jardim-primavera-gover', 'V1-D-520775'),
  (NULL::uuid, 'Jardim Renascença', 'jardim-renascenca', 'V1-D-530141'),
  (NULL::uuid, 'Jardim Residencial Altos da Santa Rita', 'jardim-residencial-altos-da-santa-rita', 'V1-D-555813'),
  (NULL::uuid, 'Jardim Residencial Crishmara', 'jardim-residencial-crishmara', 'V1-D-550328'),
  (NULL::uuid, 'Jardim Residencial Pavani', 'jardim-residencial-pavani', 'V1-D-533280'),
  (NULL::uuid, 'Jardim Residencial Quáglia', 'jardim-residencial-quaglia', 'V1-D-530164'),
  (NULL::uuid, 'Jardim Residencial Santa Maria', 'jardim-residencial-santa-maria', 'V1-D-520751'),
  (NULL::uuid, 'Jardim Residencial Saulo', 'jardim-residencial-saulo', 'V1-D-520776'),
  (NULL::uuid, 'Jardim Santa Inês', 'jardim-santa-ines', 'V1-D-520777'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-533284'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-520779'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-520780'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-520781'),
  (NULL::uuid, 'Jardim Serelepe', 'jardim-serelepe', 'V1-D-548871'),
  (NULL::uuid, 'Jardim Silvana', 'jardim-silvana', 'V1-D-550330'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-520782'),
  (NULL::uuid, 'Jardim São Joaquim', 'jardim-sao-joaquim', 'V1-D-533287'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-520784'),
  (NULL::uuid, 'Jardim Travagin', 'jardim-travagin', 'V1-D-530155'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-551814'),
  (NULL::uuid, 'Jardim Vanessa', 'jardim-vanessa', 'V1-D-520786'),
  (NULL::uuid, 'Jardim Vila Rica', 'jardim-vila-rica', 'V1-D-551809'),
  (NULL::uuid, 'Jardim Vila Verde', 'jardim-vila-verde', 'V1-D-520787'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-520788'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-520760'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-530153'),
  (NULL::uuid, 'Loteamento Grossklauss', 'loteamento-grossklauss', 'V1-D-520789'),
  (NULL::uuid, 'Loteamento Tufanin', 'loteamento-tufanin', 'V1-D-520790'),
  (NULL::uuid, 'Morada Sol', 'morada-sol', 'V1-D-520791'),
  (NULL::uuid, 'Parque Residencial Itamaraty', 'parque-residencial-itamaraty', 'V1-D-520792'),
  (NULL::uuid, 'Parque São Manoel', 'parque-sao-manoel', 'V1-D-520793'),
  (NULL::uuid, 'Pólo Industrial Paulo Kinock II', 'polo-industrial-paulo-kinock-ii', 'V1-D-555221'),
  (NULL::uuid, 'Quinta do Vale Verde', 'quinta-do-vale-verde', 'V1-D-520794'),
  (NULL::uuid, 'Recanto da Colina', 'recanto-da-colina', 'V1-D-520795'),
  (NULL::uuid, 'Recanto do Sol', 'recanto-do-sol', 'V1-D-520796'),
  (NULL::uuid, 'Residencial Rocco Lenci', 'residencial-rocco-lenci', 'V1-D-548472'),
  (NULL::uuid, 'Retiro Velho', 'retiro-velho', 'V1-D-520797'),
  (NULL::uuid, 'Serelepe', 'serelepe', 'V1-D-533276'),
  (NULL::uuid, 'Taquari', 'taquari', 'V1-D-553744'),
  (NULL::uuid, 'Taquari Ponte', 'taquari-ponte', 'V1-D-520783'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-552766'),
  (NULL::uuid, 'Vila Bancária', 'vila-bancaria', 'V1-D-520799'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-520800'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-520802'),
  (NULL::uuid, 'Vila Hilsdorf', 'vila-hilsdorf', 'V1-D-520803'),
  (NULL::uuid, 'Vila Joest', 'vila-joest', 'V1-D-520804'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-520805'),
  (NULL::uuid, 'Vila Rauter', 'vila-rauter', 'V1-D-520806'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-520807'),
  (NULL::uuid, 'Vila Santucci', 'vila-santucci', 'V1-D-520809'),
  (NULL::uuid, 'Vila Sumaré', 'vila-sumare', 'V1-D-520812'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-520811'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-520810'),
  (NULL::uuid, 'Vila Terezinha', 'vila-terezinha', 'V1-D-520813'),
  (NULL::uuid, 'Vila Zarif', 'vila-zarif', 'V1-D-520815')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lençóis Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lençóis Paulista', 'SP', 'lencois-paulista', 'V1-C-109316', 3526803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520816'),
  (NULL::uuid, 'Chácaras Santo Antônio', 'chacaras-santo-antonio', 'V1-D-520819'),
  (NULL::uuid, 'Conjunto Habitacional Corvo Branco', 'conjunto-habitacional-corvo-branco', 'V1-D-520820'),
  (NULL::uuid, 'Conjunto Habitacional Lençóis Paulista', 'conjunto-habitacional-lencois-paulista', 'V1-D-520821'),
  (NULL::uuid, 'Conjunto Habitacional Lençóis Paulista D', 'conjunto-habitacional-lencois-paulista-d', 'V1-D-554551'),
  (NULL::uuid, 'Conjunto Habitacional Maestro Júlio Ferrari', 'conjunto-habitacional-maestro-julio-ferrari', 'V1-D-520822'),
  (NULL::uuid, 'Conjunto Habitacional Paraíso', 'conjunto-habitacional-paraiso', 'V1-D-520823'),
  (NULL::uuid, 'Conjunto Sílvio Campanholi', 'conjunto-silvio-campanholi', 'V1-D-520824'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-535207'),
  (NULL::uuid, 'Distrito Industrial II Luiz Trecenti', 'distrito-industrial-ii-luiz-trecenti', 'V1-D-520825'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520829'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-520830'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-520834'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-554548'),
  (NULL::uuid, 'Jardim Grajaú', 'jardim-grajau', 'V1-D-554547'),
  (NULL::uuid, 'Jardim Granville', 'jardim-granville', 'V1-D-520838'),
  (NULL::uuid, 'Jardim Humaitá', 'jardim-humaita', 'V1-D-520839'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-520840'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-520841'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-520842'),
  (NULL::uuid, 'Jardim João Paccola', 'jardim-joao-paccola', 'V1-D-535208'),
  (NULL::uuid, 'Jardim Lago da Prata', 'jardim-lago-da-prata', 'V1-D-520843'),
  (NULL::uuid, 'Jardim Maria Luiza II', 'jardim-maria-luiza-ii', 'V1-D-554544'),
  (NULL::uuid, 'Jardim Maria Luiza III', 'jardim-maria-luiza-iii', 'V1-D-554557'),
  (NULL::uuid, 'Jardim Maria Luiza IV', 'jardim-maria-luiza-iv', 'V1-D-554546'),
  (NULL::uuid, 'Jardim Maria Luíza I', 'jardim-maria-luiza-i', 'V1-D-550086'),
  (NULL::uuid, 'Jardim Monte Azul', 'jardim-monte-azul', 'V1-D-520844'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-520845'),
  (NULL::uuid, 'Jardim Nelli', 'jardim-nelli', 'V1-D-554553'),
  (NULL::uuid, 'Jardim Nova Lençóis', 'jardim-nova-lencois', 'V1-D-520846'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-520847'),
  (NULL::uuid, 'Jardim Príncipe', 'jardim-principe', 'V1-D-520848'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-554552'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-550087'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-520849'),
  (NULL::uuid, 'Jardim Ubirama', 'jardim-ubirama', 'V1-D-520850'),
  (NULL::uuid, 'Jardim Village', 'jardim-village', 'V1-D-520852'),
  (NULL::uuid, 'Jardim da Prata', 'jardim-da-prata', 'V1-D-520835'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-520836'),
  (NULL::uuid, 'Jardim do Caju I', 'jardim-do-caju-i', 'V1-D-520837'),
  (NULL::uuid, 'Jardim do Caju II', 'jardim-do-caju-ii', 'V1-D-531710'),
  (NULL::uuid, 'Núcleo Habitacional Bela Vista I', 'nucleo-habitacional-bela-vista-i', 'V1-D-520858'),
  (NULL::uuid, 'Núcleo Habitacional Bela Vista II', 'nucleo-habitacional-bela-vista-ii', 'V1-D-520859'),
  (NULL::uuid, 'Núcleo Habitacional João Zillo', 'nucleo-habitacional-joao-zillo', 'V1-D-520860'),
  (NULL::uuid, 'Núcleo Habitacional Luis Zillo', 'nucleo-habitacional-luis-zillo', 'V1-D-520861'),
  (NULL::uuid, 'Parque Antártica', 'parque-antartica', 'V1-D-520862'),
  (NULL::uuid, 'Parque Residencial Elizabeth', 'parque-residencial-elizabeth', 'V1-D-520863'),
  (NULL::uuid, 'Parque Residencial Rondon', 'parque-residencial-rondon', 'V1-D-520866'),
  (NULL::uuid, 'Parque Residencial São José', 'parque-residencial-sao-jose', 'V1-D-520867'),
  (NULL::uuid, 'Residencial Açaí I', 'residencial-acai-i', 'V1-D-531708'),
  (NULL::uuid, 'Residencial Açaí II', 'residencial-acai-ii', 'V1-D-531709'),
  (NULL::uuid, 'Residencial Santa Terezinha I', 'residencial-santa-terezinha-i', 'V1-D-554549'),
  (NULL::uuid, 'Residencial Santa Terezinha II', 'residencial-santa-terezinha-ii', 'V1-D-554550'),
  (NULL::uuid, 'Sítio Recreio São Judas Thadeu', 'sitio-recreio-sao-judas-thadeu', 'V1-D-520870'),
  (NULL::uuid, 'Vila Antonieta I', 'vila-antonieta-i', 'V1-D-520871'),
  (NULL::uuid, 'Vila Antonieta II', 'vila-antonieta-ii', 'V1-D-520872'),
  (NULL::uuid, 'Vila Baccili', 'vila-baccili', 'V1-D-520873'),
  (NULL::uuid, 'Vila Cachoeirinha', 'vila-cachoeirinha', 'V1-D-520874'),
  (NULL::uuid, 'Vila Contente', 'vila-contente', 'V1-D-520875'),
  (NULL::uuid, 'Vila Irerê', 'vila-irere', 'V1-D-520877'),
  (NULL::uuid, 'Vila Maestra Amélia', 'vila-maestra-amelia', 'V1-D-520878'),
  (NULL::uuid, 'Vila Mamedina', 'vila-mamedina', 'V1-D-520879'),
  (NULL::uuid, 'Vila Marimbondo', 'vila-marimbondo', 'V1-D-520881'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-520882'),
  (NULL::uuid, 'Vila Nova Irerê', 'vila-nova-irere', 'V1-D-520883'),
  (NULL::uuid, 'Vila Paccola', 'vila-paccola', 'V1-D-520884'),
  (NULL::uuid, 'Vila Repke', 'vila-repke', 'V1-D-520885'),
  (NULL::uuid, 'Vila Santa Cecília', 'vila-santa-cecilia', 'V1-D-520886'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-520888'),
  (NULL::uuid, 'Vila Virgílio Capoani', 'vila-virgilio-capoani', 'V1-D-520889'),
  (NULL::uuid, 'Vila Éden', 'vila-eden', 'V1-D-520876'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494849')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Limeira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Limeira', 'SP', 'limeira', 'V1-C-109317', 3526902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'ANAVEC', 'anavec', 'V1-D-521026'),
  (NULL::uuid, 'Bairro Pinhal', 'bairro-pinhal', 'V1-D-556294'),
  (NULL::uuid, 'Bairro São Francisco', 'bairro-sao-francisco', 'V1-D-553559'),
  (NULL::uuid, 'Bairro da Geada', 'bairro-da-geada', 'V1-D-551693'),
  (NULL::uuid, 'Bairro dos Lopes', 'bairro-dos-lopes', 'V1-D-552663'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-520890'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-495435'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-520891'),
  (NULL::uuid, 'Chácara Antonieta', 'chacara-antonieta', 'V1-D-520892'),
  (NULL::uuid, 'Chácara Boa Vista da Graminha', 'chacara-boa-vista-da-graminha', 'V1-D-520894'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-520898'),
  (NULL::uuid, 'Conjunto Residencial Victor D''Andrea', 'conjunto-residencial-victor-dandrea', 'V1-D-520901'),
  (NULL::uuid, 'Distrito Industrial Prefeito Sebastião Fumagalli', 'distrito-industrial-prefeito-sebastiao-fumagalli', 'V1-D-553332'),
  (NULL::uuid, 'Distrito São Lucas II', 'distrito-sao-lucas-ii', 'V1-D-554380'),
  (NULL::uuid, 'Dos Frades', 'dos-frades', 'V1-D-490797'),
  (NULL::uuid, 'Doutor João Batista Levy', 'doutor-joao-batista-levy', 'V1-D-553745'),
  (NULL::uuid, 'Gleba Beatriz', 'gleba-beatriz', 'V1-D-520906'),
  (NULL::uuid, 'Jardim Adélia Cavicchia Grotta', 'jardim-adelia-cavicchia-grotta', 'V1-D-520908'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-520910'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-520912'),
  (NULL::uuid, 'Jardim Aquárius', 'jardim-aquarius', 'V1-D-520913'),
  (NULL::uuid, 'Jardim Arruda', 'jardim-arruda', 'V1-D-520914'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-520916'),
  (NULL::uuid, 'Jardim Bartolomeu Grotta', 'jardim-bartolomeu-grotta', 'V1-D-520919'),
  (NULL::uuid, 'Jardim Barão de Limeira', 'jardim-barao-de-limeira', 'V1-D-520917'),
  (NULL::uuid, 'Jardim Barão de Souza Queiroz', 'jardim-barao-de-souza-queiroz', 'V1-D-520918'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-520920'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-520921'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-520922'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-520923'),
  (NULL::uuid, 'Jardim Caieira', 'jardim-caieira', 'V1-D-520924'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-532358'),
  (NULL::uuid, 'Jardim Campo Novo', 'jardim-campo-novo', 'V1-D-495434'),
  (NULL::uuid, 'Jardim Campo Verde I', 'jardim-campo-verde-i', 'V1-D-554765'),
  (NULL::uuid, 'Jardim Canaã', 'jardim-canaa', 'V1-D-540308'),
  (NULL::uuid, 'Jardim Cavinato', 'jardim-cavinato', 'V1-D-520925'),
  (NULL::uuid, 'Jardim Celina', 'jardim-celina', 'V1-D-520926'),
  (NULL::uuid, 'Jardim Chácaras Novo México', 'jardim-chacaras-novo-mexico', 'V1-D-490590'),
  (NULL::uuid, 'Jardim Chácaras de Recreio Santa Helena', 'jardim-chacaras-de-recreio-santa-helena', 'V1-D-550218'),
  (NULL::uuid, 'Jardim Colina Verde', 'jardim-colina-verde', 'V1-D-520928'),
  (NULL::uuid, 'Jardim Colinas de São João', 'jardim-colinas-de-sao-joao', 'V1-D-520929'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-520931'),
  (NULL::uuid, 'Jardim Consoli', 'jardim-consoli', 'V1-D-520932'),
  (NULL::uuid, 'Jardim Desmembramento Fiorino Torrezan', 'jardim-desmembramento-fiorino-torrezan', 'V1-D-520934'),
  (NULL::uuid, 'Jardim Doutor João Batista Levy', 'jardim-doutor-joao-batista-levy', 'V1-D-520936'),
  (NULL::uuid, 'Jardim Elite', 'jardim-elite', 'V1-D-520938'),
  (NULL::uuid, 'Jardim Ernesto Kuhl', 'jardim-ernesto-kuhl', 'V1-D-538032'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-520939'),
  (NULL::uuid, 'Jardim Esteves', 'jardim-esteves', 'V1-D-520940'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-520941'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-520942'),
  (NULL::uuid, 'Jardim Grêmio', 'jardim-gremio', 'V1-D-550340'),
  (NULL::uuid, 'Jardim Gustavo Picinini', 'jardim-gustavo-picinini', 'V1-D-520943'),
  (NULL::uuid, 'Jardim Hortência', 'jardim-hortencia', 'V1-D-520944'),
  (NULL::uuid, 'Jardim Ibirapuera', 'jardim-ibirapuera', 'V1-D-520945'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-532353'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-520946'),
  (NULL::uuid, 'Jardim Itapoã', 'jardim-itapoa', 'V1-D-520948'),
  (NULL::uuid, 'Jardim José Cortez', 'jardim-jose-cortez', 'V1-D-545884'),
  (NULL::uuid, 'Jardim Lago Azul', 'jardim-lago-azul', 'V1-D-520951'),
  (NULL::uuid, 'Jardim Lagoa Nova', 'jardim-lagoa-nova', 'V1-D-534745'),
  (NULL::uuid, 'Jardim Laranjeiras', 'jardim-laranjeiras', 'V1-D-520952'),
  (NULL::uuid, 'Jardim Manacá', 'jardim-manaca', 'V1-D-554730'),
  (NULL::uuid, 'Jardim Manoel Francisco', 'jardim-manoel-francisco', 'V1-D-520953'),
  (NULL::uuid, 'Jardim Maria Buchi Modeneis', 'jardim-maria-buchi-modeneis', 'V1-D-520954'),
  (NULL::uuid, 'Jardim Maria Flora', 'jardim-maria-flora', 'V1-D-520955'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-520956'),
  (NULL::uuid, 'Jardim Mediterrâneo', 'jardim-mediterraneo', 'V1-D-520957'),
  (NULL::uuid, 'Jardim Mercedes', 'jardim-mercedes', 'V1-D-520958'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-520959'),
  (NULL::uuid, 'Jardim Montezuma', 'jardim-montezuma', 'V1-D-520960'),
  (NULL::uuid, 'Jardim Morro Azul', 'jardim-morro-azul', 'V1-D-520961'),
  (NULL::uuid, 'Jardim Morro Branco', 'jardim-morro-branco', 'V1-D-520962'),
  (NULL::uuid, 'Jardim Nereide', 'jardim-nereide', 'V1-D-520963'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-520964'),
  (NULL::uuid, 'Jardim Nossa Senhora do Amparo', 'jardim-nossa-senhora-do-amparo', 'V1-D-520965'),
  (NULL::uuid, 'Jardim Nova Conquista', 'jardim-nova-conquista', 'V1-D-532362'),
  (NULL::uuid, 'Jardim Nova Europa', 'jardim-nova-europa', 'V1-D-520966'),
  (NULL::uuid, 'Jardim Nova Itália', 'jardim-nova-italia', 'V1-D-520967'),
  (NULL::uuid, 'Jardim Nova Limeira', 'jardim-nova-limeira', 'V1-D-520968'),
  (NULL::uuid, 'Jardim Nova Suíça', 'jardim-nova-suica', 'V1-D-520969'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-520970'),
  (NULL::uuid, 'Jardim Odécio Degan', 'jardim-odecio-degan', 'V1-D-520971'),
  (NULL::uuid, 'Jardim Olga Veroni', 'jardim-olga-veroni', 'V1-D-520972'),
  (NULL::uuid, 'Jardim Orestes Veroni', 'jardim-orestes-veroni', 'V1-D-520974'),
  (NULL::uuid, 'Jardim Ouro Branco', 'jardim-ouro-branco', 'V1-D-520975'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-520976'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-532349'),
  (NULL::uuid, 'Jardim Parque Avenida', 'jardim-parque-avenida', 'V1-D-520978'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-520980'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-520982'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-520984'),
  (NULL::uuid, 'Jardim Portal das Rosas', 'jardim-portal-das-rosas', 'V1-D-520985'),
  (NULL::uuid, 'Jardim Porto Real', 'jardim-porto-real', 'V1-D-550268'),
  (NULL::uuid, 'Jardim Porto Real II', 'jardim-porto-real-ii', 'V1-D-550269'),
  (NULL::uuid, 'Jardim Presidente Dutra', 'jardim-presidente-dutra', 'V1-D-520986'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-520981'),
  (NULL::uuid, 'Jardim Recanto Verde', 'jardim-recanto-verde', 'V1-D-552170'),
  (NULL::uuid, 'Jardim Residencial Alto da Capela', 'jardim-residencial-alto-da-capela', 'V1-D-520988'),
  (NULL::uuid, 'Jardim Residencial Alto da Graminha', 'jardim-residencial-alto-da-graminha', 'V1-D-532359'),
  (NULL::uuid, 'Jardim Residencial Alto do Flamboyant', 'jardim-residencial-alto-do-flamboyant', 'V1-D-542759'),
  (NULL::uuid, 'Jardim Residencial Antonio Simonetti II', 'jardim-residencial-antonio-simonetti-ii', 'V1-D-544232'),
  (NULL::uuid, 'Jardim Residencial Antonio Simonetti III', 'jardim-residencial-antonio-simonetti-iii', 'V1-D-544233'),
  (NULL::uuid, 'Jardim Residencial Antônio Simonetti', 'jardim-residencial-antonio-simonetti', 'V1-D-542763'),
  (NULL::uuid, 'Jardim Residencial Basteli', 'jardim-residencial-basteli', 'V1-D-532357'),
  (NULL::uuid, 'Jardim Residencial Flora', 'jardim-residencial-flora', 'V1-D-520991'),
  (NULL::uuid, 'Jardim Residencial Graminha II', 'jardim-residencial-graminha-ii', 'V1-D-542761'),
  (NULL::uuid, 'Jardim Residencial Graminha III', 'jardim-residencial-graminha-iii', 'V1-D-542762'),
  (NULL::uuid, 'Jardim Residencial Granja Machado', 'jardim-residencial-granja-machado', 'V1-D-520992'),
  (NULL::uuid, 'Jardim Residencial Guimarães', 'jardim-residencial-guimaraes', 'V1-D-532350'),
  (NULL::uuid, 'Jardim Residencial Recanto Alvorada', 'jardim-residencial-recanto-alvorada', 'V1-D-520993'),
  (NULL::uuid, 'Jardim Residencial Roseira', 'jardim-residencial-roseira', 'V1-D-520994'),
  (NULL::uuid, 'Jardim Residencial Santina Paroli Peccinino', 'jardim-residencial-santina-paroli-peccinino', 'V1-D-520995'),
  (NULL::uuid, 'Jardim Residencial Vale das Flores', 'jardim-residencial-vale-das-flores', 'V1-D-555811'),
  (NULL::uuid, 'Jardim Residencial Village', 'jardim-residencial-village', 'V1-D-520996'),
  (NULL::uuid, 'Jardim Rossi', 'jardim-rossi', 'V1-D-520997'),
  (NULL::uuid, 'Jardim Santa Adélia', 'jardim-santa-adelia', 'V1-D-534746'),
  (NULL::uuid, 'Jardim Santa Amália', 'jardim-santa-amalia', 'V1-D-538031'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-520998'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-520999'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-521000'),
  (NULL::uuid, 'Jardim Santa Eulália', 'jardim-santa-eulalia', 'V1-D-521001'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-521002'),
  (NULL::uuid, 'Jardim Santa Lina', 'jardim-santa-lina', 'V1-D-521003'),
  (NULL::uuid, 'Jardim Santa Luiza', 'jardim-santa-luiza', 'V1-D-521005'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-521006'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-521007'),
  (NULL::uuid, 'Jardim Senador Vergueiro', 'jardim-senador-vergueiro', 'V1-D-521017'),
  (NULL::uuid, 'Jardim Sol a Sol', 'jardim-sol-a-sol', 'V1-D-521018'),
  (NULL::uuid, 'Jardim Solar dos Nobres', 'jardim-solar-dos-nobres', 'V1-D-553870'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521008'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-521009'),
  (NULL::uuid, 'Jardim São Lourenço', 'jardim-sao-lourenco', 'V1-D-532348'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-521010'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-521011'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-521012'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-521013'),
  (NULL::uuid, 'Jardim São Rafael', 'jardim-sao-rafael', 'V1-D-521014'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-521015'),
  (NULL::uuid, 'Jardim São Simão', 'jardim-sao-simao', 'V1-D-521016'),
  (NULL::uuid, 'Jardim Terras de Santa Elisa', 'jardim-terras-de-santa-elisa', 'V1-D-521022'),
  (NULL::uuid, 'Jardim Trevo', 'jardim-trevo', 'V1-D-521023'),
  (NULL::uuid, 'Jardim Vanessa', 'jardim-vanessa', 'V1-D-521024'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-521025'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-532356'),
  (NULL::uuid, 'Jardim Vitório Lucato', 'jardim-vitorio-lucato', 'V1-D-532351'),
  (NULL::uuid, 'Jardim da Graminha', 'jardim-da-graminha', 'V1-D-520933'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-542765'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-520935'),
  (NULL::uuid, 'Jardim Águas da Serra', 'jardim-aguas-da-serra', 'V1-D-542764'),
  (NULL::uuid, 'Parque Campos Elíseos', 'parque-campos-eliseos', 'V1-D-521027'),
  (NULL::uuid, 'Parque Centreville', 'parque-centreville', 'V1-D-521028'),
  (NULL::uuid, 'Parque Egisto Ragazzo', 'parque-egisto-ragazzo', 'V1-D-521030'),
  (NULL::uuid, 'Parque Expedicionário Hipólito', 'parque-expedicionario-hipolito', 'V1-D-521031'),
  (NULL::uuid, 'Parque Hipólyto', 'parque-hipolyto', 'V1-D-521032'),
  (NULL::uuid, 'Parque Nossa Senhora das Dores', 'parque-nossa-senhora-das-dores', 'V1-D-521033'),
  (NULL::uuid, 'Parque Novo Mundo', 'parque-novo-mundo', 'V1-D-521034'),
  (NULL::uuid, 'Parque Pompeo', 'parque-pompeo', 'V1-D-554766'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-521035'),
  (NULL::uuid, 'Parque Residencial Abílio Pedro', 'parque-residencial-abilio-pedro', 'V1-D-521036'),
  (NULL::uuid, 'Parque Residencial Aeroporto', 'parque-residencial-aeroporto', 'V1-D-521037'),
  (NULL::uuid, 'Parque Residencial Belinha Ometto', 'parque-residencial-belinha-ometto', 'V1-D-534747'),
  (NULL::uuid, 'Parque Residencial Independência', 'parque-residencial-independencia', 'V1-D-521038'),
  (NULL::uuid, 'Parque Residencial João Ometto', 'parque-residencial-joao-ometto', 'V1-D-521039'),
  (NULL::uuid, 'Parque Residencial Manoel Simão Levy', 'parque-residencial-manoel-simao-levy', 'V1-D-521040'),
  (NULL::uuid, 'Parque Residencial Roland', 'parque-residencial-roland', 'V1-D-550366'),
  (NULL::uuid, 'Parque Residencial Sthalberg', 'parque-residencial-sthalberg', 'V1-D-521041'),
  (NULL::uuid, 'Parque Residencial Tancredo Neves', 'parque-residencial-tancredo-neves', 'V1-D-521042'),
  (NULL::uuid, 'Parque Rosa Marrafon Lucas', 'parque-rosa-marrafon-lucas', 'V1-D-521043'),
  (NULL::uuid, 'Parque São Bento', 'parque-sao-bento', 'V1-D-521044'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-521029'),
  (NULL::uuid, 'Pires de Baixo', 'pires-de-baixo', 'V1-D-499323'),
  (NULL::uuid, 'Pires de Cima', 'pires-de-cima', 'V1-D-499322'),
  (NULL::uuid, 'Pires do Meio', 'pires-do-meio', 'V1-D-499136'),
  (NULL::uuid, 'Portal de São Clemente', 'portal-de-sao-clemente', 'V1-D-542760'),
  (NULL::uuid, 'Residencial Antônio Brigato', 'residencial-antonio-brigato', 'V1-D-521046'),
  (NULL::uuid, 'Residencial Casalbuono', 'residencial-casalbuono', 'V1-D-550031'),
  (NULL::uuid, 'Residencial Fênix', 'residencial-fenix', 'V1-D-532355'),
  (NULL::uuid, 'Residencial Ilha de Bali', 'residencial-ilha-de-bali', 'V1-D-552662'),
  (NULL::uuid, 'Residencial Jardim dos Ipês', 'residencial-jardim-dos-ipes', 'V1-D-543653'),
  (NULL::uuid, 'Residencial Las Palmas', 'residencial-las-palmas', 'V1-D-551613'),
  (NULL::uuid, 'Residencial Morada das Acácias', 'residencial-morada-das-acacias', 'V1-D-553553'),
  (NULL::uuid, 'Residencial Nobreville', 'residencial-nobreville', 'V1-D-543652'),
  (NULL::uuid, 'Residencial dos Girassóis', 'residencial-dos-girassois', 'V1-D-551612'),
  (NULL::uuid, 'Tatu', 'tatu', 'V1-D-521047'),
  (NULL::uuid, 'Terras de São Bento I', 'terras-de-sao-bento-i', 'V1-D-556636'),
  (NULL::uuid, 'Terras de São Bento II', 'terras-de-sao-bento-ii', 'V1-D-556637'),
  (NULL::uuid, 'Vila Agostinho Francisco de Assis', 'vila-agostinho-francisco-de-assis', 'V1-D-537600'),
  (NULL::uuid, 'Vila Anita', 'vila-anita', 'V1-D-521048'),
  (NULL::uuid, 'Vila Bragotto', 'vila-bragotto', 'V1-D-521049'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-521051'),
  (NULL::uuid, 'Vila Castelar', 'vila-castelar', 'V1-D-521052'),
  (NULL::uuid, 'Vila Cidade Jardim', 'vila-cidade-jardim', 'V1-D-521053'),
  (NULL::uuid, 'Vila Claudia', 'vila-claudia', 'V1-D-521054'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-521056'),
  (NULL::uuid, 'Vila Cristóvam', 'vila-cristovam', 'V1-D-521057'),
  (NULL::uuid, 'Vila Eliza Fumagalli', 'vila-eliza-fumagalli', 'V1-D-521059'),
  (NULL::uuid, 'Vila Esteves', 'vila-esteves', 'V1-D-521060'),
  (NULL::uuid, 'Vila Fascina', 'vila-fascina', 'V1-D-521061'),
  (NULL::uuid, 'Vila Fior', 'vila-fior', 'V1-D-538034'),
  (NULL::uuid, 'Vila Garibaldi', 'vila-garibaldi', 'V1-D-542758'),
  (NULL::uuid, 'Vila Gioto', 'vila-gioto', 'V1-D-521065'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-521068'),
  (NULL::uuid, 'Vila Labaki', 'vila-labaki', 'V1-D-521069'),
  (NULL::uuid, 'Vila Limeirânea', 'vila-limeiranea', 'V1-D-521070'),
  (NULL::uuid, 'Vila Mathias', 'vila-mathias', 'V1-D-521072'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-521073'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-521074'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-521075'),
  (NULL::uuid, 'Vila Piza', 'vila-piza', 'V1-D-521077'),
  (NULL::uuid, 'Vila Primavera', 'vila-primavera', 'V1-D-521078'),
  (NULL::uuid, 'Vila Queiroz', 'vila-queiroz', 'V1-D-521079'),
  (NULL::uuid, 'Vila Residencial Treviso', 'vila-residencial-treviso', 'V1-D-538033'),
  (NULL::uuid, 'Vila Rocha', 'vila-rocha', 'V1-D-521080'),
  (NULL::uuid, 'Vila Rosana', 'vila-rosana', 'V1-D-521081'),
  (NULL::uuid, 'Vila San Marino', 'vila-san-marino', 'V1-D-521082'),
  (NULL::uuid, 'Vila Santa Josefa', 'vila-santa-josefa', 'V1-D-521085'),
  (NULL::uuid, 'Vila Santa Lina', 'vila-santa-lina', 'V1-D-521086'),
  (NULL::uuid, 'Vila Santa Lúcia', 'vila-santa-lucia', 'V1-D-554146'),
  (NULL::uuid, 'Vila Santa Rosália', 'vila-santa-rosalia', 'V1-D-521087'),
  (NULL::uuid, 'Vila Solar', 'vila-solar', 'V1-D-521095'),
  (NULL::uuid, 'Vila São Geraldo', 'vila-sao-geraldo', 'V1-D-521090'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-521091'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-521092'),
  (NULL::uuid, 'Vila São Roque', 'vila-sao-roque', 'V1-D-521094'),
  (NULL::uuid, 'Vila Teixeira Marques', 'vila-teixeira-marques', 'V1-D-521098'),
  (NULL::uuid, 'Vila da Glória', 'vila-da-gloria', 'V1-D-521058'),
  (NULL::uuid, 'Villaggio San Pietro', 'villaggio-san-pietro', 'V1-D-551756')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3526902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lindóia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lindóia', 'SP', 'lindoia', 'V1-C-109318', 3527009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535667')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lins/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lins', 'SP', 'lins', 'V1-C-109319', 3527108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521099'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-521100'),
  (NULL::uuid, 'Chácara Iracema', 'chacara-iracema', 'V1-D-521101'),
  (NULL::uuid, 'Conjunto Habitacional Ana Carolina', 'conjunto-habitacional-ana-carolina', 'V1-D-521102'),
  (NULL::uuid, 'Conjunto Habitacional Francisco José de Oliveira Ratto', 'conjunto-habitacional-francisco-jose-de-oliveira-ratto', 'V1-D-521103'),
  (NULL::uuid, 'Conjunto Habitacional José Dias dos Santos', 'conjunto-habitacional-jose-dias-dos-santos', 'V1-D-521104'),
  (NULL::uuid, 'Conjunto Habitacional Paulo Freire', 'conjunto-habitacional-paulo-freire', 'V1-D-521105'),
  (NULL::uuid, 'Conjunto Habitacional Teisuke Kumassaka', 'conjunto-habitacional-teisuke-kumassaka', 'V1-D-521106'),
  (NULL::uuid, 'Garcia', 'garcia', 'V1-D-521107'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-521108'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521109'),
  (NULL::uuid, 'Jardim Americano', 'jardim-americano', 'V1-D-521111'),
  (NULL::uuid, 'Jardim Arapuã', 'jardim-arapua', 'V1-D-521112'),
  (NULL::uuid, 'Jardim Ariano', 'jardim-ariano', 'V1-D-521113'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-521114'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-521115'),
  (NULL::uuid, 'Jardim Bom Viver I', 'jardim-bom-viver-i', 'V1-D-521116'),
  (NULL::uuid, 'Jardim Bom Viver II', 'jardim-bom-viver-ii', 'V1-D-521117'),
  (NULL::uuid, 'Jardim Bom Viver III', 'jardim-bom-viver-iii', 'V1-D-521118'),
  (NULL::uuid, 'Jardim Bom Viver IV', 'jardim-bom-viver-iv', 'V1-D-521119'),
  (NULL::uuid, 'Jardim Campestre', 'jardim-campestre', 'V1-D-521120'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-521121'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-521123'),
  (NULL::uuid, 'Jardim Leoni', 'jardim-leoni', 'V1-D-521124'),
  (NULL::uuid, 'Jardim Linense', 'jardim-linense', 'V1-D-521125'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-521126'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-521127'),
  (NULL::uuid, 'Jardim Pinheiro', 'jardim-pinheiro', 'V1-D-521128'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-521129'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-521130'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-521131'),
  (NULL::uuid, 'Jardim Santuário de Fátima', 'jardim-santuario-de-fatima', 'V1-D-521132'),
  (NULL::uuid, 'Jardim São Francisco da Boa Vista', 'jardim-sao-francisco-da-boa-vista', 'V1-D-521133'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-521135'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-521136'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-521137'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-521138'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-521139'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-521140'),
  (NULL::uuid, 'Junqueira', 'junqueira', 'V1-D-521142'),
  (NULL::uuid, 'Labaté', 'labate', 'V1-D-521143'),
  (NULL::uuid, 'Novo Milênio', 'novo-milenio', 'V1-D-551268'),
  (NULL::uuid, 'Núcleo Habitacional Monsenhor Pasetto', 'nucleo-habitacional-monsenhor-pasetto', 'V1-D-521144'),
  (NULL::uuid, 'Núcleo Habitacional Ulisses Guimarães', 'nucleo-habitacional-ulisses-guimaraes', 'V1-D-521145'),
  (NULL::uuid, 'Parque Aeroporto', 'parque-aeroporto', 'V1-D-521147'),
  (NULL::uuid, 'Parque Alto da Boa Vista', 'parque-alto-da-boa-vista', 'V1-D-521148'),
  (NULL::uuid, 'Parque Alto de Fátima', 'parque-alto-de-fatima', 'V1-D-521149'),
  (NULL::uuid, 'Parque Empresarial Rolande Alves Pereira', 'parque-empresarial-rolande-alves-pereira', 'V1-D-521151'),
  (NULL::uuid, 'Parque Ferroviário', 'parque-ferroviario', 'V1-D-521152'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-521153'),
  (NULL::uuid, 'Parque Industrial Mário Sebelin', 'parque-industrial-mario-sebelin', 'V1-D-521154'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-521155'),
  (NULL::uuid, 'Parque Xingu', 'parque-xingu', 'V1-D-521156'),
  (NULL::uuid, 'Parque das Oficinas', 'parque-das-oficinas', 'V1-D-521150'),
  (NULL::uuid, 'Parque dos Trabalhadores', 'parque-dos-trabalhadores', 'V1-D-535209'),
  (NULL::uuid, 'Rebouças', 'reboucas', 'V1-D-521157'),
  (NULL::uuid, 'Residencial Bom Recreio', 'residencial-bom-recreio', 'V1-D-531246'),
  (NULL::uuid, 'Residencial Florestan Fernandes', 'residencial-florestan-fernandes', 'V1-D-521159'),
  (NULL::uuid, 'Residencial Fortaleza', 'residencial-fortaleza', 'V1-D-521160'),
  (NULL::uuid, 'Residencial Henrique Bertin', 'residencial-henrique-bertin', 'V1-D-521161'),
  (NULL::uuid, 'Residencial Jardim Monte Verde', 'residencial-jardim-monte-verde', 'V1-D-531247'),
  (NULL::uuid, 'Residencial Jardim Paineiras', 'residencial-jardim-paineiras', 'V1-D-521164'),
  (NULL::uuid, 'Residencial Jardim do Sol', 'residencial-jardim-do-sol', 'V1-D-521163'),
  (NULL::uuid, 'Residencial Leonel Brizola', 'residencial-leonel-brizola', 'V1-D-553722'),
  (NULL::uuid, 'Residencial Manabu Mabe', 'residencial-manabu-mabe', 'V1-D-521165'),
  (NULL::uuid, 'Residencial Morumbi', 'residencial-morumbi', 'V1-D-521166'),
  (NULL::uuid, 'Residencial Real Parque', 'residencial-real-parque', 'V1-D-535210'),
  (NULL::uuid, 'Residencial Santa Lúcia', 'residencial-santa-lucia', 'V1-D-521167'),
  (NULL::uuid, 'Residencial dos Comerciários', 'residencial-dos-comerciarios', 'V1-D-521158'),
  (NULL::uuid, 'Ribeiro', 'ribeiro', 'V1-D-521168'),
  (NULL::uuid, 'Vila Alta', 'vila-alta', 'V1-D-521169'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-521171'),
  (NULL::uuid, 'Vila Anchieta', 'vila-anchieta', 'V1-D-521173'),
  (NULL::uuid, 'Vila Azevedo', 'vila-azevedo', 'V1-D-521174'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-521175'),
  (NULL::uuid, 'Vila Cinquentenário da Imigração Japonesa', 'vila-cinquentenario-da-imigracao-japonesa', 'V1-D-521177'),
  (NULL::uuid, 'Vila Clélia', 'vila-clelia', 'V1-D-521178'),
  (NULL::uuid, 'Vila Ester', 'vila-ester', 'V1-D-521180'),
  (NULL::uuid, 'Vila Guararapes', 'vila-guararapes', 'V1-D-521181'),
  (NULL::uuid, 'Vila Irmãos Andrade', 'vila-irmaos-andrade', 'V1-D-521182'),
  (NULL::uuid, 'Vila José Mendes', 'vila-jose-mendes', 'V1-D-521183'),
  (NULL::uuid, 'Vila Mafalda', 'vila-mafalda', 'V1-D-521184'),
  (NULL::uuid, 'Vila Marussig', 'vila-marussig', 'V1-D-521185'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-521186'),
  (NULL::uuid, 'Vila Pacini', 'vila-pacini', 'V1-D-521188'),
  (NULL::uuid, 'Vila Parque das Américas', 'vila-parque-das-americas', 'V1-D-521189'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-521190'),
  (NULL::uuid, 'Vila Perin', 'vila-perin', 'V1-D-521191'),
  (NULL::uuid, 'Vila Ramalho', 'vila-ramalho', 'V1-D-521192'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-521194'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-521195'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-521196'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-521198'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-521197')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lorena/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lorena', 'SP', 'lorena', 'V1-C-109321', 3527207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aterrado', 'aterrado', 'V1-D-550715'),
  (NULL::uuid, 'Cabelinha', 'cabelinha', 'V1-D-521200'),
  (NULL::uuid, 'Campinho', 'campinho', 'V1-D-555806'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-533983'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521203'),
  (NULL::uuid, 'Cidade Industrial', 'cidade-industrial', 'V1-D-521204'),
  (NULL::uuid, 'Cruz', 'cruz', 'V1-D-521205'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-521211'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-521213'),
  (NULL::uuid, 'Loteamento Jardim Primavera', 'loteamento-jardim-primavera', 'V1-D-549295'),
  (NULL::uuid, 'Loteamento Village das Palmeiras', 'loteamento-village-das-palmeiras', 'V1-D-549259'),
  (NULL::uuid, 'Nova Lorena', 'nova-lorena', 'V1-D-521216'),
  (NULL::uuid, 'Olaria', 'olaria', 'V1-D-521217'),
  (NULL::uuid, 'Parque Mondesir', 'parque-mondesir', 'V1-D-521219'),
  (NULL::uuid, 'Parque das Rodovias', 'parque-das-rodovias', 'V1-D-521218'),
  (NULL::uuid, 'Ponte Nova', 'ponte-nova', 'V1-D-533989'),
  (NULL::uuid, 'Portal das Palmeiras', 'portal-das-palmeiras', 'V1-D-553688'),
  (NULL::uuid, 'Residencial Vila Rica', 'residencial-vila-rica', 'V1-D-549611'),
  (NULL::uuid, 'Santa Lucrécia', 'santa-lucrecia', 'V1-D-550585'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-521223'),
  (NULL::uuid, 'Sapé', 'sape', 'V1-D-549293'),
  (NULL::uuid, 'Vila Brito', 'vila-brito', 'V1-D-521225'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-521229'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-521232'),
  (NULL::uuid, 'Vila Fabiano', 'vila-fabiano', 'V1-D-521233'),
  (NULL::uuid, 'Vila Geny', 'vila-geny', 'V1-D-521235'),
  (NULL::uuid, 'Vila Hepacare', 'vila-hepacare', 'V1-D-521236'),
  (NULL::uuid, 'Vila Neide', 'vila-neide', 'V1-D-521239'),
  (NULL::uuid, 'Vila Nunes', 'vila-nunes', 'V1-D-521241'),
  (NULL::uuid, 'Vila Passos', 'vila-passos', 'V1-D-521242'),
  (NULL::uuid, 'Vila Portugal', 'vila-portugal', 'V1-D-550620'),
  (NULL::uuid, 'Vila Santa Edwiges', 'vila-santa-edwiges', 'V1-D-521244'),
  (NULL::uuid, 'Vila Simão', 'vila-simao', 'V1-D-521248'),
  (NULL::uuid, 'Vila São Roque', 'vila-sao-roque', 'V1-D-521247'),
  (NULL::uuid, 'Vila dos Comerciários I', 'vila-dos-comerciarios-i', 'V1-D-533987'),
  (NULL::uuid, 'Vila dos Comerciários II', 'vila-dos-comerciarios-ii', 'V1-D-533988'),
  (NULL::uuid, 'Ypê', 'ype', 'V1-D-521250')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lourdes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lourdes', 'SP', 'lourdes', 'V1-C-109322', 3527256, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537615')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527256
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Louveira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Louveira', 'SP', 'louveira', 'V1-C-109323', 3527306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Abadia', 'abadia', 'V1-D-490570'),
  (NULL::uuid, 'Arataba I', 'arataba-i', 'V1-D-491596'),
  (NULL::uuid, 'Arataba II', 'arataba-ii', 'V1-D-490744'),
  (NULL::uuid, 'Capivari', 'capivari', 'V1-D-494983'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496390'),
  (NULL::uuid, 'Condominio Picollo Villaggio', 'condominio-picollo-villaggio', 'V1-D-494007'),
  (NULL::uuid, 'Condomínio Jardim Primavera', 'condominio-jardim-primavera', 'V1-D-492794'),
  (NULL::uuid, 'Condomínio Porto do Sol', 'condominio-porto-do-sol', 'V1-D-491515'),
  (NULL::uuid, 'Condomínio Villaggio Capriccio', 'condominio-villaggio-capriccio', 'V1-D-494006'),
  (NULL::uuid, 'Estiva', 'estiva', 'V1-D-491553'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-491552'),
  (NULL::uuid, 'Jardim Alto Colina', 'jardim-alto-colina', 'V1-D-490888'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-491517'),
  (NULL::uuid, 'Jardim Lago Azul', 'jardim-lago-azul', 'V1-D-490905'),
  (NULL::uuid, 'Jardim Niero', 'jardim-niero', 'V1-D-552338'),
  (NULL::uuid, 'Jardim Vera Cruz', 'jardim-vera-cruz', 'V1-D-491513'),
  (NULL::uuid, 'João Caldana', 'joao-caldana', 'V1-D-495280'),
  (NULL::uuid, 'Leitão', 'leitao', 'V1-D-491940'),
  (NULL::uuid, 'Monterrey', 'monterrey', 'V1-D-491595'),
  (NULL::uuid, 'Padre Sanches', 'padre-sanches', 'V1-D-537807'),
  (NULL::uuid, 'Parque Sabiá', 'parque-sabia', 'V1-D-491551'),
  (NULL::uuid, 'Parque das Videiras', 'parque-das-videiras', 'V1-D-490617'),
  (NULL::uuid, 'Ponte Preta', 'ponte-preta', 'V1-D-493809'),
  (NULL::uuid, 'Rainha', 'rainha', 'V1-D-494947'),
  (NULL::uuid, 'Reserva Santa Isabel', 'reserva-santa-isabel', 'V1-D-493844'),
  (NULL::uuid, 'Reserva das Videiras', 'reserva-das-videiras', 'V1-D-491358'),
  (NULL::uuid, 'Reserva dos Vinhedos', 'reserva-dos-vinhedos', 'V1-D-493808'),
  (NULL::uuid, 'Residencial Delle Stelle', 'residencial-delle-stelle', 'V1-D-494008'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-494063'),
  (NULL::uuid, 'Terra Nobre', 'terra-nobre', 'V1-D-491516'),
  (NULL::uuid, 'Videira', 'videira', 'V1-D-1558212'),
  (NULL::uuid, 'Vila Bossi', 'vila-bossi', 'V1-D-490894'),
  (NULL::uuid, 'Vila Caldana', 'vila-caldana', 'V1-D-490914'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-535565'),
  (NULL::uuid, 'Vila Nova Louveira', 'vila-nova-louveira', 'V1-D-490906'),
  (NULL::uuid, 'Vila Omízollo', 'vila-omizollo', 'V1-D-1558133'),
  (NULL::uuid, 'Vila Pasti', 'vila-pasti', 'V1-D-490904')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lucélia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lucélia', 'SP', 'lucelia', 'V1-C-109324', 3527405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535626')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lucianópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lucianópolis', 'SP', 'lucianopolis', 'V1-C-109325', 3527504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535688')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Luís Antônio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Luís Antônio', 'SP', 'luis-antonio', 'V1-C-109326', 3527603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537618')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Luiziânia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Luiziânia', 'SP', 'luiziania', 'V1-C-109327', 3527702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535689')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lupércio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lupércio', 'SP', 'lupercio', 'V1-C-109328', 3527801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535693'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-537697')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lutécia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lutécia', 'SP', 'lutecia', 'V1-C-109330', 3527900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535887')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3527900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Macatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Macatuba', 'SP', 'macatuba', 'V1-C-109331', 3528007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535694')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Macaubal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Macaubal', 'SP', 'macaubal', 'V1-C-109332', 3528106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535752')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Macedônia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Macedônia', 'SP', 'macedonia', 'V1-C-109333', 3528205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535754')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Magda/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Magda', 'SP', 'magda', 'V1-C-109335', 3528304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535757')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mairinque/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mairinque', 'SP', 'mairinque', 'V1-C-109337', 3528403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro Pantojo', 'bairro-pantojo', 'V1-D-492408'),
  (NULL::uuid, 'Canguerinha', 'canguerinha', 'V1-D-491334'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-492411'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535598'),
  (NULL::uuid, 'Cristal', 'cristal', 'V1-D-492428'),
  (NULL::uuid, 'Cruzeiro Gleba B', 'cruzeiro-gleba-b', 'V1-D-492412'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-492056'),
  (NULL::uuid, 'Dona Catarina', 'dona-catarina', 'V1-D-537634'),
  (NULL::uuid, 'Jardim Arco-íris', 'jardim-arco-iris', 'V1-D-493543'),
  (NULL::uuid, 'Jardim Chácara Flora', 'jardim-chacara-flora', 'V1-D-492409'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-492404'),
  (NULL::uuid, 'Jardim Flora', 'jardim-flora', 'V1-D-492410'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-492422'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-492423'),
  (NULL::uuid, 'Marmeleiro', 'marmeleiro', 'V1-D-492418'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-492429'),
  (NULL::uuid, 'Monjolinho', 'monjolinho', 'V1-D-492414'),
  (NULL::uuid, 'Moreiras', 'moreiras', 'V1-D-492435'),
  (NULL::uuid, 'Nova Esperança', 'nova-esperanca', 'V1-D-492407'),
  (NULL::uuid, 'Nova Mairinque', 'nova-mairinque', 'V1-D-492406'),
  (NULL::uuid, 'Olhos D`Agua', 'olhos-dagua', 'V1-D-492434'),
  (NULL::uuid, 'Pitangueiras', 'pitangueiras', 'V1-D-492432'),
  (NULL::uuid, 'Porta do Sol', 'porta-do-sol', 'V1-D-495089'),
  (NULL::uuid, 'Pouso Alegre', 'pouso-alegre', 'V1-D-492419'),
  (NULL::uuid, 'Recanto dos Eucalíptos', 'recanto-dos-eucaliptos', 'V1-D-492417'),
  (NULL::uuid, 'Reneville', 'reneville', 'V1-D-492426'),
  (NULL::uuid, 'Residencial Park', 'residencial-park', 'V1-D-492413'),
  (NULL::uuid, 'San José', 'san-jose', 'V1-D-492430'),
  (NULL::uuid, 'Sebandilha', 'sebandilha', 'V1-D-492420'),
  (NULL::uuid, 'Setúbal', 'setubal', 'V1-D-492421'),
  (NULL::uuid, 'Sorocabana', 'sorocabana', 'V1-D-492405'),
  (NULL::uuid, 'Terras de São José', 'terras-de-sao-jose', 'V1-D-492424'),
  (NULL::uuid, 'Trocadeiro', 'trocadeiro', 'V1-D-492427'),
  (NULL::uuid, 'Três Lagoinhas', 'tres-lagoinhas', 'V1-D-492425'),
  (NULL::uuid, 'Vale da Esperança', 'vale-da-esperanca', 'V1-D-492431'),
  (NULL::uuid, 'Varejão', 'varejao', 'V1-D-492433'),
  (NULL::uuid, 'Vila Barreto', 'vila-barreto', 'V1-D-492416'),
  (NULL::uuid, 'Vila Granada', 'vila-granada', 'V1-D-492415')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mairiporã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mairiporã', 'SP', 'mairipora', 'V1-C-109338', 3528502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alpes da Cantareira', 'alpes-da-cantareira', 'V1-D-495335'),
  (NULL::uuid, 'Apolinário', 'apolinario', 'V1-D-556844'),
  (NULL::uuid, 'Caceia', 'caceia', 'V1-D-556764'),
  (NULL::uuid, 'Canjica (Terra Preta)', 'canjica-terra-preta', 'V1-D-1558036'),
  (NULL::uuid, 'Capoavinha', 'capoavinha', 'V1-D-1558038'),
  (NULL::uuid, 'Caraguatá', 'caraguata', 'V1-D-556767'),
  (NULL::uuid, 'Cardosos', 'cardosos', 'V1-D-492296'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531706'),
  (NULL::uuid, 'Cerros Verdes', 'cerros-verdes', 'V1-D-494372'),
  (NULL::uuid, 'Corumbá (Terra Preta)', 'corumba-terra-preta', 'V1-D-1558031'),
  (NULL::uuid, 'Haras El Paso', 'haras-el-paso', 'V1-D-492633'),
  (NULL::uuid, 'Hortolândia', 'hortolandia', 'V1-D-491734'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-491989'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-490838'),
  (NULL::uuid, 'Jardim Cinco Lagos', 'jardim-cinco-lagos', 'V1-D-556346'),
  (NULL::uuid, 'Jardim Maria Antonina', 'jardim-maria-antonina', 'V1-D-556345'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-490723'),
  (NULL::uuid, 'Jundiaizinho (Terra Preta)', 'jundiaizinho-terra-preta', 'V1-D-1558033'),
  (NULL::uuid, 'Lavras', 'lavras', 'V1-D-1558037'),
  (NULL::uuid, 'Luiz Fagundes', 'luiz-fagundes', 'V1-D-556769'),
  (NULL::uuid, 'Mantiqueira', 'mantiqueira', 'V1-D-556763'),
  (NULL::uuid, 'Mata Fria', 'mata-fria', 'V1-D-556768'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-493115'),
  (NULL::uuid, 'Moinho', 'moinho', 'V1-D-556842'),
  (NULL::uuid, 'Olho D''Água', 'olho-dagua', 'V1-D-556843'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-495334'),
  (NULL::uuid, 'Parque Lagoa do Barreiro', 'parque-lagoa-do-barreiro', 'V1-D-494371'),
  (NULL::uuid, 'Parque Petrópolis', 'parque-petropolis', 'V1-D-499412'),
  (NULL::uuid, 'Pedra Vermelha (Terra Preta)', 'pedra-vermelha-terra-preta', 'V1-D-1558034'),
  (NULL::uuid, 'Pirucaia', 'pirucaia', 'V1-D-556765'),
  (NULL::uuid, 'Remédios', 'remedios', 'V1-D-1558026'),
  (NULL::uuid, 'Reserva das Hortências', 'reserva-das-hortencias', 'V1-D-495333'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-556766'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-1558028'),
  (NULL::uuid, 'Samambaia', 'samambaia', 'V1-D-1558027'),
  (NULL::uuid, 'Santa Inês', 'santa-ines', 'V1-D-1558029'),
  (NULL::uuid, 'Sausalito', 'sausalito', 'V1-D-493033'),
  (NULL::uuid, 'Sausalito Sul', 'sausalito-sul', 'V1-D-492632'),
  (NULL::uuid, 'Serra da Cantareira', 'serra-da-cantareira', 'V1-D-499411'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-492706'),
  (NULL::uuid, 'Terra Preta', 'terra-preta', 'V1-D-531707'),
  (NULL::uuid, 'Vila Machado', 'vila-machado', 'V1-D-491508'),
  (NULL::uuid, 'Vila Renascença', 'vila-renascenca', 'V1-D-493813'),
  (NULL::uuid, 'Votorantim', 'votorantim', 'V1-D-492997'),
  (NULL::uuid, 'Ypeville', 'ypeville', 'V1-D-490614')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Manduri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Manduri', 'SP', 'manduri', 'V1-C-109340', 3528601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535607'),
  (NULL::uuid, 'São Berto', 'sao-berto', 'V1-D-537727')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marabá Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marabá Paulista', 'SP', 'maraba-paulista', 'V1-C-109342', 3528700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535871')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Maracaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maracaí', 'SP', 'maracai', 'V1-C-109343', 3528809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535872'),
  (NULL::uuid, 'Santa Cruz da Boa Vista', 'santa-cruz-da-boa-vista', 'V1-D-537949')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marapoama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marapoama', 'SP', 'marapoama', 'V1-C-109344', 3528858, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537619')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528858
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mariápolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mariápolis', 'SP', 'mariapolis', 'V1-C-109347', 3528908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535841')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3528908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marília/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marília', 'SP', 'marilia', 'V1-C-109348', 3529005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Altaneira', 'altaneira', 'V1-D-521251'),
  (NULL::uuid, 'Alto Cafezal', 'alto-cafezal', 'V1-D-521252'),
  (NULL::uuid, 'Américo José de Oliveira (Rosália)', 'americo-jose-de-oliveira-rosalia', 'V1-D-551725'),
  (NULL::uuid, 'Ana Carla', 'ana-carla', 'V1-D-521254'),
  (NULL::uuid, 'Antonio Carlos Nascimento da Silva', 'antonio-carlos-nascimento-da-silva', 'V1-D-532866'),
  (NULL::uuid, 'Avencas (Avencas)', 'avencas-avencas', 'V1-D-551717'),
  (NULL::uuid, 'Banzato', 'banzato', 'V1-D-521255'),
  (NULL::uuid, 'Barbosa', 'barbosa', 'V1-D-521256'),
  (NULL::uuid, 'Barros', 'barros', 'V1-D-521257'),
  (NULL::uuid, 'Bassan', 'bassan', 'V1-D-521258'),
  (NULL::uuid, 'Betel', 'betel', 'V1-D-521259'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-521260'),
  (NULL::uuid, 'Bosque', 'bosque', 'V1-D-521261'),
  (NULL::uuid, 'CDHU (Lácio)', 'cdhu-lacio', 'V1-D-551768'),
  (NULL::uuid, 'Canaã', 'canaa', 'V1-D-521262'),
  (NULL::uuid, 'Cascata', 'cascata', 'V1-D-521263'),
  (NULL::uuid, 'Cavalieri', 'cavalieri', 'V1-D-521264'),
  (NULL::uuid, 'Cavalieri II', 'cavalieri-ii', 'V1-D-532789'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521265'),
  (NULL::uuid, 'Centro (Amadeu Amaral)', 'centro-amadeu-amaral', 'V1-D-551710'),
  (NULL::uuid, 'Centro (Lácio)', 'centro-lacio', 'V1-D-551766'),
  (NULL::uuid, 'Centro (Padre Nóbrega)', 'centro-padre-nobrega', 'V1-D-551770'),
  (NULL::uuid, 'Centro (Rosália)', 'centro-rosalia', 'V1-D-551726'),
  (NULL::uuid, 'Chácara Eliana', 'chacara-eliana', 'V1-D-521267'),
  (NULL::uuid, 'Chácara São Carlos', 'chacara-sao-carlos', 'V1-D-521269'),
  (NULL::uuid, 'Chácara de Recreio Letícia II (Padre Nóbrega)', 'chacara-de-recreio-leticia-ii-padre-nobrega', 'V1-D-551775'),
  (NULL::uuid, 'Chácara dos Laranjais', 'chacara-dos-laranjais', 'V1-D-521268'),
  (NULL::uuid, 'Conjunto Habitacional Leonel de Moura Brizola', 'conjunto-habitacional-leonel-de-moura-brizola', 'V1-D-550214'),
  (NULL::uuid, 'Conjunto Habitacional Lindomar Gomes de Carvalho', 'conjunto-habitacional-lindomar-gomes-de-carvalho', 'V1-D-553486'),
  (NULL::uuid, 'Conjunto Habitacional Monsenhor João Batista Toffoli', 'conjunto-habitacional-monsenhor-joao-batista-toffoli', 'V1-D-521271'),
  (NULL::uuid, 'Conjunto Habitacional Paulo Lúcio Nogueira', 'conjunto-habitacional-paulo-lucio-nogueira', 'V1-D-521272'),
  (NULL::uuid, 'Conjunto Habitacional Vila dos Comerciários I', 'conjunto-habitacional-vila-dos-comerciarios-i', 'V1-D-521273'),
  (NULL::uuid, 'Conjunto Habitacional Vila dos Comerciários II', 'conjunto-habitacional-vila-dos-comerciarios-ii', 'V1-D-533372'),
  (NULL::uuid, 'Conjunto Residencial Alcir Raineri', 'conjunto-residencial-alcir-raineri', 'V1-D-521275'),
  (NULL::uuid, 'Conjunto Residencial Luiz Egydio de Cerqueira César', 'conjunto-residencial-luiz-egydio-de-cerqueira-cesar', 'V1-D-521276'),
  (NULL::uuid, 'Conjunto Residencial Sargento José Carlos Alves Ferreira', 'conjunto-residencial-sargento-jose-carlos-alves-ferreira', 'V1-D-532864'),
  (NULL::uuid, 'César de Almeida', 'cesar-de-almeida', 'V1-D-521266'),
  (NULL::uuid, 'Dirceu (Distrito de Marilia)', 'dirceu-distrito-de-marilia', 'V1-D-551633'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-521277'),
  (NULL::uuid, 'Distrito Industrial Luiz Toffoli (Lácio)', 'distrito-industrial-luiz-toffoli-lacio', 'V1-D-552209'),
  (NULL::uuid, 'Distrito Industrial Santo Barion', 'distrito-industrial-santo-barion', 'V1-D-521278'),
  (NULL::uuid, 'Edson Jorge Júnior', 'edson-jorge-junior', 'V1-D-532874'),
  (NULL::uuid, 'Fragata', 'fragata', 'V1-D-521279'),
  (NULL::uuid, 'Francisco de Abreu Fernandes', 'francisco-de-abreu-fernandes', 'V1-D-521280'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-521282'),
  (NULL::uuid, 'Hípica Paulista', 'hipica-paulista', 'V1-D-521283'),
  (NULL::uuid, 'Jardim Acapulco', 'jardim-acapulco', 'V1-D-521284'),
  (NULL::uuid, 'Jardim Adolpho Bim', 'jardim-adolpho-bim', 'V1-D-521285'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-521286'),
  (NULL::uuid, 'Jardim Altos da Cidade', 'jardim-altos-da-cidade', 'V1-D-521287'),
  (NULL::uuid, 'Jardim Altos do Palmital', 'jardim-altos-do-palmital', 'V1-D-551118'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521288'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-521290'),
  (NULL::uuid, 'Jardim Aparecida Nasser', 'jardim-aparecida-nasser', 'V1-D-521291'),
  (NULL::uuid, 'Jardim Aquárius', 'jardim-aquarius', 'V1-D-521292'),
  (NULL::uuid, 'Jardim Araxá', 'jardim-araxa', 'V1-D-521293'),
  (NULL::uuid, 'Jardim Bancários', 'jardim-bancarios', 'V1-D-521294'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-521295'),
  (NULL::uuid, 'Jardim Betânia', 'jardim-betania', 'V1-D-521296'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-521298'),
  (NULL::uuid, 'Jardim Casadei', 'jardim-casadei', 'V1-D-521299'),
  (NULL::uuid, 'Jardim Cavallari', 'jardim-cavallari', 'V1-D-521300'),
  (NULL::uuid, 'Jardim Colibri', 'jardim-colibri', 'V1-D-521301'),
  (NULL::uuid, 'Jardim Colorado', 'jardim-colorado', 'V1-D-553014'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-521303'),
  (NULL::uuid, 'Jardim Cristo Rei', 'jardim-cristo-rei', 'V1-D-521304'),
  (NULL::uuid, 'Jardim Damasco I', 'jardim-damasco-i', 'V1-D-521305'),
  (NULL::uuid, 'Jardim Damasco II', 'jardim-damasco-ii', 'V1-D-521306'),
  (NULL::uuid, 'Jardim Damasco III', 'jardim-damasco-iii', 'V1-D-550019'),
  (NULL::uuid, 'Jardim David Leuder Pereira Alves', 'jardim-david-leuder-pereira-alves', 'V1-D-535205'),
  (NULL::uuid, 'Jardim Dirceu', 'jardim-dirceu', 'V1-D-521308'),
  (NULL::uuid, 'Jardim Dom Frei Daniel Tomasella', 'jardim-dom-frei-daniel-tomasella', 'V1-D-535214'),
  (NULL::uuid, 'Jardim Domingos de Léo', 'jardim-domingos-de-leo', 'V1-D-521309'),
  (NULL::uuid, 'Jardim Edisom da Silva Lima', 'jardim-edisom-da-silva-lima', 'V1-D-533344'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-521311'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-555299'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-521312'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-521313'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-521314'),
  (NULL::uuid, 'Jardim Flamingo', 'jardim-flamingo', 'V1-D-521315'),
  (NULL::uuid, 'Jardim Flora Rica', 'jardim-flora-rica', 'V1-D-521316'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-553665'),
  (NULL::uuid, 'Jardim Fontanelli', 'jardim-fontanelli', 'V1-D-521318'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-521319'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-521320'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-521321'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-521322'),
  (NULL::uuid, 'Jardim Jequitibá', 'jardim-jequitiba', 'V1-D-521323'),
  (NULL::uuid, 'Jardim Lavínia', 'jardim-lavinia', 'V1-D-521324'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-521325'),
  (NULL::uuid, 'Jardim Marajá', 'jardim-maraja', 'V1-D-521326'),
  (NULL::uuid, 'Jardim Marajó', 'jardim-marajo', 'V1-D-521327'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-521329'),
  (NULL::uuid, 'Jardim Maria Izabel', 'jardim-maria-izabel', 'V1-D-521330'),
  (NULL::uuid, 'Jardim Maria Martha', 'jardim-maria-martha', 'V1-D-521331'),
  (NULL::uuid, 'Jardim Marília', 'jardim-marilia', 'V1-D-521332'),
  (NULL::uuid, 'Jardim Monte Castelo', 'jardim-monte-castelo', 'V1-D-521333'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-521334'),
  (NULL::uuid, 'Jardim Nacional', 'jardim-nacional', 'V1-D-521335'),
  (NULL::uuid, 'Jardim Nazareth', 'jardim-nazareth', 'V1-D-521336'),
  (NULL::uuid, 'Jardim Ohara', 'jardim-ohara', 'V1-D-521337'),
  (NULL::uuid, 'Jardim Parati', 'jardim-parati', 'V1-D-521340'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-521339'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-521342'),
  (NULL::uuid, 'Jardim Polyana', 'jardim-polyana', 'V1-D-521343'),
  (NULL::uuid, 'Jardim Portal do Sol', 'jardim-portal-do-sol', 'V1-D-521344'),
  (NULL::uuid, 'Jardim Presidente', 'jardim-presidente', 'V1-D-521345'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-521346'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-521307'),
  (NULL::uuid, 'Jardim Riviera', 'jardim-riviera', 'V1-D-521347'),
  (NULL::uuid, 'Jardim Sancho Floro da Costa', 'jardim-sancho-floro-da-costa', 'V1-D-533274'),
  (NULL::uuid, 'Jardim Santa Antonieta', 'jardim-santa-antonieta', 'V1-D-521348'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-521349'),
  (NULL::uuid, 'Jardim Santa Gertrudes', 'jardim-santa-gertrudes', 'V1-D-521350'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-521351'),
  (NULL::uuid, 'Jardim Santa Rosa (Padre Nóbrega)', 'jardim-santa-rosa-padre-nobrega', 'V1-D-551773'),
  (NULL::uuid, 'Jardim Sasazaki', 'jardim-sasazaki', 'V1-D-521357'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-521352'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521353'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-521354'),
  (NULL::uuid, 'Jardim São Geraldo', 'jardim-sao-geraldo', 'V1-D-521355'),
  (NULL::uuid, 'Jardim São Vicente de Paulo', 'jardim-sao-vicente-de-paulo', 'V1-D-521356'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-532865'),
  (NULL::uuid, 'Jardim Teotônio Vilela', 'jardim-teotonio-vilela', 'V1-D-521359'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-521360'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-521361'),
  (NULL::uuid, 'Jardim Verona', 'jardim-verona', 'V1-D-555300'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-521362'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-521363'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-521364'),
  (NULL::uuid, 'Jardim dos Lírios', 'jardim-dos-lirios', 'V1-D-521310'),
  (NULL::uuid, 'José Ferreira da Costa Júnior (Lácio)', 'jose-ferreira-da-costa-junior-lacio', 'V1-D-551767'),
  (NULL::uuid, 'Jóquei Clube', 'joquei-clube', 'V1-D-521365'),
  (NULL::uuid, 'Lorenzetti', 'lorenzetti', 'V1-D-521366'),
  (NULL::uuid, 'Loteamento Residencial Vale do Canaã', 'loteamento-residencial-vale-do-canaa', 'V1-D-537685'),
  (NULL::uuid, 'Luiz Homero Zaninotto', 'luiz-homero-zaninotto', 'V1-D-521368'),
  (NULL::uuid, 'Maria Paula', 'maria-paula', 'V1-D-521369'),
  (NULL::uuid, 'Mariana', 'mariana', 'V1-D-521370'),
  (NULL::uuid, 'Marília', 'marilia', 'V1-D-521371'),
  (NULL::uuid, 'Mirante', 'mirante', 'V1-D-521372'),
  (NULL::uuid, 'Montolar', 'montolar', 'V1-D-521373'),
  (NULL::uuid, 'Núcleo Habitacional Alcides Matiuzzi', 'nucleo-habitacional-alcides-matiuzzi', 'V1-D-521374'),
  (NULL::uuid, 'Núcleo Habitacional Castelo Branco', 'nucleo-habitacional-castelo-branco', 'V1-D-521375'),
  (NULL::uuid, 'Núcleo Habitacional Cecap', 'nucleo-habitacional-cecap', 'V1-D-521376'),
  (NULL::uuid, 'Núcleo Habitacional Chico Mendes', 'nucleo-habitacional-chico-mendes', 'V1-D-521377'),
  (NULL::uuid, 'Núcleo Habitacional Costa e Silva', 'nucleo-habitacional-costa-e-silva', 'V1-D-521378'),
  (NULL::uuid, 'Núcleo Habitacional Doutor Aniz Badra', 'nucleo-habitacional-doutor-aniz-badra', 'V1-D-521379'),
  (NULL::uuid, 'Núcleo Habitacional Doutor Fernando Mauro Pires Rocha', 'nucleo-habitacional-doutor-fernando-mauro-pires-rocha', 'V1-D-521380'),
  (NULL::uuid, 'Núcleo Habitacional Eliana Dias Mota', 'nucleo-habitacional-eliana-dias-mota', 'V1-D-521381'),
  (NULL::uuid, 'Núcleo Habitacional Helena Bernardes', 'nucleo-habitacional-helena-bernardes', 'V1-D-521382'),
  (NULL::uuid, 'Núcleo Habitacional Jardim Bela Vista', 'nucleo-habitacional-jardim-bela-vista', 'V1-D-521383'),
  (NULL::uuid, 'Núcleo Habitacional José Teruel Martinez', 'nucleo-habitacional-jose-teruel-martinez', 'V1-D-521384'),
  (NULL::uuid, 'Núcleo Habitacional Juscelino Kubitschek', 'nucleo-habitacional-juscelino-kubitschek', 'V1-D-521385'),
  (NULL::uuid, 'Núcleo Habitacional Maria Angélica Matos', 'nucleo-habitacional-maria-angelica-matos', 'V1-D-521386'),
  (NULL::uuid, 'Núcleo Habitacional Nova Marília', 'nucleo-habitacional-nova-marilia', 'V1-D-521387'),
  (NULL::uuid, 'Núcleo Habitacional Presidente Jânio da Silva Quadros', 'nucleo-habitacional-presidente-janio-da-silva-quadros', 'V1-D-521388'),
  (NULL::uuid, 'Palmeira', 'palmeira', 'V1-D-521389'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-521390'),
  (NULL::uuid, 'Parque Cecap Aeroporto', 'parque-cecap-aeroporto', 'V1-D-521391'),
  (NULL::uuid, 'Parque Nova Almeida', 'parque-nova-almeida', 'V1-D-521402'),
  (NULL::uuid, 'Parque Residencial Julieta', 'parque-residencial-julieta', 'V1-D-521403'),
  (NULL::uuid, 'Parque Residencial Novo Horizonte', 'parque-residencial-novo-horizonte', 'V1-D-521404'),
  (NULL::uuid, 'Parque Residencial Santa Gertrudes', 'parque-residencial-santa-gertrudes', 'V1-D-521405'),
  (NULL::uuid, 'Parque Serra Dourada', 'parque-serra-dourada', 'V1-D-521407'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-521406'),
  (NULL::uuid, 'Parque das Acácias', 'parque-das-acacias', 'V1-D-521392'),
  (NULL::uuid, 'Parque das Azaléias', 'parque-das-azaleias', 'V1-D-521393'),
  (NULL::uuid, 'Parque das Esmeraldas', 'parque-das-esmeraldas', 'V1-D-521395'),
  (NULL::uuid, 'Parque das Esmeraldas II', 'parque-das-esmeraldas-ii', 'V1-D-521396'),
  (NULL::uuid, 'Parque das Indústrias', 'parque-das-industrias', 'V1-D-521397'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-521398'),
  (NULL::uuid, 'Parque das Primaveras', 'parque-das-primaveras', 'V1-D-521399'),
  (NULL::uuid, 'Parque das Vivendas', 'parque-das-vivendas', 'V1-D-521400'),
  (NULL::uuid, 'Parque dos Ipês', 'parque-dos-ipes', 'V1-D-521401'),
  (NULL::uuid, 'Parque dos Sabiás (Padre Nóbrega)', 'parque-dos-sabias-padre-nobrega', 'V1-D-551771'),
  (NULL::uuid, 'Parque dos Sabiás II (Padre Nóbrega)', 'parque-dos-sabias-ii-padre-nobrega', 'V1-D-551772'),
  (NULL::uuid, 'Paulista', 'paulista', 'V1-D-521408'),
  (NULL::uuid, 'Pedro Pereira de Mesquita (Lácio)', 'pedro-pereira-de-mesquita-lacio', 'V1-D-551769'),
  (NULL::uuid, 'Por do Sol (Padre Nóbrega)', 'por-do-sol-padre-nobrega', 'V1-D-551774'),
  (NULL::uuid, 'Professor Antônio da Silva Penteado', 'professor-antonio-da-silva-penteado', 'V1-D-521410'),
  (NULL::uuid, 'Professor José Augusto da Silva Ribeiro', 'professor-jose-augusto-da-silva-ribeiro', 'V1-D-521411'),
  (NULL::uuid, 'Professora Liliana de Sousa Gonzaga', 'professora-liliana-de-sousa-gonzaga', 'V1-D-521412'),
  (NULL::uuid, 'Pólon', 'polon', 'V1-D-521409'),
  (NULL::uuid, 'Quarto Centenário', 'quarto-centenario', 'V1-D-521413'),
  (NULL::uuid, 'Realengo', 'realengo', 'V1-D-521414'),
  (NULL::uuid, 'Residencial Portal da Serra', 'residencial-portal-da-serra', 'V1-D-551869'),
  (NULL::uuid, 'Residencial Vale Verde', 'residencial-vale-verde', 'V1-D-521416'),
  (NULL::uuid, 'Residencial de Recreio Maria Izabel', 'residencial-de-recreio-maria-izabel', 'V1-D-521415'),
  (NULL::uuid, 'Rodolfo da Silva Costa', 'rodolfo-da-silva-costa', 'V1-D-521418'),
  (NULL::uuid, 'Saliola', 'saliola', 'V1-D-521420'),
  (NULL::uuid, 'Santa Lourdes', 'santa-lourdes', 'V1-D-521421'),
  (NULL::uuid, 'Santa Olívia', 'santa-olivia', 'V1-D-521422'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-521423'),
  (NULL::uuid, 'Sebastiana Seixas Dias Toffoli (Lácio)', 'sebastiana-seixas-dias-toffoli-lacio', 'V1-D-552210'),
  (NULL::uuid, 'Senador Salgado Filho', 'senador-salgado-filho', 'V1-D-521429'),
  (NULL::uuid, 'Somenzari', 'somenzari', 'V1-D-521439'),
  (NULL::uuid, 'Souza', 'souza', 'V1-D-521440'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-521425'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-521424'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-540307'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-521427'),
  (NULL::uuid, 'São Paulo', 'sao-paulo', 'V1-D-521428'),
  (NULL::uuid, 'Sítios de Recreio Cinquentenário', 'sitios-de-recreio-cinquentenario', 'V1-D-521431'),
  (NULL::uuid, 'Sítios de Recreio Céu Azul', 'sitios-de-recreio-ceu-azul', 'V1-D-521430'),
  (NULL::uuid, 'Sítios de Recreio Letícia (Padre Nóbrega)', 'sitios-de-recreio-leticia-padre-nobrega', 'V1-D-551777'),
  (NULL::uuid, 'Sítios de Recreio Morada do Sol', 'sitios-de-recreio-morada-do-sol', 'V1-D-521432'),
  (NULL::uuid, 'Sítios de Recreio Nascimento', 'sitios-de-recreio-nascimento', 'V1-D-521433'),
  (NULL::uuid, 'Sítios de Recreio Panambi', 'sitios-de-recreio-panambi', 'V1-D-521434'),
  (NULL::uuid, 'Sítios de Recreio Portal do Vale', 'sitios-de-recreio-portal-do-vale', 'V1-D-521435'),
  (NULL::uuid, 'Sítios de Recreio Recanto dos Nobres', 'sitios-de-recreio-recanto-dos-nobres', 'V1-D-521436'),
  (NULL::uuid, 'Sítios de Recreio Santa Carolina', 'sitios-de-recreio-santa-carolina', 'V1-D-521437'),
  (NULL::uuid, 'Sítios de Recreio Santa Gertrudes', 'sitios-de-recreio-santa-gertrudes', 'V1-D-521438'),
  (NULL::uuid, 'Sítios de Recreio Santa Rosa (Padre Nóbrega)', 'sitios-de-recreio-santa-rosa-padre-nobrega', 'V1-D-551779'),
  (NULL::uuid, 'Sítios de Recreio Shangrilá (Padre Nóbrega)', 'sitios-de-recreio-shangrila-padre-nobrega', 'V1-D-551778'),
  (NULL::uuid, 'Thereza Bassan de Argollo Ferrão', 'thereza-bassan-de-argollo-ferrao', 'V1-D-521441'),
  (NULL::uuid, 'Thomaz Mascaro', 'thomaz-mascaro', 'V1-D-535914'),
  (NULL::uuid, 'Vereador Eduardo Andrade Reis', 'vereador-eduardo-andrade-reis', 'V1-D-554699'),
  (NULL::uuid, 'Vila Coimbra', 'vila-coimbra', 'V1-D-521443'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-521444'),
  (NULL::uuid, 'Vila Operária Alimentação I', 'vila-operaria-alimentacao-i', 'V1-D-521445'),
  (NULL::uuid, 'Vila Operária Alimentação II', 'vila-operaria-alimentacao-ii', 'V1-D-521446'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-521447'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-521448'),
  (NULL::uuid, 'Villa Flora', 'villa-flora', 'V1-D-553234')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marinópolis', 'SP', 'marinopolis', 'V1-C-109349', 3529104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535823')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Martinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Martinópolis', 'SP', 'martinopolis', 'V1-C-109353', 3529203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535816'),
  (NULL::uuid, 'Laranja Doce', 'laranja-doce', 'V1-D-537884'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490814')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Matão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Matão', 'SP', 'matao', 'V1-C-109354', 3529302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto', 'alto', 'V1-D-521449'),
  (NULL::uuid, 'Azulville I', 'azulville-i', 'V1-D-549411'),
  (NULL::uuid, 'Azulville II', 'azulville-ii', 'V1-D-549412'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-521450'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-521451'),
  (NULL::uuid, 'Bussola', 'bussola', 'V1-D-521452'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521453'),
  (NULL::uuid, 'Conjunto Residencial João Vital', 'conjunto-residencial-joao-vital', 'V1-D-521454'),
  (NULL::uuid, 'Distrito Industrial Adolfo Baldan', 'distrito-industrial-adolfo-baldan', 'V1-D-521455'),
  (NULL::uuid, 'IV Centenário', 'iv-centenario', 'V1-D-521457'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-521458'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521460'),
  (NULL::uuid, 'Jardim Ballista', 'jardim-ballista', 'V1-D-521461'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-521462'),
  (NULL::uuid, 'Jardim Buscardi', 'jardim-buscardi', 'V1-D-521463'),
  (NULL::uuid, 'Jardim Cambuí', 'jardim-cambui', 'V1-D-521481'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-537739'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-521468'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-521469'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-555295'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-521473'),
  (NULL::uuid, 'Jardim Paraíso II', 'jardim-paraiso-ii', 'V1-D-521474'),
  (NULL::uuid, 'Jardim Paraíso III', 'jardim-paraiso-iii', 'V1-D-521475'),
  (NULL::uuid, 'Jardim Pereira', 'jardim-pereira', 'V1-D-521476'),
  (NULL::uuid, 'Jardim Popular', 'jardim-popular', 'V1-D-521477'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-521478'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-549433'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-521479'),
  (NULL::uuid, 'Jardim Senhor Bom Jesus', 'jardim-senhor-bom-jesus', 'V1-D-537738'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-521480'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-521467'),
  (NULL::uuid, 'Nova Cidade', 'nova-cidade', 'V1-D-521483'),
  (NULL::uuid, 'Nova Matão', 'nova-matao', 'V1-D-521484'),
  (NULL::uuid, 'Park Aliança', 'park-alianca', 'V1-D-521485'),
  (NULL::uuid, 'Park do Imperador', 'park-do-imperador', 'V1-D-521486'),
  (NULL::uuid, 'Parque Mônaco', 'parque-monaco', 'V1-D-555273'),
  (NULL::uuid, 'Parque Petrópolis', 'parque-petropolis', 'V1-D-555274'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-555294'),
  (NULL::uuid, 'Parque dos Ipês', 'parque-dos-ipes', 'V1-D-555272'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-548718'),
  (NULL::uuid, 'Portal Terra da Saudade', 'portal-terra-da-saudade', 'V1-D-555296'),
  (NULL::uuid, 'Portal da Baronesa', 'portal-da-baronesa', 'V1-D-550686'),
  (NULL::uuid, 'Recanto dos Pinheiros', 'recanto-dos-pinheiros', 'V1-D-521487'),
  (NULL::uuid, 'Residencial Beniamino Cadioli', 'residencial-beniamino-cadioli', 'V1-D-546486'),
  (NULL::uuid, 'Residencial Maria Cândida', 'residencial-maria-candida', 'V1-D-543667'),
  (NULL::uuid, 'Residencial Monte Carlo', 'residencial-monte-carlo', 'V1-D-521459'),
  (NULL::uuid, 'Residencial Olivio Benassi', 'residencial-olivio-benassi', 'V1-D-521490'),
  (NULL::uuid, 'Residencial Orminda Bottura Benassi', 'residencial-orminda-bottura-benassi', 'V1-D-553741'),
  (NULL::uuid, 'Residencial São Gabriel', 'residencial-sao-gabriel', 'V1-D-555297'),
  (NULL::uuid, 'Residencial Trolli', 'residencial-trolli', 'V1-D-555302'),
  (NULL::uuid, 'Residencial Valerio Morandi', 'residencial-valerio-morandi', 'V1-D-555275'),
  (NULL::uuid, 'Residencial Villa de Cappri', 'residencial-villa-de-cappri', 'V1-D-555271'),
  (NULL::uuid, 'Residencial das Acácias', 'residencial-das-acacias', 'V1-D-521464'),
  (NULL::uuid, 'Silvania', 'silvania', 'V1-D-521493'),
  (NULL::uuid, 'São Lourenço do Turvo', 'sao-lourenco-do-turvo', 'V1-D-550642'),
  (NULL::uuid, 'Toriba', 'toriba', 'V1-D-521494'),
  (NULL::uuid, 'Vila Cardim', 'vila-cardim', 'V1-D-521495'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-521496'),
  (NULL::uuid, 'Vila Jandira', 'vila-jandira', 'V1-D-521497'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-521498'),
  (NULL::uuid, 'Vila Mariani', 'vila-mariani', 'V1-D-521499'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-521501'),
  (NULL::uuid, 'Villa Romana', 'villa-romana', 'V1-D-550409'),
  (NULL::uuid, 'Vivelândia', 'vivelandia', 'V1-D-521502')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mauá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mauá', 'SP', 'maua', 'V1-C-109355', 3529401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-521503'),
  (NULL::uuid, 'Capuava', 'capuava', 'V1-D-521504'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-529286'),
  (NULL::uuid, 'Chácara Maria Aparecida', 'chacara-maria-aparecida', 'V1-D-529226'),
  (NULL::uuid, 'Chácara Maria Francisca', 'chacara-maria-francisca', 'V1-D-529227'),
  (NULL::uuid, 'Chácara São Braz', 'chacara-sao-braz', 'V1-D-537786'),
  (NULL::uuid, 'Chácara São Lucido', 'chacara-sao-lucido', 'V1-D-529239'),
  (NULL::uuid, 'Chácara do Carneiro', 'chacara-do-carneiro', 'V1-D-554221'),
  (NULL::uuid, 'Contry Park', 'contry-park', 'V1-D-530256'),
  (NULL::uuid, 'Fazenda Oratório', 'fazenda-oratorio', 'V1-D-529240'),
  (NULL::uuid, 'Jardim Adelina', 'jardim-adelina', 'V1-D-521505'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-521506'),
  (NULL::uuid, 'Jardim Aracy', 'jardim-aracy', 'V1-D-540449'),
  (NULL::uuid, 'Jardim Araguaia', 'jardim-araguaia', 'V1-D-521507'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-521508'),
  (NULL::uuid, 'Jardim Bom Recanto', 'jardim-bom-recanto', 'V1-D-521510'),
  (NULL::uuid, 'Jardim Bógus', 'jardim-bogus', 'V1-D-521509'),
  (NULL::uuid, 'Jardim Camargo', 'jardim-camargo', 'V1-D-529310'),
  (NULL::uuid, 'Jardim Camila', 'jardim-camila', 'V1-D-521511'),
  (NULL::uuid, 'Jardim Campo Verde', 'jardim-campo-verde', 'V1-D-521512'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-521513'),
  (NULL::uuid, 'Jardim Cerqueira Leite', 'jardim-cerqueira-leite', 'V1-D-529229'),
  (NULL::uuid, 'Jardim Coimbra', 'jardim-coimbra', 'V1-D-521514'),
  (NULL::uuid, 'Jardim Columbia', 'jardim-columbia', 'V1-D-521515'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-521516'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-530244'),
  (NULL::uuid, 'Jardim Elizabeth', 'jardim-elizabeth', 'V1-D-529225'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-521517'),
  (NULL::uuid, 'Jardim Estrela', 'jardim-estrela', 'V1-D-521518'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-529231'),
  (NULL::uuid, 'Jardim Guapituba', 'jardim-guapituba', 'V1-D-521519'),
  (NULL::uuid, 'Jardim Haydee', 'jardim-haydee', 'V1-D-521520'),
  (NULL::uuid, 'Jardim Hélida', 'jardim-helida', 'V1-D-529238'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-521521'),
  (NULL::uuid, 'Jardim Itapark Novo', 'jardim-itapark-novo', 'V1-D-521523'),
  (NULL::uuid, 'Jardim Itapark Velho', 'jardim-itapark-velho', 'V1-D-521522'),
  (NULL::uuid, 'Jardim Itapeva', 'jardim-itapeva', 'V1-D-521524'),
  (NULL::uuid, 'Jardim Kennedy', 'jardim-kennedy', 'V1-D-492541'),
  (NULL::uuid, 'Jardim Luzitano', 'jardim-luzitano', 'V1-D-521526'),
  (NULL::uuid, 'Jardim Maria Aparecida', 'jardim-maria-aparecida', 'V1-D-549016'),
  (NULL::uuid, 'Jardim Maria Eneida', 'jardim-maria-eneida', 'V1-D-550016'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-521528'),
  (NULL::uuid, 'Jardim Mauá', 'jardim-maua', 'V1-D-521529'),
  (NULL::uuid, 'Jardim Miranda D''Aviz', 'jardim-miranda-daviz', 'V1-D-521530'),
  (NULL::uuid, 'Jardim Nilza Miranda', 'jardim-nilza-miranda', 'V1-D-537788'),
  (NULL::uuid, 'Jardim Olinda', 'jardim-olinda', 'V1-D-521531'),
  (NULL::uuid, 'Jardim Oratório', 'jardim-oratorio', 'V1-D-529232'),
  (NULL::uuid, 'Jardim Pajussara', 'jardim-pajussara', 'V1-D-549017'),
  (NULL::uuid, 'Jardim Paranavaí', 'jardim-paranavai', 'V1-D-521533'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-521534'),
  (NULL::uuid, 'Jardim Pedroso', 'jardim-pedroso', 'V1-D-521535'),
  (NULL::uuid, 'Jardim Pilar', 'jardim-pilar', 'V1-D-521536'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-521537'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-521538'),
  (NULL::uuid, 'Jardim Quarto Centenário', 'jardim-quarto-centenario', 'V1-D-521539'),
  (NULL::uuid, 'Jardim Rosina', 'jardim-rosina', 'V1-D-521540'),
  (NULL::uuid, 'Jardim Sampaio Vidal', 'jardim-sampaio-vidal', 'V1-D-521541'),
  (NULL::uuid, 'Jardim Santa Lídia', 'jardim-santa-lidia', 'V1-D-521542'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-554254'),
  (NULL::uuid, 'Jardim Santista', 'jardim-santista', 'V1-D-521543'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521544'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-521545'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-529236'),
  (NULL::uuid, 'Jardim São Jorge do Guapituba', 'jardim-sao-jorge-do-guapituba', 'V1-D-521546'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-521547'),
  (NULL::uuid, 'Jardim São Judas', 'jardim-sao-judas', 'V1-D-521548'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-521549'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-521550'),
  (NULL::uuid, 'Jardim Sílvia Maria', 'jardim-silvia-maria', 'V1-D-521551'),
  (NULL::uuid, 'Jardim Sônia Maria', 'jardim-sonia-maria', 'V1-D-521552'),
  (NULL::uuid, 'Jardim Taquarussu', 'jardim-taquarussu', 'V1-D-521553'),
  (NULL::uuid, 'Jardim Zaira', 'jardim-zaira', 'V1-D-521554'),
  (NULL::uuid, 'Jardim Éden', 'jardim-eden', 'V1-D-529224'),
  (NULL::uuid, 'Loteamento Industrial Coral', 'loteamento-industrial-coral', 'V1-D-529230'),
  (NULL::uuid, 'Matriz', 'matriz', 'V1-D-521555'),
  (NULL::uuid, 'Núcleo Cincinato Braga', 'nucleo-cincinato-braga', 'V1-D-554751'),
  (NULL::uuid, 'Núcleo Dr. Carlos de Campos', 'nucleo-dr-carlos-de-campos', 'V1-D-555073'),
  (NULL::uuid, 'Núcleo Dr. Sampaio Vidal', 'nucleo-dr-sampaio-vidal', 'V1-D-555012'),
  (NULL::uuid, 'Núcleo Sampaio Vidal', 'nucleo-sampaio-vidal', 'V1-D-555632'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-521556'),
  (NULL::uuid, 'Parque Bandeirantes', 'parque-bandeirantes', 'V1-D-521557'),
  (NULL::uuid, 'Parque Boa Esperança', 'parque-boa-esperanca', 'V1-D-521558'),
  (NULL::uuid, 'Parque Idel', 'parque-idel', 'V1-D-549015'),
  (NULL::uuid, 'Parque São Vicente', 'parque-sao-vicente', 'V1-D-521560'),
  (NULL::uuid, 'Parque das Américas', 'parque-das-americas', 'V1-D-521559'),
  (NULL::uuid, 'Recanto Vital Brasil', 'recanto-vital-brasil', 'V1-D-530257'),
  (NULL::uuid, 'Sertãozinho', 'sertaozinho', 'V1-D-530254'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-521527'),
  (NULL::uuid, 'Sítio Bela Vista', 'sitio-bela-vista', 'V1-D-529228'),
  (NULL::uuid, 'Sítio Taquarassu', 'sitio-taquarassu', 'V1-D-529234'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-521562'),
  (NULL::uuid, 'Vila Ana', 'vila-ana', 'V1-D-529235'),
  (NULL::uuid, 'Vila Ana Maria', 'vila-ana-maria', 'V1-D-521563'),
  (NULL::uuid, 'Vila Assis Brasil', 'vila-assis-brasil', 'V1-D-521564'),
  (NULL::uuid, 'Vila Augusto', 'vila-augusto', 'V1-D-521565'),
  (NULL::uuid, 'Vila Bocaina', 'vila-bocaina', 'V1-D-521566'),
  (NULL::uuid, 'Vila Carlina', 'vila-carlina', 'V1-D-521567'),
  (NULL::uuid, 'Vila Correia', 'vila-correia', 'V1-D-521568'),
  (NULL::uuid, 'Vila Dirce', 'vila-dirce', 'V1-D-521569'),
  (NULL::uuid, 'Vila Emílio', 'vila-emilio', 'V1-D-521570'),
  (NULL::uuid, 'Vila Falchi', 'vila-falchi', 'V1-D-521571'),
  (NULL::uuid, 'Vila Feital', 'vila-feital', 'V1-D-521572'),
  (NULL::uuid, 'Vila Flórida', 'vila-florida', 'V1-D-521573'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-521574'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-521575'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-521576'),
  (NULL::uuid, 'Vila João Ramalho', 'vila-joao-ramalho', 'V1-D-521577'),
  (NULL::uuid, 'Vila Lisboa', 'vila-lisboa', 'V1-D-521578'),
  (NULL::uuid, 'Vila Magini', 'vila-magini', 'V1-D-521579'),
  (NULL::uuid, 'Vila Mercedes', 'vila-mercedes', 'V1-D-521580'),
  (NULL::uuid, 'Vila Morelli', 'vila-morelli', 'V1-D-521581'),
  (NULL::uuid, 'Vila Nossa Senhora das Vitórias', 'vila-nossa-senhora-das-vitorias', 'V1-D-521583'),
  (NULL::uuid, 'Vila Nova Canaã', 'vila-nova-canaa', 'V1-D-530391'),
  (NULL::uuid, 'Vila Nova Mauá', 'vila-nova-maua', 'V1-D-521584'),
  (NULL::uuid, 'Vila Noêmia', 'vila-noemia', 'V1-D-521582'),
  (NULL::uuid, 'Vila Oratório', 'vila-oratorio', 'V1-D-555118'),
  (NULL::uuid, 'Vila Pereira', 'vila-pereira', 'V1-D-521585'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-529223'),
  (NULL::uuid, 'Vila Santa Cecília', 'vila-santa-cecilia', 'V1-D-521586'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-521587'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-521589'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-521588'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-529237'),
  (NULL::uuid, 'Vila Tavares', 'vila-tavares', 'V1-D-521590'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-490778'),
  (NULL::uuid, 'Várzea Capitão João', 'varzea-capitao-joao', 'V1-D-555660')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mendonça/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mendonça', 'SP', 'mendonca', 'V1-C-109356', 3529500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535718')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Meridiano/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Meridiano', 'SP', 'meridiano', 'V1-C-109357', 3529609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535758')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mesópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mesópolis', 'SP', 'mesopolis', 'V1-C-109358', 3529658, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537629')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529658
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Miguelópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Miguelópolis', 'SP', 'miguelopolis', 'V1-C-109359', 3529708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537630')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mineiros do Tietê/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mineiros do Tietê', 'SP', 'mineiros-do-tiete', 'V1-C-109360', 3529807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535696')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Miracatu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Miracatu', 'SP', 'miracatu', 'V1-C-109362', 3529906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531712'),
  (NULL::uuid, 'Oliveira Barros', 'oliveira-barros', 'V1-D-548988'),
  (NULL::uuid, 'Panelas', 'panelas', 'V1-D-492544')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3529906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mira Estrela/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mira Estrela', 'SP', 'mira-estrela', 'V1-C-109361', 3530003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535760')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mirandópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirandópolis', 'SP', 'mirandopolis', 'V1-C-109364', 3530102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535631'),
  (NULL::uuid, 'Primeira Aliança', 'primeira-alianca', 'V1-D-537905'),
  (NULL::uuid, 'Segunda Aliança', 'segunda-alianca', 'V1-D-537906')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mirante do Paranapanema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirante do Paranapanema', 'SP', 'mirante-do-paranapanema', 'V1-C-109365', 3530201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535817')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

