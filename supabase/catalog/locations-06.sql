-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Mirassol/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirassol', 'SP', 'mirassol', 'V1-C-109366', 3530300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Beija-Flor', 'beija-flor', 'V1-D-490924'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-1560253'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530748'),
  (NULL::uuid, 'Chácaras Recanto de Alá', 'chacaras-recanto-de-ala', 'V1-D-1560144'),
  (NULL::uuid, 'Condomínio Golden Park', 'condominio-golden-park', 'V1-D-491583'),
  (NULL::uuid, 'Conjunto Habitacional Florindo Rissi', 'conjunto-habitacional-florindo-rissi', 'V1-D-1560338'),
  (NULL::uuid, 'Conjunto Habitacional Newton Flávio Silva Pinto Gleba B', 'conjunto-habitacional-newton-flavio-silva-pinto-gleba-b', 'V1-D-1560403'),
  (NULL::uuid, 'Conjunto Habitacional Reynaldo Trovo', 'conjunto-habitacional-reynaldo-trovo', 'V1-D-1560401'),
  (NULL::uuid, 'Estância Vista Alegre', 'estancia-vista-alegre', 'V1-D-1559623'),
  (NULL::uuid, 'Fartura', 'fartura', 'V1-D-1560294'),
  (NULL::uuid, 'Golden Park Residence', 'golden-park-residence', 'V1-D-1560007'),
  (NULL::uuid, 'Ideal Life Mirassol', 'ideal-life-mirassol', 'V1-D-1560219'),
  (NULL::uuid, 'Industrial Alto Mirassol', 'industrial-alto-mirassol', 'V1-D-1560402'),
  (NULL::uuid, 'Industrial Engenheiro Newton Flávio Silva Pinto', 'industrial-engenheiro-newton-flavio-silva-pinto', 'V1-D-1560405'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-1559614'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-1560260'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-1559619'),
  (NULL::uuid, 'Jardim Gerotto', 'jardim-gerotto', 'V1-D-1560153'),
  (NULL::uuid, 'Jardim Girassol', 'jardim-girassol', 'V1-D-1559624'),
  (NULL::uuid, 'Jardim Karina I', 'jardim-karina-i', 'V1-D-1560339'),
  (NULL::uuid, 'Jardim Karina II', 'jardim-karina-ii', 'V1-D-1560340'),
  (NULL::uuid, 'Jardim Laguna', 'jardim-laguna', 'V1-D-1560069'),
  (NULL::uuid, 'Jardim Marilú', 'jardim-marilu', 'V1-D-1559608'),
  (NULL::uuid, 'Jardim Miraflores I', 'jardim-miraflores-i', 'V1-D-1559609'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-1560328'),
  (NULL::uuid, 'Jardim Renascença', 'jardim-renascenca', 'V1-D-1559612'),
  (NULL::uuid, 'Jardim Santa Cláudia', 'jardim-santa-claudia', 'V1-D-1560229'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-1560282'),
  (NULL::uuid, 'Jardim São Bernardo', 'jardim-sao-bernardo', 'V1-D-1559601'),
  (NULL::uuid, 'Jardim São Bernardo II', 'jardim-sao-bernardo-ii', 'V1-D-1559604'),
  (NULL::uuid, 'Jardim São Bernardo III', 'jardim-sao-bernardo-iii', 'V1-D-1559605'),
  (NULL::uuid, 'Jardim São Bernardo IV', 'jardim-sao-bernardo-iv', 'V1-D-1559602'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-1559611'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-1560406'),
  (NULL::uuid, 'Parque José Maria Navarrete', 'parque-jose-maria-navarrete', 'V1-D-1560262'),
  (NULL::uuid, 'Parque Nascente do São José', 'parque-nascente-do-sao-jose', 'V1-D-1559613'),
  (NULL::uuid, 'Parque Residencial Celina Dalul', 'parque-residencial-celina-dalul', 'V1-D-1560102'),
  (NULL::uuid, 'Parque Residencial Manhattan', 'parque-residencial-manhattan', 'V1-D-1560248'),
  (NULL::uuid, 'Parque dos Buritis', 'parque-dos-buritis', 'V1-D-1559616'),
  (NULL::uuid, 'Perímetro Urbano', 'perimetro-urbano', 'V1-D-1560190'),
  (NULL::uuid, 'Portal da Cidade Amiga', 'portal-da-cidade-amiga', 'V1-D-1559617'),
  (NULL::uuid, 'Recanto José Tedeschi', 'recanto-jose-tedeschi', 'V1-D-1560273'),
  (NULL::uuid, 'Recanto do Beija Flor', 'recanto-do-beija-flor', 'V1-D-1560333'),
  (NULL::uuid, 'Regissol', 'regissol', 'V1-D-494848'),
  (NULL::uuid, 'Residencial Celina Dalul', 'residencial-celina-dalul', 'V1-D-1559618'),
  (NULL::uuid, 'Residencial Haroldo Magalhães', 'residencial-haroldo-magalhaes', 'V1-D-1560398'),
  (NULL::uuid, 'Residencial Jardim Imperial', 'residencial-jardim-imperial', 'V1-D-1560116'),
  (NULL::uuid, 'Residencial Jardim das Acácias', 'residencial-jardim-das-acacias', 'V1-D-1560078'),
  (NULL::uuid, 'Residencial Mais Parque Mirassol', 'residencial-mais-parque-mirassol', 'V1-D-1557084'),
  (NULL::uuid, 'Residencial Miravista', 'residencial-miravista', 'V1-D-1557080'),
  (NULL::uuid, 'Residencial Moreira e Guimarães', 'residencial-moreira-e-guimaraes', 'V1-D-1560250'),
  (NULL::uuid, 'Residencial Parque das Flores', 'residencial-parque-das-flores', 'V1-D-1559621'),
  (NULL::uuid, 'Residencial Parque dos Ipês 1', 'residencial-parque-dos-ipes-1', 'V1-D-1557082'),
  (NULL::uuid, 'Residencial Parque dos Ipês 2', 'residencial-parque-dos-ipes-2', 'V1-D-1557083'),
  (NULL::uuid, 'Residencial Professor Matheus', 'residencial-professor-matheus', 'V1-D-1559620'),
  (NULL::uuid, 'Residencial Regissol', 'residencial-regissol', 'V1-D-492863'),
  (NULL::uuid, 'Residencial Regissol I', 'residencial-regissol-i', 'V1-D-1560053'),
  (NULL::uuid, 'Residencial Regissol II', 'residencial-regissol-ii', 'V1-D-1559622'),
  (NULL::uuid, 'Residencial Terras Alphaville Mirassol', 'residencial-terras-alphaville-mirassol', 'V1-D-1557081'),
  (NULL::uuid, 'Residencial Terravista', 'residencial-terravista', 'V1-D-490922'),
  (NULL::uuid, 'Residencial Vale Sol', 'residencial-vale-sol', 'V1-D-492864'),
  (NULL::uuid, 'Residencial Ângelo Brandimarte', 'residencial-angelo-brandimarte', 'V1-D-1560241'),
  (NULL::uuid, 'San Diego', 'san-diego', 'V1-D-1559610'),
  (NULL::uuid, 'Santa Casa', 'santa-casa', 'V1-D-1560232'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-1560166'),
  (NULL::uuid, 'Setlife Mirassol', 'setlife-mirassol', 'V1-D-556710'),
  (NULL::uuid, 'Sypriano José Moreira', 'sypriano-jose-moreira', 'V1-D-1560399'),
  (NULL::uuid, 'São Bernardo IV', 'sao-bernardo-iv', 'V1-D-1560407'),
  (NULL::uuid, 'São Francisco de Assis I', 'sao-francisco-de-assis-i', 'V1-D-1560409'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-490923'),
  (NULL::uuid, 'Terra Vista Residence Club', 'terra-vista-residence-club', 'V1-D-1560014'),
  (NULL::uuid, 'Terras Alphaville Mirassol', 'terras-alphaville-mirassol', 'V1-D-1560033'),
  (NULL::uuid, 'Terravista Residence Club', 'terravista-residence-club', 'V1-D-1557079'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-494736'),
  (NULL::uuid, 'Vila Aeroporto', 'vila-aeroporto', 'V1-D-1559615'),
  (NULL::uuid, 'Vila Moreira', 'vila-moreira', 'V1-D-1559607'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-1560404'),
  (NULL::uuid, 'Vila Souza', 'vila-souza', 'V1-D-1560400'),
  (NULL::uuid, 'Vila Verde', 'vila-verde', 'V1-D-1560284'),
  (NULL::uuid, 'Village Damha I', 'village-damha-i', 'V1-D-492867'),
  (NULL::uuid, 'Village Damha II', 'village-damha-ii', 'V1-D-492866'),
  (NULL::uuid, 'Village Damha III', 'village-damha-iii', 'V1-D-492865'),
  (NULL::uuid, 'Village Damha IV', 'village-damha-iv', 'V1-D-1558458'),
  (NULL::uuid, 'Village Mirassol I', 'village-mirassol-i', 'V1-D-1560145'),
  (NULL::uuid, 'Village Mirassol II', 'village-mirassol-ii', 'V1-D-1560063'),
  (NULL::uuid, 'Village Mirassol III', 'village-mirassol-iii', 'V1-D-1560046'),
  (NULL::uuid, 'Village Mirassol IV', 'village-mirassol-iv', 'V1-D-1560071'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1560049'),
  (NULL::uuid, 'Área Rural de Mirassol', 'area-rural-de-mirassol', 'V1-D-1560155'),
  (NULL::uuid, 'Área Rural de Ruilândia (Mirassol)', 'area-rural-de-ruilandia-mirassol', 'V1-D-1560408')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mirassolândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirassolândia', 'SP', 'mirassolandia', 'V1-C-109367', 3530409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535719')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mococa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mococa', 'SP', 'mococa', 'V1-C-109368', 3530508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Anita Venturi Prícoli', 'anita-venturi-pricoli', 'V1-D-554095'),
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-521591'),
  (NULL::uuid, 'Ari Estevão', 'ari-estevao', 'V1-D-530483'),
  (NULL::uuid, 'Brás', 'bras', 'V1-D-521592'),
  (NULL::uuid, 'Cecap I', 'cecap-i', 'V1-D-521593'),
  (NULL::uuid, 'Cecap II', 'cecap-ii', 'V1-D-521594'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521595'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-521596'),
  (NULL::uuid, 'Chácara Palmeirinha', 'chacara-palmeirinha', 'V1-D-543513'),
  (NULL::uuid, 'Chácara São Domingos Shop', 'chacara-sao-domingos-shop', 'V1-D-543501'),
  (NULL::uuid, 'Chácara São Pelegrino', 'chacara-sao-pelegrino', 'V1-D-543500'),
  (NULL::uuid, 'Chácara do Vale', 'chacara-do-vale', 'V1-D-521597'),
  (NULL::uuid, 'Chácara dos Ipês', 'chacara-dos-ipes', 'V1-D-543514'),
  (NULL::uuid, 'Condomínio Casas do Monte Belo', 'condominio-casas-do-monte-belo', 'V1-D-543511'),
  (NULL::uuid, 'Conjunto Habitacional Francisco Garófalo', 'conjunto-habitacional-francisco-garofalo', 'V1-D-543508'),
  (NULL::uuid, 'Conjunto Habitacional Gabriel do Ó', 'conjunto-habitacional-gabriel-do-o', 'V1-D-521598'),
  (NULL::uuid, 'Conjunto Habitacional Gilberto Rossetti', 'conjunto-habitacional-gilberto-rossetti', 'V1-D-521599'),
  (NULL::uuid, 'Conjunto Habitacional Jacintho Pisani', 'conjunto-habitacional-jacintho-pisani', 'V1-D-530478'),
  (NULL::uuid, 'Conjunto Habitacional Luiz Fernandes Dias', 'conjunto-habitacional-luiz-fernandes-dias', 'V1-D-521600'),
  (NULL::uuid, 'Conjunto Habitacional Nelson Niero', 'conjunto-habitacional-nelson-niero', 'V1-D-543503'),
  (NULL::uuid, 'Descanso', 'descanso', 'V1-D-521601'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-521602'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-521603'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521604'),
  (NULL::uuid, 'Jardim Bianchesi', 'jardim-bianchesi', 'V1-D-521605'),
  (NULL::uuid, 'Jardim Central Prícoli', 'jardim-central-pricoli', 'V1-D-543505'),
  (NULL::uuid, 'Jardim Chico Piscina', 'jardim-chico-piscina', 'V1-D-521606'),
  (NULL::uuid, 'Jardim Colina Verde', 'jardim-colina-verde', 'V1-D-543509'),
  (NULL::uuid, 'Jardim Gatolândia', 'jardim-gatolandia', 'V1-D-521607'),
  (NULL::uuid, 'Jardim José André de Lima', 'jardim-jose-andre-de-lima', 'V1-D-543507'),
  (NULL::uuid, 'Jardim José Justi', 'jardim-jose-justi', 'V1-D-543502'),
  (NULL::uuid, 'Jardim Lavínia', 'jardim-lavinia', 'V1-D-521608'),
  (NULL::uuid, 'Jardim Morro Azul', 'jardim-morro-azul', 'V1-D-521610'),
  (NULL::uuid, 'Jardim Nova Mococa', 'jardim-nova-mococa', 'V1-D-521611'),
  (NULL::uuid, 'Jardim Planalto Verde', 'jardim-planalto-verde', 'V1-D-543504'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-521612'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-553394'),
  (NULL::uuid, 'Jardim Residencial do Bosque', 'jardim-residencial-do-bosque', 'V1-D-521614'),
  (NULL::uuid, 'Jardim Riachuelo', 'jardim-riachuelo', 'V1-D-521615'),
  (NULL::uuid, 'Jardim Rigobelo', 'jardim-rigobelo', 'V1-D-521616'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-521617'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-521618'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-543512'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-521619'),
  (NULL::uuid, 'Jardim São Benedito', 'jardim-sao-benedito', 'V1-D-549443'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-521620'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521621'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-543506'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-521622'),
  (NULL::uuid, 'Jardim das Figueiras', 'jardim-das-figueiras', 'V1-D-543510'),
  (NULL::uuid, 'Jardim do Imperador', 'jardim-do-imperador', 'V1-D-543515'),
  (NULL::uuid, 'Loteamento Residencial Jardim José Justi II', 'loteamento-residencial-jardim-jose-justi-ii', 'V1-D-550326'),
  (NULL::uuid, 'Mocoquinha', 'mocoquinha', 'V1-D-521623'),
  (NULL::uuid, 'Núcleo Habitacional Nenê Pereira Lima', 'nucleo-habitacional-nene-pereira-lima', 'V1-D-521624'),
  (NULL::uuid, 'Parque das Canoas', 'parque-das-canoas', 'V1-D-535908'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-521626'),
  (NULL::uuid, 'Vila Lambari', 'vila-lambari', 'V1-D-521627'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-521628'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-521629'),
  (NULL::uuid, 'Vila Naufel', 'vila-naufel', 'V1-D-521630'),
  (NULL::uuid, 'Vila Quintino', 'vila-quintino', 'V1-D-521631'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-521632'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-521633')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mogi das Cruzes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mogi das Cruzes', 'SP', 'mogi-das-cruzes', 'V1-C-109369', 3530607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Ipiranga', 'alto-ipiranga', 'V1-D-521635'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-521634'),
  (NULL::uuid, 'Barroso', 'barroso', 'V1-D-530820'),
  (NULL::uuid, 'Biritiba Ussu', 'biritiba-ussu', 'V1-D-549353'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-549352'),
  (NULL::uuid, 'Botujuru', 'botujuru', 'V1-D-521636'),
  (NULL::uuid, 'Braz Cubas', 'braz-cubas', 'V1-D-521637'),
  (NULL::uuid, 'Carmo', 'carmo', 'V1-D-521638'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521639'),
  (NULL::uuid, 'Centro Cívico', 'centro-civico', 'V1-D-521640'),
  (NULL::uuid, 'Chácara Cruzeiro do Sul', 'chacara-cruzeiro-do-sul', 'V1-D-521642'),
  (NULL::uuid, 'Chácara Guanabara', 'chacara-guanabara', 'V1-D-549043'),
  (NULL::uuid, 'Chácara Jafet', 'chacara-jafet', 'V1-D-529289'),
  (NULL::uuid, 'Chácara Olaria', 'chacara-olaria', 'V1-D-521644'),
  (NULL::uuid, 'Chácara das Flores', 'chacara-das-flores', 'V1-D-521643'),
  (NULL::uuid, 'Chácara dos Baianos', 'chacara-dos-baianos', 'V1-D-549205'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-545891'),
  (NULL::uuid, 'Cidade Parquelandia', 'cidade-parquelandia', 'V1-D-555377'),
  (NULL::uuid, 'Cocuera', 'cocuera', 'V1-D-554534'),
  (NULL::uuid, 'Colinas do Paratehy', 'colinas-do-paratehy', 'V1-D-549044'),
  (NULL::uuid, 'Condominio Aruã Brisas', 'condominio-arua-brisas', 'V1-D-494896'),
  (NULL::uuid, 'Condomínio Aruã', 'condominio-arua', 'V1-D-493272'),
  (NULL::uuid, 'Condomínio Aruã Eco Park', 'condominio-arua-eco-park', 'V1-D-494895'),
  (NULL::uuid, 'Condomínio Aruã Lagos', 'condominio-arua-lagos', 'V1-D-494894'),
  (NULL::uuid, 'Condomínio Monterey Ville', 'condominio-monterey-ville', 'V1-D-493836'),
  (NULL::uuid, 'Conjunto Bom Pastor', 'conjunto-bom-pastor', 'V1-D-549350'),
  (NULL::uuid, 'Conjunto Habitacional Ana Paula', 'conjunto-habitacional-ana-paula', 'V1-D-521645'),
  (NULL::uuid, 'Conjunto Habitacional Antônio Bovolenta', 'conjunto-habitacional-antonio-bovolenta', 'V1-D-521646'),
  (NULL::uuid, 'Conjunto Habitacional Brás Cubas', 'conjunto-habitacional-bras-cubas', 'V1-D-521647'),
  (NULL::uuid, 'Conjunto Habitacional São Sebastião', 'conjunto-habitacional-sao-sebastiao', 'V1-D-521648'),
  (NULL::uuid, 'Conjunto Habitacional Taysa', 'conjunto-habitacional-taysa', 'V1-D-521649'),
  (NULL::uuid, 'Conjunto Oropó', 'conjunto-oropo', 'V1-D-549351'),
  (NULL::uuid, 'Conjunto Primavera', 'conjunto-primavera', 'V1-D-530466'),
  (NULL::uuid, 'Conjunto Residencial Cocuera', 'conjunto-residencial-cocuera', 'V1-D-521651'),
  (NULL::uuid, 'Conjunto Residencial Nova Bertioga', 'conjunto-residencial-nova-bertioga', 'V1-D-521653'),
  (NULL::uuid, 'Conjunto Residencial Rubi', 'conjunto-residencial-rubi', 'V1-D-492747'),
  (NULL::uuid, 'Conjunto Residencial Santo Ângelo', 'conjunto-residencial-santo-angelo', 'V1-D-521654'),
  (NULL::uuid, 'Conjunto Residencial do Bosque', 'conjunto-residencial-do-bosque', 'V1-D-521652'),
  (NULL::uuid, 'Conjunto Residencial Álvaro Bovolenta', 'conjunto-residencial-alvaro-bovolenta', 'V1-D-521650'),
  (NULL::uuid, 'Cézar de Souza', 'cezar-de-souza', 'V1-D-521641'),
  (NULL::uuid, 'Do Taboão', 'do-taboao', 'V1-D-549607'),
  (NULL::uuid, 'Fazenda Rodeio', 'fazenda-rodeio', 'V1-D-1559957'),
  (NULL::uuid, 'Jardim Aeroporto I', 'jardim-aeroporto-i', 'V1-D-521655'),
  (NULL::uuid, 'Jardim Aeroporto II', 'jardim-aeroporto-ii', 'V1-D-521656'),
  (NULL::uuid, 'Jardim Aeroporto III', 'jardim-aeroporto-iii', 'V1-D-521657'),
  (NULL::uuid, 'Jardim Apolo', 'jardim-apolo', 'V1-D-521658'),
  (NULL::uuid, 'Jardim Aracy', 'jardim-aracy', 'V1-D-521659'),
  (NULL::uuid, 'Jardim Armênia', 'jardim-armenia', 'V1-D-521660'),
  (NULL::uuid, 'Jardim Assunta', 'jardim-assunta', 'V1-D-521661'),
  (NULL::uuid, 'Jardim Avenida', 'jardim-avenida', 'V1-D-521662'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-521663'),
  (NULL::uuid, 'Jardim Betânia', 'jardim-betania', 'V1-D-521664'),
  (NULL::uuid, 'Jardim Cambuci', 'jardim-cambuci', 'V1-D-550089'),
  (NULL::uuid, 'Jardim Camila', 'jardim-camila', 'V1-D-521665'),
  (NULL::uuid, 'Jardim Cecília', 'jardim-cecilia', 'V1-D-521666'),
  (NULL::uuid, 'Jardim Cintia', 'jardim-cintia', 'V1-D-521667'),
  (NULL::uuid, 'Jardim Coqueiro', 'jardim-coqueiro', 'V1-D-521668'),
  (NULL::uuid, 'Jardim Doutora Liliana', 'jardim-doutora-liliana', 'V1-D-521672'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-492387'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-521673'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-521674'),
  (NULL::uuid, 'Jardim Ivete', 'jardim-ivete', 'V1-D-521675'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-521676'),
  (NULL::uuid, 'Jardim Jussara', 'jardim-jussara', 'V1-D-521677'),
  (NULL::uuid, 'Jardim Layr', 'jardim-layr', 'V1-D-521678'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-534145'),
  (NULL::uuid, 'Jardim Marica', 'jardim-marica', 'V1-D-521679'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-521680'),
  (NULL::uuid, 'Jardim Mogi', 'jardim-mogi', 'V1-D-521681'),
  (NULL::uuid, 'Jardim Nathalie', 'jardim-nathalie', 'V1-D-549383'),
  (NULL::uuid, 'Jardim Náutico', 'jardim-nautico', 'V1-D-521682'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-521683'),
  (NULL::uuid, 'Jardim Pavão', 'jardim-pavao', 'V1-D-521684'),
  (NULL::uuid, 'Jardim Piatã A', 'jardim-piata-a', 'V1-D-534363'),
  (NULL::uuid, 'Jardim Piatã B', 'jardim-piata-b', 'V1-D-534755'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-521685'),
  (NULL::uuid, 'Jardim Ponte Grande', 'jardim-ponte-grande', 'V1-D-521686'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-521687'),
  (NULL::uuid, 'Jardim Rodeio', 'jardim-rodeio', 'V1-D-521688'),
  (NULL::uuid, 'Jardim Rubi', 'jardim-rubi', 'V1-D-521689'),
  (NULL::uuid, 'Jardim Santa Carolina', 'jardim-santa-carolina', 'V1-D-521690'),
  (NULL::uuid, 'Jardim Santa Teresa', 'jardim-santa-teresa', 'V1-D-521691'),
  (NULL::uuid, 'Jardim Santista', 'jardim-santista', 'V1-D-521692'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-521693'),
  (NULL::uuid, 'Jardim Santos Dumont I', 'jardim-santos-dumont-i', 'V1-D-521694'),
  (NULL::uuid, 'Jardim Santos Dumont II', 'jardim-santos-dumont-ii', 'V1-D-521695'),
  (NULL::uuid, 'Jardim Santos Dumont III', 'jardim-santos-dumont-iii', 'V1-D-521696'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521697'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-521698'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-521699'),
  (NULL::uuid, 'Jardim Universo', 'jardim-universo', 'V1-D-521700'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-521701'),
  (NULL::uuid, 'Jardim Vieira', 'jardim-vieira', 'V1-D-549045'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-521669'),
  (NULL::uuid, 'Jardim das Bandeiras', 'jardim-das-bandeiras', 'V1-D-521670'),
  (NULL::uuid, 'Jardim das Cerejeiras', 'jardim-das-cerejeiras', 'V1-D-521671'),
  (NULL::uuid, 'Jardins do Paraíso', 'jardins-do-paraiso', 'V1-D-554588'),
  (NULL::uuid, 'Jundiapeba', 'jundiapeba', 'V1-D-521702'),
  (NULL::uuid, 'Lagoa Seca', 'lagoa-seca', 'V1-D-521703'),
  (NULL::uuid, 'Loteamento Acrísio de Oliveira Silva', 'loteamento-acrisio-de-oliveira-silva', 'V1-D-521704'),
  (NULL::uuid, 'Loteamento Alvorada', 'loteamento-alvorada', 'V1-D-555376'),
  (NULL::uuid, 'Loteamento Jardim Primavera', 'loteamento-jardim-primavera', 'V1-D-521705'),
  (NULL::uuid, 'Loteamento Mogilar', 'loteamento-mogilar', 'V1-D-521706'),
  (NULL::uuid, 'Loteamento Morumbi', 'loteamento-morumbi', 'V1-D-521707'),
  (NULL::uuid, 'Loteamento Municipal Brás Cubas', 'loteamento-municipal-bras-cubas', 'V1-D-521708'),
  (NULL::uuid, 'Loteamento Rio Acima', 'loteamento-rio-acima', 'V1-D-544228'),
  (NULL::uuid, 'Loteamento Yotsu Tobisawa', 'loteamento-yotsu-tobisawa', 'V1-D-521709'),
  (NULL::uuid, 'Mogi Moderno', 'mogi-moderno', 'V1-D-521748'),
  (NULL::uuid, 'Mogi das Cruzes', 'mogi-das-cruzes', 'V1-D-521710'),
  (NULL::uuid, 'Nove de Julho', 'nove-de-julho', 'V1-D-549207'),
  (NULL::uuid, 'Núcleo Industrial Vereador Alcides Celestino Filho', 'nucleo-industrial-vereador-alcides-celestino-filho', 'V1-D-544229'),
  (NULL::uuid, 'Parque Monte Líbano', 'parque-monte-libano', 'V1-D-521711'),
  (NULL::uuid, 'Parque Morumbi', 'parque-morumbi', 'V1-D-521712'),
  (NULL::uuid, 'Parque Olimpico', 'parque-olimpico', 'V1-D-550010'),
  (NULL::uuid, 'Parque Ponte Grande', 'parque-ponte-grande', 'V1-D-521713'),
  (NULL::uuid, 'Parque Residencial Itapeti', 'parque-residencial-itapeti', 'V1-D-521714'),
  (NULL::uuid, 'Parque Santana', 'parque-santana', 'V1-D-521715'),
  (NULL::uuid, 'Parque São Martinho', 'parque-sao-martinho', 'V1-D-552691'),
  (NULL::uuid, 'Parque dos Lagos', 'parque-dos-lagos', 'V1-D-1558756'),
  (NULL::uuid, 'Pindorama', 'pindorama', 'V1-D-530821'),
  (NULL::uuid, 'Porteira Preta', 'porteira-preta', 'V1-D-550250'),
  (NULL::uuid, 'Quatinga', 'quatinga', 'V1-D-530822'),
  (NULL::uuid, 'Real Park', 'real-park', 'V1-D-1560435'),
  (NULL::uuid, 'Real Park Tietê Jundiapeba', 'real-park-tiete-jundiapeba', 'V1-D-552690'),
  (NULL::uuid, 'Residencial Algarve', 'residencial-algarve', 'V1-D-554587'),
  (NULL::uuid, 'Residencial Colinas', 'residencial-colinas', 'V1-D-545962'),
  (NULL::uuid, 'Residencial Esmeralda', 'residencial-esmeralda', 'V1-D-492386'),
  (NULL::uuid, 'Residencial Granja Anita', 'residencial-granja-anita', 'V1-D-554698'),
  (NULL::uuid, 'Residencial Mirage', 'residencial-mirage', 'V1-D-492385'),
  (NULL::uuid, 'Residencial Novo Horizonte', 'residencial-novo-horizonte', 'V1-D-534094'),
  (NULL::uuid, 'Residencial Novo Horizonte I', 'residencial-novo-horizonte-i', 'V1-D-545897'),
  (NULL::uuid, 'Rio Baixo', 'rio-baixo', 'V1-D-521716'),
  (NULL::uuid, 'Sabaúna', 'sabauna', 'V1-D-521717'),
  (NULL::uuid, 'Socorro', 'socorro', 'V1-D-529206'),
  (NULL::uuid, 'Taiacupeba', 'taiacupeba', 'V1-D-521718'),
  (NULL::uuid, 'Varinhas', 'varinhas', 'V1-D-549206'),
  (NULL::uuid, 'Vila Andrade', 'vila-andrade', 'V1-D-521719'),
  (NULL::uuid, 'Vila Avignon', 'vila-avignon', 'V1-D-521721'),
  (NULL::uuid, 'Vila Bela Flor', 'vila-bela-flor', 'V1-D-521722'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-521723'),
  (NULL::uuid, 'Vila Bernadotti', 'vila-bernadotti', 'V1-D-521724'),
  (NULL::uuid, 'Vila Brasileira', 'vila-brasileira', 'V1-D-521726'),
  (NULL::uuid, 'Vila Brás Cubas', 'vila-bras-cubas', 'V1-D-521725'),
  (NULL::uuid, 'Vila Caputera', 'vila-caputera', 'V1-D-521727'),
  (NULL::uuid, 'Vila Cardoso', 'vila-cardoso', 'V1-D-521728'),
  (NULL::uuid, 'Vila Cecília', 'vila-cecilia', 'V1-D-521729'),
  (NULL::uuid, 'Vila Celeste', 'vila-celeste', 'V1-D-521730'),
  (NULL::uuid, 'Vila Chinesa', 'vila-chinesa', 'V1-D-521731'),
  (NULL::uuid, 'Vila Cidinha', 'vila-cidinha', 'V1-D-521732'),
  (NULL::uuid, 'Vila Cintra', 'vila-cintra', 'V1-D-521733'),
  (NULL::uuid, 'Vila Cléo', 'vila-cleo', 'V1-D-521734'),
  (NULL::uuid, 'Vila Doutora Liliana', 'vila-doutora-liliana', 'V1-D-521735'),
  (NULL::uuid, 'Vila Eugênia', 'vila-eugenia', 'V1-D-521736'),
  (NULL::uuid, 'Vila Flávio', 'vila-flavio', 'V1-D-521737'),
  (NULL::uuid, 'Vila Horizonte', 'vila-horizonte', 'V1-D-521739'),
  (NULL::uuid, 'Vila Hélio', 'vila-helio', 'V1-D-521738'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-521740'),
  (NULL::uuid, 'Vila Ipiranga', 'vila-ipiranga', 'V1-D-521741'),
  (NULL::uuid, 'Vila Jundiaí', 'vila-jundiai', 'V1-D-521743'),
  (NULL::uuid, 'Vila Jóia', 'vila-joia', 'V1-D-493834'),
  (NULL::uuid, 'Vila Lavínia', 'vila-lavinia', 'V1-D-521744'),
  (NULL::uuid, 'Vila Martins', 'vila-martins', 'V1-D-521745'),
  (NULL::uuid, 'Vila Mathias', 'vila-mathias', 'V1-D-521746'),
  (NULL::uuid, 'Vila Melchizedec', 'vila-melchizedec', 'V1-D-521747'),
  (NULL::uuid, 'Vila Mogilar', 'vila-mogilar', 'V1-D-521749'),
  (NULL::uuid, 'Vila Moraes', 'vila-moraes', 'V1-D-543176'),
  (NULL::uuid, 'Vila Municipal', 'vila-municipal', 'V1-D-550011'),
  (NULL::uuid, 'Vila Nancy', 'vila-nancy', 'V1-D-521750'),
  (NULL::uuid, 'Vila Natal', 'vila-natal', 'V1-D-521751'),
  (NULL::uuid, 'Vila Nova Aparecida', 'vila-nova-aparecida', 'V1-D-521752'),
  (NULL::uuid, 'Vila Nova Cintra', 'vila-nova-cintra', 'V1-D-521753'),
  (NULL::uuid, 'Vila Nova Socorro', 'vila-nova-socorro', 'V1-D-521754'),
  (NULL::uuid, 'Vila Oliveira', 'vila-oliveira', 'V1-D-521755'),
  (NULL::uuid, 'Vila Partenio', 'vila-partenio', 'V1-D-521756'),
  (NULL::uuid, 'Vila Paulicea', 'vila-paulicea', 'V1-D-521757'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-521758'),
  (NULL::uuid, 'Vila Paulista da Estação', 'vila-paulista-da-estacao', 'V1-D-521759'),
  (NULL::uuid, 'Vila Pomar', 'vila-pomar', 'V1-D-521760'),
  (NULL::uuid, 'Vila Presidente Wilson', 'vila-presidente-wilson', 'V1-D-521761'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-521762'),
  (NULL::uuid, 'Vila Rachel', 'vila-rachel', 'V1-D-521766'),
  (NULL::uuid, 'Vila Raicher', 'vila-raicher', 'V1-D-521763'),
  (NULL::uuid, 'Vila Rei', 'vila-rei', 'V1-D-529493'),
  (NULL::uuid, 'Vila Ressaca', 'vila-ressaca', 'V1-D-521764'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-521765'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-521767'),
  (NULL::uuid, 'Vila Rubens', 'vila-rubens', 'V1-D-521768'),
  (NULL::uuid, 'Vila Sagrado Coração de Maria', 'vila-sagrado-coracao-de-maria', 'V1-D-521769'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-521770'),
  (NULL::uuid, 'Vila Santa Teresinha', 'vila-santa-teresinha', 'V1-D-521771'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-521772'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-521774'),
  (NULL::uuid, 'Vila Santo Ângelo', 'vila-santo-angelo', 'V1-D-521773'),
  (NULL::uuid, 'Vila Sarah', 'vila-sarah', 'V1-D-521778'),
  (NULL::uuid, 'Vila Sarah Avignon', 'vila-sarah-avignon', 'V1-D-521779'),
  (NULL::uuid, 'Vila Silva', 'vila-silva', 'V1-D-521780'),
  (NULL::uuid, 'Vila Socorro Velho', 'vila-socorro-velho', 'V1-D-521782'),
  (NULL::uuid, 'Vila Stella', 'vila-stella', 'V1-D-521784'),
  (NULL::uuid, 'Vila Sud Menuci', 'vila-sud-menuci', 'V1-D-521785'),
  (NULL::uuid, 'Vila Suissa', 'vila-suissa', 'V1-D-521786'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-521775'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-521776'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-521777'),
  (NULL::uuid, 'Vila Tietê', 'vila-tiete', 'V1-D-521787'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-521788'),
  (NULL::uuid, 'Vila da Prata', 'vila-da-prata', 'V1-D-493835'),
  (NULL::uuid, 'Vila Áurea Maria', 'vila-aurea-maria', 'V1-D-521720'),
  (NULL::uuid, 'Villa Di Cesar', 'villa-di-cesar', 'V1-D-1558757'),
  (NULL::uuid, 'Volta Fria', 'volta-fria', 'V1-D-521789')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mogi Guaçu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mogi Guaçu', 'SP', 'mogi-guacu', 'V1-C-109370', 3530706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areião', 'areiao', 'V1-D-521790'),
  (NULL::uuid, 'Arruamento Primavera', 'arruamento-primavera', 'V1-D-521791'),
  (NULL::uuid, 'Cachoeira de Baixo', 'cachoeira-de-baixo', 'V1-D-553141'),
  (NULL::uuid, 'Capela', 'capela', 'V1-D-521792'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521793'),
  (NULL::uuid, 'Chácara Alvorada', 'chacara-alvorada', 'V1-D-548517'),
  (NULL::uuid, 'Chácara Gonçalo', 'chacara-goncalo', 'V1-D-521795'),
  (NULL::uuid, 'Chácara Nova Odessa', 'chacara-nova-odessa', 'V1-D-521796'),
  (NULL::uuid, 'Chácara Ouro Preto', 'chacara-ouro-preto', 'V1-D-543633'),
  (NULL::uuid, 'Chácara Pantanal Engenho Velho', 'chacara-pantanal-engenho-velho', 'V1-D-554836'),
  (NULL::uuid, 'Chácara Santa Felicidade', 'chacara-santa-felicidade', 'V1-D-550411'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-521797'),
  (NULL::uuid, 'Chácara do Ouro', 'chacara-do-ouro', 'V1-D-521794'),
  (NULL::uuid, 'Chácaras Horizonte Azul', 'chacaras-horizonte-azul', 'V1-D-548514'),
  (NULL::uuid, 'Chácaras Paraíso das Samambaias', 'chacaras-paraiso-das-samambaias', 'V1-D-548516'),
  (NULL::uuid, 'Chácaras Paraíso dos Pescadores', 'chacaras-paraiso-dos-pescadores', 'V1-D-548515'),
  (NULL::uuid, 'Desmembramento Furno', 'desmembramento-furno', 'V1-D-521799'),
  (NULL::uuid, 'Desmembramento Kamel II', 'desmembramento-kamel-ii', 'V1-D-521800'),
  (NULL::uuid, 'Desmembramento Santana', 'desmembramento-santana', 'V1-D-521801'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-521802'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-521803'),
  (NULL::uuid, 'Distrito Industrial III', 'distrito-industrial-iii', 'V1-D-521804'),
  (NULL::uuid, 'Distrito Industrial IV', 'distrito-industrial-iv', 'V1-D-548513'),
  (NULL::uuid, 'Imóvel Olho D''Agua', 'imovel-olho-dagua', 'V1-D-521805'),
  (NULL::uuid, 'Imóvel Pedregulhal', 'imovel-pedregulhal', 'V1-D-521806'),
  (NULL::uuid, 'Itaqui', 'itaqui', 'V1-D-492326'),
  (NULL::uuid, 'Jardim Almira', 'jardim-almira', 'V1-D-521807'),
  (NULL::uuid, 'Jardim Alto dos Ypês', 'jardim-alto-dos-ypes', 'V1-D-543623'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521808'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-521809'),
  (NULL::uuid, 'Jardim Artigiane', 'jardim-artigiane', 'V1-D-521810'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-521811'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-521812'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-543620'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-543625'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-521813'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-521814'),
  (NULL::uuid, 'Jardim Camargo', 'jardim-camargo', 'V1-D-521815'),
  (NULL::uuid, 'Jardim Canaã II', 'jardim-canaa-ii', 'V1-D-551555'),
  (NULL::uuid, 'Jardim Carmen Lídia II', 'jardim-carmen-lidia-ii', 'V1-D-550217'),
  (NULL::uuid, 'Jardim Casa Grande', 'jardim-casa-grande', 'V1-D-521817'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-521818'),
  (NULL::uuid, 'Jardim Chaparral', 'jardim-chaparral', 'V1-D-544242'),
  (NULL::uuid, 'Jardim Chiorato', 'jardim-chiorato', 'V1-D-521819'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-521820'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-521821'),
  (NULL::uuid, 'Jardim Duas Nascentes', 'jardim-duas-nascentes', 'V1-D-521823'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-554067'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-521824'),
  (NULL::uuid, 'Jardim Fantinato', 'jardim-fantinato', 'V1-D-521825'),
  (NULL::uuid, 'Jardim Guadalajara', 'jardim-guadalajara', 'V1-D-521829'),
  (NULL::uuid, 'Jardim Guaçu-Mirim I', 'jardim-guacu-mirim-i', 'V1-D-521826'),
  (NULL::uuid, 'Jardim Guaçu-Mirim II', 'jardim-guacu-mirim-ii', 'V1-D-521827'),
  (NULL::uuid, 'Jardim Guaçu-Mirim III', 'jardim-guacu-mirim-iii', 'V1-D-521828'),
  (NULL::uuid, 'Jardim Guaçuano', 'jardim-guacuano', 'V1-D-543617'),
  (NULL::uuid, 'Jardim Hedy', 'jardim-hedy', 'V1-D-521830'),
  (NULL::uuid, 'Jardim Hermínio Bueno', 'jardim-herminio-bueno', 'V1-D-543467'),
  (NULL::uuid, 'Jardim Horizonte', 'jardim-horizonte', 'V1-D-521831'),
  (NULL::uuid, 'Jardim Igaçaba', 'jardim-igacaba', 'V1-D-521832'),
  (NULL::uuid, 'Jardim Iguatemi', 'jardim-iguatemi', 'V1-D-521833'),
  (NULL::uuid, 'Jardim Ipê I', 'jardim-ipe-i', 'V1-D-521834'),
  (NULL::uuid, 'Jardim Ipê II', 'jardim-ipe-ii', 'V1-D-521835'),
  (NULL::uuid, 'Jardim Ipê III', 'jardim-ipe-iii', 'V1-D-521836'),
  (NULL::uuid, 'Jardim Ipê IV', 'jardim-ipe-iv', 'V1-D-521837'),
  (NULL::uuid, 'Jardim Ipê Pinheiro', 'jardim-ipe-pinheiro', 'V1-D-521838'),
  (NULL::uuid, 'Jardim Ipê V', 'jardim-ipe-v', 'V1-D-535905'),
  (NULL::uuid, 'Jardim Ipê VI', 'jardim-ipe-vi', 'V1-D-535906'),
  (NULL::uuid, 'Jardim Ipê VII', 'jardim-ipe-vii', 'V1-D-535907'),
  (NULL::uuid, 'Jardim Ipê VIII', 'jardim-ipe-viii', 'V1-D-543615'),
  (NULL::uuid, 'Jardim Itacolomi', 'jardim-itacolomi', 'V1-D-521839'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-521840'),
  (NULL::uuid, 'Jardim Jacira', 'jardim-jacira', 'V1-D-521841'),
  (NULL::uuid, 'Jardim Maria Mendes', 'jardim-maria-mendes', 'V1-D-521842'),
  (NULL::uuid, 'Jardim Munhoz', 'jardim-munhoz', 'V1-D-521843'),
  (NULL::uuid, 'Jardim Murayama', 'jardim-murayama', 'V1-D-548521'),
  (NULL::uuid, 'Jardim Murilo', 'jardim-murilo', 'V1-D-521844'),
  (NULL::uuid, 'Jardim Nossa Senhora das Graças', 'jardim-nossa-senhora-das-gracas', 'V1-D-521845'),
  (NULL::uuid, 'Jardim Nova Europa', 'jardim-nova-europa', 'V1-D-521846'),
  (NULL::uuid, 'Jardim Novo I', 'jardim-novo-i', 'V1-D-521847'),
  (NULL::uuid, 'Jardim Novo II', 'jardim-novo-ii', 'V1-D-521848'),
  (NULL::uuid, 'Jardim Novo Itacolomi', 'jardim-novo-itacolomi', 'V1-D-521849'),
  (NULL::uuid, 'Jardim Pansani', 'jardim-pansani', 'V1-D-543629'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-521850'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-521851'),
  (NULL::uuid, 'Jardim Planalto Verde', 'jardim-planalto-verde', 'V1-D-521852'),
  (NULL::uuid, 'Jardim Presidente', 'jardim-presidente', 'V1-D-521853'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-521854'),
  (NULL::uuid, 'Jardim Rosa Cruz', 'jardim-rosa-cruz', 'V1-D-521855'),
  (NULL::uuid, 'Jardim Samira', 'jardim-samira', 'V1-D-521856'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-548508'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-521857'),
  (NULL::uuid, 'Jardim Santa Madalena', 'jardim-santa-madalena', 'V1-D-521858'),
  (NULL::uuid, 'Jardim Santa Maria I', 'jardim-santa-maria-i', 'V1-D-521859'),
  (NULL::uuid, 'Jardim Santa Maria II', 'jardim-santa-maria-ii', 'V1-D-521860'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-543621'),
  (NULL::uuid, 'Jardim Santa Mônica I', 'jardim-santa-monica-i', 'V1-D-1557927'),
  (NULL::uuid, 'Jardim Santa Mônica II', 'jardim-santa-monica-ii', 'V1-D-552861'),
  (NULL::uuid, 'Jardim Santa Mônica III', 'jardim-santa-monica-iii', 'V1-D-1557931'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-521861'),
  (NULL::uuid, 'Jardim Santa Terezinha II', 'jardim-santa-terezinha-ii', 'V1-D-521862'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-521863'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-521864'),
  (NULL::uuid, 'Jardim Selma', 'jardim-selma', 'V1-D-521869'),
  (NULL::uuid, 'Jardim Serra Dourada', 'jardim-serra-dourada', 'V1-D-521870'),
  (NULL::uuid, 'Jardim Slest', 'jardim-slest', 'V1-D-521871'),
  (NULL::uuid, 'Jardim Soares', 'jardim-soares', 'V1-D-521872'),
  (NULL::uuid, 'Jardim Sonia', 'jardim-sonia', 'V1-D-521873'),
  (NULL::uuid, 'Jardim Suécia', 'jardim-suecia', 'V1-D-543626'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-521865'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-543619'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-521866'),
  (NULL::uuid, 'Jardim São Martinho', 'jardim-sao-martinho', 'V1-D-543618'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-521868'),
  (NULL::uuid, 'Jardim Tabajara', 'jardim-tabajara', 'V1-D-521874'),
  (NULL::uuid, 'Jardim Victória', 'jardim-victoria', 'V1-D-543627'),
  (NULL::uuid, 'Jardim Virgínia (Martinho Prado Júnior)', 'jardim-virginia-martinho-prado-junior', 'V1-D-554100'),
  (NULL::uuid, 'Jardim Zaniboni I', 'jardim-zaniboni-i', 'V1-D-521875'),
  (NULL::uuid, 'Jardim Zaniboni II', 'jardim-zaniboni-ii', 'V1-D-521876'),
  (NULL::uuid, 'Jardim da Lagoa', 'jardim-da-lagoa', 'V1-D-521822'),
  (NULL::uuid, 'Jardim das Laranjeiras (Martinho Prado Júnior)', 'jardim-das-laranjeiras-martinho-prado-junior', 'V1-D-554101'),
  (NULL::uuid, 'Lote', 'lote', 'V1-D-521877'),
  (NULL::uuid, 'Loteamento Cidade Nova Mogi-Guaçu', 'loteamento-cidade-nova-mogi-guacu', 'V1-D-521878'),
  (NULL::uuid, 'Loteamento Coloninha', 'loteamento-coloninha', 'V1-D-521879'),
  (NULL::uuid, 'Loteamento Europa', 'loteamento-europa', 'V1-D-521880'),
  (NULL::uuid, 'Loteamento Morro Amarelo', 'loteamento-morro-amarelo', 'V1-D-545885'),
  (NULL::uuid, 'Loteamento Morro de Ouro', 'loteamento-morro-de-ouro', 'V1-D-521881'),
  (NULL::uuid, 'Loteamento Parque Itacolomi', 'loteamento-parque-itacolomi', 'V1-D-521883'),
  (NULL::uuid, 'Loteamento Parque Real Guaçu', 'loteamento-parque-real-guacu', 'V1-D-521884'),
  (NULL::uuid, 'Loteamento Parque do Estado', 'loteamento-parque-do-estado', 'V1-D-521882'),
  (NULL::uuid, 'Loteamento Portal Flamboyant', 'loteamento-portal-flamboyant', 'V1-D-521885'),
  (NULL::uuid, 'Martinho Prado Júnior', 'martinho-prado-junior', 'V1-D-554099'),
  (NULL::uuid, 'Parque Cidade Nova', 'parque-cidade-nova', 'V1-D-521886'),
  (NULL::uuid, 'Parque Guainco', 'parque-guainco', 'V1-D-521887'),
  (NULL::uuid, 'Parque Industrial Getúlio Vargas', 'parque-industrial-getulio-vargas', 'V1-D-548510'),
  (NULL::uuid, 'Parque Industrial Getúlio Vargas II', 'parque-industrial-getulio-vargas-ii', 'V1-D-548511'),
  (NULL::uuid, 'Parque Industrial João Batista Caruso', 'parque-industrial-joao-batista-caruso', 'V1-D-543632'),
  (NULL::uuid, 'Parque Industrial Mogi Guaçu', 'parque-industrial-mogi-guacu', 'V1-D-548512'),
  (NULL::uuid, 'Parque Residencial Cambuí', 'parque-residencial-cambui', 'V1-D-521888'),
  (NULL::uuid, 'Parque Residencial Murayama', 'parque-residencial-murayama', 'V1-D-548520'),
  (NULL::uuid, 'Parque Residencial Nova Canaã', 'parque-residencial-nova-canaa', 'V1-D-543630'),
  (NULL::uuid, 'Parque São Camilo', 'parque-sao-camilo', 'V1-D-521889'),
  (NULL::uuid, 'Parque São Luiz', 'parque-sao-luiz', 'V1-D-521890'),
  (NULL::uuid, 'Parque dos Eucalíptos', 'parque-dos-eucaliptos', 'V1-D-549448'),
  (NULL::uuid, 'Recanto do Itamaracá', 'recanto-do-itamaraca', 'V1-D-521891'),
  (NULL::uuid, 'Residencial Village da Serra', 'residencial-village-da-serra', 'V1-D-554066'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-491252'),
  (NULL::uuid, 'Vila Beatriz I', 'vila-beatriz-i', 'V1-D-521892'),
  (NULL::uuid, 'Vila Beatriz II', 'vila-beatriz-ii', 'V1-D-521893'),
  (NULL::uuid, 'Vila Bertioga', 'vila-bertioga', 'V1-D-521894'),
  (NULL::uuid, 'Vila Champion', 'vila-champion', 'V1-D-521895'),
  (NULL::uuid, 'Vila José de Paula', 'vila-jose-de-paula', 'V1-D-521896'),
  (NULL::uuid, 'Vila Júlia', 'vila-julia', 'V1-D-521897'),
  (NULL::uuid, 'Vila Leila', 'vila-leila', 'V1-D-521898'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-521899'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-521900'),
  (NULL::uuid, 'Vila Pataro', 'vila-pataro', 'V1-D-521902'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-521904'),
  (NULL::uuid, 'Vila Ricci', 'vila-ricci', 'V1-D-521905'),
  (NULL::uuid, 'Vila Roberto', 'vila-roberto', 'V1-D-521906'),
  (NULL::uuid, 'Vila Santa Júlia', 'vila-santa-julia', 'V1-D-521907'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-521908'),
  (NULL::uuid, 'Vila São Carlos', 'vila-sao-carlos', 'V1-D-521909'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-521910'),
  (NULL::uuid, 'Vila Vasconcelos', 'vila-vasconcelos', 'V1-D-521911')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mogi Mirim/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mogi Mirim', 'SP', 'mogi-mirim', 'V1-C-109371', 3530805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aterrado', 'aterrado', 'V1-D-521912'),
  (NULL::uuid, 'Bocaina', 'bocaina', 'V1-D-491096'),
  (NULL::uuid, 'CDHU', 'cdhu', 'V1-D-534772'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-521916'),
  (NULL::uuid, 'Chácara Ipê', 'chacara-ipe', 'V1-D-521918'),
  (NULL::uuid, 'Chácara São Luiz', 'chacara-sao-luiz', 'V1-D-521919'),
  (NULL::uuid, 'Chácara São Marcelo', 'chacara-sao-marcelo', 'V1-D-521920'),
  (NULL::uuid, 'Chácaras Sol Nascente', 'chacaras-sol-nascente', 'V1-D-543580'),
  (NULL::uuid, 'Chácaras São Francisco', 'chacaras-sao-francisco', 'V1-D-543581'),
  (NULL::uuid, 'Condomínio Cidades da Europa', 'condominio-cidades-da-europa', 'V1-D-491628'),
  (NULL::uuid, 'Condomínio Embaixador', 'condominio-embaixador', 'V1-D-491630'),
  (NULL::uuid, 'Condomínio Morro Vermelho', 'condominio-morro-vermelho', 'V1-D-534830'),
  (NULL::uuid, 'Condomínio Residencial dos Jequitibás', 'condominio-residencial-dos-jequitibas', 'V1-D-551886'),
  (NULL::uuid, 'Condomínio Santa Mônica', 'condominio-santa-monica', 'V1-D-543584'),
  (NULL::uuid, 'Condomínio Santa Úrsula', 'condominio-santa-ursula', 'V1-D-543585'),
  (NULL::uuid, 'Condomínio Villagio Di Fiori', 'condominio-villagio-di-fiori', 'V1-D-491629'),
  (NULL::uuid, 'Conjunto Residencial Anselmo Lopes Bueno', 'conjunto-residencial-anselmo-lopes-bueno', 'V1-D-521921'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-534829'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-543579'),
  (NULL::uuid, 'Garcez', 'garcez', 'V1-D-521922'),
  (NULL::uuid, 'Jardim 31 de Março', 'jardim-31-de-marco', 'V1-D-521971'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-521924'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-521925'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-521927'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-521928'),
  (NULL::uuid, 'Jardim Bi-Centenário', 'jardim-bi-centenario', 'V1-D-521929'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-521930'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-521931'),
  (NULL::uuid, 'Jardim Carlos Gomes', 'jardim-carlos-gomes', 'V1-D-521932'),
  (NULL::uuid, 'Jardim Cintra', 'jardim-cintra', 'V1-D-521934'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-521936'),
  (NULL::uuid, 'Jardim Elite', 'jardim-elite', 'V1-D-521937'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-543582'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-521938'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-521939'),
  (NULL::uuid, 'Jardim Getúlio Vargas', 'jardim-getulio-vargas', 'V1-D-521941'),
  (NULL::uuid, 'Jardim Guarnieri', 'jardim-guarnieri', 'V1-D-521943'),
  (NULL::uuid, 'Jardim Guaçu-Mirim', 'jardim-guacu-mirim', 'V1-D-521942'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-521944'),
  (NULL::uuid, 'Jardim Hélio Cruz', 'jardim-helio-cruz', 'V1-D-554363'),
  (NULL::uuid, 'Jardim Itapema', 'jardim-itapema', 'V1-D-521945'),
  (NULL::uuid, 'Jardim Lago', 'jardim-lago', 'V1-D-521946'),
  (NULL::uuid, 'Jardim Longatto', 'jardim-longatto', 'V1-D-521947'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-534819'),
  (NULL::uuid, 'Jardim Mandaio (Martim Francisco)', 'jardim-mandaio-martim-francisco', 'V1-D-543845'),
  (NULL::uuid, 'Jardim Maria Antonieta', 'jardim-maria-antonieta', 'V1-D-521949'),
  (NULL::uuid, 'Jardim Maria Beatriz', 'jardim-maria-beatriz', 'V1-D-521950'),
  (NULL::uuid, 'Jardim Maria Bonati Bordignon', 'jardim-maria-bonati-bordignon', 'V1-D-521951'),
  (NULL::uuid, 'Jardim Murayama', 'jardim-murayama', 'V1-D-534820'),
  (NULL::uuid, 'Jardim Nazareth', 'jardim-nazareth', 'V1-D-521955'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-521956'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-521958'),
  (NULL::uuid, 'Jardim Patrícia', 'jardim-patricia', 'V1-D-534828'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-521959'),
  (NULL::uuid, 'Jardim Pissinatti', 'jardim-pissinatti', 'V1-D-521960'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-521961'),
  (NULL::uuid, 'Jardim Planalto Mirim', 'jardim-planalto-mirim', 'V1-D-521962'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-522005'),
  (NULL::uuid, 'Jardim Quartieri', 'jardim-quartieri', 'V1-D-553773'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-521963'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-521964'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-521965'),
  (NULL::uuid, 'Jardim Santa Júlia', 'jardim-santa-julia', 'V1-D-550618'),
  (NULL::uuid, 'Jardim Sbeghen', 'jardim-sbeghen', 'V1-D-521967'),
  (NULL::uuid, 'Jardim Scomparim', 'jardim-scomparim', 'V1-D-521968'),
  (NULL::uuid, 'Jardim Silvania', 'jardim-silvania', 'V1-D-521969'),
  (NULL::uuid, 'Jardim São Víctor', 'jardim-sao-victor', 'V1-D-521966'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-521970'),
  (NULL::uuid, 'Jardim Áurea', 'jardim-aurea', 'V1-D-521926'),
  (NULL::uuid, 'Loteamento Dionízio Linares', 'loteamento-dionizio-linares', 'V1-D-521972'),
  (NULL::uuid, 'Loteamento Fádua Goraieb Marum (Martim Francisco)', 'loteamento-fadua-goraieb-marum-martim-francisco', 'V1-D-555237'),
  (NULL::uuid, 'Loteamento INOCOOP', 'loteamento-inocoop', 'V1-D-521973'),
  (NULL::uuid, 'Loteamento Irmãos Zani', 'loteamento-irmaos-zani', 'V1-D-521975'),
  (NULL::uuid, 'Loteamento Linda Chaib', 'loteamento-linda-chaib', 'V1-D-543583'),
  (NULL::uuid, 'Loteamento Nossa Senhora das Graças', 'loteamento-nossa-senhora-das-gracas', 'V1-D-548717'),
  (NULL::uuid, 'Loteamento Nova Mogi', 'loteamento-nova-mogi', 'V1-D-521976'),
  (NULL::uuid, 'Loteamento Santa Ana', 'loteamento-santa-ana', 'V1-D-521977'),
  (NULL::uuid, 'Loteamento São Jerônimo', 'loteamento-sao-jeronimo', 'V1-D-521978'),
  (NULL::uuid, 'Macuco', 'macuco', 'V1-D-491632'),
  (NULL::uuid, 'Martim Francisco', 'martim-francisco', 'V1-D-543844'),
  (NULL::uuid, 'Mirante', 'mirante', 'V1-D-521981'),
  (NULL::uuid, 'Mogi-Mirim II', 'mogi-mirim-ii', 'V1-D-534773'),
  (NULL::uuid, 'Morro Vermelho', 'morro-vermelho', 'V1-D-553057'),
  (NULL::uuid, 'Nova Mogi', 'nova-mogi', 'V1-D-521983'),
  (NULL::uuid, 'Paraíso da Cachoeira', 'paraiso-da-cachoeira', 'V1-D-543586'),
  (NULL::uuid, 'Parque Esperança', 'parque-esperanca', 'V1-D-521986'),
  (NULL::uuid, 'Parque Jardim Murayama', 'parque-jardim-murayama', 'V1-D-554060'),
  (NULL::uuid, 'Parque Novacoop', 'parque-novacoop', 'V1-D-521990'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-534817'),
  (NULL::uuid, 'Parque Real II', 'parque-real-ii', 'V1-D-555814'),
  (NULL::uuid, 'Parque Residencial Murayama', 'parque-residencial-murayama', 'V1-D-548507'),
  (NULL::uuid, 'Parque da Empresa', 'parque-da-empresa', 'V1-D-521985'),
  (NULL::uuid, 'Parque da Imprensa', 'parque-da-imprensa', 'V1-D-521984'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-521988'),
  (NULL::uuid, 'Parque do Estado II', 'parque-do-estado-ii', 'V1-D-521987'),
  (NULL::uuid, 'Planalto Bela Vista', 'planalto-bela-vista', 'V1-D-521991'),
  (NULL::uuid, 'Portal Luiza', 'portal-luiza', 'V1-D-521989'),
  (NULL::uuid, 'Recanto Di Verona', 'recanto-di-verona', 'V1-D-491631'),
  (NULL::uuid, 'Residencial Floresta', 'residencial-floresta', 'V1-D-493613'),
  (NULL::uuid, 'Residencial Portal do Lago', 'residencial-portal-do-lago', 'V1-D-554574'),
  (NULL::uuid, 'Residencial Salvato', 'residencial-salvato', 'V1-D-551216'),
  (NULL::uuid, 'SEHAC', 'sehac', 'V1-D-549716'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-521992'),
  (NULL::uuid, 'Saúde', 'saude', 'V1-D-521993'),
  (NULL::uuid, 'Sobradinho', 'sobradinho', 'V1-D-491062'),
  (NULL::uuid, 'Tucura', 'tucura', 'V1-D-521996'),
  (NULL::uuid, 'Vila Bianchi', 'vila-bianchi', 'V1-D-521997'),
  (NULL::uuid, 'Vila Bordignon', 'vila-bordignon', 'V1-D-521998'),
  (NULL::uuid, 'Vila Dias', 'vila-dias', 'V1-D-521999'),
  (NULL::uuid, 'Vila Eunice', 'vila-eunice', 'V1-D-522000'),
  (NULL::uuid, 'Vila Melo', 'vila-melo', 'V1-D-522001'),
  (NULL::uuid, 'Vila Morani', 'vila-morani', 'V1-D-522002'),
  (NULL::uuid, 'Vila Oceania', 'vila-oceania', 'V1-D-522003'),
  (NULL::uuid, 'Vila Pichatelli', 'vila-pichatelli', 'V1-D-522004'),
  (NULL::uuid, 'Vila Rádio', 'vila-radio', 'V1-D-522006'),
  (NULL::uuid, 'Vila Santa Eliza', 'vila-santa-eliza', 'V1-D-522007'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-522008'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-522010'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-522009'),
  (NULL::uuid, 'Vila Universitária', 'vila-universitaria', 'V1-D-522011')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mombuca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mombuca', 'SP', 'mombuca', 'V1-C-109372', 3530904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535566')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3530904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monções/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monções', 'SP', 'moncoes', 'V1-C-109373', 3531001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535723')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mongaguá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mongaguá', 'SP', 'mongagua', 'V1-C-109374', 3531100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agenor de Campos', 'agenor-de-campos', 'V1-D-531714'),
  (NULL::uuid, 'Aguapeú', 'aguapeu', 'V1-D-494281'),
  (NULL::uuid, 'Balneario Patrimonio das Américas', 'balneario-patrimonio-das-americas', 'V1-D-1558184'),
  (NULL::uuid, 'Balneário Anchieta', 'balneario-anchieta', 'V1-D-490749'),
  (NULL::uuid, 'Balneário Costa Azul', 'balneario-costa-azul', 'V1-D-493398'),
  (NULL::uuid, 'Balneário Mar e Sol', 'balneario-mar-e-sol', 'V1-D-492348'),
  (NULL::uuid, 'Balneário Plataforma', 'balneario-plataforma', 'V1-D-493687'),
  (NULL::uuid, 'Balneário Regina Maria', 'balneario-regina-maria', 'V1-D-493298'),
  (NULL::uuid, 'Balneário Samas', 'balneario-samas', 'V1-D-490913'),
  (NULL::uuid, 'Balneário Umuarama', 'balneario-umuarama', 'V1-D-490750'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531713'),
  (NULL::uuid, 'Cidade Beira Mar', 'cidade-beira-mar', 'V1-D-1558205'),
  (NULL::uuid, 'Copacabana Paulista', 'copacabana-paulista', 'V1-D-1558186'),
  (NULL::uuid, 'Flórida Mirim', 'florida-mirim', 'V1-D-494614'),
  (NULL::uuid, 'Itaguaí', 'itaguai', 'V1-D-493692'),
  (NULL::uuid, 'Itaóca', 'itaoca', 'V1-D-493691'),
  (NULL::uuid, 'Jardim Cascata', 'jardim-cascata', 'V1-D-1558206'),
  (NULL::uuid, 'Jardim Chácara São João', 'jardim-chacara-sao-joao', 'V1-D-1558188'),
  (NULL::uuid, 'Jardim Colúmbia', 'jardim-columbia', 'V1-D-490644'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-491011'),
  (NULL::uuid, 'Jardim Itapoan', 'jardim-itapoan', 'V1-D-490758'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-493690'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-1558190'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-1558191'),
  (NULL::uuid, 'Jardim Marina', 'jardim-marina', 'V1-D-1558192'),
  (NULL::uuid, 'Jardim Praia Grande', 'jardim-praia-grande', 'V1-D-495294'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-491107'),
  (NULL::uuid, 'Jardim Riviera', 'jardim-riviera', 'V1-D-492337'),
  (NULL::uuid, 'Jardim Samoa', 'jardim-samoa', 'V1-D-490759'),
  (NULL::uuid, 'Jardim Silveira', 'jardim-silveira', 'V1-D-490757'),
  (NULL::uuid, 'Jussara', 'jussara', 'V1-D-493689'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-494278'),
  (NULL::uuid, 'Parque Marinho', 'parque-marinho', 'V1-D-1558193'),
  (NULL::uuid, 'Parque Verde Mar', 'parque-verde-mar', 'V1-D-493088'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-494282'),
  (NULL::uuid, 'Santa Eugênia', 'santa-eugenia', 'V1-D-494280'),
  (NULL::uuid, 'Vera Stella', 'vera-stella', 'V1-D-1558194'),
  (NULL::uuid, 'Vila Anhanguera', 'vila-anhanguera', 'V1-D-1558195'),
  (NULL::uuid, 'Vila Arens', 'vila-arens', 'V1-D-490796'),
  (NULL::uuid, 'Vila Atlântica', 'vila-atlantica', 'V1-D-494279'),
  (NULL::uuid, 'Vila Dinópolis', 'vila-dinopolis', 'V1-D-492939'),
  (NULL::uuid, 'Vila Loty', 'vila-loty', 'V1-D-493686'),
  (NULL::uuid, 'Vila Oceanopolis', 'vila-oceanopolis', 'V1-D-493688'),
  (NULL::uuid, 'Vila Seabra', 'vila-seabra', 'V1-D-492349'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-494283'),
  (NULL::uuid, 'Vila Vera Cruz', 'vila-vera-cruz', 'V1-D-494613')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Alegre do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Alegre do Sul', 'SP', 'monte-alegre-do-sul', 'V1-C-109376', 3531209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535567'),
  (NULL::uuid, 'Falcão', 'falcao', 'V1-D-492325'),
  (NULL::uuid, 'Furquilha', 'furquilha', 'V1-D-492049'),
  (NULL::uuid, 'Mostarda', 'mostarda', 'V1-D-493137'),
  (NULL::uuid, 'Orypaba', 'orypaba', 'V1-D-492175'),
  (NULL::uuid, 'Ponte Preta', 'ponte-preta', 'V1-D-494062')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Alto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Alto', 'SP', 'monte-alto', 'V1-C-109377', 3531308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537502')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Aprazível/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Aprazível', 'SP', 'monte-aprazivel', 'V1-C-109378', 3531407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535744')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Azul Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Azul Paulista', 'SP', 'monte-azul-paulista', 'V1-C-109379', 3531506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537503')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Castelo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Castelo', 'SP', 'monte-castelo', 'V1-C-109381', 3531605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535842')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monteiro Lobato/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monteiro Lobato', 'SP', 'monteiro-lobato', 'V1-C-109384', 3531704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535544')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Monte Mor/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Monte Mor', 'SP', 'monte-mor', 'V1-C-109382', 3531803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agricola Santa Clara', 'agricola-santa-clara', 'V1-D-494038'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535569'),
  (NULL::uuid, 'Chácara Meu Cantinho', 'chacara-meu-cantinho', 'V1-D-493976'),
  (NULL::uuid, 'Chácaras Casa Verde', 'chacaras-casa-verde', 'V1-D-492040'),
  (NULL::uuid, 'Chácaras Recreio Planalto', 'chacaras-recreio-planalto', 'V1-D-492048'),
  (NULL::uuid, 'Estância Das Aguas', 'estancia-das-aguas', 'V1-D-495500'),
  (NULL::uuid, 'Fazenda Santo Antonio - Haras Larissa', 'fazenda-santo-antonio-haras-larissa', 'V1-D-556805'),
  (NULL::uuid, 'Jardim Baldiotti', 'jardim-baldiotti', 'V1-D-492203'),
  (NULL::uuid, 'Jardim Colina', 'jardim-colina', 'V1-D-493063'),
  (NULL::uuid, 'Jardim Colorado', 'jardim-colorado', 'V1-D-491206'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-491061'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-494832'),
  (NULL::uuid, 'Jardim Moreira', 'jardim-moreira', 'V1-D-491568'),
  (NULL::uuid, 'Jardim Nova Alvorada', 'jardim-nova-alvorada', 'V1-D-491618'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-492392'),
  (NULL::uuid, 'Jardim Paviotti', 'jardim-paviotti', 'V1-D-493807'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-491620'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-491101'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-493806'),
  (NULL::uuid, 'Parque Residencial Terras de Yucatan', 'parque-residencial-terras-de-yucatan', 'V1-D-1557075'),
  (NULL::uuid, 'Quinhões do Boa Esperança', 'quinhoes-do-boa-esperanca', 'V1-D-493805'),
  (NULL::uuid, 'Recanto das Orquídeas', 'recanto-das-orquideas', 'V1-D-491880'),
  (NULL::uuid, 'Reserva da Mata', 'reserva-da-mata', 'V1-D-494982'),
  (NULL::uuid, 'Residencial São Clemente', 'residencial-sao-clemente', 'V1-D-493337'),
  (NULL::uuid, 'São Clemente', 'sao-clemente', 'V1-D-495196'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492064')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Morro Agudo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Morro Agudo', 'SP', 'morro-agudo', 'V1-C-109386', 3531902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537504')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3531902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Morungaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Morungaba', 'SP', 'morungaba', 'V1-C-109388', 3532009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Buenopolis', 'buenopolis', 'V1-D-493046'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535570'),
  (NULL::uuid, 'Dos Silva', 'dos-silva', 'V1-D-494361'),
  (NULL::uuid, 'Jardim Repouso', 'jardim-repouso', 'V1-D-491243'),
  (NULL::uuid, 'Parque Estâncias', 'parque-estancias', 'V1-D-492022'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490767')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Motuca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Motuca', 'SP', 'motuca', 'V1-C-109390', 3532058, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537505'),
  (NULL::uuid, 'Vila Malzone', 'vila-malzone', 'V1-D-548615')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532058
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Murutinga do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Murutinga do Sul', 'SP', 'murutinga-do-sul', 'V1-C-109392', 3532108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535843')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nantes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nantes', 'SP', 'nantes', 'V1-C-109393', 3532157, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537887')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532157
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Narandiba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Narandiba', 'SP', 'narandiba', 'V1-C-109394', 3532207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535873')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Natividade da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Natividade da Serra', 'SP', 'natividade-da-serra', 'V1-C-109395', 3532306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535546'),
  (NULL::uuid, 'Pouso Alto', 'pouso-alto', 'V1-D-556098')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nazaré Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nazaré Paulista', 'SP', 'nazare-paulista', 'V1-C-109396', 3532405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Araújo', 'araujo', 'V1-D-492047'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535571'),
  (NULL::uuid, 'Marmeleiro', 'marmeleiro', 'V1-D-491991'),
  (NULL::uuid, 'Mascate', 'mascate', 'V1-D-491736'),
  (NULL::uuid, 'Moinho I', 'moinho-i', 'V1-D-490839'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-491984'),
  (NULL::uuid, 'Vicente Nunes', 'vicente-nunes', 'V1-D-491730')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Neves Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Neves Paulista', 'SP', 'neves-paulista', 'V1-C-109397', 3532504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra Dourada', 'barra-dourada', 'V1-D-495126'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535746'),
  (NULL::uuid, 'Chácaras de Recreio Alvorada', 'chacaras-de-recreio-alvorada', 'V1-D-492852'),
  (NULL::uuid, 'Cohab I', 'cohab-i', 'V1-D-491058'),
  (NULL::uuid, 'Jardim Allin Bassitt', 'jardim-allin-bassitt', 'V1-D-492851'),
  (NULL::uuid, 'Jardim Monte Alegre', 'jardim-monte-alegre', 'V1-D-495297'),
  (NULL::uuid, 'Jardim Natha', 'jardim-natha', 'V1-D-494873'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-492862'),
  (NULL::uuid, 'Jardim Saulo Alves', 'jardim-saulo-alves', 'V1-D-492857'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-495125'),
  (NULL::uuid, 'Jardim São José II', 'jardim-sao-jose-ii', 'V1-D-495124'),
  (NULL::uuid, 'Jardim São José III', 'jardim-sao-jose-iii', 'V1-D-495123'),
  (NULL::uuid, 'Parque Residencial Nossa Senhora Aparecida', 'parque-residencial-nossa-senhora-aparecida', 'V1-D-492859'),
  (NULL::uuid, 'Parque Residencial São Cristóvão', 'parque-residencial-sao-cristovao', 'V1-D-492858'),
  (NULL::uuid, 'Pirajá', 'piraja', 'V1-D-494061'),
  (NULL::uuid, 'Quinta dos Ipês', 'quinta-dos-ipes', 'V1-D-494872'),
  (NULL::uuid, 'Recanto Renata', 'recanto-renata', 'V1-D-492856'),
  (NULL::uuid, 'Recanto do Sossego', 'recanto-do-sossego', 'V1-D-494721'),
  (NULL::uuid, 'Residencial Jardim Vivendas', 'residencial-jardim-vivendas', 'V1-D-492860'),
  (NULL::uuid, 'Residencial Maria Lígia', 'residencial-maria-ligia', 'V1-D-492861'),
  (NULL::uuid, 'Residencial Palmeiras', 'residencial-palmeiras', 'V1-D-494529')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nhandeara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nhandeara', 'SP', 'nhandeara', 'V1-C-109398', 3532603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535748')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nipoã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nipoã', 'SP', 'nipoa', 'V1-C-109399', 3532702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535747')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Aliança/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Aliança', 'SP', 'nova-alianca', 'V1-C-109403', 3532801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535749')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Campina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Campina', 'SP', 'nova-campina', 'V1-C-109406', 3532827, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537506')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532827
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Canaã Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Canaã Paulista', 'SP', 'nova-canaa-paulista', 'V1-C-109407', 3532843, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537507'),
  (NULL::uuid, 'Socimbra', 'socimbra', 'V1-D-537736')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532843
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Castilho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Castilho', 'SP', 'nova-castilho', 'V1-C-109408', 3532868, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537695')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532868
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Europa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Europa', 'SP', 'nova-europa', 'V1-C-109409', 3532900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537508')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3532900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Granada/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Granada', 'SP', 'nova-granada', 'V1-C-109410', 3533007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535751')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Guataporanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Guataporanga', 'SP', 'nova-guataporanga', 'V1-C-109411', 3533106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535844')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Independência/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Independência', 'SP', 'nova-independencia', 'V1-C-109412', 3533205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535845')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Novais/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Novais', 'SP', 'novais', 'V1-C-109418', 3533254, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537892')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533254
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Luzitânia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Luzitânia', 'SP', 'nova-luzitania', 'V1-C-109414', 3533304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535724')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Odessa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Odessa', 'SP', 'nova-odessa', 'V1-C-109415', 3533403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bosque dos Cedros', 'bosque-dos-cedros', 'V1-D-495218'),
  (NULL::uuid, 'Campo Belo', 'campo-belo', 'V1-D-492746'),
  (NULL::uuid, 'Campos Verdes', 'campos-verdes', 'V1-D-495217'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535572'),
  (NULL::uuid, 'Chácara Recreio Represa', 'chacara-recreio-represa', 'V1-D-492391'),
  (NULL::uuid, 'Condominio Primavera', 'condominio-primavera', 'V1-D-495216'),
  (NULL::uuid, 'Condomínio Imigrantes', 'condominio-imigrantes', 'V1-D-493466'),
  (NULL::uuid, 'Condomínio Industrial Cachoeira', 'condominio-industrial-cachoeira', 'V1-D-491530'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-493133'),
  (NULL::uuid, 'Estância Hípica', 'estancia-hipica', 'V1-D-490962'),
  (NULL::uuid, 'Fazenda Velha', 'fazenda-velha', 'V1-D-495215'),
  (NULL::uuid, 'Filipada', 'filipada', 'V1-D-495214'),
  (NULL::uuid, 'Green Village', 'green-village', 'V1-D-495213'),
  (NULL::uuid, 'Jardim Altos do Klavin', 'jardim-altos-do-klavin', 'V1-D-492377'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-492623'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-495219'),
  (NULL::uuid, 'Jardim Capuava', 'jardim-capuava', 'V1-D-491572'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-495207'),
  (NULL::uuid, 'Jardim Fadel', 'jardim-fadel', 'V1-D-495211'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-494740'),
  (NULL::uuid, 'Jardim Industrial Dante Siani', 'jardim-industrial-dante-siani', 'V1-D-491538'),
  (NULL::uuid, 'Jardim Marajoara', 'jardim-marajoara', 'V1-D-494028'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-493464'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-495203'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-495212'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-495206'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-492394'),
  (NULL::uuid, 'Jardim Santa Luíza', 'jardim-santa-luiza', 'V1-D-495205'),
  (NULL::uuid, 'Jardim Santa Rita II', 'jardim-santa-rita-ii', 'V1-D-491571'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-495210'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-493132'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-495209'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-495201'),
  (NULL::uuid, 'Jardim Éden', 'jardim-eden', 'V1-D-495208'),
  (NULL::uuid, 'Jequitibas', 'jequitibas', 'V1-D-495204'),
  (NULL::uuid, 'Lopes Iglesias', 'lopes-iglesias', 'V1-D-493465'),
  (NULL::uuid, 'Monte das Oliveiras', 'monte-das-oliveiras', 'V1-D-494739'),
  (NULL::uuid, 'Parque Fabrício', 'parque-fabricio', 'V1-D-493463'),
  (NULL::uuid, 'Parque Industrial Hamonia', 'parque-industrial-hamonia', 'V1-D-490885'),
  (NULL::uuid, 'Parque Industrial Recanto', 'parque-industrial-recanto', 'V1-D-491751'),
  (NULL::uuid, 'Parque dos Pinheiros', 'parque-dos-pinheiros', 'V1-D-495202'),
  (NULL::uuid, 'Recanto Las Palmas', 'recanto-las-palmas', 'V1-D-491438'),
  (NULL::uuid, 'Recanto Solar', 'recanto-solar', 'V1-D-491619'),
  (NULL::uuid, 'Recanto do Guarapari', 'recanto-do-guarapari', 'V1-D-492624'),
  (NULL::uuid, 'Residencial Mathilde Berzin', 'residencial-mathilde-berzin', 'V1-D-491537'),
  (NULL::uuid, 'Santa Rita I', 'santa-rita-i', 'V1-D-493462'),
  (NULL::uuid, 'Sítio Represa', 'sitio-represa', 'V1-D-495200'),
  (NULL::uuid, 'Vale dos Lírios', 'vale-dos-lirios', 'V1-D-491076'),
  (NULL::uuid, 'Vila Azenha', 'vila-azenha', 'V1-D-495199'),
  (NULL::uuid, 'Vila Letônia', 'vila-letonia', 'V1-D-495198'),
  (NULL::uuid, 'Vila Novos Horizontes', 'vila-novos-horizontes', 'V1-D-493005')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Novo Horizonte/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Novo Horizonte', 'SP', 'novo-horizonte', 'V1-C-109420', 3533502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537509')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nuporanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nuporanga', 'SP', 'nuporanga', 'V1-C-109421', 3533601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537510')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ocauçu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ocauçu', 'SP', 'ocaucu', 'V1-C-109423', 3533700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535697')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Óleo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Óleo', 'SP', 'oleo', 'V1-C-109424', 3533809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535608'),
  (NULL::uuid, 'Mandaguari', 'mandaguari', 'V1-D-537716')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Olímpia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Olímpia', 'SP', 'olimpia', 'V1-C-109425', 3533908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530749')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3533908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Onda Verde/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Onda Verde', 'SP', 'onda-verde', 'V1-C-109428', 3534005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535726')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Oriente/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Oriente', 'SP', 'oriente', 'V1-C-109429', 3534104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535698')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Orindiúva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Orindiúva', 'SP', 'orindiuva', 'V1-C-109430', 3534203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535727')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Orlândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Orlândia', 'SP', 'orlandia', 'V1-C-109431', 3534302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537511'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-550050'),
  (NULL::uuid, 'Jardim Siena', 'jardim-siena', 'V1-D-491462')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Osasco/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Osasco', 'SP', 'osasco', 'V1-C-109432', 3534401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Adalgisa', 'adalgisa', 'V1-D-522030'),
  (NULL::uuid, 'Aliança', 'alianca', 'V1-D-522034'),
  (NULL::uuid, 'Alto do Farol', 'alto-do-farol', 'V1-D-494759'),
  (NULL::uuid, 'Ayrosa', 'ayrosa', 'V1-D-522194'),
  (NULL::uuid, 'Bandeiras', 'bandeiras', 'V1-D-522064'),
  (NULL::uuid, 'Baronesa', 'baronesa', 'V1-D-522039'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-522040'),
  (NULL::uuid, 'Bonança', 'bonanca', 'V1-D-522044'),
  (NULL::uuid, 'Bonfim', 'bonfim', 'V1-D-545906'),
  (NULL::uuid, 'Bussocaba', 'bussocaba', 'V1-D-522013'),
  (NULL::uuid, 'Castelo Branco', 'castelo-branco', 'V1-D-1557693'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522015'),
  (NULL::uuid, 'Chácara Everest', 'chacara-everest', 'V1-D-493013'),
  (NULL::uuid, 'Cidade das Flores', 'cidade-das-flores', 'V1-D-545907'),
  (NULL::uuid, 'Cidade de Deus', 'cidade-de-deus', 'V1-D-556642'),
  (NULL::uuid, 'Cipava', 'cipava', 'V1-D-522056'),
  (NULL::uuid, 'City Bussocaba', 'city-bussocaba', 'V1-D-522014'),
  (NULL::uuid, 'Conceição', 'conceicao', 'V1-D-522061'),
  (NULL::uuid, 'Conjunto Hervy', 'conjunto-hervy', 'V1-D-493758'),
  (NULL::uuid, 'Continental', 'continental', 'V1-D-1560005'),
  (NULL::uuid, 'Helena Maria', 'helena-maria', 'V1-D-522083'),
  (NULL::uuid, 'I.A.P.I.', 'iapi', 'V1-D-522027'),
  (NULL::uuid, 'Industria Altino', 'industria-altino', 'V1-D-1557695'),
  (NULL::uuid, 'Industrial Altino', 'industrial-altino', 'V1-D-1557696'),
  (NULL::uuid, 'Industrial Anhangüera', 'industrial-anhanguera', 'V1-D-522138'),
  (NULL::uuid, 'Industrial Autonomistas', 'industrial-autonomistas', 'V1-D-1557697'),
  (NULL::uuid, 'Industrial Centro', 'industrial-centro', 'V1-D-1557699'),
  (NULL::uuid, 'Industrial Remédios', 'industrial-remedios', 'V1-D-545910'),
  (NULL::uuid, 'Jaguare', 'jaguare', 'V1-D-494767'),
  (NULL::uuid, 'Jaguaribe', 'jaguaribe', 'V1-D-522029'),
  (NULL::uuid, 'Jardim Agu', 'jardim-agu', 'V1-D-494829'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-492816'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-492506'),
  (NULL::uuid, 'Jardim Baronesa', 'jardim-baronesa', 'V1-D-492502'),
  (NULL::uuid, 'Jardim Belmont', 'jardim-belmont', 'V1-D-495122'),
  (NULL::uuid, 'Jardim Belmonte', 'jardim-belmonte', 'V1-D-491957'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-498886'),
  (NULL::uuid, 'Jardim Cirino', 'jardim-cirino', 'V1-D-553224'),
  (NULL::uuid, 'Jardim D''Abril', 'jardim-dabril', 'V1-D-522062'),
  (NULL::uuid, 'Jardim Dávila', 'jardim-davila', 'V1-D-492008'),
  (NULL::uuid, 'Jardim Elvira', 'jardim-elvira', 'V1-D-522071'),
  (NULL::uuid, 'Jardim Ester', 'jardim-ester', 'V1-D-498888'),
  (NULL::uuid, 'Jardim Filipini', 'jardim-filipini', 'V1-D-493695'),
  (NULL::uuid, 'Jardim Granada', 'jardim-granada', 'V1-D-492215'),
  (NULL::uuid, 'Jardim Guadalupe', 'jardim-guadalupe', 'V1-D-492631'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-492505'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-495433'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-490929'),
  (NULL::uuid, 'Jardim Joelma', 'jardim-joelma', 'V1-D-498885'),
  (NULL::uuid, 'Jardim Marieta', 'jardim-marieta', 'V1-D-492630'),
  (NULL::uuid, 'Jardim Marisa', 'jardim-marisa', 'V1-D-492214'),
  (NULL::uuid, 'Jardim Nogueira', 'jardim-nogueira', 'V1-D-553248'),
  (NULL::uuid, 'Jardim Nova America', 'jardim-nova-america', 'V1-D-494612'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-491761'),
  (NULL::uuid, 'Jardim Padroeira', 'jardim-padroeira', 'V1-D-493044'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-494611'),
  (NULL::uuid, 'Jardim Pedro Pinho', 'jardim-pedro-pinho', 'V1-D-492219'),
  (NULL::uuid, 'Jardim Platina', 'jardim-platina', 'V1-D-522129'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-493300'),
  (NULL::uuid, 'Jardim Primeiro de Maio (Chácara Fazendinha)', 'jardim-primeiro-de-maio-chacara-fazendinha', 'V1-D-536270'),
  (NULL::uuid, 'Jardim Roberto', 'jardim-roberto', 'V1-D-522133'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-492504'),
  (NULL::uuid, 'Jardim Sindona', 'jardim-sindona', 'V1-D-499472'),
  (NULL::uuid, 'Jardim Três Montanhas', 'jardim-tres-montanhas', 'V1-D-493043'),
  (NULL::uuid, 'Jardim Turíbio', 'jardim-turibio', 'V1-D-498884'),
  (NULL::uuid, 'Jardim Veloso', 'jardim-veloso', 'V1-D-492503'),
  (NULL::uuid, 'Jardim Vieira', 'jardim-vieira', 'V1-D-1557701'),
  (NULL::uuid, 'Jardim Wilson', 'jardim-wilson', 'V1-D-495315'),
  (NULL::uuid, 'Jardim da Gloria', 'jardim-da-gloria', 'V1-D-494650'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-522065'),
  (NULL::uuid, 'Metalúrgicos', 'metalurgicos', 'V1-D-522023'),
  (NULL::uuid, 'Munhoz Júnior', 'munhoz-junior', 'V1-D-522170'),
  (NULL::uuid, 'Mutinga', 'mutinga', 'V1-D-522171'),
  (NULL::uuid, 'Novo Osasco', 'novo-osasco', 'V1-D-522118'),
  (NULL::uuid, 'Olaria do Nino', 'olaria-do-nino', 'V1-D-493324'),
  (NULL::uuid, 'Padroeira', 'padroeira', 'V1-D-522123'),
  (NULL::uuid, 'Paiva Ramos', 'paiva-ramos', 'V1-D-1557694'),
  (NULL::uuid, 'Parque Bandeirante', 'parque-bandeirante', 'V1-D-492501'),
  (NULL::uuid, 'Parque Continental', 'parque-continental', 'V1-D-522173'),
  (NULL::uuid, 'Parque Industrial Mazzei', 'parque-industrial-mazzei', 'V1-D-490807'),
  (NULL::uuid, 'Parque Palmares', 'parque-palmares', 'V1-D-493089'),
  (NULL::uuid, 'Parque Santa Tereza', 'parque-santa-tereza', 'V1-D-494324'),
  (NULL::uuid, 'Parque dos Príncipes', 'parque-dos-principes', 'V1-D-498889'),
  (NULL::uuid, 'Pestana', 'pestana', 'V1-D-522233'),
  (NULL::uuid, 'Piratininga', 'piratininga', 'V1-D-522181'),
  (NULL::uuid, 'Portal D''Oeste', 'portal-doeste', 'V1-D-522182'),
  (NULL::uuid, 'Presidente Altino', 'presidente-altino', 'V1-D-522183'),
  (NULL::uuid, 'Quitaúna', 'quitauna', 'V1-D-522185'),
  (NULL::uuid, 'Raposo Tavares', 'raposo-tavares', 'V1-D-522019'),
  (NULL::uuid, 'Recanto das Rosas', 'recanto-das-rosas', 'V1-D-494828'),
  (NULL::uuid, 'Remédios', 'remedios', 'V1-D-522208'),
  (NULL::uuid, 'Rio Pequeno', 'rio-pequeno', 'V1-D-494325'),
  (NULL::uuid, 'Rochdale', 'rochdale', 'V1-D-522187'),
  (NULL::uuid, 'Santa Fé', 'santa-fe', 'V1-D-522179'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-522137'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-522141'),
  (NULL::uuid, 'Setor Militar', 'setor-militar', 'V1-D-1557698'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-545919'),
  (NULL::uuid, 'São Victor', 'sao-victor', 'V1-D-494323'),
  (NULL::uuid, 'Terra Nobre', 'terra-nobre', 'V1-D-494753'),
  (NULL::uuid, 'Três Montanhas', 'tres-montanhas', 'V1-D-522161'),
  (NULL::uuid, 'Umuarama', 'umuarama', 'V1-D-522188'),
  (NULL::uuid, 'Veloso', 'veloso', 'V1-D-522163'),
  (NULL::uuid, 'Vila Borali', 'vila-borali', 'V1-D-499135'),
  (NULL::uuid, 'Vila Campesina', 'vila-campesina', 'V1-D-522198'),
  (NULL::uuid, 'Vila Canaã', 'vila-canaa', 'V1-D-492507'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-499490'),
  (NULL::uuid, 'Vila Lauci', 'vila-lauci', 'V1-D-498887'),
  (NULL::uuid, 'Vila Menck', 'vila-menck', 'V1-D-1560024'),
  (NULL::uuid, 'Vila Menk', 'vila-menk', 'V1-D-522225'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-522226'),
  (NULL::uuid, 'Vila Osasco', 'vila-osasco', 'V1-D-522231'),
  (NULL::uuid, 'Vila Piauí', 'vila-piaui', 'V1-D-492063'),
  (NULL::uuid, 'Vila Prado', 'vila-prado', 'V1-D-494643'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-494649'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-492009'),
  (NULL::uuid, 'Vila Yara', 'vila-yara', 'V1-D-522259'),
  (NULL::uuid, 'Vila Yolanda', 'vila-yolanda', 'V1-D-522260'),
  (NULL::uuid, 'km 18', 'km-18', 'V1-D-522184')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Oscar Bressane/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Oscar Bressane', 'SP', 'oscar-bressane', 'V1-C-109433', 3534500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535874')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Osvaldo Cruz/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Osvaldo Cruz', 'SP', 'osvaldo-cruz', 'V1-C-109434', 3534609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530762')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ourinhos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ourinhos', 'SP', 'ourinhos', 'V1-C-109435', 3534708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'COHAB', 'cohab', 'V1-D-522269'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522261'),
  (NULL::uuid, 'Chumbeaba', 'chumbeaba', 'V1-D-535213'),
  (NULL::uuid, 'Chácaras Bom Retiro', 'chacaras-bom-retiro', 'V1-D-522264'),
  (NULL::uuid, 'Chácaras São Silvestre', 'chacaras-sao-silvestre', 'V1-D-522266'),
  (NULL::uuid, 'Conjunto Habitacional Helena Braz Vendramini', 'conjunto-habitacional-helena-braz-vendramini', 'V1-D-553522'),
  (NULL::uuid, 'Conjunto Habitacional Orlando Quagliato', 'conjunto-habitacional-orlando-quagliato', 'V1-D-522271'),
  (NULL::uuid, 'Conjunto Habitacional Ourinhos Caiuá', 'conjunto-habitacional-ourinhos-caiua', 'V1-D-522272'),
  (NULL::uuid, 'Conjunto Habitacional Ourinhos D-1 e D-2', 'conjunto-habitacional-ourinhos-d-1-e-d-2', 'V1-D-522273'),
  (NULL::uuid, 'Conjunto Residencial Cizira Sandano Migliari', 'conjunto-residencial-cizira-sandano-migliari', 'V1-D-522274'),
  (NULL::uuid, 'Conjunto Residencial Flamboyant', 'conjunto-residencial-flamboyant', 'V1-D-522275'),
  (NULL::uuid, 'Conjunto Residencial Itajubi', 'conjunto-residencial-itajubi', 'V1-D-522276'),
  (NULL::uuid, 'Conjunto Residencial Padre Eduardo Murante', 'conjunto-residencial-padre-eduardo-murante', 'V1-D-522277'),
  (NULL::uuid, 'Distrito Industrial Doutor Hélio Silva', 'distrito-industrial-doutor-helio-silva', 'V1-D-522279'),
  (NULL::uuid, 'Distrito Industrial Oriente Mori', 'distrito-industrial-oriente-mori', 'V1-D-522280'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-522281'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-522282'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-522283'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-522284'),
  (NULL::uuid, 'Jardim Beatriz', 'jardim-beatriz', 'V1-D-522286'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-522287'),
  (NULL::uuid, 'Jardim Brilhante', 'jardim-brilhante', 'V1-D-532248'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-522289'),
  (NULL::uuid, 'Jardim Colorado', 'jardim-colorado', 'V1-D-522290'),
  (NULL::uuid, 'Jardim Columbia', 'jardim-columbia', 'V1-D-522291'),
  (NULL::uuid, 'Jardim Cristal', 'jardim-cristal', 'V1-D-522292'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-522297'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-522298'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-522299'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-522300'),
  (NULL::uuid, 'Jardim Furlan', 'jardim-furlan', 'V1-D-522301'),
  (NULL::uuid, 'Jardim Guaporé', 'jardim-guapore', 'V1-D-522302'),
  (NULL::uuid, 'Jardim Ideal', 'jardim-ideal', 'V1-D-553013'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-522303'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-535201'),
  (NULL::uuid, 'Jardim Industrial', 'jardim-industrial', 'V1-D-522304'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-522305'),
  (NULL::uuid, 'Jardim Josefina', 'jardim-josefina', 'V1-D-522306'),
  (NULL::uuid, 'Jardim Manhatan', 'jardim-manhatan', 'V1-D-535202'),
  (NULL::uuid, 'Jardim Matilde', 'jardim-matilde', 'V1-D-522307'),
  (NULL::uuid, 'Jardim Nazareth', 'jardim-nazareth', 'V1-D-522308'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-535211'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-552821'),
  (NULL::uuid, 'Jardim Ouro Fino', 'jardim-ouro-fino', 'V1-D-539597'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-522310'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-522311'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-522312'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-537655'),
  (NULL::uuid, 'Jardim Quebec', 'jardim-quebec', 'V1-D-532250'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-522314'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-522315'),
  (NULL::uuid, 'Jardim Santa Felicidade', 'jardim-santa-felicidade', 'V1-D-522317'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-522316'),
  (NULL::uuid, 'Jardim Santa Fé IV', 'jardim-santa-fe-iv', 'V1-D-535948'),
  (NULL::uuid, 'Jardim Santos Dumont II', 'jardim-santos-dumont-ii', 'V1-D-522319'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-522320'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-522321'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-522322'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-522323'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-522324'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-522325'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-522326'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-532252'),
  (NULL::uuid, 'Jardim Vereda I', 'jardim-vereda-i', 'V1-D-553240'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-522327'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-522293'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-522294'),
  (NULL::uuid, 'Jardim do Sol II', 'jardim-do-sol-ii', 'V1-D-522295'),
  (NULL::uuid, 'Jardim dos Bandeirantes', 'jardim-dos-bandeirantes', 'V1-D-522296'),
  (NULL::uuid, 'Loteamento Angelina Marcante', 'loteamento-angelina-marcante', 'V1-D-522328'),
  (NULL::uuid, 'Loteamento Domingos Garcia', 'loteamento-domingos-garcia', 'V1-D-522330'),
  (NULL::uuid, 'Loteamento Jardim Esmeralda', 'loteamento-jardim-esmeralda', 'V1-D-552748'),
  (NULL::uuid, 'Loteamento Jardim Esplendor', 'loteamento-jardim-esplendor', 'V1-D-550813'),
  (NULL::uuid, 'Loteamento Maria Christoni', 'loteamento-maria-christoni', 'V1-D-522332'),
  (NULL::uuid, 'Loteamento Mitsui', 'loteamento-mitsui', 'V1-D-522333'),
  (NULL::uuid, 'Loteamento Residencial Recanto dos Pássaros', 'loteamento-residencial-recanto-dos-passaros', 'V1-D-553035'),
  (NULL::uuid, 'Loteamento Royal Park', 'loteamento-royal-park', 'V1-D-522334'),
  (NULL::uuid, 'Loteamento Santa Fé Gold Place', 'loteamento-santa-fe-gold-place', 'V1-D-554627'),
  (NULL::uuid, 'Loteamento São Bento', 'loteamento-sao-bento', 'V1-D-522335'),
  (NULL::uuid, 'Loteamento Waldomiro Amaral Mello', 'loteamento-waldomiro-amaral-mello', 'V1-D-522336'),
  (NULL::uuid, 'Loteamento Águas do Eloy', 'loteamento-aguas-do-eloy', 'V1-D-535204'),
  (NULL::uuid, 'Nova Ourinhos', 'nova-ourinhos', 'V1-D-522337'),
  (NULL::uuid, 'Núcleo Habitacional Asise Chequer Nicolau', 'nucleo-habitacional-asise-chequer-nicolau', 'V1-D-522338'),
  (NULL::uuid, 'Parque Minas Gerais', 'parque-minas-gerais', 'V1-D-522339'),
  (NULL::uuid, 'Parque Olavo Ferreira de Sá', 'parque-olavo-ferreira-de-sa', 'V1-D-535200'),
  (NULL::uuid, 'Parque Pacheco Chaves', 'parque-pacheco-chaves', 'V1-D-522340'),
  (NULL::uuid, 'Parque Valeriano Marcante', 'parque-valeriano-marcante', 'V1-D-522341'),
  (NULL::uuid, 'Residencial Parque Gabriela', 'residencial-parque-gabriela', 'V1-D-522342'),
  (NULL::uuid, 'Residencial Parque das Flores', 'residencial-parque-das-flores', 'V1-D-553239'),
  (NULL::uuid, 'Residencial Parque dos Diamantes', 'residencial-parque-dos-diamantes', 'V1-D-535203'),
  (NULL::uuid, 'Vila Adalgisa', 'vila-adalgisa', 'V1-D-522343'),
  (NULL::uuid, 'Vila Adélia', 'vila-adelia', 'V1-D-522344'),
  (NULL::uuid, 'Vila Boa Esperança', 'vila-boa-esperanca', 'V1-D-522345'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-522346'),
  (NULL::uuid, 'Vila Califórnia', 'vila-california', 'V1-D-522347'),
  (NULL::uuid, 'Vila Christoni', 'vila-christoni', 'V1-D-522348'),
  (NULL::uuid, 'Vila Emília', 'vila-emilia', 'V1-D-522349'),
  (NULL::uuid, 'Vila Kennedy', 'vila-kennedy', 'V1-D-522350'),
  (NULL::uuid, 'Vila Mano', 'vila-mano', 'V1-D-522351'),
  (NULL::uuid, 'Vila Margarida', 'vila-margarida', 'V1-D-522352'),
  (NULL::uuid, 'Vila Moraes', 'vila-moraes', 'V1-D-522353'),
  (NULL::uuid, 'Vila Musa', 'vila-musa', 'V1-D-522354'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-522355'),
  (NULL::uuid, 'Vila Nova Christoni', 'vila-nova-christoni', 'V1-D-522356'),
  (NULL::uuid, 'Vila Nova Sá', 'vila-nova-sa', 'V1-D-522357'),
  (NULL::uuid, 'Vila Odilon', 'vila-odilon', 'V1-D-522358'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-522359'),
  (NULL::uuid, 'Vila Perino', 'vila-perino', 'V1-D-522360'),
  (NULL::uuid, 'Vila Recreio', 'vila-recreio', 'V1-D-522361'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-522365'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-522366'),
  (NULL::uuid, 'Vila Santos Dumont', 'vila-santos-dumont', 'V1-D-522367'),
  (NULL::uuid, 'Vila Soares', 'vila-soares', 'V1-D-522373'),
  (NULL::uuid, 'Vila Sá', 'vila-sa', 'V1-D-522363'),
  (NULL::uuid, 'Vila Sândano', 'vila-sandano', 'V1-D-522364'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-522368'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-522370'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-522369'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-522371'),
  (NULL::uuid, 'Vila São Silvestre', 'vila-sao-silvestre', 'V1-D-522372'),
  (NULL::uuid, 'Vila Vilar', 'vila-vilar', 'V1-D-522374'),
  (NULL::uuid, 'Vila Village San Rafael', 'vila-village-san-rafael', 'V1-D-522375'),
  (NULL::uuid, 'Água da Veada', 'agua-da-veada', 'V1-D-522278'),
  (NULL::uuid, 'Água do Jacu', 'agua-do-jacu', 'V1-D-535212')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ouroeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ouroeste', 'SP', 'ouroeste', 'V1-C-109438', 3534757, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arabá', 'araba', 'V1-D-537728'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537870')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534757
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ouro Verde/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ouro Verde', 'SP', 'ouro-verde', 'V1-C-109437', 3534807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535846')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pacaembu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pacaembu', 'SP', 'pacaembu', 'V1-C-109439', 3534906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535621')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3534906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palestina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palestina', 'SP', 'palestina', 'V1-C-109441', 3535002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535753')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmares Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmares Paulista', 'SP', 'palmares-paulista', 'V1-C-109442', 3535101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537512')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmeira d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmeira d''Oeste', 'SP', 'palmeira-doeste', 'V1-C-109443', 3535200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535755'),
  (NULL::uuid, 'Dalas', 'dalas', 'V1-D-537800')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Palmital/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Palmital', 'SP', 'palmital', 'V1-C-109445', 3535309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535819')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Panorama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Panorama', 'SP', 'panorama', 'V1-C-109446', 3535408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535695')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paraguaçu Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paraguaçu Paulista', 'SP', 'paraguacu-paulista', 'V1-C-109447', 3535507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535821'),
  (NULL::uuid, 'Roseta', 'roseta', 'V1-D-545882'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-540311')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paraibuna/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paraibuna', 'SP', 'paraibuna', 'V1-C-109448', 3535606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535547'),
  (NULL::uuid, 'Rio Claro', 'rio-claro', 'V1-D-1559656'),
  (NULL::uuid, 'São Germano', 'sao-germano', 'V1-D-556204')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paraíso/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paraíso', 'SP', 'paraiso', 'V1-C-109449', 3535705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537513')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranapanema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranapanema', 'SP', 'paranapanema', 'V1-C-109452', 3535804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535617'),
  (NULL::uuid, 'Serrinha da Prata', 'serrinha-da-prata', 'V1-D-491345'),
  (NULL::uuid, 'Terras de Santa Cristina VI', 'terras-de-santa-cristina-vi', 'V1-D-491771')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paranapuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paranapuã', 'SP', 'paranapua', 'V1-C-109454', 3535903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535761')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3535903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Parapuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Parapuã', 'SP', 'parapua', 'V1-C-109455', 3536000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535847')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pardinho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pardinho', 'SP', 'pardinho', 'V1-C-109456', 3536109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535618'),
  (NULL::uuid, 'Ninho Verde II', 'ninho-verde-ii', 'V1-D-491238')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pariquera-Açu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pariquera-Açu', 'SP', 'pariquera-acu', 'V1-C-109457', 3536208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531716')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Parisi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Parisi', 'SP', 'parisi', 'V1-C-109458', 3536257, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537532')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536257
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Patrocínio Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Patrocínio Paulista', 'SP', 'patrocinio-paulista', 'V1-C-109462', 3536307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537533')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulicéia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulicéia', 'SP', 'pauliceia', 'V1-C-109463', 3536406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535848')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulínia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulínia', 'SP', 'paulinia', 'V1-C-109464', 3536505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto de Pinheiros', 'alto-de-pinheiros', 'V1-D-554998'),
  (NULL::uuid, 'Alvorada Parque', 'alvorada-parque', 'V1-D-495045'),
  (NULL::uuid, 'Balneário Tropical', 'balneario-tropical', 'V1-D-554994'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-554995'),
  (NULL::uuid, 'Belvedere do Lago', 'belvedere-do-lago', 'V1-D-554992'),
  (NULL::uuid, 'Betel', 'betel', 'V1-D-555007'),
  (NULL::uuid, 'Boa Esperança', 'boa-esperanca', 'V1-D-555006'),
  (NULL::uuid, 'Bonfim', 'bonfim', 'V1-D-555004'),
  (NULL::uuid, 'Cascata', 'cascata', 'V1-D-555003'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530732'),
  (NULL::uuid, 'Centro Comercial Aliança', 'centro-comercial-alianca', 'V1-D-492735'),
  (NULL::uuid, 'Condominio Athenas', 'condominio-athenas', 'V1-D-494708'),
  (NULL::uuid, 'Condominio Figueira Branca', 'condominio-figueira-branca', 'V1-D-494774'),
  (NULL::uuid, 'Condominio Greenville', 'condominio-greenville', 'V1-D-494773'),
  (NULL::uuid, 'Condominio Yucatan', 'condominio-yucatan', 'V1-D-494707'),
  (NULL::uuid, 'Condomínio Alto da Boa Vista', 'condominio-alto-da-boa-vista', 'V1-D-492734'),
  (NULL::uuid, 'Condomínio Aurora', 'condominio-aurora', 'V1-D-492675'),
  (NULL::uuid, 'Condomínio Campos do Conde', 'condominio-campos-do-conde', 'V1-D-498652'),
  (NULL::uuid, 'Condomínio Campos do Conde II', 'condominio-campos-do-conde-ii', 'V1-D-498651'),
  (NULL::uuid, 'Condomínio Chácara Porto do Sol', 'condominio-chacara-porto-do-sol', 'V1-D-490637'),
  (NULL::uuid, 'Condomínio Fontanário', 'condominio-fontanario', 'V1-D-498650'),
  (NULL::uuid, 'Condomínio La Dolce Vita', 'condominio-la-dolce-vita', 'V1-D-1558582'),
  (NULL::uuid, 'Condomínio Metropolitan Park', 'condominio-metropolitan-park', 'V1-D-498649'),
  (NULL::uuid, 'Condomínio Okinawa', 'condominio-okinawa', 'V1-D-498648'),
  (NULL::uuid, 'Condomínio Paineiras', 'condominio-paineiras', 'V1-D-498647'),
  (NULL::uuid, 'Condomínio Quinta D''oliva', 'condominio-quinta-doliva', 'V1-D-498646'),
  (NULL::uuid, 'Condomínio Raizes', 'condominio-raizes', 'V1-D-498645'),
  (NULL::uuid, 'Condomínio Reserva Real', 'condominio-reserva-real', 'V1-D-498644'),
  (NULL::uuid, 'Condomínio Residencial Alemac', 'condominio-residencial-alemac', 'V1-D-492733'),
  (NULL::uuid, 'Condomínio Terras do Cancioneiro', 'condominio-terras-do-cancioneiro', 'V1-D-495088'),
  (NULL::uuid, 'Condomínio Vila Franca', 'condominio-vila-franca', 'V1-D-492297'),
  (NULL::uuid, 'Condomínio Villa Bella', 'condominio-villa-bella', 'V1-D-492732'),
  (NULL::uuid, 'Cooperlotes', 'cooperlotes', 'V1-D-492676'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-492010'),
  (NULL::uuid, 'Dona Edith Campos Fávero', 'dona-edith-campos-favero', 'V1-D-554999'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-554982'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-498643'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-495120'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-554988'),
  (NULL::uuid, 'Jardim Fortaleza', 'jardim-fortaleza', 'V1-D-554971'),
  (NULL::uuid, 'Jardim Harmonia', 'jardim-harmonia', 'V1-D-554990'),
  (NULL::uuid, 'Jardim Itapoã', 'jardim-itapoa', 'V1-D-494760'),
  (NULL::uuid, 'Jardim Okinawa', 'jardim-okinawa', 'V1-D-1558587'),
  (NULL::uuid, 'Jardim Ouro Negro', 'jardim-ouro-negro', 'V1-D-490756'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-554997'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-493017'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-498642'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-554973'),
  (NULL::uuid, 'Jardim Ypê', 'jardim-ype', 'V1-D-554980'),
  (NULL::uuid, 'Jardim de Itapoan', 'jardim-de-itapoan', 'V1-D-554974'),
  (NULL::uuid, 'Jardim dos Calegaris', 'jardim-dos-calegaris', 'V1-D-554972'),
  (NULL::uuid, 'João Aranha', 'joao-aranha', 'V1-D-555002'),
  (NULL::uuid, 'Marieta Dian', 'marieta-dian', 'V1-D-493037'),
  (NULL::uuid, 'Morro Alto', 'morro-alto', 'V1-D-491330'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-554983'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-554981'),
  (NULL::uuid, 'Nova Paulínia', 'nova-paulinia', 'V1-D-554975'),
  (NULL::uuid, 'Nova Veneza', 'nova-veneza', 'V1-D-554993'),
  (NULL::uuid, 'Parque Bom Retiro', 'parque-bom-retiro', 'V1-D-554987'),
  (NULL::uuid, 'Parque Brasil 500', 'parque-brasil-500', 'V1-D-554986'),
  (NULL::uuid, 'Parque da Figueira', 'parque-da-figueira', 'V1-D-554985'),
  (NULL::uuid, 'Parque da Represa', 'parque-da-represa', 'V1-D-554991'),
  (NULL::uuid, 'Parque das Árvores', 'parque-das-arvores', 'V1-D-493984'),
  (NULL::uuid, 'Parque dos Servidores', 'parque-dos-servidores', 'V1-D-498641'),
  (NULL::uuid, 'Recanto Feliz', 'recanto-feliz', 'V1-D-494322'),
  (NULL::uuid, 'Recanto das Águas', 'recanto-das-aguas', 'V1-D-498640'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-555005'),
  (NULL::uuid, 'Residencial Cabreúva', 'residencial-cabreuva', 'V1-D-492298'),
  (NULL::uuid, 'Residencial Club Portinari', 'residencial-club-portinari', 'V1-D-1558590'),
  (NULL::uuid, 'Residencial Florença', 'residencial-florenca', 'V1-D-494610'),
  (NULL::uuid, 'Residencial Jardim dos Lírios', 'residencial-jardim-dos-lirios', 'V1-D-1558585'),
  (NULL::uuid, 'Residencial Jardins dos Manacás', 'residencial-jardins-dos-manacas', 'V1-D-498639'),
  (NULL::uuid, 'Residencial Montreal', 'residencial-montreal', 'V1-D-492731'),
  (NULL::uuid, 'Residencial Paineiras', 'residencial-paineiras', 'V1-D-498638'),
  (NULL::uuid, 'Residencial Royal Garden', 'residencial-royal-garden', 'V1-D-1558588'),
  (NULL::uuid, 'Residencial Terras da Estância', 'residencial-terras-da-estancia', 'V1-D-1558584'),
  (NULL::uuid, 'Residencial Terras da Fazenda', 'residencial-terras-da-fazenda', 'V1-D-1558586'),
  (NULL::uuid, 'Residencial Villa Bella', 'residencial-villa-bella', 'V1-D-1558583'),
  (NULL::uuid, 'Residencial Villa Lobos', 'residencial-villa-lobos', 'V1-D-498637'),
  (NULL::uuid, 'Saltinho', 'saltinho', 'V1-D-555001'),
  (NULL::uuid, 'Santa Cecília', 'santa-cecilia', 'V1-D-554976'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-554984'),
  (NULL::uuid, 'Santorini Residencial Club', 'santorini-residencial-club', 'V1-D-1558589'),
  (NULL::uuid, 'São Bento', 'sao-bento', 'V1-D-554989'),
  (NULL::uuid, 'São Domingos', 'sao-domingos', 'V1-D-555000'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-554996'),
  (NULL::uuid, 'Vila Bressani', 'vila-bressani', 'V1-D-553222'),
  (NULL::uuid, 'Vila José Paulino Nogueira', 'vila-jose-paulino-nogueira', 'V1-D-554978'),
  (NULL::uuid, 'Vila Monte Alegre', 'vila-monte-alegre', 'V1-D-554979'),
  (NULL::uuid, 'Vila Presidente Médici', 'vila-presidente-medici', 'V1-D-554977')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulistânia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulistânia', 'SP', 'paulistania', 'V1-C-109465', 3536570, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537867')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536570
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Paulo de Faria/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Paulo de Faria', 'SP', 'paulo-de-faria', 'V1-C-109466', 3536604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535756')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pederneiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pederneiras', 'SP', 'pederneiras', 'V1-C-109468', 3536703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535644'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-490585'),
  (NULL::uuid, 'Parque da Colina', 'parque-da-colina', 'V1-D-491105'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-491104')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedra Bela/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedra Bela', 'SP', 'pedra-bela', 'V1-C-109469', 3536802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535573')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedranópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedranópolis', 'SP', 'pedranopolis', 'V1-C-109471', 3536901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535763'),
  (NULL::uuid, 'Dulcelina', 'dulcelina', 'V1-D-537737')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3536901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedregulho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedregulho', 'SP', 'pedregulho', 'V1-C-109472', 3537008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499762'),
  (NULL::uuid, 'Usina Estreito', 'usina-estreito', 'V1-D-537540')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedreira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedreira', 'SP', 'pedreira', 'V1-C-109473', 3537107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Cascalho', 'cascalho', 'V1-D-490795'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535575'),
  (NULL::uuid, 'Jardim Náutico Represa', 'jardim-nautico-represa', 'V1-D-493804'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-494981'),
  (NULL::uuid, 'Jardim Santa Edwirges', 'jardim-santa-edwirges', 'V1-D-495195')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedrinhas Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedrinhas Paulista', 'SP', 'pedrinhas-paulista', 'V1-C-109474', 3537156, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537541')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537156
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pedro de Toledo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pedro de Toledo', 'SP', 'pedro-de-toledo', 'V1-C-109476', 3537206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531715'),
  (NULL::uuid, 'Jardim Caju', 'jardim-caju', 'V1-D-490711'),
  (NULL::uuid, 'Três Barras', 'tres-barras', 'V1-D-490919')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Penápolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Penápolis', 'SP', 'penapolis', 'V1-C-109477', 3537305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530751')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pereira Barreto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pereira Barreto', 'SP', 'pereira-barreto', 'V1-C-109478', 3537404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535759')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pereiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pereiras', 'SP', 'pereiras', 'V1-C-109479', 3537503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos Felix', 'bairro-dos-felix', 'V1-D-491616'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534158'),
  (NULL::uuid, 'Estação de Pereiras', 'estacao-de-pereiras', 'V1-D-555152'),
  (NULL::uuid, 'Jardim Nova Pereiras', 'jardim-nova-pereiras', 'V1-D-556201'),
  (NULL::uuid, 'Água Choca', 'agua-choca', 'V1-D-492899')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Peruíbe/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Peruíbe', 'SP', 'peruibe', 'V1-C-109480', 3537602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia da Juréia', 'aldeia-da-jureia', 'V1-D-498876'),
  (NULL::uuid, 'Bairro dos Prados', 'bairro-dos-prados', 'V1-D-498875'),
  (NULL::uuid, 'Balneario Pampas', 'balneario-pampas', 'V1-D-498868'),
  (NULL::uuid, 'Balneario Sambura', 'balneario-sambura', 'V1-D-498867'),
  (NULL::uuid, 'Balneário Arpoador', 'balneario-arpoador', 'V1-D-498873'),
  (NULL::uuid, 'Balneário Caraguava', 'balneario-caraguava', 'V1-D-498872'),
  (NULL::uuid, 'Balneário Casa Blanca', 'balneario-casa-blanca', 'V1-D-492309'),
  (NULL::uuid, 'Balneário Continental', 'balneario-continental', 'V1-D-498871'),
  (NULL::uuid, 'Balneário Convento Velho', 'balneario-convento-velho', 'V1-D-498849'),
  (NULL::uuid, 'Balneário Flórida', 'balneario-florida', 'V1-D-498870'),
  (NULL::uuid, 'Balneário Josedy', 'balneario-josedy', 'V1-D-498869'),
  (NULL::uuid, 'Balneário Novo Horizonte', 'balneario-novo-horizonte', 'V1-D-492654'),
  (NULL::uuid, 'Balneário Santa Anna', 'balneario-santa-anna', 'V1-D-498866'),
  (NULL::uuid, 'Balneário Stella Maris', 'balneario-stella-maris', 'V1-D-498865'),
  (NULL::uuid, 'Balneário São João Batista', 'balneario-sao-joao-batista', 'V1-D-498874'),
  (NULL::uuid, 'Balneário Três Marias', 'balneario-tres-marias', 'V1-D-498864'),
  (NULL::uuid, 'Bougainvillee', 'bougainvillee', 'V1-D-556607'),
  (NULL::uuid, 'Bougainvillee I', 'bougainvillee-i', 'V1-D-498863'),
  (NULL::uuid, 'Bougainvillee II', 'bougainvillee-ii', 'V1-D-498862'),
  (NULL::uuid, 'Bougainvillee III', 'bougainvillee-iii', 'V1-D-498861'),
  (NULL::uuid, 'Bougainvillee IV', 'bougainvillee-iv', 'V1-D-498860'),
  (NULL::uuid, 'Bougainvillee V', 'bougainvillee-v', 'V1-D-498859'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530740'),
  (NULL::uuid, 'Chácara Fazenda São João', 'chacara-fazenda-sao-joao', 'V1-D-498858'),
  (NULL::uuid, 'Chácara São Francisco', 'chacara-sao-francisco', 'V1-D-498856'),
  (NULL::uuid, 'Chácara Tamoio', 'chacara-tamoio', 'V1-D-498855'),
  (NULL::uuid, 'Chácaras Iporanga', 'chacaras-iporanga', 'V1-D-498857'),
  (NULL::uuid, 'Cidade Balneario Peruibe/scipel', 'cidade-balneario-peruibescipel', 'V1-D-498853'),
  (NULL::uuid, 'Cidade Nova Peruibe', 'cidade-nova-peruibe', 'V1-D-498854'),
  (NULL::uuid, 'Est. Balneario Belmira Novaes', 'est-balneario-belmira-novaes', 'V1-D-498850'),
  (NULL::uuid, 'Est. Balneario Maria Helena Novaes', 'est-balneario-maria-helena-novaes', 'V1-D-498852'),
  (NULL::uuid, 'Est. Balneário Garça Vermelha', 'est-balneario-garca-vermelha', 'V1-D-498848'),
  (NULL::uuid, 'Estancia São Marcos', 'estancia-sao-marcos', 'V1-D-498839'),
  (NULL::uuid, 'Estância Antônio Novaes', 'estancia-antonio-novaes', 'V1-D-498851'),
  (NULL::uuid, 'Estância Bambu', 'estancia-bambu', 'V1-D-498847'),
  (NULL::uuid, 'Estância Leão Novaes', 'estancia-leao-novaes', 'V1-D-498845'),
  (NULL::uuid, 'Estância Pérola Negra', 'estancia-perola-negra', 'V1-D-498844'),
  (NULL::uuid, 'Estância Santa Cruz', 'estancia-santa-cruz', 'V1-D-498843'),
  (NULL::uuid, 'Estância Santa Gabriela', 'estancia-santa-gabriela', 'V1-D-498842'),
  (NULL::uuid, 'Estância Santa Izabel', 'estancia-santa-izabel', 'V1-D-498841'),
  (NULL::uuid, 'Estância São José', 'estancia-sao-jose', 'V1-D-498840'),
  (NULL::uuid, 'Estância dos Eucaliptos', 'estancia-dos-eucaliptos', 'V1-D-498846'),
  (NULL::uuid, 'Jardim Amedeo', 'jardim-amedeo', 'V1-D-492653'),
  (NULL::uuid, 'Jardim Barra de Jangada', 'jardim-barra-de-jangada', 'V1-D-498838'),
  (NULL::uuid, 'Jardim Beira Mar', 'jardim-beira-mar', 'V1-D-498837'),
  (NULL::uuid, 'Jardim Belmar', 'jardim-belmar', 'V1-D-498836'),
  (NULL::uuid, 'Jardim Belmar I', 'jardim-belmar-i', 'V1-D-492670'),
  (NULL::uuid, 'Jardim Bom Retiro', 'jardim-bom-retiro', 'V1-D-494321'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-498835'),
  (NULL::uuid, 'Jardim Caraminguava', 'jardim-caraminguava', 'V1-D-498834'),
  (NULL::uuid, 'Jardim Casablanca', 'jardim-casablanca', 'V1-D-498833'),
  (NULL::uuid, 'Jardim Das Flores', 'jardim-das-flores', 'V1-D-498832'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-498831'),
  (NULL::uuid, 'Jardim Guarau', 'jardim-guarau', 'V1-D-498830'),
  (NULL::uuid, 'Jardim Icaraiba', 'jardim-icaraiba', 'V1-D-498829'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-498828'),
  (NULL::uuid, 'Jardim Itatins', 'jardim-itatins', 'V1-D-492652'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-498827'),
  (NULL::uuid, 'Jardim Mar e Sol', 'jardim-mar-e-sol', 'V1-D-498826'),
  (NULL::uuid, 'Jardim Márcia', 'jardim-marcia', 'V1-D-498825'),
  (NULL::uuid, 'Jardim Peruibe', 'jardim-peruibe', 'V1-D-498824'),
  (NULL::uuid, 'Jardim Prados', 'jardim-prados', 'V1-D-492651'),
  (NULL::uuid, 'Jardim Quiles', 'jardim-quiles', 'V1-D-498823'),
  (NULL::uuid, 'Jardim Ribamar', 'jardim-ribamar', 'V1-D-498822'),
  (NULL::uuid, 'Jardim San Francisco', 'jardim-san-francisco', 'V1-D-498821'),
  (NULL::uuid, 'Jardim Somar', 'jardim-somar', 'V1-D-498818'),
  (NULL::uuid, 'Jardim Star', 'jardim-star', 'V1-D-498817'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-498820'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-498819'),
  (NULL::uuid, 'Jardim Tres Marias', 'jardim-tres-marias', 'V1-D-498816'),
  (NULL::uuid, 'Jardim Valeriano', 'jardim-valeriano', 'V1-D-498815'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-498814'),
  (NULL::uuid, 'Loteamento Soares', 'loteamento-soares', 'V1-D-498813'),
  (NULL::uuid, 'Manacá dos Itatins', 'manaca-dos-itatins', 'V1-D-498812'),
  (NULL::uuid, 'Nova Vatrapuã', 'nova-vatrapua', 'V1-D-498811'),
  (NULL::uuid, 'Parque Balneario Oasis', 'parque-balneario-oasis', 'V1-D-498810'),
  (NULL::uuid, 'Parque D''Aville Residencial', 'parque-daville-residencial', 'V1-D-498809'),
  (NULL::uuid, 'Parque Turístico', 'parque-turistico', 'V1-D-498807'),
  (NULL::uuid, 'Parque do Trevo', 'parque-do-trevo', 'V1-D-498808'),
  (NULL::uuid, 'Portal da Juréia', 'portal-da-jureia', 'V1-D-498806'),
  (NULL::uuid, 'Prainha do Guaraú', 'prainha-do-guarau', 'V1-D-498805'),
  (NULL::uuid, 'Recreio Santista', 'recreio-santista', 'V1-D-498804'),
  (NULL::uuid, 'Residencial Bosque Três Marias', 'residencial-bosque-tres-marias', 'V1-D-492650'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-498803'),
  (NULL::uuid, 'São João Batista II', 'sao-joao-batista-ii', 'V1-D-492978'),
  (NULL::uuid, 'Vatrapua', 'vatrapua', 'V1-D-492649'),
  (NULL::uuid, 'Vila Erminda', 'vila-erminda', 'V1-D-498802'),
  (NULL::uuid, 'Vila Isolina', 'vila-isolina', 'V1-D-498801'),
  (NULL::uuid, 'Vila Peruíbe', 'vila-peruibe', 'V1-D-498800'),
  (NULL::uuid, 'Vila Romar', 'vila-romar', 'V1-D-498799')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piacatu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piacatu', 'SP', 'piacatu', 'V1-C-109481', 3537701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535849')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piedade/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piedade', 'SP', 'piedade', 'V1-C-109483', 3537800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos Fidêncios', 'bairro-dos-fidencios', 'V1-D-494673'),
  (NULL::uuid, 'Barreiro', 'barreiro', 'V1-D-492989'),
  (NULL::uuid, 'Caetezal de Baixo', 'caetezal-de-baixo', 'V1-D-494432'),
  (NULL::uuid, 'Cafaro', 'cafaro', 'V1-D-491717'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535705'),
  (NULL::uuid, 'Ciriaco', 'ciriaco', 'V1-D-493972'),
  (NULL::uuid, 'Do Funil', 'do-funil', 'V1-D-493542'),
  (NULL::uuid, 'Do Poco', 'do-poco', 'V1-D-494467'),
  (NULL::uuid, 'Dos Buenos', 'dos-buenos', 'V1-D-491315'),
  (NULL::uuid, 'Dos Vieirinhas', 'dos-vieirinhas', 'V1-D-498883'),
  (NULL::uuid, 'Douradinho', 'douradinho', 'V1-D-491935'),
  (NULL::uuid, 'Garcias', 'garcias', 'V1-D-491610'),
  (NULL::uuid, 'Jardim Represa', 'jardim-represa', 'V1-D-493955'),
  (NULL::uuid, 'Jurupara', 'jurupara', 'V1-D-493970'),
  (NULL::uuid, 'Leites', 'leites', 'V1-D-492584'),
  (NULL::uuid, 'Miguel Russo', 'miguel-russo', 'V1-D-493969'),
  (NULL::uuid, 'Nova Olinda', 'nova-olinda', 'V1-D-494648'),
  (NULL::uuid, 'Ortiz', 'ortiz', 'V1-D-493289'),
  (NULL::uuid, 'Paulas e Mendes', 'paulas-e-mendes', 'V1-D-491934'),
  (NULL::uuid, 'Piraporinha', 'piraporinha', 'V1-D-493062'),
  (NULL::uuid, 'Piraporão', 'piraporao', 'V1-D-491887'),
  (NULL::uuid, 'Piratuba', 'piratuba', 'V1-D-492900'),
  (NULL::uuid, 'Rosário', 'rosario', 'V1-D-492901'),
  (NULL::uuid, 'Sarapui Cima', 'sarapui-cima', 'V1-D-491895'),
  (NULL::uuid, 'Vila Élvio', 'vila-elvio', 'V1-D-493971'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-556258')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pilar do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pilar do Sul', 'SP', 'pilar-do-sul', 'V1-C-109484', 3537909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alegre', 'alegre', 'V1-D-493288'),
  (NULL::uuid, 'Campo Grande', 'campo-grande', 'V1-D-535707'),
  (NULL::uuid, 'Cananéia', 'cananeia', 'V1-D-492036'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496362'),
  (NULL::uuid, 'Chácara Reunidas', 'chacara-reunidas', 'V1-D-495293'),
  (NULL::uuid, 'Jardim Colina', 'jardim-colina', 'V1-D-556075'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-492363'),
  (NULL::uuid, 'Lavrinha', 'lavrinha', 'V1-D-491716'),
  (NULL::uuid, 'Pinhal', 'pinhal', 'V1-D-493967'),
  (NULL::uuid, 'Pinhal de Cima', 'pinhal-de-cima', 'V1-D-492540'),
  (NULL::uuid, 'Pombal', 'pombal', 'V1-D-491004'),
  (NULL::uuid, 'Vieiras', 'vieiras', 'V1-D-494609'),
  (NULL::uuid, 'Água Doce', 'agua-doce', 'V1-D-493968')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3537909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pindamonhangaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pindamonhangaba', 'SP', 'pindamonhangaba', 'V1-C-109485', 3538006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto do Cardoso', 'alto-do-cardoso', 'V1-D-522378'),
  (NULL::uuid, 'Alto do Piracuama', 'alto-do-piracuama', 'V1-D-550337'),
  (NULL::uuid, 'Alto do Tabaú', 'alto-do-tabau', 'V1-D-495432'),
  (NULL::uuid, 'Altos do Ribeirão', 'altos-do-ribeirao', 'V1-D-553835'),
  (NULL::uuid, 'Azeredo', 'azeredo', 'V1-D-537919'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-522379'),
  (NULL::uuid, 'Beta', 'beta', 'V1-D-493790'),
  (NULL::uuid, 'Bom Sucesso', 'bom-sucesso', 'V1-D-550342'),
  (NULL::uuid, 'Borba', 'borba', 'V1-D-552054'),
  (NULL::uuid, 'Bosque da Princesa', 'bosque-da-princesa', 'V1-D-522380'),
  (NULL::uuid, 'Bosque do Imperador', 'bosque-do-imperador', 'V1-D-556987'),
  (NULL::uuid, 'Campinas', 'campinas', 'V1-D-522381'),
  (NULL::uuid, 'Campo Alegre', 'campo-alegre', 'V1-D-495431'),
  (NULL::uuid, 'Castolira', 'castolira', 'V1-D-537547'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522383'),
  (NULL::uuid, 'Chácara da Galega', 'chacara-da-galega', 'V1-D-522384'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-556992'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-522386'),
  (NULL::uuid, 'Condomínio Colonial Village', 'condominio-colonial-village', 'V1-D-499134'),
  (NULL::uuid, 'Condomínio Colonial Village II', 'condominio-colonial-village-ii', 'V1-D-556986'),
  (NULL::uuid, 'Condomínio Real Ville', 'condominio-real-ville', 'V1-D-499133'),
  (NULL::uuid, 'Condomínio Recanto do Sol', 'condominio-recanto-do-sol', 'V1-D-494157'),
  (NULL::uuid, 'Condomínio Reserva Bonsucesso', 'condominio-reserva-bonsucesso', 'V1-D-556988'),
  (NULL::uuid, 'Condomínio Residencial e Comercial Moema Ville', 'condominio-residencial-e-comercial-moema-ville', 'V1-D-556612'),
  (NULL::uuid, 'Condomínio Village Paineiras', 'condominio-village-paineiras', 'V1-D-498997'),
  (NULL::uuid, 'Condomínio Village do Sol', 'condominio-village-do-sol', 'V1-D-499132'),
  (NULL::uuid, 'Conjunto Habitacional Terra dos Ipês I (Norte)', 'conjunto-habitacional-terra-dos-ipes-i-norte', 'V1-D-522388'),
  (NULL::uuid, 'Conjunto Habitacional Terra dos Ipês I (Sul)', 'conjunto-habitacional-terra-dos-ipes-i-sul', 'V1-D-522389'),
  (NULL::uuid, 'Conjunto Habitacional Terra dos Ipês II (Fase I)', 'conjunto-habitacional-terra-dos-ipes-ii-fase-i', 'V1-D-522390'),
  (NULL::uuid, 'Conjunto Habitacional Terra dos Ipês II (Fase II)', 'conjunto-habitacional-terra-dos-ipes-ii-fase-ii', 'V1-D-522391'),
  (NULL::uuid, 'Conjunto Habitacional Terra dos Ipês W', 'conjunto-habitacional-terra-dos-ipes-w', 'V1-D-522392'),
  (NULL::uuid, 'Conjunto Residencial Araretama', 'conjunto-residencial-araretama', 'V1-D-522393'),
  (NULL::uuid, 'Crispim', 'crispim', 'V1-D-522395'),
  (NULL::uuid, 'Cruz Pequena', 'cruz-pequena', 'V1-D-552131'),
  (NULL::uuid, 'Cícero Prado', 'cicero-prado', 'V1-D-537921'),
  (NULL::uuid, 'Delta', 'delta', 'V1-D-495430'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-537548'),
  (NULL::uuid, 'Feital', 'feital', 'V1-D-522397'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-553557'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-522405'),
  (NULL::uuid, 'Jardim Carangola', 'jardim-carangola', 'V1-D-494720'),
  (NULL::uuid, 'Jardim Carlota', 'jardim-carlota', 'V1-D-522409'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-522410'),
  (NULL::uuid, 'Jardim Eloyna', 'jardim-eloyna', 'V1-D-522413'),
  (NULL::uuid, 'Jardim Maria Emília', 'jardim-maria-emilia', 'V1-D-495429'),
  (NULL::uuid, 'Jardim Mariana', 'jardim-mariana', 'V1-D-499220'),
  (NULL::uuid, 'Jardim Padre Rodolfo', 'jardim-padre-rodolfo', 'V1-D-522420'),
  (NULL::uuid, 'Jardim Princesa', 'jardim-princesa', 'V1-D-522423'),
  (NULL::uuid, 'Jardim Recanto Verde', 'jardim-recanto-verde', 'V1-D-522424'),
  (NULL::uuid, 'Jardim Regina (Moreira César)', 'jardim-regina-moreira-cesar', 'V1-D-537923'),
  (NULL::uuid, 'Jardim Residencial Doutor Lessa', 'jardim-residencial-doutor-lessa', 'V1-D-522427'),
  (NULL::uuid, 'Jardim Rosely', 'jardim-rosely', 'V1-D-522428'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-522429'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-522430'),
  (NULL::uuid, 'Jardim Yassuda', 'jardim-yassuda', 'V1-D-494719'),
  (NULL::uuid, 'Laerte Assunção', 'laerte-assuncao', 'V1-D-537918'),
  (NULL::uuid, 'Loteamento Eduardo da Silva Neto', 'loteamento-eduardo-da-silva-neto', 'V1-D-549385'),
  (NULL::uuid, 'Loteamento João Tamborindeguy Fernandes', 'loteamento-joao-tamborindeguy-fernandes', 'V1-D-522438'),
  (NULL::uuid, 'Loteamento Residencial Andrade', 'loteamento-residencial-andrade', 'V1-D-522441'),
  (NULL::uuid, 'Loteamento Residencial Reserva dos Lagos', 'loteamento-residencial-reserva-dos-lagos', 'V1-D-556611'),
  (NULL::uuid, 'Loteamento Residencial e Comercial Araguaia', 'loteamento-residencial-e-comercial-araguaia', 'V1-D-555805'),
  (NULL::uuid, 'Loteamento Residencial e Comercial Vila São Paulo', 'loteamento-residencial-e-comercial-vila-sao-paulo', 'V1-D-551628'),
  (NULL::uuid, 'Mandú', 'mandu', 'V1-D-554875'),
  (NULL::uuid, 'Mantiqueira', 'mantiqueira', 'V1-D-537922'),
  (NULL::uuid, 'Maria Áurea', 'maria-aurea', 'V1-D-522443'),
  (NULL::uuid, 'Marieta Azeredo', 'marieta-azeredo', 'V1-D-537920'),
  (NULL::uuid, 'Mombaça', 'mombaca', 'V1-D-552994'),
  (NULL::uuid, 'Moreira César', 'moreira-cesar', 'V1-D-522445'),
  (NULL::uuid, 'Nossa Senhora do Perpétuo Socorro', 'nossa-senhora-do-perpetuo-socorro', 'V1-D-522447'),
  (NULL::uuid, 'Parque Ipe', 'parque-ipe', 'V1-D-495428'),
  (NULL::uuid, 'Parque Lago Azul', 'parque-lago-azul', 'V1-D-522450'),
  (NULL::uuid, 'Parque São Domingos', 'parque-sao-domingos', 'V1-D-522452'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-522449'),
  (NULL::uuid, 'Pinhão do Borba', 'pinhao-do-borba', 'V1-D-555804'),
  (NULL::uuid, 'Real Ville', 'real-ville', 'V1-D-556989'),
  (NULL::uuid, 'Real Ville II', 'real-ville-ii', 'V1-D-556990'),
  (NULL::uuid, 'Residencial Arco-Íris', 'residencial-arco-iris', 'V1-D-534098'),
  (NULL::uuid, 'Residencial Campo Belo', 'residencial-campo-belo', 'V1-D-552189'),
  (NULL::uuid, 'Residencial Campos Maia', 'residencial-campos-maia', 'V1-D-522457'),
  (NULL::uuid, 'Residencial Comercial Cidade Vista Alegre', 'residencial-comercial-cidade-vista-alegre', 'V1-D-522458'),
  (NULL::uuid, 'Residencial Jardim Aurora', 'residencial-jardim-aurora', 'V1-D-552006'),
  (NULL::uuid, 'Residencial Liberdade (Moreira César)', 'residencial-liberdade-moreira-cesar', 'V1-D-552008'),
  (NULL::uuid, 'Residencial Maricá', 'residencial-marica', 'V1-D-522462'),
  (NULL::uuid, 'Residencial Mombaça', 'residencial-mombaca', 'V1-D-522463'),
  (NULL::uuid, 'Residencial Nova Esperança', 'residencial-nova-esperanca', 'V1-D-546675'),
  (NULL::uuid, 'Residencial Ouro Verde', 'residencial-ouro-verde', 'V1-D-522464'),
  (NULL::uuid, 'Residencial Parque das Palmeiras', 'residencial-parque-das-palmeiras', 'V1-D-556635'),
  (NULL::uuid, 'Residencial Pasin', 'residencial-pasin', 'V1-D-522465'),
  (NULL::uuid, 'Residencial Primavera', 'residencial-primavera', 'V1-D-522466'),
  (NULL::uuid, 'Residencial Vale das Acácias', 'residencial-vale-das-acacias', 'V1-D-522470'),
  (NULL::uuid, 'Residencial Village Campos Elísios', 'residencial-village-campos-elisios', 'V1-D-556991'),
  (NULL::uuid, 'Residencial e Comercial Cidade Jardim', 'residencial-e-comercial-cidade-jardim', 'V1-D-522460'),
  (NULL::uuid, 'Residencial e Comercial Cidade Morumbi', 'residencial-e-comercial-cidade-morumbi', 'V1-D-522461'),
  (NULL::uuid, 'Residencial e Comercial Portal dos Eucaliptos', 'residencial-e-comercial-portal-dos-eucaliptos', 'V1-D-553043'),
  (NULL::uuid, 'Residencial e Comercial Vila Verde', 'residencial-e-comercial-vila-verde', 'V1-D-522459'),
  (NULL::uuid, 'Ribeirão Grande', 'ribeirao-grande', 'V1-D-522472'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-522473'),
  (NULL::uuid, 'Shangrilá', 'shangrila', 'V1-D-494270'),
  (NULL::uuid, 'Socorro', 'socorro', 'V1-D-552132'),
  (NULL::uuid, 'São Benedito', 'sao-benedito', 'V1-D-522474'),
  (NULL::uuid, 'Triângulo', 'triangulo', 'V1-D-522481'),
  (NULL::uuid, 'Una', 'una', 'V1-D-494820'),
  (NULL::uuid, 'Vila Bourghese', 'vila-bourghese', 'V1-D-499219'),
  (NULL::uuid, 'Vila Nair', 'vila-nair', 'V1-D-494269'),
  (NULL::uuid, 'Vila Nehemia', 'vila-nehemia', 'V1-D-554695'),
  (NULL::uuid, 'Vila Nossa Senhora Auxiliadora', 'vila-nossa-senhora-auxiliadora', 'V1-D-555685'),
  (NULL::uuid, 'Vila Prado', 'vila-prado', 'V1-D-495427'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-522488'),
  (NULL::uuid, 'Vila Suiça', 'vila-suica', 'V1-D-537538'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-522491'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-522492'),
  (NULL::uuid, 'Villa Paineiras', 'villa-paineiras', 'V1-D-556993'),
  (NULL::uuid, 'Vitória Vale II', 'vitoria-vale-ii', 'V1-D-549672'),
  (NULL::uuid, 'Vitória Vale III', 'vitoria-vale-iii', 'V1-D-553036'),
  (NULL::uuid, 'Água Preta', 'agua-preta', 'V1-D-552130')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pindorama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pindorama', 'SP', 'pindorama', 'V1-C-109486', 3538105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537542')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pinhalzinho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pinhalzinho', 'SP', 'pinhalzinho', 'V1-C-109487', 3538204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro da Fazenda', 'bairro-da-fazenda', 'V1-D-495331'),
  (NULL::uuid, 'Cachoeirinha', 'cachoeirinha', 'V1-D-1557486'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535578'),
  (NULL::uuid, 'Rosa Mendes', 'rosa-mendes', 'V1-D-491529')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piquerobi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piquerobi', 'SP', 'piquerobi', 'V1-C-109490', 3538303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535875')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piquete/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piquete', 'SP', 'piquete', 'V1-C-109491', 3538501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535545')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piracaia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piracaia', 'SP', 'piracaia', 'V1-C-109492', 3538600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Batatuba', 'batatuba', 'V1-D-537827'),
  (NULL::uuid, 'Cachoeira Abaixo', 'cachoeira-abaixo', 'V1-D-493812'),
  (NULL::uuid, 'Canedos', 'canedos', 'V1-D-491340'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535580'),
  (NULL::uuid, 'Condomínio Novo Horizonte', 'condominio-novo-horizonte', 'V1-D-491261'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-491260'),
  (NULL::uuid, 'Jardim Santos Reis', 'jardim-santos-reis', 'V1-D-491242'),
  (NULL::uuid, 'Represa', 'represa', 'V1-D-495330'),
  (NULL::uuid, 'Sete Pontes', 'sete-pontes', 'V1-D-490935'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492046')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piracicaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piracicaba', 'SP', 'piracicaba', 'V1-C-109493', 3538709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alemães', 'alemaes', 'V1-D-522498'),
  (NULL::uuid, 'Alphaville Piracicaba', 'alphaville-piracicaba', 'V1-D-556558'),
  (NULL::uuid, 'Alto', 'alto', 'V1-D-522499'),
  (NULL::uuid, 'Alto Das Astúrias', 'alto-das-asturias', 'V1-D-495426'),
  (NULL::uuid, 'Alto da Pompéia', 'alto-da-pompeia', 'V1-D-543539'),
  (NULL::uuid, 'Anhumas', 'anhumas', 'V1-D-548707'),
  (NULL::uuid, 'Ary Coelho', 'ary-coelho', 'V1-D-490624'),
  (NULL::uuid, 'Batistada', 'batistada', 'V1-D-493336'),
  (NULL::uuid, 'Bongue', 'bongue', 'V1-D-522501'),
  (NULL::uuid, 'Bosque dos Lenheiros', 'bosque-dos-lenheiros', 'V1-D-543365'),
  (NULL::uuid, 'Bosque Água Branca', 'bosque-agua-branca', 'V1-D-493357'),
  (NULL::uuid, 'CECAP', 'cecap', 'V1-D-551221'),
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-522502'),
  (NULL::uuid, 'Castelinho', 'castelinho', 'V1-D-544247'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522504'),
  (NULL::uuid, 'Centro (Tupi)', 'centro-tupi', 'V1-D-551638'),
  (NULL::uuid, 'Centro (Ártemis)', 'centro-artemis', 'V1-D-550521'),
  (NULL::uuid, 'Chicó', 'chico', 'V1-D-543553'),
  (NULL::uuid, 'Chácara Esperia', 'chacara-esperia', 'V1-D-522505'),
  (NULL::uuid, 'Chácara Nazaré', 'chacara-nazare', 'V1-D-522506'),
  (NULL::uuid, 'Chácara São Jorge', 'chacara-sao-jorge', 'V1-D-552719'),
  (NULL::uuid, 'Chácaras Água Branca', 'chacaras-agua-branca', 'V1-D-543552'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-498922'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-554229'),
  (NULL::uuid, 'Clube de Campo', 'clube-de-campo', 'V1-D-1559507'),
  (NULL::uuid, 'Colinas do Piracicaba (Ártemis)', 'colinas-do-piracicaba-artemis', 'V1-D-550523'),
  (NULL::uuid, 'Conceição', 'conceicao', 'V1-D-552384'),
  (NULL::uuid, 'Conjunto Habitacional Água Branca', 'conjunto-habitacional-agua-branca', 'V1-D-537992'),
  (NULL::uuid, 'Conjunto Residencial Mário Dedini', 'conjunto-residencial-mario-dedini', 'V1-D-538022'),
  (NULL::uuid, 'Convívio Bonevie', 'convivio-bonevie', 'V1-D-522508'),
  (NULL::uuid, 'Convívio Green Village', 'convivio-green-village', 'V1-D-534191'),
  (NULL::uuid, 'Cruz Caiada', 'cruz-caiada', 'V1-D-493131'),
  (NULL::uuid, 'Dois Córregos', 'dois-corregos', 'V1-D-522512'),
  (NULL::uuid, 'Estância Lago Azul (Ártemis)', 'estancia-lago-azul-artemis', 'V1-D-550522'),
  (NULL::uuid, 'Garças', 'garcas', 'V1-D-522515'),
  (NULL::uuid, 'Gleba Califórnia', 'gleba-california', 'V1-D-522517'),
  (NULL::uuid, 'Glebas Natalinas', 'glebas-natalinas', 'V1-D-522519'),
  (NULL::uuid, 'Grande Parque Residencial', 'grande-parque-residencial', 'V1-D-522521'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-522522'),
  (NULL::uuid, 'IAA', 'iaa', 'V1-D-522523'),
  (NULL::uuid, 'Irmãos Camolesi', 'irmaos-camolesi', 'V1-D-543554'),
  (NULL::uuid, 'Itaperu', 'itaperu', 'V1-D-498925'),
  (NULL::uuid, 'Jaraguá', 'jaragua', 'V1-D-522525'),
  (NULL::uuid, 'Jardim Abaeté', 'jardim-abaete', 'V1-D-522526'),
  (NULL::uuid, 'Jardim Algodoal', 'jardim-algodoal', 'V1-D-522527'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-522528'),
  (NULL::uuid, 'Jardim Aman', 'jardim-aman', 'V1-D-543551'),
  (NULL::uuid, 'Jardim Astúrias I', 'jardim-asturias-i', 'V1-D-543544'),
  (NULL::uuid, 'Jardim Astúrias II', 'jardim-asturias-ii', 'V1-D-543545'),
  (NULL::uuid, 'Jardim Astúrias III', 'jardim-asturias-iii', 'V1-D-543546'),
  (NULL::uuid, 'Jardim Bartira (Tupi)', 'jardim-bartira-tupi', 'V1-D-551640'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-522529'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-522530'),
  (NULL::uuid, 'Jardim Borghesi', 'jardim-borghesi', 'V1-D-543549'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-522532'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-522533'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-550113'),
  (NULL::uuid, 'Jardim Camargo', 'jardim-camargo', 'V1-D-522534'),
  (NULL::uuid, 'Jardim Castor', 'jardim-castor', 'V1-D-522535'),
  (NULL::uuid, 'Jardim Caxambu', 'jardim-caxambu', 'V1-D-522536'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-522538'),
  (NULL::uuid, 'Jardim Costa Rica', 'jardim-costa-rica', 'V1-D-522539'),
  (NULL::uuid, 'Jardim Diamante', 'jardim-diamante', 'V1-D-522541'),
  (NULL::uuid, 'Jardim Dona Luisa', 'jardim-dona-luisa', 'V1-D-522542'),
  (NULL::uuid, 'Jardim Elite', 'jardim-elite', 'V1-D-522544'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-522545'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-522546'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-522548'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-522549'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-522550'),
  (NULL::uuid, 'Jardim Ibirapuera', 'jardim-ibirapuera', 'V1-D-522552'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-522553'),
  (NULL::uuid, 'Jardim Irapuã', 'jardim-irapua', 'V1-D-522555'),
  (NULL::uuid, 'Jardim Itaiçaba (Ártemis)', 'jardim-itaicaba-artemis', 'V1-D-550524'),
  (NULL::uuid, 'Jardim Itamaracá', 'jardim-itamaraca', 'V1-D-522556'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-522557'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-522558'),
  (NULL::uuid, 'Jardim Maria', 'jardim-maria', 'V1-D-553633'),
  (NULL::uuid, 'Jardim Maria Claudia', 'jardim-maria-claudia', 'V1-D-522559'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-522560'),
  (NULL::uuid, 'Jardim Matilde II', 'jardim-matilde-ii', 'V1-D-543368'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-543558'),
  (NULL::uuid, 'Jardim Monumento', 'jardim-monumento', 'V1-D-522564'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-522565'),
  (NULL::uuid, 'Jardim Noiva da Colina', 'jardim-noiva-da-colina', 'V1-D-522566'),
  (NULL::uuid, 'Jardim Nova Iguaçu', 'jardim-nova-iguacu', 'V1-D-522567'),
  (NULL::uuid, 'Jardim Nova República', 'jardim-nova-republica', 'V1-D-522568'),
  (NULL::uuid, 'Jardim Nova Suíça', 'jardim-nova-suica', 'V1-D-522569'),
  (NULL::uuid, 'Jardim Oriente', 'jardim-oriente', 'V1-D-537995'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-522571'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-546509'),
  (NULL::uuid, 'Jardim Parque Jupiá', 'jardim-parque-jupia', 'V1-D-522572'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-555663'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-522573'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-522574'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-522575'),
  (NULL::uuid, 'Jardim Residencial Itabera', 'jardim-residencial-itabera', 'V1-D-522576'),
  (NULL::uuid, 'Jardim Residencial Javary I', 'jardim-residencial-javary-i', 'V1-D-522577'),
  (NULL::uuid, 'Jardim Residencial Javary II', 'jardim-residencial-javary-ii', 'V1-D-538017'),
  (NULL::uuid, 'Jardim Residencial Javary III', 'jardim-residencial-javary-iii', 'V1-D-550229'),
  (NULL::uuid, 'Jardim Santa Ignês I', 'jardim-santa-ignes-i', 'V1-D-543540'),
  (NULL::uuid, 'Jardim Santa Ignês II', 'jardim-santa-ignes-ii', 'V1-D-543541'),
  (NULL::uuid, 'Jardim Santa Isabel', 'jardim-santa-isabel', 'V1-D-522578'),
  (NULL::uuid, 'Jardim Santa Silvia', 'jardim-santa-silvia', 'V1-D-522579'),
  (NULL::uuid, 'Jardim Sol Nascente', 'jardim-sol-nascente', 'V1-D-535904'),
  (NULL::uuid, 'Jardim Sonia', 'jardim-sonia', 'V1-D-522584'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-522580'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-522581'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-522582'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-522583'),
  (NULL::uuid, 'Jardim Taiguara', 'jardim-taiguara', 'V1-D-522585'),
  (NULL::uuid, 'Jardim Taiguara I', 'jardim-taiguara-i', 'V1-D-538019'),
  (NULL::uuid, 'Jardim Taruman', 'jardim-taruman', 'V1-D-522586'),
  (NULL::uuid, 'Jardim Tatuapé', 'jardim-tatuape', 'V1-D-522587'),
  (NULL::uuid, 'Jardim Tomazella', 'jardim-tomazella', 'V1-D-495425'),
  (NULL::uuid, 'Jardim Três Marias', 'jardim-tres-marias', 'V1-D-495424'),
  (NULL::uuid, 'Jardim dos Antúrios', 'jardim-dos-anturios', 'V1-D-522543'),
  (NULL::uuid, 'Jardim Água Viva', 'jardim-agua-viva', 'V1-D-543556'),
  (NULL::uuid, 'Jiboia', 'jiboia', 'V1-D-490609'),
  (NULL::uuid, 'Loteamento Chácaras Nazareth II', 'loteamento-chacaras-nazareth-ii', 'V1-D-543559'),
  (NULL::uuid, 'Loteamento Distrito Industrial Uninorte', 'loteamento-distrito-industrial-uninorte', 'V1-D-549272'),
  (NULL::uuid, 'Loteamento Humberto Venturini', 'loteamento-humberto-venturini', 'V1-D-552773'),
  (NULL::uuid, 'Loteamento Ipanema', 'loteamento-ipanema', 'V1-D-522595'),
  (NULL::uuid, 'Loteamento Jardim Santa Maria', 'loteamento-jardim-santa-maria', 'V1-D-554937'),
  (NULL::uuid, 'Loteamento Kobayat Líbano', 'loteamento-kobayat-libano', 'V1-D-522594'),
  (NULL::uuid, 'Loteamento Residencial Reserva do Engenho', 'loteamento-residencial-reserva-do-engenho', 'V1-D-555156'),
  (NULL::uuid, 'Loteamento Santa Rosa', 'loteamento-santa-rosa', 'V1-D-522597'),
  (NULL::uuid, 'Loteamento São Francisco', 'loteamento-sao-francisco', 'V1-D-522598'),
  (NULL::uuid, 'Maracanã', 'maracana', 'V1-D-522599'),
  (NULL::uuid, 'Matão', 'matao', 'V1-D-522600'),
  (NULL::uuid, 'Monte Alegre', 'monte-alegre', 'V1-D-522601'),
  (NULL::uuid, 'Monte Cristo', 'monte-cristo', 'V1-D-495423'),
  (NULL::uuid, 'Monte Líbano', 'monte-libano', 'V1-D-522563'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-522602'),
  (NULL::uuid, 'Mário Dedini', 'mario-dedini', 'V1-D-553473'),
  (NULL::uuid, 'Nho Nho Quim', 'nho-nho-quim', 'V1-D-522603'),
  (NULL::uuid, 'Nossa Senhora de Fátima', 'nossa-senhora-de-fatima', 'V1-D-522604'),
  (NULL::uuid, 'Nova América', 'nova-america', 'V1-D-522605'),
  (NULL::uuid, 'Nova Piracicaba', 'nova-piracicaba', 'V1-D-522606'),
  (NULL::uuid, 'Nova Pompéia', 'nova-pompeia', 'V1-D-522607'),
  (NULL::uuid, 'Nova Suiça', 'nova-suica', 'V1-D-549260'),
  (NULL::uuid, 'Novo Horizonte', 'novo-horizonte', 'V1-D-522570'),
  (NULL::uuid, 'Ondas', 'ondas', 'V1-D-555344'),
  (NULL::uuid, 'Panorama', 'panorama', 'V1-D-537998'),
  (NULL::uuid, 'Parque Bela Vista', 'parque-bela-vista', 'V1-D-522608'),
  (NULL::uuid, 'Parque Cecap I', 'parque-cecap-i', 'V1-D-522609'),
  (NULL::uuid, 'Parque Cecap II', 'parque-cecap-ii', 'V1-D-522610'),
  (NULL::uuid, 'Parque Chapadão', 'parque-chapadao', 'V1-D-522611'),
  (NULL::uuid, 'Parque Conceição', 'parque-conceicao', 'V1-D-549273'),
  (NULL::uuid, 'Parque Conceição II', 'parque-conceicao-ii', 'V1-D-551692'),
  (NULL::uuid, 'Parque Nossa Senhora das Graças', 'parque-nossa-senhora-das-gracas', 'V1-D-522614'),
  (NULL::uuid, 'Parque Orlanda I', 'parque-orlanda-i', 'V1-D-522615'),
  (NULL::uuid, 'Parque Peória (Tupi)', 'parque-peoria-tupi', 'V1-D-551639'),
  (NULL::uuid, 'Parque Primeiro de Maio', 'parque-primeiro-de-maio', 'V1-D-522617'),
  (NULL::uuid, 'Parque Residencial Monte Rey', 'parque-residencial-monte-rey', 'V1-D-538018'),
  (NULL::uuid, 'Parque Residencial Monte Rey II', 'parque-residencial-monte-rey-ii', 'V1-D-550230'),
  (NULL::uuid, 'Parque Residencial Monte Rey III', 'parque-residencial-monte-rey-iii', 'V1-D-550231'),
  (NULL::uuid, 'Parque Residencial Piracicaba "Balbo"', 'parque-residencial-piracicaba-balbo', 'V1-D-522500'),
  (NULL::uuid, 'Parque Santa Cecília', 'parque-santa-cecilia', 'V1-D-522618'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-522619'),
  (NULL::uuid, 'Parque São Matheus', 'parque-sao-matheus', 'V1-D-550232'),
  (NULL::uuid, 'Parque Taquaral', 'parque-taquaral', 'V1-D-522620'),
  (NULL::uuid, 'Parque dos Sabiás', 'parque-dos-sabias', 'V1-D-546511'),
  (NULL::uuid, 'Parque Água Branca', 'parque-agua-branca', 'V1-D-537994'),
  (NULL::uuid, 'Pau D''Alhinho', 'pau-dalhinho', 'V1-D-555219'),
  (NULL::uuid, 'Pau Queimado', 'pau-queimado', 'V1-D-522622'),
  (NULL::uuid, 'Paulicéia', 'pauliceia', 'V1-D-522623'),
  (NULL::uuid, 'Paulista', 'paulista', 'V1-D-522624'),
  (NULL::uuid, 'Perdizes', 'perdizes', 'V1-D-534118'),
  (NULL::uuid, 'Piracicamirim', 'piracicamirim', 'V1-D-522626'),
  (NULL::uuid, 'Pombeva', 'pombeva', 'V1-D-556168'),
  (NULL::uuid, 'Pompéia', 'pompeia', 'V1-D-543542'),
  (NULL::uuid, 'Potiguar', 'potiguar', 'V1-D-522627'),
  (NULL::uuid, 'Prezoto', 'prezoto', 'V1-D-543548'),
  (NULL::uuid, 'Residencial Altos do Piracicaba', 'residencial-altos-do-piracicaba', 'V1-D-538027'),
  (NULL::uuid, 'Residencial Andorinhas', 'residencial-andorinhas', 'V1-D-538020'),
  (NULL::uuid, 'Residencial Bela Vista', 'residencial-bela-vista', 'V1-D-543555'),
  (NULL::uuid, 'Residencial Bertolucci', 'residencial-bertolucci', 'V1-D-556377'),
  (NULL::uuid, 'Residencial Eldorado', 'residencial-eldorado', 'V1-D-522628'),
  (NULL::uuid, 'Residencial Itaporanga', 'residencial-itaporanga', 'V1-D-543557'),
  (NULL::uuid, 'Residencial Nova Água Branca II', 'residencial-nova-agua-branca-ii', 'V1-D-543547'),
  (NULL::uuid, 'Residencial Paineiras', 'residencial-paineiras', 'V1-D-522630'),
  (NULL::uuid, 'Residencial Portal da Água Branca', 'residencial-portal-da-agua-branca', 'V1-D-552751'),
  (NULL::uuid, 'Residencial Santin', 'residencial-santin', 'V1-D-495422'),
  (NULL::uuid, 'Residencial Santo Antônio', 'residencial-santo-antonio', 'V1-D-543560'),
  (NULL::uuid, 'Residencial Serra Verde', 'residencial-serra-verde', 'V1-D-537996'),
  (NULL::uuid, 'Reta', 'reta', 'V1-D-493130'),
  (NULL::uuid, 'Santa Olímpia', 'santa-olimpia', 'V1-D-543367'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-522633'),
  (NULL::uuid, 'Santa Rosa', 'santa-rosa', 'V1-D-522634'),
  (NULL::uuid, 'Santa Rosa Ipês', 'santa-rosa-ipes', 'V1-D-522635'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-522636'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-543366'),
  (NULL::uuid, 'Serrote', 'serrote', 'V1-D-490654'),
  (NULL::uuid, 'Sertãozinho', 'sertaozinho', 'V1-D-543550'),
  (NULL::uuid, 'São Dimas', 'sao-dimas', 'V1-D-522637'),
  (NULL::uuid, 'São Judas', 'sao-judas', 'V1-D-522638'),
  (NULL::uuid, 'São Luiz', 'sao-luiz', 'V1-D-522639'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-499271'),
  (NULL::uuid, 'Tanquan', 'tanquan', 'V1-D-495421'),
  (NULL::uuid, 'Tanquinho (Guamium)', 'tanquinho-guamium', 'V1-D-553132'),
  (NULL::uuid, 'Terra Nova', 'terra-nova', 'V1-D-543543'),
  (NULL::uuid, 'Terra Rica', 'terra-rica', 'V1-D-495278'),
  (NULL::uuid, 'Terras de Piracicaba', 'terras-de-piracicaba', 'V1-D-535903'),
  (NULL::uuid, 'Terras do Engenho', 'terras-do-engenho', 'V1-D-493129'),
  (NULL::uuid, 'Unileste', 'unileste', 'V1-D-522641'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-522642'),
  (NULL::uuid, 'Verde', 'verde', 'V1-D-522643'),
  (NULL::uuid, 'Vila Areião', 'vila-areiao', 'V1-D-522644'),
  (NULL::uuid, 'Vila Belém', 'vila-belem', 'V1-D-538021'),
  (NULL::uuid, 'Vila Bessy', 'vila-bessy', 'V1-D-522646'),
  (NULL::uuid, 'Vila Boyes', 'vila-boyes', 'V1-D-522647'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-522648'),
  (NULL::uuid, 'Vila Fátima', 'vila-fatima', 'V1-D-499131'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-522649'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-522650'),
  (NULL::uuid, 'Vila Monteiro', 'vila-monteiro', 'V1-D-522652'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-522653'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-498923'),
  (NULL::uuid, 'Vila Pacaembu', 'vila-pacaembu', 'V1-D-522654'),
  (NULL::uuid, 'Vila Prudente', 'vila-prudente', 'V1-D-522655'),
  (NULL::uuid, 'Vila Rezende', 'vila-rezende', 'V1-D-522656'),
  (NULL::uuid, 'Vila Verde', 'vila-verde', 'V1-D-522657'),
  (NULL::uuid, 'Vivendas Bela Vista', 'vivendas-bela-vista', 'V1-D-553136'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-522495'),
  (NULL::uuid, 'Água Santa', 'agua-santa', 'V1-D-498924'),
  (NULL::uuid, 'Água Seca', 'agua-seca', 'V1-D-522497')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piraju/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piraju', 'SP', 'piraju', 'V1-C-109494', 3538808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535837'),
  (NULL::uuid, 'Parque Ecológico Monte Alegre do Paranapanema', 'parque-ecologico-monte-alegre-do-paranapanema', 'V1-D-493966')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pirajuí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pirajuí', 'SP', 'pirajui', 'V1-C-109495', 3538907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535648'),
  (NULL::uuid, 'Corredeira', 'corredeira', 'V1-D-537840'),
  (NULL::uuid, 'Pradínia', 'pradinia', 'V1-D-537842'),
  (NULL::uuid, 'Santo Antônio da Estiva', 'santo-antonio-da-estiva', 'V1-D-537841')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3538907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pirangi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pirangi', 'SP', 'pirangi', 'V1-C-109497', 3539004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537543')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pirapora do Bom Jesus/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pirapora do Bom Jesus', 'SP', 'pirapora-do-bom-jesus', 'V1-C-109499', 3539103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530767'),
  (NULL::uuid, 'Morro Branco', 'morro-branco', 'V1-D-493128'),
  (NULL::uuid, 'Por Sol', 'por-sol', 'V1-D-490847'),
  (NULL::uuid, 'Shidarta', 'shidarta', 'V1-D-494608')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pirapozinho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pirapozinho', 'SP', 'pirapozinho', 'V1-C-109500', 3539202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535876')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pirassununga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pirassununga', 'SP', 'pirassununga', 'V1-C-109501', 3539301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522659'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-522660'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-522663'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-522665'),
  (NULL::uuid, 'Jardim Anversa', 'jardim-anversa', 'V1-D-543591'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-522666'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-537999'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-522667'),
  (NULL::uuid, 'Jardim Cachoeira', 'jardim-cachoeira', 'V1-D-538000'),
  (NULL::uuid, 'Jardim Carlos Gomes', 'jardim-carlos-gomes', 'V1-D-522668'),
  (NULL::uuid, 'Jardim Cidade Nova', 'jardim-cidade-nova', 'V1-D-534998'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-522671'),
  (NULL::uuid, 'Jardim Elite', 'jardim-elite', 'V1-D-522672'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-538001'),
  (NULL::uuid, 'Jardim Ferrarezzi', 'jardim-ferrarezzi', 'V1-D-522673'),
  (NULL::uuid, 'Jardim Godoy', 'jardim-godoy', 'V1-D-522674'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-548951'),
  (NULL::uuid, 'Jardim Kamel', 'jardim-kamel', 'V1-D-522675'),
  (NULL::uuid, 'Jardim Lauro Pozzi', 'jardim-lauro-pozzi', 'V1-D-522676'),
  (NULL::uuid, 'Jardim Leonor Cristina', 'jardim-leonor-cristina', 'V1-D-522677'),
  (NULL::uuid, 'Jardim Limoeiro', 'jardim-limoeiro', 'V1-D-538002'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-522678'),
  (NULL::uuid, 'Jardim Milenium', 'jardim-milenium', 'V1-D-550176'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-522679'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-538003'),
  (NULL::uuid, 'Jardim Olímpio Felício', 'jardim-olimpio-felicio', 'V1-D-522680'),
  (NULL::uuid, 'Jardim Pavesi', 'jardim-pavesi', 'V1-D-522681'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-522682'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-522683'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-522684'),
  (NULL::uuid, 'Jardim Redentor', 'jardim-redentor', 'V1-D-522685'),
  (NULL::uuid, 'Jardim Residence Rio Verde', 'jardim-residence-rio-verde', 'V1-D-553416'),
  (NULL::uuid, 'Jardim Residencial Ferrari', 'jardim-residencial-ferrari', 'V1-D-555145'),
  (NULL::uuid, 'Jardim Roma', 'jardim-roma', 'V1-D-522686'),
  (NULL::uuid, 'Jardim Rosim', 'jardim-rosim', 'V1-D-522687'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-522688'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-522689'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-522690'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-538004'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-522691'),
  (NULL::uuid, 'Jardim São Valentim', 'jardim-sao-valentim', 'V1-D-522692'),
  (NULL::uuid, 'Jardim Terras de San José', 'jardim-terras-de-san-jose', 'V1-D-550174'),
  (NULL::uuid, 'Jardim Treviso', 'jardim-treviso', 'V1-D-556401'),
  (NULL::uuid, 'Jardim Velloso', 'jardim-velloso', 'V1-D-550341'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-549214'),
  (NULL::uuid, 'Jardim Veneza II', 'jardim-veneza-ii', 'V1-D-553554'),
  (NULL::uuid, 'Jardim Verona II', 'jardim-verona-ii', 'V1-D-550175'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-522669'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-522670'),
  (NULL::uuid, 'Loteamento Verona', 'loteamento-verona', 'V1-D-522693'),
  (NULL::uuid, 'Parque Clayton Malaman', 'parque-clayton-malaman', 'V1-D-548469'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-522694'),
  (NULL::uuid, 'Pólo Industrial Guilherme Müller Filho', 'polo-industrial-guilherme-muller-filho', 'V1-D-550814'),
  (NULL::uuid, 'Residencial Ilha do Sol', 'residencial-ilha-do-sol', 'V1-D-555144'),
  (NULL::uuid, 'Rosário', 'rosario', 'V1-D-522696'),
  (NULL::uuid, 'Vertentes do Mamonal', 'vertentes-do-mamonal', 'V1-D-538005'),
  (NULL::uuid, 'Vila Becker', 'vila-becker', 'V1-D-522698'),
  (NULL::uuid, 'Vila Belmiro', 'vila-belmiro', 'V1-D-522699'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-522700'),
  (NULL::uuid, 'Vila Braz', 'vila-braz', 'V1-D-522701'),
  (NULL::uuid, 'Vila Constituição', 'vila-constituicao', 'V1-D-522702'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-522703'),
  (NULL::uuid, 'Vila Guilhermina', 'vila-guilhermina', 'V1-D-522704'),
  (NULL::uuid, 'Vila Guimarães', 'vila-guimaraes', 'V1-D-522705'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-522706'),
  (NULL::uuid, 'Vila Malaquias', 'vila-malaquias', 'V1-D-522708'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-522709'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-522710'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-522711'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-522712'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-538009'),
  (NULL::uuid, 'Vila Redenção', 'vila-redencao', 'V1-D-522714'),
  (NULL::uuid, 'Vila Santa Fé', 'vila-santa-fe', 'V1-D-534319'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-522717'),
  (NULL::uuid, 'Vila Steola', 'vila-steola', 'V1-D-522721'),
  (NULL::uuid, 'Vila São Guido', 'vila-sao-guido', 'V1-D-522718'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-522719'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-522720'),
  (NULL::uuid, 'Vila Urupês', 'vila-urupes', 'V1-D-522722'),
  (NULL::uuid, 'Vila dos Cabos e Taifeiros', 'vila-dos-cabos-e-taifeiros', 'V1-D-538006'),
  (NULL::uuid, 'Vila dos Oficiais', 'vila-dos-oficiais', 'V1-D-538007'),
  (NULL::uuid, 'Vila dos Sargentos e Sub Oficiais', 'vila-dos-sargentos-e-sub-oficiais', 'V1-D-538008')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Piratininga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Piratininga', 'SP', 'piratininga', 'V1-C-109502', 3539400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535653')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pitangueiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pitangueiras', 'SP', 'pitangueiras', 'V1-C-109503', 3539509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537544')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Planalto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Planalto', 'SP', 'planalto', 'V1-C-109505', 3539608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496357'),
  (NULL::uuid, 'Planalto', 'planalto', 'V1-D-537745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Platina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Platina', 'SP', 'platina', 'V1-C-109507', 3539707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535877')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Poá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Poá', 'SP', 'poa', 'V1-C-109508', 3539806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Biritiba', 'biritiba', 'V1-D-522724'),
  (NULL::uuid, 'Calmon Viana', 'calmon-viana', 'V1-D-522725'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522726'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-522727'),
  (NULL::uuid, 'Cidade Kemel', 'cidade-kemel', 'V1-D-522728'),
  (NULL::uuid, 'Conjunto Alvorada', 'conjunto-alvorada', 'V1-D-522729'),
  (NULL::uuid, 'Conjunto Madre Ângela', 'conjunto-madre-angela', 'V1-D-522730'),
  (NULL::uuid, 'Conjunto Residencial Bela Vista', 'conjunto-residencial-bela-vista', 'V1-D-539519'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-522731'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-522732'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-522733'),
  (NULL::uuid, 'Jardim Antônio Picosse', 'jardim-antonio-picosse', 'V1-D-522734'),
  (NULL::uuid, 'Jardim Beatriz', 'jardim-beatriz', 'V1-D-522736'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-522737'),
  (NULL::uuid, 'Jardim Cândida', 'jardim-candida', 'V1-D-522738'),
  (NULL::uuid, 'Jardim D Manoel', 'jardim-d-manoel', 'V1-D-522739'),
  (NULL::uuid, 'Jardim Dulce', 'jardim-dulce', 'V1-D-522741'),
  (NULL::uuid, 'Jardim Débora', 'jardim-debora', 'V1-D-522740'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-522742'),
  (NULL::uuid, 'Jardim Estela', 'jardim-estela', 'V1-D-522743'),
  (NULL::uuid, 'Jardim Fonte Áurea', 'jardim-fonte-aurea', 'V1-D-522744'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-522745'),
  (NULL::uuid, 'Jardim Gonçalves', 'jardim-goncalves', 'V1-D-522746'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-522747'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-522748'),
  (NULL::uuid, 'Jardim Iracema Namam', 'jardim-iracema-namam', 'V1-D-522749'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-522750'),
  (NULL::uuid, 'Jardim Ivone', 'jardim-ivone', 'V1-D-522751'),
  (NULL::uuid, 'Jardim Ivonete', 'jardim-ivonete', 'V1-D-522752'),
  (NULL::uuid, 'Jardim Julieta', 'jardim-julieta', 'V1-D-522753'),
  (NULL::uuid, 'Jardim Madre Ângela', 'jardim-madre-angela', 'V1-D-522754'),
  (NULL::uuid, 'Jardim Medina', 'jardim-medina', 'V1-D-522755'),
  (NULL::uuid, 'Jardim Nova Poá', 'jardim-nova-poa', 'V1-D-522756'),
  (NULL::uuid, 'Jardim Obelisco', 'jardim-obelisco', 'V1-D-522757'),
  (NULL::uuid, 'Jardim Odete', 'jardim-odete', 'V1-D-522758'),
  (NULL::uuid, 'Jardim Palma Tereza', 'jardim-palma-tereza', 'V1-D-522759'),
  (NULL::uuid, 'Jardim Pereta', 'jardim-pereta', 'V1-D-522760'),
  (NULL::uuid, 'Jardim Perracini', 'jardim-perracini', 'V1-D-522761'),
  (NULL::uuid, 'Jardim Pinheiro', 'jardim-pinheiro', 'V1-D-522763'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-522764'),
  (NULL::uuid, 'Jardim Ruth', 'jardim-ruth', 'V1-D-522765'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-522766'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-522767'),
  (NULL::uuid, 'Jardim Santa Luiza', 'jardim-santa-luiza', 'V1-D-522768'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-522769'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-522770'),
  (NULL::uuid, 'Jardim Selma Helena', 'jardim-selma-helena', 'V1-D-522773'),
  (NULL::uuid, 'Jardim Sonia', 'jardim-sonia', 'V1-D-522774'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-522771'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-522772'),
  (NULL::uuid, 'Jardim Tamandaré', 'jardim-tamandare', 'V1-D-544234'),
  (NULL::uuid, 'Jardim Tereza Palma', 'jardim-tereza-palma', 'V1-D-522775'),
  (NULL::uuid, 'Jardim Varela', 'jardim-varela', 'V1-D-522776'),
  (NULL::uuid, 'Jardim Violeta', 'jardim-violeta', 'V1-D-522777'),
  (NULL::uuid, 'Jardim Virginia', 'jardim-virginia', 'V1-D-522778'),
  (NULL::uuid, 'Jardim Áurea', 'jardim-aurea', 'V1-D-522735'),
  (NULL::uuid, 'Vila Acoreana', 'vila-acoreana', 'V1-D-522779'),
  (NULL::uuid, 'Vila Amélia', 'vila-amelia', 'V1-D-522780'),
  (NULL::uuid, 'Vila Anchieta', 'vila-anchieta', 'V1-D-522781'),
  (NULL::uuid, 'Vila Anita', 'vila-anita', 'V1-D-522782'),
  (NULL::uuid, 'Vila Ararat', 'vila-ararat', 'V1-D-522783'),
  (NULL::uuid, 'Vila Arbame', 'vila-arbame', 'V1-D-522784'),
  (NULL::uuid, 'Vila Arquimedes', 'vila-arquimedes', 'V1-D-522785'),
  (NULL::uuid, 'Vila Atui', 'vila-atui', 'V1-D-494528'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-522788'),
  (NULL::uuid, 'Vila Calia', 'vila-calia', 'V1-D-522789'),
  (NULL::uuid, 'Vila Cleto', 'vila-cleto', 'V1-D-522791'),
  (NULL::uuid, 'Vila Correa', 'vila-correa', 'V1-D-522792'),
  (NULL::uuid, 'Vila Cosmos', 'vila-cosmos', 'V1-D-522793'),
  (NULL::uuid, 'Vila Cristelo', 'vila-cristelo', 'V1-D-522794'),
  (NULL::uuid, 'Vila Cândida', 'vila-candida', 'V1-D-522790'),
  (NULL::uuid, 'Vila Eureka', 'vila-eureka', 'V1-D-522797'),
  (NULL::uuid, 'Vila Florenzano', 'vila-florenzano', 'V1-D-522798'),
  (NULL::uuid, 'Vila General', 'vila-general', 'V1-D-522799'),
  (NULL::uuid, 'Vila Gonçalves', 'vila-goncalves', 'V1-D-522800'),
  (NULL::uuid, 'Vila Ibar', 'vila-ibar', 'V1-D-522801'),
  (NULL::uuid, 'Vila Idalina', 'vila-idalina', 'V1-D-522802'),
  (NULL::uuid, 'Vila Ischia', 'vila-ischia', 'V1-D-522803'),
  (NULL::uuid, 'Vila Jamil', 'vila-jamil', 'V1-D-522804'),
  (NULL::uuid, 'Vila Jau', 'vila-jau', 'V1-D-522805'),
  (NULL::uuid, 'Vila Júlia', 'vila-julia', 'V1-D-522806'),
  (NULL::uuid, 'Vila Luiza', 'vila-luiza', 'V1-D-522808'),
  (NULL::uuid, 'Vila Lúcia', 'vila-lucia', 'V1-D-522807'),
  (NULL::uuid, 'Vila Monteiro', 'vila-monteiro', 'V1-D-522809'),
  (NULL::uuid, 'Vila Oceania', 'vila-oceania', 'V1-D-522810'),
  (NULL::uuid, 'Vila Odete', 'vila-odete', 'V1-D-522811'),
  (NULL::uuid, 'Vila Pereta', 'vila-pereta', 'V1-D-522812'),
  (NULL::uuid, 'Vila Perracini', 'vila-perracini', 'V1-D-522813'),
  (NULL::uuid, 'Vila Perreli', 'vila-perreli', 'V1-D-522814'),
  (NULL::uuid, 'Vila Rea', 'vila-rea', 'V1-D-522815'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-522816'),
  (NULL::uuid, 'Vila Ruth', 'vila-ruth', 'V1-D-522817'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-522818'),
  (NULL::uuid, 'Vila Santa Luiza', 'vila-santa-luiza', 'V1-D-522819'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-522820'),
  (NULL::uuid, 'Vila Sopreter', 'vila-sopreter', 'V1-D-522823'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-522822'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-522821'),
  (NULL::uuid, 'Vila Turmalina', 'vila-turmalina', 'V1-D-522824'),
  (NULL::uuid, 'Vila Vampre', 'vila-vampre', 'V1-D-522825'),
  (NULL::uuid, 'Vila Varela', 'vila-varela', 'V1-D-522826'),
  (NULL::uuid, 'Vila das Acácias', 'vila-das-acacias', 'V1-D-522795'),
  (NULL::uuid, 'Vila das Rosas', 'vila-das-rosas', 'V1-D-522796'),
  (NULL::uuid, 'Vila Áurea', 'vila-aurea', 'V1-D-522787'),
  (NULL::uuid, 'Água Vermelha', 'agua-vermelha', 'V1-D-522723')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Poloni/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Poloni', 'SP', 'poloni', 'V1-C-109509', 3539905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535732')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3539905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pompéia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pompéia', 'SP', 'pompeia', 'V1-C-109511', 3540002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535656')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pongaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pongaí', 'SP', 'pongai', 'V1-C-109512', 3540101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537545')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pontal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pontal', 'SP', 'pontal', 'V1-C-109513', 3540200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532089'),
  (NULL::uuid, 'Vila Barbacena', 'vila-barbacena', 'V1-D-537936')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pontalinda/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pontalinda', 'SP', 'pontalinda', 'V1-C-109514', 3540259, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537871')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540259
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pontes Gestal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pontes Gestal', 'SP', 'pontes-gestal', 'V1-C-109515', 3540309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535733')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Populina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Populina', 'SP', 'populina', 'V1-C-109516', 3540408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535712')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porangaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porangaba', 'SP', 'porangaba', 'V1-C-109517', 3540507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535606'),
  (NULL::uuid, 'Condomínio  Serra da Canastra', 'condominio-serra-da-canastra', 'V1-D-556269'),
  (NULL::uuid, 'Condomínio Fazenda Vitória', 'condominio-fazenda-vitoria', 'V1-D-491584'),
  (NULL::uuid, 'Condomínio Figueira Branca', 'condominio-figueira-branca', 'V1-D-556277'),
  (NULL::uuid, 'Condomínio Mirante', 'condominio-mirante', 'V1-D-556276'),
  (NULL::uuid, 'Condomínio Ninho Verde I', 'condominio-ninho-verde-i', 'V1-D-491586'),
  (NULL::uuid, 'Condomínio Parque das Figueiras', 'condominio-parque-das-figueiras', 'V1-D-556275'),
  (NULL::uuid, 'Condomínio Recantos do Sul', 'condominio-recantos-do-sul', 'V1-D-556274'),
  (NULL::uuid, 'Condomínio San Remo', 'condominio-san-remo', 'V1-D-556273'),
  (NULL::uuid, 'Condomínio Santa Genebra', 'condominio-santa-genebra', 'V1-D-556272'),
  (NULL::uuid, 'Condomínio Santa Luiza', 'condominio-santa-luiza', 'V1-D-556270'),
  (NULL::uuid, 'Condomínio Santa Mônica I', 'condominio-santa-monica-i', 'V1-D-556271'),
  (NULL::uuid, 'Condomínio Torino', 'condominio-torino', 'V1-D-556268'),
  (NULL::uuid, 'Condomínio Turmalina', 'condominio-turmalina', 'V1-D-556267'),
  (NULL::uuid, 'Condomínio Verona', 'condominio-verona', 'V1-D-556266'),
  (NULL::uuid, 'Condomínio Villa Real', 'condominio-villa-real', 'V1-D-556265'),
  (NULL::uuid, 'Condomínio Village Bandeirantes', 'condominio-village-bandeirantes', 'V1-D-556264'),
  (NULL::uuid, 'Condomínio Village de Françe', 'condominio-village-de-france', 'V1-D-556263'),
  (NULL::uuid, 'Condomínio Vista Bela', 'condominio-vista-bela', 'V1-D-556262'),
  (NULL::uuid, 'Fazenda Santa Maria', 'fazenda-santa-maria', 'V1-D-556261'),
  (NULL::uuid, 'Reserva do Sul', 'reserva-do-sul', 'V1-D-556260'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-556259')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Feliz/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Feliz', 'SP', 'porto-feliz', 'V1-C-109518', 3540606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia dos Laranjais', 'aldeia-dos-laranjais', 'V1-D-494675'),
  (NULL::uuid, 'Alto da Castelo', 'alto-da-castelo', 'V1-D-494607'),
  (NULL::uuid, 'Avecuia do Alto', 'avecuia-do-alto', 'V1-D-537699'),
  (NULL::uuid, 'Bambu', 'bambu', 'V1-D-493965'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-492629'),
  (NULL::uuid, 'Caiacatinga', 'caiacatinga', 'V1-D-491970'),
  (NULL::uuid, 'Campo Largo', 'campo-largo', 'V1-D-491265'),
  (NULL::uuid, 'Canguera', 'canguera', 'V1-D-490884'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530760'),
  (NULL::uuid, 'Condomínio Fazenda Boa Vista', 'condominio-fazenda-boa-vista', 'V1-D-556436'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-491750'),
  (NULL::uuid, 'Fazenda Alvorada', 'fazenda-alvorada', 'V1-D-493541'),
  (NULL::uuid, 'Indaiatuba', 'indaiatuba', 'V1-D-493113'),
  (NULL::uuid, 'Jardim Julita', 'jardim-julita', 'V1-D-491581'),
  (NULL::uuid, 'Jardim Porungal', 'jardim-porungal', 'V1-D-491904'),
  (NULL::uuid, 'Palmital', 'palmital', 'V1-D-491950'),
  (NULL::uuid, 'Piquirá', 'piquira', 'V1-D-493045'),
  (NULL::uuid, 'Soamim', 'soamim', 'V1-D-494320'),
  (NULL::uuid, 'Sítio Recreio Tupinambá', 'sitio-recreio-tupinamba', 'V1-D-492213'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492383')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Porto Ferreira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Porto Ferreira', 'SP', 'porto-ferreira', 'V1-C-109519', 3540705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535597')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Potim/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Potim', 'SP', 'potim', 'V1-C-109521', 3540754, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barranco Alto', 'barranco-alto', 'V1-D-556417'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536902'),
  (NULL::uuid, 'Chacara Tropical', 'chacara-tropical', 'V1-D-556418'),
  (NULL::uuid, 'Frei Galvão', 'frei-galvao', 'V1-D-556420'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-556421'),
  (NULL::uuid, 'Jardim Cidade Nova', 'jardim-cidade-nova', 'V1-D-556419'),
  (NULL::uuid, 'Miguel Vieira', 'miguel-vieira', 'V1-D-556422'),
  (NULL::uuid, 'Morada dos Marques', 'morada-dos-marques', 'V1-D-556423'),
  (NULL::uuid, 'Vila Olivia', 'vila-olivia', 'V1-D-556425'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-556429'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-556428')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540754
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Potirendaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Potirendaba', 'SP', 'potirendaba', 'V1-C-109522', 3540804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535764'),
  (NULL::uuid, 'Água Vermelha', 'agua-vermelha', 'V1-D-490921')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pracinha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pracinha', 'SP', 'pracinha', 'V1-C-109524', 3540853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537869')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pradópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pradópolis', 'SP', 'pradopolis', 'V1-C-109526', 3540903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537546')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3540903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Praia Grande/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Praia Grande', 'SP', 'praia-grande', 'V1-C-109527', 3541000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Andaraguá', 'andaragua', 'V1-D-1557247'),
  (NULL::uuid, 'Aviação', 'aviacao', 'V1-D-522843'),
  (NULL::uuid, 'Balneário Celimar', 'balneario-celimar', 'V1-D-522828'),
  (NULL::uuid, 'Balneário Esmeralda', 'balneario-esmeralda', 'V1-D-522829'),
  (NULL::uuid, 'Balneário Flórida', 'balneario-florida', 'V1-D-522830'),
  (NULL::uuid, 'Balneário Ipanema Mirim', 'balneario-ipanema-mirim', 'V1-D-522831'),
  (NULL::uuid, 'Balneário Japura', 'balneario-japura', 'V1-D-522832'),
  (NULL::uuid, 'Balneário Maracanã', 'balneario-maracana', 'V1-D-522834'),
  (NULL::uuid, 'Balneário Maxland', 'balneario-maxland', 'V1-D-522837'),
  (NULL::uuid, 'Balneário Mirante', 'balneario-mirante', 'V1-D-522838'),
  (NULL::uuid, 'Balneário Paqueta', 'balneario-paqueta', 'V1-D-522840'),
  (NULL::uuid, 'Balneário Pires', 'balneario-pires', 'V1-D-522841'),
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-522842'),
  (NULL::uuid, 'Caieiras', 'caieiras', 'V1-D-549042'),
  (NULL::uuid, 'Canto do Forte', 'canto-do-forte', 'V1-D-522844'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499995'),
  (NULL::uuid, 'Cidade Ocian', 'cidade-ocian', 'V1-D-522846'),
  (NULL::uuid, 'Cidade da Criança', 'cidade-da-crianca', 'V1-D-522845'),
  (NULL::uuid, 'Guilhermina', 'guilhermina', 'V1-D-522883'),
  (NULL::uuid, 'Ilha das Caieiras', 'ilha-das-caieiras', 'V1-D-522847'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-522848'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-529951'),
  (NULL::uuid, 'Jardim Aloha', 'jardim-aloha', 'V1-D-522849'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-522850'),
  (NULL::uuid, 'Jardim Aprazível', 'jardim-aprazivel', 'V1-D-529943'),
  (NULL::uuid, 'Jardim Campo Limpo', 'jardim-campo-limpo', 'V1-D-494606'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-522851'),
  (NULL::uuid, 'Jardim Guaramar', 'jardim-guaramar', 'V1-D-522852'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-522854'),
  (NULL::uuid, 'Jardim Imperador I', 'jardim-imperador-i', 'V1-D-522855'),
  (NULL::uuid, 'Jardim Imperador III', 'jardim-imperador-iii', 'V1-D-522857'),
  (NULL::uuid, 'Jardim Imperador IV', 'jardim-imperador-iv', 'V1-D-522858'),
  (NULL::uuid, 'Jardim Marília', 'jardim-marilia', 'V1-D-529942'),
  (NULL::uuid, 'Jardim Matilde', 'jardim-matilde', 'V1-D-522859'),
  (NULL::uuid, 'Jardim Melvi', 'jardim-melvi', 'V1-D-522860'),
  (NULL::uuid, 'Jardim Monte Serrat', 'jardim-monte-serrat', 'V1-D-522861'),
  (NULL::uuid, 'Jardim Princesa II', 'jardim-princesa-ii', 'V1-D-522864'),
  (NULL::uuid, 'Jardim Quietude', 'jardim-quietude', 'V1-D-522865'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-522856'),
  (NULL::uuid, 'Jardim Roberto Andraus', 'jardim-roberto-andraus', 'V1-D-522868'),
  (NULL::uuid, 'Jardim Santos', 'jardim-santos', 'V1-D-522871'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-522872'),
  (NULL::uuid, 'Jardim Trevo', 'jardim-trevo', 'V1-D-522873'),
  (NULL::uuid, 'Militar', 'militar', 'V1-D-1557249'),
  (NULL::uuid, 'Nova Mirim', 'nova-mirim', 'V1-D-555507'),
  (NULL::uuid, 'Parque das Américas', 'parque-das-americas', 'V1-D-522874'),
  (NULL::uuid, 'Princesa', 'princesa', 'V1-D-522863'),
  (NULL::uuid, 'Ribeirópolis', 'ribeiropolis', 'V1-D-1557250'),
  (NULL::uuid, 'Samambaia', 'samambaia', 'V1-D-522869'),
  (NULL::uuid, 'Santa Marina', 'santa-marina', 'V1-D-1557251'),
  (NULL::uuid, 'Serra Do Mar', 'serra-do-mar', 'V1-D-1557252'),
  (NULL::uuid, 'Solemar', 'solemar', 'V1-D-522876'),
  (NULL::uuid, 'Sítio São Sebastião', 'sitio-sao-sebastiao', 'V1-D-522875'),
  (NULL::uuid, 'Tude Bastos', 'tude-bastos', 'V1-D-549041'),
  (NULL::uuid, 'Tude Bastos (Sítio do Campo)', 'tude-bastos-sitio-do-campo', 'V1-D-522877'),
  (NULL::uuid, 'Vila Antártica', 'vila-antartica', 'V1-D-522878'),
  (NULL::uuid, 'Vila Assunção', 'vila-assuncao', 'V1-D-522879'),
  (NULL::uuid, 'Vila Balneária', 'vila-balnearia', 'V1-D-522880'),
  (NULL::uuid, 'Vila Balneário', 'vila-balneario', 'V1-D-499467'),
  (NULL::uuid, 'Vila Caiçara', 'vila-caicara', 'V1-D-522881'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-522884'),
  (NULL::uuid, 'Vila Itaipu', 'vila-itaipu', 'V1-D-522885'),
  (NULL::uuid, 'Vila Mirim', 'vila-mirim', 'V1-D-522887'),
  (NULL::uuid, 'Vila Noemia', 'vila-noemia', 'V1-D-522888'),
  (NULL::uuid, 'Vila Oceânica', 'vila-oceanica', 'V1-D-492976'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-522892'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-522891'),
  (NULL::uuid, 'Vila Tupi', 'vila-tupi', 'V1-D-522893'),
  (NULL::uuid, 'Vila Tupiry', 'vila-tupiry', 'V1-D-522894'),
  (NULL::uuid, 'Vilamar', 'vilamar', 'V1-D-522895'),
  (NULL::uuid, 'Xixová', 'xixova', 'V1-D-1557253')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Pratânia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Pratânia', 'SP', 'pratania', 'V1-C-109528', 3541059, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537725')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541059
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Alves/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Alves', 'SP', 'presidente-alves', 'V1-C-109529', 3541109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535659'),
  (NULL::uuid, 'São Luiz do Guaricanga', 'sao-luiz-do-guaricanga', 'V1-D-537819')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Bernardes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Bernardes', 'SP', 'presidente-bernardes', 'V1-C-109530', 3541208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535793')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Epitácio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Epitácio', 'SP', 'presidente-epitacio', 'V1-C-109531', 3541307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535824')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Prudente/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Prudente', 'SP', 'presidente-prudente', 'V1-C-109532', 3541406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bosque', 'bosque', 'V1-D-522896'),
  (NULL::uuid, 'Bosque Itaju', 'bosque-itaju', 'V1-D-522898'),
  (NULL::uuid, 'Bosque da Saúde', 'bosque-da-saude', 'V1-D-522897'),
  (NULL::uuid, 'Brasil Novo', 'brasil-novo', 'V1-D-522899'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-522900'),
  (NULL::uuid, 'Central Park Residence', 'central-park-residence', 'V1-D-550426'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-522903'),
  (NULL::uuid, 'Centro (Ameliópolis)', 'centro-ameliopolis', 'V1-D-554590'),
  (NULL::uuid, 'Chácara Guerner', 'chacara-guerner', 'V1-D-522906'),
  (NULL::uuid, 'Chácara São Luis', 'chacara-sao-luis', 'V1-D-522909'),
  (NULL::uuid, 'Chácara do Macuco', 'chacara-do-macuco', 'V1-D-522904'),
  (NULL::uuid, 'Chácaras Azaléias', 'chacaras-azaleias', 'V1-D-522910'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-522911'),
  (NULL::uuid, 'Cidade Universitária', 'cidade-universitaria', 'V1-D-522912'),
  (NULL::uuid, 'Colina do Sol', 'colina-do-sol', 'V1-D-554898'),
  (NULL::uuid, 'Condomínio Bosque dos Tamburis', 'condominio-bosque-dos-tamburis', 'V1-D-1558559'),
  (NULL::uuid, 'Conjunto Chácara Marisa', 'conjunto-chacara-marisa', 'V1-D-522914'),
  (NULL::uuid, 'Conjunto Habitacional Alcides Perez Videira', 'conjunto-habitacional-alcides-perez-videira', 'V1-D-522915'),
  (NULL::uuid, 'Conjunto Habitacional Ana Jacinta', 'conjunto-habitacional-ana-jacinta', 'V1-D-522916'),
  (NULL::uuid, 'Conjunto Habitacional Augusto de Paula', 'conjunto-habitacional-augusto-de-paula', 'V1-D-522917'),
  (NULL::uuid, 'Conjunto Habitacional Efigênia Dionísio da Silva', 'conjunto-habitacional-efigenia-dionisio-da-silva', 'V1-D-522918'),
  (NULL::uuid, 'Conjunto Habitacional Eme Antonio Pioch Fontolan', 'conjunto-habitacional-eme-antonio-pioch-fontolan', 'V1-D-533479'),
  (NULL::uuid, 'Conjunto Habitacional Jardim Humberto Salvador', 'conjunto-habitacional-jardim-humberto-salvador', 'V1-D-522919'),
  (NULL::uuid, 'Conjunto Habitacional José de Souza Reis', 'conjunto-habitacional-jose-de-souza-reis', 'V1-D-553126'),
  (NULL::uuid, 'Conjunto Sítio São Pedro', 'conjunto-sitio-sao-pedro', 'V1-D-522921'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-522922'),
  (NULL::uuid, 'Gramado Park Residencial', 'gramado-park-residencial', 'V1-D-1558561'),
  (NULL::uuid, 'Grupo Educacional Esquema', 'grupo-educacional-esquema', 'V1-D-522923'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-522924'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-522925'),
  (NULL::uuid, 'Jardim Antuérpia', 'jardim-antuerpia', 'V1-D-522926'),
  (NULL::uuid, 'Jardim Aquinópolis', 'jardim-aquinopolis', 'V1-D-522927'),
  (NULL::uuid, 'Jardim Aviação', 'jardim-aviacao', 'V1-D-522928'),
  (NULL::uuid, 'Jardim Balneário', 'jardim-balneario', 'V1-D-522929'),
  (NULL::uuid, 'Jardim Barcelona', 'jardim-barcelona', 'V1-D-522930'),
  (NULL::uuid, 'Jardim Bela Daria', 'jardim-bela-daria', 'V1-D-522931'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-522932'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-522933'),
  (NULL::uuid, 'Jardim Bom-Mart', 'jardim-bom-mart', 'V1-D-554907'),
  (NULL::uuid, 'Jardim Bongiovani', 'jardim-bongiovani', 'V1-D-522934'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-522935'),
  (NULL::uuid, 'Jardim Caiçara', 'jardim-caicara', 'V1-D-522936'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-522937'),
  (NULL::uuid, 'Jardim Cambuci', 'jardim-cambuci', 'V1-D-522938'),
  (NULL::uuid, 'Jardim Cambuy', 'jardim-cambuy', 'V1-D-522939'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-522940'),
  (NULL::uuid, 'Jardim Cinqüentenário', 'jardim-cinquentenario', 'V1-D-522941'),
  (NULL::uuid, 'Jardim Cobral', 'jardim-cobral', 'V1-D-522942'),
  (NULL::uuid, 'Jardim Colina', 'jardim-colina', 'V1-D-522943'),
  (NULL::uuid, 'Jardim Duque de Caxias', 'jardim-duque-de-caxias', 'V1-D-522947'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-522948'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-522949'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-522950'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-522951'),
  (NULL::uuid, 'Jardim Everest', 'jardim-everest', 'V1-D-522952'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-522953'),
  (NULL::uuid, 'Jardim Icaray', 'jardim-icaray', 'V1-D-522954'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-522955'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-522956'),
  (NULL::uuid, 'Jardim Itapura', 'jardim-itapura', 'V1-D-522957'),
  (NULL::uuid, 'Jardim Itatiaia', 'jardim-itatiaia', 'V1-D-522958'),
  (NULL::uuid, 'Jardim Jequitibá', 'jardim-jequitiba', 'V1-D-522959'),
  (NULL::uuid, 'Jardim João Paulo II', 'jardim-joao-paulo-ii', 'V1-D-522961'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-522962'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-522963'),
  (NULL::uuid, 'Jardim Marupiara', 'jardim-marupiara', 'V1-D-522964'),
  (NULL::uuid, 'Jardim Monte Alto', 'jardim-monte-alto', 'V1-D-522965'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-522966'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-522968'),
  (NULL::uuid, 'Jardim Nova Planaltina', 'jardim-nova-planaltina', 'V1-D-522969'),
  (NULL::uuid, 'Jardim Novo Bongiovani', 'jardim-novo-bongiovani', 'V1-D-522970'),
  (NULL::uuid, 'Jardim Novo Planalto', 'jardim-novo-planalto', 'V1-D-522971'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-522973'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-522974'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-522975'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-522976'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-522977'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-522978'),
  (NULL::uuid, 'Jardim Planaltina', 'jardim-planaltina', 'V1-D-522979'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-522980'),
  (NULL::uuid, 'Jardim Prudentino', 'jardim-prudentino', 'V1-D-548932'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-522981'),
  (NULL::uuid, 'Jardim Rio 400', 'jardim-rio-400', 'V1-D-522982'),
  (NULL::uuid, 'Jardim Sabará', 'jardim-sabara', 'V1-D-522983'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-522984'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-522985'),
  (NULL::uuid, 'Jardim Santa Eliza', 'jardim-santa-eliza', 'V1-D-522986'),
  (NULL::uuid, 'Jardim Santa Filomena', 'jardim-santa-filomena', 'V1-D-522988'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-522987'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-522989'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-522990'),
  (NULL::uuid, 'Jardim Santa Olga', 'jardim-santa-olga', 'V1-D-522991'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-522992'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-522994'),
  (NULL::uuid, 'Jardim Satélite', 'jardim-satelite', 'V1-D-523003'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-523004'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-522995'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-522996'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-522997'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-522998'),
  (NULL::uuid, 'Jardim São Geraldo', 'jardim-sao-geraldo', 'V1-D-522999'),
  (NULL::uuid, 'Jardim São Luís', 'jardim-sao-luis', 'V1-D-523000'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-523001'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-523002'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-549450'),
  (NULL::uuid, 'Jardim São Sebastião II', 'jardim-sao-sebastiao-ii', 'V1-D-553753'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-523005'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-523007'),
  (NULL::uuid, 'Jardim Vale Verde II', 'jardim-vale-verde-ii', 'V1-D-523008'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-523006'),
  (NULL::uuid, 'Jardim Vila Real', 'jardim-vila-real', 'V1-D-523009'),
  (NULL::uuid, 'Jardim das Hortências', 'jardim-das-hortencias', 'V1-D-522944'),
  (NULL::uuid, 'Jardim das Rosas', 'jardim-das-rosas', 'V1-D-522945'),
  (NULL::uuid, 'Jardim dos Pioneiros', 'jardim-dos-pioneiros', 'V1-D-522946'),
  (NULL::uuid, 'Montalvão', 'montalvao', 'V1-D-554385'),
  (NULL::uuid, 'Núcleo Bartholomeu Bueno de Miranda', 'nucleo-bartholomeu-bueno-de-miranda', 'V1-D-523010'),
  (NULL::uuid, 'Parque Alexandrina', 'parque-alexandrina', 'V1-D-523011'),
  (NULL::uuid, 'Parque Alto Bela Vista', 'parque-alto-bela-vista', 'V1-D-523012'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-523013'),
  (NULL::uuid, 'Parque Bandeirantes', 'parque-bandeirantes', 'V1-D-523014'),
  (NULL::uuid, 'Parque Castelo Branco', 'parque-castelo-branco', 'V1-D-523015'),
  (NULL::uuid, 'Parque Cedral', 'parque-cedral', 'V1-D-523016'),
  (NULL::uuid, 'Parque Furquim', 'parque-furquim', 'V1-D-523018'),
  (NULL::uuid, 'Parque Higienópolis', 'parque-higienopolis', 'V1-D-523019'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-523020'),
  (NULL::uuid, 'Parque Jabaquara', 'parque-jabaquara', 'V1-D-523021'),
  (NULL::uuid, 'Parque José Rotta', 'parque-jose-rotta', 'V1-D-522920'),
  (NULL::uuid, 'Parque Nova Alvorada', 'parque-nova-alvorada', 'V1-D-523022'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-523023'),
  (NULL::uuid, 'Parque Residencial Araki', 'parque-residencial-araki', 'V1-D-523024'),
  (NULL::uuid, 'Parque Residencial Carandá', 'parque-residencial-caranda', 'V1-D-523025'),
  (NULL::uuid, 'Parque Residencial Damha', 'parque-residencial-damha', 'V1-D-523026'),
  (NULL::uuid, 'Parque Residencial Damha II', 'parque-residencial-damha-ii', 'V1-D-537779'),
  (NULL::uuid, 'Parque Residencial Francisco Belo Galindo', 'parque-residencial-francisco-belo-galindo', 'V1-D-533481'),
  (NULL::uuid, 'Parque Residencial Funada', 'parque-residencial-funada', 'V1-D-533480'),
  (NULL::uuid, 'Parque Residencial Jardins', 'parque-residencial-jardins', 'V1-D-523027'),
  (NULL::uuid, 'Parque Residencial Jarina', 'parque-residencial-jarina', 'V1-D-553752'),
  (NULL::uuid, 'Parque Residencial Mediterrâneo', 'parque-residencial-mediterraneo', 'V1-D-523028'),
  (NULL::uuid, 'Parque Residencial Nosaki', 'parque-residencial-nosaki', 'V1-D-523029'),
  (NULL::uuid, 'Parque Residencial Servantes', 'parque-residencial-servantes', 'V1-D-523031'),
  (NULL::uuid, 'Parque Residencial Servantes II', 'parque-residencial-servantes-ii', 'V1-D-523032'),
  (NULL::uuid, 'Parque Residencial São Lucas', 'parque-residencial-sao-lucas', 'V1-D-523030'),
  (NULL::uuid, 'Parque Residencial Vitória Régia', 'parque-residencial-vitoria-regia', 'V1-D-523033'),
  (NULL::uuid, 'Parque Shiraiwa', 'parque-shiraiwa', 'V1-D-523036'),
  (NULL::uuid, 'Parque São Judas Tadeu', 'parque-sao-judas-tadeu', 'V1-D-523034'),
  (NULL::uuid, 'Parque São Matheus', 'parque-sao-matheus', 'V1-D-523035'),
  (NULL::uuid, 'Parque Watal Ishibashi', 'parque-watal-ishibashi', 'V1-D-523037'),
  (NULL::uuid, 'Parque das Cerejeiras', 'parque-das-cerejeiras', 'V1-D-523017'),
  (NULL::uuid, 'Residencial', 'residencial', 'V1-D-523038'),
  (NULL::uuid, 'Residencial Anita Tiezzi', 'residencial-anita-tiezzi', 'V1-D-523039'),
  (NULL::uuid, 'Residencial Daiane (Montalvão)', 'residencial-daiane-montalvao', 'V1-D-554386'),
  (NULL::uuid, 'Residencial Florenza', 'residencial-florenza', 'V1-D-533483'),
  (NULL::uuid, 'Residencial Green Ville', 'residencial-green-ville', 'V1-D-533484'),
  (NULL::uuid, 'Residencial III Milênio', 'residencial-iii-milenio', 'V1-D-533485'),
  (NULL::uuid, 'Residencial Itapuã', 'residencial-itapua', 'V1-D-548945'),
  (NULL::uuid, 'Residencial Jatobá', 'residencial-jatoba', 'V1-D-1558560'),
  (NULL::uuid, 'Residencial Maré Mansa', 'residencial-mare-mansa', 'V1-D-533486'),
  (NULL::uuid, 'Residencial Monte Carlo', 'residencial-monte-carlo', 'V1-D-533487'),
  (NULL::uuid, 'Residencial Monte Rey', 'residencial-monte-rey', 'V1-D-523040'),
  (NULL::uuid, 'Residencial Pacaembú', 'residencial-pacaembu', 'V1-D-553774'),
  (NULL::uuid, 'Residencial Parque dos Girassóis', 'residencial-parque-dos-girassois', 'V1-D-548709'),
  (NULL::uuid, 'Residencial Portinari', 'residencial-portinari', 'V1-D-553751'),
  (NULL::uuid, 'Residencial Solares', 'residencial-solares', 'V1-D-1558173'),
  (NULL::uuid, 'Residencial São Marcos', 'residencial-sao-marcos', 'V1-D-523042'),
  (NULL::uuid, 'Residencial São Paulo', 'residencial-sao-paulo', 'V1-D-551338'),
  (NULL::uuid, 'Residencial Universitário', 'residencial-universitario', 'V1-D-523043'),
  (NULL::uuid, 'Residencial Vivenda', 'residencial-vivenda', 'V1-D-523044'),
  (NULL::uuid, 'Terras de Imoplan', 'terras-de-imoplan', 'V1-D-554037'),
  (NULL::uuid, 'Vale das Parreiras', 'vale-das-parreiras', 'V1-D-523046'),
  (NULL::uuid, 'Vila Angélica', 'vila-angelica', 'V1-D-523048'),
  (NULL::uuid, 'Vila Aristarcho', 'vila-aristarcho', 'V1-D-523049'),
  (NULL::uuid, 'Vila Aurélio', 'vila-aurelio', 'V1-D-523051'),
  (NULL::uuid, 'Vila Barbeiro', 'vila-barbeiro', 'V1-D-523052'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-523054'),
  (NULL::uuid, 'Vila Boscoli', 'vila-boscoli', 'V1-D-523056'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-523057'),
  (NULL::uuid, 'Vila Centenário', 'vila-centenario', 'V1-D-523058'),
  (NULL::uuid, 'Vila Charlote', 'vila-charlote', 'V1-D-523059'),
  (NULL::uuid, 'Vila Claudia Glória', 'vila-claudia-gloria', 'V1-D-523060'),
  (NULL::uuid, 'Vila Comercial', 'vila-comercial', 'V1-D-523061'),
  (NULL::uuid, 'Vila Coronel Goulart', 'vila-coronel-goulart', 'V1-D-523062'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-523063'),
  (NULL::uuid, 'Vila Delger', 'vila-delger', 'V1-D-523064'),
  (NULL::uuid, 'Vila Dubus', 'vila-dubus', 'V1-D-523066'),
  (NULL::uuid, 'Vila Elizabeth', 'vila-elizabeth', 'V1-D-523067'),
  (NULL::uuid, 'Vila Euclides', 'vila-euclides', 'V1-D-523068'),
  (NULL::uuid, 'Vila Flores', 'vila-flores', 'V1-D-523069'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-523071'),
  (NULL::uuid, 'Vila Furquim', 'vila-furquim', 'V1-D-523072'),
  (NULL::uuid, 'Vila Geni', 'vila-geni', 'V1-D-523073'),
  (NULL::uuid, 'Vila Glória', 'vila-gloria', 'V1-D-523076'),
  (NULL::uuid, 'Vila Guaíra', 'vila-guaira', 'V1-D-523077'),
  (NULL::uuid, 'Vila Haruo Uoya', 'vila-haruo-uoya', 'V1-D-523078'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-523079'),
  (NULL::uuid, 'Vila Iti', 'vila-iti', 'V1-D-523080'),
  (NULL::uuid, 'Vila Jesus', 'vila-jesus', 'V1-D-523081'),
  (NULL::uuid, 'Vila Laíde', 'vila-laide', 'V1-D-523083'),
  (NULL::uuid, 'Vila Lessa', 'vila-lessa', 'V1-D-523084'),
  (NULL::uuid, 'Vila Liberdade', 'vila-liberdade', 'V1-D-523085'),
  (NULL::uuid, 'Vila Luso', 'vila-luso', 'V1-D-523088'),
  (NULL::uuid, 'Vila Líder', 'vila-lider', 'V1-D-523086'),
  (NULL::uuid, 'Vila Lúcia Itada', 'vila-lucia-itada', 'V1-D-523087'),
  (NULL::uuid, 'Vila Machadinho', 'vila-machadinho', 'V1-D-523089'),
  (NULL::uuid, 'Vila Malaman', 'vila-malaman', 'V1-D-523090'),
  (NULL::uuid, 'Vila Marcondes', 'vila-marcondes', 'V1-D-523091'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-523092'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-523093'),
  (NULL::uuid, 'Vila Marina', 'vila-marina', 'V1-D-523094'),
  (NULL::uuid, 'Vila Maristela', 'vila-maristela', 'V1-D-523095'),
  (NULL::uuid, 'Vila Mathilde Vieira', 'vila-mathilde-vieira', 'V1-D-523097'),
  (NULL::uuid, 'Vila Mendes', 'vila-mendes', 'V1-D-523098'),
  (NULL::uuid, 'Vila Mirian', 'vila-mirian', 'V1-D-523100'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-523101'),
  (NULL::uuid, 'Vila Nova Prudente', 'vila-nova-prudente', 'V1-D-523103'),
  (NULL::uuid, 'Vila Ocidental', 'vila-ocidental', 'V1-D-523104'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-523105'),
  (NULL::uuid, 'Vila Oriental', 'vila-oriental', 'V1-D-523106'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-523107'),
  (NULL::uuid, 'Vila Paulo Roberto', 'vila-paulo-roberto', 'V1-D-523108'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-523109'),
  (NULL::uuid, 'Vila Prudente', 'vila-prudente', 'V1-D-523110'),
  (NULL::uuid, 'Vila Rainho', 'vila-rainho', 'V1-D-523111'),
  (NULL::uuid, 'Vila Ramos', 'vila-ramos', 'V1-D-523112'),
  (NULL::uuid, 'Vila Ramos de Freitas', 'vila-ramos-de-freitas', 'V1-D-523113'),
  (NULL::uuid, 'Vila Roberto', 'vila-roberto', 'V1-D-523114'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-523115'),
  (NULL::uuid, 'Vila Rotária "Arch C. Klumph"', 'vila-rotaria-arch-c-klumph', 'V1-D-554491'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-523116'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-523117'),
  (NULL::uuid, 'Vila Santa Tereza', 'vila-santa-tereza', 'V1-D-523118'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-523121'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-523122'),
  (NULL::uuid, 'Vila Tabajara', 'vila-tabajara', 'V1-D-523123'),
  (NULL::uuid, 'Vila Tazitsu', 'vila-tazitsu', 'V1-D-523124'),
  (NULL::uuid, 'Vila Verinha', 'vila-verinha', 'V1-D-523126'),
  (NULL::uuid, 'Vila Yolanda', 'vila-yolanda', 'V1-D-523127'),
  (NULL::uuid, 'Vila do Estádio', 'vila-do-estadio', 'V1-D-523065'),
  (NULL::uuid, 'Vila Áurea', 'vila-aurea', 'V1-D-523050')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Presidente Venceslau/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Presidente Venceslau', 'SP', 'presidente-venceslau', 'V1-C-109533', 3541505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530761')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Promissão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Promissão', 'SP', 'promissao', 'V1-C-109535', 3541604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535660')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quadra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quadra', 'SP', 'quadra', 'V1-C-109537', 3541653, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537659'),
  (NULL::uuid, 'Cruz de Cedro', 'cruz-de-cedro', 'V1-D-494319')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541653
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quatá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quatá', 'SP', 'quata', 'V1-C-109538', 3541703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535825')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Queiroz/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Queiroz', 'SP', 'queiroz', 'V1-C-109539', 3541802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537567')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Queluz/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Queluz', 'SP', 'queluz', 'V1-C-109540', 3541901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535668')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3541901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Quintana/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Quintana', 'SP', 'quintana', 'V1-C-109541', 3542008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535850')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rafard/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rafard', 'SP', 'rafard', 'V1-C-109543', 3542107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535581')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rancharia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rancharia', 'SP', 'rancharia', 'V1-C-109544', 3542206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agisse', 'agisse', 'V1-D-537763'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535826')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Redenção da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Redenção da Serra', 'SP', 'redencao-da-serra', 'V1-C-109546', 3542305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535548')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Regente Feijó/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Regente Feijó', 'SP', 'regente-feijo', 'V1-C-109547', 3542404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535827')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Reginópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Reginópolis', 'SP', 'reginopolis', 'V1-C-109548', 3542503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537568')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Registro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Registro', 'SP', 'registro', 'V1-C-109549', 3542602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Capinzal de Cima', 'capinzal-de-cima', 'V1-D-491966'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530741'),
  (NULL::uuid, 'Vila Cabral', 'vila-cabral', 'V1-D-555566'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-492347')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Restinga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Restinga', 'SP', 'restinga', 'V1-C-109550', 3542701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537569')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeira', 'SP', 'ribeira', 'V1-C-109552', 3542800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535610')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Bonito/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Bonito', 'SP', 'ribeirao-bonito', 'V1-C-109553', 3542909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536786'),
  (NULL::uuid, 'Distrito de Guarapiranga', 'distrito-de-guarapiranga', 'V1-D-537771')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3542909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Branco/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Branco', 'SP', 'ribeirao-branco', 'V1-C-109554', 3543006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campina de Fora', 'campina-de-fora', 'V1-D-544083'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535612'),
  (NULL::uuid, 'Itaboa', 'itaboa', 'V1-D-544082')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Corrente/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Corrente', 'SP', 'ribeirao-corrente', 'V1-C-109555', 3543105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537570')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão do Sul', 'SP', 'ribeirao-do-sul', 'V1-C-109556', 3543204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535622')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão dos Índios/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão dos Índios', 'SP', 'ribeirao-dos-indios', 'V1-C-109557', 3543238, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537946')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543238
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Grande/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Grande', 'SP', 'ribeirao-grande', 'V1-C-109558', 3543253, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537571')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543253
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Pires/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Pires', 'SP', 'ribeirao-pires', 'V1-C-109559', 3543303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aliança', 'alianca', 'V1-D-548725'),
  (NULL::uuid, 'Balneário Palmira', 'balneario-palmira', 'V1-D-492563'),
  (NULL::uuid, 'Barro Branco', 'barro-branco', 'V1-D-548728'),
  (NULL::uuid, 'Bocaina', 'bocaina', 'V1-D-548734'),
  (NULL::uuid, 'Casa Vermelha', 'casa-vermelha', 'V1-D-548748'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-523132'),
  (NULL::uuid, 'Centro Alto', 'centro-alto', 'V1-D-548732'),
  (NULL::uuid, 'Centro de Ouro Fino Paulista', 'centro-de-ouro-fino-paulista', 'V1-D-548747'),
  (NULL::uuid, 'Colônia', 'colonia', 'V1-D-548724'),
  (NULL::uuid, 'Itrapoá', 'itrapoa', 'V1-D-548746'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-556099'),
  (NULL::uuid, 'Jardim Aymoré', 'jardim-aymore', 'V1-D-556100'),
  (NULL::uuid, 'Jardim Caçula', 'jardim-cacula', 'V1-D-491227'),
  (NULL::uuid, 'Jardim Dois Melros', 'jardim-dois-melros', 'V1-D-556101'),
  (NULL::uuid, 'Jardim Itaquera (Santa Luzia)', 'jardim-itaquera-santa-luzia', 'V1-D-523167'),
  (NULL::uuid, 'Jardim Mirante', 'jardim-mirante', 'V1-D-491311'),
  (NULL::uuid, 'Jardim Palmares', 'jardim-palmares', 'V1-D-556103'),
  (NULL::uuid, 'Jardim Petrópolis (Santa Luzia)', 'jardim-petropolis-santa-luzia', 'V1-D-494271'),
  (NULL::uuid, 'Jardim Planteucal', 'jardim-planteucal', 'V1-D-556206'),
  (NULL::uuid, 'Jardim Valentina', 'jardim-valentina', 'V1-D-556203'),
  (NULL::uuid, 'Km 4', 'km-4', 'V1-D-549096'),
  (NULL::uuid, 'Pastoril', 'pastoril', 'V1-D-548727'),
  (NULL::uuid, 'Pilar Velho', 'pilar-velho', 'V1-D-548741'),
  (NULL::uuid, 'Ponte Seca', 'ponte-seca', 'V1-D-548730'),
  (NULL::uuid, 'Pouso Alegre', 'pouso-alegre', 'V1-D-548745'),
  (NULL::uuid, 'Quarta Divisão', 'quarta-divisao', 'V1-D-548742'),
  (NULL::uuid, 'Quarta Divisão (Santa Luzia)', 'quarta-divisao-santa-luzia', 'V1-D-523205'),
  (NULL::uuid, 'Recanto Alegre', 'recanto-alegre', 'V1-D-556171'),
  (NULL::uuid, 'Represa', 'represa', 'V1-D-548731'),
  (NULL::uuid, 'Roncon', 'roncon', 'V1-D-548729'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-530713'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-548740'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-548726'),
  (NULL::uuid, 'Somma', 'somma', 'V1-D-548749'),
  (NULL::uuid, 'Suíssa', 'suissa', 'V1-D-548733'),
  (NULL::uuid, 'São Caetaninho', 'sao-caetaninho', 'V1-D-523212'),
  (NULL::uuid, 'Sítio Paraíso (Santa Luzia)', 'sitio-paraiso-santa-luzia', 'V1-D-523218'),
  (NULL::uuid, 'Sítio do Frances', 'sitio-do-frances', 'V1-D-556205'),
  (NULL::uuid, 'Tanque Caio', 'tanque-caio', 'V1-D-548743'),
  (NULL::uuid, 'Tecelão', 'tecelao', 'V1-D-548744'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-490846'),
  (NULL::uuid, 'Vila Bonita', 'vila-bonita', 'V1-D-492223'),
  (NULL::uuid, 'Vila Guerda', 'vila-guerda', 'V1-D-556102'),
  (NULL::uuid, 'Vila Rica (Santa Luzia)', 'vila-rica-santa-luzia', 'V1-D-523256')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ribeirão Preto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ribeirão Preto', 'SP', 'ribeirao-preto', 'V1-C-109560', 3543402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Adelino Simioni', 'adelino-simioni', 'V1-D-523274'),
  (NULL::uuid, 'Adão do Carmo Leonel', 'adao-do-carmo-leonel', 'V1-D-523273'),
  (NULL::uuid, 'Alphaville', 'alphaville', 'V1-D-556408'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-523275'),
  (NULL::uuid, 'Alto do Ipiranga', 'alto-do-ipiranga', 'V1-D-523276'),
  (NULL::uuid, 'Antônio Marincek', 'antonio-marincek', 'V1-D-523277'),
  (NULL::uuid, 'Avelino Alves Palma', 'avelino-alves-palma', 'V1-D-523278'),
  (NULL::uuid, 'Bom Jesus', 'bom-jesus', 'V1-D-549465'),
  (NULL::uuid, 'Bonfim Paulista', 'bonfim-paulista', 'V1-D-495420'),
  (NULL::uuid, 'Bosque das Colinas', 'bosque-das-colinas', 'V1-D-490803'),
  (NULL::uuid, 'Bosque das Juritis', 'bosque-das-juritis', 'V1-D-546681'),
  (NULL::uuid, 'Boulevard', 'boulevard', 'V1-D-490720'),
  (NULL::uuid, 'Campos Elíseos', 'campos-eliseos', 'V1-D-523279'),
  (NULL::uuid, 'Central Park', 'central-park', 'V1-D-537965'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-523280'),
  (NULL::uuid, 'Chácaras Pedro Corrêa de Carvalho', 'chacaras-pedro-correa-de-carvalho', 'V1-D-523283'),
  (NULL::uuid, 'Chácaras Rio Pardo', 'chacaras-rio-pardo', 'V1-D-523284'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-523285'),
  (NULL::uuid, 'Cidade Universitaria', 'cidade-universitaria', 'V1-D-1557703'),
  (NULL::uuid, 'City Ribeirão', 'city-ribeirao', 'V1-D-523286'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-550817'),
  (NULL::uuid, 'Condo South Garden', 'condo-south-garden', 'V1-D-556777'),
  (NULL::uuid, 'Condominio Jardim Sul - Portaria 2', 'condominio-jardim-sul-portaria-2', 'V1-D-1557654'),
  (NULL::uuid, 'Condominio Pça das Flores', 'condominio-pca-das-flores', 'V1-D-1557655'),
  (NULL::uuid, 'Condomínio Aroeira', 'condominio-aroeira', 'V1-D-555265'),
  (NULL::uuid, 'Condomínio Balneário Recreativa', 'condominio-balneario-recreativa', 'V1-D-523289'),
  (NULL::uuid, 'Condomínio Bella Città', 'condominio-bella-citta', 'V1-D-556495'),
  (NULL::uuid, 'Condomínio Buritis', 'condominio-buritis', 'V1-D-550818'),
  (NULL::uuid, 'Condomínio Chácaras Itambé', 'condominio-chacaras-itambe', 'V1-D-551662'),
  (NULL::uuid, 'Condomínio Colina Verde', 'condominio-colina-verde', 'V1-D-1557651'),
  (NULL::uuid, 'Condomínio Colina do Sabiá', 'condominio-colina-do-sabia', 'V1-D-491592'),
  (NULL::uuid, 'Condomínio Country Village', 'condominio-country-village', 'V1-D-556772'),
  (NULL::uuid, 'Condomínio Garden Ville', 'condominio-garden-ville', 'V1-D-551030'),
  (NULL::uuid, 'Condomínio Guaporé', 'condominio-guapore', 'V1-D-549744'),
  (NULL::uuid, 'Condomínio Guaporé 1', 'condominio-guapore-1', 'V1-D-1557656'),
  (NULL::uuid, 'Condomínio Guaporé 2', 'condominio-guapore-2', 'V1-D-1557657'),
  (NULL::uuid, 'Condomínio Guaporé 3', 'condominio-guapore-3', 'V1-D-1557658'),
  (NULL::uuid, 'Condomínio Milano', 'condominio-milano', 'V1-D-1559817'),
  (NULL::uuid, 'Condomínio Mirante', 'condominio-mirante', 'V1-D-556044'),
  (NULL::uuid, 'Condomínio Ouro Verde', 'condominio-ouro-verde', 'V1-D-491331'),
  (NULL::uuid, 'Condomínio Parque das Figueiras', 'condominio-parque-das-figueiras', 'V1-D-556045'),
  (NULL::uuid, 'Condomínio Portal dos Ipês', 'condominio-portal-dos-ipes', 'V1-D-523292'),
  (NULL::uuid, 'Condomínio Quinta da Alvorada', 'condominio-quinta-da-alvorada', 'V1-D-556046'),
  (NULL::uuid, 'Condomínio Quinta da Boa Vista', 'condominio-quinta-da-boa-vista', 'V1-D-523293'),
  (NULL::uuid, 'Condomínio Recantos do Sul', 'condominio-recantos-do-sul', 'V1-D-556047'),
  (NULL::uuid, 'Condomínio Reserva Imperial', 'condominio-reserva-imperial', 'V1-D-556048'),
  (NULL::uuid, 'Condomínio San Remo', 'condominio-san-remo', 'V1-D-556049'),
  (NULL::uuid, 'Condomínio Santa Genebra', 'condominio-santa-genebra', 'V1-D-556050'),
  (NULL::uuid, 'Condomínio Santa Helena', 'condominio-santa-helena', 'V1-D-491461'),
  (NULL::uuid, 'Condomínio Santa Luiza', 'condominio-santa-luiza', 'V1-D-556051'),
  (NULL::uuid, 'Condomínio Santa Mônica I', 'condominio-santa-monica-i', 'V1-D-556052'),
  (NULL::uuid, 'Condomínio Serra da Canastra', 'condominio-serra-da-canastra', 'V1-D-556053'),
  (NULL::uuid, 'Condomínio Torino', 'condominio-torino', 'V1-D-556054'),
  (NULL::uuid, 'Condomínio Turmalina', 'condominio-turmalina', 'V1-D-556055'),
  (NULL::uuid, 'Condomínio Verona', 'condominio-verona', 'V1-D-556056'),
  (NULL::uuid, 'Condomínio Villa Real', 'condominio-villa-real', 'V1-D-556057'),
  (NULL::uuid, 'Condomínio Villa Victória', 'condominio-villa-victoria', 'V1-D-556771'),
  (NULL::uuid, 'Condomínio Villa de Buenos Aires', 'condominio-villa-de-buenos-aires', 'V1-D-556776'),
  (NULL::uuid, 'Condomínio Village Bandeirantes', 'condominio-village-bandeirantes', 'V1-D-556058'),
  (NULL::uuid, 'Condomínio Village de Françe', 'condominio-village-de-france', 'V1-D-556059'),
  (NULL::uuid, 'Condomínio Vista Alegre', 'condominio-vista-alegre', 'V1-D-551029'),
  (NULL::uuid, 'Condomínio Vista Bela', 'condominio-vista-bela', 'V1-D-556060'),
  (NULL::uuid, 'Condomínio dos Buritis', 'condominio-dos-buritis', 'V1-D-1557652'),
  (NULL::uuid, 'Conjunto Habitacional Jardim das Palmeiras', 'conjunto-habitacional-jardim-das-palmeiras', 'V1-D-523297'),
  (NULL::uuid, 'Conjunto Habitacional Sílvio Passalacqua', 'conjunto-habitacional-silvio-passalacqua', 'V1-D-531006'),
  (NULL::uuid, 'Distrito Empresarial Prefeito Luiz Roberto Jábali', 'distrito-empresarial-prefeito-luiz-roberto-jabali', 'V1-D-542996'),
  (NULL::uuid, 'Dom Bernardo José Mielle', 'dom-bernardo-jose-mielle', 'V1-D-523298'),
  (NULL::uuid, 'Engenheiro Carlos de Lacerda Chaves', 'engenheiro-carlos-de-lacerda-chaves', 'V1-D-531005'),
  (NULL::uuid, 'Esplanada da Estação', 'esplanada-da-estacao', 'V1-D-523299'),
  (NULL::uuid, 'Fazenda Santa Maria', 'fazenda-santa-maria', 'V1-D-556061'),
  (NULL::uuid, 'Geraldo Correia de Carvalho', 'geraldo-correia-de-carvalho', 'V1-D-523301'),
  (NULL::uuid, 'Higienopolis', 'higienopolis', 'V1-D-493780'),
  (NULL::uuid, 'Horto Florestal', 'horto-florestal', 'V1-D-532837'),
  (NULL::uuid, 'Iguatemi', 'iguatemi', 'V1-D-523302'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-523303'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-523304'),
  (NULL::uuid, 'Itanhangá Chácaras de Recreio', 'itanhanga-chacaras-de-recreio', 'V1-D-523305'),
  (NULL::uuid, 'Jamil Seme Cury', 'jamil-seme-cury', 'V1-D-530989'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-523306'),
  (NULL::uuid, 'Jardim Alexandre Balbo', 'jardim-alexandre-balbo', 'V1-D-523307'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-523308'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-493301'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-523309'),
  (NULL::uuid, 'Jardim Antártica', 'jardim-antartica', 'V1-D-523310'),
  (NULL::uuid, 'Jardim Arlindo Laguna', 'jardim-arlindo-laguna', 'V1-D-530984'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-537587'),
  (NULL::uuid, 'Jardim Cadacaam', 'jardim-cadacaam', 'V1-D-523312'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-523313'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-523314'),
  (NULL::uuid, 'Jardim Castelo Branco', 'jardim-castelo-branco', 'V1-D-523315'),
  (NULL::uuid, 'Jardim Cristo Redentor', 'jardim-cristo-redentor', 'V1-D-1557246'),
  (NULL::uuid, 'Jardim Diva Tarlá de Carvalho', 'jardim-diva-tarla-de-carvalho', 'V1-D-523319'),
  (NULL::uuid, 'Jardim Dona Branca Salles', 'jardim-dona-branca-salles', 'V1-D-523321'),
  (NULL::uuid, 'Jardim Doutor Paulo Gomes Romeo', 'jardim-doutor-paulo-gomes-romeo', 'V1-D-551186'),
  (NULL::uuid, 'Jardim Eugênio Mendes Lopes', 'jardim-eugenio-mendes-lopes', 'V1-D-531003'),
  (NULL::uuid, 'Jardim Florestan Fernandes', 'jardim-florestan-fernandes', 'V1-D-523322'),
  (NULL::uuid, 'Jardim Genésio Massaro', 'jardim-genesio-massaro', 'V1-D-553697'),
  (NULL::uuid, 'Jardim Heitor Rigon', 'jardim-heitor-rigon', 'V1-D-523324'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-523325'),
  (NULL::uuid, 'Jardim Herculano Fernandes', 'jardim-herculano-fernandes', 'V1-D-531007'),
  (NULL::uuid, 'Jardim Iara', 'jardim-iara', 'V1-D-523326'),
  (NULL::uuid, 'Jardim Interlagos', 'jardim-interlagos', 'V1-D-523327'),
  (NULL::uuid, 'Jardim Irajá', 'jardim-iraja', 'V1-D-523330'),
  (NULL::uuid, 'Jardim Itaporã', 'jardim-itapora', 'V1-D-523331'),
  (NULL::uuid, 'Jardim Itaú', 'jardim-itau', 'V1-D-523332'),
  (NULL::uuid, 'Jardim Itaú Mirim', 'jardim-itau-mirim', 'V1-D-523333'),
  (NULL::uuid, 'Jardim Jandaia', 'jardim-jandaia', 'V1-D-523334'),
  (NULL::uuid, 'Jardim Javari', 'jardim-javari', 'V1-D-553576'),
  (NULL::uuid, 'Jardim Joaquim Procópio de Araújo Ferraz', 'jardim-joaquim-procopio-de-araujo-ferraz', 'V1-D-523336'),
  (NULL::uuid, 'Jardim José Figueira', 'jardim-jose-figueira', 'V1-D-532838'),
  (NULL::uuid, 'Jardim José Sampaio Júnior', 'jardim-jose-sampaio-junior', 'V1-D-523338'),
  (NULL::uuid, 'Jardim José Wilson Toni', 'jardim-jose-wilson-toni', 'V1-D-553575'),
  (NULL::uuid, 'Jardim Jovino Campos', 'jardim-jovino-campos', 'V1-D-523339'),
  (NULL::uuid, 'Jardim João Rossi', 'jardim-joao-rossi', 'V1-D-523335'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-523340'),
  (NULL::uuid, 'Jardim Jóquei Clube', 'jardim-joquei-clube', 'V1-D-523337'),
  (NULL::uuid, 'Jardim Macedo', 'jardim-macedo', 'V1-D-523342'),
  (NULL::uuid, 'Jardim Manoel Penna', 'jardim-manoel-penna', 'V1-D-523343'),
  (NULL::uuid, 'Jardim Marchesi', 'jardim-marchesi', 'V1-D-523344'),
  (NULL::uuid, 'Jardim Maria Casagrande Lopes (Dona Amália)', 'jardim-maria-casagrande-lopes-dona-amalia', 'V1-D-523345'),
  (NULL::uuid, 'Jardim Maria Goretti', 'jardim-maria-goretti', 'V1-D-523347'),
  (NULL::uuid, 'Jardim Maria de Lourdes', 'jardim-maria-de-lourdes', 'V1-D-549138'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-550902'),
  (NULL::uuid, 'Jardim Mosteiro', 'jardim-mosteiro', 'V1-D-523348'),
  (NULL::uuid, 'Jardim Mário Paiva Arantes', 'jardim-mario-paiva-arantes', 'V1-D-531001'),
  (NULL::uuid, 'Jardim Nova Aliança Sul', 'jardim-nova-alianca-sul', 'V1-D-549296'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-493154'),
  (NULL::uuid, 'Jardim Olhos D´Água', 'jardim-olhos-dagua', 'V1-D-556770'),
  (NULL::uuid, 'Jardim Orestes Lopes de Camargo', 'jardim-orestes-lopes-de-camargo', 'V1-D-523351'),
  (NULL::uuid, 'Jardim Ouro Branco', 'jardim-ouro-branco', 'V1-D-543683'),
  (NULL::uuid, 'Jardim Paiva', 'jardim-paiva', 'V1-D-530990'),
  (NULL::uuid, 'Jardim Palma Travassos', 'jardim-palma-travassos', 'V1-D-531009'),
  (NULL::uuid, 'Jardim Paschoal Innecchi', 'jardim-paschoal-innecchi', 'V1-D-523353'),
  (NULL::uuid, 'Jardim Patriarca', 'jardim-patriarca', 'V1-D-523354'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-523355'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-523356'),
  (NULL::uuid, 'Jardim Pedra Branca', 'jardim-pedra-branca', 'V1-D-549195'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-523357'),
  (NULL::uuid, 'Jardim Porto Seguro', 'jardim-porto-seguro', 'V1-D-543681'),
  (NULL::uuid, 'Jardim Procópio', 'jardim-procopio', 'V1-D-1557704'),
  (NULL::uuid, 'Jardim Professor Antônio Palocci', 'jardim-professor-antonio-palocci', 'V1-D-549093'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-530976'),
  (NULL::uuid, 'Jardim Recreio', 'jardim-recreio', 'V1-D-523358'),
  (NULL::uuid, 'Jardim Roberto Benedetti', 'jardim-roberto-benedetti', 'V1-D-523359'),
  (NULL::uuid, 'Jardim Saint Gerard', 'jardim-saint-gerard', 'V1-D-550454'),
  (NULL::uuid, 'Jardim Salgado Filho', 'jardim-salgado-filho', 'V1-D-523360'),
  (NULL::uuid, 'Jardim San Marco', 'jardim-san-marco', 'V1-D-491591'),
  (NULL::uuid, 'Jardim Santa Cecilia', 'jardim-santa-cecilia', 'V1-D-1557554'),
  (NULL::uuid, 'Jardim Santa Ângela', 'jardim-santa-angela', 'V1-D-554119'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-523365'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-523362'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-523363'),
  (NULL::uuid, 'Jardim Zara', 'jardim-zara', 'V1-D-523367'),
  (NULL::uuid, 'Jardim das Mansões', 'jardim-das-mansoes', 'V1-D-523316'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-523318'),
  (NULL::uuid, 'Jardim do Trevo', 'jardim-do-trevo', 'V1-D-523320'),
  (NULL::uuid, 'Jardim dos Gerânios', 'jardim-dos-geranios', 'V1-D-550819'),
  (NULL::uuid, 'Jardim dos Hibiscos', 'jardim-dos-hibiscos', 'V1-D-550820'),
  (NULL::uuid, 'Jardim Ângelo Jurca', 'jardim-angelo-jurca', 'V1-D-551042'),
  (NULL::uuid, 'José Sampaio', 'jose-sampaio', 'V1-D-1557702'),
  (NULL::uuid, 'La Bourgogne Saint Gérard', 'la-bourgogne-saint-gerard', 'V1-D-1557648'),
  (NULL::uuid, 'La Bretagne Saint Gérard', 'la-bretagne-saint-gerard', 'V1-D-1557650'),
  (NULL::uuid, 'La Provence Saint Gérard', 'la-provence-saint-gerard', 'V1-D-1557649'),
  (NULL::uuid, 'Les Alpes Saint Gérard', 'les-alpes-saint-gerard', 'V1-D-1557653'),
  (NULL::uuid, 'Mirante Sur', 'mirante-sur', 'V1-D-1557660'),
  (NULL::uuid, 'Nova Aliança', 'nova-alianca', 'V1-D-530975'),
  (NULL::uuid, 'Nova Ribeirânia', 'nova-ribeirania', 'V1-D-523368'),
  (NULL::uuid, 'Núcleo São Luís', 'nucleo-sao-luis', 'V1-D-523369'),
  (NULL::uuid, 'Núcleo Vida Nova', 'nucleo-vida-nova', 'V1-D-542994'),
  (NULL::uuid, 'Parque Anhangüera', 'parque-anhanguera', 'V1-D-523370'),
  (NULL::uuid, 'Parque Industrial Avelino Alves Palma', 'parque-industrial-avelino-alves-palma', 'V1-D-523379'),
  (NULL::uuid, 'Parque Industrial Coronel Quito Junqueira', 'parque-industrial-coronel-quito-junqueira', 'V1-D-523380'),
  (NULL::uuid, 'Parque Industrial Lagoinha', 'parque-industrial-lagoinha', 'V1-D-555261'),
  (NULL::uuid, 'Parque Industrial Tanquinho', 'parque-industrial-tanquinho', 'V1-D-523382'),
  (NULL::uuid, 'Parque Residencial Cidade Universitária', 'parque-residencial-cidade-universitaria', 'V1-D-523384'),
  (NULL::uuid, 'Parque Residencial Cândido Portinari', 'parque-residencial-candido-portinari', 'V1-D-523383'),
  (NULL::uuid, 'Parque Residencial Emir Garcia', 'parque-residencial-emir-garcia', 'V1-D-530994'),
  (NULL::uuid, 'Parque Residencial Lagoinha', 'parque-residencial-lagoinha', 'V1-D-523381'),
  (NULL::uuid, 'Parque Ribeirão Preto', 'parque-ribeirao-preto', 'V1-D-523385'),
  (NULL::uuid, 'Parque São Sebastião', 'parque-sao-sebastiao', 'V1-D-523386'),
  (NULL::uuid, 'Parque das Andorinhas', 'parque-das-andorinhas', 'V1-D-523372'),
  (NULL::uuid, 'Parque das Figueiras', 'parque-das-figueiras', 'V1-D-523373'),
  (NULL::uuid, 'Parque das Oliveiras', 'parque-das-oliveiras', 'V1-D-531008'),
  (NULL::uuid, 'Parque dos Bandeirantes', 'parque-dos-bandeirantes', 'V1-D-523374'),
  (NULL::uuid, 'Parque dos Flamboyans', 'parque-dos-flamboyans', 'V1-D-523375'),
  (NULL::uuid, 'Parque dos Lagos', 'parque-dos-lagos', 'V1-D-523376'),
  (NULL::uuid, 'Parque dos Pinus', 'parque-dos-pinus', 'V1-D-523377'),
  (NULL::uuid, 'Parque dos Sabiás', 'parque-dos-sabias', 'V1-D-543662'),
  (NULL::uuid, 'Planalto Verde', 'planalto-verde', 'V1-D-523387'),
  (NULL::uuid, 'Portal do Alto', 'portal-do-alto', 'V1-D-530983'),
  (NULL::uuid, 'Presidente Dutra', 'presidente-dutra', 'V1-D-523388'),
  (NULL::uuid, 'Presidente Médici', 'presidente-medici', 'V1-D-523389'),
  (NULL::uuid, 'Quinta da Alvorada', 'quinta-da-alvorada', 'V1-D-491332'),
  (NULL::uuid, 'Quinta da Primavera', 'quinta-da-primavera', 'V1-D-556289'),
  (NULL::uuid, 'Quintas de São José', 'quintas-de-sao-jose', 'V1-D-556641'),
  (NULL::uuid, 'Quintino Facci I', 'quintino-facci-i', 'V1-D-523390'),
  (NULL::uuid, 'Quintino Facci II', 'quintino-facci-ii', 'V1-D-523391'),
  (NULL::uuid, 'Recanto das Palmeiras', 'recanto-das-palmeiras', 'V1-D-549474'),
  (NULL::uuid, 'Recreio Anhangüera', 'recreio-anhanguera', 'V1-D-523394'),
  (NULL::uuid, 'Recreio Internacional', 'recreio-internacional', 'V1-D-523396'),
  (NULL::uuid, 'Recreio das Acácias', 'recreio-das-acacias', 'V1-D-523395'),
  (NULL::uuid, 'República', 'republica', 'V1-D-523397'),
  (NULL::uuid, 'Reserva Macaúba', 'reserva-macauba', 'V1-D-1561302'),
  (NULL::uuid, 'Reserva Sul Resort', 'reserva-sul-resort', 'V1-D-1557659'),
  (NULL::uuid, 'Reserva do Sul', 'reserva-do-sul', 'V1-D-556062'),
  (NULL::uuid, 'Residencial Bela Vista', 'residencial-bela-vista', 'V1-D-556774'),
  (NULL::uuid, 'Residencial Borda da Mata', 'residencial-borda-da-mata', 'V1-D-556773'),
  (NULL::uuid, 'Residencial Bugainville', 'residencial-bugainville', 'V1-D-556775'),
  (NULL::uuid, 'Residencial Doutor Rubem Cione', 'residencial-doutor-rubem-cione', 'V1-D-549730'),
  (NULL::uuid, 'Residencial Flórida', 'residencial-florida', 'V1-D-523400'),
  (NULL::uuid, 'Residencial Greenville', 'residencial-greenville', 'V1-D-550491'),
  (NULL::uuid, 'Residencial Jatobá', 'residencial-jatoba', 'V1-D-550490'),
  (NULL::uuid, 'Residencial Jequitibá', 'residencial-jequitiba', 'V1-D-550492'),
  (NULL::uuid, 'Residencial Léo Gomes de Moraes', 'residencial-leo-gomes-de-moraes', 'V1-D-542995'),
  (NULL::uuid, 'Residencial Morro do Ipê', 'residencial-morro-do-ipe', 'V1-D-543682'),
  (NULL::uuid, 'Residencial Parque dos Servidores', 'residencial-parque-dos-servidores', 'V1-D-523401'),
  (NULL::uuid, 'Residencial das Américas', 'residencial-das-americas', 'V1-D-523398'),
  (NULL::uuid, 'Residencial e Comercial Palmares', 'residencial-e-comercial-palmares', 'V1-D-523399'),
  (NULL::uuid, 'Ribeirânia', 'ribeirania', 'V1-D-523402'),
  (NULL::uuid, 'Ribeirão Verde', 'ribeirao-verde', 'V1-D-493153'),
  (NULL::uuid, 'Royal Park', 'royal-park', 'V1-D-495419'),
  (NULL::uuid, 'Santa Cruz do José Jacques', 'santa-cruz-do-jose-jacques', 'V1-D-523403'),
  (NULL::uuid, 'Santa Genebra', 'santa-genebra', 'V1-D-1557555'),
  (NULL::uuid, 'Solar Boa Vista', 'solar-boa-vista', 'V1-D-523404'),
  (NULL::uuid, 'Sumarezinho', 'sumarezinho', 'V1-D-523405'),
  (NULL::uuid, 'Valentina Figueiredo', 'valentina-figueiredo', 'V1-D-523406'),
  (NULL::uuid, 'Vila Abranches', 'vila-abranches', 'V1-D-523407'),
  (NULL::uuid, 'Vila Albertina', 'vila-albertina', 'V1-D-523408'),
  (NULL::uuid, 'Vila Amélia', 'vila-amelia', 'V1-D-523409'),
  (NULL::uuid, 'Vila Ana Maria', 'vila-ana-maria', 'V1-D-523410'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-523412'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-523413'),
  (NULL::uuid, 'Vila Elisa', 'vila-elisa', 'V1-D-523415'),
  (NULL::uuid, 'Vila Guiomar', 'vila-guiomar', 'V1-D-523417'),
  (NULL::uuid, 'Vila Hípica', 'vila-hipica', 'V1-D-493152'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-523419'),
  (NULL::uuid, 'Vila Maria Luiza', 'vila-maria-luiza', 'V1-D-523420'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-523421'),
  (NULL::uuid, 'Vila Monte Alegre', 'vila-monte-alegre', 'V1-D-523422'),
  (NULL::uuid, 'Vila Pompéia', 'vila-pompeia', 'V1-D-523425'),
  (NULL::uuid, 'Vila Recreio', 'vila-recreio', 'V1-D-553646'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-1557556'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-556200'),
  (NULL::uuid, 'Vila Seixas', 'vila-seixas', 'V1-D-523427'),
  (NULL::uuid, 'Vila Tamandaré', 'vila-tamandare', 'V1-D-523428'),
  (NULL::uuid, 'Vila Tibério', 'vila-tiberio', 'V1-D-523429'),
  (NULL::uuid, 'Vila Virgínia', 'vila-virginia', 'V1-D-523430'),
  (NULL::uuid, 'Vila do Golf', 'vila-do-golf', 'V1-D-549297')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Riversul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Riversul', 'SP', 'riversul', 'V1-C-109570', 3543501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535613')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rifaina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rifaina', 'SP', 'rifaina', 'V1-C-109563', 3543600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537572')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rincão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rincão', 'SP', 'rincao', 'V1-C-109564', 3543709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536784'),
  (NULL::uuid, 'Taquaral', 'taquaral', 'V1-D-537931')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rinópolis', 'SP', 'rinopolis', 'V1-C-109565', 3543808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535670')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Claro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Claro', 'SP', 'rio-claro', 'V1-C-109566', 3543907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto do Santana', 'alto-do-santana', 'V1-D-523431'),
  (NULL::uuid, 'Batovi', 'batovi', 'V1-D-523432'),
  (NULL::uuid, 'Benjamim de Castro', 'benjamim-de-castro', 'V1-D-533304'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-523434'),
  (NULL::uuid, 'Chácara Bom Retiro', 'chacara-bom-retiro', 'V1-D-523437'),
  (NULL::uuid, 'Chácara Lusa', 'chacara-lusa', 'V1-D-523438'),
  (NULL::uuid, 'Chácara Rupiara', 'chacara-rupiara', 'V1-D-555217'),
  (NULL::uuid, 'Cidade Claret', 'cidade-claret', 'V1-D-523439'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-523440'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-523441'),
  (NULL::uuid, 'Conjunto Habitacional Arco-Íris (Cecap)', 'conjunto-habitacional-arco-iris-cecap', 'V1-D-523443'),
  (NULL::uuid, 'Conjunto Habitacional de Interesse Social Rio Claro H', 'conjunto-habitacional-de-interesse-social-rio-claro-h', 'V1-D-549749'),
  (NULL::uuid, 'Conjunto Residencial Vila Verde', 'conjunto-residencial-vila-verde', 'V1-D-523445'),
  (NULL::uuid, 'Consolação', 'consolacao', 'V1-D-523446'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-523531'),
  (NULL::uuid, 'Estádio', 'estadio', 'V1-D-523447'),
  (NULL::uuid, 'Granja Regina', 'granja-regina', 'V1-D-523449'),
  (NULL::uuid, 'Jardim A Karan', 'jardim-a-karan', 'V1-D-523450'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-523452'),
  (NULL::uuid, 'Jardim Anhangüera', 'jardim-anhanguera', 'V1-D-523453'),
  (NULL::uuid, 'Jardim Araucaria', 'jardim-araucaria', 'V1-D-533302'),
  (NULL::uuid, 'Jardim Azul', 'jardim-azul', 'V1-D-523454'),
  (NULL::uuid, 'Jardim Bandeirante (COHAB)', 'jardim-bandeirante-cohab', 'V1-D-523455'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-523456'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-523457'),
  (NULL::uuid, 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'V1-D-523458'),
  (NULL::uuid, 'Jardim Brasília II', 'jardim-brasilia-ii', 'V1-D-533305'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-523459'),
  (NULL::uuid, 'Jardim Cherveson', 'jardim-cherveson', 'V1-D-523460'),
  (NULL::uuid, 'Jardim Cidade Azul', 'jardim-cidade-azul', 'V1-D-523461'),
  (NULL::uuid, 'Jardim Claret', 'jardim-claret', 'V1-D-523462'),
  (NULL::uuid, 'Jardim Conduta', 'jardim-conduta', 'V1-D-523463'),
  (NULL::uuid, 'Jardim Donângela', 'jardim-donangela', 'V1-D-523469'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-523470'),
  (NULL::uuid, 'Jardim Figueira', 'jardim-figueira', 'V1-D-551052'),
  (NULL::uuid, 'Jardim Floridiana', 'jardim-floridiana', 'V1-D-523471'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-523472'),
  (NULL::uuid, 'Jardim Guanabara II', 'jardim-guanabara-ii', 'V1-D-553713'),
  (NULL::uuid, 'Jardim Hipódromo', 'jardim-hipodromo', 'V1-D-553562'),
  (NULL::uuid, 'Jardim INOCOOP', 'jardim-inocoop', 'V1-D-523475'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-523474'),
  (NULL::uuid, 'Jardim Ipanema (Expansão)', 'jardim-ipanema-expansao', 'V1-D-523476'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-543596'),
  (NULL::uuid, 'Jardim Kennedy', 'jardim-kennedy', 'V1-D-523477'),
  (NULL::uuid, 'Jardim Leblon', 'jardim-leblon', 'V1-D-550482'),
  (NULL::uuid, 'Jardim Maria Cristina', 'jardim-maria-cristina', 'V1-D-523478'),
  (NULL::uuid, 'Jardim Matheus Maniero', 'jardim-matheus-maniero', 'V1-D-523479'),
  (NULL::uuid, 'Jardim Mirassol', 'jardim-mirassol', 'V1-D-523480'),
  (NULL::uuid, 'Jardim Nova Rio Claro', 'jardim-nova-rio-claro', 'V1-D-523482'),
  (NULL::uuid, 'Jardim Nova Veneza', 'jardim-nova-veneza', 'V1-D-523483'),
  (NULL::uuid, 'Jardim Novo', 'jardim-novo', 'V1-D-523484'),
  (NULL::uuid, 'Jardim Novo II', 'jardim-novo-ii', 'V1-D-523486'),
  (NULL::uuid, 'Jardim Olinda', 'jardim-olinda', 'V1-D-523487'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-523488'),
  (NULL::uuid, 'Jardim Parque Residencial', 'jardim-parque-residencial', 'V1-D-523490'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-523491'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-523492'),
  (NULL::uuid, 'Jardim Portugal', 'jardim-portugal', 'V1-D-523493'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-523494'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-533303'),
  (NULL::uuid, 'Jardim Progresso II', 'jardim-progresso-ii', 'V1-D-553528'),
  (NULL::uuid, 'Jardim Quitandinha', 'jardim-quitandinha', 'V1-D-523495'),
  (NULL::uuid, 'Jardim Residencial Copacabana', 'jardim-residencial-copacabana', 'V1-D-523496'),
  (NULL::uuid, 'Jardim Residencial San Marino', 'jardim-residencial-san-marino', 'V1-D-549449'),
  (NULL::uuid, 'Jardim Residencial Santa Eliza', 'jardim-residencial-santa-eliza', 'V1-D-523498'),
  (NULL::uuid, 'Jardim Residencial São José', 'jardim-residencial-sao-jose', 'V1-D-523499'),
  (NULL::uuid, 'Jardim Residencial das Palmeiras', 'jardim-residencial-das-palmeiras', 'V1-D-523497'),
  (NULL::uuid, 'Jardim Rio Claro', 'jardim-rio-claro', 'V1-D-523500'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-523502'),
  (NULL::uuid, 'Jardim Sigal', 'jardim-sigal', 'V1-D-523508'),
  (NULL::uuid, 'Jardim São Caetano', 'jardim-sao-caetano', 'V1-D-523503'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-523505'),
  (NULL::uuid, 'Jardim São Paulo II', 'jardim-sao-paulo-ii', 'V1-D-523506'),
  (NULL::uuid, 'Jardim Vilage', 'jardim-vilage', 'V1-D-523510'),
  (NULL::uuid, 'Jardim Wenzel', 'jardim-wenzel', 'V1-D-523511'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-523465'),
  (NULL::uuid, 'Jardim do Horto', 'jardim-do-horto', 'V1-D-554473'),
  (NULL::uuid, 'Loteamento Fontes e Bosques Alam Grei', 'loteamento-fontes-e-bosques-alam-grei', 'V1-D-550540'),
  (NULL::uuid, 'Loteamento Porto Fino', 'loteamento-porto-fino', 'V1-D-554572'),
  (NULL::uuid, 'Loteamento Residencial Bosques de Rio Claro', 'loteamento-residencial-bosques-de-rio-claro', 'V1-D-555216'),
  (NULL::uuid, 'Município', 'municipio', 'V1-D-523512'),
  (NULL::uuid, 'Novo Jardim Wenzel', 'novo-jardim-wenzel', 'V1-D-523513'),
  (NULL::uuid, 'Parque Flórida', 'parque-florida', 'V1-D-555363'),
  (NULL::uuid, 'Parque Industrial Margarete', 'parque-industrial-margarete', 'V1-D-553395'),
  (NULL::uuid, 'Parque Mãe Preta', 'parque-mae-preta', 'V1-D-523517'),
  (NULL::uuid, 'Parque Residencial Brasília', 'parque-residencial-brasilia', 'V1-D-523518'),
  (NULL::uuid, 'Parque São Conrado', 'parque-sao-conrado', 'V1-D-523519'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-523520'),
  (NULL::uuid, 'Parque Universitário', 'parque-universitario', 'V1-D-523521'),
  (NULL::uuid, 'Parque das Indústrias', 'parque-das-industrias', 'V1-D-523515'),
  (NULL::uuid, 'Parque dos Eucalíptos', 'parque-dos-eucaliptos', 'V1-D-523516'),
  (NULL::uuid, 'Recanto Paraíso', 'recanto-paraiso', 'V1-D-523522'),
  (NULL::uuid, 'Recreio das Águas Claras', 'recreio-das-aguas-claras', 'V1-D-523442'),
  (NULL::uuid, 'Residencial Campestre Vila Rica', 'residencial-campestre-vila-rica', 'V1-D-523524'),
  (NULL::uuid, 'Residencial Florença', 'residencial-florenca', 'V1-D-523526'),
  (NULL::uuid, 'Residencial das Flores', 'residencial-das-flores', 'V1-D-523525'),
  (NULL::uuid, 'Residencial dos Bosques', 'residencial-dos-bosques', 'V1-D-543595'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-490608'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-554833'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-523528'),
  (NULL::uuid, 'Saúde', 'saude', 'V1-D-523530'),
  (NULL::uuid, 'Vila Alemã', 'vila-alema', 'V1-D-523532'),
  (NULL::uuid, 'Vila Anhangüera', 'vila-anhanguera', 'V1-D-523533'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-523534'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-523535'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-523536'),
  (NULL::uuid, 'Vila Elizabeth (BNH)', 'vila-elizabeth-bnh', 'V1-D-523538'),
  (NULL::uuid, 'Vila Indaiá', 'vila-indaia', 'V1-D-523540'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-523541'),
  (NULL::uuid, 'Vila Martins', 'vila-martins', 'V1-D-523542'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-523543'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-523544'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-523545'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-523546'),
  (NULL::uuid, 'Vila Saibreiro', 'vila-saibreiro', 'V1-D-523547'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-523548'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-523549'),
  (NULL::uuid, 'Vila São Miguel', 'vila-sao-miguel', 'V1-D-523551'),
  (NULL::uuid, 'Vila do Rádio', 'vila-do-radio', 'V1-D-523537')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3543907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio das Pedras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio das Pedras', 'SP', 'rio-das-pedras', 'V1-C-109567', 3544004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535658'),
  (NULL::uuid, 'Recanto Universitário', 'recanto-universitario', 'V1-D-490840'),
  (NULL::uuid, 'Residencial Bom Jardim', 'residencial-bom-jardim', 'V1-D-490945'),
  (NULL::uuid, 'Residencial Doutor Jorge Coury', 'residencial-doutor-jorge-coury', 'V1-D-490675'),
  (NULL::uuid, 'Santa Maria', 'santa-maria', 'V1-D-498921'),
  (NULL::uuid, 'São Cristovão II', 'sao-cristovao-ii', 'V1-D-490944')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rio Grande da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rio Grande da Serra', 'SP', 'rio-grande-da-serra', 'V1-C-109568', 3544103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496346'),
  (NULL::uuid, 'Vila Figueredo', 'vila-figueredo', 'V1-D-531717'),
  (NULL::uuid, 'Vila Nova Califórnia', 'vila-nova-california', 'V1-D-556202')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Riolândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Riolândia', 'SP', 'riolandia', 'V1-C-109569', 3544202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535735'),
  (NULL::uuid, 'Penitenciária', 'penitenciaria', 'V1-D-553289')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rosana/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rosana', 'SP', 'rosana', 'V1-C-109573', 3544251, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535884')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544251
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Roseira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Roseira', 'SP', 'roseira', 'V1-C-109574', 3544301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535549'),
  (NULL::uuid, 'Parque das Rosas', 'parque-das-rosas', 'V1-D-553567')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rubiácea/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rubiácea', 'SP', 'rubiacea', 'V1-C-109575', 3544400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Caramuru', 'caramuru', 'V1-D-537938'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535851')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Rubinéia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Rubinéia', 'SP', 'rubineia', 'V1-C-109577', 3544509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535767')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sabino/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sabino', 'SP', 'sabino', 'V1-C-109580', 3544608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535741')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sagres/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sagres', 'SP', 'sagres', 'V1-C-109581', 3544707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535853')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sales/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sales', 'SP', 'sales', 'V1-C-109582', 3544806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496340'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-537573')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sales Oliveira/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sales Oliveira', 'SP', 'sales-oliveira', 'V1-C-109583', 3544905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537575')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3544905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salesópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salesópolis', 'SP', 'salesopolis', 'V1-C-109584', 3545001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530766')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salmourão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salmourão', 'SP', 'salmourao', 'V1-C-109585', 3545100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535854')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Saltinho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Saltinho', 'SP', 'saltinho', 'V1-C-109586', 3545159, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537576'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-490883')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545159
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto', 'SP', 'salto', 'V1-C-109587', 3545209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alta Vista', 'alta-vista', 'V1-D-494819'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-523552'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-523553'),
  (NULL::uuid, 'Buru', 'buru', 'V1-D-523554'),
  (NULL::uuid, 'Canjica', 'canjica', 'V1-D-551825'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-523555'),
  (NULL::uuid, 'Cesário Loate', 'cesario-loate', 'V1-D-523556'),
  (NULL::uuid, 'Chácara Araújo', 'chacara-araujo', 'V1-D-523557'),
  (NULL::uuid, 'Chácara Halter', 'chacara-halter', 'V1-D-523558'),
  (NULL::uuid, 'Chácara Iracema', 'chacara-iracema', 'V1-D-523559'),
  (NULL::uuid, 'Chácara Maracajás', 'chacara-maracajas', 'V1-D-523560'),
  (NULL::uuid, 'Condomínio Fechado Hermenegildo Milioni', 'condominio-fechado-hermenegildo-milioni', 'V1-D-523561'),
  (NULL::uuid, 'Condomínio Fechado Piccolo Paese', 'condominio-fechado-piccolo-paese', 'V1-D-523562'),
  (NULL::uuid, 'Condomínio Fechado Village Haras São Luiz', 'condominio-fechado-village-haras-sao-luiz', 'V1-D-523563'),
  (NULL::uuid, 'Condomínio Fechado Village Haras São Luiz II', 'condominio-fechado-village-haras-sao-luiz-ii', 'V1-D-523564'),
  (NULL::uuid, 'Condomínio Mirante dos Ipês', 'condominio-mirante-dos-ipes', 'V1-D-491949'),
  (NULL::uuid, 'Condomínio Monte Belo', 'condominio-monte-belo', 'V1-D-523566'),
  (NULL::uuid, 'Condomínio Terras Romanas', 'condominio-terras-romanas', 'V1-D-491575'),
  (NULL::uuid, 'Condomínio Terras de Santa Izabel', 'condominio-terras-de-santa-izabel', 'V1-D-491205'),
  (NULL::uuid, 'Condomínio Village Moutonnée', 'condominio-village-moutonnee', 'V1-D-492388'),
  (NULL::uuid, 'Condomínio Zuleika Jabour', 'condominio-zuleika-jabour', 'V1-D-523565'),
  (NULL::uuid, 'Conjunto Habitacional Monte Pascoal', 'conjunto-habitacional-monte-pascoal', 'V1-D-533597'),
  (NULL::uuid, 'Conjunto Residencial Vilas D''Icaraí', 'conjunto-residencial-vilas-dicarai', 'V1-D-1557913'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-523567'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-523568'),
  (NULL::uuid, 'Distrito Industrial do Lageado', 'distrito-industrial-do-lageado', 'V1-D-550904'),
  (NULL::uuid, 'Distrito Industrial dos Bandeirantes', 'distrito-industrial-dos-bandeirantes', 'V1-D-555821'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-523569'),
  (NULL::uuid, 'Estância da Colina', 'estancia-da-colina', 'V1-D-523570'),
  (NULL::uuid, 'Guaraú', 'guarau', 'V1-D-523571'),
  (NULL::uuid, 'Guaraú II', 'guarau-ii', 'V1-D-534315'),
  (NULL::uuid, 'Haras Paineiras', 'haras-paineiras', 'V1-D-523572'),
  (NULL::uuid, 'Itapecerica', 'itapecerica', 'V1-D-523573'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-533598'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-523574'),
  (NULL::uuid, 'Jardim Arco-Íris', 'jardim-arco-iris', 'V1-D-533599'),
  (NULL::uuid, 'Jardim Arquidiocesano', 'jardim-arquidiocesano', 'V1-D-523575'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-523576'),
  (NULL::uuid, 'Jardim Barcella', 'jardim-barcella', 'V1-D-523577'),
  (NULL::uuid, 'Jardim Bom Retiro', 'jardim-bom-retiro', 'V1-D-523579'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-523580'),
  (NULL::uuid, 'Jardim Buru', 'jardim-buru', 'V1-D-523581'),
  (NULL::uuid, 'Jardim Celani', 'jardim-celani', 'V1-D-523582'),
  (NULL::uuid, 'Jardim Celani II', 'jardim-celani-ii', 'V1-D-523583'),
  (NULL::uuid, 'Jardim D''Icaraí', 'jardim-dicarai', 'V1-D-523616'),
  (NULL::uuid, 'Jardim Donalísio', 'jardim-donalisio', 'V1-D-523590'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-533600'),
  (NULL::uuid, 'Jardim Elizabeth', 'jardim-elizabeth', 'V1-D-523591'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-523592'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-1559775'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-523593'),
  (NULL::uuid, 'Jardim Itaguaçu', 'jardim-itaguacu', 'V1-D-523594'),
  (NULL::uuid, 'Jardim Izaura Maria', 'jardim-izaura-maria', 'V1-D-523595'),
  (NULL::uuid, 'Jardim Jambeiro', 'jardim-jambeiro', 'V1-D-1557434'),
  (NULL::uuid, 'Jardim Maria José', 'jardim-maria-jose', 'V1-D-523596'),
  (NULL::uuid, 'Jardim Marília', 'jardim-marilia', 'V1-D-523597'),
  (NULL::uuid, 'Jardim Municipal', 'jardim-municipal', 'V1-D-523598'),
  (NULL::uuid, 'Jardim Nair Maria', 'jardim-nair-maria', 'V1-D-550246'),
  (NULL::uuid, 'Jardim Nova Era', 'jardim-nova-era', 'V1-D-523599'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-552806'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-523600'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-533601'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-523601'),
  (NULL::uuid, 'Jardim Saltense', 'jardim-saltense', 'V1-D-523602'),
  (NULL::uuid, 'Jardim Saltense II', 'jardim-saltense-ii', 'V1-D-554729'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-523603'),
  (NULL::uuid, 'Jardim Santa Efigênia', 'jardim-santa-efigenia', 'V1-D-533603'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-523605'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-533604'),
  (NULL::uuid, 'Jardim Santa Marta III', 'jardim-santa-marta-iii', 'V1-D-555974'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-543463'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-523606'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-523607'),
  (NULL::uuid, 'Jardim Santo Inácio', 'jardim-santo-inacio', 'V1-D-523608'),
  (NULL::uuid, 'Jardim Sevilha', 'jardim-sevilha', 'V1-D-523612'),
  (NULL::uuid, 'Jardim Soberano', 'jardim-soberano', 'V1-D-550049'),
  (NULL::uuid, 'Jardim Sol D''Icaraí', 'jardim-sol-dicarai', 'V1-D-543464'),
  (NULL::uuid, 'Jardim Sontag', 'jardim-sontag', 'V1-D-523613'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-523610'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-523611'),
  (NULL::uuid, 'Jardim Três Marias', 'jardim-tres-marias', 'V1-D-523614'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-523615'),
  (NULL::uuid, 'Jardim da Cidade', 'jardim-da-cidade', 'V1-D-523584'),
  (NULL::uuid, 'Jardim da Cidade II', 'jardim-da-cidade-ii', 'V1-D-523585'),
  (NULL::uuid, 'Jardim da Cidade III', 'jardim-da-cidade-iii', 'V1-D-523586'),
  (NULL::uuid, 'Jardim da Cidade IV', 'jardim-da-cidade-iv', 'V1-D-523587'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-523588'),
  (NULL::uuid, 'Jardim do Divino', 'jardim-do-divino', 'V1-D-523589'),
  (NULL::uuid, 'Joana Leite', 'joana-leite', 'V1-D-549464'),
  (NULL::uuid, 'João Jabour', 'joao-jabour', 'V1-D-553832'),
  (NULL::uuid, 'Julio Ustrito', 'julio-ustrito', 'V1-D-550039'),
  (NULL::uuid, 'Lajeado', 'lajeado', 'V1-D-523617'),
  (NULL::uuid, 'Loteamento Alberto Cintra Filho', 'loteamento-alberto-cintra-filho', 'V1-D-523618'),
  (NULL::uuid, 'Loteamento Santa Edwiges', 'loteamento-santa-edwiges', 'V1-D-553696'),
  (NULL::uuid, 'Loteamento Terras de São Pedro e São Paulo', 'loteamento-terras-de-sao-pedro-e-sao-paulo', 'V1-D-533605'),
  (NULL::uuid, 'Micai', 'micai', 'V1-D-549413'),
  (NULL::uuid, 'Nossa Senhora do Monte Serrat', 'nossa-senhora-do-monte-serrat', 'V1-D-523619'),
  (NULL::uuid, 'Núcleo Industrial Alert', 'nucleo-industrial-alert', 'V1-D-533606'),
  (NULL::uuid, 'Olaria', 'olaria', 'V1-D-549127'),
  (NULL::uuid, 'Palmeiras Imperiais', 'palmeiras-imperiais', 'V1-D-495087'),
  (NULL::uuid, 'Parque Residencial Rondon', 'parque-residencial-rondon', 'V1-D-523621'),
  (NULL::uuid, 'Pedregulho', 'pedregulho', 'V1-D-523622'),
  (NULL::uuid, 'Portal dos Bandeirantes Salto', 'portal-dos-bandeirantes-salto', 'V1-D-1557430'),
  (NULL::uuid, 'Porto Góes', 'porto-goes', 'V1-D-523623'),
  (NULL::uuid, 'Recanto do Guarau', 'recanto-do-guarau', 'V1-D-550910'),
  (NULL::uuid, 'Residencial Central Parque', 'residencial-central-parque', 'V1-D-556454'),
  (NULL::uuid, 'Residencial Esplanada', 'residencial-esplanada', 'V1-D-492975'),
  (NULL::uuid, 'Residencial Fabbri', 'residencial-fabbri', 'V1-D-543466'),
  (NULL::uuid, 'Residencial Lagos D''Icaraí', 'residencial-lagos-dicarai', 'V1-D-1557912'),
  (NULL::uuid, 'Residencial Parque Laguna', 'residencial-parque-laguna', 'V1-D-556002'),
  (NULL::uuid, 'Residencial Porto Seguro', 'residencial-porto-seguro', 'V1-D-534013'),
  (NULL::uuid, 'Residencial Primavera', 'residencial-primavera', 'V1-D-548643'),
  (NULL::uuid, 'Residencial Santa Madre Paulina', 'residencial-santa-madre-paulina', 'V1-D-550245'),
  (NULL::uuid, 'Residencial Santo Stéfano', 'residencial-santo-stefano', 'V1-D-533607'),
  (NULL::uuid, 'Residencial São Bento', 'residencial-sao-bento', 'V1-D-554456'),
  (NULL::uuid, 'Residencial São Gabriel', 'residencial-sao-gabriel', 'V1-D-533608'),
  (NULL::uuid, 'Salto Ville', 'salto-ville', 'V1-D-533609'),
  (NULL::uuid, 'Salto de São José', 'salto-de-sao-jose', 'V1-D-523624'),
  (NULL::uuid, 'Seco', 'seco', 'V1-D-523625'),
  (NULL::uuid, 'Sete Quedas', 'sete-quedas', 'V1-D-490636'),
  (NULL::uuid, 'Terras de Mont Serrat', 'terras-de-mont-serrat', 'V1-D-543465'),
  (NULL::uuid, 'Terras de Santa Rosa', 'terras-de-santa-rosa', 'V1-D-523626'),
  (NULL::uuid, 'Terras de Santa Rosa II', 'terras-de-santa-rosa-ii', 'V1-D-534014'),
  (NULL::uuid, 'Vila Flora', 'vila-flora', 'V1-D-523627'),
  (NULL::uuid, 'Vila Henrique', 'vila-henrique', 'V1-D-523628'),
  (NULL::uuid, 'Vila Ideal', 'vila-ideal', 'V1-D-523629'),
  (NULL::uuid, 'Vila Norma', 'vila-norma', 'V1-D-523631'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-523632'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-523633'),
  (NULL::uuid, 'Vila Roma', 'vila-roma', 'V1-D-523634'),
  (NULL::uuid, 'Vila Romão', 'vila-romao', 'V1-D-523635'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-523609'),
  (NULL::uuid, 'Vila Teixeira', 'vila-teixeira', 'V1-D-523636'),
  (NULL::uuid, 'Village Milioni', 'village-milioni', 'V1-D-533627')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto de Pirapora/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto de Pirapora', 'SP', 'salto-de-pirapora', 'V1-C-109588', 3545308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campo Largo', 'campo-largo', 'V1-D-494676'),
  (NULL::uuid, 'Capuavinha', 'capuavinha', 'V1-D-494605'),
  (NULL::uuid, 'Capão Redondo', 'capao-redondo', 'V1-D-493584'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535616'),
  (NULL::uuid, 'Chácaras Reunidas Eldorado', 'chacaras-reunidas-eldorado', 'V1-D-493540'),
  (NULL::uuid, 'Condominio Sitio Arco Iris', 'condominio-sitio-arco-iris', 'V1-D-494430'),
  (NULL::uuid, 'Condomínio Fazenda Alta Vista', 'condominio-fazenda-alta-vista', 'V1-D-493677'),
  (NULL::uuid, 'Dalas', 'dalas', 'V1-D-494677'),
  (NULL::uuid, 'Dallas', 'dallas', 'V1-D-494604'),
  (NULL::uuid, 'Dos Leites', 'dos-leites', 'V1-D-491867'),
  (NULL::uuid, 'Fazenda Imperial', 'fazenda-imperial', 'V1-D-494789'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-494429'),
  (NULL::uuid, 'Ilha de Baixo', 'ilha-de-baixo', 'V1-D-493583'),
  (NULL::uuid, 'Inhambiru', 'inhambiru', 'V1-D-494431'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-494846'),
  (NULL::uuid, 'Jardim Agenor Leme dos Santos', 'jardim-agenor-leme-dos-santos', 'V1-D-493061'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-491145'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-491894'),
  (NULL::uuid, 'Jardim Avenida', 'jardim-avenida', 'V1-D-494428'),
  (NULL::uuid, 'Jardim Bandeiras', 'jardim-bandeiras', 'V1-D-493973'),
  (NULL::uuid, 'Jardim Cachoeira', 'jardim-cachoeira', 'V1-D-494427'),
  (NULL::uuid, 'Jardim Floriano', 'jardim-floriano', 'V1-D-494172'),
  (NULL::uuid, 'Jardim Ilha das Flores', 'jardim-ilha-das-flores', 'V1-D-494706'),
  (NULL::uuid, 'Jardim Luar', 'jardim-luar', 'V1-D-493582'),
  (NULL::uuid, 'Jardim Maria Clara', 'jardim-maria-clara', 'V1-D-494425'),
  (NULL::uuid, 'Jardim Maria José', 'jardim-maria-jose', 'V1-D-494171'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-556402'),
  (NULL::uuid, 'Jardim Teixeira Santos', 'jardim-teixeira-santos', 'V1-D-491018'),
  (NULL::uuid, 'Jardim Áurea', 'jardim-aurea', 'V1-D-494173'),
  (NULL::uuid, 'Jucurupava', 'jucurupava', 'V1-D-494426'),
  (NULL::uuid, 'Ouvires', 'ouvires', 'V1-D-494513'),
  (NULL::uuid, 'Portal de Pirapora', 'portal-de-pirapora', 'V1-D-491893'),
  (NULL::uuid, 'Quintas de Pirapora', 'quintas-de-pirapora', 'V1-D-491958'),
  (NULL::uuid, 'Recanto Cidade Nova', 'recanto-cidade-nova', 'V1-D-491755'),
  (NULL::uuid, 'São Manoel', 'sao-manoel', 'V1-D-494424'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-493954'),
  (NULL::uuid, 'Zona Industrial', 'zona-industrial', 'V1-D-493757'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490813')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Salto Grande/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Salto Grande', 'SP', 'salto-grande', 'V1-C-109590', 3545407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535839')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sandovalina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sandovalina', 'SP', 'sandovalina', 'V1-C-109591', 3545506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535878')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Adélia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Adélia', 'SP', 'santa-adelia', 'V1-C-109592', 3545605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537577'),
  (NULL::uuid, 'Santa Rosa', 'santa-rosa', 'V1-D-553931')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Albertina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Albertina', 'SP', 'santa-albertina', 'V1-C-109593', 3545704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535768')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Bárbara d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Bárbara d''Oeste', 'SP', 'santa-barbara-doeste', 'V1-C-109595', 3545803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acampamento Presbiteriano', 'acampamento-presbiteriano', 'V1-D-549779'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-523640'),
  (NULL::uuid, 'Chácara Pedroso', 'chacara-pedroso', 'V1-D-550169'),
  (NULL::uuid, 'Chácara Recreio Cruzeiro do Sul', 'chacara-recreio-cruzeiro-do-sul', 'V1-D-533374'),
  (NULL::uuid, 'Chácara São Carlos', 'chacara-sao-carlos', 'V1-D-523642'),
  (NULL::uuid, 'Chácara São Sebastião', 'chacara-sao-sebastiao', 'V1-D-534114'),
  (NULL::uuid, 'Chácaras Pinheirinho', 'chacaras-pinheirinho', 'V1-D-543255'),
  (NULL::uuid, 'Chácaras de Recreio Hélico', 'chacaras-de-recreio-helico', 'V1-D-549774'),
  (NULL::uuid, 'Chácaras de Recreio Paraíso', 'chacaras-de-recreio-paraiso', 'V1-D-551558'),
  (NULL::uuid, 'Cidade Industrial', 'cidade-industrial', 'V1-D-523644'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-523645'),
  (NULL::uuid, 'Cidade Nova II', 'cidade-nova-ii', 'V1-D-523646'),
  (NULL::uuid, 'Conjunto Habitacional 31 de Março (COHAB)', 'conjunto-habitacional-31-de-marco-cohab', 'V1-D-523651'),
  (NULL::uuid, 'Conjunto Habitacional Angelo Giubina', 'conjunto-habitacional-angelo-giubina', 'V1-D-523647'),
  (NULL::uuid, 'Conjunto Habitacional Francisco de Cillo (INOCOOP)', 'conjunto-habitacional-francisco-de-cillo-inocoop', 'V1-D-523648'),
  (NULL::uuid, 'Conjunto Habitacional Roberto Romano', 'conjunto-habitacional-roberto-romano', 'V1-D-523649'),
  (NULL::uuid, 'Conjunto Habitacional Trabalhadores', 'conjunto-habitacional-trabalhadores', 'V1-D-523650'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-523652'),
  (NULL::uuid, 'Glebas Califórnia', 'glebas-california', 'V1-D-523654'),
  (NULL::uuid, 'Jardim Adélia', 'jardim-adelia', 'V1-D-523655'),
  (NULL::uuid, 'Jardim Adélia II', 'jardim-adelia-ii', 'V1-D-552332'),
  (NULL::uuid, 'Jardim Alfa', 'jardim-alfa', 'V1-D-523656'),
  (NULL::uuid, 'Jardim Alves', 'jardim-alves', 'V1-D-523657'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-523658'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-523659'),
  (NULL::uuid, 'Jardim Augusto Cavalheiro', 'jardim-augusto-cavalheiro', 'V1-D-523660'),
  (NULL::uuid, 'Jardim Barão', 'jardim-barao', 'V1-D-523672'),
  (NULL::uuid, 'Jardim Batagin', 'jardim-batagin', 'V1-D-523661'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-523663'),
  (NULL::uuid, 'Jardim Belo Horizonte II', 'jardim-belo-horizonte-ii', 'V1-D-523664'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-523665'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-523662'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-523667'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-523669'),
  (NULL::uuid, 'Jardim Cândido Bertini', 'jardim-candido-bertini', 'V1-D-523668'),
  (NULL::uuid, 'Jardim Dona Regina', 'jardim-dona-regina', 'V1-D-549243'),
  (NULL::uuid, 'Jardim Dulce', 'jardim-dulce', 'V1-D-523674'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-523675'),
  (NULL::uuid, 'Jardim Europa I', 'jardim-europa-i', 'V1-D-523676'),
  (NULL::uuid, 'Jardim Europa IV', 'jardim-europa-iv', 'V1-D-523679'),
  (NULL::uuid, 'Jardim Firenze', 'jardim-firenze', 'V1-D-1560624'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-550066'),
  (NULL::uuid, 'Jardim Geriva', 'jardim-geriva', 'V1-D-523680'),
  (NULL::uuid, 'Jardim Icaraí', 'jardim-icarai', 'V1-D-523681'),
  (NULL::uuid, 'Jardim Industrial', 'jardim-industrial', 'V1-D-523682'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-523683'),
  (NULL::uuid, 'Jardim Laudissi', 'jardim-laudissi', 'V1-D-523684'),
  (NULL::uuid, 'Jardim Miguel Claudio Grego', 'jardim-miguel-claudio-grego', 'V1-D-523685'),
  (NULL::uuid, 'Jardim Mollon', 'jardim-mollon', 'V1-D-552330'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-523687'),
  (NULL::uuid, 'Jardim Nova Conquista', 'jardim-nova-conquista', 'V1-D-533373'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-523688'),
  (NULL::uuid, 'Jardim Panambi', 'jardim-panambi', 'V1-D-523689'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-523691'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-523692'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-523694'),
  (NULL::uuid, 'Jardim Pântano', 'jardim-pantano', 'V1-D-523690'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-523693'),
  (NULL::uuid, 'Jardim Residencial Mariana', 'jardim-residencial-mariana', 'V1-D-523695'),
  (NULL::uuid, 'Jardim Residencial do Lago', 'jardim-residencial-do-lago', 'V1-D-533571'),
  (NULL::uuid, 'Jardim Rosemary', 'jardim-rosemary', 'V1-D-523696'),
  (NULL::uuid, 'Jardim San Marino', 'jardim-san-marino', 'V1-D-553261'),
  (NULL::uuid, 'Jardim Sans', 'jardim-sans', 'V1-D-523697'),
  (NULL::uuid, 'Jardim Santa Alice', 'jardim-santa-alice', 'V1-D-523698'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-523699'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-553262'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-550259'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-523701'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-493004'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-523702'),
  (NULL::uuid, 'Jardim Sartori', 'jardim-sartori', 'V1-D-523706'),
  (NULL::uuid, 'Jardim Souza Queiroz', 'jardim-souza-queiroz', 'V1-D-549777'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-549530'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-523703'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-523704'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-523705'),
  (NULL::uuid, 'Jardim Turmalinas', 'jardim-turmalinas', 'V1-D-523707'),
  (NULL::uuid, 'Jardim Vila Rica', 'jardim-vila-rica', 'V1-D-549201'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-523708'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-523670'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-523671'),
  (NULL::uuid, 'Jardim dos Cedros', 'jardim-dos-cedros', 'V1-D-523673'),
  (NULL::uuid, 'Lagoa Seca', 'lagoa-seca', 'V1-D-523709'),
  (NULL::uuid, 'Loteamento Colina Santa Bárbara', 'loteamento-colina-santa-barbara', 'V1-D-523710'),
  (NULL::uuid, 'Loteamento Industrial', 'loteamento-industrial', 'V1-D-523711'),
  (NULL::uuid, 'Loteamento Planalto do Sol', 'loteamento-planalto-do-sol', 'V1-D-523712'),
  (NULL::uuid, 'Loteamento Pólo Industrial', 'loteamento-polo-industrial', 'V1-D-555017'),
  (NULL::uuid, 'Loteamento Residencial Mac Knight', 'loteamento-residencial-mac-knight', 'V1-D-555815'),
  (NULL::uuid, 'N Urbanos', 'n-urbanos', 'V1-D-523714'),
  (NULL::uuid, 'Parque Eldorado', 'parque-eldorado', 'V1-D-523715'),
  (NULL::uuid, 'Parque Frezarin', 'parque-frezarin', 'V1-D-534113'),
  (NULL::uuid, 'Parque Industrial Bandeirantes', 'parque-industrial-bandeirantes', 'V1-D-553269'),
  (NULL::uuid, 'Parque Olaria', 'parque-olaria', 'V1-D-523718'),
  (NULL::uuid, 'Parque Planalto', 'parque-planalto', 'V1-D-534115'),
  (NULL::uuid, 'Parque Residencial Jacira III', 'parque-residencial-jacira-iii', 'V1-D-523721'),
  (NULL::uuid, 'Parque Residencial Jacyra', 'parque-residencial-jacyra', 'V1-D-523722'),
  (NULL::uuid, 'Parque Residencial Rochelle', 'parque-residencial-rochelle', 'V1-D-523723'),
  (NULL::uuid, 'Parque Residencial Santa Inês', 'parque-residencial-santa-ines', 'V1-D-523700'),
  (NULL::uuid, 'Parque Residencial Santa Rosa I', 'parque-residencial-santa-rosa-i', 'V1-D-523724'),
  (NULL::uuid, 'Parque Residencial Santa Rosa II', 'parque-residencial-santa-rosa-ii', 'V1-D-534109'),
  (NULL::uuid, 'Parque Residencial Zabani', 'parque-residencial-zabani', 'V1-D-523726'),
  (NULL::uuid, 'Parque Residencial do Lago', 'parque-residencial-do-lago', 'V1-D-523720'),
  (NULL::uuid, 'Planalto do Sol II', 'planalto-do-sol-ii', 'V1-D-533376'),
  (NULL::uuid, 'Recanto das Andorinhas', 'recanto-das-andorinhas', 'V1-D-533378'),
  (NULL::uuid, 'Recreio Alvorada', 'recreio-alvorada', 'V1-D-523727'),
  (NULL::uuid, 'Reserva Centenária', 'reserva-centenaria', 'V1-D-1561034'),
  (NULL::uuid, 'Residencial Dona Margarida', 'residencial-dona-margarida', 'V1-D-553260'),
  (NULL::uuid, 'Residencial Furlan', 'residencial-furlan', 'V1-D-523728'),
  (NULL::uuid, 'Residencial Parque Rochele II', 'residencial-parque-rochele-ii', 'V1-D-543253'),
  (NULL::uuid, 'Residencial São Joaquim', 'residencial-sao-joaquim', 'V1-D-523729'),
  (NULL::uuid, 'Residencial São Joaquim II', 'residencial-sao-joaquim-ii', 'V1-D-523730'),
  (NULL::uuid, 'Terras de Santa Bárbara', 'terras-de-santa-barbara', 'V1-D-553266'),
  (NULL::uuid, 'Terras di Siena', 'terras-di-siena', 'V1-D-553263'),
  (NULL::uuid, 'Vale das Cigarras', 'vale-das-cigarras', 'V1-D-533377'),
  (NULL::uuid, 'Vila Alves', 'vila-alves', 'V1-D-523731'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-523732'),
  (NULL::uuid, 'Vila Balan', 'vila-balan', 'V1-D-523733'),
  (NULL::uuid, 'Vila Betica', 'vila-betica', 'V1-D-523734'),
  (NULL::uuid, 'Vila Boldrin', 'vila-boldrin', 'V1-D-523735'),
  (NULL::uuid, 'Vila Borges', 'vila-borges', 'V1-D-523736'),
  (NULL::uuid, 'Vila Bortoletto', 'vila-bortoletto', 'V1-D-550260'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-523738'),
  (NULL::uuid, 'Vila Breda', 'vila-breda', 'V1-D-523739'),
  (NULL::uuid, 'Vila Dainese', 'vila-dainese', 'V1-D-523741'),
  (NULL::uuid, 'Vila Diva', 'vila-diva', 'V1-D-523742'),
  (NULL::uuid, 'Vila Ferrarezi', 'vila-ferrarezi', 'V1-D-523743'),
  (NULL::uuid, 'Vila Garrido', 'vila-garrido', 'V1-D-523745'),
  (NULL::uuid, 'Vila Godoy', 'vila-godoy', 'V1-D-523746'),
  (NULL::uuid, 'Vila Grego', 'vila-grego', 'V1-D-523747'),
  (NULL::uuid, 'Vila Grego II', 'vila-grego-ii', 'V1-D-523748'),
  (NULL::uuid, 'Vila Linópolis I', 'vila-linopolis-i', 'V1-D-523750'),
  (NULL::uuid, 'Vila Mac Knight', 'vila-mac-knight', 'V1-D-523752'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-523753'),
  (NULL::uuid, 'Vila Mollon IV', 'vila-mollon-iv', 'V1-D-523754'),
  (NULL::uuid, 'Vila Oliveira', 'vila-oliveira', 'V1-D-523757'),
  (NULL::uuid, 'Vila Pires', 'vila-pires', 'V1-D-523759'),
  (NULL::uuid, 'Vila Prezotto', 'vila-prezotto', 'V1-D-523760'),
  (NULL::uuid, 'Vila Pântano II', 'vila-pantano-ii', 'V1-D-551345'),
  (NULL::uuid, 'Vila Romi', 'vila-romi', 'V1-D-523761'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-523762'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-523764'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-523765'),
  (NULL::uuid, 'Vila Siqueira Campos', 'vila-siqueira-campos', 'V1-D-523767'),
  (NULL::uuid, 'Vila Tereza', 'vila-tereza', 'V1-D-523768')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3545803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Branca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Branca', 'SP', 'santa-branca', 'V1-C-109596', 3546009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535550')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Clara d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Clara d''Oeste', 'SP', 'santa-clara-doeste', 'V1-C-109597', 3546108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535769')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cruz da Conceição/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cruz da Conceição', 'SP', 'santa-cruz-da-conceicao', 'V1-C-109598', 3546207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535663')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cruz da Esperança/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cruz da Esperança', 'SP', 'santa-cruz-da-esperanca', 'V1-C-109599', 3546256, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537652')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546256
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cruz das Palmeiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cruz das Palmeiras', 'SP', 'santa-cruz-das-palmeiras', 'V1-C-109601', 3546306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535700')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Cruz do Rio Pardo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Cruz do Rio Pardo', 'SP', 'santa-cruz-do-rio-pardo', 'V1-C-109602', 3546405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bosque dos Eucaliptos', 'bosque-dos-eucaliptos', 'V1-D-1560478'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530755'),
  (NULL::uuid, 'Chácara Peixe', 'chacara-peixe', 'V1-D-1560479'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-1560487'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-1560485'),
  (NULL::uuid, 'Morada da Ponte Nova', 'morada-da-ponte-nova', 'V1-D-1560493'),
  (NULL::uuid, 'Parque Residencial Itaipu', 'parque-residencial-itaipu', 'V1-D-1560486'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-1560492'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-1560484'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-1560480'),
  (NULL::uuid, 'Vila Bom Jardim', 'vila-bom-jardim', 'V1-D-1560482'),
  (NULL::uuid, 'Vila Fabiano', 'vila-fabiano', 'V1-D-1560489'),
  (NULL::uuid, 'Vila Joaquim Paulino', 'vila-joaquim-paulino', 'V1-D-1560490'),
  (NULL::uuid, 'Vila Madre Carmen', 'vila-madre-carmen', 'V1-D-1560488'),
  (NULL::uuid, 'Vila Maristela', 'vila-maristela', 'V1-D-1560483'),
  (NULL::uuid, 'Vila Mathias', 'vila-mathias', 'V1-D-1560491')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Ernestina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Ernestina', 'SP', 'santa-ernestina', 'V1-C-109604', 3546504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537578')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Fé do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Fé do Sul', 'SP', 'santa-fe-do-sul', 'V1-C-109606', 3546603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535772'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-556199')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Gertrudes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Gertrudes', 'SP', 'santa-gertrudes', 'V1-C-109607', 3546702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535664'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490638')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Isabel/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Isabel', 'SP', 'santa-isabel', 'V1-C-109608', 3546801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aralú', 'aralu', 'V1-D-491095'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-491156'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530737'),
  (NULL::uuid, 'Chácara Boa Vista', 'chacara-boa-vista', 'V1-D-492950'),
  (NULL::uuid, 'Cruzeiro', 'cruzeiro', 'V1-D-1559819'),
  (NULL::uuid, 'Estr Recreio Pres Kennedy', 'estr-recreio-pres-kennedy', 'V1-D-491712'),
  (NULL::uuid, 'Estância Zélia', 'estancia-zelia', 'V1-D-491711'),
  (NULL::uuid, 'Granja Urupês', 'granja-urupes', 'V1-D-491710'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-491356'),
  (NULL::uuid, 'Jardim Monte Serrat', 'jardim-monte-serrat', 'V1-D-1559821'),
  (NULL::uuid, 'Monte Negro', 'monte-negro', 'V1-D-491735'),
  (NULL::uuid, 'Ouro Fino', 'ouro-fino', 'V1-D-492304'),
  (NULL::uuid, 'Parque Santa Tereza', 'parque-santa-tereza', 'V1-D-491222'),
  (NULL::uuid, 'Parque São Benedito', 'parque-sao-benedito', 'V1-D-1559823'),
  (NULL::uuid, 'Pouso Alegre', 'pouso-alegre', 'V1-D-491969'),
  (NULL::uuid, 'Recanto Bonanza', 'recanto-bonanza', 'V1-D-491709'),
  (NULL::uuid, 'Recanto Imperial', 'recanto-imperial', 'V1-D-1559825'),
  (NULL::uuid, 'Santa Isabel', 'santa-isabel', 'V1-D-491708'),
  (NULL::uuid, 'Varadouro', 'varadouro', 'V1-D-491263')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Lúcia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Lúcia', 'SP', 'santa-lucia', 'V1-C-109610', 3546900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537579')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3546900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Maria da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Maria da Serra', 'SP', 'santa-maria-da-serra', 'V1-C-109612', 3547007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535766')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Mercedes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Mercedes', 'SP', 'santa-mercedes', 'V1-C-109614', 3547106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535855')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santana da Ponte Pensa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santana da Ponte Pensa', 'SP', 'santana-da-ponte-pensa', 'V1-C-109621', 3547205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535770')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santana de Parnaíba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santana de Parnaíba', 'SP', 'santana-de-parnaiba', 'V1-C-109622', 3547304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia da Harmonia', 'aldeia-da-harmonia', 'V1-D-555215'),
  (NULL::uuid, 'Aldeia da Serra', 'aldeia-da-serra', 'V1-D-529494'),
  (NULL::uuid, 'Alpes de Parnaíba', 'alpes-de-parnaiba', 'V1-D-529495'),
  (NULL::uuid, 'Alphaville', 'alphaville', 'V1-D-548595'),
  (NULL::uuid, 'Alphaville Residencial Cinco', 'alphaville-residencial-cinco', 'V1-D-1557455'),
  (NULL::uuid, 'Alphaville Residencial Dez', 'alphaville-residencial-dez', 'V1-D-1557459'),
  (NULL::uuid, 'Alphaville Residencial Doze', 'alphaville-residencial-doze', 'V1-D-1557461'),
  (NULL::uuid, 'Alphaville Residencial Nove', 'alphaville-residencial-nove', 'V1-D-1557458'),
  (NULL::uuid, 'Alphaville Residencial Oito', 'alphaville-residencial-oito', 'V1-D-1557457'),
  (NULL::uuid, 'Alphaville Residencial Onze', 'alphaville-residencial-onze', 'V1-D-1557460'),
  (NULL::uuid, 'Alphaville Residencial Quatro', 'alphaville-residencial-quatro', 'V1-D-1557454'),
  (NULL::uuid, 'Alphaville Residencial Seis', 'alphaville-residencial-seis', 'V1-D-1557456'),
  (NULL::uuid, 'Bosque do Sol (Fazendinha)', 'bosque-do-sol-fazendinha', 'V1-D-529556'),
  (NULL::uuid, 'Campo da Vila', 'campo-da-vila', 'V1-D-529581'),
  (NULL::uuid, 'Capela Velha', 'capela-velha', 'V1-D-555213'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-529492'),
  (NULL::uuid, 'Centro de Apoio II', 'centro-de-apoio-ii', 'V1-D-493356'),
  (NULL::uuid, 'Chácara Estela', 'chacara-estela', 'V1-D-529585'),
  (NULL::uuid, 'Chácara Jaguari (Fazendinha)', 'chacara-jaguari-fazendinha', 'V1-D-529552'),
  (NULL::uuid, 'Chácara Marco', 'chacara-marco', 'V1-D-491221'),
  (NULL::uuid, 'Chácara das Garças', 'chacara-das-garcas', 'V1-D-529527'),
  (NULL::uuid, 'Chácara do Solar I (Fazendinha)', 'chacara-do-solar-i-fazendinha', 'V1-D-529541'),
  (NULL::uuid, 'Chácara do Solar II (Fazendinha)', 'chacara-do-solar-ii-fazendinha', 'V1-D-529546'),
  (NULL::uuid, 'Chácara do Solar III', 'chacara-do-solar-iii', 'V1-D-529528'),
  (NULL::uuid, 'Chácaras Boa Vista', 'chacaras-boa-vista', 'V1-D-529516'),
  (NULL::uuid, 'Chácaras Clarice', 'chacaras-clarice', 'V1-D-529505'),
  (NULL::uuid, 'Chácaras Maria Inês', 'chacaras-maria-ines', 'V1-D-529506'),
  (NULL::uuid, 'Chácaras São Luís', 'chacaras-sao-luis', 'V1-D-529594'),
  (NULL::uuid, 'Cidade São Pedro - Gleba A', 'cidade-sao-pedro-gleba-a', 'V1-D-529558'),
  (NULL::uuid, 'Cidade São Pedro - Gleba B', 'cidade-sao-pedro-gleba-b', 'V1-D-529559'),
  (NULL::uuid, 'Cidade São Pedro - Gleba C', 'cidade-sao-pedro-gleba-c', 'V1-D-529560'),
  (NULL::uuid, 'Colinas da Anhangüera', 'colinas-da-anhanguera', 'V1-D-529561'),
  (NULL::uuid, 'Condomínio Voturuna', 'condominio-voturuna', 'V1-D-529598'),
  (NULL::uuid, 'Cristal Park', 'cristal-park', 'V1-D-529595'),
  (NULL::uuid, 'Cururuquara', 'cururuquara', 'V1-D-529522'),
  (NULL::uuid, 'Engenho Novo', 'engenho-novo', 'V1-D-529507'),
  (NULL::uuid, 'Exclusive House Tamboré', 'exclusive-house-tambore', 'V1-D-1557630'),
  (NULL::uuid, 'Fazendinha', 'fazendinha', 'V1-D-492007'),
  (NULL::uuid, 'Genesis I', 'genesis-i', 'V1-D-492788'),
  (NULL::uuid, 'Genesis II', 'genesis-ii', 'V1-D-492548'),
  (NULL::uuid, 'Germano', 'germano', 'V1-D-529499'),
  (NULL::uuid, 'Itaim Mirim', 'itaim-mirim', 'V1-D-529592'),
  (NULL::uuid, 'Jardim Acre (Fazendinha)', 'jardim-acre-fazendinha', 'V1-D-530813'),
  (NULL::uuid, 'Jardim Alagoas', 'jardim-alagoas', 'V1-D-529531'),
  (NULL::uuid, 'Jardim Amapá (Fazendinha)', 'jardim-amapa-fazendinha', 'V1-D-530810'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-529533'),
  (NULL::uuid, 'Jardim Anhembi', 'jardim-anhembi', 'V1-D-529496'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-530819'),
  (NULL::uuid, 'Jardim Bahia (Fazendinha)', 'jardim-bahia-fazendinha', 'V1-D-530808'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-529586'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-530792'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-530786'),
  (NULL::uuid, 'Jardim Ceará (Fazendinha)', 'jardim-ceara-fazendinha', 'V1-D-530806'),
  (NULL::uuid, 'Jardim Celeste', 'jardim-celeste', 'V1-D-530789'),
  (NULL::uuid, 'Jardim Clementino (Fazendinha)', 'jardim-clementino-fazendinha', 'V1-D-548554'),
  (NULL::uuid, 'Jardim Deghi', 'jardim-deghi', 'V1-D-529589'),
  (NULL::uuid, 'Jardim Diva (Fazendinha)', 'jardim-diva-fazendinha', 'V1-D-530811'),
  (NULL::uuid, 'Jardim Espacial', 'jardim-espacial', 'V1-D-529529'),
  (NULL::uuid, 'Jardim Frediani', 'jardim-frediani', 'V1-D-529584'),
  (NULL::uuid, 'Jardim Isaura', 'jardim-isaura', 'V1-D-529497'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-529526'),
  (NULL::uuid, 'Jardim Jurupari (Fazendinha)', 'jardim-jurupari-fazendinha', 'V1-D-529554'),
  (NULL::uuid, 'Jardim Leda (Fazendinha)', 'jardim-leda-fazendinha', 'V1-D-529539'),
  (NULL::uuid, 'Jardim Luíza (Fazendinha)', 'jardim-luiza-fazendinha', 'V1-D-529536'),
  (NULL::uuid, 'Jardim Nina (Fazendinha)', 'jardim-nina-fazendinha', 'V1-D-529540'),
  (NULL::uuid, 'Jardim Nova Granada', 'jardim-nova-granada', 'V1-D-530790'),
  (NULL::uuid, 'Jardim Parnaíba', 'jardim-parnaiba', 'V1-D-529580'),
  (NULL::uuid, 'Jardim Pará (Fazendinha)', 'jardim-para-fazendinha', 'V1-D-530814'),
  (NULL::uuid, 'Jardim Paula', 'jardim-paula', 'V1-D-529550'),
  (NULL::uuid, 'Jardim Primavera (Fazendinha)', 'jardim-primavera-fazendinha', 'V1-D-530803'),
  (NULL::uuid, 'Jardim Professor Benoá', 'jardim-professor-benoa', 'V1-D-529582'),
  (NULL::uuid, 'Jardim Rachel', 'jardim-rachel', 'V1-D-529530'),
  (NULL::uuid, 'Jardim Rancho Alegre', 'jardim-rancho-alegre', 'V1-D-529503'),
  (NULL::uuid, 'Jardim Represa (Fazendinha)', 'jardim-represa-fazendinha', 'V1-D-529538'),
  (NULL::uuid, 'Jardim Rubi', 'jardim-rubi', 'V1-D-539515'),
  (NULL::uuid, 'Jardim Sabrina (Fazendinha)', 'jardim-sabrina-fazendinha', 'V1-D-529543'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-530804'),
  (NULL::uuid, 'Jardim Santa Clara (Fazendinha)', 'jardim-santa-clara-fazendinha', 'V1-D-530817'),
  (NULL::uuid, 'Jardim Santa Marta (Fazendinha)', 'jardim-santa-marta-fazendinha', 'V1-D-529537'),
  (NULL::uuid, 'Jardim São Luís', 'jardim-sao-luis', 'V1-D-529590'),
  (NULL::uuid, 'Jardim Sílvio', 'jardim-silvio', 'V1-D-530796'),
  (NULL::uuid, 'Jardim da Várzea', 'jardim-da-varzea', 'V1-D-530800'),
  (NULL::uuid, 'Jardim das Acácias (Fazendinha)', 'jardim-das-acacias-fazendinha', 'V1-D-530805'),
  (NULL::uuid, 'Jardim das Avencas (Fazendinha)', 'jardim-das-avencas-fazendinha', 'V1-D-529545'),
  (NULL::uuid, 'Jardim das Camélias (Fazendinha)', 'jardim-das-camelias-fazendinha', 'V1-D-530816'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-1559771'),
  (NULL::uuid, 'Jardim do Luar (Fazendinha)', 'jardim-do-luar-fazendinha', 'V1-D-529535'),
  (NULL::uuid, 'Maria Mercedes', 'maria-mercedes', 'V1-D-529583'),
  (NULL::uuid, 'Morada das Flores (Aldeia da Serra)', 'morada-das-flores-aldeia-da-serra', 'V1-D-529515'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-529521'),
  (NULL::uuid, 'Morada dos Pinheiros (Aldeia da Serra)', 'morada-dos-pinheiros-aldeia-da-serra', 'V1-D-529514'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-493444'),
  (NULL::uuid, 'New Ville', 'new-ville', 'V1-D-493127'),
  (NULL::uuid, 'Paiol Velho', 'paiol-velho', 'V1-D-555195'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-529510'),
  (NULL::uuid, 'Parque Fernão Dias', 'parque-fernao-dias', 'V1-D-529591'),
  (NULL::uuid, 'Parque Jaguari (Fazendinha)', 'parque-jaguari-fazendinha', 'V1-D-529555'),
  (NULL::uuid, 'Parque Mirante de Parnaíba', 'parque-mirante-de-parnaiba', 'V1-D-529501'),
  (NULL::uuid, 'Parque Panorama I (Fazendinha)', 'parque-panorama-i-fazendinha', 'V1-D-529557'),
  (NULL::uuid, 'Parque Panorama II (Fazendinha)', 'parque-panorama-ii-fazendinha', 'V1-D-529553'),
  (NULL::uuid, 'Parque Paraíso', 'parque-paraiso', 'V1-D-529511'),
  (NULL::uuid, 'Parque Santana', 'parque-santana', 'V1-D-529502'),
  (NULL::uuid, 'Parque Sinai', 'parque-sinai', 'V1-D-529551'),
  (NULL::uuid, 'Parque Vila Rica', 'parque-vila-rica', 'V1-D-529593'),
  (NULL::uuid, 'Parque dos Eucaliptos (Fazendinha)', 'parque-dos-eucaliptos-fazendinha', 'V1-D-529542'),
  (NULL::uuid, 'Parque dos Monteiros', 'parque-dos-monteiros', 'V1-D-535985'),
  (NULL::uuid, 'Portal da Serra', 'portal-da-serra', 'V1-D-529517'),
  (NULL::uuid, 'Portal das Acácias', 'portal-das-acacias', 'V1-D-529520'),
  (NULL::uuid, 'Quintas de Maria Elvira', 'quintas-de-maria-elvira', 'V1-D-529513'),
  (NULL::uuid, 'Quintas do Ingaí', 'quintas-do-ingai', 'V1-D-529512'),
  (NULL::uuid, 'Rancho Tucsons', 'rancho-tucsons', 'V1-D-529599'),
  (NULL::uuid, 'Recanto Maravilha III', 'recanto-maravilha-iii', 'V1-D-529519'),
  (NULL::uuid, 'Recanto Pereira', 'recanto-pereira', 'V1-D-530788'),
  (NULL::uuid, 'Recanto Silvestre (Fazendinha)', 'recanto-silvestre-fazendinha', 'V1-D-529544'),
  (NULL::uuid, 'Recanto Sombra do Ipê', 'recanto-sombra-do-ipe', 'V1-D-529498'),
  (NULL::uuid, 'Recanto do Mané', 'recanto-do-mane', 'V1-D-530787'),
  (NULL::uuid, 'Refúgio dos Bandeirantes', 'refugio-dos-bandeirantes', 'V1-D-529596'),
  (NULL::uuid, 'Residencial Santa Helena - Gleba I', 'residencial-santa-helena-gleba-i', 'V1-D-529523'),
  (NULL::uuid, 'Residencial Santa Helena - Gleba II', 'residencial-santa-helena-gleba-ii', 'V1-D-529524'),
  (NULL::uuid, 'Suru', 'suru', 'V1-D-529856'),
  (NULL::uuid, 'Sítio Recreio (Capela Velha)', 'sitio-recreio-capela-velha', 'V1-D-529588'),
  (NULL::uuid, 'Sítio de Baixo', 'sitio-de-baixo', 'V1-D-555212'),
  (NULL::uuid, 'Sítio do Moinho', 'sitio-do-moinho', 'V1-D-529857'),
  (NULL::uuid, 'Sítio do Morro', 'sitio-do-morro', 'V1-D-529509'),
  (NULL::uuid, 'Sítio do Rosário', 'sitio-do-rosario', 'V1-D-529500'),
  (NULL::uuid, 'Tamboré', 'tambore', 'V1-D-529579'),
  (NULL::uuid, 'Tamboré Cinco', 'tambore-cinco', 'V1-D-1557628'),
  (NULL::uuid, 'Tamboré Onze', 'tambore-onze', 'V1-D-1557631'),
  (NULL::uuid, 'Tamboré Quatro', 'tambore-quatro', 'V1-D-1557627'),
  (NULL::uuid, 'Tamboré Seis', 'tambore-seis', 'V1-D-1557629'),
  (NULL::uuid, 'Tamboré Três', 'tambore-tres', 'V1-D-1557626'),
  (NULL::uuid, 'Tanquinho', 'tanquinho', 'V1-D-529547'),
  (NULL::uuid, 'Tarumã', 'taruma', 'V1-D-529504'),
  (NULL::uuid, 'Terras de San Nicolau', 'terras-de-san-nicolau', 'V1-D-529518'),
  (NULL::uuid, 'Valville', 'valville', 'V1-D-492787'),
  (NULL::uuid, 'Valville I', 'valville-i', 'V1-D-492547'),
  (NULL::uuid, 'Vila Amaral', 'vila-amaral', 'V1-D-530793'),
  (NULL::uuid, 'Vila Anoral', 'vila-anoral', 'V1-D-530795'),
  (NULL::uuid, 'Vila Campos (Fazendinha)', 'vila-campos-fazendinha', 'V1-D-530801'),
  (NULL::uuid, 'Vila César (Fazendinha)', 'vila-cesar-fazendinha', 'V1-D-530802'),
  (NULL::uuid, 'Vila Emplarel', 'vila-emplarel', 'V1-D-536296'),
  (NULL::uuid, 'Vila França', 'vila-franca', 'V1-D-530794'),
  (NULL::uuid, 'Vila Grecco (Fazendinha)', 'vila-grecco-fazendinha', 'V1-D-530807'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-529508'),
  (NULL::uuid, 'Vila Maclape', 'vila-maclape', 'V1-D-530797'),
  (NULL::uuid, 'Vila Maria Nazaré', 'vila-maria-nazare', 'V1-D-529532'),
  (NULL::uuid, 'Vila Marly', 'vila-marly', 'V1-D-530799'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-544246'),
  (NULL::uuid, 'Vila Poupança', 'vila-poupanca', 'V1-D-529525'),
  (NULL::uuid, 'Vila Safári (Fazendinha)', 'vila-safari-fazendinha', 'V1-D-530809'),
  (NULL::uuid, 'Vila São Vicente (Fazendinha)', 'vila-sao-vicente-fazendinha', 'V1-D-530815'),
  (NULL::uuid, 'Vila Velha', 'vila-velha', 'V1-D-529548'),
  (NULL::uuid, 'Vila Wilson', 'vila-wilson', 'V1-D-530791'),
  (NULL::uuid, 'Vila Yolanda', 'vila-yolanda', 'V1-D-530798'),
  (NULL::uuid, 'Villas do Jaguari', 'villas-do-jaguari', 'V1-D-1559748'),
  (NULL::uuid, 'Votuparim', 'votuparim', 'V1-D-529587'),
  (NULL::uuid, 'Voturuna', 'voturuna', 'V1-D-529597'),
  (NULL::uuid, 'Várzea do Souza', 'varzea-do-souza', 'V1-D-529534')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Rita d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Rita d''Oeste', 'SP', 'santa-rita-doeste', 'V1-C-109615', 3547403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535771')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Rita do Passa Quatro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Rita do Passa Quatro', 'SP', 'santa-rita-do-passa-quatro', 'V1-C-109616', 3547502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535702'),
  (NULL::uuid, 'Parque Lagoinha', 'parque-lagoinha', 'V1-D-493803'),
  (NULL::uuid, 'Recreio dos Bandeirantes', 'recreio-dos-bandeirantes', 'V1-D-493802')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Rosa de Viterbo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Rosa de Viterbo', 'SP', 'santa-rosa-de-viterbo', 'V1-C-109618', 3547601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537635'),
  (NULL::uuid, 'Liliana Urtiaga', 'liliana-urtiaga', 'V1-D-548627')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santa Salete/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santa Salete', 'SP', 'santa-salete', 'V1-C-109619', 3547650, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537660')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547650
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Santo Anastácio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Santo Anastácio', 'SP', 'santo-anastacio', 'V1-C-109624', 3547700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535828')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3547700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

