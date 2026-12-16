-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Ourizona/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ourizona', 'PR', 'ourizona', 'V1-C-106392', 4117404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532655')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ouro Verde do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ouro Verde do Oeste', 'PR', 'ouro-verde-do-oeste', 'V1-C-106393', 4117453, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532656')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117453
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paiçandu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paiçandu', 'PR', 'paicandu', 'V1-C-106396', 4117503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-492160'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532657'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-492154'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-492161'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-492199'),
  (NULL::uuid, 'Jardim Bela Vista II', 'jardim-bela-vista-ii', 'V1-D-492825'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-492156'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-492155'),
  (NULL::uuid, 'Jardim Catedral', 'jardim-catedral', 'V1-D-492158'),
  (NULL::uuid, 'Jardim Colegial', 'jardim-colegial', 'V1-D-492153'),
  (NULL::uuid, 'Jardim Itaipu II', 'jardim-itaipu-ii', 'V1-D-492152'),
  (NULL::uuid, 'Jardim João Gerotto', 'jardim-joao-gerotto', 'V1-D-491244'),
  (NULL::uuid, 'Jardim João Paulo 2', 'jardim-joao-paulo-2', 'V1-D-492824'),
  (NULL::uuid, 'Jardim Monte Carmelo', 'jardim-monte-carmelo', 'V1-D-492157'),
  (NULL::uuid, 'Jardim Monte Cristo', 'jardim-monte-cristo', 'V1-D-492823'),
  (NULL::uuid, 'Jardim Novo Centro', 'jardim-novo-centro', 'V1-D-491448'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-492151'),
  (NULL::uuid, 'Jardim Pioneiros', 'jardim-pioneiros', 'V1-D-492822'),
  (NULL::uuid, 'Jardim Santa Luzia III', 'jardim-santa-luzia-iii', 'V1-D-492198'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-492197'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-492821'),
  (NULL::uuid, 'Água Boa', 'agua-boa', 'V1-D-492159')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmas', 'PR', 'palmas', 'V1-C-106401', 4117602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532658')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmeira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmeira', 'PR', 'palmeira', 'V1-C-106402', 4117701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532659'),
  (NULL::uuid, 'Queimados', 'queimados', 'V1-D-541460')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmital/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmital', 'PR', 'palmital', 'V1-C-106407', 4117800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497036')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palotina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palotina', 'PR', 'palotina', 'V1-C-106410', 4117909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532660')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paraíso do Norte/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paraíso do Norte', 'PR', 'paraiso-do-norte', 'V1-C-106414', 4118006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532661')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranacity/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranacity', 'PR', 'paranacity', 'V1-C-106416', 4118105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532662')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranaguá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranaguá', 'PR', 'paranagua', 'V1-C-106418', 4118204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '29 de Julho', '29-de-julho', 'V1-D-509755'),
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-509705'),
  (NULL::uuid, 'Alto São Sebastião', 'alto-sao-sebastiao', 'V1-D-509707'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-509708'),
  (NULL::uuid, 'Bockmann', 'bockmann', 'V1-D-509709'),
  (NULL::uuid, 'Campo Grande', 'campo-grande', 'V1-D-509710'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497035'),
  (NULL::uuid, 'Centro Histórico', 'centro-historico', 'V1-D-509711'),
  (NULL::uuid, 'Conjunto Nilson Neves', 'conjunto-nilson-neves', 'V1-D-509712'),
  (NULL::uuid, 'Conjunto Residencial Moradias Porto Seguro', 'conjunto-residencial-moradias-porto-seguro', 'V1-D-550835'),
  (NULL::uuid, 'Conjunto Residencial Prefeito Cominese', 'conjunto-residencial-prefeito-cominese', 'V1-D-509713'),
  (NULL::uuid, 'Correia Velho', 'correia-velho', 'V1-D-509714'),
  (NULL::uuid, 'Costeira', 'costeira', 'V1-D-509715'),
  (NULL::uuid, 'Divinéia', 'divineia', 'V1-D-509718'),
  (NULL::uuid, 'Dom Pedro II', 'dom-pedro-ii', 'V1-D-509719'),
  (NULL::uuid, 'Eldorado', 'eldorado', 'V1-D-509720'),
  (NULL::uuid, 'Emboguaçu', 'emboguacu', 'V1-D-509721'),
  (NULL::uuid, 'Estradinha', 'estradinha', 'V1-D-509722'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-509723'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-509725'),
  (NULL::uuid, 'Jardim Araçá', 'jardim-araca', 'V1-D-509726'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-529379'),
  (NULL::uuid, 'Jardim Guaraituba', 'jardim-guaraituba', 'V1-D-509728'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-530723'),
  (NULL::uuid, 'Jardim Jacarandá', 'jardim-jacaranda', 'V1-D-491191'),
  (NULL::uuid, 'Jardim Ouro Fino', 'jardim-ouro-fino', 'V1-D-541411'),
  (NULL::uuid, 'Jardim Paranaguá', 'jardim-paranagua', 'V1-D-509729'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-529374'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-509730'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-550845'),
  (NULL::uuid, 'João Gualberto', 'joao-gualberto', 'V1-D-509732'),
  (NULL::uuid, 'Leblon', 'leblon', 'V1-D-509733'),
  (NULL::uuid, 'Loteamento Yamaguchi', 'loteamento-yamaguchi', 'V1-D-550834'),
  (NULL::uuid, 'Oceania', 'oceania', 'V1-D-509734'),
  (NULL::uuid, 'Padre Jackson', 'padre-jackson', 'V1-D-509735'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-509736'),
  (NULL::uuid, 'Parque Agari', 'parque-agari', 'V1-D-509737'),
  (NULL::uuid, 'Parque São João', 'parque-sao-joao', 'V1-D-509738'),
  (NULL::uuid, 'Ponta do Caju', 'ponta-do-caju', 'V1-D-509739'),
  (NULL::uuid, 'Porto dos Padres', 'porto-dos-padres', 'V1-D-509740'),
  (NULL::uuid, 'Raia', 'raia', 'V1-D-509741'),
  (NULL::uuid, 'Rocio', 'rocio', 'V1-D-509742'),
  (NULL::uuid, 'Serraria do Rocha', 'serraria-do-rocha', 'V1-D-509746'),
  (NULL::uuid, 'Tuiuti', 'tuiuti', 'V1-D-509747'),
  (NULL::uuid, 'Vila Alboitt', 'vila-alboitt', 'V1-D-509706'),
  (NULL::uuid, 'Vila Cruzeiro', 'vila-cruzeiro', 'V1-D-509716'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-509750'),
  (NULL::uuid, 'Vila Guadalupe', 'vila-guadalupe', 'V1-D-509727'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-509751'),
  (NULL::uuid, 'Vila Horizonte', 'vila-horizonte', 'V1-D-490987'),
  (NULL::uuid, 'Vila Itiberê', 'vila-itibere', 'V1-D-509724'),
  (NULL::uuid, 'Vila Paranaguá', 'vila-paranagua', 'V1-D-509752'),
  (NULL::uuid, 'Vila Portuaria', 'vila-portuaria', 'V1-D-509753'),
  (NULL::uuid, 'Vila Rute', 'vila-rute', 'V1-D-509754'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-509745'),
  (NULL::uuid, 'Vila do Caic', 'vila-do-caic', 'V1-D-530725'),
  (NULL::uuid, 'Vila do Povo', 'vila-do-povo', 'V1-D-529354'),
  (NULL::uuid, 'Vila dos Comerciários', 'vila-dos-comerciarios', 'V1-D-509749')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranapoema/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranapoema', 'PR', 'paranapoema', 'V1-C-106419', 4118303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532663')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranavaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranavaí', 'PR', 'paranavai', 'V1-C-106420', 4118402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-509756'),
  (NULL::uuid, 'Chácaras Jaraguá', 'chacaras-jaragua', 'V1-D-548937'),
  (NULL::uuid, 'Conjunto Dona Josefa', 'conjunto-dona-josefa', 'V1-D-509757'),
  (NULL::uuid, 'Conjunto Habitacional Sumaré (Sumaré)', 'conjunto-habitacional-sumare-sumare', 'V1-D-548930'),
  (NULL::uuid, 'Distrito Industrial (Sumaré)', 'distrito-industrial-sumare', 'V1-D-548928'),
  (NULL::uuid, 'Distrito Sumaré (Sumaré)', 'distrito-sumare-sumare', 'V1-D-548927'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-509758'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-509759'),
  (NULL::uuid, 'Jardim Alvorada do Sul', 'jardim-alvorada-do-sul', 'V1-D-509760'),
  (NULL::uuid, 'Jardim Alvorada do Sul I', 'jardim-alvorada-do-sul-i', 'V1-D-509761'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-509763'),
  (NULL::uuid, 'Jardim André Luiz', 'jardim-andre-luiz', 'V1-D-509764'),
  (NULL::uuid, 'Jardim Asa Branca', 'jardim-asa-branca', 'V1-D-509766'),
  (NULL::uuid, 'Jardim Avaré', 'jardim-avare', 'V1-D-509767'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-509769'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-509771'),
  (NULL::uuid, 'Jardim Campo Grande', 'jardim-campo-grande', 'V1-D-509772'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-509773'),
  (NULL::uuid, 'Jardim Curitiba', 'jardim-curitiba', 'V1-D-509775'),
  (NULL::uuid, 'Jardim Ereni (Sumaré)', 'jardim-ereni-sumare', 'V1-D-548929'),
  (NULL::uuid, 'Jardim Estrela', 'jardim-estrela', 'V1-D-509777'),
  (NULL::uuid, 'Jardim Farropilha', 'jardim-farropilha', 'V1-D-509779'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-509780'),
  (NULL::uuid, 'Jardim Ibirapuera', 'jardim-ibirapuera', 'V1-D-509783'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-509784'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-509786'),
  (NULL::uuid, 'Jardim Jequetibá', 'jardim-jequetiba', 'V1-D-548908'),
  (NULL::uuid, 'Jardim Maravilha', 'jardim-maravilha', 'V1-D-509793'),
  (NULL::uuid, 'Jardim Marcela', 'jardim-marcela', 'V1-D-509794'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-509795'),
  (NULL::uuid, 'Jardim Monções', 'jardim-moncoes', 'V1-D-509798'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-552095'),
  (NULL::uuid, 'Jardim Nakamura', 'jardim-nakamura', 'V1-D-509802'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-509803'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-509805'),
  (NULL::uuid, 'Jardim Novo Ouro Branco', 'jardim-novo-ouro-branco', 'V1-D-548936'),
  (NULL::uuid, 'Jardim Ouro Branco', 'jardim-ouro-branco', 'V1-D-509806'),
  (NULL::uuid, 'Jardim Oásis', 'jardim-oasis', 'V1-D-552094'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-509808'),
  (NULL::uuid, 'Jardim Paranavaí', 'jardim-paranavai', 'V1-D-509810'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-509809'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-509811'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-509813'),
  (NULL::uuid, 'Jardim Prudente', 'jardim-prudente', 'V1-D-509814'),
  (NULL::uuid, 'Jardim Renata', 'jardim-renata', 'V1-D-509815'),
  (NULL::uuid, 'Jardim San Fernando', 'jardim-san-fernando', 'V1-D-548906'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-509816'),
  (NULL::uuid, 'Jardim Santa Eugênia', 'jardim-santa-eugenia', 'V1-D-509817'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-509821'),
  (NULL::uuid, 'Jardim Satélite', 'jardim-satelite', 'V1-D-509827'),
  (NULL::uuid, 'Jardim Simara', 'jardim-simara', 'V1-D-509828'),
  (NULL::uuid, 'Jardim Simoni I', 'jardim-simoni-i', 'V1-D-530576'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-509822'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-509824'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-509823'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-509825'),
  (NULL::uuid, 'Jardim Vania', 'jardim-vania', 'V1-D-509833'),
  (NULL::uuid, 'Jardim Vera Cruz', 'jardim-vera-cruz', 'V1-D-509834'),
  (NULL::uuid, 'Jardim Videira', 'jardim-videira', 'V1-D-509835'),
  (NULL::uuid, 'Jardim das Américas (Sumaré)', 'jardim-das-americas-sumare', 'V1-D-548931'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-548905'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-554733'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-509776'),
  (NULL::uuid, 'Parque Marumbi', 'parque-marumbi', 'V1-D-548909'),
  (NULL::uuid, 'Parque Morumbi', 'parque-morumbi', 'V1-D-509837'),
  (NULL::uuid, 'Residencial Fazenda Simone', 'residencial-fazenda-simone', 'V1-D-548907'),
  (NULL::uuid, 'Vila Alta', 'vila-alta', 'V1-D-509839'),
  (NULL::uuid, 'Vila Argus', 'vila-argus', 'V1-D-509840'),
  (NULL::uuid, 'Vila City', 'vila-city', 'V1-D-509841'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-509843'),
  (NULL::uuid, 'Vila Prudêncio', 'vila-prudencio', 'V1-D-509844'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-509845'),
  (NULL::uuid, 'Vila Terezinha', 'vila-terezinha', 'V1-D-548938'),
  (NULL::uuid, 'Vila Yara', 'vila-yara', 'V1-D-509846')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pato Bragado/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pato Bragado', 'PR', 'pato-bragado', 'V1-C-106426', 4118451, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532664')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118451
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pato Branco/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pato Branco', 'PR', 'pato-branco', 'V1-C-106427', 4118501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-509847'),
  (NULL::uuid, 'Alto da Glória', 'alto-da-gloria', 'V1-D-549670'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-509848'),
  (NULL::uuid, 'Amadori', 'amadori', 'V1-D-509849'),
  (NULL::uuid, 'Anchieta', 'anchieta', 'V1-D-509850'),
  (NULL::uuid, 'Baixada', 'baixada', 'V1-D-509851'),
  (NULL::uuid, 'Bancários', 'bancarios', 'V1-D-509852'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-509853'),
  (NULL::uuid, 'Bonatto', 'bonatto', 'V1-D-509854'),
  (NULL::uuid, 'Bortot', 'bortot', 'V1-D-509855'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-509856'),
  (NULL::uuid, 'Cadorin', 'cadorin', 'V1-D-509857'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-509858'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-509860'),
  (NULL::uuid, 'Dal'' Ross', 'dal-ross', 'V1-D-509862'),
  (NULL::uuid, 'Encruzilhada', 'encruzilhada', 'V1-D-553349'),
  (NULL::uuid, 'Fraron', 'fraron', 'V1-D-509861'),
  (NULL::uuid, 'Gralha Azul', 'gralha-azul', 'V1-D-549669'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-509863'),
  (NULL::uuid, 'Jardim Floresta', 'jardim-floresta', 'V1-D-549662'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-509865'),
  (NULL::uuid, 'Jardim das Américas', 'jardim-das-americas', 'V1-D-509864'),
  (NULL::uuid, 'La Salle', 'la-salle', 'V1-D-509866'),
  (NULL::uuid, 'Menino Deus', 'menino-deus', 'V1-D-509867'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-509859'),
  (NULL::uuid, 'Novo Horizonte', 'novo-horizonte', 'V1-D-509869'),
  (NULL::uuid, 'Pagnoncelli', 'pagnoncelli', 'V1-D-509870'),
  (NULL::uuid, 'Parque do Som', 'parque-do-som', 'V1-D-549652'),
  (NULL::uuid, 'Parzianello', 'parzianello', 'V1-D-509871'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-509872'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-509873'),
  (NULL::uuid, 'Planalto', 'planalto', 'V1-D-509874'),
  (NULL::uuid, 'Sambugaro', 'sambugaro', 'V1-D-509875'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-509876'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-509877'),
  (NULL::uuid, 'Sudoeste', 'sudoeste', 'V1-D-509881'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-509878'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-549657'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-549671'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-553029'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-509879'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-509880'),
  (NULL::uuid, 'Trevo da Guarany', 'trevo-da-guarany', 'V1-D-509882'),
  (NULL::uuid, 'Veneza', 'veneza', 'V1-D-549653'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-509884'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-509885')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paula Freitas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paula Freitas', 'PR', 'paula-freitas', 'V1-C-106430', 4118600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532665'),
  (NULL::uuid, 'Rondinha', 'rondinha', 'V1-D-550431')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulo Frontin/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulo Frontin', 'PR', 'paulo-frontin', 'V1-C-106432', 4118709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532666')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Peabiru/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Peabiru', 'PR', 'peabiru', 'V1-C-106433', 4118808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532667')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Perobal/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Perobal', 'PR', 'perobal', 'V1-C-106438', 4118857, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531784')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118857
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pérola/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pérola', 'PR', 'perola', 'V1-C-106439', 4118907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532668')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4118907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pérola d'Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pérola d''Oeste', 'PR', 'perola-doeste', 'V1-C-106440', 4119004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532669')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piên/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piên', 'PR', 'pien', 'V1-C-106443', 4119103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campina dos Maias', 'campina-dos-maias', 'V1-D-543364'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531785'),
  (NULL::uuid, 'Lajeado', 'lajeado', 'V1-D-542265'),
  (NULL::uuid, 'Trigolândia', 'trigolandia', 'V1-D-542264')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119103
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

-- Pinhalão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhalão', 'PR', 'pinhalao', 'V1-C-106448', 4119202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532670'),
  (NULL::uuid, 'Sul Mineira', 'sul-mineira', 'V1-D-492373')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinhal de São Bento/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhal de São Bento', 'PR', 'pinhal-de-sao-bento', 'V1-C-106446', 4119251, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533235')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119251
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinhão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhão', 'PR', 'pinhao', 'V1-C-106454', 4119301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532671')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piraí do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piraí do Sul', 'PR', 'pirai-do-sul', 'V1-C-106458', 4119400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532672')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119400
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

-- Pitanga/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pitanga', 'PR', 'pitanga', 'V1-C-106462', 4119608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532673'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-541932')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pitangueiras/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pitangueiras', 'PR', 'pitangueiras', 'V1-C-106463', 4119657, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532674')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119657
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Planaltina do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Planaltina do Paraná', 'PR', 'planaltina-do-parana', 'V1-C-106465', 4119707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532675')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Planalto/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Planalto', 'PR', 'planalto', 'V1-C-106466', 4119806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532676')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ponta Grossa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ponta Grossa', 'PR', 'ponta-grossa', 'V1-C-106471', 4119905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Ana Rita', 'ana-rita', 'V1-D-492925'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-510127'),
  (NULL::uuid, 'Cará-cará', 'cara-cara', 'V1-D-510128'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-510129'),
  (NULL::uuid, 'Chapada', 'chapada', 'V1-D-510130'),
  (NULL::uuid, 'Colônia Dona Luíza', 'colonia-dona-luiza', 'V1-D-510131'),
  (NULL::uuid, 'Contorno', 'contorno', 'V1-D-510132'),
  (NULL::uuid, 'Dom Bosco', 'dom-bosco', 'V1-D-491073'),
  (NULL::uuid, 'Estrela', 'estrela', 'V1-D-510133'),
  (NULL::uuid, 'Jardim Alto Alegre', 'jardim-alto-alegre', 'V1-D-491450'),
  (NULL::uuid, 'Jardim America', 'jardim-america', 'V1-D-494944'),
  (NULL::uuid, 'Jardim Aroeiras', 'jardim-aroeiras', 'V1-D-490828'),
  (NULL::uuid, 'Jardim Carvalho', 'jardim-carvalho', 'V1-D-510134'),
  (NULL::uuid, 'Jardim Conceicão', 'jardim-conceicao', 'V1-D-493185'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-493184'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-490666'),
  (NULL::uuid, 'Jardim Gianna I', 'jardim-gianna-i', 'V1-D-491072'),
  (NULL::uuid, 'Jardim Gianna II', 'jardim-gianna-ii', 'V1-D-491071'),
  (NULL::uuid, 'Jardim Gralha Azul', 'jardim-gralha-azul', 'V1-D-491006'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-491070'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-491303'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-491069'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-494999'),
  (NULL::uuid, 'Neves', 'neves', 'V1-D-510135'),
  (NULL::uuid, 'Nova Rússia', 'nova-russia', 'V1-D-510136'),
  (NULL::uuid, 'Núcleo Luiz Gonzaga', 'nucleo-luiz-gonzaga', 'V1-D-493183'),
  (NULL::uuid, 'Núcleo Pitangui', 'nucleo-pitangui', 'V1-D-491020'),
  (NULL::uuid, 'Núcleo Rio Verde', 'nucleo-rio-verde', 'V1-D-491742'),
  (NULL::uuid, 'Núcleo Santa Paula', 'nucleo-santa-paula', 'V1-D-490827'),
  (NULL::uuid, 'Oficinas', 'oficinas', 'V1-D-510137'),
  (NULL::uuid, 'Olarias', 'olarias', 'V1-D-510138'),
  (NULL::uuid, 'Orfãs', 'orfas', 'V1-D-510139'),
  (NULL::uuid, 'Palmeirinha', 'palmeirinha', 'V1-D-491226'),
  (NULL::uuid, 'Periquitos', 'periquitos', 'V1-D-510141'),
  (NULL::uuid, 'Ronda', 'ronda', 'V1-D-510142'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-498739'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-491528'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-492924'),
  (NULL::uuid, 'Uvaranas', 'uvaranas', 'V1-D-510143'),
  (NULL::uuid, 'Vila Barreto', 'vila-barreto', 'V1-D-491449'),
  (NULL::uuid, 'Vila Liane', 'vila-liane', 'V1-D-491743'),
  (NULL::uuid, 'Vila Marina', 'vila-marina', 'V1-D-491021'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-491068')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pontal do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pontal do Paraná', 'PR', 'pontal-do-parana', 'V1-C-106472', 4119954, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Atami Norte', 'atami-norte', 'V1-D-498988'),
  (NULL::uuid, 'Atami Sul', 'atami-sul', 'V1-D-498987'),
  (NULL::uuid, 'Balneário Guapê', 'balneario-guape', 'V1-D-494916'),
  (NULL::uuid, 'Balneário Guarujá', 'balneario-guaruja', 'V1-D-494519'),
  (NULL::uuid, 'Balneário Primavera', 'balneario-primavera', 'V1-D-491623'),
  (NULL::uuid, 'Beltrami', 'beltrami', 'V1-D-494771'),
  (NULL::uuid, 'Canoas', 'canoas', 'V1-D-499234'),
  (NULL::uuid, 'Carmery', 'carmery', 'V1-D-499054'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532464'),
  (NULL::uuid, 'Colônia Pereira', 'colonia-pereira', 'V1-D-541485'),
  (NULL::uuid, 'Grajáu', 'grajau', 'V1-D-498981'),
  (NULL::uuid, 'Guaraguaçu', 'guaraguacu', 'V1-D-541570'),
  (NULL::uuid, 'Guarapari', 'guarapari', 'V1-D-495342'),
  (NULL::uuid, 'Ilha do Mel', 'ilha-do-mel', 'V1-D-541573'),
  (NULL::uuid, 'Ipanema', 'ipanema', 'V1-D-541572'),
  (NULL::uuid, 'Ipê', 'ipe', 'V1-D-498738'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-499233'),
  (NULL::uuid, 'Jardim Jacarandá', 'jardim-jacaranda', 'V1-D-495343'),
  (NULL::uuid, 'Jardim Marines', 'jardim-marines', 'V1-D-498975'),
  (NULL::uuid, 'Jardim Miramar', 'jardim-miramar', 'V1-D-495344'),
  (NULL::uuid, 'Leblon', 'leblon', 'V1-D-499055'),
  (NULL::uuid, 'Marissol', 'marissol', 'V1-D-498737'),
  (NULL::uuid, 'Miami', 'miami', 'V1-D-498736'),
  (NULL::uuid, 'Monções', 'moncoes', 'V1-D-499121'),
  (NULL::uuid, 'Olhos D`Água', 'olhos-dagua', 'V1-D-494915'),
  (NULL::uuid, 'Ponta do Poço', 'ponta-do-poco', 'V1-D-494443'),
  (NULL::uuid, 'Pontal do Sul', 'pontal-do-sul', 'V1-D-552004'),
  (NULL::uuid, 'Porto Fino', 'porto-fino', 'V1-D-498974'),
  (NULL::uuid, 'Praia de Leste', 'praia-de-leste', 'V1-D-541571'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-498995'),
  (NULL::uuid, 'Shangri-la', 'shangri-la', 'V1-D-541569'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-494959')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4119954
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porecatu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porecatu', 'PR', 'porecatu', 'V1-C-106473', 4120002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532678')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Amazonas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Amazonas', 'PR', 'porto-amazonas', 'V1-C-106476', 4120101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532679')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Barreiro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Barreiro', 'PR', 'porto-barreiro', 'V1-C-106477', 4120150, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533236')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120150
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Rico/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Rico', 'PR', 'porto-rico', 'V1-C-106484', 4120200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532680'),
  (NULL::uuid, 'Loteamento Jardim Grécia', 'loteamento-jardim-grecia', 'V1-D-492820')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Vitória/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Vitória', 'PR', 'porto-vitoria', 'V1-C-106489', 4120309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532681')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Prado Ferreira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Prado Ferreira', 'PR', 'prado-ferreira', 'V1-C-106490', 4120333, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533237')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120333
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pranchita/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pranchita', 'PR', 'pranchita', 'V1-C-106491', 4120358, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532683')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120358
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Castelo Branco/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Castelo Branco', 'PR', 'presidente-castelo-branco', 'V1-C-106494', 4120408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532684')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Primeiro de Maio/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Primeiro de Maio', 'PR', 'primeiro-de-maio', 'V1-C-106496', 4120507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532686')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Prudentópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Prudentópolis', 'PR', 'prudentopolis', 'V1-C-106498', 4120606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532687')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quarto Centenário/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quarto Centenário', 'PR', 'quarto-centenario', 'V1-C-106838', 4120655, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531774')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120655
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quatiguá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quatiguá', 'PR', 'quatigua', 'V1-C-106500', 4120705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532688')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120705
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

-- Quatro Pontes/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quatro Pontes', 'PR', 'quatro-pontes', 'V1-C-106502', 4120853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532689')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quedas do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quedas do Iguaçu', 'PR', 'quedas-do-iguacu', 'V1-C-106504', 4120903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532690')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4120903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Querência do Norte/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Querência do Norte', 'PR', 'querencia-do-norte', 'V1-C-106506', 4121000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532691')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quinta do Sol/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quinta do Sol', 'PR', 'quinta-do-sol', 'V1-C-106507', 4121109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532692')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quitandinha/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quitandinha', 'PR', 'quitandinha', 'V1-C-106509', 4121208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campina de Quitandinha', 'campina-de-quitandinha', 'V1-D-548802'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532693'),
  (NULL::uuid, 'Cerro Verde', 'cerro-verde', 'V1-D-548803'),
  (NULL::uuid, 'Doce Fino', 'doce-fino', 'V1-D-548805'),
  (NULL::uuid, 'Lagoa Verde', 'lagoa-verde', 'V1-D-548800'),
  (NULL::uuid, 'Pangaré', 'pangare', 'V1-D-493035'),
  (NULL::uuid, 'Ribeirão Vermelho', 'ribeirao-vermelho', 'V1-D-548806'),
  (NULL::uuid, 'São João Caiva', 'sao-joao-caiva', 'V1-D-495391'),
  (NULL::uuid, 'Turvo', 'turvo', 'V1-D-548807')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ramilândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ramilândia', 'PR', 'ramilandia', 'V1-C-106510', 4121257, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532694')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121257
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rancho Alegre/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rancho Alegre', 'PR', 'rancho-alegre', 'V1-C-106511', 4121307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532695')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rancho Alegre D'Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rancho Alegre D''Oeste', 'PR', 'rancho-alegre-doeste', 'V1-C-106512', 4121356, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533506')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121356
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Realeza/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Realeza', 'PR', 'realeza', 'V1-C-106513', 4121406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532696')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rebouças/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rebouças', 'PR', 'reboucas', 'V1-C-106514', 4121505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532697'),
  (NULL::uuid, 'Rio Bonito', 'rio-bonito', 'V1-D-548815'),
  (NULL::uuid, 'Água Quente dos Luz', 'agua-quente-dos-luz', 'V1-D-548814')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Renascença/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Renascença', 'PR', 'renascenca', 'V1-C-106517', 4121604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532698')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Reserva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Reserva', 'PR', 'reserva', 'V1-C-106518', 4121703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campinas Belas', 'campinas-belas', 'V1-D-541933'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532699')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Reserva do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Reserva do Iguaçu', 'PR', 'reserva-do-iguacu', 'V1-C-106519', 4121752, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533238'),
  (NULL::uuid, 'Segredo', 'segredo', 'V1-D-548816'),
  (NULL::uuid, 'Vila Copel', 'vila-copel', 'V1-D-541464')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121752
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Claro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Claro', 'PR', 'ribeirao-claro', 'V1-C-106523', 4121802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532700')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão do Pinhal/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão do Pinhal', 'PR', 'ribeirao-do-pinhal', 'V1-C-106524', 4121901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532701')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4121901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Azul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Azul', 'PR', 'rio-azul', 'V1-C-106527', 4122008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532702')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Bom/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Bom', 'PR', 'rio-bom', 'V1-C-106528', 4122107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532703')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Bonito do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Bonito do Iguaçu', 'PR', 'rio-bonito-do-iguacu', 'V1-C-106530', 4122156, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alagado', 'alagado', 'V1-D-493759'),
  (NULL::uuid, 'Assentamento Ireno Alves', 'assentamento-ireno-alves', 'V1-D-545973'),
  (NULL::uuid, 'Campo do Bugre', 'campo-do-bugre', 'V1-D-545975'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533239'),
  (NULL::uuid, 'Linha Rosa', 'linha-rosa', 'V1-D-545974'),
  (NULL::uuid, 'Marcos Freire', 'marcos-freire', 'V1-D-545978')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122156
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Branco do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Branco do Ivaí', 'PR', 'rio-branco-do-ivai', 'V1-C-106531', 4122172, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533240')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122172
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Branco do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Branco do Sul', 'PR', 'rio-branco-do-sul', 'V1-C-106532', 4122206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532704'),
  (NULL::uuid, 'Papanduva', 'papanduva', 'V1-D-556646'),
  (NULL::uuid, 'Ribeirinha', 'ribeirinha', 'V1-D-543360'),
  (NULL::uuid, 'Tacaniça dos Nazários', 'tacanica-dos-nazarios', 'V1-D-495390')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Negro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Negro', 'PR', 'rio-negro', 'V1-C-106543', 4122305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro Alto', 'bairro-alto', 'V1-D-494069'),
  (NULL::uuid, 'Bom Jesus do Rio Negro', 'bom-jesus-do-rio-negro', 'V1-D-541453'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-490641'),
  (NULL::uuid, 'Campo do Gado', 'campo-do-gado', 'V1-D-495020'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531786'),
  (NULL::uuid, 'Fazendinha de Rio Negro', 'fazendinha-de-rio-negro', 'V1-D-545917'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-498735'),
  (NULL::uuid, 'Tijuco Prêto', 'tijuco-preto', 'V1-D-494068'),
  (NULL::uuid, 'Vila Parana', 'vila-parana', 'V1-D-494878'),
  (NULL::uuid, 'Volta Grande', 'volta-grande', 'V1-D-494997')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rolândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rolândia', 'PR', 'rolandia', 'V1-C-106554', 4122404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532093'),
  (NULL::uuid, 'Conjunto Habitacional Santiago', 'conjunto-habitacional-santiago', 'V1-D-1557926'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-1560811'),
  (NULL::uuid, 'Jardim Capricornio', 'jardim-capricornio', 'V1-D-1560816'),
  (NULL::uuid, 'Jardim Nobre V', 'jardim-nobre-v', 'V1-D-492546'),
  (NULL::uuid, 'Jardim Roland Garden', 'jardim-roland-garden', 'V1-D-1560813'),
  (NULL::uuid, 'Jardim Rosângelo', 'jardim-rosangelo', 'V1-D-1560808'),
  (NULL::uuid, 'Jardim Água Verde', 'jardim-agua-verde', 'V1-D-1560814'),
  (NULL::uuid, 'Vila Odorio', 'vila-odorio', 'V1-D-1560806')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Roncador/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Roncador', 'PR', 'roncador', 'V1-C-106556', 4122503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532705')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rondon/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rondon', 'PR', 'rondon', 'V1-C-106558', 4122602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532706')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rosário do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rosário do Ivaí', 'PR', 'rosario-do-ivai', 'V1-C-106559', 4122651, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532707')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122651
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sabáudia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sabáudia', 'PR', 'sabaudia', 'V1-C-106560', 4122701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532708')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salgado Filho/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salgado Filho', 'PR', 'salgado-filho', 'V1-C-106562', 4122800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532709'),
  (NULL::uuid, 'Tiradentes', 'tiradentes', 'V1-D-548812')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto do Itararé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto do Itararé', 'PR', 'salto-do-itarare', 'V1-C-106565', 4122909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532710')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4122909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto do Lontra/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto do Lontra', 'PR', 'salto-do-lontra', 'V1-C-106566', 4123006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra do Lontra', 'barra-do-lontra', 'V1-D-541673'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532711'),
  (NULL::uuid, 'Linha Boeira', 'linha-boeira', 'V1-D-541674')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Amélia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Amélia', 'PR', 'santa-amelia', 'V1-C-106569', 4123105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532712')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cecília do Pavão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cecília do Pavão', 'PR', 'santa-cecilia-do-pavao', 'V1-C-106570', 4123204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532713')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cruz de Monte Castelo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cruz de Monte Castelo', 'PR', 'santa-cruz-de-monte-castelo', 'V1-C-106572', 4123303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532715')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Fé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Fé', 'PR', 'santa-fe', 'V1-C-106575', 4123402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532717')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Helena/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Helena', 'PR', 'santa-helena', 'V1-C-106577', 4123501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532718')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Inês/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Inês', 'PR', 'santa-ines', 'V1-C-106578', 4123600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532719')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Isabel do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Isabel do Ivaí', 'PR', 'santa-isabel-do-ivai', 'V1-C-106579', 4123709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532724')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Izabel do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Izabel do Oeste', 'PR', 'santa-izabel-do-oeste', 'V1-C-106580', 4123808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532726')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Lúcia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Lúcia', 'PR', 'santa-lucia', 'V1-C-106581', 4123824, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533241')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123824
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Maria do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Maria do Oeste', 'PR', 'santa-maria-do-oeste', 'V1-C-106587', 4123857, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533242'),
  (NULL::uuid, 'Rio do Tigre', 'rio-do-tigre', 'V1-D-544975'),
  (NULL::uuid, 'São Manoel', 'sao-manoel', 'V1-D-544974')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123857
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Mariana/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Mariana', 'PR', 'santa-mariana', 'V1-C-106589', 4123907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532727')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Mônica/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Mônica', 'PR', 'santa-monica', 'V1-C-106590', 4123956, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531788')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4123956
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santana do Itararé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santana do Itararé', 'PR', 'santana-do-itarare', 'V1-C-106601', 4124004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532732')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Tereza do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Tereza do Oeste', 'PR', 'santa-tereza-do-oeste', 'V1-C-106597', 4124020, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532729'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-550593')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124020
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Terezinha de Itaipu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Terezinha de Itaipu', 'PR', 'santa-terezinha-de-itaipu', 'V1-C-106598', 4124053, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532731')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124053
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Antônio da Platina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Antônio da Platina', 'PR', 'santo-antonio-da-platina', 'V1-C-106604', 4124103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531251'),
  (NULL::uuid, 'Jardim Campestre', 'jardim-campestre', 'V1-D-495260'),
  (NULL::uuid, 'Platina', 'platina', 'V1-D-541927')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Antônio do Caiuá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Antônio do Caiuá', 'PR', 'santo-antonio-do-caiua', 'V1-C-106605', 4124202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532734')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Antônio do Paraíso/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Antônio do Paraíso', 'PR', 'santo-antonio-do-paraiso', 'V1-C-106608', 4124301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532735')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Antônio do Sudoeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Antônio do Sudoeste', 'PR', 'santo-antonio-do-sudoeste', 'V1-C-106609', 4124400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532740')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Inácio/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Inácio', 'PR', 'santo-inacio', 'V1-C-106610', 4124509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532741')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Carlos do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Carlos do Ivaí', 'PR', 'sao-carlos-do-ivai', 'V1-C-106616', 4124608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532742')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Jerônimo da Serra/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Jerônimo da Serra', 'PR', 'sao-jeronimo-da-serra', 'V1-C-106632', 4124707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532744')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João', 'PR', 'sao-joao', 'V1-C-106633', 4124806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536407')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Caiuá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Caiuá', 'PR', 'sao-joao-do-caiua', 'V1-C-106639', 4124905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4124905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Ivaí', 'PR', 'sao-joao-do-ivai', 'V1-C-106640', 4125001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532747')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São João do Triunfo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São João do Triunfo', 'PR', 'sao-joao-do-triunfo', 'V1-C-106642', 4125100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533243')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Jorge d'Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Jorge d''Oeste', 'PR', 'sao-jorge-doeste', 'V1-C-106646', 4125209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532748')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Jorge do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Jorge do Ivaí', 'PR', 'sao-jorge-do-ivai', 'V1-C-106647', 4125308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533244')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Jorge do Patrocínio/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Jorge do Patrocínio', 'PR', 'sao-jorge-do-patrocinio', 'V1-C-106648', 4125357, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532750')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125357
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José da Boa Vista/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José da Boa Vista', 'PR', 'sao-jose-da-boa-vista', 'V1-C-106651', 4125407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532751')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São José das Palmeiras/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São José das Palmeiras', 'PR', 'sao-jose-das-palmeiras', 'V1-C-106652', 4125456, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533245')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125456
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

-- São Manoel do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Manoel do Paraná', 'PR', 'sao-manoel-do-parana', 'V1-C-106670', 4125555, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531789')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125555
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Mateus do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Mateus do Sul', 'PR', 'sao-mateus-do-sul', 'V1-C-106674', 4125605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cambará', 'cambara', 'V1-D-543375'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532752'),
  (NULL::uuid, 'Dois Irmãos', 'dois-irmaos', 'V1-D-543372'),
  (NULL::uuid, 'Estiva dos Vidal', 'estiva-dos-vidal', 'V1-D-543376'),
  (NULL::uuid, 'Fartura do Potinga', 'fartura-do-potinga', 'V1-D-543379'),
  (NULL::uuid, 'Faxinal dos Ilhéus', 'faxinal-dos-ilheus', 'V1-D-543371'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-490668'),
  (NULL::uuid, 'Lajeadinho', 'lajeadinho', 'V1-D-543373'),
  (NULL::uuid, 'Paiol Grande', 'paiol-grande', 'V1-D-493009'),
  (NULL::uuid, 'Pontilhão', 'pontilhao', 'V1-D-543378'),
  (NULL::uuid, 'Turvo de Baixo', 'turvo-de-baixo', 'V1-D-543377'),
  (NULL::uuid, 'Vargem Grande', 'vargem-grande', 'V1-D-543374'),
  (NULL::uuid, 'Vila Amaral', 'vila-amaral', 'V1-D-490938'),
  (NULL::uuid, 'Vila Americana', 'vila-americana', 'V1-D-490937'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-541729'),
  (NULL::uuid, 'Vila Pinheirinho', 'vila-pinheirinho', 'V1-D-490936'),
  (NULL::uuid, 'Vila Verde', 'vila-verde', 'V1-D-490747'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-543370'),
  (NULL::uuid, 'Água Suja', 'agua-suja', 'V1-D-490669')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Miguel do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Miguel do Iguaçu', 'PR', 'sao-miguel-do-iguacu', 'V1-C-106679', 4125704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532754')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Pedro do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Pedro do Iguaçu', 'PR', 'sao-pedro-do-iguacu', 'V1-C-106687', 4125753, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532755'),
  (NULL::uuid, 'Luz Marina', 'luz-marina', 'V1-D-541468')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125753
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Pedro do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Pedro do Ivaí', 'PR', 'sao-pedro-do-ivai', 'V1-C-106688', 4125803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532756')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Pedro do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Pedro do Paraná', 'PR', 'sao-pedro-do-parana', 'V1-C-106689', 4125902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532757')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4125902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Sebastião da Amoreira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Sebastião da Amoreira', 'PR', 'sao-sebastiao-da-amoreira', 'V1-C-106702', 4126009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532758')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- São Tomé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'São Tomé', 'PR', 'sao-tome', 'V1-C-106704', 4126108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532759')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sapopema/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sapopema', 'PR', 'sapopema', 'V1-C-106708', 4126207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532760')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sarandi/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sarandi', 'PR', 'sarandi', 'V1-C-106709', 4126256, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-510176'),
  (NULL::uuid, 'Conjunto Floresta', 'conjunto-floresta', 'V1-D-510178'),
  (NULL::uuid, 'Ecovalley Ecologic City', 'ecovalley-ecologic-city', 'V1-D-556839'),
  (NULL::uuid, 'Jardim Alphaville', 'jardim-alphaville', 'V1-D-553648'),
  (NULL::uuid, 'Jardim Ana Eliza', 'jardim-ana-eliza', 'V1-D-510181'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-510183'),
  (NULL::uuid, 'Jardim Castelo', 'jardim-castelo', 'V1-D-510184'),
  (NULL::uuid, 'Jardim Cometa', 'jardim-cometa', 'V1-D-510186'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-510187'),
  (NULL::uuid, 'Jardim Dom Bosco', 'jardim-dom-bosco', 'V1-D-510189'),
  (NULL::uuid, 'Jardim Escala', 'jardim-escala', 'V1-D-510190'),
  (NULL::uuid, 'Jardim Esperança I', 'jardim-esperanca-i', 'V1-D-510191'),
  (NULL::uuid, 'Jardim Esperança II', 'jardim-esperanca-ii', 'V1-D-510192'),
  (NULL::uuid, 'Jardim Esperança III', 'jardim-esperanca-iii', 'V1-D-510193'),
  (NULL::uuid, 'Jardim Esperança IV', 'jardim-esperanca-iv', 'V1-D-510194'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-510195'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-510196'),
  (NULL::uuid, 'Jardim Gralha Azul', 'jardim-gralha-azul', 'V1-D-510197'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-510200'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-510201'),
  (NULL::uuid, 'Jardim Independência II', 'jardim-independencia-ii', 'V1-D-510202'),
  (NULL::uuid, 'Jardim Independência III', 'jardim-independencia-iii', 'V1-D-510203'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-491839'),
  (NULL::uuid, 'Jardim Jaqueline', 'jardim-jaqueline', 'V1-D-510206'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-492224'),
  (NULL::uuid, 'Jardim Monterey', 'jardim-monterey', 'V1-D-510208'),
  (NULL::uuid, 'Jardim Nova Independência', 'jardim-nova-independencia', 'V1-D-510209'),
  (NULL::uuid, 'Jardim Nova Independência I', 'jardim-nova-independencia-i', 'V1-D-510210'),
  (NULL::uuid, 'Jardim Nova Independência II', 'jardim-nova-independencia-ii', 'V1-D-510211'),
  (NULL::uuid, 'Jardim Nova Paulista', 'jardim-nova-paulista', 'V1-D-510212'),
  (NULL::uuid, 'Jardim Novo Bertioga', 'jardim-novo-bertioga', 'V1-D-548967'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-510213'),
  (NULL::uuid, 'Jardim Ouro Verde II', 'jardim-ouro-verde-ii', 'V1-D-554960'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-510215'),
  (NULL::uuid, 'Jardim Perimetral', 'jardim-perimetral', 'V1-D-510218'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-510238'),
  (NULL::uuid, 'Jardim Primaverão', 'jardim-primaverao', 'V1-D-510219'),
  (NULL::uuid, 'Jardim Real II', 'jardim-real-ii', 'V1-D-491141'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-491838'),
  (NULL::uuid, 'Jardim Triângulo', 'jardim-triangulo', 'V1-D-510241'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-530027'),
  (NULL::uuid, 'Jardim Universal', 'jardim-universal', 'V1-D-510225'),
  (NULL::uuid, 'Jardim Verão', 'jardim-verao', 'V1-D-510226'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-492196'),
  (NULL::uuid, 'Jardim das Torres', 'jardim-das-torres', 'V1-D-548966'),
  (NULL::uuid, 'Novo Panorama', 'novo-panorama', 'V1-D-510227'),
  (NULL::uuid, 'Parque Alvamar', 'parque-alvamar', 'V1-D-510228'),
  (NULL::uuid, 'Parque Alvamar II', 'parque-alvamar-ii', 'V1-D-510229'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-510230'),
  (NULL::uuid, 'Parque Industrial IV', 'parque-industrial-iv', 'V1-D-530026'),
  (NULL::uuid, 'Parque Pioneiros', 'parque-pioneiros', 'V1-D-510232'),
  (NULL::uuid, 'Parque Residencial Bela Vista', 'parque-residencial-bela-vista', 'V1-D-510233'),
  (NULL::uuid, 'Parque Residencial Bom Pastor', 'parque-residencial-bom-pastor', 'V1-D-510234'),
  (NULL::uuid, 'Parque Residencial Nova Aliança', 'parque-residencial-nova-alianca', 'V1-D-510235'),
  (NULL::uuid, 'Parque Residencial Santana', 'parque-residencial-santana', 'V1-D-510236'),
  (NULL::uuid, 'Parque São Pedro', 'parque-sao-pedro', 'V1-D-510237'),
  (NULL::uuid, 'Residencial São José', 'residencial-sao-jose', 'V1-D-530031'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-510239'),
  (NULL::uuid, 'Vale Azul', 'vale-azul', 'V1-D-510242'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-510245')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126256
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Saudade do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Saudade do Iguaçu', 'PR', 'saudade-do-iguacu', 'V1-C-106711', 4126272, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533246')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126272
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sengés/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sengés', 'PR', 'senges', 'V1-C-106718', 4126306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532761')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Serranópolis do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Serranópolis do Iguaçu', 'PR', 'serranopolis-do-iguacu', 'V1-C-106722', 4126355, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533247'),
  (NULL::uuid, 'Jardinópolis', 'jardinopolis', 'V1-D-543958')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126355
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sertaneja/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sertaneja', 'PR', 'sertaneja', 'V1-C-106727', 4126405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532762')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sertanópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sertanópolis', 'PR', 'sertanopolis', 'V1-C-106728', 4126504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532763')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Siqueira Campos/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Siqueira Campos', 'PR', 'siqueira-campos', 'V1-C-106734', 4126603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532764'),
  (NULL::uuid, 'Kalup', 'kalup', 'V1-D-494020')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sulina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sulina', 'PR', 'sulina', 'V1-C-106737', 4126652, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532765')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126652
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tamarana/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tamarana', 'PR', 'tamarana', 'V1-C-106742', 4126678, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532766')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126678
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tamboara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tamboara', 'PR', 'tamboara', 'V1-C-106744', 4126702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532767')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tapejara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tapejara', 'PR', 'tapejara', 'V1-C-106746', 4126801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532768')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tapira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tapira', 'PR', 'tapira', 'V1-C-106747', 4126900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532769'),
  (NULL::uuid, 'Ouro Verde', 'ouro-verde', 'V1-D-541940'),
  (NULL::uuid, 'Santa Felicidade', 'santa-felicidade', 'V1-D-541942')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4126900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Teixeira Soares/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Teixeira Soares', 'PR', 'teixeira-soares', 'V1-C-106753', 4127007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532770'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-491187')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Telêmaco Borba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Telêmaco Borba', 'PR', 'telemaco-borba', 'V1-C-106754', 4127106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto das Oliveiras', 'alto-das-oliveiras', 'V1-D-510246'),
  (NULL::uuid, 'Ana Mary', 'ana-mary', 'V1-D-510272'),
  (NULL::uuid, 'Bela Vista do Paraíso', 'bela-vista-do-paraiso', 'V1-D-510255'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-510256'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-555810'),
  (NULL::uuid, 'Fazenda Limeira', 'fazenda-limeira', 'V1-D-510257'),
  (NULL::uuid, 'Jardim Adriane', 'jardim-adriane', 'V1-D-510258'),
  (NULL::uuid, 'Jardim Alegre', 'jardim-alegre', 'V1-D-510259'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-549330'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-510270'),
  (NULL::uuid, 'Jardim Bom Jesus', 'jardim-bom-jesus', 'V1-D-510260'),
  (NULL::uuid, 'Jardim Bonavila', 'jardim-bonavila', 'V1-D-510261'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-510262'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-549325'),
  (NULL::uuid, 'Jardim Florestal', 'jardim-florestal', 'V1-D-550637'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-549329'),
  (NULL::uuid, 'Jardim Kroll', 'jardim-kroll', 'V1-D-549324'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-510264'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-549328'),
  (NULL::uuid, 'Jardim São Félix', 'jardim-sao-felix', 'V1-D-535999'),
  (NULL::uuid, 'Jardim São Rafael', 'jardim-sao-rafael', 'V1-D-535998'),
  (NULL::uuid, 'Jardim São Silvestre', 'jardim-sao-silvestre', 'V1-D-510265'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-510266'),
  (NULL::uuid, 'Macopa', 'macopa', 'V1-D-510267'),
  (NULL::uuid, 'Moradias Rio Alegre', 'moradias-rio-alegre', 'V1-D-549326'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-510268'),
  (NULL::uuid, 'Nossa Senhora do Perpétuo Socorro', 'nossa-senhora-do-perpetuo-socorro', 'V1-D-510269'),
  (NULL::uuid, 'Parque Limeira Área 02', 'parque-limeira-area-02', 'V1-D-510248'),
  (NULL::uuid, 'Parque Limeira Área 03', 'parque-limeira-area-03', 'V1-D-510249'),
  (NULL::uuid, 'Parque Limeira Área 06', 'parque-limeira-area-06', 'V1-D-510251'),
  (NULL::uuid, 'Parque Limeira Área 07', 'parque-limeira-area-07', 'V1-D-510252'),
  (NULL::uuid, 'Parque Limeira Área 10', 'parque-limeira-area-10', 'V1-D-510254'),
  (NULL::uuid, 'Recanto Feliz', 'recanto-feliz', 'V1-D-549327'),
  (NULL::uuid, 'Socomim', 'socomim', 'V1-D-510271'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-550638'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-536001'),
  (NULL::uuid, 'Vila Arcina', 'vila-arcina', 'V1-D-510273'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-510274'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-510275'),
  (NULL::uuid, 'Vila Gomes', 'vila-gomes', 'V1-D-510276'),
  (NULL::uuid, 'Vila Monte Belo', 'vila-monte-belo', 'V1-D-510277'),
  (NULL::uuid, 'Vila Ozório', 'vila-ozorio', 'V1-D-510278'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-510279'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-510280'),
  (NULL::uuid, 'Vila Siqueira', 'vila-siqueira', 'V1-D-510285'),
  (NULL::uuid, 'Vila São Francisco de Assis', 'vila-sao-francisco-de-assis', 'V1-D-510281'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-510282'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-510283'),
  (NULL::uuid, 'Vila São Vicente de Paula', 'vila-sao-vicente-de-paula', 'V1-D-510284'),
  (NULL::uuid, 'Área 01', 'area-01', 'V1-D-510247'),
  (NULL::uuid, 'Área 04', 'area-04', 'V1-D-510250'),
  (NULL::uuid, 'Área 08', 'area-08', 'V1-D-510253')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Terra Boa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Terra Boa', 'PR', 'terra-boa', 'V1-C-106758', 4127205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532771')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Terra Rica/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Terra Rica', 'PR', 'terra-rica', 'V1-C-106760', 4127304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532772')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Terra Roxa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Terra Roxa', 'PR', 'terra-roxa', 'V1-C-106761', 4127403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532773')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tibagi/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tibagi', 'PR', 'tibagi', 'V1-C-106762', 4127502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532774')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tijucas do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tijucas do Sul', 'PR', 'tijucas-do-sul', 'V1-C-106763', 4127601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campo Alto', 'campo-alto', 'V1-D-493645'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532463'),
  (NULL::uuid, 'Matulão', 'matulao', 'V1-D-498721'),
  (NULL::uuid, 'Morro Vermelho', 'morro-vermelho', 'V1-D-492332'),
  (NULL::uuid, 'Postinho', 'postinho', 'V1-D-492841'),
  (NULL::uuid, 'Rincão', 'rincao', 'V1-D-499764'),
  (NULL::uuid, 'Rio de Una', 'rio-de-una', 'V1-D-498971'),
  (NULL::uuid, 'Vila Cubas', 'vila-cubas', 'V1-D-493348'),
  (NULL::uuid, 'Vossoroca', 'vossoroca', 'V1-D-493018'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490898')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Toledo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Toledo', 'PR', 'toledo', 'V1-C-106770', 4127700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Esperança', 'boa-esperanca', 'V1-D-510286'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-510287'),
  (NULL::uuid, 'Centro Industrial', 'centro-industrial', 'V1-D-510288'),
  (NULL::uuid, 'Centro Industrial Meinolfo H Heiss', 'centro-industrial-meinolfo-h-heiss', 'V1-D-510289'),
  (NULL::uuid, 'Conjunto Barão do Rio Branco II', 'conjunto-barao-do-rio-branco-ii', 'V1-D-510292'),
  (NULL::uuid, 'Conjunto Cohapar', 'conjunto-cohapar', 'V1-D-510293'),
  (NULL::uuid, 'Conjunto Habitacional Britânia', 'conjunto-habitacional-britania', 'V1-D-510294'),
  (NULL::uuid, 'Conjunto Residencial Rossani', 'conjunto-residencial-rossani', 'V1-D-510297'),
  (NULL::uuid, 'César Park', 'cesar-park', 'V1-D-510290'),
  (NULL::uuid, 'Fogotti', 'fogotti', 'V1-D-510300'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-510301'),
  (NULL::uuid, 'Jardim Alta Floresta', 'jardim-alta-floresta', 'V1-D-510302'),
  (NULL::uuid, 'Jardim Alto Alegre', 'jardim-alto-alegre', 'V1-D-510303'),
  (NULL::uuid, 'Jardim Anápolis', 'jardim-anapolis', 'V1-D-510305'),
  (NULL::uuid, 'Jardim Arinela Grahl', 'jardim-arinela-grahl', 'V1-D-510306'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-510308'),
  (NULL::uuid, 'Jardim Bressan', 'jardim-bressan', 'V1-D-510309'),
  (NULL::uuid, 'Jardim Canaã', 'jardim-canaa', 'V1-D-510310'),
  (NULL::uuid, 'Jardim Carelli', 'jardim-carelli', 'V1-D-510311'),
  (NULL::uuid, 'Jardim Cassandra', 'jardim-cassandra', 'V1-D-510313'),
  (NULL::uuid, 'Jardim Concórdia', 'jardim-concordia', 'V1-D-510314'),
  (NULL::uuid, 'Jardim Coopagro', 'jardim-coopagro', 'V1-D-510299'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-510315'),
  (NULL::uuid, 'Jardim Gisela', 'jardim-gisela', 'V1-D-550306'),
  (NULL::uuid, 'Jardim La Salle', 'jardim-la-salle', 'V1-D-510317'),
  (NULL::uuid, 'Jardim Pancera', 'jardim-pancera', 'V1-D-510349'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-510346'),
  (NULL::uuid, 'Jardim Parigot', 'jardim-parigot', 'V1-D-510326'),
  (NULL::uuid, 'Jardim Parizzotto', 'jardim-parizzotto', 'V1-D-510296'),
  (NULL::uuid, 'Jardim Pasqualli', 'jardim-pasqualli', 'V1-D-510328'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-510329'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-510331'),
  (NULL::uuid, 'Jardim Porto Alegre', 'jardim-porto-alegre', 'V1-D-510332'),
  (NULL::uuid, 'Jardim Recanto', 'jardim-recanto', 'V1-D-510334'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-510335'),
  (NULL::uuid, 'Jardim Taiobá', 'jardim-taioba', 'V1-D-510337'),
  (NULL::uuid, 'Luiz Fritzen', 'luiz-fritzen', 'V1-D-510340'),
  (NULL::uuid, 'Maracanã', 'maracana', 'V1-D-510341'),
  (NULL::uuid, 'Mônaco', 'monaco', 'V1-D-510342'),
  (NULL::uuid, 'Nilton A de Castro Arruda', 'nilton-a-de-castro-arruda', 'V1-D-510343'),
  (NULL::uuid, 'Parque Residencial Cosmos', 'parque-residencial-cosmos', 'V1-D-510347'),
  (NULL::uuid, 'Parque Residencial Gisela', 'parque-residencial-gisela', 'V1-D-510348'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-550911'),
  (NULL::uuid, 'Sachini', 'sachini', 'V1-D-510354'),
  (NULL::uuid, 'Sadia', 'sadia', 'V1-D-554001'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-510295'),
  (NULL::uuid, 'Tocantins', 'tocantins', 'V1-D-510298'),
  (NULL::uuid, 'Vila Becker', 'vila-becker', 'V1-D-510355'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-510357'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-510358'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-554701'),
  (NULL::uuid, 'Vila Pioneiro', 'vila-pioneiro', 'V1-D-510359'),
  (NULL::uuid, 'Zorzo', 'zorzo', 'V1-D-510361')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tomazina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tomazina', 'PR', 'tomazina', 'V1-C-106772', 4127809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532775')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Três Barras do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Três Barras do Paraná', 'PR', 'tres-barras-do-parana', 'V1-C-106774', 4127858, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532776')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127858
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tunas do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tunas do Paraná', 'PR', 'tunas-do-parana', 'V1-C-106786', 4127882, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533202'),
  (NULL::uuid, 'João XXIII', 'joao-xxiii', 'V1-D-548817'),
  (NULL::uuid, 'Ouro Fino', 'ouro-fino', 'V1-D-548818')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127882
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tuneiras do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tuneiras do Oeste', 'PR', 'tuneiras-do-oeste', 'V1-C-106787', 4127908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532777')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tupãssi/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tupãssi', 'PR', 'tupassi', 'V1-C-106788', 4127957, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532778')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127957
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Turvo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Turvo', 'PR', 'turvo', 'V1-C-106790', 4127965, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532779'),
  (NULL::uuid, 'Faxinal da Boa Vista', 'faxinal-da-boa-vista', 'V1-D-541934')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4127965
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ubiratã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ubiratã', 'PR', 'ubirata', 'V1-C-106793', 4128005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532780')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Umuarama/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Umuarama', 'PR', 'umuarama', 'V1-C-106794', 4128104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499746'),
  (NULL::uuid, 'Conjunto Patrimônio Umuarama', 'conjunto-patrimonio-umuarama', 'V1-D-510370'),
  (NULL::uuid, 'Conjunto Residencial Córrego Longe', 'conjunto-residencial-corrego-longe', 'V1-D-510362'),
  (NULL::uuid, 'Conjunto Residencial Guarani I', 'conjunto-residencial-guarani-i', 'V1-D-510363'),
  (NULL::uuid, 'Conjunto Residencial Guarani II', 'conjunto-residencial-guarani-ii', 'V1-D-510364'),
  (NULL::uuid, 'Conjunto Residencial Guarani III', 'conjunto-residencial-guarani-iii', 'V1-D-510365'),
  (NULL::uuid, 'Conjunto Residencial Independência', 'conjunto-residencial-independencia', 'V1-D-510366'),
  (NULL::uuid, 'Conjunto Residencial Jaborandi', 'conjunto-residencial-jaborandi', 'V1-D-510367'),
  (NULL::uuid, 'Conjunto Residencial Ouro Branco', 'conjunto-residencial-ouro-branco', 'V1-D-510368'),
  (NULL::uuid, 'Conjunto Residencial Ouro Preto', 'conjunto-residencial-ouro-preto', 'V1-D-510369'),
  (NULL::uuid, 'Conjunto Residencial Porto Belo', 'conjunto-residencial-porto-belo', 'V1-D-510405'),
  (NULL::uuid, 'Conjunto Residencial Vinte e Oito de Outubro', 'conjunto-residencial-vinte-e-oito-de-outubro', 'V1-D-510371'),
  (NULL::uuid, 'Conjunto Residencial Vinte e Seis de Junho', 'conjunto-residencial-vinte-e-seis-de-junho', 'V1-D-510372'),
  (NULL::uuid, 'Jardim Aliança', 'jardim-alianca', 'V1-D-510373'),
  (NULL::uuid, 'Jardim Alphavile', 'jardim-alphavile', 'V1-D-510374'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-510375'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-510376'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-510377'),
  (NULL::uuid, 'Jardim Aratimbó', 'jardim-aratimbo', 'V1-D-510378'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-548993'),
  (NULL::uuid, 'Jardim Atlântico', 'jardim-atlantico', 'V1-D-555633'),
  (NULL::uuid, 'Jardim Beira Rio', 'jardim-beira-rio', 'V1-D-510379'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-555634'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-510380'),
  (NULL::uuid, 'Jardim Birigüi', 'jardim-birigui', 'V1-D-510381'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-510382'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-510383'),
  (NULL::uuid, 'Jardim Canadá I', 'jardim-canada-i', 'V1-D-510384'),
  (NULL::uuid, 'Jardim Canadá II', 'jardim-canada-ii', 'V1-D-510385'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-510386'),
  (NULL::uuid, 'Jardim Cidade Alta', 'jardim-cidade-alta', 'V1-D-510387'),
  (NULL::uuid, 'Jardim Colibri', 'jardim-colibri', 'V1-D-510388'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-510389'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-510391'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-549518'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-510392'),
  (NULL::uuid, 'Jardim Imperial I', 'jardim-imperial-i', 'V1-D-538037'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-510393'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-510394'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-510395'),
  (NULL::uuid, 'Jardim Kennedy', 'jardim-kennedy', 'V1-D-510396'),
  (NULL::uuid, 'Jardim Lisboa', 'jardim-lisboa', 'V1-D-534339'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-510397'),
  (NULL::uuid, 'Jardim Maria Lúcia', 'jardim-maria-lucia', 'V1-D-510398'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-510399'),
  (NULL::uuid, 'Jardim Novo Milênio', 'jardim-novo-milenio', 'V1-D-548971'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-510400'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-510401'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-510402'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-510403'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-510404'),
  (NULL::uuid, 'Jardim Rotary', 'jardim-rotary', 'V1-D-550730'),
  (NULL::uuid, 'Jardim San Fernando', 'jardim-san-fernando', 'V1-D-510406'),
  (NULL::uuid, 'Jardim San Martim', 'jardim-san-martim', 'V1-D-510407'),
  (NULL::uuid, 'Jardim San Rafael', 'jardim-san-rafael', 'V1-D-510408'),
  (NULL::uuid, 'Jardim Shangri-la', 'jardim-shangri-la', 'V1-D-510411'),
  (NULL::uuid, 'Jardim Social', 'jardim-social', 'V1-D-510412'),
  (NULL::uuid, 'Jardim Sol Nascente', 'jardim-sol-nascente', 'V1-D-510413'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-510409'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-530264'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-510410'),
  (NULL::uuid, 'Jardim Tamoio', 'jardim-tamoio', 'V1-D-510414'),
  (NULL::uuid, 'Jardim Tangará', 'jardim-tangara', 'V1-D-510415'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-510416'),
  (NULL::uuid, 'Jardim Tupi', 'jardim-tupi', 'V1-D-510417'),
  (NULL::uuid, 'Jardim Tupã', 'jardim-tupa', 'V1-D-555635'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-510419'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-510418'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-551763'),
  (NULL::uuid, 'Jardim Veneza II', 'jardim-veneza-ii', 'V1-D-555636'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-510420'),
  (NULL::uuid, 'Jardim dos Príncipes', 'jardim-dos-principes', 'V1-D-510390'),
  (NULL::uuid, 'Mutirão Jardim Alvorada', 'mutirao-jardim-alvorada', 'V1-D-510421'),
  (NULL::uuid, 'Núcleo Cruzeiro', 'nucleo-cruzeiro', 'V1-D-510422'),
  (NULL::uuid, 'Parque 1º de Maio', 'parque-1-de-maio', 'V1-D-510442'),
  (NULL::uuid, 'Parque Alto da Paraná', 'parque-alto-da-parana', 'V1-D-548970'),
  (NULL::uuid, 'Parque Bandeirantes', 'parque-bandeirantes', 'V1-D-530265'),
  (NULL::uuid, 'Parque Bonfim', 'parque-bonfim', 'V1-D-510423'),
  (NULL::uuid, 'Parque Caiuá', 'parque-caiua', 'V1-D-530268'),
  (NULL::uuid, 'Parque Cidade Jardim', 'parque-cidade-jardim', 'V1-D-510424'),
  (NULL::uuid, 'Parque Danielle', 'parque-danielle', 'V1-D-510425'),
  (NULL::uuid, 'Parque Dom Bosco', 'parque-dom-bosco', 'V1-D-510428'),
  (NULL::uuid, 'Parque Dom Pedro I', 'parque-dom-pedro-i', 'V1-D-510429'),
  (NULL::uuid, 'Parque Dom Pedro II', 'parque-dom-pedro-ii', 'V1-D-510430'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-510431'),
  (NULL::uuid, 'Parque Industrial Comercial Novo Horizonte', 'parque-industrial-comercial-novo-horizonte', 'V1-D-510432'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-510433'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-510434'),
  (NULL::uuid, 'Parque Industrial Vereador Sebastião de Mendonça Xavier Ribeiro', 'parque-industrial-vereador-sebastiao-de-mendonca-xavier-ribeiro', 'V1-D-543160'),
  (NULL::uuid, 'Parque Irani', 'parque-irani', 'V1-D-548972'),
  (NULL::uuid, 'Parque Presidente', 'parque-presidente', 'V1-D-510435'),
  (NULL::uuid, 'Parque San Caetano', 'parque-san-caetano', 'V1-D-510436'),
  (NULL::uuid, 'Parque San Marino', 'parque-san-marino', 'V1-D-510437'),
  (NULL::uuid, 'Parque San Remo I', 'parque-san-remo-i', 'V1-D-510438'),
  (NULL::uuid, 'Parque San Remo II', 'parque-san-remo-ii', 'V1-D-510439'),
  (NULL::uuid, 'Parque San Remo III', 'parque-san-remo-iii', 'V1-D-510440'),
  (NULL::uuid, 'Parque Tarumã', 'parque-taruma', 'V1-D-510441'),
  (NULL::uuid, 'Parque das Jaboticabeiras', 'parque-das-jaboticabeiras', 'V1-D-510426'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-510427'),
  (NULL::uuid, 'Residencial Porto Belo', 'residencial-porto-belo', 'V1-D-530266'),
  (NULL::uuid, 'Zona I', 'zona-i', 'V1-D-510443'),
  (NULL::uuid, 'Zona I-A', 'zona-i-a', 'V1-D-510444'),
  (NULL::uuid, 'Zona II', 'zona-ii', 'V1-D-510445'),
  (NULL::uuid, 'Zona III', 'zona-iii', 'V1-D-510446'),
  (NULL::uuid, 'Zona IV', 'zona-iv', 'V1-D-510447'),
  (NULL::uuid, 'Zona V', 'zona-v', 'V1-D-510448'),
  (NULL::uuid, 'Zona VI', 'zona-vi', 'V1-D-510449'),
  (NULL::uuid, 'Zona VII', 'zona-vii', 'V1-D-510450')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- União da Vitória/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'União da Vitória', 'PR', 'uniao-da-vitoria', 'V1-C-106796', 4128203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532094'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-498720'),
  (NULL::uuid, 'João Paulo II', 'joao-paulo-ii', 'V1-D-492923'),
  (NULL::uuid, 'Muzzolon', 'muzzolon', 'V1-D-492080'),
  (NULL::uuid, 'Navegantes', 'navegantes', 'V1-D-495169'),
  (NULL::uuid, 'São Basílio Magno', 'sao-basilio-magno', 'V1-D-494913'),
  (NULL::uuid, 'São Bernardo', 'sao-bernardo', 'V1-D-498719'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-499331'),
  (NULL::uuid, 'São Joaquim', 'sao-joaquim', 'V1-D-498718')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Uniflor/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Uniflor', 'PR', 'uniflor', 'V1-C-106798', 4128302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532781')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Uraí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Uraí', 'PR', 'urai', 'V1-C-106799', 4128401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532782')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Wenceslau Braz/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Wenceslau Braz', 'PR', 'wenceslau-braz', 'V1-C-106834', 4128500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532787')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ventania/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ventania', 'PR', 'ventania', 'V1-C-106806', 4128534, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barro Preto', 'barro-preto', 'V1-D-541675'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533249')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128534
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vera Cruz do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vera Cruz do Oeste', 'PR', 'vera-cruz-do-oeste', 'V1-C-106807', 4128559, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532783'),
  (NULL::uuid, 'Vila Graciosa', 'vila-graciosa', 'V1-D-490876'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490877')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128559
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Verê/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Verê', 'PR', 'vere', 'V1-C-106809', 4128609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532784')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alto Paraíso/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alto Paraíso', 'PR', 'alto-paraiso', 'V1-C-106812', 4128625, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531790')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128625
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Doutor Ulysses/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Doutor Ulysses', 'PR', 'doutor-ulysses', 'V1-C-106038', 4128633, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra do Teixeira', 'barra-do-teixeira', 'V1-D-493323'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532541')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128633
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Virmond/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Virmond', 'PR', 'virmond', 'V1-C-106827', 4128658, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532785')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128658
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vitorino/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vitorino', 'PR', 'vitorino', 'V1-C-106832', 4128708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532786')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Xambrê/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Xambrê', 'PR', 'xambre', 'V1-C-106835', 4128807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532788')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4128807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Abdon Batista/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Abdon Batista', 'SC', 'abdon-batista', 'V1-C-108319', 4200051, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535956')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200051
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Abelardo Luz/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Abelardo Luz', 'SC', 'abelardo-luz', 'V1-C-108320', 4200101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535957')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Agrolândia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Agrolândia', 'SC', 'agrolandia', 'V1-C-108321', 4200200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536193'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-556163'),
  (NULL::uuid, 'Siegel', 'siegel', 'V1-D-556162'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-556161'),
  (NULL::uuid, 'Três Barrasa', 'tres-barrasa', 'V1-D-556160')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Agronômica/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Agronômica', 'SC', 'agronomica', 'V1-C-108322', 4200309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Belo Horizonte', 'belo-horizonte', 'V1-D-494909'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538056')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Água Doce/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Água Doce', 'SC', 'agua-doce', 'V1-C-108323', 4200408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536079'),
  (NULL::uuid, 'Três Pinheiros', 'tres-pinheiros', 'V1-D-548953')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas de Chapecó/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas de Chapecó', 'SC', 'aguas-de-chapeco', 'V1-C-108326', 4200507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536080')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas Frias/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas Frias', 'SC', 'aguas-frias', 'V1-C-108327', 4200556, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534816')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200556
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Águas Mornas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Águas Mornas', 'SC', 'aguas-mornas', 'V1-C-108328', 4200606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536137'),
  (NULL::uuid, 'Rio Salto', 'rio-salto', 'V1-D-493175'),
  (NULL::uuid, 'Santa Cruz da Figueira', 'santa-cruz-da-figueira', 'V1-D-544202'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-490639')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alfredo Wagner/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alfredo Wagner', 'SC', 'alfredo-wagner', 'V1-C-108331', 4200705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536200'),
  (NULL::uuid, 'Interior', 'interior', 'V1-D-495254'),
  (NULL::uuid, 'Rio Engano', 'rio-engano', 'V1-D-490716')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alto Bela Vista/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alto Bela Vista', 'SC', 'alto-bela-vista', 'V1-C-108333', 4200754, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534821')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200754
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anchieta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anchieta', 'SC', 'anchieta', 'V1-C-108335', 4200804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536097')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Angelina/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Angelina', 'SC', 'angelina', 'V1-C-108336', 4200903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Betania', 'betania', 'V1-D-534997'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535923'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494329')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4200903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anita Garibaldi/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anita Garibaldi', 'SC', 'anita-garibaldi', 'V1-C-108337', 4201000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536217')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anitápolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anitápolis', 'SC', 'anitapolis', 'V1-C-108338', 4201109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536203'),
  (NULL::uuid, 'Maracujá', 'maracuja', 'V1-D-495284'),
  (NULL::uuid, 'Rio Alfa', 'rio-alfa', 'V1-D-493174'),
  (NULL::uuid, 'Rio Cachimbo', 'rio-cachimbo', 'V1-D-495285'),
  (NULL::uuid, 'Rio Perdido', 'rio-perdido', 'V1-D-494162'),
  (NULL::uuid, 'Rio da Prata', 'rio-da-prata', 'V1-D-494164'),
  (NULL::uuid, 'Rio da Várzea', 'rio-da-varzea', 'V1-D-494163'),
  (NULL::uuid, 'Rio das Pedras', 'rio-das-pedras', 'V1-D-495292'),
  (NULL::uuid, 'Rio do Meio', 'rio-do-meio', 'V1-D-495291'),
  (NULL::uuid, 'Rio do Ouro', 'rio-do-ouro', 'V1-D-495287'),
  (NULL::uuid, 'Rio do Povoamento', 'rio-do-povoamento', 'V1-D-495289'),
  (NULL::uuid, 'Rio do Sul', 'rio-do-sul', 'V1-D-495290'),
  (NULL::uuid, 'Rio dos Pinheiros', 'rio-dos-pinheiros', 'V1-D-495288'),
  (NULL::uuid, 'São Domingos', 'sao-domingos', 'V1-D-495286'),
  (NULL::uuid, 'Varginha', 'varginha', 'V1-D-495283')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Antônio Carlos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Antônio Carlos', 'SC', 'antonio-carlos', 'V1-C-108340', 4201208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Canudos', 'canudos', 'V1-D-490798'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536171')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Apiúna/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Apiúna', 'SC', 'apiuna', 'V1-C-108341', 4201257, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535309'),
  (NULL::uuid, 'Subida', 'subida', 'V1-D-492099'),
  (NULL::uuid, 'São Jorge I', 'sao-jorge-i', 'V1-D-495253')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201257
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arabutã/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arabutã', 'SC', 'arabuta', 'V1-C-108342', 4201273, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534822'),
  (NULL::uuid, 'Nova Estrela', 'nova-estrela', 'V1-D-540656')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201273
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araquari/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araquari', 'SC', 'araquari', 'V1-C-108343', 4201307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areias Pequenas', 'areias-pequenas', 'V1-D-492323'),
  (NULL::uuid, 'Barra Itapocú', 'barra-itapocu', 'V1-D-492361'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538057'),
  (NULL::uuid, 'Colégio Agrícola', 'colegio-agricola', 'V1-D-490715'),
  (NULL::uuid, 'Corveta', 'corveta', 'V1-D-492571'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-495326'),
  (NULL::uuid, 'Porto Grande', 'porto-grande', 'V1-D-495325'),
  (NULL::uuid, 'Volta Redonda', 'volta-redonda', 'V1-D-493173')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araranguá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araranguá', 'SC', 'ararangua', 'V1-C-108344', 4201406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Feliz', 'alto-feliz', 'V1-D-493986'),
  (NULL::uuid, 'Arapongas', 'arapongas', 'V1-D-556438'),
  (NULL::uuid, 'Caverazinho', 'caverazinho', 'V1-D-556446'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535986'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-538081'),
  (NULL::uuid, 'Coloninha', 'coloninha', 'V1-D-493172'),
  (NULL::uuid, 'Divinéia', 'divineia', 'V1-D-556447'),
  (NULL::uuid, 'Jardim Cibeli', 'jardim-cibeli', 'V1-D-556448'),
  (NULL::uuid, 'Jardim das Avenidas', 'jardim-das-avenidas', 'V1-D-556449'),
  (NULL::uuid, 'Lagoa da Serra', 'lagoa-da-serra', 'V1-D-556450'),
  (NULL::uuid, 'Lagoão', 'lagoao', 'V1-D-556451'),
  (NULL::uuid, 'Loteamento Mamonas', 'loteamento-mamonas', 'V1-D-556452'),
  (NULL::uuid, 'Mato Alto', 'mato-alto', 'V1-D-556453'),
  (NULL::uuid, 'Nova Divinéia', 'nova-divineia', 'V1-D-556439'),
  (NULL::uuid, 'Operária', 'operaria', 'V1-D-556440'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-556441'),
  (NULL::uuid, 'Policia Rodoviária', 'policia-rodoviaria', 'V1-D-556442'),
  (NULL::uuid, 'Sanga da Areia', 'sanga-da-areia', 'V1-D-556443'),
  (NULL::uuid, 'Urussanguinha', 'urussanguinha', 'V1-D-556444'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-556445')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Armazém/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Armazém', 'SC', 'armazem', 'V1-C-108345', 4201505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536241')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arroio Trinta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arroio Trinta', 'SC', 'arroio-trinta', 'V1-C-108347', 4201604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536098')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arvoredo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arvoredo', 'SC', 'arvoredo', 'V1-C-108348', 4201653, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534824')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201653
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ascurra/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ascurra', 'SC', 'ascurra', 'V1-C-108349', 4201703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535310')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Atalanta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Atalanta', 'SC', 'atalanta', 'V1-C-108350', 4201802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536192')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Aurora/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Aurora', 'SC', 'aurora', 'V1-C-108352', 4201901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535311'),
  (NULL::uuid, 'Ribeirão Pacas', 'ribeirao-pacas', 'V1-D-495012')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Arroio do Silva/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Arroio do Silva', 'SC', 'balneario-arroio-do-silva', 'V1-C-108355', 4201950, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arroio do Silva', 'arroio-do-silva', 'V1-D-535393'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-553030')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4201950
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Camboriú/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Camboriú', 'SC', 'balneario-camboriu', 'V1-C-108357', 4202008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Ariribá', 'aririba', 'V1-D-543730'),
  (NULL::uuid, 'Barra', 'barra', 'V1-D-543722'),
  (NULL::uuid, 'Barra Norte', 'barra-norte', 'V1-D-556404'),
  (NULL::uuid, 'Barra Sul', 'barra-sul', 'V1-D-499803'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536180'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-543731'),
  (NULL::uuid, 'Jardim Dona Helena', 'jardim-dona-helena', 'V1-D-499394'),
  (NULL::uuid, 'Jardim Iate Clube', 'jardim-iate-clube', 'V1-D-543727'),
  (NULL::uuid, 'Jardim Parque Bandeirantes', 'jardim-parque-bandeirantes', 'V1-D-499407'),
  (NULL::uuid, 'Municípios', 'municipios', 'V1-D-543728'),
  (NULL::uuid, 'Nações', 'nacoes', 'V1-D-543729'),
  (NULL::uuid, 'Nova Esperança', 'nova-esperanca', 'V1-D-543725'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-499368'),
  (NULL::uuid, 'Pioneiros', 'pioneiros', 'V1-D-543720'),
  (NULL::uuid, 'Praia Brava', 'praia-brava', 'V1-D-494478'),
  (NULL::uuid, 'Praia das Laranjeiras', 'praia-das-laranjeiras', 'V1-D-554157'),
  (NULL::uuid, 'Praia das Taquaras', 'praia-das-taquaras', 'V1-D-548448'),
  (NULL::uuid, 'Praia do Estaleirinho', 'praia-do-estaleirinho', 'V1-D-548450'),
  (NULL::uuid, 'Praia do Estaleiro', 'praia-do-estaleiro', 'V1-D-548449'),
  (NULL::uuid, 'Praia dos Amores', 'praia-dos-amores', 'V1-D-543721'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-543723'),
  (NULL::uuid, 'Tabuleiro', 'tabuleiro', 'V1-D-499405'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-543726'),
  (NULL::uuid, 'Várzea do Ranchinho', 'varzea-do-ranchinho', 'V1-D-543732')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Barra do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Barra do Sul', 'SC', 'balneario-barra-do-sul', 'V1-C-108356', 4202057, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538058'),
  (NULL::uuid, 'Costa do Sol', 'costa-do-sol', 'V1-D-492076'),
  (NULL::uuid, 'Costeira', 'costeira', 'V1-D-492322'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-492321'),
  (NULL::uuid, 'Salinas', 'salinas', 'V1-D-493171')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202057
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balneário Gaivota/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balneário Gaivota', 'SC', 'balneario-gaivota', 'V1-C-108358', 4202073, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Anita Garibaldi', 'anita-garibaldi', 'V1-D-492098'),
  (NULL::uuid, 'Areias Claras', 'areias-claras', 'V1-D-1557011'),
  (NULL::uuid, 'Balneario Gaivota', 'balneario-gaivota', 'V1-D-318178'),
  (NULL::uuid, 'Balneário Santa Fé', 'balneario-santa-fe', 'V1-D-491749'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536286'),
  (NULL::uuid, 'Figueirinha', 'figueirinha', 'V1-D-492097'),
  (NULL::uuid, 'Jardim Ultramar', 'jardim-ultramar', 'V1-D-492096'),
  (NULL::uuid, 'Lagoa de Fora', 'lagoa-de-fora', 'V1-D-492095'),
  (NULL::uuid, 'Praia Turimar', 'praia-turimar', 'V1-D-499488'),
  (NULL::uuid, 'Praia Valverde', 'praia-valverde', 'V1-D-1557012'),
  (NULL::uuid, 'Village Dunas 1', 'village-dunas-1', 'V1-D-1557013'),
  (NULL::uuid, 'Village Dunas 2', 'village-dunas-2', 'V1-D-1557014'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1560361')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202073
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bandeirante/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bandeirante', 'SC', 'bandeirante', 'V1-C-108360', 4202081, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534827')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202081
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra Bonita/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra Bonita', 'SC', 'barra-bonita', 'V1-C-108361', 4202099, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534834')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202099
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra Velha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra Velha', 'SC', 'barra-velha', 'V1-C-108367', 4202107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536190'),
  (NULL::uuid, 'Itajubá', 'itajuba', 'V1-D-499554'),
  (NULL::uuid, 'Jardim Icarai', 'jardim-icarai', 'V1-D-499468'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-499284'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-499008'),
  (NULL::uuid, 'Medeiros', 'medeiros', 'V1-D-499313'),
  (NULL::uuid, 'Quinta dos Açorianos', 'quinta-dos-acorianos', 'V1-D-499312'),
  (NULL::uuid, 'Sertãozinho', 'sertaozinho', 'V1-D-495592'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-499782'),
  (NULL::uuid, 'Tabuleiro', 'tabuleiro', 'V1-D-499395'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-499007'),
  (NULL::uuid, 'Vila Paraguai', 'vila-paraguai', 'V1-D-493170')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bela Vista do Toldo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bela Vista do Toldo', 'SC', 'bela-vista-do-toldo', 'V1-C-108373', 4202131, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538087')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202131
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Belmonte/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Belmonte', 'SC', 'belmonte', 'V1-C-108374', 4202156, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534835')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202156
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Benedito Novo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Benedito Novo', 'SC', 'benedito-novo', 'V1-C-108375', 4202206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra São João', 'barra-sao-joao', 'V1-D-548720'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535312')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Biguaçu/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Biguaçu', 'SC', 'biguacu', 'V1-C-108376', 4202305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Biguaçu', 'alto-biguacu', 'V1-D-499650'),
  (NULL::uuid, 'Areias de Cima', 'areias-de-cima', 'V1-D-491456'),
  (NULL::uuid, 'Areias do Meio', 'areias-do-meio', 'V1-D-495591'),
  (NULL::uuid, 'Balneário São Miguel', 'balneario-sao-miguel', 'V1-D-499353'),
  (NULL::uuid, 'Beira Rio', 'beira-rio', 'V1-D-491877'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-495158'),
  (NULL::uuid, 'Bom Viver', 'bom-viver', 'V1-D-499652'),
  (NULL::uuid, 'Cachoeiras', 'cachoeiras', 'V1-D-495590'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536088'),
  (NULL::uuid, 'Chácara Fabiana', 'chacara-fabiana', 'V1-D-491403'),
  (NULL::uuid, 'Encruzilhada', 'encruzilhada', 'V1-D-495589'),
  (NULL::uuid, 'Estiva', 'estiva', 'V1-D-491402'),
  (NULL::uuid, 'Fazenda de Fora', 'fazenda-de-fora', 'V1-D-495157'),
  (NULL::uuid, 'Fundos', 'fundos', 'V1-D-499311'),
  (NULL::uuid, 'Jardim Carandai', 'jardim-carandai', 'V1-D-499340'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-493189'),
  (NULL::uuid, 'Jardim Janaina', 'jardim-janaina', 'V1-D-499092'),
  (NULL::uuid, 'Jardim Mar das Pedras', 'jardim-mar-das-pedras', 'V1-D-491870'),
  (NULL::uuid, 'Jardim Marco Antônio', 'jardim-marco-antonio', 'V1-D-493716'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-495588'),
  (NULL::uuid, 'Jardim Sao Nicolau', 'jardim-sao-nicolau', 'V1-D-495587'),
  (NULL::uuid, 'Jardim Saveiro', 'jardim-saveiro', 'V1-D-495586'),
  (NULL::uuid, 'Loteamento Santa Catarina', 'loteamento-santa-catarina', 'V1-D-491535'),
  (NULL::uuid, 'Morro da Bina', 'morro-da-bina', 'V1-D-499479'),
  (NULL::uuid, 'Prado', 'prado', 'V1-D-499330'),
  (NULL::uuid, 'Prado Baixo', 'prado-baixo', 'V1-D-492936'),
  (NULL::uuid, 'Praia João Rosa', 'praia-joao-rosa', 'V1-D-493389'),
  (NULL::uuid, 'Praia de Baixo', 'praia-de-baixo', 'V1-D-499469'),
  (NULL::uuid, 'Rio Caveiras', 'rio-caveiras', 'V1-D-499310'),
  (NULL::uuid, 'Saudades', 'saudades', 'V1-D-499657'),
  (NULL::uuid, 'Sorocaba de Dentro', 'sorocaba-de-dentro', 'V1-D-494908'),
  (NULL::uuid, 'Sorocaba de Fora', 'sorocaba-de-fora', 'V1-D-495156'),
  (NULL::uuid, 'Tijuquinhas', 'tijuquinhas', 'V1-D-495585'),
  (NULL::uuid, 'Três Riachos', 'tres-riachos', 'V1-D-495584'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-491536'),
  (NULL::uuid, 'Vendaval', 'vendaval', 'V1-D-495583')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Blumenau/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Blumenau', 'SC', 'blumenau', 'V1-C-108377', 4202404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Asilo', 'asilo', 'V1-D-513787'),
  (NULL::uuid, 'Badenfurt', 'badenfurt', 'V1-D-513788'),
  (NULL::uuid, 'Belchior', 'belchior', 'V1-D-491225'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-513789'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-513790'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513791'),
  (NULL::uuid, 'Escola Agrícola', 'escola-agricola', 'V1-D-553214'),
  (NULL::uuid, 'Fidélis', 'fidelis', 'V1-D-513792'),
  (NULL::uuid, 'Fortaleza', 'fortaleza', 'V1-D-513793'),
  (NULL::uuid, 'Fortaleza Alta', 'fortaleza-alta', 'V1-D-553357'),
  (NULL::uuid, 'Garcia', 'garcia', 'V1-D-513794'),
  (NULL::uuid, 'Glória', 'gloria', 'V1-D-513795'),
  (NULL::uuid, 'Itoupava Central', 'itoupava-central', 'V1-D-513797'),
  (NULL::uuid, 'Itoupava Norte', 'itoupava-norte', 'V1-D-513798'),
  (NULL::uuid, 'Itoupava Seca', 'itoupava-seca', 'V1-D-513799'),
  (NULL::uuid, 'Itoupavazinha', 'itoupavazinha', 'V1-D-513800'),
  (NULL::uuid, 'Jardim Blumenau', 'jardim-blumenau', 'V1-D-513801'),
  (NULL::uuid, 'Nova Esperança', 'nova-esperanca', 'V1-D-553358'),
  (NULL::uuid, 'Passo Manso', 'passo-manso', 'V1-D-513802'),
  (NULL::uuid, 'Ponta Aguda', 'ponta-aguda', 'V1-D-513804'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-513805'),
  (NULL::uuid, 'Ribeirão Fresco', 'ribeirao-fresco', 'V1-D-513806'),
  (NULL::uuid, 'Salto', 'salto', 'V1-D-513807'),
  (NULL::uuid, 'Salto Norte', 'salto-norte', 'V1-D-513808'),
  (NULL::uuid, 'Salto Weissbach', 'salto-weissbach', 'V1-D-513809'),
  (NULL::uuid, 'Testo Salto', 'testo-salto', 'V1-D-513810'),
  (NULL::uuid, 'Tribess', 'tribess', 'V1-D-553355'),
  (NULL::uuid, 'Valparaiso', 'valparaiso', 'V1-D-513811'),
  (NULL::uuid, 'Velha', 'velha', 'V1-D-513812'),
  (NULL::uuid, 'Velha Central', 'velha-central', 'V1-D-553310'),
  (NULL::uuid, 'Velha Grande', 'velha-grande', 'V1-D-553330'),
  (NULL::uuid, 'Victor Konder', 'victor-konder', 'V1-D-513813'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-513814'),
  (NULL::uuid, 'Vila Itoupava', 'vila-itoupava', 'V1-D-513796'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-513815'),
  (NULL::uuid, 'Vorstadt', 'vorstadt', 'V1-D-513816'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-553304')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bocaina do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bocaina do Sul', 'SC', 'bocaina-do-sul', 'V1-C-108378', 4202438, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535394')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202438
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bombinhas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bombinhas', 'SC', 'bombinhas', 'V1-C-108385', 4202453, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bombas', 'bombas', 'V1-D-499987'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536174'),
  (NULL::uuid, 'Distrito de Canto Grande', 'distrito-de-canto-grande', 'V1-D-536078'),
  (NULL::uuid, 'José Amândio', 'jose-amandio', 'V1-D-499203'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-492092'),
  (NULL::uuid, 'Lagoinha', 'lagoinha', 'V1-D-499283'),
  (NULL::uuid, 'Mariscal', 'mariscal', 'V1-D-499604'),
  (NULL::uuid, 'Morrinhos', 'morrinhos', 'V1-D-499583'),
  (NULL::uuid, 'Praia Vermelha', 'praia-vermelha', 'V1-D-495581'),
  (NULL::uuid, 'Praia da Conceição', 'praia-da-conceicao', 'V1-D-499744'),
  (NULL::uuid, 'Praia da Tainha', 'praia-da-tainha', 'V1-D-495580'),
  (NULL::uuid, 'Praia do Embrulho', 'praia-do-embrulho', 'V1-D-495582'),
  (NULL::uuid, 'Quatro Ilhas', 'quatro-ilhas', 'V1-D-499788'),
  (NULL::uuid, 'Zimbros', 'zimbros', 'V1-D-499584')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202453
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Jardim da Serra/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Jardim da Serra', 'SC', 'bom-jardim-da-serra', 'V1-C-108380', 4202503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536221')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Jesus/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Jesus', 'SC', 'bom-jesus', 'V1-C-108381', 4202537, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534836')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202537
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Jesus do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Jesus do Oeste', 'SC', 'bom-jesus-do-oeste', 'V1-C-108382', 4202578, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534837')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202578
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Retiro/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Retiro', 'SC', 'bom-retiro', 'V1-C-108383', 4202602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536226')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Botuverá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Botuverá', 'SC', 'botuvera', 'V1-C-108386', 4202701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536185'),
  (NULL::uuid, 'Águas Negras', 'aguas-negras', 'V1-D-495251')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Braço do Norte/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Braço do Norte', 'SC', 'braco-do-norte', 'V1-C-108387', 4202800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536242')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Braço do Trombudo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Braço do Trombudo', 'SC', 'braco-do-trombudo', 'V1-C-108388', 4202859, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535220')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202859
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brunópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brunópolis', 'SC', 'brunopolis', 'V1-C-108389', 4202875, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534838'),
  (NULL::uuid, 'Marombas', 'marombas', 'V1-D-551372')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202875
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brusque/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brusque', 'SC', 'brusque', 'V1-C-108390', 4202909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Azambuja', 'azambuja', 'V1-D-513818'),
  (NULL::uuid, 'Bateas', 'bateas', 'V1-D-513819'),
  (NULL::uuid, 'Cedrinho', 'cedrinho', 'V1-D-513820'),
  (NULL::uuid, 'Cedro Alto', 'cedro-alto', 'V1-D-550478'),
  (NULL::uuid, 'Cedro Grande', 'cedro-grande', 'V1-D-495250'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513821'),
  (NULL::uuid, 'Centro II', 'centro-ii', 'V1-D-499006'),
  (NULL::uuid, 'Dom Joaquim', 'dom-joaquim', 'V1-D-513822'),
  (NULL::uuid, 'Guabiruba', 'guabiruba', 'V1-D-495249'),
  (NULL::uuid, 'Guarani', 'guarani', 'V1-D-513823'),
  (NULL::uuid, 'Jardim Maluche', 'jardim-maluche', 'V1-D-513826'),
  (NULL::uuid, 'Limeira', 'limeira', 'V1-D-513824'),
  (NULL::uuid, 'Limoeiro', 'limoeiro', 'V1-D-513825'),
  (NULL::uuid, 'Nova Brasília', 'nova-brasilia', 'V1-D-513827'),
  (NULL::uuid, 'Paquetá', 'paqueta', 'V1-D-499538'),
  (NULL::uuid, 'Ponta Russa', 'ponta-russa', 'V1-D-554248'),
  (NULL::uuid, 'Poço Fundo', 'poco-fundo', 'V1-D-513828'),
  (NULL::uuid, 'Primeiro de Maio', 'primeiro-de-maio', 'V1-D-513830'),
  (NULL::uuid, 'Rainha', 'rainha', 'V1-D-492077'),
  (NULL::uuid, 'Rio Branco', 'rio-branco', 'V1-D-513831'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-513832'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-513833'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-513834'),
  (NULL::uuid, 'Souza Cruz', 'souza-cruz', 'V1-D-513837'),
  (NULL::uuid, 'Steffen', 'steffen', 'V1-D-513838'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-548501'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-513835'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-513836'),
  (NULL::uuid, 'Tomás Coelho', 'tomas-coelho', 'V1-D-513839'),
  (NULL::uuid, 'Volta Grande', 'volta-grande', 'V1-D-495248'),
  (NULL::uuid, 'Zantão', 'zantao', 'V1-D-554249'),
  (NULL::uuid, 'Águas Claras', 'aguas-claras', 'V1-D-513817')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4202909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caçador/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caçador', 'SC', 'cacador', 'V1-C-108391', 4203006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Bonito', 'alto-bonito', 'V1-D-495579'),
  (NULL::uuid, 'Bello', 'bello', 'V1-D-499202'),
  (NULL::uuid, 'Berger', 'berger', 'V1-D-491432'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-495578'),
  (NULL::uuid, 'Bom Sucesso', 'bom-sucesso', 'V1-D-491431'),
  (NULL::uuid, 'Cará', 'cara', 'V1-D-494727'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536099'),
  (NULL::uuid, 'Der', 'der', 'V1-D-494907'),
  (NULL::uuid, 'Figueroa', 'figueroa', 'V1-D-495577'),
  (NULL::uuid, 'Gioppo', 'gioppo', 'V1-D-495576'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-495575'),
  (NULL::uuid, 'Interior', 'interior', 'V1-D-495307'),
  (NULL::uuid, 'Kurtz', 'kurtz', 'V1-D-491430'),
  (NULL::uuid, 'Martello', 'martello', 'V1-D-495574'),
  (NULL::uuid, 'Municípios', 'municipios', 'V1-D-495306'),
  (NULL::uuid, 'Nossa Senhora Salete', 'nossa-senhora-salete', 'V1-D-492091'),
  (NULL::uuid, 'Rancho Fundo', 'rancho-fundo', 'V1-D-499477'),
  (NULL::uuid, 'Reunidas', 'reunidas', 'V1-D-495573'),
  (NULL::uuid, 'Santelmo', 'santelmo', 'V1-D-495572'),
  (NULL::uuid, 'Sorgatto', 'sorgatto', 'V1-D-493169'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-495571'),
  (NULL::uuid, 'Vereda dos Trevos', 'vereda-dos-trevos', 'V1-D-495570')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caibi/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caibi', 'SC', 'caibi', 'V1-C-108394', 4203105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536100')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Calmon/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Calmon', 'SC', 'calmon', 'V1-C-108395', 4203154, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538088')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203154
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Camboriú/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Camboriú', 'SC', 'camboriu', 'V1-C-108396', 4203204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areias', 'areias', 'V1-D-499621'),
  (NULL::uuid, 'Braço', 'braco', 'V1-D-499501'),
  (NULL::uuid, 'Canhanduba', 'canhanduba', 'V1-D-499588'),
  (NULL::uuid, 'Cedro', 'cedro', 'V1-D-499620'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536181'),
  (NULL::uuid, 'Cerro', 'cerro', 'V1-D-499016'),
  (NULL::uuid, 'Conde Vila Verde', 'conde-vila-verde', 'V1-D-494146'),
  (NULL::uuid, 'Encantada', 'encantada', 'V1-D-495305'),
  (NULL::uuid, 'Jardim Del Rey', 'jardim-del-rey', 'V1-D-499476'),
  (NULL::uuid, 'Jardim Dona Helena', 'jardim-dona-helena', 'V1-D-494284'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-499367'),
  (NULL::uuid, 'Lidia Duarte', 'lidia-duarte', 'V1-D-492838'),
  (NULL::uuid, 'Macacos', 'macacos', 'V1-D-499339'),
  (NULL::uuid, 'Monte Alegre', 'monte-alegre', 'V1-D-499786'),
  (NULL::uuid, 'Morretes', 'morretes', 'V1-D-493705'),
  (NULL::uuid, 'Rio Pequeno', 'rio-pequeno', 'V1-D-499785'),
  (NULL::uuid, 'Rio do Meio', 'rio-do-meio', 'V1-D-499589'),
  (NULL::uuid, 'Santa Regina', 'santa-regina', 'V1-D-499622'),
  (NULL::uuid, 'Santa Regina II', 'santa-regina-ii', 'V1-D-491740'),
  (NULL::uuid, 'Santa Regina IV', 'santa-regina-iv', 'V1-D-499618'),
  (NULL::uuid, 'Santa Regina V', 'santa-regina-v', 'V1-D-499612'),
  (NULL::uuid, 'Santa Regina VI', 'santa-regina-vi', 'V1-D-499019'),
  (NULL::uuid, 'São Francisco de Assis', 'sao-francisco-de-assis', 'V1-D-499619'),
  (NULL::uuid, 'Tabuleiro', 'tabuleiro', 'V1-D-499795'),
  (NULL::uuid, 'Várzea do Ranchinho', 'varzea-do-ranchinho', 'V1-D-556815')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capão Alto/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capão Alto', 'SC', 'capao-alto', 'V1-C-108408', 4203253, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536213')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203253
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Alegre/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Alegre', 'SC', 'campo-alegre', 'V1-C-108400', 4203303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Avenca do Rio Negro', 'avenca-do-rio-negro', 'V1-D-495161'),
  (NULL::uuid, 'Avenquinha', 'avenquinha', 'V1-D-499282'),
  (NULL::uuid, 'Bateias de Baixo', 'bateias-de-baixo', 'V1-D-533047'),
  (NULL::uuid, 'Bateias de Cima', 'bateias-de-cima', 'V1-D-495569'),
  (NULL::uuid, 'Belo Horizonte', 'belo-horizonte', 'V1-D-499281'),
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-499280'),
  (NULL::uuid, 'Campinas', 'campinas', 'V1-D-495304'),
  (NULL::uuid, 'Cascatas', 'cascatas', 'V1-D-499279'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538059'),
  (NULL::uuid, 'Corredeiras', 'corredeiras', 'V1-D-493168'),
  (NULL::uuid, 'Cubatao', 'cubatao', 'V1-D-498898'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-499011'),
  (NULL::uuid, 'Fragosos', 'fragosos', 'V1-D-495568'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-499278'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-499010'),
  (NULL::uuid, 'Magueira Velha', 'magueira-velha', 'V1-D-494906'),
  (NULL::uuid, 'Pinhais', 'pinhais', 'V1-D-495567'),
  (NULL::uuid, 'Piske', 'piske', 'V1-D-494905'),
  (NULL::uuid, 'Postema', 'postema', 'V1-D-491429'),
  (NULL::uuid, 'Ribeirão do Meio', 'ribeirao-do-meio', 'V1-D-494904'),
  (NULL::uuid, 'Rio Represo', 'rio-represo', 'V1-D-495566'),
  (NULL::uuid, 'Rio Vermelho', 'rio-vermelho', 'V1-D-499012'),
  (NULL::uuid, 'Saltinho', 'saltinho', 'V1-D-494903'),
  (NULL::uuid, 'Salto', 'salto', 'V1-D-499338'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-495155'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-495303'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-499366'),
  (NULL::uuid, 'Tijucume', 'tijucume', 'V1-D-495565'),
  (NULL::uuid, 'Ximbuva', 'ximbuva', 'V1-D-495564')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Belo do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Belo do Sul', 'SC', 'campo-belo-do-sul', 'V1-C-108401', 4203402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536216')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Erê/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Erê', 'SC', 'campo-ere', 'V1-C-108402', 4203501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536101')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campos Novos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campos Novos', 'SC', 'campos-novos', 'V1-C-108403', 4203600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-491444'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536102'),
  (NULL::uuid, 'ElDourado', 'eldourado', 'V1-D-491443'),
  (NULL::uuid, 'Ernesto Zortéa', 'ernesto-zortea', 'V1-D-490613'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-491446'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-491442'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-491440'),
  (NULL::uuid, 'Nossa Senhora de Lourdes', 'nossa-senhora-de-lourdes', 'V1-D-491445'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-491447'),
  (NULL::uuid, 'Senhor Bom Jesus', 'senhor-bom-jesus', 'V1-D-491046'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-491441')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Canelinha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Canelinha', 'SC', 'canelinha', 'V1-C-108405', 4203709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536176')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Canoinhas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Canoinhas', 'SC', 'canoinhas', 'V1-C-108407', 4203808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto das Palmeiras', 'alto-das-palmeiras', 'V1-D-556393'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-556395'),
  (NULL::uuid, 'Campo da Agua Verde', 'campo-da-agua-verde', 'V1-D-549904'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538060'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-556391'),
  (NULL::uuid, 'Piedade', 'piedade', 'V1-D-556396'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-534584'),
  (NULL::uuid, 'Salto do Água Verde', 'salto-do-agua-verde', 'V1-D-556389'),
  (NULL::uuid, 'Sossego', 'sossego', 'V1-D-556394'),
  (NULL::uuid, 'Tricolin', 'tricolin', 'V1-D-556392'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-556390')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capinzal/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capinzal', 'SC', 'capinzal', 'V1-C-108409', 4203907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Alegre', 'alto-alegre', 'V1-D-538082'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536103')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capivari de Baixo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capivari de Baixo', 'SC', 'capivari-de-baixo', 'V1-C-108410', 4203956, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538080')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4203956
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Catanduvas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Catanduvas', 'SC', 'catanduvas', 'V1-C-108412', 4204004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536104')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caxambu do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caxambu do Sul', 'SC', 'caxambu-do-sul', 'V1-C-108414', 4204103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536105')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Celso Ramos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Celso Ramos', 'SC', 'celso-ramos', 'V1-C-108416', 4204152, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536218')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204152
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cerro Negro/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cerro Negro', 'SC', 'cerro-negro', 'V1-C-108417', 4204178, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535395')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204178
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Chapadão do Lageado/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Chapadão do Lageado', 'SC', 'chapadao-do-lageado', 'V1-C-108418', 4204194, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535396')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204194
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Chapecó/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Chapecó', 'SC', 'chapeco', 'V1-C-108419', 4204202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-530014'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-513840'),
  (NULL::uuid, 'Belvedere', 'belvedere', 'V1-D-513841'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-513842'),
  (NULL::uuid, 'Bom Pastor', 'bom-pastor', 'V1-D-551882'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513843'),
  (NULL::uuid, 'Centro (Marechal Bormann)', 'centro-marechal-bormann', 'V1-D-551940'),
  (NULL::uuid, 'Colatto', 'colatto', 'V1-D-492570'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-513844'),
  (NULL::uuid, 'Distrito Industrial Flávio Baldissera', 'distrito-industrial-flavio-baldissera', 'V1-D-551883'),
  (NULL::uuid, 'Efapi', 'efapi', 'V1-D-513845'),
  (NULL::uuid, 'Eldorado', 'eldorado', 'V1-D-513846'),
  (NULL::uuid, 'Engenho Braun', 'engenho-braun', 'V1-D-530009'),
  (NULL::uuid, 'Esplanada', 'esplanada', 'V1-D-513847'),
  (NULL::uuid, 'Interior', 'interior', 'V1-D-499492'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-513848'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-513849'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-498897'),
  (NULL::uuid, 'Loteamento Espelho das Águas', 'loteamento-espelho-das-aguas', 'V1-D-494726'),
  (NULL::uuid, 'Líder', 'lider', 'V1-D-513850'),
  (NULL::uuid, 'Maria Goretti', 'maria-goretti', 'V1-D-513851'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-513852'),
  (NULL::uuid, 'Paraíso', 'paraiso', 'V1-D-492290'),
  (NULL::uuid, 'Parque das Palmeiras', 'parque-das-palmeiras', 'V1-D-541739'),
  (NULL::uuid, 'Passo dos Fortes', 'passo-dos-fortes', 'V1-D-513853'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-529991'),
  (NULL::uuid, 'Presidente Médici', 'presidente-medici', 'V1-D-513854'),
  (NULL::uuid, 'Quedas do Palmital', 'quedas-do-palmital', 'V1-D-513855'),
  (NULL::uuid, 'SAIC', 'saic', 'V1-D-513856'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-513857'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-513858'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-513861'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-513859'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-513860'),
  (NULL::uuid, 'Thiago', 'thiago', 'V1-D-495154'),
  (NULL::uuid, 'Trevo', 'trevo', 'V1-D-530370'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-513862'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-513863'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-530369'),
  (NULL::uuid, 'Vila Zonta', 'vila-zonta', 'V1-D-495563')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cocal do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cocal do Sul', 'SC', 'cocal-do-sul', 'V1-C-108421', 4204251, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536265')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204251
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Concórdia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Concórdia', 'SC', 'concordia', 'V1-C-108424', 4204301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arvoredo', 'arvoredo', 'V1-D-556143'),
  (NULL::uuid, 'Catarina Fontana', 'catarina-fontana', 'V1-D-556142'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536106'),
  (NULL::uuid, 'Cinquentenário', 'cinquentenario', 'V1-D-556141'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-556140'),
  (NULL::uuid, 'Flamengo', 'flamengo', 'V1-D-556139'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-556138'),
  (NULL::uuid, 'Guilherme Reich', 'guilherme-reich', 'V1-D-556117'),
  (NULL::uuid, 'Imigrantes', 'imigrantes', 'V1-D-556118'),
  (NULL::uuid, 'Imperial', 'imperial', 'V1-D-556119'),
  (NULL::uuid, 'Industriários', 'industriarios', 'V1-D-556120'),
  (NULL::uuid, 'Itaíba', 'itaiba', 'V1-D-556121'),
  (NULL::uuid, 'Liberdade', 'liberdade', 'V1-D-556122'),
  (NULL::uuid, 'Linha São Paulo', 'linha-sao-paulo', 'V1-D-556123'),
  (NULL::uuid, 'Loteamento Novo Horizonte', 'loteamento-novo-horizonte', 'V1-D-556127'),
  (NULL::uuid, 'Loteamento Poente do Sol', 'loteamento-poente-do-sol', 'V1-D-556129'),
  (NULL::uuid, 'Loteamento Portinari', 'loteamento-portinari', 'V1-D-556130'),
  (NULL::uuid, 'Natureza', 'natureza', 'V1-D-556125'),
  (NULL::uuid, 'Nações', 'nacoes', 'V1-D-556124'),
  (NULL::uuid, 'Nossa Senhora Salete', 'nossa-senhora-salete', 'V1-D-556126'),
  (NULL::uuid, 'Parque de Exposições', 'parque-de-exposicoes', 'V1-D-556128'),
  (NULL::uuid, 'Petr?polis', 'petrpolis', 'V1-D-556281'),
  (NULL::uuid, 'Posto 100', 'posto-100', 'V1-D-556131'),
  (NULL::uuid, 'Primavera', 'primavera', 'V1-D-556132'),
  (NULL::uuid, 'Salete', 'salete', 'V1-D-556282'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-556133'),
  (NULL::uuid, 'Sintrial', 'sintrial', 'V1-D-556136'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-556134'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-556135'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-556137')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cordilheira Alta/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cordilheira Alta', 'SC', 'cordilheira-alta', 'V1-C-108425', 4204350, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534841')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204350
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coronel Freitas/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coronel Freitas', 'SC', 'coronel-freitas', 'V1-C-108426', 4204400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536107')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coronel Martins/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coronel Martins', 'SC', 'coronel-martins', 'V1-C-108427', 4204459, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534842')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204459
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Corupá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Corupá', 'SC', 'corupa', 'V1-C-108429', 4204509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Ano Bom', 'ano-bom', 'V1-D-494000'),
  (NULL::uuid, 'Bomplandt', 'bomplandt', 'V1-D-493999'),
  (NULL::uuid, 'Caminho Pequeno', 'caminho-pequeno', 'V1-D-493998'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538061'),
  (NULL::uuid, 'Itapocu', 'itapocu', 'V1-D-493997'),
  (NULL::uuid, 'João Tozini', 'joao-tozini', 'V1-D-493579'),
  (NULL::uuid, 'Pedra de Amolar', 'pedra-de-amolar', 'V1-D-491428'),
  (NULL::uuid, 'Poço da Anta', 'poco-da-anta', 'V1-D-493578'),
  (NULL::uuid, 'Rio Novo', 'rio-novo', 'V1-D-493996'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-493580'),
  (NULL::uuid, 'Vila Izabel', 'vila-izabel', 'V1-D-493982'),
  (NULL::uuid, 'XV de Novembro', 'xv-de-novembro', 'V1-D-493577')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Correia Pinto/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Correia Pinto', 'SC', 'correia-pinto', 'V1-C-108428', 4204558, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536211'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-499645')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204558
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Criciúma/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Criciúma', 'SC', 'criciuma', 'V1-C-108430', 4204608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Ana Maria', 'ana-maria', 'V1-D-513864'),
  (NULL::uuid, 'Argentina', 'argentina', 'V1-D-513865'),
  (NULL::uuid, 'Arquimedes Naspolini', 'arquimedes-naspolini', 'V1-D-513866'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-513867'),
  (NULL::uuid, 'Bosque do Repouso', 'bosque-do-repouso', 'V1-D-550935'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-513868'),
  (NULL::uuid, 'Buenos Aires', 'buenos-aires', 'V1-D-554029'),
  (NULL::uuid, 'Capão Bonito', 'capao-bonito', 'V1-D-554033'),
  (NULL::uuid, 'Catarinense', 'catarinense', 'V1-D-550929'),
  (NULL::uuid, 'Ceará', 'ceara', 'V1-D-513869'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513870'),
  (NULL::uuid, 'Colonial', 'colonial', 'V1-D-513871'),
  (NULL::uuid, 'Coloninha Zilli', 'coloninha-zilli', 'V1-D-513872'),
  (NULL::uuid, 'Comerciário', 'comerciario', 'V1-D-513873'),
  (NULL::uuid, 'Cristo Redentor', 'cristo-redentor', 'V1-D-549475'),
  (NULL::uuid, 'Cruzeiro do Sul', 'cruzeiro-do-sul', 'V1-D-513875'),
  (NULL::uuid, 'Dagostin', 'dagostin', 'V1-D-551485'),
  (NULL::uuid, 'Demboski', 'demboski', 'V1-D-551487'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-550928'),
  (NULL::uuid, 'Estaçãozinha', 'estacaozinha', 'V1-D-550932'),
  (NULL::uuid, 'Fábio Silva', 'fabio-silva', 'V1-D-550746'),
  (NULL::uuid, 'Imigrantes', 'imigrantes', 'V1-D-513876'),
  (NULL::uuid, 'Imperatriz', 'imperatriz', 'V1-D-550917'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-513877'),
  (NULL::uuid, 'Jardim Maristela', 'jardim-maristela', 'V1-D-513878'),
  (NULL::uuid, 'Jardim Montevidéu', 'jardim-montevideu', 'V1-D-550916'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-513879'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-551481'),
  (NULL::uuid, 'Laranjinha', 'laranjinha', 'V1-D-513880'),
  (NULL::uuid, 'Liberdade', 'liberdade', 'V1-D-550926'),
  (NULL::uuid, 'Linha Anta', 'linha-anta', 'V1-D-552619'),
  (NULL::uuid, 'Linha Batista', 'linha-batista', 'V1-D-554017'),
  (NULL::uuid, 'Linha Três Ribeirões', 'linha-tres-ribeiroes', 'V1-D-494534'),
  (NULL::uuid, 'Lote Seis', 'lote-seis', 'V1-D-513881'),
  (NULL::uuid, 'Maria Céu', 'maria-ceu', 'V1-D-513882'),
  (NULL::uuid, 'Metropol', 'metropol', 'V1-D-513883'),
  (NULL::uuid, 'Michel', 'michel', 'V1-D-513884'),
  (NULL::uuid, 'Milanese', 'milanese', 'V1-D-550934'),
  (NULL::uuid, 'Mina Brasil', 'mina-brasil', 'V1-D-513885'),
  (NULL::uuid, 'Mina União', 'mina-uniao', 'V1-D-513888'),
  (NULL::uuid, 'Mina do Mato', 'mina-do-mato', 'V1-D-513886'),
  (NULL::uuid, 'Mina do Toco', 'mina-do-toco', 'V1-D-551538'),
  (NULL::uuid, 'Mineira Nova', 'mineira-nova', 'V1-D-513889'),
  (NULL::uuid, 'Mineira Velha', 'mineira-velha', 'V1-D-513890'),
  (NULL::uuid, 'Monte Castelo', 'monte-castelo', 'V1-D-550925'),
  (NULL::uuid, 'Morro Estevão', 'morro-estevao', 'V1-D-550915'),
  (NULL::uuid, 'Mãe Luzia', 'mae-luzia', 'V1-D-529952'),
  (NULL::uuid, 'Nossa Senhora da Salete', 'nossa-senhora-da-salete', 'V1-D-513891'),
  (NULL::uuid, 'Nossa Senhora do Carmo', 'nossa-senhora-do-carmo', 'V1-D-551536'),
  (NULL::uuid, 'Operária Nova', 'operaria-nova', 'V1-D-513892'),
  (NULL::uuid, 'Paraíso', 'paraiso', 'V1-D-513893'),
  (NULL::uuid, 'Paulo de Frontin', 'paulo-de-frontin', 'V1-D-494533'),
  (NULL::uuid, 'Pedro Zanivan', 'pedro-zanivan', 'V1-D-551483'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-513895'),
  (NULL::uuid, 'Pio Corrêa', 'pio-correa', 'V1-D-513896'),
  (NULL::uuid, 'Poço Um', 'poco-um', 'V1-D-550933'),
  (NULL::uuid, 'Primeira Linha', 'primeira-linha', 'V1-D-551482'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-550914'),
  (NULL::uuid, 'Promorar Vila Vitória', 'promorar-vila-vitoria', 'V1-D-550918'),
  (NULL::uuid, 'Próspera', 'prospera', 'V1-D-513898'),
  (NULL::uuid, 'Quarta Linha', 'quarta-linha', 'V1-D-513899'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-513916'),
  (NULL::uuid, 'Renascer', 'renascer', 'V1-D-550922'),
  (NULL::uuid, 'Rio Maina', 'rio-maina', 'V1-D-513900'),
  (NULL::uuid, 'Sangão', 'sangao', 'V1-D-513901'),
  (NULL::uuid, 'Santa Augusta', 'santa-augusta', 'V1-D-513902'),
  (NULL::uuid, 'Santa Bárbara', 'santa-barbara', 'V1-D-513903'),
  (NULL::uuid, 'Santa Catarina', 'santa-catarina', 'V1-D-513904'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-513905'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-513906'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-513908'),
  (NULL::uuid, 'São Defende', 'sao-defende', 'V1-D-513909'),
  (NULL::uuid, 'São Domingos', 'sao-domingos', 'V1-D-551486'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-513910'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-513911'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-513912'),
  (NULL::uuid, 'São Marcos', 'sao-marcos', 'V1-D-529965'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-550919'),
  (NULL::uuid, 'São Simão', 'sao-simao', 'V1-D-513913'),
  (NULL::uuid, 'Tereza Cristina', 'tereza-cristina', 'V1-D-550936'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-513914'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-513915'),
  (NULL::uuid, 'Verdinho', 'verdinho', 'V1-D-551484'),
  (NULL::uuid, 'Vila Belmiro', 'vila-belmiro', 'V1-D-554036'),
  (NULL::uuid, 'Vila Floresta', 'vila-floresta', 'V1-D-550913'),
  (NULL::uuid, 'Vila Floresta II', 'vila-floresta-ii', 'V1-D-550923'),
  (NULL::uuid, 'Vila Francesa', 'vila-francesa', 'V1-D-550924'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-550927'),
  (NULL::uuid, 'Vila Macarini', 'vila-macarini', 'V1-D-513917'),
  (NULL::uuid, 'Vila Manaus', 'vila-manaus', 'V1-D-548979'),
  (NULL::uuid, 'Vila Miguel', 'vila-miguel', 'V1-D-550931'),
  (NULL::uuid, 'Vila Nova Esperança', 'vila-nova-esperanca', 'V1-D-513874'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-550921'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-513918'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-550920'),
  (NULL::uuid, 'Vila Visconde', 'vila-visconde', 'V1-D-513919'),
  (NULL::uuid, 'Vila Zuleima', 'vila-zuleima', 'V1-D-513920'),
  (NULL::uuid, 'Wosocris', 'wosocris', 'V1-D-550930')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cunha Porã/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cunha Porã', 'SC', 'cunha-pora', 'V1-C-108431', 4204707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536108')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cunhataí/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cunhataí', 'SC', 'cunhatai', 'V1-C-108432', 4204756, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534843')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204756
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Curitibanos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Curitibanos', 'SC', 'curitibanos', 'V1-C-108433', 4204806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-499201'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534831'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-495562'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-492090'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-543146'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-499002'),
  (NULL::uuid, 'Água Santa', 'agua-santa', 'V1-D-494661')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Descanso/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Descanso', 'SC', 'descanso', 'V1-C-108436', 4204905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cento', 'cento', 'V1-D-536109'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496592')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4204905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dionísio Cerqueira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dionísio Cerqueira', 'SC', 'dionisio-cerqueira', 'V1-C-108437', 4205001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536110')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dona Emma/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dona Emma', 'SC', 'dona-emma', 'V1-C-108438', 4205100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535313')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Doutor Pedrinho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Doutor Pedrinho', 'SC', 'doutor-pedrinho', 'V1-C-108439', 4205159, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535314')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205159
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Entre Rios/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Entre Rios', 'SC', 'entre-rios', 'V1-C-108442', 4205175, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534844')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205175
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ermo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ermo', 'SC', 'ermo', 'V1-C-108443', 4205191, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535397')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205191
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Erval Velho/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Erval Velho', 'SC', 'erval-velho', 'V1-C-108444', 4205209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536111')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Faxinal dos Guedes/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Faxinal dos Guedes', 'SC', 'faxinal-dos-guedes', 'V1-C-108447', 4205308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536112')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Flor do Sertão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Flor do Sertão', 'SC', 'flor-do-sertao', 'V1-C-108451', 4205357, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534845')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205357
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Florianópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Florianópolis', 'SC', 'florianopolis', 'V1-C-108452', 4205407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Abraão', 'abraao', 'V1-D-513921'),
  (NULL::uuid, 'Agronômica', 'agronomica', 'V1-D-513922'),
  (NULL::uuid, 'Armação do Pântano do Sul', 'armacao-do-pantano-do-sul', 'V1-D-513923'),
  (NULL::uuid, 'Balneário', 'balneario', 'V1-D-513924'),
  (NULL::uuid, 'Barra da Lagoa', 'barra-da-lagoa', 'V1-D-513925'),
  (NULL::uuid, 'Barreiros', 'barreiros', 'V1-D-498966'),
  (NULL::uuid, 'Beira Mar Norte', 'beira-mar-norte', 'V1-D-499192'),
  (NULL::uuid, 'Bom Abrigo', 'bom-abrigo', 'V1-D-513926'),
  (NULL::uuid, 'Cachoeira do Bom Jesus', 'cachoeira-do-bom-jesus', 'V1-D-513927'),
  (NULL::uuid, 'Cacupé', 'cacupe', 'V1-D-513928'),
  (NULL::uuid, 'Campeche', 'campeche', 'V1-D-513931'),
  (NULL::uuid, 'Canajurê', 'canajure', 'V1-D-499329'),
  (NULL::uuid, 'Canasvieiras', 'canasvieiras', 'V1-D-513932'),
  (NULL::uuid, 'Canto', 'canto', 'V1-D-537129'),
  (NULL::uuid, 'Canto da Lagoa', 'canto-da-lagoa', 'V1-D-498970'),
  (NULL::uuid, 'Capoeiras', 'capoeiras', 'V1-D-513933'),
  (NULL::uuid, 'Carianos', 'carianos', 'V1-D-513934'),
  (NULL::uuid, 'Carvoeira', 'carvoeira', 'V1-D-499400'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513936'),
  (NULL::uuid, 'Coloninha', 'coloninha', 'V1-D-513937'),
  (NULL::uuid, 'Coqueiros', 'coqueiros', 'V1-D-513938'),
  (NULL::uuid, 'Costa da Lagoa', 'costa-da-lagoa', 'V1-D-492720'),
  (NULL::uuid, 'Costeira do Pirajubaé', 'costeira-do-pirajubae', 'V1-D-513940'),
  (NULL::uuid, 'Córrego Grande', 'corrego-grande', 'V1-D-513939'),
  (NULL::uuid, 'Daniela', 'daniela', 'V1-D-513941'),
  (NULL::uuid, 'Estreito', 'estreito', 'V1-D-513942'),
  (NULL::uuid, 'Fátima', 'fatima', 'V1-D-495011'),
  (NULL::uuid, 'Ingleses do Rio Vermelho', 'ingleses-do-rio-vermelho', 'V1-D-513944'),
  (NULL::uuid, 'Itacorubi', 'itacorubi', 'V1-D-513945'),
  (NULL::uuid, 'Itaguaçu', 'itaguacu', 'V1-D-513946'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-499328'),
  (NULL::uuid, 'Jardim Atlântico', 'jardim-atlantico', 'V1-D-513947'),
  (NULL::uuid, 'José Mendes', 'jose-mendes', 'V1-D-513948'),
  (NULL::uuid, 'João Paulo', 'joao-paulo', 'V1-D-536379'),
  (NULL::uuid, 'Jurerê', 'jurere', 'V1-D-513949'),
  (NULL::uuid, 'Jurerê Internacional', 'jurere-internacional', 'V1-D-536486'),
  (NULL::uuid, 'Lagoa da Conceição', 'lagoa-da-conceicao', 'V1-D-513950'),
  (NULL::uuid, 'Monte Cristo', 'monte-cristo', 'V1-D-537025'),
  (NULL::uuid, 'Monte Verde', 'monte-verde', 'V1-D-536378'),
  (NULL::uuid, 'Morro da Cruz', 'morro-da-cruz', 'V1-D-492014'),
  (NULL::uuid, 'Morro das Pedras', 'morro-das-pedras', 'V1-D-548865'),
  (NULL::uuid, 'Muquém', 'muquem', 'V1-D-499327'),
  (NULL::uuid, 'Pantanal', 'pantanal', 'V1-D-513952'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-499377'),
  (NULL::uuid, 'Ponta das  Canas', 'ponta-das-canas', 'V1-D-536463'),
  (NULL::uuid, 'Porto da Lagoa', 'porto-da-lagoa', 'V1-D-493704'),
  (NULL::uuid, 'Praia Brava', 'praia-brava', 'V1-D-536464'),
  (NULL::uuid, 'Praia Mole', 'praia-mole', 'V1-D-499190'),
  (NULL::uuid, 'Praia da Lagoinha', 'praia-da-lagoinha', 'V1-D-499403'),
  (NULL::uuid, 'Praia do Forte', 'praia-do-forte', 'V1-D-1558157'),
  (NULL::uuid, 'Praia do Moçambik', 'praia-do-mocambik', 'V1-D-495324'),
  (NULL::uuid, 'Praia dos Açores', 'praia-dos-acores', 'V1-D-499191'),
  (NULL::uuid, 'Prainha', 'prainha', 'V1-D-492013'),
  (NULL::uuid, 'Pântano do Sul', 'pantano-do-sul', 'V1-D-513953'),
  (NULL::uuid, 'Ratones', 'ratones', 'V1-D-513956'),
  (NULL::uuid, 'Ribeirão da Ilha', 'ribeirao-da-ilha', 'V1-D-513957'),
  (NULL::uuid, 'Rio Tavares', 'rio-tavares', 'V1-D-513958'),
  (NULL::uuid, 'Rio Vermelho', 'rio-vermelho', 'V1-D-499623'),
  (NULL::uuid, 'Saco Grande', 'saco-grande', 'V1-D-513961'),
  (NULL::uuid, 'Saco dos Limões', 'saco-dos-limoes', 'V1-D-513960'),
  (NULL::uuid, 'Sambaqui', 'sambaqui', 'V1-D-513962'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-513963'),
  (NULL::uuid, 'Santinho', 'santinho', 'V1-D-499661'),
  (NULL::uuid, 'Santo Antônio de Lisboa', 'santo-antonio-de-lisboa', 'V1-D-513964'),
  (NULL::uuid, 'Serrinha', 'serrinha', 'V1-D-499200'),
  (NULL::uuid, 'São João do Rio Vermelho', 'sao-joao-do-rio-vermelho', 'V1-D-513959'),
  (NULL::uuid, 'Tapera', 'tapera', 'V1-D-513965'),
  (NULL::uuid, 'Trindade', 'trindade', 'V1-D-513966'),
  (NULL::uuid, 'Vargem Grande', 'vargem-grande', 'V1-D-513967'),
  (NULL::uuid, 'Vargem Pequena', 'vargem-pequena', 'V1-D-513968'),
  (NULL::uuid, 'Vargem do Bom Jesus', 'vargem-do-bom-jesus', 'V1-D-548110')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Formosa do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Formosa do Sul', 'SC', 'formosa-do-sul', 'V1-C-108453', 4205431, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534848')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205431
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Forquilhinha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Forquilhinha', 'SC', 'forquilhinha', 'V1-C-108454', 4205456, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536266')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205456
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fraiburgo/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fraiburgo', 'SC', 'fraiburgo', 'V1-C-108456', 4205506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536113')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Frei Rogério/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Frei Rogério', 'SC', 'frei-rogerio', 'V1-C-108458', 4205555, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534849')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205555
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Galvão/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Galvão', 'SC', 'galvao', 'V1-C-108459', 4205605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536114')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Garopaba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Garopaba', 'SC', 'garopaba', 'V1-C-108461', 4205704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Ambrósio', 'ambrosio', 'V1-D-499551'),
  (NULL::uuid, 'Areias Macacu', 'areias-macacu', 'V1-D-493448'),
  (NULL::uuid, 'Areias de Palhocinha', 'areias-de-palhocinha', 'V1-D-499015'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536209'),
  (NULL::uuid, 'Encantada', 'encantada', 'V1-D-491247'),
  (NULL::uuid, 'Ferraz', 'ferraz', 'V1-D-499553'),
  (NULL::uuid, 'Jardim Panorâmico', 'jardim-panoramico', 'V1-D-499552'),
  (NULL::uuid, 'Lagoa de Ibiraquera', 'lagoa-de-ibiraquera', 'V1-D-499309'),
  (NULL::uuid, 'Loteamento Village', 'loteamento-village', 'V1-D-493425'),
  (NULL::uuid, 'Morrinhos', 'morrinhos', 'V1-D-499617'),
  (NULL::uuid, 'Morro do Pinguirito', 'morro-do-pinguirito', 'V1-D-499352'),
  (NULL::uuid, 'Povoado de Campo D''una', 'povoado-de-campo-duna', 'V1-D-536210'),
  (NULL::uuid, 'Praia da Barra', 'praia-da-barra', 'V1-D-499199'),
  (NULL::uuid, 'Praia da Ferrugem', 'praia-da-ferrugem', 'V1-D-499402'),
  (NULL::uuid, 'Praia da Gamboa', 'praia-da-gamboa', 'V1-D-499651'),
  (NULL::uuid, 'Praia do Ouvidor', 'praia-do-ouvidor', 'V1-D-495134'),
  (NULL::uuid, 'Praia do Rosa', 'praia-do-rosa', 'V1-D-499401'),
  (NULL::uuid, 'Praia do Silveira', 'praia-do-silveira', 'V1-D-499399'),
  (NULL::uuid, 'Praia do Siriú', 'praia-do-siriu', 'V1-D-499373'),
  (NULL::uuid, 'Vigia', 'vigia', 'V1-D-499385')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Garuva/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Garuva', 'SC', 'garuva', 'V1-C-108462', 4205803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538062'),
  (NULL::uuid, 'Minas Velhas', 'minas-velhas', 'V1-D-490678'),
  (NULL::uuid, 'Urubuquara', 'urubuquara', 'V1-D-491048')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gaspar/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gaspar', 'SC', 'gaspar', 'V1-C-108463', 4205902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bateias', 'bateias', 'V1-D-556354'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-535308'),
  (NULL::uuid, 'Belchior Baixo', 'belchior-baixo', 'V1-D-491137'),
  (NULL::uuid, 'Belchior Central', 'belchior-central', 'V1-D-491136'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535307'),
  (NULL::uuid, 'Coloninha', 'coloninha', 'V1-D-556351'),
  (NULL::uuid, 'Figueira', 'figueira', 'V1-D-556352'),
  (NULL::uuid, 'Gaspar Grande', 'gaspar-grande', 'V1-D-556353'),
  (NULL::uuid, 'Gaspar Mirim', 'gaspar-mirim', 'V1-D-494251'),
  (NULL::uuid, 'Gasparinho', 'gasparinho', 'V1-D-536314'),
  (NULL::uuid, 'Gasparino', 'gasparino', 'V1-D-543147'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-556356'),
  (NULL::uuid, 'Margem Esquerda', 'margem-esquerda', 'V1-D-556357'),
  (NULL::uuid, 'Povoado de Barracão', 'povoado-de-barracao', 'V1-D-535221'),
  (NULL::uuid, 'Povoado de Belchior Alto', 'povoado-de-belchior-alto', 'V1-D-535222'),
  (NULL::uuid, 'Poço Grande', 'poco-grande', 'V1-D-556355'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-491339')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4205902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Governador Celso Ramos/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Governador Celso Ramos', 'SC', 'governador-celso-ramos', 'V1-C-108465', 4206009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areias de Baixo', 'areias-de-baixo', 'V1-D-495561'),
  (NULL::uuid, 'Areias de Cima', 'areias-de-cima', 'V1-D-495560'),
  (NULL::uuid, 'Areias do Meio', 'areias-do-meio', 'V1-D-494902'),
  (NULL::uuid, 'Armação da Piedade', 'armacao-da-piedade', 'V1-D-499610'),
  (NULL::uuid, 'Baía dos Golfinhos', 'baia-dos-golfinhos', 'V1-D-495224'),
  (NULL::uuid, 'Caieira', 'caieira', 'V1-D-499748'),
  (NULL::uuid, 'Caieiras do Norte', 'caieiras-do-norte', 'V1-D-494660'),
  (NULL::uuid, 'Calheiros', 'calheiros', 'V1-D-495559'),
  (NULL::uuid, 'Camboa', 'camboa', 'V1-D-495558'),
  (NULL::uuid, 'Canto dos Ganchos', 'canto-dos-ganchos', 'V1-D-495557'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533511'),
  (NULL::uuid, 'Fazenda da Armação', 'fazenda-da-armacao', 'V1-D-494659'),
  (NULL::uuid, 'Ganchos de Fora', 'ganchos-de-fora', 'V1-D-490843'),
  (NULL::uuid, 'Jordão', 'jordao', 'V1-D-495556'),
  (NULL::uuid, 'Palmas do Arvoredo', 'palmas-do-arvoredo', 'V1-D-491633'),
  (NULL::uuid, 'Praia Antenor', 'praia-antenor', 'V1-D-491455'),
  (NULL::uuid, 'Praia Costeira', 'praia-costeira', 'V1-D-495153'),
  (NULL::uuid, 'Praia Grande', 'praia-grande', 'V1-D-495247'),
  (NULL::uuid, 'Praia de Ganchos do Meio', 'praia-de-ganchos-do-meio', 'V1-D-495152'),
  (NULL::uuid, 'Praia de Palmas', 'praia-de-palmas', 'V1-D-499624')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Grão-Pará/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Grão-Pará', 'SC', 'grao-para', 'V1-C-108466', 4206108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536273')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gravatal/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gravatal', 'SC', 'gravatal', 'V1-C-108468', 4206207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536235'),
  (NULL::uuid, 'Povoado Termas do Gravatal', 'povoado-termas-do-gravatal', 'V1-D-536236')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guabiruba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guabiruba', 'SC', 'guabiruba', 'V1-C-108469', 4206306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aimoré', 'aimore', 'V1-D-495246'),
  (NULL::uuid, 'Alsácia', 'alsacia', 'V1-D-495245'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536182'),
  (NULL::uuid, 'Guabiruba Sul', 'guabiruba-sul', 'V1-D-499004'),
  (NULL::uuid, 'Planicie Alta', 'planicie-alta', 'V1-D-499545'),
  (NULL::uuid, 'Pomerânia', 'pomerania', 'V1-D-495244'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-495243')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraciaba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraciaba', 'SC', 'guaraciaba', 'V1-C-108471', 4206405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536115'),
  (NULL::uuid, 'Ouro Verde', 'ouro-verde', 'V1-D-550219')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaramirim/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaramirim', 'SC', 'guaramirim', 'V1-C-108472', 4206504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Amizade', 'amizade', 'V1-D-492669'),
  (NULL::uuid, 'Avaí', 'avai', 'V1-D-492360'),
  (NULL::uuid, 'Baira Rio', 'baira-rio', 'V1-D-492668'),
  (NULL::uuid, 'Bananal do Sul', 'bananal-do-sul', 'V1-D-492667'),
  (NULL::uuid, 'Barro Branco', 'barro-branco', 'V1-D-492666'),
  (NULL::uuid, 'Brüderthal I', 'bruderthal-i', 'V1-D-492644'),
  (NULL::uuid, 'Brüderthal II', 'bruderthal-ii', 'V1-D-492643'),
  (NULL::uuid, 'Caixa D Água', 'caixa-d-agua', 'V1-D-492665'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538063'),
  (NULL::uuid, 'Corticeira', 'corticeira', 'V1-D-492664'),
  (NULL::uuid, 'Dedo Grosso', 'dedo-grosso', 'V1-D-1558113'),
  (NULL::uuid, 'Escolinha', 'escolinha', 'V1-D-495555'),
  (NULL::uuid, 'Figueirinha', 'figueirinha', 'V1-D-492663'),
  (NULL::uuid, 'Guamiranga', 'guamiranga', 'V1-D-494901'),
  (NULL::uuid, 'Havai', 'havai', 'V1-D-494437'),
  (NULL::uuid, 'Ilha da Figueira', 'ilha-da-figueira', 'V1-D-492662'),
  (NULL::uuid, 'Imigrantes', 'imigrantes', 'V1-D-492661'),
  (NULL::uuid, 'Jacu-Açu I', 'jacu-acu-i', 'V1-D-492642'),
  (NULL::uuid, 'Jacu-Açu II', 'jacu-acu-ii', 'V1-D-492641'),
  (NULL::uuid, 'João Pessoa', 'joao-pessoa', 'V1-D-492645'),
  (NULL::uuid, 'Nova Esperança', 'nova-esperanca', 'V1-D-492660'),
  (NULL::uuid, 'Novo Tibagi', 'novo-tibagi', 'V1-D-492648'),
  (NULL::uuid, 'Perdidos', 'perdidos', 'V1-D-492647'),
  (NULL::uuid, 'Ponta Comprida', 'ponta-comprida', 'V1-D-492638'),
  (NULL::uuid, 'Poço Grande I', 'poco-grande-i', 'V1-D-492640'),
  (NULL::uuid, 'Poço Grande II', 'poco-grande-ii', 'V1-D-492639'),
  (NULL::uuid, 'Putanga', 'putanga', 'V1-D-492656'),
  (NULL::uuid, 'Quati', 'quati', 'V1-D-492655'),
  (NULL::uuid, 'Recanto Feliz', 'recanto-feliz', 'V1-D-492659'),
  (NULL::uuid, 'Ribeirão do Salto', 'ribeirao-do-salto', 'V1-D-492637'),
  (NULL::uuid, 'Rio Branco', 'rio-branco', 'V1-D-494072'),
  (NULL::uuid, 'Serenata', 'serenata', 'V1-D-492636'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-492646'),
  (NULL::uuid, 'Tibagi', 'tibagi', 'V1-D-492635'),
  (NULL::uuid, 'Timbiras', 'timbiras', 'V1-D-492658'),
  (NULL::uuid, 'Vila Amizade', 'vila-amizade', 'V1-D-492657')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarujá do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarujá do Sul', 'SC', 'guaruja-do-sul', 'V1-C-108473', 4206603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536116')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guatambú/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guatambú', 'SC', 'guatambu', 'V1-C-108475', 4206652, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534850')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206652
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Herval d'Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Herval d''Oeste', 'SC', 'herval-doeste', 'V1-C-108478', 4206702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536117')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibiam/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibiam', 'SC', 'ibiam', 'V1-C-108479', 4206751, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534851')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206751
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibicaré/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibicaré', 'SC', 'ibicare', 'V1-C-108480', 4206801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536118')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibirama/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibirama', 'SC', 'ibirama', 'V1-C-108482', 4206900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-492116'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535315'),
  (NULL::uuid, 'Dalbérgia', 'dalbergia', 'V1-D-499384'),
  (NULL::uuid, 'Nova Stettin', 'nova-stettin', 'V1-D-495554'),
  (NULL::uuid, 'Operário', 'operario', 'V1-D-491738'),
  (NULL::uuid, 'Padre Anchieta', 'padre-anchieta', 'V1-D-492115'),
  (NULL::uuid, 'Ponto Chic', 'ponto-chic', 'V1-D-499009'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-495553'),
  (NULL::uuid, 'Ribeirão Areado', 'ribeirao-areado', 'V1-D-492114'),
  (NULL::uuid, 'Ribeirão Taquaras', 'ribeirao-taquaras', 'V1-D-492113'),
  (NULL::uuid, 'Rio Rafael', 'rio-rafael', 'V1-D-492112'),
  (NULL::uuid, 'Rio Sellin', 'rio-sellin', 'V1-D-490871'),
  (NULL::uuid, 'Serra São Miguel', 'serra-sao-miguel', 'V1-D-495552')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4206900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Içara/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Içara', 'SC', 'icara', 'V1-C-108483', 4207007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Balneário Rincão', 'balneario-rincao', 'V1-D-535405'),
  (NULL::uuid, 'Barracão', 'barracao', 'V1-D-495133'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536259'),
  (NULL::uuid, 'Lagoa dos Esteves', 'lagoa-dos-esteves', 'V1-D-495551'),
  (NULL::uuid, 'Presidente Vargas', 'presidente-vargas', 'V1-D-556165'),
  (NULL::uuid, 'Raichaski', 'raichaski', 'V1-D-494328'),
  (NULL::uuid, 'Vila Manaus', 'vila-manaus', 'V1-D-494538'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-556164'),
  (NULL::uuid, 'Vila Suiça', 'vila-suica', 'V1-D-495550')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ilhota/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ilhota', 'SC', 'ilhota', 'V1-C-108484', 4207106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Baú', 'alto-bau', 'V1-D-492945'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-495549'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536095'),
  (NULL::uuid, 'Ilhotinha', 'ilhotinha', 'V1-D-494250')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Imaruí/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Imaruí', 'SC', 'imarui', 'V1-C-108485', 4207205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536247'),
  (NULL::uuid, 'Povoado Sítio Novo', 'povoado-sitio-novo', 'V1-D-536248')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Imbituba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Imbituba', 'SC', 'imbituba', 'V1-C-108486', 4207304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Arroio', 'alto-arroio', 'V1-D-556327'),
  (NULL::uuid, 'Araçatuba', 'aracatuba', 'V1-D-535407'),
  (NULL::uuid, 'Arroio', 'arroio', 'V1-D-556332'),
  (NULL::uuid, 'Arroio de Rosa', 'arroio-de-rosa', 'V1-D-556343'),
  (NULL::uuid, 'Auxiliadora', 'auxiliadora', 'V1-D-494865'),
  (NULL::uuid, 'Barra de Ibiraquera', 'barra-de-ibiraquera', 'V1-D-556341'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-556339'),
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-556326'),
  (NULL::uuid, 'Campo Duna', 'campo-duna', 'V1-D-556333'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536250'),
  (NULL::uuid, 'Guaiuba', 'guaiuba', 'V1-D-549059'),
  (NULL::uuid, 'Ibiraquera', 'ibiraquera', 'V1-D-544224'),
  (NULL::uuid, 'Itapiruba', 'itapiruba', 'V1-D-549054'),
  (NULL::uuid, 'Mirim', 'mirim', 'V1-D-556330'),
  (NULL::uuid, 'Morro de Mirim', 'morro-de-mirim', 'V1-D-556338'),
  (NULL::uuid, 'Nova Brasília', 'nova-brasilia', 'V1-D-556302'),
  (NULL::uuid, 'Paes Leme', 'paes-leme', 'V1-D-556324'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-556340'),
  (NULL::uuid, 'Porto de Vila', 'porto-de-vila', 'V1-D-556337'),
  (NULL::uuid, 'Povoado de Nova Brasília', 'povoado-de-nova-brasilia', 'V1-D-535408'),
  (NULL::uuid, 'Praia do Rosa', 'praia-do-rosa', 'V1-D-499381'),
  (NULL::uuid, 'Ribanceira', 'ribanceira', 'V1-D-556342'),
  (NULL::uuid, 'Roca Grande', 'roca-grande', 'V1-D-549058'),
  (NULL::uuid, 'Sagrada Família', 'sagrada-familia', 'V1-D-556329'),
  (NULL::uuid, 'Sambaqui', 'sambaqui', 'V1-D-556335'),
  (NULL::uuid, 'São Tomaz', 'sao-tomaz', 'V1-D-556334'),
  (NULL::uuid, 'Vila Alvorada', 'vila-alvorada', 'V1-D-556325'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-556331'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-556322'),
  (NULL::uuid, 'Vila Nova Alvorada', 'vila-nova-alvorada', 'V1-D-556323'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-556328'),
  (NULL::uuid, 'Village', 'village', 'V1-D-556336')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Imbuia/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Imbuia', 'SC', 'imbuia', 'V1-C-108487', 4207403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536196')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Indaial/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Indaial', 'SC', 'indaial', 'V1-C-108488', 4207502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arapongas', 'arapongas', 'V1-D-556520'),
  (NULL::uuid, 'Benedito', 'benedito', 'V1-D-556416'),
  (NULL::uuid, 'Carijós', 'carijos', 'V1-D-543536'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535316'),
  (NULL::uuid, 'Encano', 'encano', 'V1-D-494249'),
  (NULL::uuid, 'Encano Baixo', 'encano-baixo', 'V1-D-556410'),
  (NULL::uuid, 'Encano Central', 'encano-central', 'V1-D-556526'),
  (NULL::uuid, 'Encano do Norte', 'encano-do-norte', 'V1-D-556527'),
  (NULL::uuid, 'Encruzilhada', 'encruzilhada', 'V1-D-556531'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-556528'),
  (NULL::uuid, 'Estrada das Areias', 'estrada-das-areias', 'V1-D-556415'),
  (NULL::uuid, 'Estradinha', 'estradinha', 'V1-D-556530'),
  (NULL::uuid, 'Indaial (demais Setores)', 'indaial-demais-setores', 'V1-D-556521'),
  (NULL::uuid, 'João Paulo II', 'joao-paulo-ii', 'V1-D-556411'),
  (NULL::uuid, 'Morro do Barão', 'morro-do-barao', 'V1-D-556541'),
  (NULL::uuid, 'Mulde', 'mulde', 'V1-D-556532'),
  (NULL::uuid, 'Nações', 'nacoes', 'V1-D-538110'),
  (NULL::uuid, 'Passo Manso', 'passo-manso', 'V1-D-556533'),
  (NULL::uuid, 'Polaquia', 'polaquia', 'V1-D-556534'),
  (NULL::uuid, 'Ribeirão Kellerman', 'ribeirao-kellerman', 'V1-D-556535'),
  (NULL::uuid, 'Ribeirão Pedras', 'ribeirao-pedras', 'V1-D-556536'),
  (NULL::uuid, 'Ribeirão das Pedras', 'ribeirao-das-pedras', 'V1-D-556414'),
  (NULL::uuid, 'Rio Morto', 'rio-morto', 'V1-D-556413'),
  (NULL::uuid, 'Rio dos Cedros', 'rio-dos-cedros', 'V1-D-556537'),
  (NULL::uuid, 'Rodeio', 'rodeio', 'V1-D-556529'),
  (NULL::uuid, 'Rua Morto', 'rua-morto', 'V1-D-556538'),
  (NULL::uuid, 'Sol', 'sol', 'V1-D-556539'),
  (NULL::uuid, 'Tapajós', 'tapajos', 'V1-D-556540'),
  (NULL::uuid, 'Timbó', 'timbo', 'V1-D-556525'),
  (NULL::uuid, 'Warnow', 'warnow', 'V1-D-556412'),
  (NULL::uuid, 'das Nações', 'das-nacoes', 'V1-D-556522'),
  (NULL::uuid, 'do Sol', 'do-sol', 'V1-D-556523'),
  (NULL::uuid, 'dos Estados', 'dos-estados', 'V1-D-556524'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-556519')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iomerê/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iomerê', 'SC', 'iomere', 'V1-C-108492', 4207577, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534852')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207577
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipira', 'SC', 'ipira', 'V1-C-108493', 4207601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536119')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iporã do Oeste/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iporã do Oeste', 'SC', 'ipora-do-oeste', 'V1-C-108495', 4207650, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536120')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207650
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipuaçu/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipuaçu', 'SC', 'ipuacu', 'V1-C-108496', 4207684, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534853')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207684
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipumirim/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipumirim', 'SC', 'ipumirim', 'V1-C-108497', 4207700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536122')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iraceminha/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iraceminha', 'SC', 'iraceminha', 'V1-C-108498', 4207759, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536123')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207759
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irani/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irani', 'SC', 'irani', 'V1-C-108500', 4207809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536124')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irati/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irati', 'SC', 'irati', 'V1-C-108502', 4207858, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534854')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207858
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irineópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irineópolis', 'SC', 'irineopolis', 'V1-C-108503', 4207908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538064')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4207908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itá', 'SC', 'ita', 'V1-C-108504', 4208005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536125')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaiópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaiópolis', 'SC', 'itaiopolis', 'V1-C-108506', 4208104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-494248'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538065'),
  (NULL::uuid, 'Rio Vermelho', 'rio-vermelho', 'V1-D-495151'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-495548'),
  (NULL::uuid, 'Volta Triste', 'volta-triste', 'V1-D-495150'),
  (NULL::uuid, 'Xavier da Silva', 'xavier-da-silva', 'V1-D-494725')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itajaí/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itajaí', 'SC', 'itajai', 'V1-C-108507', 4208203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '1º Distrito Industrial', '1-distrito-industrial', 'V1-D-499585'),
  (NULL::uuid, 'Arraial dos Cunhas', 'arraial-dos-cunhas', 'V1-D-550807'),
  (NULL::uuid, 'Baia', 'baia', 'V1-D-550806'),
  (NULL::uuid, 'Balneário Santa Clara', 'balneario-santa-clara', 'V1-D-490815'),
  (NULL::uuid, 'Bambuzal', 'bambuzal', 'V1-D-491319'),
  (NULL::uuid, 'Barra Sul', 'barra-sul', 'V1-D-494900'),
  (NULL::uuid, 'Barra do Rio', 'barra-do-rio', 'V1-D-513969'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-495010'),
  (NULL::uuid, 'Brilhante I', 'brilhante-i', 'V1-D-550809'),
  (NULL::uuid, 'Brilhante II', 'brilhante-ii', 'V1-D-550810'),
  (NULL::uuid, 'Cabeçudas', 'cabecudas', 'V1-D-513970'),
  (NULL::uuid, 'Campeche', 'campeche', 'V1-D-550811'),
  (NULL::uuid, 'Canhanduba', 'canhanduba', 'V1-D-548863'),
  (NULL::uuid, 'Carvalho', 'carvalho', 'V1-D-499550'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513972'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-548864'),
  (NULL::uuid, 'Cordeiros', 'cordeiros', 'V1-D-513973'),
  (NULL::uuid, 'Costa Cavalcante', 'costa-cavalcante', 'V1-D-499539'),
  (NULL::uuid, 'Dom Bosco', 'dom-bosco', 'V1-D-513975'),
  (NULL::uuid, 'Espinheiros', 'espinheiros', 'V1-D-539483'),
  (NULL::uuid, 'Fazenda', 'fazenda', 'V1-D-513976'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-1558202'),
  (NULL::uuid, 'Fiúza Lima', 'fiuza-lima', 'V1-D-499277'),
  (NULL::uuid, 'Imarui', 'imarui', 'V1-D-499606'),
  (NULL::uuid, 'Itaipava', 'itaipava', 'V1-D-513981'),
  (NULL::uuid, 'Itamirim', 'itamirim', 'V1-D-499508'),
  (NULL::uuid, 'Limoeiro', 'limoeiro', 'V1-D-550812'),
  (NULL::uuid, 'Morro da Cruz', 'morro-da-cruz', 'V1-D-499586'),
  (NULL::uuid, 'Murta', 'murta', 'V1-D-499614'),
  (NULL::uuid, 'Nova Brasilia', 'nova-brasilia', 'V1-D-495547'),
  (NULL::uuid, 'Paciência', 'paciencia', 'V1-D-550808'),
  (NULL::uuid, 'Praia Brava', 'praia-brava', 'V1-D-513984'),
  (NULL::uuid, 'Promorar', 'promorar', 'V1-D-499226'),
  (NULL::uuid, 'Quilometro 12', 'quilometro-12', 'V1-D-550805'),
  (NULL::uuid, 'Ressacada', 'ressacada', 'V1-D-513982'),
  (NULL::uuid, 'Rio Bonito', 'rio-bonito', 'V1-D-499587'),
  (NULL::uuid, 'Rio do Meio', 'rio-do-meio', 'V1-D-499337'),
  (NULL::uuid, 'Salseiros', 'salseiros', 'V1-D-513983'),
  (NULL::uuid, 'Santa Regina', 'santa-regina', 'V1-D-499615'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-513985'),
  (NULL::uuid, 'São Judas', 'sao-judas', 'V1-D-513986'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-495149'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-553512'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-513987'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-513988')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapema/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapema', 'SC', 'itapema', 'V1-C-108509', 4208302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Areal', 'alto-areal', 'V1-D-498901'),
  (NULL::uuid, 'Alto São Bento', 'alto-sao-bento', 'V1-D-499662'),
  (NULL::uuid, 'Andorinha', 'andorinha', 'V1-D-499654'),
  (NULL::uuid, 'Bela Cruz', 'bela-cruz', 'V1-D-499752'),
  (NULL::uuid, 'Canto da Praia', 'canto-da-praia', 'V1-D-499563'),
  (NULL::uuid, 'Casa Branca', 'casa-branca', 'V1-D-499557'),
  (NULL::uuid, 'Castelo Branco', 'castelo-branco', 'V1-D-1558040'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536175'),
  (NULL::uuid, 'Ilhota', 'ilhota', 'V1-D-499562'),
  (NULL::uuid, 'Jardim Praia Mar', 'jardim-praia-mar', 'V1-D-499559'),
  (NULL::uuid, 'Meia Praia', 'meia-praia', 'V1-D-540348'),
  (NULL::uuid, 'Morretes', 'morretes', 'V1-D-499794'),
  (NULL::uuid, 'Praia Grossa', 'praia-grossa', 'V1-D-499750'),
  (NULL::uuid, 'Praia de Itapema', 'praia-de-itapema', 'V1-D-499751'),
  (NULL::uuid, 'Sertão do Trombudo', 'sertao-do-trombudo', 'V1-D-499561'),
  (NULL::uuid, 'Sertãozinho', 'sertaozinho', 'V1-D-499558'),
  (NULL::uuid, 'Tabuleiro dos Oliveiras', 'tabuleiro-dos-oliveiras', 'V1-D-499390'),
  (NULL::uuid, 'Várzea', 'varzea', 'V1-D-499560'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1558041')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapiranga/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapiranga', 'SC', 'itapiranga', 'V1-C-108510', 4208401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536126')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapoá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapoá', 'SC', 'itapoa', 'V1-C-108511', 4208450, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'A.S.C.B.', 'ascb', 'V1-D-494899'),
  (NULL::uuid, 'Bahamas I', 'bahamas-i', 'V1-D-495242'),
  (NULL::uuid, 'Balneario Praia das Conchas', 'balneario-praia-das-conchas', 'V1-D-495240'),
  (NULL::uuid, 'Balneario São José', 'balneario-sao-jose', 'V1-D-495237'),
  (NULL::uuid, 'Balneário Cambiju', 'balneario-cambiju', 'V1-D-495546'),
  (NULL::uuid, 'Balneário Itamar', 'balneario-itamar', 'V1-D-499487'),
  (NULL::uuid, 'Bamerindus', 'bamerindus', 'V1-D-1561196'),
  (NULL::uuid, 'Barra do Sai', 'barra-do-sai', 'V1-D-499566'),
  (NULL::uuid, 'Brandalize', 'brandalize', 'V1-D-499564'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-499003'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499743'),
  (NULL::uuid, 'Condor', 'condor', 'V1-D-495132'),
  (NULL::uuid, 'Continental', 'continental', 'V1-D-1561194'),
  (NULL::uuid, 'Estrela', 'estrela', 'V1-D-494532'),
  (NULL::uuid, 'Farol de Itapoá II', 'farol-de-itapoa-ii', 'V1-D-499502'),
  (NULL::uuid, 'Figueira do Pontal', 'figueira-do-pontal', 'V1-D-495545'),
  (NULL::uuid, 'Garuva', 'garuva', 'V1-D-494898'),
  (NULL::uuid, 'Imperador', 'imperador', 'V1-D-495544'),
  (NULL::uuid, 'Ipacaray', 'ipacaray', 'V1-D-495223'),
  (NULL::uuid, 'Itapema do Norte', 'itapema-do-norte', 'V1-D-538066'),
  (NULL::uuid, 'Itapema do Sai I', 'itapema-do-sai-i', 'V1-D-499507'),
  (NULL::uuid, 'Jardim Pérola do Atlântico', 'jardim-perola-do-atlantico', 'V1-D-499225'),
  (NULL::uuid, 'Jardim Verdes Mares', 'jardim-verdes-mares', 'V1-D-495241'),
  (NULL::uuid, 'Maresia', 'maresia', 'V1-D-1561189'),
  (NULL::uuid, 'Mariluz', 'mariluz', 'V1-D-499224'),
  (NULL::uuid, 'Paese', 'paese', 'V1-D-495302'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-499504'),
  (NULL::uuid, 'Pontal do Norte', 'pontal-do-norte', 'V1-D-499653'),
  (NULL::uuid, 'Princesa do Mar', 'princesa-do-mar', 'V1-D-499505'),
  (NULL::uuid, 'Rainha do Mar', 'rainha-do-mar', 'V1-D-499198'),
  (NULL::uuid, 'Rosa dos Ventos', 'rosa-dos-ventos', 'V1-D-499565'),
  (NULL::uuid, 'Samambaial', 'samambaial', 'V1-D-1561193'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-495239'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-495238'),
  (NULL::uuid, 'Saí Mirim', 'sai-mirim', 'V1-D-499506'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-1561191'),
  (NULL::uuid, 'Tomazelli', 'tomazelli', 'V1-D-495236'),
  (NULL::uuid, 'Uirapuru I', 'uirapuru-i', 'V1-D-495235'),
  (NULL::uuid, 'Veleiros', 'veleiros', 'V1-D-499083'),
  (NULL::uuid, 'Vila Rica de Itapoá', 'vila-rica-de-itapoa', 'V1-D-490870'),
  (NULL::uuid, 'Volta ao Mundo I', 'volta-ao-mundo-i', 'V1-D-499503')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208450
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ituporanga/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ituporanga', 'SC', 'ituporanga', 'V1-C-108514', 4208500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-490755'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536191'),
  (NULL::uuid, 'Gabiroba', 'gabiroba', 'V1-D-491258'),
  (NULL::uuid, 'Interior', 'interior', 'V1-D-495009'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-492921'),
  (NULL::uuid, 'Loteamento Girassol', 'loteamento-girassol', 'V1-D-491256'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-490692'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-490754'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-491257'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-491427')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaborá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaborá', 'SC', 'jabora', 'V1-C-108515', 4208609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536127')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jacinto Machado/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jacinto Machado', 'SC', 'jacinto-machado', 'V1-C-108516', 4208708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536277')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaguaruna/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaguaruna', 'SC', 'jaguaruna', 'V1-C-108517', 4208807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Balneario Esplanada', 'balneario-esplanada', 'V1-D-495131'),
  (NULL::uuid, 'Camacho', 'camacho', 'V1-D-548753'),
  (NULL::uuid, 'Campo Bom', 'campo-bom', 'V1-D-548754'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536229'),
  (NULL::uuid, 'Olho D''Água', 'olho-dagua', 'V1-D-548755')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaraguá do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaraguá do Sul', 'SC', 'jaragua-do-sul', 'V1-C-108518', 4208906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Amizade', 'amizade', 'V1-D-513990'),
  (NULL::uuid, 'Baependi', 'baependi', 'V1-D-513991'),
  (NULL::uuid, 'Barra do Rio Cerro', 'barra-do-rio-cerro', 'V1-D-513992'),
  (NULL::uuid, 'Barra do Rio Molha', 'barra-do-rio-molha', 'V1-D-513993'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-555523'),
  (NULL::uuid, 'Braço do Ribeirão Cavalo', 'braco-do-ribeirao-cavalo', 'V1-D-555518'),
  (NULL::uuid, 'Centenário', 'centenario', 'V1-D-513994'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-513995'),
  (NULL::uuid, 'Chico de Paula', 'chico-de-paula', 'V1-D-513996'),
  (NULL::uuid, 'Czerniewicz', 'czerniewicz', 'V1-D-513997'),
  (NULL::uuid, 'Estrada Nova', 'estrada-nova', 'V1-D-513998'),
  (NULL::uuid, 'Garibaldi', 'garibaldi', 'V1-D-493576'),
  (NULL::uuid, 'Ilha da Figueira', 'ilha-da-figueira', 'V1-D-513999'),
  (NULL::uuid, 'Jaraguá 84', 'jaragua-84', 'V1-D-554048'),
  (NULL::uuid, 'Jaraguá 99', 'jaragua-99', 'V1-D-514001'),
  (NULL::uuid, 'Jaraguá Esquerdo', 'jaragua-esquerdo', 'V1-D-514000'),
  (NULL::uuid, 'João Pessoa', 'joao-pessoa', 'V1-D-514002'),
  (NULL::uuid, 'Nereu Ramos', 'nereu-ramos', 'V1-D-514003'),
  (NULL::uuid, 'Nova Brasília', 'nova-brasilia', 'V1-D-514004'),
  (NULL::uuid, 'Parque Malwee', 'parque-malwee', 'V1-D-514005'),
  (NULL::uuid, 'Rau', 'rau', 'V1-D-514006'),
  (NULL::uuid, 'Ribeirão Cavalo', 'ribeirao-cavalo', 'V1-D-555517'),
  (NULL::uuid, 'Rio Cerro I', 'rio-cerro-i', 'V1-D-514008'),
  (NULL::uuid, 'Rio Cerro II', 'rio-cerro-ii', 'V1-D-514009'),
  (NULL::uuid, 'Rio Molha', 'rio-molha', 'V1-D-554052'),
  (NULL::uuid, 'Rio da Luz', 'rio-da-luz', 'V1-D-514010'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-514011'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-514012'),
  (NULL::uuid, 'São Luís', 'sao-luis', 'V1-D-514013'),
  (NULL::uuid, 'Tifa Martins', 'tifa-martins', 'V1-D-514014'),
  (NULL::uuid, 'Tifa Monos', 'tifa-monos', 'V1-D-514015'),
  (NULL::uuid, 'Três Rios do Norte', 'tres-rios-do-norte', 'V1-D-514016'),
  (NULL::uuid, 'Três Rios do Sul', 'tres-rios-do-sul', 'V1-D-514017'),
  (NULL::uuid, 'Vieira', 'vieira', 'V1-D-514018'),
  (NULL::uuid, 'Vila Lalau', 'vila-lalau', 'V1-D-514019'),
  (NULL::uuid, 'Vila Lenzi', 'vila-lenzi', 'V1-D-514020'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-514021'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-513989'),
  (NULL::uuid, 'Águas Claras', 'aguas-claras', 'V1-D-555522')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jardinópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jardinópolis', 'SC', 'jardinopolis', 'V1-C-108519', 4208955, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534855')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4208955
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Joaçaba/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Joaçaba', 'SC', 'joacaba', 'V1-C-108520', 4209003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536128'),
  (NULL::uuid, 'Frei Bruno', 'frei-bruno', 'V1-D-553193')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Joinville/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Joinville', 'SC', 'joinville', 'V1-C-108521', 4209102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Adhemar Garcia', 'adhemar-garcia', 'V1-D-514022'),
  (NULL::uuid, 'América', 'america', 'V1-D-514023'),
  (NULL::uuid, 'Anita Garibaldi', 'anita-garibaldi', 'V1-D-514024'),
  (NULL::uuid, 'Atiradores', 'atiradores', 'V1-D-514025'),
  (NULL::uuid, 'Aventureiro', 'aventureiro', 'V1-D-514026'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-514027'),
  (NULL::uuid, 'Boehmerwald', 'boehmerwald', 'V1-D-514028'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-514029'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-550844'),
  (NULL::uuid, 'Bucarein', 'bucarein', 'V1-D-514030'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514031'),
  (NULL::uuid, 'Centro (Pirabeiraba)', 'centro-pirabeiraba', 'V1-D-514052'),
  (NULL::uuid, 'Comasa', 'comasa', 'V1-D-514032'),
  (NULL::uuid, 'Costa e Silva', 'costa-e-silva', 'V1-D-514033'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-495543'),
  (NULL::uuid, 'Dona Francisca (Piraberaba)', 'dona-francisca-piraberaba', 'V1-D-543057'),
  (NULL::uuid, 'Espinheiros', 'espinheiros', 'V1-D-530785'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-514037'),
  (NULL::uuid, 'Fátima', 'fatima', 'V1-D-514036'),
  (NULL::uuid, 'Glória', 'gloria', 'V1-D-514038'),
  (NULL::uuid, 'Guanabara', 'guanabara', 'V1-D-514039'),
  (NULL::uuid, 'Iririú', 'iririu', 'V1-D-514040'),
  (NULL::uuid, 'Itaum', 'itaum', 'V1-D-514041'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-514042'),
  (NULL::uuid, 'Jardim Iririú', 'jardim-iririu', 'V1-D-514043'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-514044'),
  (NULL::uuid, 'Jardim Sofia', 'jardim-sofia', 'V1-D-514045'),
  (NULL::uuid, 'Jarivatuba', 'jarivatuba', 'V1-D-514046'),
  (NULL::uuid, 'João Costa', 'joao-costa', 'V1-D-514047'),
  (NULL::uuid, 'Morro do Meio', 'morro-do-meio', 'V1-D-514048'),
  (NULL::uuid, 'Nova Brasília', 'nova-brasilia', 'V1-D-514049'),
  (NULL::uuid, 'Paranaguamirim', 'paranaguamirim', 'V1-D-514050'),
  (NULL::uuid, 'Parque Guarani', 'parque-guarani', 'V1-D-550841'),
  (NULL::uuid, 'Petrópolis', 'petropolis', 'V1-D-514051'),
  (NULL::uuid, 'Pirabeiraba (Pirabeiraba)', 'pirabeiraba-pirabeiraba', 'V1-D-1558115'),
  (NULL::uuid, 'Profipo', 'profipo', 'V1-D-550843'),
  (NULL::uuid, 'Rio Bonito (Pirabeiraba)', 'rio-bonito-pirabeiraba', 'V1-D-543058'),
  (NULL::uuid, 'Saguaçu', 'saguacu', 'V1-D-514053'),
  (NULL::uuid, 'Santa Catarina', 'santa-catarina', 'V1-D-514054'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-514055'),
  (NULL::uuid, 'São Marcos', 'sao-marcos', 'V1-D-514056'),
  (NULL::uuid, 'Ulisses Guimarães', 'ulisses-guimaraes', 'V1-D-550842'),
  (NULL::uuid, 'Vila Cubatão', 'vila-cubatao', 'V1-D-514035'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-514057'),
  (NULL::uuid, 'Zona Industrial Norte', 'zona-industrial-norte', 'V1-D-514034')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- José Boiteux/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'José Boiteux', 'SC', 'jose-boiteux', 'V1-C-108522', 4209151, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535317')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209151
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jupiá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jupiá', 'SC', 'jupia', 'V1-C-108523', 4209177, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534858')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209177
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lacerdópolis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lacerdópolis', 'SC', 'lacerdopolis', 'V1-C-108524', 4209201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536129')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lages/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lages', 'SC', 'lages', 'V1-C-108525', 4209300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acesso Norte', 'acesso-norte', 'V1-D-499197'),
  (NULL::uuid, 'Acesso Sul', 'acesso-sul', 'V1-D-495323'),
  (NULL::uuid, 'Araucária', 'araucaria', 'V1-D-514059'),
  (NULL::uuid, 'Bates', 'bates', 'V1-D-514060'),
  (NULL::uuid, 'Beatriz', 'beatriz', 'V1-D-514061'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-514062'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-544069'),
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-514063'),
  (NULL::uuid, 'Brusque', 'brusque', 'V1-D-514064'),
  (NULL::uuid, 'CDL', 'cdl', 'V1-D-514068'),
  (NULL::uuid, 'Caravágio', 'caravagio', 'V1-D-514066'),
  (NULL::uuid, 'Caroba', 'caroba', 'V1-D-514067'),
  (NULL::uuid, 'Caça e Tiro', 'caca-e-tiro', 'V1-D-514065'),
  (NULL::uuid, 'Centenário', 'centenario', 'V1-D-514069'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-514070'),
  (NULL::uuid, 'Chapada', 'chapada', 'V1-D-544071'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-514071'),
  (NULL::uuid, 'Conta Dinheiro', 'conta-dinheiro', 'V1-D-514072'),
  (NULL::uuid, 'Copacabana', 'copacabana', 'V1-D-514073'),
  (NULL::uuid, 'Coral', 'coral', 'V1-D-514074'),
  (NULL::uuid, 'Cristal', 'cristal', 'V1-D-514075'),
  (NULL::uuid, 'Cruz de Malta', 'cruz-de-malta', 'V1-D-530957'),
  (NULL::uuid, 'Dom Daniel', 'dom-daniel', 'V1-D-514076'),
  (NULL::uuid, 'Ferrovia', 'ferrovia', 'V1-D-514077'),
  (NULL::uuid, 'Frei Rogério', 'frei-rogerio', 'V1-D-514078'),
  (NULL::uuid, 'Gethal', 'gethal', 'V1-D-514079'),
  (NULL::uuid, 'Guadalupe', 'guadalupe', 'V1-D-544070'),
  (NULL::uuid, 'Guarujá', 'guaruja', 'V1-D-514081'),
  (NULL::uuid, 'Habitação', 'habitacao', 'V1-D-514082'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-514083'),
  (NULL::uuid, 'Jardim Celina', 'jardim-celina', 'V1-D-514084'),
  (NULL::uuid, 'Jardim Cepar', 'jardim-cepar', 'V1-D-514085'),
  (NULL::uuid, 'Jardim Panorâmico', 'jardim-panoramico', 'V1-D-514087'),
  (NULL::uuid, 'Jardim das Camélias', 'jardim-das-camelias', 'V1-D-514086'),
  (NULL::uuid, 'Macacos', 'macacos', 'V1-D-495148'),
  (NULL::uuid, 'Maria Luiza', 'maria-luiza', 'V1-D-514088'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-514090'),
  (NULL::uuid, 'Morro do Posto', 'morro-do-posto', 'V1-D-514089'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-514091'),
  (NULL::uuid, 'Nova Petrópolis', 'nova-petropolis', 'V1-D-514092'),
  (NULL::uuid, 'Passo Fundo', 'passo-fundo', 'V1-D-514093'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-514094'),
  (NULL::uuid, 'Petrópolis', 'petropolis', 'V1-D-514095'),
  (NULL::uuid, 'Pisani', 'pisani', 'V1-D-514096'),
  (NULL::uuid, 'Ponte Grande', 'ponte-grande', 'V1-D-514097'),
  (NULL::uuid, 'Popular', 'popular', 'V1-D-514098'),
  (NULL::uuid, 'Promorar', 'promorar', 'V1-D-514099'),
  (NULL::uuid, 'Restinga Seca', 'restinga-seca', 'V1-D-514100'),
  (NULL::uuid, 'Sagrado Coração de Jesus', 'sagrado-coracao-de-jesus', 'V1-D-514101'),
  (NULL::uuid, 'Salto Caveiras', 'salto-caveiras', 'V1-D-495542'),
  (NULL::uuid, 'Santa Catarina', 'santa-catarina', 'V1-D-514103'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-514104'),
  (NULL::uuid, 'Santa Cândida', 'santa-candida', 'V1-D-514102'),
  (NULL::uuid, 'Santa Helena', 'santa-helena', 'V1-D-514105'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-514106'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-514107'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-514108'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-514109'),
  (NULL::uuid, 'São Carlos', 'sao-carlos', 'V1-D-514110'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-514111'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-514112'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-514113'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-514114'),
  (NULL::uuid, 'São Paulo', 'sao-paulo', 'V1-D-514115'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-544072'),
  (NULL::uuid, 'São Sebastião', 'sao-sebastiao', 'V1-D-514116'),
  (NULL::uuid, 'Tributo', 'tributo', 'V1-D-514119'),
  (NULL::uuid, 'Triângulo', 'triangulo', 'V1-D-514118'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-514120'),
  (NULL::uuid, 'Vila Comboni', 'vila-comboni', 'V1-D-514122'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-514123'),
  (NULL::uuid, 'Vila Mariza', 'vila-mariza', 'V1-D-514124'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-514125'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-552827'),
  (NULL::uuid, 'Várzea', 'varzea', 'V1-D-514121'),
  (NULL::uuid, 'Área Industrial', 'area-industrial', 'V1-D-514058')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Laguna/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Laguna', 'SC', 'laguna', 'V1-C-108528', 4209409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cabeçudas', 'cabecudas', 'V1-D-534359'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536256'),
  (NULL::uuid, 'Estaleiro', 'estaleiro', 'V1-D-499787'),
  (NULL::uuid, 'Farol de Santa Marta', 'farol-de-santa-marta', 'V1-D-492920'),
  (NULL::uuid, 'Magalhaes', 'magalhaes', 'V1-D-495541'),
  (NULL::uuid, 'Mar Grosso', 'mar-grosso', 'V1-D-539654'),
  (NULL::uuid, 'Pescaria Brava', 'pescaria-brava', 'V1-D-534583'),
  (NULL::uuid, 'Povoado de Barreiros', 'povoado-de-barreiros', 'V1-D-534360'),
  (NULL::uuid, 'Povoado de Laranjeiras', 'povoado-de-laranjeiras', 'V1-D-534362'),
  (NULL::uuid, 'Povoado de Passagem da Barra', 'povoado-de-passagem-da-barra', 'V1-D-534361'),
  (NULL::uuid, 'Pr Gi', 'pr-gi', 'V1-D-494537'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-494436'),
  (NULL::uuid, 'Ribeirão Pequeno', 'ribeirao-pequeno', 'V1-D-534585'),
  (NULL::uuid, 'Santiago', 'santiago', 'V1-D-548498')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lajeado Grande/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lajeado Grande', 'SC', 'lajeado-grande', 'V1-C-108529', 4209458, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534859')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209458
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Laurentino/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Laurentino', 'SC', 'laurentino', 'V1-C-108530', 4209508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535318')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lauro Müller/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lauro Müller', 'SC', 'lauro-muller', 'V1-C-108531', 4209607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536272'),
  (NULL::uuid, 'Povoado de Itanema', 'povoado-de-itanema', 'V1-D-535413')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lebon Régis/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lebon Régis', 'SC', 'lebon-regis', 'V1-C-108533', 4209706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536130')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Leoberto Leal/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Leoberto Leal', 'SC', 'leoberto-leal', 'V1-C-108534', 4209805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536198')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lindóia do Sul/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lindóia do Sul', 'SC', 'lindoia-do-sul', 'V1-C-108535', 4209854, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536131')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209854
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lontras/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lontras', 'SC', 'lontras', 'V1-C-108537', 4209904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Atafona', 'atafona', 'V1-D-495540'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535319'),
  (NULL::uuid, 'Concórdia', 'concordia', 'V1-D-499544'),
  (NULL::uuid, 'Cotia', 'cotia', 'V1-D-495234'),
  (NULL::uuid, 'Dona Paula', 'dona-paula', 'V1-D-492919'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-499542'),
  (NULL::uuid, 'Pioneiros', 'pioneiros', 'V1-D-495539'),
  (NULL::uuid, 'Pomeranos', 'pomeranos', 'V1-D-495233'),
  (NULL::uuid, 'Riachuelo', 'riachuelo', 'V1-D-499543'),
  (NULL::uuid, 'Ribeirão Pinheiro', 'ribeirao-pinheiro', 'V1-D-492075'),
  (NULL::uuid, 'Ribeirão do Salto', 'ribeirao-do-salto', 'V1-D-495538'),
  (NULL::uuid, 'Salto Pilão', 'salto-pilao', 'V1-D-499541')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4209904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Luiz Alves/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Luiz Alves', 'SC', 'luiz-alves', 'V1-C-108539', 4210001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536303'),
  (NULL::uuid, 'Vila do Salto', 'vila-do-salto', 'V1-D-548765')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Luzerna/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Luzerna', 'SC', 'luzerna', 'V1-C-108540', 4210035, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536132')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210035
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Macieira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Macieira', 'SC', 'macieira', 'V1-C-108542', 4210050, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534860')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210050
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mafra/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mafra', 'SC', 'mafra', 'V1-C-108543', 4210100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto de Mafra', 'alto-de-mafra', 'V1-D-495537'),
  (NULL::uuid, 'Campo Lança', 'campo-lanca', 'V1-D-495536'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538067'),
  (NULL::uuid, 'Espigão Bugre', 'espigao-bugre', 'V1-D-493167'),
  (NULL::uuid, 'Faxinal', 'faxinal', 'V1-D-495535'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-495534'),
  (NULL::uuid, 'Jardim Moinho', 'jardim-moinho', 'V1-D-495533'),
  (NULL::uuid, 'Restinga', 'restinga', 'V1-D-495532'),
  (NULL::uuid, 'Rio Branco', 'rio-branco', 'V1-D-490866'),
  (NULL::uuid, 'São Lourenço', 'sao-lourenco', 'V1-D-493166'),
  (NULL::uuid, 'Vila Buenos Aires', 'vila-buenos-aires', 'V1-D-490869'),
  (NULL::uuid, 'Vila Clementina', 'vila-clementina', 'V1-D-493165'),
  (NULL::uuid, 'Vila Ferroviária', 'vila-ferroviaria', 'V1-D-493164'),
  (NULL::uuid, 'Vila Ivete', 'vila-ivete', 'V1-D-493163'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-499336'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-495531')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Major Gercino/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Major Gercino', 'SC', 'major-gercino', 'V1-C-108544', 4210209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boiteuxburgo', 'boiteuxburgo', 'V1-D-495530'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536178')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Major Vieira/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Major Vieira', 'SC', 'major-vieira', 'V1-C-108545', 4210308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538068'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494247')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Maracajá/SC
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maracajá', 'SC', 'maracaja', 'V1-C-108546', 4210407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536287'),
  (NULL::uuid, 'Vila Beatriz', 'vila-beatriz', 'V1-D-548767')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4210407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

