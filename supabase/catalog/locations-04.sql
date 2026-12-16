-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Botucatu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Botucatu', 'SP', 'botucatu', 'V1-C-108989', 3507506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto', 'alto', 'V1-D-515946'),
  (NULL::uuid, 'Altos do Paraíso', 'altos-do-paraiso', 'V1-D-515948'),
  (NULL::uuid, 'Alvorada de Barra Bonita (Vitoriana)', 'alvorada-de-barra-bonita-vitoriana', 'V1-D-554344'),
  (NULL::uuid, 'Anhumas', 'anhumas', 'V1-D-515949'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-493396'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-515951'),
  (NULL::uuid, 'Chácara Capão Bonito', 'chacara-capao-bonito', 'V1-D-515953'),
  (NULL::uuid, 'Chácara Floresta', 'chacara-floresta', 'V1-D-515955'),
  (NULL::uuid, 'Chácara Montagna', 'chacara-montagna', 'V1-D-515956'),
  (NULL::uuid, 'Chácara Recreio Vista Alegre', 'chacara-recreio-vista-alegre', 'V1-D-515958'),
  (NULL::uuid, 'Chácara Recreio do Havaí', 'chacara-recreio-do-havai', 'V1-D-515957'),
  (NULL::uuid, 'Chácara Santa Maria', 'chacara-santa-maria', 'V1-D-553684'),
  (NULL::uuid, 'Chácara Silveira (Vitoriana)', 'chacara-silveira-vitoriana', 'V1-D-554345'),
  (NULL::uuid, 'Chácaras Reunidas Vista Alegre', 'chacaras-reunidas-vista-alegre', 'V1-D-515959'),
  (NULL::uuid, 'Cidade Universitária', 'cidade-universitaria', 'V1-D-553700'),
  (NULL::uuid, 'Colinas do Paraíso', 'colinas-do-paraiso', 'V1-D-535206'),
  (NULL::uuid, 'Conjunto Habitacional Antonio Hermínio Delevedove', 'conjunto-habitacional-antonio-herminio-delevedove', 'V1-D-515960'),
  (NULL::uuid, 'Conjunto Habitacional Arnaldo Leotta de Mello', 'conjunto-habitacional-arnaldo-leotta-de-mello', 'V1-D-515961'),
  (NULL::uuid, 'Conjunto Habitacional Dom Henrique Goland Trindade', 'conjunto-habitacional-dom-henrique-goland-trindade', 'V1-D-515964'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Antonio Delmanto', 'conjunto-habitacional-doutor-antonio-delmanto', 'V1-D-515966'),
  (NULL::uuid, 'Conjunto Habitacional Engenheiro Francisco Blasi', 'conjunto-habitacional-engenheiro-francisco-blasi', 'V1-D-515967'),
  (NULL::uuid, 'Conjunto Habitacional Humberto Popolo', 'conjunto-habitacional-humberto-popolo', 'V1-D-515968'),
  (NULL::uuid, 'Conjunto Habitacional Joaquim Vernini', 'conjunto-habitacional-joaquim-vernini', 'V1-D-531016'),
  (NULL::uuid, 'Conjunto Habitacional José Antonio Lungo', 'conjunto-habitacional-jose-antonio-lungo', 'V1-D-553420'),
  (NULL::uuid, 'Conjunto Habitacional José Bicudo Filho', 'conjunto-habitacional-jose-bicudo-filho', 'V1-D-535198'),
  (NULL::uuid, 'Conjunto Habitacional Leandro Alarcão Dias', 'conjunto-habitacional-leandro-alarcao-dias', 'V1-D-535199'),
  (NULL::uuid, 'Conjunto Habitacional Morada do Sol', 'conjunto-habitacional-morada-do-sol', 'V1-D-531018'),
  (NULL::uuid, 'Conjunto Habitacional Popular Altos', 'conjunto-habitacional-popular-altos', 'V1-D-515947'),
  (NULL::uuid, 'Conjunto Habitacional Roque Ortiz Filho', 'conjunto-habitacional-roque-ortiz-filho', 'V1-D-515969'),
  (NULL::uuid, 'Conjunto Residencial Frei Fidelis', 'conjunto-residencial-frei-fidelis', 'V1-D-515970'),
  (NULL::uuid, 'Conjunto Residencial Indamar', 'conjunto-residencial-indamar', 'V1-D-515971'),
  (NULL::uuid, 'Conjunto Residencial Morada do Sol I', 'conjunto-residencial-morada-do-sol-i', 'V1-D-549185'),
  (NULL::uuid, 'Conjunto Residencial Morada do Sol II', 'conjunto-residencial-morada-do-sol-ii', 'V1-D-549186'),
  (NULL::uuid, 'Conjunto Residencial Souza Santos', 'conjunto-residencial-souza-santos', 'V1-D-515973'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-515974'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-531024'),
  (NULL::uuid, 'Domingos Lopes', 'domingos-lopes', 'V1-D-550699'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-515976'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-515977'),
  (NULL::uuid, 'Jardim Alvorada (Rubião Junior)', 'jardim-alvorada-rubiao-junior', 'V1-D-553449'),
  (NULL::uuid, 'Jardim América (Rubião Junior)', 'jardim-america-rubiao-junior', 'V1-D-553440'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-515978'),
  (NULL::uuid, 'Jardim Bom Pastor', 'jardim-bom-pastor', 'V1-D-515979'),
  (NULL::uuid, 'Jardim Bons Ares (Rubião Junior)', 'jardim-bons-ares-rubiao-junior', 'V1-D-553786'),
  (NULL::uuid, 'Jardim Botucatu (Rubião Júnior)', 'jardim-botucatu-rubiao-junior', 'V1-D-553939'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-515980'),
  (NULL::uuid, 'Jardim Cambuí', 'jardim-cambui', 'V1-D-549198'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-515981'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-515982'),
  (NULL::uuid, 'Jardim Chácara dos Pinheiros', 'jardim-chacara-dos-pinheiros', 'V1-D-515983'),
  (NULL::uuid, 'Jardim Ciranda', 'jardim-ciranda', 'V1-D-515985'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-515986'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-515987'),
  (NULL::uuid, 'Jardim Dom Henrique', 'jardim-dom-henrique', 'V1-D-515988'),
  (NULL::uuid, 'Jardim Dona Carolina', 'jardim-dona-carolina', 'V1-D-515989'),
  (NULL::uuid, 'Jardim Dona Marta (Rubião Junior)', 'jardim-dona-marta-rubiao-junior', 'V1-D-553443'),
  (NULL::uuid, 'Jardim Dona Nicota de Barros', 'jardim-dona-nicota-de-barros', 'V1-D-515990'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-515991'),
  (NULL::uuid, 'Jardim Evelyn', 'jardim-evelyn', 'V1-D-515992'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-515993'),
  (NULL::uuid, 'Jardim Iolanda', 'jardim-iolanda', 'V1-D-549189'),
  (NULL::uuid, 'Jardim Ipyranga', 'jardim-ipyranga', 'V1-D-515994'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-515995'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-554260'),
  (NULL::uuid, 'Jardim Monte Mor', 'jardim-monte-mor', 'V1-D-515996'),
  (NULL::uuid, 'Jardim Neusa Maria (Rubião Junior)', 'jardim-neusa-maria-rubiao-junior', 'V1-D-553445'),
  (NULL::uuid, 'Jardim Nossa Senhora da Penha', 'jardim-nossa-senhora-da-penha', 'V1-D-515997'),
  (NULL::uuid, 'Jardim Nossa Senhora das Graças (Rubião Junior)', 'jardim-nossa-senhora-das-gracas-rubiao-junior', 'V1-D-553436'),
  (NULL::uuid, 'Jardim Palos Verdes', 'jardim-palos-verdes', 'V1-D-515998'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-515999'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-516000'),
  (NULL::uuid, 'Jardim Paraíso II', 'jardim-paraiso-ii', 'V1-D-516001'),
  (NULL::uuid, 'Jardim Peabiru', 'jardim-peabiru', 'V1-D-516002'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-516003'),
  (NULL::uuid, 'Jardim Real Park', 'jardim-real-park', 'V1-D-516005'),
  (NULL::uuid, 'Jardim Reflorenda', 'jardim-reflorenda', 'V1-D-516006'),
  (NULL::uuid, 'Jardim Riviera', 'jardim-riviera', 'V1-D-516007'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-516008'),
  (NULL::uuid, 'Jardim Santa Eliza', 'jardim-santa-eliza', 'V1-D-516009'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-516010'),
  (NULL::uuid, 'Jardim Santa Thereza', 'jardim-santa-thereza', 'V1-D-516011'),
  (NULL::uuid, 'Jardim Santo Inácio (Rubião Junior)', 'jardim-santo-inacio-rubiao-junior', 'V1-D-553444'),
  (NULL::uuid, 'Jardim Saúde (Rubião Junior)', 'jardim-saude-rubiao-junior', 'V1-D-553442'),
  (NULL::uuid, 'Jardim Shangri-lá', 'jardim-shangri-la', 'V1-D-531029'),
  (NULL::uuid, 'Jardim São José (Rubião Junior)', 'jardim-sao-jose-rubiao-junior', 'V1-D-553437'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-516012'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-516013'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-516014'),
  (NULL::uuid, 'Jardim Vista Linda', 'jardim-vista-linda', 'V1-D-516015'),
  (NULL::uuid, 'Jardim Ypê', 'jardim-ype', 'V1-D-554171'),
  (NULL::uuid, 'Loteamento Jardim Eldorado', 'loteamento-jardim-eldorado', 'V1-D-516017'),
  (NULL::uuid, 'Loteamento Recreio Barra do Capivara (Vitoriana)', 'loteamento-recreio-barra-do-capivara-vitoriana', 'V1-D-554342'),
  (NULL::uuid, 'Nova Califórnia II (Rubião Junior)', 'nova-california-ii-rubiao-junior', 'V1-D-555136'),
  (NULL::uuid, 'Pardilho', 'pardilho', 'V1-D-495321'),
  (NULL::uuid, 'Park Residencial Convívio', 'park-residencial-convivio', 'V1-D-516018'),
  (NULL::uuid, 'Parque Bela Vista (Rubião Junior)', 'parque-bela-vista-rubiao-junior', 'V1-D-554499'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-516022'),
  (NULL::uuid, 'Parque Marajoara', 'parque-marajoara', 'V1-D-516023'),
  (NULL::uuid, 'Parque Residencial Nazaré', 'parque-residencial-nazare', 'V1-D-516024'),
  (NULL::uuid, 'Parque Residencial Primavera', 'parque-residencial-primavera', 'V1-D-516025'),
  (NULL::uuid, 'Parque Residencial Serra Negra', 'parque-residencial-serra-negra', 'V1-D-535909'),
  (NULL::uuid, 'Parque Residencial Vinte e Quatro de Maio', 'parque-residencial-vinte-e-quatro-de-maio', 'V1-D-516027'),
  (NULL::uuid, 'Parque Residencial dos Comerciários', 'parque-residencial-dos-comerciarios', 'V1-D-531017'),
  (NULL::uuid, 'Parque Santa Inês', 'parque-santa-ines', 'V1-D-531014'),
  (NULL::uuid, 'Parque Santo Antonio da Cascatinha (Rubião Junior)', 'parque-santo-antonio-da-cascatinha-rubiao-junior', 'V1-D-554501'),
  (NULL::uuid, 'Parque São Domingos', 'parque-sao-domingos', 'V1-D-516028'),
  (NULL::uuid, 'Parque das Cascatas', 'parque-das-cascatas', 'V1-D-516019'),
  (NULL::uuid, 'Parque dos Laranjais', 'parque-dos-laranjais', 'V1-D-516020'),
  (NULL::uuid, 'Parque dos Pinheiros', 'parque-dos-pinheiros', 'V1-D-516021'),
  (NULL::uuid, 'Portal Nova Cidade', 'portal-nova-cidade', 'V1-D-493388'),
  (NULL::uuid, 'Portal das Brisas', 'portal-das-brisas', 'V1-D-516030'),
  (NULL::uuid, 'Porto Said (Vitoriana)', 'porto-said-vitoriana', 'V1-D-554349'),
  (NULL::uuid, 'Querência do Rio Bonito (Vitoriana)', 'querencia-do-rio-bonito-vitoriana', 'V1-D-554346'),
  (NULL::uuid, 'Rancho Alvorada (Vitoriana)', 'rancho-alvorada-vitoriana', 'V1-D-554351'),
  (NULL::uuid, 'Recanto Azul', 'recanto-azul', 'V1-D-516032'),
  (NULL::uuid, 'Recanto da Amizade', 'recanto-da-amizade', 'V1-D-516033'),
  (NULL::uuid, 'Recanto Árvore Grande', 'recanto-arvore-grande', 'V1-D-516031'),
  (NULL::uuid, 'Recreio Jardim da Mina (Vitoriana)', 'recreio-jardim-da-mina-vitoriana', 'V1-D-554348'),
  (NULL::uuid, 'Recreio Retiro do Rio Bonito (Vitoriana)', 'recreio-retiro-do-rio-bonito-vitoriana', 'V1-D-554347'),
  (NULL::uuid, 'Residencial Arlindo Durante', 'residencial-arlindo-durante', 'V1-D-531030'),
  (NULL::uuid, 'Residencial Cedro', 'residencial-cedro', 'V1-D-549199'),
  (NULL::uuid, 'Residencial Indaiá', 'residencial-indaia', 'V1-D-554762'),
  (NULL::uuid, 'Residencial Santa Helena', 'residencial-santa-helena', 'V1-D-554263'),
  (NULL::uuid, 'Residencial Vila Di Capri', 'residencial-vila-di-capri', 'V1-D-554343'),
  (NULL::uuid, 'Santa Maria I', 'santa-maria-i', 'V1-D-553683'),
  (NULL::uuid, 'Sociedade Hípica de Botucatu', 'sociedade-hipica-de-botucatu', 'V1-D-553690'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-516034'),
  (NULL::uuid, 'Vila Angela', 'vila-angela', 'V1-D-516035'),
  (NULL::uuid, 'Vila Antártica', 'vila-antartica', 'V1-D-516036'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-553129'),
  (NULL::uuid, 'Vila Assumpção', 'vila-assumpcao', 'V1-D-516038'),
  (NULL::uuid, 'Vila Auxiliadora', 'vila-auxiliadora', 'V1-D-516039'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-516040'),
  (NULL::uuid, 'Vila Carmelo', 'vila-carmelo', 'V1-D-516041'),
  (NULL::uuid, 'Vila Casa Branca', 'vila-casa-branca', 'V1-D-516042'),
  (NULL::uuid, 'Vila Cidade Jardim', 'vila-cidade-jardim', 'V1-D-516043'),
  (NULL::uuid, 'Vila Cintra', 'vila-cintra', 'V1-D-516044'),
  (NULL::uuid, 'Vila Contin', 'vila-contin', 'V1-D-516045'),
  (NULL::uuid, 'Vila Ema', 'vila-ema', 'V1-D-516047'),
  (NULL::uuid, 'Vila Eny', 'vila-eny', 'V1-D-516048'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-516049'),
  (NULL::uuid, 'Vila Ferroviária', 'vila-ferroviaria', 'V1-D-516050'),
  (NULL::uuid, 'Vila Formosa (Rubião Junior)', 'vila-formosa-rubiao-junior', 'V1-D-553438'),
  (NULL::uuid, 'Vila Guimarães', 'vila-guimaraes', 'V1-D-516053'),
  (NULL::uuid, 'Vila Jahu', 'vila-jahu', 'V1-D-516054'),
  (NULL::uuid, 'Vila Juliana', 'vila-juliana', 'V1-D-516055'),
  (NULL::uuid, 'Vila Lavapés', 'vila-lavapes', 'V1-D-516056'),
  (NULL::uuid, 'Vila Lizzeti', 'vila-lizzeti', 'V1-D-516058'),
  (NULL::uuid, 'Vila Longo', 'vila-longo', 'V1-D-516059'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-516060'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-516061'),
  (NULL::uuid, 'Vila Moreira', 'vila-moreira', 'V1-D-516062'),
  (NULL::uuid, 'Vila Nelo Cariola', 'vila-nelo-cariola', 'V1-D-516063'),
  (NULL::uuid, 'Vila Nogueira', 'vila-nogueira', 'V1-D-516064'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-516065'),
  (NULL::uuid, 'Vila Nova Botucatu', 'vila-nova-botucatu', 'V1-D-516066'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-516067'),
  (NULL::uuid, 'Vila Padovan', 'vila-padovan', 'V1-D-516068'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-516069'),
  (NULL::uuid, 'Vila Paraíso (Rubião Junior)', 'vila-paraiso-rubiao-junior', 'V1-D-553439'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-516070'),
  (NULL::uuid, 'Vila Pinheiro Machado', 'vila-pinheiro-machado', 'V1-D-516072'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-516073'),
  (NULL::uuid, 'Vila Real de Barra Bonita (Vitoriana)', 'vila-real-de-barra-bonita-vitoriana', 'V1-D-554350'),
  (NULL::uuid, 'Vila Rodrigues Alves', 'vila-rodrigues-alves', 'V1-D-516074'),
  (NULL::uuid, 'Vila Santa Catarina', 'vila-santa-catarina', 'V1-D-537778'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-516076'),
  (NULL::uuid, 'Vila Santa Elizabeth', 'vila-santa-elizabeth', 'V1-D-550479'),
  (NULL::uuid, 'Vila Santa Inês (Rubião Junior)', 'vila-santa-ines-rubiao-junior', 'V1-D-553441'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-516077'),
  (NULL::uuid, 'Vila Santa Therezinha de Menino Jesus', 'vila-santa-therezinha-de-menino-jesus', 'V1-D-516078'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-516079'),
  (NULL::uuid, 'Vila Silvinha', 'vila-silvinha', 'V1-D-516084'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-516085'),
  (NULL::uuid, 'Vila Sorocabana', 'vila-sorocabana', 'V1-D-516086'),
  (NULL::uuid, 'Vila Sueleny (Rubião Junior)', 'vila-sueleny-rubiao-junior', 'V1-D-553785'),
  (NULL::uuid, 'Vila São Judas Thadeu', 'vila-sao-judas-thadeu', 'V1-D-516081'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-516083'),
  (NULL::uuid, 'Vila São Lúcio', 'vila-sao-lucio', 'V1-D-516082'),
  (NULL::uuid, 'Vila dos Lavradores', 'vila-dos-lavradores', 'V1-D-516057'),
  (NULL::uuid, 'Vila Éden', 'vila-eden', 'V1-D-516046'),
  (NULL::uuid, 'Vitoriana', 'vitoriana', 'V1-D-553647'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-551145')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bragança Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bragança Paulista', 'SP', 'braganca-paulista', 'V1-C-108992', 3507605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agudo dos Frias', 'agudo-dos-frias', 'V1-D-491010'),
  (NULL::uuid, 'Altos de Bragança', 'altos-de-braganca', 'V1-D-552196'),
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-516157'),
  (NULL::uuid, 'Arara dos Pereiras', 'arara-dos-pereiras', 'V1-D-1560187'),
  (NULL::uuid, 'Araras Pereiras', 'araras-pereiras', 'V1-D-493048'),
  (NULL::uuid, 'Araras dos Mori', 'araras-dos-mori', 'V1-D-1560214'),
  (NULL::uuid, 'Atibaianos', 'atibaianos', 'V1-D-495340'),
  (NULL::uuid, 'Bairro Sete Barras', 'bairro-sete-barras', 'V1-D-1559420'),
  (NULL::uuid, 'Bairro da Marina', 'bairro-da-marina', 'V1-D-1560412'),
  (NULL::uuid, 'Bairro do Agudo', 'bairro-do-agudo', 'V1-D-1560198'),
  (NULL::uuid, 'Bairro do Barreiro', 'bairro-do-barreiro', 'V1-D-1560170'),
  (NULL::uuid, 'Bairro do Menin', 'bairro-do-menin', 'V1-D-1560183'),
  (NULL::uuid, 'Bairro do Uberaba', 'bairro-do-uberaba', 'V1-D-554107'),
  (NULL::uuid, 'Biriça do Campinho', 'birica-do-campinho', 'V1-D-1560203'),
  (NULL::uuid, 'Biriça do Valado', 'birica-do-valado', 'V1-D-556652'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-1560169'),
  (NULL::uuid, 'Boa Vista dos Silva', 'boa-vista-dos-silva', 'V1-D-554511'),
  (NULL::uuid, 'Bocaina', 'bocaina', 'V1-D-555123'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-554564'),
  (NULL::uuid, 'Bom Retiro dos Mourão', 'bom-retiro-dos-mourao', 'V1-D-1560235'),
  (NULL::uuid, 'Bosques da Pedra', 'bosques-da-pedra', 'V1-D-550675'),
  (NULL::uuid, 'Brasil', 'brasil', 'V1-D-551126'),
  (NULL::uuid, 'Campinho', 'campinho', 'V1-D-556651'),
  (NULL::uuid, 'Campo Novo', 'campo-novo', 'V1-D-552195'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516090'),
  (NULL::uuid, 'Centro Industrial Rafael Diniz', 'centro-industrial-rafael-diniz', 'V1-D-1560101'),
  (NULL::uuid, 'Centro Industrial Raphael Diniz', 'centro-industrial-raphael-diniz', 'V1-D-551844'),
  (NULL::uuid, 'Chácara Alvorada', 'chacara-alvorada', 'V1-D-552192'),
  (NULL::uuid, 'Chácara Fernão Dias', 'chacara-fernao-dias', 'V1-D-550674'),
  (NULL::uuid, 'Chácara Julieta Cristina', 'chacara-julieta-cristina', 'V1-D-551592'),
  (NULL::uuid, 'Chácara Portal das Estâncias', 'chacara-portal-das-estancias', 'V1-D-540309'),
  (NULL::uuid, 'Chácaras Luzia Vicente', 'chacaras-luzia-vicente', 'V1-D-555176'),
  (NULL::uuid, 'Chácaras Santo André', 'chacaras-santo-andre', 'V1-D-1560281'),
  (NULL::uuid, 'Chácaras São Conrado', 'chacaras-sao-conrado', 'V1-D-550729'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-550119'),
  (NULL::uuid, 'Cidade Planejada I', 'cidade-planejada-i', 'V1-D-516094'),
  (NULL::uuid, 'Cidade Planejada II', 'cidade-planejada-ii', 'V1-D-516095'),
  (NULL::uuid, 'Cidade Universitária', 'cidade-universitaria', 'V1-D-1560410'),
  (NULL::uuid, 'Colinas da Mantiqueira', 'colinas-da-mantiqueira', 'V1-D-491088'),
  (NULL::uuid, 'Condomínio Berbari II', 'condominio-berbari-ii', 'V1-D-1560163'),
  (NULL::uuid, 'Condomínio Campo Verde', 'condominio-campo-verde', 'V1-D-1559646'),
  (NULL::uuid, 'Condomínio Jardim Flamboyan', 'condominio-jardim-flamboyan', 'V1-D-1560044'),
  (NULL::uuid, 'Condomínio Jardim das Palmeiras', 'condominio-jardim-das-palmeiras', 'V1-D-516096'),
  (NULL::uuid, 'Condomínio Parque Imperador', 'condominio-parque-imperador', 'V1-D-1557682'),
  (NULL::uuid, 'Condomínio Portal da Serra', 'condominio-portal-da-serra', 'V1-D-1559659'),
  (NULL::uuid, 'Condomínio Quinta da Baroneza II', 'condominio-quinta-da-baroneza-ii', 'V1-D-1560027'),
  (NULL::uuid, 'Condomínio Residencial Campos do Conde', 'condominio-residencial-campos-do-conde', 'V1-D-495339'),
  (NULL::uuid, 'Condomínio Residencial Euroville', 'condominio-residencial-euroville', 'V1-D-1560031'),
  (NULL::uuid, 'Condomínio Residencial Euroville II', 'condominio-residencial-euroville-ii', 'V1-D-1558167'),
  (NULL::uuid, 'Condomínio Residencial Fazenda Santa Helena', 'condominio-residencial-fazenda-santa-helena', 'V1-D-1560057'),
  (NULL::uuid, 'Condomínio Residencial Mirante de Bragança', 'condominio-residencial-mirante-de-braganca', 'V1-D-1560158'),
  (NULL::uuid, 'Condomínio Residencial Rosário de Fátima', 'condominio-residencial-rosario-de-fatima', 'V1-D-1560132'),
  (NULL::uuid, 'Condomínio Residencial Santa Helena', 'condominio-residencial-santa-helena', 'V1-D-1560106'),
  (NULL::uuid, 'Condomínio Residencial Sunset Village', 'condominio-residencial-sunset-village', 'V1-D-1559423'),
  (NULL::uuid, 'Condomínio Residencial Vereda América', 'condominio-residencial-vereda-america', 'V1-D-1560127'),
  (NULL::uuid, 'Condomínio Residencial Vila Rica', 'condominio-residencial-vila-rica', 'V1-D-1559649'),
  (NULL::uuid, 'Condomínio Residencial e Comercial Fazenda Santa Petronilla', 'condominio-residencial-e-comercial-fazenda-santa-petronilla', 'V1-D-1559421'),
  (NULL::uuid, 'Condomínio Terras de Santa Cruz', 'condominio-terras-de-santa-cruz', 'V1-D-556555'),
  (NULL::uuid, 'Condomínio Vale das Águas', 'condominio-vale-das-aguas', 'V1-D-1559419'),
  (NULL::uuid, 'Condomínio Villa Real de Bragança', 'condominio-villa-real-de-braganca', 'V1-D-556837'),
  (NULL::uuid, 'Condomínio Villa Verde Bragança', 'condominio-villa-verde-braganca', 'V1-D-556845'),
  (NULL::uuid, 'Conjunto Habitacional Angelo Magrini Lisa', 'conjunto-habitacional-angelo-magrini-lisa', 'V1-D-1560416'),
  (NULL::uuid, 'Conjunto Habitacional Francisco Sabella', 'conjunto-habitacional-francisco-sabella', 'V1-D-551765'),
  (NULL::uuid, 'Conjunto Habitacional Nova Cidade', 'conjunto-habitacional-nova-cidade', 'V1-D-552030'),
  (NULL::uuid, 'Conjunto Residencial Nilo Torres Salema', 'conjunto-residencial-nilo-torres-salema', 'V1-D-1560317'),
  (NULL::uuid, 'Cruzeiro', 'cruzeiro', 'V1-D-516098'),
  (NULL::uuid, 'Curitibanos', 'curitibanos', 'V1-D-551744'),
  (NULL::uuid, 'Estância Bragança', 'estancia-braganca', 'V1-D-552341'),
  (NULL::uuid, 'Floresta de São Vicente', 'floresta-de-sao-vicente', 'V1-D-495097'),
  (NULL::uuid, 'Green Park', 'green-park', 'V1-D-1560223'),
  (NULL::uuid, 'Guaripocaba', 'guaripocaba', 'V1-D-550014'),
  (NULL::uuid, 'Guaripocaba dos Souzas', 'guaripocaba-dos-souzas', 'V1-D-1560266'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-516103'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-551664'),
  (NULL::uuid, 'Jardim Aracati', 'jardim-aracati', 'V1-D-554561'),
  (NULL::uuid, 'Jardim Araguari', 'jardim-araguari', 'V1-D-554562'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-552409'),
  (NULL::uuid, 'Jardim California', 'jardim-california', 'V1-D-495096'),
  (NULL::uuid, 'Jardim Carlota', 'jardim-carlota', 'V1-D-551828'),
  (NULL::uuid, 'Jardim Comendador Cardoso', 'jardim-comendador-cardoso', 'V1-D-516109'),
  (NULL::uuid, 'Jardim Doutor Júlio de Mesquita Filho', 'jardim-doutor-julio-de-mesquita-filho', 'V1-D-550319'),
  (NULL::uuid, 'Jardim Estancia Santana', 'jardim-estancia-santana', 'V1-D-550348'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-516118'),
  (NULL::uuid, 'Jardim Flamboyan', 'jardim-flamboyan', 'V1-D-555194'),
  (NULL::uuid, 'Jardim Iguatemi', 'jardim-iguatemi', 'V1-D-552193'),
  (NULL::uuid, 'Jardim Lago do Moinho', 'jardim-lago-do-moinho', 'V1-D-549651'),
  (NULL::uuid, 'Jardim Maria Augusta', 'jardim-maria-augusta', 'V1-D-494954'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-516122'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-551842'),
  (NULL::uuid, 'Jardim Nova Bragança', 'jardim-nova-braganca', 'V1-D-516123'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-516125'),
  (NULL::uuid, 'Jardim Panorama II', 'jardim-panorama-ii', 'V1-D-1560290'),
  (NULL::uuid, 'Jardim Paturi', 'jardim-paturi', 'V1-D-551841'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-552405'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-550670'),
  (NULL::uuid, 'Jardim Recanto Alegre', 'jardim-recanto-alegre', 'V1-D-552404'),
  (NULL::uuid, 'Jardim Recreio', 'jardim-recreio', 'V1-D-516128'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-495095'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-553628'),
  (NULL::uuid, 'Jardim Santa Paulina', 'jardim-santa-paulina', 'V1-D-553669'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-516130'),
  (NULL::uuid, 'Jardim Sevilha', 'jardim-sevilha', 'V1-D-554437'),
  (NULL::uuid, 'Jardim Solar', 'jardim-solar', 'V1-D-1560305'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-555284'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-516133'),
  (NULL::uuid, 'Jardim São Lourenço', 'jardim-sao-lourenco', 'V1-D-516134'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-516135'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-552194'),
  (NULL::uuid, 'Jardim da Fraternidade', 'jardim-da-fraternidade', 'V1-D-552413'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-550318'),
  (NULL::uuid, 'Jardim do Cedro', 'jardim-do-cedro', 'V1-D-551804'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-552777'),
  (NULL::uuid, 'Jardim do Sul', 'jardim-do-sul', 'V1-D-550673'),
  (NULL::uuid, 'Jardim Águas Claras', 'jardim-aguas-claras', 'V1-D-516101'),
  (NULL::uuid, 'Jardins', 'jardins', 'V1-D-551134'),
  (NULL::uuid, 'Lagos de Santa Helena', 'lagos-de-santa-helena', 'V1-D-550671'),
  (NULL::uuid, 'Lavapés', 'lavapes', 'V1-D-552401'),
  (NULL::uuid, 'Loteamento Aeródromo Vale Eldorado', 'loteamento-aerodromo-vale-eldorado', 'V1-D-556557'),
  (NULL::uuid, 'Loteamento Bragança Paulista Lotes Urbanizados', 'loteamento-braganca-paulista-lotes-urbanizados', 'V1-D-1560312'),
  (NULL::uuid, 'Loteamento Mega Centro Empresarial', 'loteamento-mega-centro-empresarial', 'V1-D-1559650'),
  (NULL::uuid, 'Loteamento Pinheiral de Santa Helena', 'loteamento-pinheiral-de-santa-helena', 'V1-D-1560287'),
  (NULL::uuid, 'Loteamento Vila Romana', 'loteamento-vila-romana', 'V1-D-1559661'),
  (NULL::uuid, 'Matadouro', 'matadouro', 'V1-D-516139'),
  (NULL::uuid, 'Morro Grande da Boa Vista', 'morro-grande-da-boa-vista', 'V1-D-555281'),
  (NULL::uuid, 'Mãe dos Homens', 'mae-dos-homens', 'V1-D-491087'),
  (NULL::uuid, 'Núcleo Habitacional Padre Aldo Bolini', 'nucleo-habitacional-padre-aldo-bolini', 'V1-D-1559653'),
  (NULL::uuid, 'Núcleo Residencial Henedina Rodrigues Cortez', 'nucleo-residencial-henedina-rodrigues-cortez', 'V1-D-533493'),
  (NULL::uuid, 'Paineiras de Bragança', 'paineiras-de-braganca', 'V1-D-1560179'),
  (NULL::uuid, 'Parque Brasil', 'parque-brasil', 'V1-D-516141'),
  (NULL::uuid, 'Parque Caetê', 'parque-caete', 'V1-D-554638'),
  (NULL::uuid, 'Parque Residencial Rosa do Sul', 'parque-residencial-rosa-do-sul', 'V1-D-1560263'),
  (NULL::uuid, 'Parque das Faculdades', 'parque-das-faculdades', 'V1-D-554632'),
  (NULL::uuid, 'Parque dos Estados', 'parque-dos-estados', 'V1-D-551591'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-516144'),
  (NULL::uuid, 'Portal São Marcelo', 'portal-sao-marcelo', 'V1-D-550705'),
  (NULL::uuid, 'Porto Bragança', 'porto-braganca', 'V1-D-1560176'),
  (NULL::uuid, 'Quinta da Baroneza', 'quinta-da-baroneza', 'V1-D-550264'),
  (NULL::uuid, 'Quinta da Baroneza II', 'quinta-da-baroneza-ii', 'V1-D-1560095'),
  (NULL::uuid, 'Quinta do Barão', 'quinta-do-barao', 'V1-D-551754'),
  (NULL::uuid, 'Quintas da Baronesa', 'quintas-da-baronesa', 'V1-D-1560285'),
  (NULL::uuid, 'Quintas de Bragança', 'quintas-de-braganca', 'V1-D-551745'),
  (NULL::uuid, 'Recanto Amapola', 'recanto-amapola', 'V1-D-550120'),
  (NULL::uuid, 'Recanto Maranata', 'recanto-maranata', 'V1-D-552340'),
  (NULL::uuid, 'Recanto dos Ipês', 'recanto-dos-ipes', 'V1-D-495094'),
  (NULL::uuid, 'Residencial Alvorada', 'residencial-alvorada', 'V1-D-1560080'),
  (NULL::uuid, 'Residencial Campos de Bragança', 'residencial-campos-de-braganca', 'V1-D-1560168'),
  (NULL::uuid, 'Residencial Campos do Conde', 'residencial-campos-do-conde', 'V1-D-1560276'),
  (NULL::uuid, 'Residencial Colinas de São Francisco', 'residencial-colinas-de-sao-francisco', 'V1-D-516112'),
  (NULL::uuid, 'Residencial Euroville', 'residencial-euroville', 'V1-D-533498'),
  (NULL::uuid, 'Residencial Floresta São Vicente', 'residencial-floresta-sao-vicente', 'V1-D-1559647'),
  (NULL::uuid, 'Residencial Hípica Jaguari', 'residencial-hipica-jaguari', 'V1-D-516149'),
  (NULL::uuid, 'Residencial Monreale', 'residencial-monreale', 'V1-D-1559660'),
  (NULL::uuid, 'Residencial Piemonte', 'residencial-piemonte', 'V1-D-1558048'),
  (NULL::uuid, 'Residencial Quinta dos Vinhedos', 'residencial-quinta-dos-vinhedos', 'V1-D-556649'),
  (NULL::uuid, 'Residencial Rosário de Fátima', 'residencial-rosario-de-fatima', 'V1-D-516150'),
  (NULL::uuid, 'Residencial Rotterdam', 'residencial-rotterdam', 'V1-D-1560160'),
  (NULL::uuid, 'Residencial San Vitale', 'residencial-san-vitale', 'V1-D-1559424'),
  (NULL::uuid, 'Residencial Santa Helena', 'residencial-santa-helena', 'V1-D-516129'),
  (NULL::uuid, 'Residencial Vale das Emas', 'residencial-vale-das-emas', 'V1-D-1560165'),
  (NULL::uuid, 'Residencial Vem Viver', 'residencial-vem-viver', 'V1-D-554854'),
  (NULL::uuid, 'Residencial Vino Barolo', 'residencial-vino-barolo', 'V1-D-556650'),
  (NULL::uuid, 'Residencial das Ilhas', 'residencial-das-ilhas', 'V1-D-533491'),
  (NULL::uuid, 'Residencial dos Ipês I', 'residencial-dos-ipes-i', 'V1-D-1560417'),
  (NULL::uuid, 'Residencial dos Ipês III', 'residencial-dos-ipes-iii', 'V1-D-1560226'),
  (NULL::uuid, 'Residencial dos Lagos', 'residencial-dos-lagos', 'V1-D-551755'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-492561'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-516152'),
  (NULL::uuid, 'Serrinha', 'serrinha', 'V1-D-1560086'),
  (NULL::uuid, 'Sete Pontes', 'sete-pontes', 'V1-D-491983'),
  (NULL::uuid, 'Sunset Village', 'sunset-village', 'V1-D-495093'),
  (NULL::uuid, 'Sunset Village Residencial', 'sunset-village-residencial', 'V1-D-1559422'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-550669'),
  (NULL::uuid, 'Tanque do Moinho', 'tanque-do-moinho', 'V1-D-1560301'),
  (NULL::uuid, 'Toró', 'toro', 'V1-D-553569'),
  (NULL::uuid, 'Valado', 'valado', 'V1-D-1560414'),
  (NULL::uuid, 'Vale Encantado', 'vale-encantado', 'V1-D-551811'),
  (NULL::uuid, 'Vale das Águas', 'vale-das-aguas', 'V1-D-556814'),
  (NULL::uuid, 'Vila Batista', 'vila-batista', 'V1-D-1559651'),
  (NULL::uuid, 'Vila Bernadete', 'vila-bernadete', 'V1-D-1559652'),
  (NULL::uuid, 'Vila Bianchi', 'vila-bianchi', 'V1-D-1560123'),
  (NULL::uuid, 'Vila Bocaina', 'vila-bocaina', 'V1-D-1560310'),
  (NULL::uuid, 'Vila Celina', 'vila-celina', 'V1-D-552684'),
  (NULL::uuid, 'Vila David', 'vila-david', 'V1-D-554577'),
  (NULL::uuid, 'Vila Davis Lang', 'vila-davis-lang', 'V1-D-550672'),
  (NULL::uuid, 'Vila Edna', 'vila-edna', 'V1-D-551723'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-551590'),
  (NULL::uuid, 'Vila Flora', 'vila-flora', 'V1-D-556065'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-554586'),
  (NULL::uuid, 'Vila Gato', 'vila-gato', 'V1-D-552402'),
  (NULL::uuid, 'Vila Maria José', 'vila-maria-jose', 'V1-D-1560415'),
  (NULL::uuid, 'Vila Mota', 'vila-mota', 'V1-D-516173'),
  (NULL::uuid, 'Vila Municipal', 'vila-municipal', 'V1-D-516174'),
  (NULL::uuid, 'Vila Sant'' Ana', 'vila-sant-ana', 'V1-D-554585'),
  (NULL::uuid, 'Vila Santa Cristina', 'vila-santa-cristina', 'V1-D-1559648'),
  (NULL::uuid, 'Vila Santa Filomena', 'vila-santa-filomena', 'V1-D-1560411'),
  (NULL::uuid, 'Vila Santa Libânia', 'vila-santa-libania', 'V1-D-516182'),
  (NULL::uuid, 'Vila São Caetano', 'vila-sao-caetano', 'V1-D-551810'),
  (NULL::uuid, 'Vila Sônia', 'vila-sonia', 'V1-D-552779'),
  (NULL::uuid, 'Vila Vicchiatti', 'vila-vicchiatti', 'V1-D-1560413'),
  (NULL::uuid, 'Villa Toscana', 'villa-toscana', 'V1-D-1560118'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490772'),
  (NULL::uuid, 'Água Comprida', 'agua-comprida', 'V1-D-492027'),
  (NULL::uuid, 'Área Rural de Bragança Paulista', 'area-rural-de-braganca-paulista', 'V1-D-1560159'),
  (NULL::uuid, 'Área Rural de São José dos Campos', 'area-rural-de-sao-jose-dos-campos', 'V1-D-1560164')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Braúna/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Braúna', 'SP', 'brauna', 'V1-C-108995', 3507704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535662')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brejo Alegre/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brejo Alegre', 'SP', 'brejo-alegre', 'V1-C-108996', 3507753, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537692')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507753
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brodowski/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brodowski', 'SP', 'brodowski', 'V1-C-108997', 3507803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537550'),
  (NULL::uuid, 'Vila Cristal', 'vila-cristal', 'V1-D-490587')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brotas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brotas', 'SP', 'brotas', 'V1-C-108998', 3507902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campo Redondo', 'campo-redondo', 'V1-D-491861'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534565'),
  (NULL::uuid, 'Jardim Santa Amélia', 'jardim-santa-amelia', 'V1-D-490863')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3507902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Buri/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Buri', 'SP', 'buri', 'V1-C-109000', 3508009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535588'),
  (NULL::uuid, 'Indaiatuba/Matão', 'indaiatubamatao', 'V1-D-548622')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Buritama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Buritama', 'SP', 'buritama', 'V1-C-109001', 3508108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535715')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Buritizal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Buritizal', 'SP', 'buritizal', 'V1-C-109002', 3508207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537552')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cabrália Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cabrália Paulista', 'SP', 'cabralia-paulista', 'V1-C-109003', 3508306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535671')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cabreúva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cabreúva', 'SP', 'cabreuva', 'V1-C-109004', 3508405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bananal', 'bananal', 'V1-D-493016'),
  (NULL::uuid, 'Barrinha', 'barrinha', 'V1-D-490841'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535589'),
  (NULL::uuid, 'Jacaré', 'jacare', 'V1-D-494752'),
  (NULL::uuid, 'Pinhal', 'pinhal', 'V1-D-537687'),
  (NULL::uuid, 'Portal Concórdia', 'portal-concordia', 'V1-D-492110'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-491138'),
  (NULL::uuid, 'Vilarejo', 'vilarejo', 'V1-D-492626')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caçapava/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caçapava', 'SP', 'cacapava', 'V1-C-109005', 3508504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro da Serrinha', 'bairro-da-serrinha', 'V1-D-1558138'),
  (NULL::uuid, 'Bairro do Grama', 'bairro-do-grama', 'V1-D-553317'),
  (NULL::uuid, 'Bairro do Paiol', 'bairro-do-paiol', 'V1-D-553586'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-553397'),
  (NULL::uuid, 'Borda da Mata', 'borda-da-mata', 'V1-D-534029'),
  (NULL::uuid, 'Caçapava Velha', 'cacapava-velha', 'V1-D-516188'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516189'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-553582'),
  (NULL::uuid, 'Chácara Germana', 'chacara-germana', 'V1-D-530205'),
  (NULL::uuid, 'Chácara Ipês', 'chacara-ipes', 'V1-D-530223'),
  (NULL::uuid, 'Chácara Itamarati', 'chacara-itamarati', 'V1-D-530210'),
  (NULL::uuid, 'Chácara Marambaia', 'chacara-marambaia', 'V1-D-530209'),
  (NULL::uuid, 'Chácara Recanto Itamarati II', 'chacara-recanto-itamarati-ii', 'V1-D-534080'),
  (NULL::uuid, 'Chácara Recreio Taquaral', 'chacara-recreio-taquaral', 'V1-D-530228'),
  (NULL::uuid, 'Chácara Santa Rosa', 'chacara-santa-rosa', 'V1-D-553585'),
  (NULL::uuid, 'Chácara Santo Antonio', 'chacara-santo-antonio', 'V1-D-534033'),
  (NULL::uuid, 'Chácara São Joaquim', 'chacara-sao-joaquim', 'V1-D-530211'),
  (NULL::uuid, 'Chácara São Judas Tadeu', 'chacara-sao-judas-tadeu', 'V1-D-530219'),
  (NULL::uuid, 'Chácaras Encosta de São Carlos', 'chacaras-encosta-de-sao-carlos', 'V1-D-551056'),
  (NULL::uuid, 'Chácaras Santa Rita', 'chacaras-santa-rita', 'V1-D-516190'),
  (NULL::uuid, 'Condomínio Bom Jesus', 'condominio-bom-jesus', 'V1-D-530222'),
  (NULL::uuid, 'Condomínio Residencial Ecopark Bourbon', 'condominio-residencial-ecopark-bourbon', 'V1-D-1558001'),
  (NULL::uuid, 'Condomínio Terras do Vale', 'condominio-terras-do-vale', 'V1-D-1557874'),
  (NULL::uuid, 'Conjunto Residencial Inocoop', 'conjunto-residencial-inocoop', 'V1-D-553314'),
  (NULL::uuid, 'Estrada do Pedregulho', 'estrada-do-pedregulho', 'V1-D-1558144'),
  (NULL::uuid, 'Guadalupe', 'guadalupe', 'V1-D-1558139'),
  (NULL::uuid, 'Guamirim', 'guamirim', 'V1-D-549645'),
  (NULL::uuid, 'Jardim Amália', 'jardim-amalia', 'V1-D-1558140'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-1558141'),
  (NULL::uuid, 'Jardim Campo Grande', 'jardim-campo-grande', 'V1-D-516197'),
  (NULL::uuid, 'Jardim Caçapava', 'jardim-cacapava', 'V1-D-516196'),
  (NULL::uuid, 'Jardim Jequitibá', 'jardim-jequitiba', 'V1-D-1558143'),
  (NULL::uuid, 'Jardim Julieta', 'jardim-julieta', 'V1-D-551037'),
  (NULL::uuid, 'Jardim Maria Cândida', 'jardim-maria-candida', 'V1-D-516203'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-1558142'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-530226'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-516205'),
  (NULL::uuid, 'Jardim Rafael', 'jardim-rafael', 'V1-D-516206'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-516208'),
  (NULL::uuid, 'Loteamento Jomabe II', 'loteamento-jomabe-ii', 'V1-D-530238'),
  (NULL::uuid, 'Loteamento Parque do Museu', 'loteamento-parque-do-museu', 'V1-D-1558154'),
  (NULL::uuid, 'Loteamento Pedro Rizzo I', 'loteamento-pedro-rizzo-i', 'V1-D-553580'),
  (NULL::uuid, 'Loteamento Pedro Rizzo II', 'loteamento-pedro-rizzo-ii', 'V1-D-553581'),
  (NULL::uuid, 'Loteamento Pinus de Iriguassu I', 'loteamento-pinus-de-iriguassu-i', 'V1-D-1558145'),
  (NULL::uuid, 'Loteamento Pinus de Iriguassu II', 'loteamento-pinus-de-iriguassu-ii', 'V1-D-1558146'),
  (NULL::uuid, 'Loteamento Real Park', 'loteamento-real-park', 'V1-D-551666'),
  (NULL::uuid, 'Marambaia', 'marambaia', 'V1-D-534034'),
  (NULL::uuid, 'Morada do Jataí', 'morada-do-jatai', 'V1-D-1558170'),
  (NULL::uuid, 'Parque Maria Elmira', 'parque-maria-elmira', 'V1-D-516211'),
  (NULL::uuid, 'Parque Residencial Alvorada', 'parque-residencial-alvorada', 'V1-D-516213'),
  (NULL::uuid, 'Parque Residencial Eldorado', 'parque-residencial-eldorado', 'V1-D-516214'),
  (NULL::uuid, 'Parque Residencial Iriguassu', 'parque-residencial-iriguassu', 'V1-D-516215'),
  (NULL::uuid, 'Parque Residencial Maria Elmira', 'parque-residencial-maria-elmira', 'V1-D-516216'),
  (NULL::uuid, 'Parque Residencial Nova Caçapava', 'parque-residencial-nova-cacapava', 'V1-D-516217'),
  (NULL::uuid, 'Parque Residencial Santo André', 'parque-residencial-santo-andre', 'V1-D-543027'),
  (NULL::uuid, 'Perinho', 'perinho', 'V1-D-530225'),
  (NULL::uuid, 'Piedade', 'piedade', 'V1-D-516218'),
  (NULL::uuid, 'Portal Mantiqueira', 'portal-mantiqueira', 'V1-D-530217'),
  (NULL::uuid, 'Pousada Bandeirantes', 'pousada-bandeirantes', 'V1-D-530206'),
  (NULL::uuid, 'Quinta Samambaia', 'quinta-samambaia', 'V1-D-530239'),
  (NULL::uuid, 'Recanto do Sol', 'recanto-do-sol', 'V1-D-516219'),
  (NULL::uuid, 'Recanto dos Camargos', 'recanto-dos-camargos', 'V1-D-553584'),
  (NULL::uuid, 'Recanto dos Pereiras', 'recanto-dos-pereiras', 'V1-D-553583'),
  (NULL::uuid, 'Reserva do Vale', 'reserva-do-vale', 'V1-D-1558005'),
  (NULL::uuid, 'Residencial Aldeias da Serra', 'residencial-aldeias-da-serra', 'V1-D-530212'),
  (NULL::uuid, 'Residencial Alta Vista 2', 'residencial-alta-vista-2', 'V1-D-1558063'),
  (NULL::uuid, 'Residencial Amor', 'residencial-amor', 'V1-D-1558004'),
  (NULL::uuid, 'Residencial Borda do Campo', 'residencial-borda-do-campo', 'V1-D-553400'),
  (NULL::uuid, 'Residencial Colinas', 'residencial-colinas', 'V1-D-1558147'),
  (NULL::uuid, 'Residencial Esperança', 'residencial-esperanca', 'V1-D-530233'),
  (NULL::uuid, 'Residencial Jequitibá', 'residencial-jequitiba', 'V1-D-1558148'),
  (NULL::uuid, 'Residencial Malibu', 'residencial-malibu', 'V1-D-1558003'),
  (NULL::uuid, 'Residencial Nancy', 'residencial-nancy', 'V1-D-549609'),
  (NULL::uuid, 'Residencial Santa Helena', 'residencial-santa-helena', 'V1-D-543026'),
  (NULL::uuid, 'Residencial Terras do Vale', 'residencial-terras-do-vale', 'V1-D-491511'),
  (NULL::uuid, 'Roseirinha', 'roseirinha', 'V1-D-534035'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-543024'),
  (NULL::uuid, 'Santa Luzia II', 'santa-luzia-ii', 'V1-D-1558149'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-530224'),
  (NULL::uuid, 'Sapé I', 'sape-i', 'V1-D-530240'),
  (NULL::uuid, 'São João da Boa Vista', 'sao-joao-da-boa-vista', 'V1-D-530221'),
  (NULL::uuid, 'São Leopoldo', 'sao-leopoldo', 'V1-D-534031'),
  (NULL::uuid, 'Sítio Adriana', 'sitio-adriana', 'V1-D-534402'),
  (NULL::uuid, 'Sítio Portal Vila Rica', 'sitio-portal-vila-rica', 'V1-D-543028'),
  (NULL::uuid, 'Sítio Santa Eufrosina', 'sitio-santa-eufrosina', 'V1-D-530220'),
  (NULL::uuid, 'Sítios de Recreio Mantiqueira', 'sitios-de-recreio-mantiqueira', 'V1-D-516223'),
  (NULL::uuid, 'Tataúba', 'tatauba', 'V1-D-555121'),
  (NULL::uuid, 'Tijuco Preto', 'tijuco-preto', 'V1-D-543025'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-516224'),
  (NULL::uuid, 'Vila André Martins', 'vila-andre-martins', 'V1-D-516225'),
  (NULL::uuid, 'Vila Antônio Augusto Luiz', 'vila-antonio-augusto-luiz', 'V1-D-516226'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-534037'),
  (NULL::uuid, 'Vila Favorino', 'vila-favorino', 'V1-D-534036'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-516230'),
  (NULL::uuid, 'Vila Henrique', 'vila-henrique', 'V1-D-516231'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-549606'),
  (NULL::uuid, 'Vila Medeiros', 'vila-medeiros', 'V1-D-516235'),
  (NULL::uuid, 'Vila Menino Jesus', 'vila-menino-jesus', 'V1-D-516236'),
  (NULL::uuid, 'Vila Naly', 'vila-naly', 'V1-D-550666'),
  (NULL::uuid, 'Vila Nossa Senhora das Graças', 'vila-nossa-senhora-das-gracas', 'V1-D-549608'),
  (NULL::uuid, 'Vila Pantaleão', 'vila-pantaleao', 'V1-D-548500'),
  (NULL::uuid, 'Vila Paraíba', 'vila-paraiba', 'V1-D-516240'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-549610'),
  (NULL::uuid, 'Vila Pascoal', 'vila-pascoal', 'V1-D-516242'),
  (NULL::uuid, 'Vila Prado', 'vila-prado', 'V1-D-550667'),
  (NULL::uuid, 'Vila Quirino', 'vila-quirino', 'V1-D-552483'),
  (NULL::uuid, 'Vila Resende', 'vila-resende', 'V1-D-516246'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-516248'),
  (NULL::uuid, 'Vila Santos', 'vila-santos', 'V1-D-516249'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-516251'),
  (NULL::uuid, 'Vila Velha', 'vila-velha', 'V1-D-534030'),
  (NULL::uuid, 'Village das Flores', 'village-das-flores', 'V1-D-543039'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491587')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cachoeira Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cachoeira Paulista', 'SP', 'cachoeira-paulista', 'V1-C-109007', 3508603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535538'),
  (NULL::uuid, 'Embaú', 'embau', 'V1-D-537751')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caconde/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caconde', 'SP', 'caconde', 'V1-C-109008', 3508702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535690')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cafelândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cafelândia', 'SP', 'cafelandia', 'V1-C-109009', 3508801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535605')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caiabu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caiabu', 'SP', 'caiabu', 'V1-C-109011', 3508900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535862'),
  (NULL::uuid, 'Graminha', 'graminha', 'V1-D-537760')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3508900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caieiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caieiras', 'SP', 'caieiras', 'V1-C-109013', 3509007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alpes de Caieiras', 'alpes-de-caieiras', 'V1-D-555574'),
  (NULL::uuid, 'Calcárea', 'calcarea', 'V1-D-555571'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496454'),
  (NULL::uuid, 'Cresciúma', 'cresciuma', 'V1-D-541566'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-491963'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-492999'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-493000'),
  (NULL::uuid, 'Jardim Marcelino', 'jardim-marcelino', 'V1-D-539560'),
  (NULL::uuid, 'Jardim San Diego', 'jardim-san-diego', 'V1-D-494621'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-541567'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-491962'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-491038'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-494622'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-499637'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-531679'),
  (NULL::uuid, 'Melhoramentos', 'melhoramentos', 'V1-D-555568'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-555573'),
  (NULL::uuid, 'Nova Caieiras', 'nova-caieiras', 'V1-D-555567'),
  (NULL::uuid, 'Nova Era', 'nova-era', 'V1-D-555572'),
  (NULL::uuid, 'Parque Suíça', 'parque-suica', 'V1-D-494039'),
  (NULL::uuid, 'Parque São Rafael', 'parque-sao-rafael', 'V1-D-492998'),
  (NULL::uuid, 'Parque das Esmeraldas', 'parque-das-esmeraldas', 'V1-D-492634'),
  (NULL::uuid, 'Real Park', 'real-park', 'V1-D-494845'),
  (NULL::uuid, 'Região Central', 'regiao-central', 'V1-D-530738'),
  (NULL::uuid, 'Santa Inês', 'santa-ines', 'V1-D-555575'),
  (NULL::uuid, 'Serpa', 'serpa', 'V1-D-555569'),
  (NULL::uuid, 'Vera Tereza', 'vera-tereza', 'V1-D-555570'),
  (NULL::uuid, 'Vila Gertrudes', 'vila-gertrudes', 'V1-D-539596'),
  (NULL::uuid, 'Vila Miraval', 'vila-miraval', 'V1-D-490844'),
  (NULL::uuid, 'Vila Rosina', 'vila-rosina', 'V1-D-555576'),
  (NULL::uuid, 'Vila dos Pinheiros', 'vila-dos-pinheiros', 'V1-D-492556'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-493034')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caiuá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caiuá', 'SP', 'caiua', 'V1-C-109014', 3509106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535863'),
  (NULL::uuid, 'Núcleo do Assentamento da Agrovila III', 'nucleo-do-assentamento-da-agrovila-iii', 'V1-D-552053')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cajamar/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cajamar', 'SP', 'cajamar', 'V1-C-109015', 3509205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530739'),
  (NULL::uuid, 'Condominio Quinta das Cerejeiras', 'condominio-quinta-das-cerejeiras', 'V1-D-1560868'),
  (NULL::uuid, 'Condomínio Capital Ville', 'condominio-capital-ville', 'V1-D-491770'),
  (NULL::uuid, 'Conjunto Residencial Portalle', 'conjunto-residencial-portalle', 'V1-D-1560869'),
  (NULL::uuid, 'Guaturinho', 'guaturinho', 'V1-D-491982'),
  (NULL::uuid, 'Jordanésia', 'jordanesia', 'V1-D-499423'),
  (NULL::uuid, 'Parque Empresarial', 'parque-empresarial', 'V1-D-553001'),
  (NULL::uuid, 'Parque Panorama I', 'parque-panorama-i', 'V1-D-491507'),
  (NULL::uuid, 'Parque Panorama II', 'parque-panorama-ii', 'V1-D-491253'),
  (NULL::uuid, 'Parque Paraíso', 'parque-paraiso', 'V1-D-491762'),
  (NULL::uuid, 'Pirapora do Bom Jesus', 'pirapora-do-bom-jesus', 'V1-D-494855'),
  (NULL::uuid, 'Polvilho', 'polvilho', 'V1-D-536260'),
  (NULL::uuid, 'Ponunduva', 'ponunduva', 'V1-D-495320'),
  (NULL::uuid, 'Portais (Polvilho)', 'portais-polvilho', 'V1-D-1560862'),
  (NULL::uuid, 'Portal dos Ipês', 'portal-dos-ipes', 'V1-D-494854'),
  (NULL::uuid, 'Portal dos Ipês II', 'portal-dos-ipes-ii', 'V1-D-1560863'),
  (NULL::uuid, 'Portal dos Ipês III', 'portal-dos-ipes-iii', 'V1-D-1560865'),
  (NULL::uuid, 'Serra dos Lagos', 'serra-dos-lagos', 'V1-D-556622')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cajati/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cajati', 'SP', 'cajati', 'V1-C-109016', 3509254, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531682')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509254
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cajobi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cajobi', 'SP', 'cajobi', 'V1-C-109017', 3509304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535716')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cajuru/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cajuru', 'SP', 'cajuru', 'V1-C-109018', 3509403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535802')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campina do Monte Alegre/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campina do Monte Alegre', 'SP', 'campina-do-monte-alegre', 'V1-C-109023', 3509452, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537862')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509452
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campinas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campinas', 'SP', 'campinas', 'V1-C-109025', 3509502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '31 de Março', '31-de-marco', 'V1-D-516841'),
  (NULL::uuid, 'Agostinho Luís Pattaro', 'agostinho-luis-pattaro', 'V1-D-533584'),
  (NULL::uuid, 'Agreste', 'agreste', 'V1-D-552381'),
  (NULL::uuid, 'Alphaville - Extra Muro', 'alphaville-extra-muro', 'V1-D-490706'),
  (NULL::uuid, 'Alphaville D. Pedro 1', 'alphaville-d-pedro-1', 'V1-D-1557472'),
  (NULL::uuid, 'Alphaville D. Pedro 2', 'alphaville-d-pedro-2', 'V1-D-1557473'),
  (NULL::uuid, 'Alphaville D. Pedro 3', 'alphaville-d-pedro-3', 'V1-D-1557471'),
  (NULL::uuid, 'Alphaville Dom Pedro', 'alphaville-dom-pedro', 'V1-D-1561320'),
  (NULL::uuid, 'Alphaville Dom Pedro 2', 'alphaville-dom-pedro-2', 'V1-D-1561743'),
  (NULL::uuid, 'Alphaville Empresarial', 'alphaville-empresarial', 'V1-D-494994'),
  (NULL::uuid, 'Alto Belém', 'alto-belem', 'V1-D-551223'),
  (NULL::uuid, 'Aparecidinha', 'aparecidinha', 'V1-D-495051'),
  (NULL::uuid, 'Arruamento Fain José Feres', 'arruamento-fain-jose-feres', 'V1-D-516340'),
  (NULL::uuid, 'Arruamento Luiz Pa''ttaro', 'arruamento-luiz-pattaro', 'V1-D-534308'),
  (NULL::uuid, 'Arruamento Luiz Vicentin', 'arruamento-luiz-vicentin', 'V1-D-516776'),
  (NULL::uuid, 'Arruamento Metonopolis', 'arruamento-metonopolis', 'V1-D-494993'),
  (NULL::uuid, 'Bacuri', 'bacuri', 'V1-D-495035'),
  (NULL::uuid, 'Bairro das Palmeiras', 'bairro-das-palmeiras', 'V1-D-516413'),
  (NULL::uuid, 'Bananal', 'bananal', 'V1-D-533990'),
  (NULL::uuid, 'Barão Geraldo', 'barao-geraldo', 'V1-D-516262'),
  (NULL::uuid, 'Bonfim', 'bonfim', 'V1-D-516265'),
  (NULL::uuid, 'Bosque', 'bosque', 'V1-D-516266'),
  (NULL::uuid, 'Bosque das Palmeiras', 'bosque-das-palmeiras', 'V1-D-516267'),
  (NULL::uuid, 'Bosque de Barão Geraldo', 'bosque-de-barao-geraldo', 'V1-D-516268'),
  (NULL::uuid, 'Botafogo', 'botafogo', 'V1-D-516269'),
  (NULL::uuid, 'Bueno de Miranda', 'bueno-de-miranda', 'V1-D-516270'),
  (NULL::uuid, 'CIATEC - (Chácaras)', 'ciatec-chacaras', 'V1-D-556865'),
  (NULL::uuid, 'Cambuí', 'cambui', 'V1-D-516271'),
  (NULL::uuid, 'Campo Grande', 'campo-grande', 'V1-D-495034'),
  (NULL::uuid, 'Carlos Gomes', 'carlos-gomes', 'V1-D-516273'),
  (NULL::uuid, 'Castelo', 'castelo', 'V1-D-490700'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516274'),
  (NULL::uuid, 'Chácara Aveiro', 'chacara-aveiro', 'V1-D-491850'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-535945'),
  (NULL::uuid, 'Chácara Belvedere', 'chacara-belvedere', 'V1-D-516280'),
  (NULL::uuid, 'Chácara Boa Vista', 'chacara-boa-vista', 'V1-D-533577'),
  (NULL::uuid, 'Chácara Buriti', 'chacara-buriti', 'V1-D-516281'),
  (NULL::uuid, 'Chácara Cneo', 'chacara-cneo', 'V1-D-516284'),
  (NULL::uuid, 'Chácara Formosa', 'chacara-formosa', 'V1-D-516288'),
  (NULL::uuid, 'Chácara Leandro', 'chacara-leandro', 'V1-D-533620'),
  (NULL::uuid, 'Chácara Mendonça', 'chacara-mendonca', 'V1-D-543117'),
  (NULL::uuid, 'Chácara Nova Boa Vista', 'chacara-nova-boa-vista', 'V1-D-516292'),
  (NULL::uuid, 'Chácara Primavera', 'chacara-primavera', 'V1-D-516293'),
  (NULL::uuid, 'Chácara Santa Letícia', 'chacara-santa-leticia', 'V1-D-516296'),
  (NULL::uuid, 'Chácara Santa Margarida', 'chacara-santa-margarida', 'V1-D-516297'),
  (NULL::uuid, 'Chácara Santos Dumont', 'chacara-santos-dumont', 'V1-D-516298'),
  (NULL::uuid, 'Chácara São Domingos', 'chacara-sao-domingos', 'V1-D-516299'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-516301'),
  (NULL::uuid, 'Chácara São Rafael', 'chacara-sao-rafael', 'V1-D-516304'),
  (NULL::uuid, 'Chácara Três Marias', 'chacara-tres-marias', 'V1-D-516712'),
  (NULL::uuid, 'Chácara da Barra', 'chacara-da-barra', 'V1-D-516286'),
  (NULL::uuid, 'Chácara de Recreio Barão', 'chacara-de-recreio-barao', 'V1-D-533574'),
  (NULL::uuid, 'Chácara de Recreio Santa Fé', 'chacara-de-recreio-santa-fe', 'V1-D-516287'),
  (NULL::uuid, 'Chácaras Anhanguera', 'chacaras-anhanguera', 'V1-D-516278'),
  (NULL::uuid, 'Chácaras Bocaiúva Nova', 'chacaras-bocaiuva-nova', 'V1-D-543356'),
  (NULL::uuid, 'Chácaras Campos Elíseos', 'chacaras-campos-eliseos', 'V1-D-516283'),
  (NULL::uuid, 'Chácaras Campos dos Amarais', 'chacaras-campos-dos-amarais', 'V1-D-533572'),
  (NULL::uuid, 'Chácaras Cruzeiro do Sul', 'chacaras-cruzeiro-do-sul', 'V1-D-516285'),
  (NULL::uuid, 'Chácaras Marisa', 'chacaras-marisa', 'V1-D-1560234'),
  (NULL::uuid, 'Chácaras Morumbi', 'chacaras-morumbi', 'V1-D-1560283'),
  (NULL::uuid, 'Chácaras Recanto da Colina Verde', 'chacaras-recanto-da-colina-verde', 'V1-D-550271'),
  (NULL::uuid, 'Chácaras São Francisco do Aeroporto', 'chacaras-sao-francisco-do-aeroporto', 'V1-D-548925'),
  (NULL::uuid, 'Chácaras São Martinho', 'chacaras-sao-martinho', 'V1-D-533489'),
  (NULL::uuid, 'Chácaras São Quirino', 'chacaras-sao-quirino', 'V1-D-516303'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-516306'),
  (NULL::uuid, 'Cidade Satélite Íris', 'cidade-satelite-iris', 'V1-D-516307'),
  (NULL::uuid, 'Cidade Singer', 'cidade-singer', 'V1-D-516308'),
  (NULL::uuid, 'Cidade Universitária', 'cidade-universitaria', 'V1-D-516309'),
  (NULL::uuid, 'Colinas do Ermitage (Sousas)', 'colinas-do-ermitage-sousas', 'V1-D-516310'),
  (NULL::uuid, 'Colônia Fazenda Santa Elisa', 'colonia-fazenda-santa-elisa', 'V1-D-534032'),
  (NULL::uuid, 'Condomínio Chácaras do Alto da Nova Campinas', 'condominio-chacaras-do-alto-da-nova-campinas', 'V1-D-516312'),
  (NULL::uuid, 'Condomínio Colinas do Atibaia', 'condominio-colinas-do-atibaia', 'V1-D-491329'),
  (NULL::uuid, 'Condomínio Estância Paraíso', 'condominio-estancia-paraiso', 'V1-D-492701'),
  (NULL::uuid, 'Condomínio Residencial Colinas', 'condominio-residencial-colinas', 'V1-D-494709'),
  (NULL::uuid, 'Condomínio Residencial Espaço Verde I', 'condominio-residencial-espaco-verde-i', 'V1-D-551682'),
  (NULL::uuid, 'Condomínio Residencial Espaço Verde II', 'condominio-residencial-espaco-verde-ii', 'V1-D-551683'),
  (NULL::uuid, 'Condomínio Resort brisa da Mata', 'condominio-resort-brisa-da-mata', 'V1-D-498653'),
  (NULL::uuid, 'Condomínio Riviera Barão', 'condominio-riviera-barao', 'V1-D-493267'),
  (NULL::uuid, 'Condomínio Vila dos Platanos', 'condominio-vila-dos-platanos', 'V1-D-493617'),
  (NULL::uuid, 'Condomínio Vista Campinas', 'condominio-vista-campinas', 'V1-D-1561322'),
  (NULL::uuid, 'Conjunto Habitacional Campinas F', 'conjunto-habitacional-campinas-f', 'V1-D-551497'),
  (NULL::uuid, 'Conjunto Habitacional Campinas H', 'conjunto-habitacional-campinas-h', 'V1-D-553530'),
  (NULL::uuid, 'Conjunto Habitacional Edivaldo Antônio Orsi', 'conjunto-habitacional-edivaldo-antonio-orsi', 'V1-D-553612'),
  (NULL::uuid, 'Conjunto Habitacional Padre Anchieta', 'conjunto-habitacional-padre-anchieta', 'V1-D-516315'),
  (NULL::uuid, 'Conjunto Habitacional Parque Itajaí', 'conjunto-habitacional-parque-itajai', 'V1-D-516316'),
  (NULL::uuid, 'Conjunto Habitacional Parque da Floresta', 'conjunto-habitacional-parque-da-floresta', 'V1-D-516640'),
  (NULL::uuid, 'Conjunto Habitacional Residencial Olímpia', 'conjunto-habitacional-residencial-olimpia', 'V1-D-549628'),
  (NULL::uuid, 'Conjunto Habitacional Vida Nova', 'conjunto-habitacional-vida-nova', 'V1-D-516319'),
  (NULL::uuid, 'Conjunto Habitacional Vila Réggio', 'conjunto-habitacional-vila-reggio', 'V1-D-516320'),
  (NULL::uuid, 'Conjunto Habitacional Vila Santana (Sousas)', 'conjunto-habitacional-vila-santana-sousas', 'V1-D-533996'),
  (NULL::uuid, 'Conjunto Mauro Marcondes', 'conjunto-mauro-marcondes', 'V1-D-516321'),
  (NULL::uuid, 'Conjunto Residencial Parque Bandeirantes', 'conjunto-residencial-parque-bandeirantes', 'V1-D-533469'),
  (NULL::uuid, 'Conjunto Residencial Parque São Bento', 'conjunto-residencial-parque-sao-bento', 'V1-D-516326'),
  (NULL::uuid, 'Conjunto Residencial Souza Queiroz', 'conjunto-residencial-souza-queiroz', 'V1-D-516328'),
  (NULL::uuid, 'Conquista', 'conquista', 'V1-D-543112'),
  (NULL::uuid, 'Country Ville', 'country-ville', 'V1-D-516329'),
  (NULL::uuid, 'DAE', 'dae', 'V1-D-516330'),
  (NULL::uuid, 'DICS COHAB', 'dics-cohab', 'V1-D-556867'),
  (NULL::uuid, 'Dic I (Conjunto Habitacional Monsenhor Luiz Fernando Abreu)', 'dic-i-conjunto-habitacional-monsenhor-luiz-fernando-abreu', 'V1-D-516331'),
  (NULL::uuid, 'Dic II (Conj Habitacional Doutor Antônio Mendonça de Barros)', 'dic-ii-conj-habitacional-doutor-antonio-mendonca-de-barros', 'V1-D-516333'),
  (NULL::uuid, 'Dic III (Conjunto Habitacional Ruy Novaes)', 'dic-iii-conjunto-habitacional-ruy-novaes', 'V1-D-516334'),
  (NULL::uuid, 'Dic IV (Conjunto Habitacional Lech Walesa)', 'dic-iv-conjunto-habitacional-lech-walesa', 'V1-D-516335'),
  (NULL::uuid, 'Dic V (Conjunto Habitacional Chico Mendes)', 'dic-v-conjunto-habitacional-chico-mendes', 'V1-D-516336'),
  (NULL::uuid, 'Dic VI (Conjunto Habitacional Santo Dias Silva)', 'dic-vi-conjunto-habitacional-santo-dias-silva', 'V1-D-516337'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-516339'),
  (NULL::uuid, 'Eldorado dos Carajás', 'eldorado-dos-carajas', 'V1-D-543121'),
  (NULL::uuid, 'Fazenda Monte D''Este', 'fazenda-monte-deste', 'V1-D-533992'),
  (NULL::uuid, 'Fazenda Pau D''Alho', 'fazenda-pau-dalho', 'V1-D-531206'),
  (NULL::uuid, 'Fazenda Santa Cândida', 'fazenda-santa-candida', 'V1-D-516341'),
  (NULL::uuid, 'Fazenda Santana (Sousas)', 'fazenda-santana-sousas', 'V1-D-516342'),
  (NULL::uuid, 'Fazenda São Quirino', 'fazenda-sao-quirino', 'V1-D-533968'),
  (NULL::uuid, 'Fazenda Tamburi', 'fazenda-tamburi', 'V1-D-533514'),
  (NULL::uuid, 'Friburgo', 'friburgo', 'V1-D-494358'),
  (NULL::uuid, 'Fundação da Casa Popular', 'fundacao-da-casa-popular', 'V1-D-516343'),
  (NULL::uuid, 'Galleria', 'galleria', 'V1-D-495282'),
  (NULL::uuid, 'Gleba - Subdivisão de Adão Gonçalves Fernandes', 'gleba-subdivisao-de-adao-goncalves-fernandes', 'V1-D-1560286'),
  (NULL::uuid, 'Grupo Residencial do Iapc', 'grupo-residencial-do-iapc', 'V1-D-516344'),
  (NULL::uuid, 'Guará', 'guara', 'V1-D-556864'),
  (NULL::uuid, 'Horto da Boa Vista', 'horto-da-boa-vista', 'V1-D-537566'),
  (NULL::uuid, 'Iguatemi', 'iguatemi', 'V1-D-495090'),
  (NULL::uuid, 'Imperial Parque (Sousas)', 'imperial-parque-sousas', 'V1-D-516348'),
  (NULL::uuid, 'Jardim Adhemar de Barros', 'jardim-adhemar-de-barros', 'V1-D-516350'),
  (NULL::uuid, 'Jardim Aero Continental', 'jardim-aero-continental', 'V1-D-516351'),
  (NULL::uuid, 'Jardim Aeronave de Viracopos', 'jardim-aeronave-de-viracopos', 'V1-D-516352'),
  (NULL::uuid, 'Jardim Aeroporto de Campinas', 'jardim-aeroporto-de-campinas', 'V1-D-516353'),
  (NULL::uuid, 'Jardim Aeroporto de Viracopos', 'jardim-aeroporto-de-viracopos', 'V1-D-533524'),
  (NULL::uuid, 'Jardim Afife', 'jardim-afife', 'V1-D-516354'),
  (NULL::uuid, 'Jardim Aires da Costa', 'jardim-aires-da-costa', 'V1-D-516372'),
  (NULL::uuid, 'Jardim Aliança', 'jardim-alianca', 'V1-D-516355'),
  (NULL::uuid, 'Jardim Alto Cambui', 'jardim-alto-cambui', 'V1-D-516356'),
  (NULL::uuid, 'Jardim Alto da Barra', 'jardim-alto-da-barra', 'V1-D-516357'),
  (NULL::uuid, 'Jardim Alto da Cidade Universitária', 'jardim-alto-da-cidade-universitaria', 'V1-D-516358'),
  (NULL::uuid, 'Jardim Alto do Ipaussurama', 'jardim-alto-do-ipaussurama', 'V1-D-543124'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-516359'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-516360'),
  (NULL::uuid, 'Jardim Amoreiras', 'jardim-amoreiras', 'V1-D-516362'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-516361'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-516364'),
  (NULL::uuid, 'Jardim Andorinhas', 'jardim-andorinhas', 'V1-D-533981'),
  (NULL::uuid, 'Jardim Antonio Von Zuben', 'jardim-antonio-von-zuben', 'V1-D-516365'),
  (NULL::uuid, 'Jardim Aparecida', 'jardim-aparecida', 'V1-D-516366'),
  (NULL::uuid, 'Jardim Aruã', 'jardim-arua', 'V1-D-516367'),
  (NULL::uuid, 'Jardim Atibaia (Sousas)', 'jardim-atibaia-sousas', 'V1-D-516368'),
  (NULL::uuid, 'Jardim Atlântico', 'jardim-atlantico', 'V1-D-556868'),
  (NULL::uuid, 'Jardim Aurélia', 'jardim-aurelia', 'V1-D-516370'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-516374'),
  (NULL::uuid, 'Jardim Barcelona', 'jardim-barcelona', 'V1-D-495050'),
  (NULL::uuid, 'Jardim Baronesa', 'jardim-baronesa', 'V1-D-516376'),
  (NULL::uuid, 'Jardim Bassoli', 'jardim-bassoli', 'V1-D-1560061'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-516377'),
  (NULL::uuid, 'Jardim Belmonte (Sousas)', 'jardim-belmonte-sousas', 'V1-D-516378'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-516379'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-516380'),
  (NULL::uuid, 'Jardim Bom Retiro', 'jardim-bom-retiro', 'V1-D-516382'),
  (NULL::uuid, 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'V1-D-516383'),
  (NULL::uuid, 'Jardim Bonfim', 'jardim-bonfim', 'V1-D-516384'),
  (NULL::uuid, 'Jardim Bonfim I', 'jardim-bonfim-i', 'V1-D-535991'),
  (NULL::uuid, 'Jardim Bordon', 'jardim-bordon', 'V1-D-516385'),
  (NULL::uuid, 'Jardim Botânico (Sousas)', 'jardim-botanico-sousas', 'V1-D-516387'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-516389'),
  (NULL::uuid, 'Jardim Campina Grande', 'jardim-campina-grande', 'V1-D-534044'),
  (NULL::uuid, 'Jardim Campinas', 'jardim-campinas', 'V1-D-516392'),
  (NULL::uuid, 'Jardim Campineiro', 'jardim-campineiro', 'V1-D-516393'),
  (NULL::uuid, 'Jardim Campituba', 'jardim-campituba', 'V1-D-556912'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-516394'),
  (NULL::uuid, 'Jardim Campo Belo II', 'jardim-campo-belo-ii', 'V1-D-1560252'),
  (NULL::uuid, 'Jardim Campos Elíseos', 'jardim-campos-eliseos', 'V1-D-516395'),
  (NULL::uuid, 'Jardim Capivari', 'jardim-capivari', 'V1-D-516396'),
  (NULL::uuid, 'Jardim Carlos Gomes', 'jardim-carlos-gomes', 'V1-D-516397'),
  (NULL::uuid, 'Jardim Carlos Lourenço', 'jardim-carlos-lourenco', 'V1-D-516398'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-516400'),
  (NULL::uuid, 'Jardim Chapadão', 'jardim-chapadao', 'V1-D-516401'),
  (NULL::uuid, 'Jardim Cidade Singer II', 'jardim-cidade-singer-ii', 'V1-D-1560221'),
  (NULL::uuid, 'Jardim Cidade Universitária', 'jardim-cidade-universitaria', 'V1-D-1560236'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-516403'),
  (NULL::uuid, 'Jardim Columbia', 'jardim-columbia', 'V1-D-556869'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-534052'),
  (NULL::uuid, 'Jardim Conceição (Sousas)', 'jardim-conceicao-sousas', 'V1-D-534053'),
  (NULL::uuid, 'Jardim Conceição I', 'jardim-conceicao-i', 'V1-D-516405'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-516406'),
  (NULL::uuid, 'Jardim Cura D''Ars', 'jardim-cura-dars', 'V1-D-516407'),
  (NULL::uuid, 'Jardim Dom Bosco', 'jardim-dom-bosco', 'V1-D-516420'),
  (NULL::uuid, 'Jardim Dom Nery', 'jardim-dom-nery', 'V1-D-516421'),
  (NULL::uuid, 'Jardim Dom Vieira', 'jardim-dom-vieira', 'V1-D-516422'),
  (NULL::uuid, 'Jardim Esmeraldina', 'jardim-esmeraldina', 'V1-D-516425'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-516426'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-516427'),
  (NULL::uuid, 'Jardim Eulina', 'jardim-eulina', 'V1-D-516428'),
  (NULL::uuid, 'Jardim Fernanda', 'jardim-fernanda', 'V1-D-516429'),
  (NULL::uuid, 'Jardim Fernanda - Continuação', 'jardim-fernanda-continuacao', 'V1-D-550315'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-516430'),
  (NULL::uuid, 'Jardim Florence', 'jardim-florence', 'V1-D-516431'),
  (NULL::uuid, 'Jardim Florence I', 'jardim-florence-i', 'V1-D-494357'),
  (NULL::uuid, 'Jardim Francisca', 'jardim-francisca', 'V1-D-516432'),
  (NULL::uuid, 'Jardim García', 'jardim-garcia', 'V1-D-516435'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-516436'),
  (NULL::uuid, 'Jardim Guarani', 'jardim-guarani', 'V1-D-516437'),
  (NULL::uuid, 'Jardim Ibirapuera', 'jardim-ibirapuera', 'V1-D-495033'),
  (NULL::uuid, 'Jardim Icaraí', 'jardim-icarai', 'V1-D-516439'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-516440'),
  (NULL::uuid, 'Jardim Indianópolis', 'jardim-indianopolis', 'V1-D-516441'),
  (NULL::uuid, 'Jardim Interlagos', 'jardim-interlagos', 'V1-D-516442'),
  (NULL::uuid, 'Jardim Ipaussurama', 'jardim-ipaussurama', 'V1-D-516445'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-516446'),
  (NULL::uuid, 'Jardim Iraci', 'jardim-iraci', 'V1-D-516447'),
  (NULL::uuid, 'Jardim Irajá', 'jardim-iraja', 'V1-D-551228'),
  (NULL::uuid, 'Jardim Irmãos Sigrist', 'jardim-irmaos-sigrist', 'V1-D-516448'),
  (NULL::uuid, 'Jardim Itaguaçu', 'jardim-itaguacu', 'V1-D-556910'),
  (NULL::uuid, 'Jardim Itaguaçu II', 'jardim-itaguacu-ii', 'V1-D-556911'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-516449'),
  (NULL::uuid, 'Jardim Itatiaia', 'jardim-itatiaia', 'V1-D-516450'),
  (NULL::uuid, 'Jardim Itatinga', 'jardim-itatinga', 'V1-D-516451'),
  (NULL::uuid, 'Jardim Itayu', 'jardim-itayu', 'V1-D-516452'),
  (NULL::uuid, 'Jardim José Martins', 'jardim-jose-martins', 'V1-D-516453'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-516455'),
  (NULL::uuid, 'Jardim Liliza', 'jardim-liliza', 'V1-D-516456'),
  (NULL::uuid, 'Jardim Lisa', 'jardim-lisa', 'V1-D-516457'),
  (NULL::uuid, 'Jardim Londres', 'jardim-londres', 'V1-D-516458'),
  (NULL::uuid, 'Jardim Lumen Christi', 'jardim-lumen-christi', 'V1-D-516459'),
  (NULL::uuid, 'Jardim Madalena', 'jardim-madalena', 'V1-D-516778'),
  (NULL::uuid, 'Jardim Magnólia', 'jardim-magnolia', 'V1-D-516461'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-516463'),
  (NULL::uuid, 'Jardim Marajó', 'jardim-marajo', 'V1-D-516464'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-516466'),
  (NULL::uuid, 'Jardim Maria Eugênia', 'jardim-maria-eugenia', 'V1-D-516467'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-516468'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-516469'),
  (NULL::uuid, 'Jardim Marialva', 'jardim-marialva', 'V1-D-553523'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-1560150'),
  (NULL::uuid, 'Jardim Marisa', 'jardim-marisa', 'V1-D-516472'),
  (NULL::uuid, 'Jardim Martinelli (Sousas)', 'jardim-martinelli-sousas', 'V1-D-516473'),
  (NULL::uuid, 'Jardim Maísa', 'jardim-maisa', 'V1-D-516462'),
  (NULL::uuid, 'Jardim Melina I', 'jardim-melina-i', 'V1-D-516474'),
  (NULL::uuid, 'Jardim Mercedes', 'jardim-mercedes', 'V1-D-516475'),
  (NULL::uuid, 'Jardim Metonópolis', 'jardim-metonopolis', 'V1-D-516260'),
  (NULL::uuid, 'Jardim Miranda', 'jardim-miranda', 'V1-D-516476'),
  (NULL::uuid, 'Jardim Mirassol', 'jardim-mirassol', 'V1-D-550308'),
  (NULL::uuid, 'Jardim Monte Alto', 'jardim-monte-alto', 'V1-D-516477'),
  (NULL::uuid, 'Jardim Monte Belo', 'jardim-monte-belo', 'V1-D-516478'),
  (NULL::uuid, 'Jardim Monte Belo II', 'jardim-monte-belo-ii', 'V1-D-1560258'),
  (NULL::uuid, 'Jardim Monte Cristo/Parque Oziel', 'jardim-monte-cristoparque-oziel', 'V1-D-554881'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-516479'),
  (NULL::uuid, 'Jardim Moreira', 'jardim-moreira', 'V1-D-516480'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-516481'),
  (NULL::uuid, 'Jardim Myrian Moreira da Costa', 'jardim-myrian-moreira-da-costa', 'V1-D-516482'),
  (NULL::uuid, 'Jardim Márcia', 'jardim-marcia', 'V1-D-516465'),
  (NULL::uuid, 'Jardim Míriam', 'jardim-miriam', 'V1-D-495188'),
  (NULL::uuid, 'Jardim New York', 'jardim-new-york', 'V1-D-516483'),
  (NULL::uuid, 'Jardim Nilópolis', 'jardim-nilopolis', 'V1-D-516484'),
  (NULL::uuid, 'Jardim Nossa Senhora Auxiliadora', 'jardim-nossa-senhora-auxiliadora', 'V1-D-516487'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-516488'),
  (NULL::uuid, 'Jardim Nossa Senhora de Lourdes', 'jardim-nossa-senhora-de-lourdes', 'V1-D-516489'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-516490'),
  (NULL::uuid, 'Jardim Nova Califórnia', 'jardim-nova-california', 'V1-D-533510'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-516491'),
  (NULL::uuid, 'Jardim Nova Europa', 'jardim-nova-europa', 'V1-D-516492'),
  (NULL::uuid, 'Jardim Nova Mercedes', 'jardim-nova-mercedes', 'V1-D-516493'),
  (NULL::uuid, 'Jardim Nova Morada', 'jardim-nova-morada', 'V1-D-516494'),
  (NULL::uuid, 'Jardim Novo Barão Geraldo', 'jardim-novo-barao-geraldo', 'V1-D-516496'),
  (NULL::uuid, 'Jardim Novo Botafogo', 'jardim-novo-botafogo', 'V1-D-516497'),
  (NULL::uuid, 'Jardim Novo Cambuí', 'jardim-novo-cambui', 'V1-D-516498'),
  (NULL::uuid, 'Jardim Novo Campos Elíseos', 'jardim-novo-campos-eliseos', 'V1-D-534043'),
  (NULL::uuid, 'Jardim Novo Chapadão', 'jardim-novo-chapadao', 'V1-D-495049'),
  (NULL::uuid, 'Jardim Novo Flamboyant', 'jardim-novo-flamboyant', 'V1-D-516500'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-549687'),
  (NULL::uuid, 'Jardim Novo Itaguaçu', 'jardim-novo-itaguacu', 'V1-D-533518'),
  (NULL::uuid, 'Jardim Novo Maracanã', 'jardim-novo-maracana', 'V1-D-516502'),
  (NULL::uuid, 'Jardim Novo Planalto', 'jardim-novo-planalto', 'V1-D-1560188'),
  (NULL::uuid, 'Jardim Novo Real Parque', 'jardim-novo-real-parque', 'V1-D-516503'),
  (NULL::uuid, 'Jardim Novo Sol', 'jardim-novo-sol', 'V1-D-516504'),
  (NULL::uuid, 'Jardim Novo São José', 'jardim-novo-sao-jose', 'V1-D-516619'),
  (NULL::uuid, 'Jardim Noêmia', 'jardim-noemia', 'V1-D-516486'),
  (NULL::uuid, 'Jardim Okita', 'jardim-okita', 'V1-D-516505'),
  (NULL::uuid, 'Jardim Ouro Branco', 'jardim-ouro-branco', 'V1-D-516506'),
  (NULL::uuid, 'Jardim Ouro Preto', 'jardim-ouro-preto', 'V1-D-549223'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-516507'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-516508'),
  (NULL::uuid, 'Jardim Paranapanema', 'jardim-paranapanema', 'V1-D-516512'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-516510'),
  (NULL::uuid, 'Jardim Paraíso I', 'jardim-paraiso-i', 'V1-D-534297'),
  (NULL::uuid, 'Jardim Paraíso de Viracopos', 'jardim-paraiso-de-viracopos', 'V1-D-516511'),
  (NULL::uuid, 'Jardim Paulicéia', 'jardim-pauliceia', 'V1-D-516513'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-516514'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-516515'),
  (NULL::uuid, 'Jardim Pita', 'jardim-pita', 'V1-D-516516'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-516517'),
  (NULL::uuid, 'Jardim Planalto de Viracopos', 'jardim-planalto-de-viracopos', 'V1-D-516518'),
  (NULL::uuid, 'Jardim Presidente Wenceslau', 'jardim-presidente-wenceslau', 'V1-D-516519'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-516520'),
  (NULL::uuid, 'Jardim Princesa', 'jardim-princesa', 'V1-D-516521'),
  (NULL::uuid, 'Jardim Proença', 'jardim-proenca', 'V1-D-516523'),
  (NULL::uuid, 'Jardim Proença I', 'jardim-proenca-i', 'V1-D-535951'),
  (NULL::uuid, 'Jardim Professora Tarcília', 'jardim-professora-tarcilia', 'V1-D-516524'),
  (NULL::uuid, 'Jardim Profilurb', 'jardim-profilurb', 'V1-D-516525'),
  (NULL::uuid, 'Jardim Puccamp', 'jardim-puccamp', 'V1-D-1560292'),
  (NULL::uuid, 'Jardim Quarto Centenário', 'jardim-quarto-centenario', 'V1-D-516526'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-516527'),
  (NULL::uuid, 'Jardim Rosana (Sousas)', 'jardim-rosana-sousas', 'V1-D-516528'),
  (NULL::uuid, 'Jardim Roseira', 'jardim-roseira', 'V1-D-516529'),
  (NULL::uuid, 'Jardim Rossin', 'jardim-rossin', 'V1-D-516530'),
  (NULL::uuid, 'Jardim Rosália II', 'jardim-rosalia-ii', 'V1-D-533591'),
  (NULL::uuid, 'Jardim Rosália IV', 'jardim-rosalia-iv', 'V1-D-533576'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-516531'),
  (NULL::uuid, 'Jardim San Diego', 'jardim-san-diego', 'V1-D-516532'),
  (NULL::uuid, 'Jardim Santa Amália', 'jardim-santa-amalia', 'V1-D-516534'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-516535'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-516536'),
  (NULL::uuid, 'Jardim Santa Eudóxia', 'jardim-santa-eudoxia', 'V1-D-516537'),
  (NULL::uuid, 'Jardim Santa Genebra', 'jardim-santa-genebra', 'V1-D-516539'),
  (NULL::uuid, 'Jardim Santa Genebra II (Barão Geraldo)', 'jardim-santa-genebra-ii-barao-geraldo', 'V1-D-533586'),
  (NULL::uuid, 'Jardim Santa Inês', 'jardim-santa-ines', 'V1-D-516540'),
  (NULL::uuid, 'Jardim Santa Judith', 'jardim-santa-judith', 'V1-D-543111'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-516541'),
  (NULL::uuid, 'Jardim Santa Marcelina', 'jardim-santa-marcelina', 'V1-D-516543'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-533527'),
  (NULL::uuid, 'Jardim Santa Maria II', 'jardim-santa-maria-ii', 'V1-D-533516'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-516546'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-516548'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-516549'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-516550'),
  (NULL::uuid, 'Jardim Santa Vitória', 'jardim-santa-vitoria', 'V1-D-516551'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-516552'),
  (NULL::uuid, 'Jardim Santo Antonio', 'jardim-santo-antonio', 'V1-D-553484'),
  (NULL::uuid, 'Jardim Santo Expedito', 'jardim-santo-expedito', 'V1-D-516554'),
  (NULL::uuid, 'Jardim Santos Dumont II', 'jardim-santos-dumont-ii', 'V1-D-1560380'),
  (NULL::uuid, 'Jardim Satélite Íris II', 'jardim-satelite-iris-ii', 'V1-D-491377'),
  (NULL::uuid, 'Jardim Shangai', 'jardim-shangai', 'V1-D-516578'),
  (NULL::uuid, 'Jardim Sorirama (Sousas)', 'jardim-sorirama-sousas', 'V1-D-516580'),
  (NULL::uuid, 'Jardim Stella', 'jardim-stella', 'V1-D-516581'),
  (NULL::uuid, 'Jardim Sul América', 'jardim-sul-america', 'V1-D-534048'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-516556'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-516557'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-516558'),
  (NULL::uuid, 'Jardim São Domingos Sávio', 'jardim-sao-domingos-savio', 'V1-D-516559'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-516560'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-516561'),
  (NULL::uuid, 'Jardim São Francisco (Sousas)', 'jardim-sao-francisco-sousas', 'V1-D-535947'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-516563'),
  (NULL::uuid, 'Jardim São Gonçalo', 'jardim-sao-goncalo', 'V1-D-516564'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-533515'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-533623'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-516565'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-516569'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-516571'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-516572'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-516574'),
  (NULL::uuid, 'Jardim São Pedro de Viracopos', 'jardim-sao-pedro-de-viracopos', 'V1-D-516575'),
  (NULL::uuid, 'Jardim São Rafael', 'jardim-sao-rafael', 'V1-D-516576'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-516577'),
  (NULL::uuid, 'Jardim Tamoio', 'jardim-tamoio', 'V1-D-516583'),
  (NULL::uuid, 'Jardim Tupi', 'jardim-tupi', 'V1-D-516585'),
  (NULL::uuid, 'Jardim Uruguai', 'jardim-uruguai', 'V1-D-535932'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-516588'),
  (NULL::uuid, 'Jardim Yeda', 'jardim-yeda', 'V1-D-516589'),
  (NULL::uuid, 'Jardim das Bandeiras', 'jardim-das-bandeiras', 'V1-D-533508'),
  (NULL::uuid, 'Jardim das Cerejeiras', 'jardim-das-cerejeiras', 'V1-D-491915'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-516412'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-516414'),
  (NULL::uuid, 'Jardim do Lago Continuação', 'jardim-do-lago-continuacao', 'V1-D-516415'),
  (NULL::uuid, 'Jardim do Lago II', 'jardim-do-lago-ii', 'V1-D-493980'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-516416'),
  (NULL::uuid, 'Jardim do Trevo', 'jardim-do-trevo', 'V1-D-516417'),
  (NULL::uuid, 'Jardim do Vale', 'jardim-do-vale', 'V1-D-516418'),
  (NULL::uuid, 'Jardim do Vovô', 'jardim-do-vovo', 'V1-D-516419'),
  (NULL::uuid, 'Jardim dos Oliveiras', 'jardim-dos-oliveiras', 'V1-D-516411'),
  (NULL::uuid, 'Joaquim Egídio', 'joaquim-egidio', 'V1-D-516591'),
  (NULL::uuid, 'Loteamento Alphaville Campinas', 'loteamento-alphaville-campinas', 'V1-D-516592'),
  (NULL::uuid, 'Loteamento Arboreto dos Jequitibás (Sousas)', 'loteamento-arboreto-dos-jequitibas-sousas', 'V1-D-516694'),
  (NULL::uuid, 'Loteamento Caminhos de San Conrado (Sousas)', 'loteamento-caminhos-de-san-conrado-sousas', 'V1-D-516593'),
  (NULL::uuid, 'Loteamento Campos dos Amarais', 'loteamento-campos-dos-amarais', 'V1-D-516594'),
  (NULL::uuid, 'Loteamento Center Santa Genebra', 'loteamento-center-santa-genebra', 'V1-D-551227'),
  (NULL::uuid, 'Loteamento Chácara Prado', 'loteamento-chacara-prado', 'V1-D-492069'),
  (NULL::uuid, 'Loteamento Chácaras Gargantilhas', 'loteamento-chacaras-gargantilhas', 'V1-D-516595'),
  (NULL::uuid, 'Loteamento Chácaras Vale das Garças', 'loteamento-chacaras-vale-das-garcas', 'V1-D-533621'),
  (NULL::uuid, 'Loteamento Claude de Barros Penteado (Sousas)', 'loteamento-claude-de-barros-penteado-sousas', 'V1-D-516597'),
  (NULL::uuid, 'Loteamento Country Ville', 'loteamento-country-ville', 'V1-D-516598'),
  (NULL::uuid, 'Loteamento Mont Blanc Residence', 'loteamento-mont-blanc-residence', 'V1-D-491753'),
  (NULL::uuid, 'Loteamento Parque Centenário', 'loteamento-parque-centenario', 'V1-D-516601'),
  (NULL::uuid, 'Loteamento Parque São Martinho', 'loteamento-parque-sao-martinho', 'V1-D-516603'),
  (NULL::uuid, 'Loteamento Parque das Hortências (Sousas)', 'loteamento-parque-das-hortencias-sousas', 'V1-D-516602'),
  (NULL::uuid, 'Loteamento Parque das Sapucaias', 'loteamento-parque-das-sapucaias', 'V1-D-1560034'),
  (NULL::uuid, 'Loteamento Parque das Águas', 'loteamento-parque-das-aguas', 'V1-D-1560125'),
  (NULL::uuid, 'Loteamento Parque dos Alecrins', 'loteamento-parque-dos-alecrins', 'V1-D-1560012'),
  (NULL::uuid, 'Loteamento Residencial Arborais', 'loteamento-residencial-arborais', 'V1-D-1558168'),
  (NULL::uuid, 'Loteamento Residencial Barão do Café', 'loteamento-residencial-barao-do-cafe', 'V1-D-516604'),
  (NULL::uuid, 'Loteamento Residencial Campina Verde', 'loteamento-residencial-campina-verde', 'V1-D-555015'),
  (NULL::uuid, 'Loteamento Residencial Entre Verdes (Sousas)', 'loteamento-residencial-entre-verdes-sousas', 'V1-D-556634'),
  (NULL::uuid, 'Loteamento Residencial Flavia', 'loteamento-residencial-flavia', 'V1-D-1560092'),
  (NULL::uuid, 'Loteamento Residencial Jaguari (Sousas)', 'loteamento-residencial-jaguari-sousas', 'V1-D-551625'),
  (NULL::uuid, 'Loteamento Residencial Novo Mundo', 'loteamento-residencial-novo-mundo', 'V1-D-516606'),
  (NULL::uuid, 'Loteamento Residencial Parque dos Cantos', 'loteamento-residencial-parque-dos-cantos', 'V1-D-1560037'),
  (NULL::uuid, 'Loteamento Residencial Pedra Alta (Sousas)', 'loteamento-residencial-pedra-alta-sousas', 'V1-D-556873'),
  (NULL::uuid, 'Loteamento Residencial Porto Seguro', 'loteamento-residencial-porto-seguro', 'V1-D-491259'),
  (NULL::uuid, 'Loteamento Residencial Rosário', 'loteamento-residencial-rosario', 'V1-D-1560375'),
  (NULL::uuid, 'Loteamento Residencial Vila Bella', 'loteamento-residencial-vila-bella', 'V1-D-533612'),
  (NULL::uuid, 'Loteamento Residencial Vila Bella Dom Pedro', 'loteamento-residencial-vila-bella-dom-pedro', 'V1-D-1560018'),
  (NULL::uuid, 'Loteamento Santa Ana do Atibaia (Sousas)', 'loteamento-santa-ana-do-atibaia-sousas', 'V1-D-1560043'),
  (NULL::uuid, 'Loteamento Solar Campinas', 'loteamento-solar-campinas', 'V1-D-533619'),
  (NULL::uuid, 'Loteamento Vila Esperança', 'loteamento-vila-esperanca', 'V1-D-516609'),
  (NULL::uuid, 'Loteamento Vila Lafayette Álvaro', 'loteamento-vila-lafayette-alvaro', 'V1-D-516610'),
  (NULL::uuid, 'Loteamento Village Campinas', 'loteamento-village-campinas', 'V1-D-516611'),
  (NULL::uuid, 'Loteamento e Arruamento TELESP', 'loteamento-e-arruamento-telesp', 'V1-D-516599'),
  (NULL::uuid, 'Macuco', 'macuco', 'V1-D-493052'),
  (NULL::uuid, 'Mansões Santo Antônio', 'mansoes-santo-antonio', 'V1-D-516612'),
  (NULL::uuid, 'Mata de Santa Genebra', 'mata-de-santa-genebra', 'V1-D-1557015'),
  (NULL::uuid, 'Matão', 'matao', 'V1-D-494897'),
  (NULL::uuid, 'Morada das Nascentes (Joaquim Egídio)', 'morada-das-nascentes-joaquim-egidio', 'V1-D-516614'),
  (NULL::uuid, 'Notre Dame', 'notre-dame', 'V1-D-516615'),
  (NULL::uuid, 'Nova Aparecida', 'nova-aparecida', 'V1-D-516616'),
  (NULL::uuid, 'Nova Campinas', 'nova-campinas', 'V1-D-516617'),
  (NULL::uuid, 'Nova Sousas (Sousas)', 'nova-sousas-sousas', 'V1-D-516618'),
  (NULL::uuid, 'Novo Bandeirante', 'novo-bandeirante', 'V1-D-494953'),
  (NULL::uuid, 'Novo Taquaral', 'novo-taquaral', 'V1-D-516620'),
  (NULL::uuid, 'Núcleo Habitacional Boa Vista (Nova Aparecida)', 'nucleo-habitacional-boa-vista-nova-aparecida', 'V1-D-516621'),
  (NULL::uuid, 'Núcleo Jardim Novo Nilópolis', 'nucleo-jardim-novo-nilopolis', 'V1-D-549686'),
  (NULL::uuid, 'Núcleo Residencial Bairro da Conquista/Vila Ypê', 'nucleo-residencial-bairro-da-conquistavila-ype', 'V1-D-1560381'),
  (NULL::uuid, 'Núcleo Residencial Bairro da Vitória', 'nucleo-residencial-bairro-da-vitoria', 'V1-D-543113'),
  (NULL::uuid, 'Núcleo Residencial Cristo Redentor', 'nucleo-residencial-cristo-redentor', 'V1-D-516622'),
  (NULL::uuid, 'Núcleo Residencial Cristo Rei (Sousas)', 'nucleo-residencial-cristo-rei-sousas', 'V1-D-516623'),
  (NULL::uuid, 'Núcleo Residencial Dois de Julho', 'nucleo-residencial-dois-de-julho', 'V1-D-1560278'),
  (NULL::uuid, 'Núcleo Residencial Francisco Amaral', 'nucleo-residencial-francisco-amaral', 'V1-D-516624'),
  (NULL::uuid, 'Núcleo Residencial Getúlio Vargas', 'nucleo-residencial-getulio-vargas', 'V1-D-551491'),
  (NULL::uuid, 'Núcleo Residencial Guararapes', 'nucleo-residencial-guararapes', 'V1-D-533986'),
  (NULL::uuid, 'Núcleo Residencial Gênesis', 'nucleo-residencial-genesis', 'V1-D-549685'),
  (NULL::uuid, 'Núcleo Residencial Independência', 'nucleo-residencial-independencia', 'V1-D-516625'),
  (NULL::uuid, 'Núcleo Residencial Jardim Santa Marta', 'nucleo-residencial-jardim-santa-marta', 'V1-D-1560377'),
  (NULL::uuid, 'Núcleo Residencial Jardim Yeda I', 'nucleo-residencial-jardim-yeda-i', 'V1-D-555661'),
  (NULL::uuid, 'Núcleo Residencial Jardim Yeda II', 'nucleo-residencial-jardim-yeda-ii', 'V1-D-555662'),
  (NULL::uuid, 'Núcleo Residencial Jossiara', 'nucleo-residencial-jossiara', 'V1-D-543119'),
  (NULL::uuid, 'Núcleo Residencial Nossa Senhora Aparecida', 'nucleo-residencial-nossa-senhora-aparecida', 'V1-D-554637'),
  (NULL::uuid, 'Núcleo Residencial Novo Ipaussurama', 'nucleo-residencial-novo-ipaussurama', 'V1-D-543125'),
  (NULL::uuid, 'Núcleo Residencial Padre Josimo', 'nucleo-residencial-padre-josimo', 'V1-D-551868'),
  (NULL::uuid, 'Núcleo Residencial Paranapanema', 'nucleo-residencial-paranapanema', 'V1-D-1560379'),
  (NULL::uuid, 'Núcleo Residencial Parque Pinheiros', 'nucleo-residencial-parque-pinheiros', 'V1-D-551727'),
  (NULL::uuid, 'Núcleo Residencial Parque da Amizade', 'nucleo-residencial-parque-da-amizade', 'V1-D-1560378'),
  (NULL::uuid, 'Núcleo Residencial Princesa D''Oeste', 'nucleo-residencial-princesa-doeste', 'V1-D-543122'),
  (NULL::uuid, 'Núcleo Residencial Recanto dos Pássaros', 'nucleo-residencial-recanto-dos-passaros', 'V1-D-543123'),
  (NULL::uuid, 'Núcleo Residencial Sete de Setembro', 'nucleo-residencial-sete-de-setembro', 'V1-D-543115'),
  (NULL::uuid, 'Núcleo Residencial São Judas Tadeu', 'nucleo-residencial-sao-judas-tadeu', 'V1-D-1560376'),
  (NULL::uuid, 'Núcleo Residencial Três Estrelas', 'nucleo-residencial-tres-estrelas', 'V1-D-543292'),
  (NULL::uuid, 'Núcleo Residencial Vila Nilza', 'nucleo-residencial-vila-nilza', 'V1-D-554887'),
  (NULL::uuid, 'Núcleo Residencial Vila Todescan', 'nucleo-residencial-vila-todescan', 'V1-D-553483'),
  (NULL::uuid, 'Núcleo Residencial Vila Vitória', 'nucleo-residencial-vila-vitoria', 'V1-D-535922'),
  (NULL::uuid, 'Núcleo Residencial Vinte e Oito de Fevereiro', 'nucleo-residencial-vinte-e-oito-de-fevereiro', 'V1-D-543516'),
  (NULL::uuid, 'Núcleo Santa Izabel', 'nucleo-santa-izabel', 'V1-D-1560267'),
  (NULL::uuid, 'Palmeiras', 'palmeiras', 'V1-D-516626'),
  (NULL::uuid, 'Parque Aeroporto', 'parque-aeroporto', 'V1-D-553301'),
  (NULL::uuid, 'Parque Alto Taquaral', 'parque-alto-taquaral', 'V1-D-516629'),
  (NULL::uuid, 'Parque Anhumas', 'parque-anhumas', 'V1-D-516642'),
  (NULL::uuid, 'Parque Beatriz', 'parque-beatriz', 'V1-D-516630'),
  (NULL::uuid, 'Parque Brasília', 'parque-brasilia', 'V1-D-516632'),
  (NULL::uuid, 'Parque CEASA', 'parque-ceasa', 'V1-D-516636'),
  (NULL::uuid, 'Parque Camboriú', 'parque-camboriu', 'V1-D-516633'),
  (NULL::uuid, 'Parque Camélias', 'parque-camelias', 'V1-D-516643'),
  (NULL::uuid, 'Parque Canadá', 'parque-canada', 'V1-D-516635'),
  (NULL::uuid, 'Parque Cidade Campinas', 'parque-cidade-campinas', 'V1-D-516637'),
  (NULL::uuid, 'Parque Dom Pedro II', 'parque-dom-pedro-ii', 'V1-D-516647'),
  (NULL::uuid, 'Parque Ecológico', 'parque-ecologico', 'V1-D-556866'),
  (NULL::uuid, 'Parque Eldorado', 'parque-eldorado', 'V1-D-550270'),
  (NULL::uuid, 'Parque Fazendinha', 'parque-fazendinha', 'V1-D-516638'),
  (NULL::uuid, 'Parque Imperador', 'parque-imperador', 'V1-D-516652'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-516653'),
  (NULL::uuid, 'Parque Industrial Lisboa', 'parque-industrial-lisboa', 'V1-D-550166'),
  (NULL::uuid, 'Parque Ipiranga', 'parque-ipiranga', 'V1-D-516654'),
  (NULL::uuid, 'Parque Itália', 'parque-italia', 'V1-D-516655'),
  (NULL::uuid, 'Parque Jambeiro', 'parque-jambeiro', 'V1-D-516657'),
  (NULL::uuid, 'Parque Jatibaia (Sousas)', 'parque-jatibaia-sousas', 'V1-D-516658'),
  (NULL::uuid, 'Parque Luciamar', 'parque-luciamar', 'V1-D-516659'),
  (NULL::uuid, 'Parque Maria Helena', 'parque-maria-helena', 'V1-D-516660'),
  (NULL::uuid, 'Parque Montreal', 'parque-montreal', 'V1-D-516661'),
  (NULL::uuid, 'Parque Nova Campinas', 'parque-nova-campinas', 'V1-D-516662'),
  (NULL::uuid, 'Parque Prado', 'parque-prado', 'V1-D-516663'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-494064'),
  (NULL::uuid, 'Parque Residencial Beira Rio', 'parque-residencial-beira-rio', 'V1-D-516665'),
  (NULL::uuid, 'Parque Residencial Caiapó', 'parque-residencial-caiapo', 'V1-D-1560104'),
  (NULL::uuid, 'Parque Residencial Campina Grande', 'parque-residencial-campina-grande', 'V1-D-516666'),
  (NULL::uuid, 'Parque Residencial Carvalho de Moura', 'parque-residencial-carvalho-de-moura', 'V1-D-516667'),
  (NULL::uuid, 'Parque Residencial Shalon', 'parque-residencial-shalon', 'V1-D-516668'),
  (NULL::uuid, 'Parque Residencial Vila União', 'parque-residencial-vila-uniao', 'V1-D-516669'),
  (NULL::uuid, 'Parque Rural Fazenda Santa Cândida', 'parque-rural-fazenda-santa-candida', 'V1-D-556405'),
  (NULL::uuid, 'Parque Santa Bárbara', 'parque-santa-barbara', 'V1-D-516670'),
  (NULL::uuid, 'Parque Social', 'parque-social', 'V1-D-543126'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-516672'),
  (NULL::uuid, 'Parque São Paulo', 'parque-sao-paulo', 'V1-D-516673'),
  (NULL::uuid, 'Parque São Quirino', 'parque-sao-quirino', 'V1-D-516674'),
  (NULL::uuid, 'Parque Taquaral', 'parque-taquaral', 'V1-D-516675'),
  (NULL::uuid, 'Parque Tropical', 'parque-tropical', 'V1-D-516676'),
  (NULL::uuid, 'Parque Universal', 'parque-universal', 'V1-D-553478'),
  (NULL::uuid, 'Parque Universitário de Viracopos', 'parque-universitario-de-viracopos', 'V1-D-516677'),
  (NULL::uuid, 'Parque União da Vitória', 'parque-uniao-da-vitoria', 'V1-D-533522'),
  (NULL::uuid, 'Parque Valença I', 'parque-valenca-i', 'V1-D-516678'),
  (NULL::uuid, 'Parque Valença II', 'parque-valenca-ii', 'V1-D-516679'),
  (NULL::uuid, 'Parque Valença III', 'parque-valenca-iii', 'V1-D-516680'),
  (NULL::uuid, 'Parque Venceslau', 'parque-venceslau', 'V1-D-516681'),
  (NULL::uuid, 'Parque Via Norte', 'parque-via-norte', 'V1-D-516682'),
  (NULL::uuid, 'Parque Viracopos', 'parque-viracopos', 'V1-D-555784'),
  (NULL::uuid, 'Parque Vista Alegre', 'parque-vista-alegre', 'V1-D-516683'),
  (NULL::uuid, 'Parque Xangrilá', 'parque-xangrila', 'V1-D-516684'),
  (NULL::uuid, 'Parque da Figueira', 'parque-da-figueira', 'V1-D-535651'),
  (NULL::uuid, 'Parque da Hípica', 'parque-da-hipica', 'V1-D-516641'),
  (NULL::uuid, 'Parque das Cachoeiras', 'parque-das-cachoeiras', 'V1-D-1560026'),
  (NULL::uuid, 'Parque das Constelações', 'parque-das-constelacoes', 'V1-D-1560050'),
  (NULL::uuid, 'Parque das Flores', 'parque-das-flores', 'V1-D-516644'),
  (NULL::uuid, 'Parque das Indústrias', 'parque-das-industrias', 'V1-D-516645'),
  (NULL::uuid, 'Parque das Quaresmeiras', 'parque-das-quaresmeiras', 'V1-D-555343'),
  (NULL::uuid, 'Parque das Universidades', 'parque-das-universidades', 'V1-D-516646'),
  (NULL::uuid, 'Parque dos Alecrins', 'parque-dos-alecrins', 'V1-D-492368'),
  (NULL::uuid, 'Parque dos Cisnes', 'parque-dos-cisnes', 'V1-D-516648'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-494952'),
  (NULL::uuid, 'Parque dos Jacarandás', 'parque-dos-jacarandas', 'V1-D-516649'),
  (NULL::uuid, 'Parque dos Pomares', 'parque-dos-pomares', 'V1-D-516650'),
  (NULL::uuid, 'Parque dos Resedás', 'parque-dos-resedas', 'V1-D-549912'),
  (NULL::uuid, 'Pedra Branca', 'pedra-branca', 'V1-D-543131'),
  (NULL::uuid, 'Piracambaia I', 'piracambaia-i', 'V1-D-1560129'),
  (NULL::uuid, 'Piracambaia II', 'piracambaia-ii', 'V1-D-1560289'),
  (NULL::uuid, 'Polo II de Alta Tecnologia (Campinas)', 'polo-ii-de-alta-tecnologia-campinas', 'V1-D-533614'),
  (NULL::uuid, 'Polo de Alta Tecnologia de Campinas - Polo I', 'polo-de-alta-tecnologia-de-campinas-polo-i', 'V1-D-550307'),
  (NULL::uuid, 'Ponte Preta', 'ponte-preta', 'V1-D-516685'),
  (NULL::uuid, 'Ponte Preta I', 'ponte-preta-i', 'V1-D-533474'),
  (NULL::uuid, 'Primetown', 'primetown', 'V1-D-494031'),
  (NULL::uuid, 'Real Parque', 'real-parque', 'V1-D-516686'),
  (NULL::uuid, 'Recanto Fortuna', 'recanto-fortuna', 'V1-D-516690'),
  (NULL::uuid, 'Recanto do Sol I', 'recanto-do-sol-i', 'V1-D-516687'),
  (NULL::uuid, 'Recanto do Sol II', 'recanto-do-sol-ii', 'V1-D-516688'),
  (NULL::uuid, 'Recanto dos Dourados', 'recanto-dos-dourados', 'V1-D-516689'),
  (NULL::uuid, 'Recinto do Aeroporto Internacional de Viracopos', 'recinto-do-aeroporto-internacional-de-viracopos', 'V1-D-533520'),
  (NULL::uuid, 'Recreio Tsuriba', 'recreio-tsuriba', 'V1-D-516693'),
  (NULL::uuid, 'Região De Campo Grande', 'regiao-de-campo-grande', 'V1-D-1558417'),
  (NULL::uuid, 'Região do Aeroporto de Viracopos', 'regiao-do-aeroporto-de-viracopos', 'V1-D-533517'),
  (NULL::uuid, 'Residencial Aruanã', 'residencial-aruana', 'V1-D-550567'),
  (NULL::uuid, 'Residencial Bougainville', 'residencial-bougainville', 'V1-D-492679'),
  (NULL::uuid, 'Residencial Burato', 'residencial-burato', 'V1-D-516695'),
  (NULL::uuid, 'Residencial Campo Florido', 'residencial-campo-florido', 'V1-D-491959'),
  (NULL::uuid, 'Residencial Cittá Di Firenze', 'residencial-citta-di-firenze', 'V1-D-556620'),
  (NULL::uuid, 'Residencial Cittá di Salerno', 'residencial-citta-di-salerno', 'V1-D-1560040'),
  (NULL::uuid, 'Residencial Colina das Nascentes', 'residencial-colina-das-nascentes', 'V1-D-1560167'),
  (NULL::uuid, 'Residencial Cosmos', 'residencial-cosmos', 'V1-D-516605'),
  (NULL::uuid, 'Residencial Cândido Ferreira (Sousas)', 'residencial-candido-ferreira-sousas', 'V1-D-516696'),
  (NULL::uuid, 'Residencial Estância Eudóxia', 'residencial-estancia-eudoxia', 'V1-D-553485'),
  (NULL::uuid, 'Residencial Estância Eudóxia (Barão Geraldo)', 'residencial-estancia-eudoxia-barao-geraldo', 'V1-D-1560045'),
  (NULL::uuid, 'Residencial Fazenda Lagoa', 'residencial-fazenda-lagoa', 'V1-D-1560128'),
  (NULL::uuid, 'Residencial Fontana Garden', 'residencial-fontana-garden', 'V1-D-1560819'),
  (NULL::uuid, 'Residencial Jatibela', 'residencial-jatibela', 'V1-D-491207'),
  (NULL::uuid, 'Residencial Moradas do Valle', 'residencial-moradas-do-valle', 'V1-D-1560175'),
  (NULL::uuid, 'Residencial Nova Bandeirante', 'residencial-nova-bandeirante', 'V1-D-543741'),
  (NULL::uuid, 'Residencial Parque Rio das Pedras', 'residencial-parque-rio-das-pedras', 'V1-D-516698'),
  (NULL::uuid, 'Residencial Parque da Fazenda', 'residencial-parque-da-fazenda', 'V1-D-491916'),
  (NULL::uuid, 'Residencial Parque das Araucárias', 'residencial-parque-das-araucarias', 'V1-D-550598'),
  (NULL::uuid, 'Residencial Quilombo II', 'residencial-quilombo-ii', 'V1-D-1560382'),
  (NULL::uuid, 'Residencial Shangrilá', 'residencial-shangrila', 'V1-D-492043'),
  (NULL::uuid, 'Residencial São José', 'residencial-sao-jose', 'V1-D-533523'),
  (NULL::uuid, 'Residencial São Luís', 'residencial-sao-luis', 'V1-D-534041'),
  (NULL::uuid, 'Residencial Sírius', 'residencial-sirius', 'V1-D-1560047'),
  (NULL::uuid, 'Residencial Terra Nova', 'residencial-terra-nova', 'V1-D-533573'),
  (NULL::uuid, 'Residencial Terras do Barão', 'residencial-terras-do-barao', 'V1-D-549291'),
  (NULL::uuid, 'Residencial Unicamp', 'residencial-unicamp', 'V1-D-535039'),
  (NULL::uuid, 'Residencial Vila Park', 'residencial-vila-park', 'V1-D-1560113'),
  (NULL::uuid, 'Residencial Vila Verde', 'residencial-vila-verde', 'V1-D-533967'),
  (NULL::uuid, 'Residencial Villa Garden', 'residencial-villa-garden', 'V1-D-1560817'),
  (NULL::uuid, 'Residencial Vitória Ropole (Barão Geraldo)', 'residencial-vitoria-ropole-barao-geraldo', 'V1-D-554864'),
  (NULL::uuid, 'Residencial da Paz', 'residencial-da-paz', 'V1-D-1560383'),
  (NULL::uuid, 'Rosália', 'rosalia', 'V1-D-516702'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-551267'),
  (NULL::uuid, 'Sousas', 'sousas', 'V1-D-516709'),
  (NULL::uuid, 'Swift', 'swift', 'V1-D-533499'),
  (NULL::uuid, 'Swiss Park', 'swiss-park', 'V1-D-551699'),
  (NULL::uuid, 'São Bernardo', 'sao-bernardo', 'V1-D-516705'),
  (NULL::uuid, 'São Charbel', 'sao-charbel', 'V1-D-555691'),
  (NULL::uuid, 'São Conrado', 'sao-conrado', 'V1-D-556909'),
  (NULL::uuid, 'Sítios de Recreio Gramado', 'sitios-de-recreio-gramado', 'V1-D-516708'),
  (NULL::uuid, 'Sítios de Recreio Novo Gramado', 'sitios-de-recreio-novo-gramado', 'V1-D-535952'),
  (NULL::uuid, 'Tanquinho Velho', 'tanquinho-velho', 'V1-D-494363'),
  (NULL::uuid, 'Taquaral', 'taquaral', 'V1-D-516710'),
  (NULL::uuid, 'Techno Park', 'techno-park', 'V1-D-543114'),
  (NULL::uuid, 'Terminal Intermodal de Cargas (TIC)', 'terminal-intermodal-de-cargas-tic', 'V1-D-516711'),
  (NULL::uuid, 'Tijuco das Telhas', 'tijuco-das-telhas', 'V1-D-533613'),
  (NULL::uuid, 'Três Vendas', 'tres-vendas', 'V1-D-543130'),
  (NULL::uuid, 'Vila Abaeté', 'vila-abaete', 'V1-D-1560075'),
  (NULL::uuid, 'Vila Aero Aeroporto', 'vila-aero-aeroporto', 'V1-D-543120'),
  (NULL::uuid, 'Vila Aeroporto', 'vila-aeroporto', 'V1-D-516713'),
  (NULL::uuid, 'Vila Aeroporto I', 'vila-aeroporto-i', 'V1-D-535917'),
  (NULL::uuid, 'Vila Aeroporto II', 'vila-aeroporto-ii', 'V1-D-533525'),
  (NULL::uuid, 'Vila Aeroporto III', 'vila-aeroporto-iii', 'V1-D-533526'),
  (NULL::uuid, 'Vila Alberto Simões', 'vila-alberto-simoes', 'V1-D-516716'),
  (NULL::uuid, 'Vila Ana Luiza (Sousas)', 'vila-ana-luiza-sousas', 'V1-D-516717'),
  (NULL::uuid, 'Vila Andrade Neves', 'vila-andrade-neves', 'V1-D-516718'),
  (NULL::uuid, 'Vila Anhangüera', 'vila-anhanguera', 'V1-D-516721'),
  (NULL::uuid, 'Vila Antônio Francisco', 'vila-antonio-francisco', 'V1-D-516722'),
  (NULL::uuid, 'Vila Antônio Lourenço', 'vila-antonio-lourenco', 'V1-D-516723'),
  (NULL::uuid, 'Vila Antônio Martins', 'vila-antonio-martins', 'V1-D-516715'),
  (NULL::uuid, 'Vila Antônio Vitorino', 'vila-antonio-vitorino', 'V1-D-516724'),
  (NULL::uuid, 'Vila Aurocan', 'vila-aurocan', 'V1-D-516725'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-516728'),
  (NULL::uuid, 'Vila Bourbon (Sousas)', 'vila-bourbon-sousas', 'V1-D-516729'),
  (NULL::uuid, 'Vila Brandina', 'vila-brandina', 'V1-D-516730'),
  (NULL::uuid, 'Vila Campos Sales', 'vila-campos-sales', 'V1-D-516731'),
  (NULL::uuid, 'Vila Carlito', 'vila-carlito', 'V1-D-516732'),
  (NULL::uuid, 'Vila Carminha', 'vila-carminha', 'V1-D-516733'),
  (NULL::uuid, 'Vila Castelo Branco', 'vila-castelo-branco', 'V1-D-516734'),
  (NULL::uuid, 'Vila Chico Amaral', 'vila-chico-amaral', 'V1-D-543118'),
  (NULL::uuid, 'Vila Costa e Silva', 'vila-costa-e-silva', 'V1-D-516737'),
  (NULL::uuid, 'Vila Discola', 'vila-discola', 'V1-D-533475'),
  (NULL::uuid, 'Vila Dutra', 'vila-dutra', 'V1-D-516740'),
  (NULL::uuid, 'Vila Eliza', 'vila-eliza', 'V1-D-516742'),
  (NULL::uuid, 'Vila Elza', 'vila-elza', 'V1-D-516744'),
  (NULL::uuid, 'Vila Esmeralda', 'vila-esmeralda', 'V1-D-516745'),
  (NULL::uuid, 'Vila Estanislau', 'vila-estanislau', 'V1-D-516747'),
  (NULL::uuid, 'Vila Ferreira Jorge', 'vila-ferreira-jorge', 'V1-D-516749'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-516750'),
  (NULL::uuid, 'Vila Fortuna', 'vila-fortuna', 'V1-D-516751'),
  (NULL::uuid, 'Vila Georgina', 'vila-georgina', 'V1-D-516752'),
  (NULL::uuid, 'Vila Guararapes', 'vila-guararapes', 'V1-D-516753'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-516754'),
  (NULL::uuid, 'Vila Hollândia', 'vila-hollandia', 'V1-D-516289'),
  (NULL::uuid, 'Vila Horácio Tulli', 'vila-horacio-tulli', 'V1-D-516756'),
  (NULL::uuid, 'Vila Iapi', 'vila-iapi', 'V1-D-516757'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-516758'),
  (NULL::uuid, 'Vila Ipê', 'vila-ipe', 'V1-D-516759'),
  (NULL::uuid, 'Vila Itapura', 'vila-itapura', 'V1-D-516761'),
  (NULL::uuid, 'Vila Itália', 'vila-italia', 'V1-D-516760'),
  (NULL::uuid, 'Vila Iza', 'vila-iza', 'V1-D-516762'),
  (NULL::uuid, 'Vila Janete (Sousas)', 'vila-janete-sousas', 'V1-D-516763'),
  (NULL::uuid, 'Vila Jequitibás', 'vila-jequitibas', 'V1-D-516764'),
  (NULL::uuid, 'Vila Joaquim Inácio', 'vila-joaquim-inacio', 'V1-D-516765'),
  (NULL::uuid, 'Vila José Iório (Sousas)', 'vila-jose-iorio-sousas', 'V1-D-516767'),
  (NULL::uuid, 'Vila João Jorge', 'vila-joao-jorge', 'V1-D-516828'),
  (NULL::uuid, 'Vila Laércio Teixeira (Sousas)', 'vila-laercio-teixeira-sousas', 'V1-D-533984'),
  (NULL::uuid, 'Vila Lemos', 'vila-lemos', 'V1-D-516771'),
  (NULL::uuid, 'Vila Lourdes', 'vila-lourdes', 'V1-D-516774'),
  (NULL::uuid, 'Vila Lovato', 'vila-lovato', 'V1-D-516775'),
  (NULL::uuid, 'Vila Lunardi', 'vila-lunardi', 'V1-D-516777'),
  (NULL::uuid, 'Vila Lídia', 'vila-lidia', 'V1-D-516773'),
  (NULL::uuid, 'Vila Manoel Ferreira', 'vila-manoel-ferreira', 'V1-D-516779'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-516780'),
  (NULL::uuid, 'Vila Maria Eugênia', 'vila-maria-eugenia', 'V1-D-516781'),
  (NULL::uuid, 'Vila Marieta', 'vila-marieta', 'V1-D-516782'),
  (NULL::uuid, 'Vila Marta', 'vila-marta', 'V1-D-543631'),
  (NULL::uuid, 'Vila Miguel Vicente Cury', 'vila-miguel-vicente-cury', 'V1-D-516784'),
  (NULL::uuid, 'Vila Mimosa', 'vila-mimosa', 'V1-D-516785'),
  (NULL::uuid, 'Vila Mingone', 'vila-mingone', 'V1-D-516786'),
  (NULL::uuid, 'Vila Modesto Fernandes', 'vila-modesto-fernandes', 'V1-D-516787'),
  (NULL::uuid, 'Vila Nogueira', 'vila-nogueira', 'V1-D-516790'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-516792'),
  (NULL::uuid, 'Vila Nova São José', 'vila-nova-sao-jose', 'V1-D-533980'),
  (NULL::uuid, 'Vila Nova Teixeira', 'vila-nova-teixeira', 'V1-D-516794'),
  (NULL::uuid, 'Vila Orozimbo Maia', 'vila-orozimbo-maia', 'V1-D-516796'),
  (NULL::uuid, 'Vila Padre Manoel de Nóbrega', 'vila-padre-manoel-de-nobrega', 'V1-D-516798'),
  (NULL::uuid, 'Vila Palmeiras I', 'vila-palmeiras-i', 'V1-D-516800'),
  (NULL::uuid, 'Vila Palmeiras II', 'vila-palmeiras-ii', 'V1-D-516801'),
  (NULL::uuid, 'Vila Palácios', 'vila-palacios', 'V1-D-516799'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-516802'),
  (NULL::uuid, 'Vila Paraíso I', 'vila-paraiso-i', 'V1-D-535992'),
  (NULL::uuid, 'Vila Perseu Leite de Barros', 'vila-perseu-leite-de-barros', 'V1-D-516803'),
  (NULL::uuid, 'Vila Pompéia', 'vila-pompeia', 'V1-D-516804'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-516806'),
  (NULL::uuid, 'Vila Proost de Souza', 'vila-proost-de-souza', 'V1-D-516807'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-1560194'),
  (NULL::uuid, 'Vila Renascença', 'vila-renascenca', 'V1-D-543116'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-516810'),
  (NULL::uuid, 'Vila Rossi', 'vila-rossi', 'V1-D-516720'),
  (NULL::uuid, 'Vila Rossi Borghi e Siqueira', 'vila-rossi-borghi-e-siqueira', 'V1-D-516813'),
  (NULL::uuid, 'Vila Saltinho', 'vila-saltinho', 'V1-D-549746'),
  (NULL::uuid, 'Vila San Martin', 'vila-san-martin', 'V1-D-516816'),
  (NULL::uuid, 'Vila Santa Isabel', 'vila-santa-isabel', 'V1-D-516817'),
  (NULL::uuid, 'Vila Santa Luisa', 'vila-santa-luisa', 'V1-D-516818'),
  (NULL::uuid, 'Vila Santa Odila', 'vila-santa-odila', 'V1-D-516820'),
  (NULL::uuid, 'Vila Santa Rita (Sousas)', 'vila-santa-rita-sousas', 'V1-D-516821'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-516822'),
  (NULL::uuid, 'Vila Satúrnia', 'vila-saturnia', 'V1-D-516829'),
  (NULL::uuid, 'Vila Sete de Setembro', 'vila-sete-de-setembro', 'V1-D-516830'),
  (NULL::uuid, 'Vila Soares', 'vila-soares', 'V1-D-516833'),
  (NULL::uuid, 'Vila São Bento', 'vila-sao-bento', 'V1-D-516824'),
  (NULL::uuid, 'Vila São Bernardo', 'vila-sao-bernardo', 'V1-D-516825'),
  (NULL::uuid, 'Vila São Joaquim', 'vila-sao-joaquim', 'V1-D-516827'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-495092'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-533622'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-516826'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-533473'),
  (NULL::uuid, 'Vila Sônia (Sousas)', 'vila-sonia-sousas', 'V1-D-516834'),
  (NULL::uuid, 'Vila Tancredo Neves', 'vila-tancredo-neves', 'V1-D-516835'),
  (NULL::uuid, 'Vila Teixeira', 'vila-teixeira', 'V1-D-516836'),
  (NULL::uuid, 'Vila Tofanello', 'vila-tofanello', 'V1-D-516837'),
  (NULL::uuid, 'Vila Trinta e Um de Março', 'vila-trinta-e-um-de-marco', 'V1-D-516838'),
  (NULL::uuid, 'Vila Virgínia', 'vila-virginia', 'V1-D-516839'),
  (NULL::uuid, 'Vila dos Plátanos', 'vila-dos-platanos', 'V1-D-1560029'),
  (NULL::uuid, 'Vila Ângela Marta', 'vila-angela-marta', 'V1-D-516719'),
  (NULL::uuid, 'Village Campinas', 'village-campinas', 'V1-D-516840'),
  (NULL::uuid, 'Ville Sainte Hélène', 'ville-sainte-helene', 'V1-D-554230'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-313773'),
  (NULL::uuid, 'Área Rural Leste - Sousas', 'area-rural-leste-sousas', 'V1-D-1557017'),
  (NULL::uuid, 'Área Rural Sousas', 'area-rural-sousas', 'V1-D-1557018'),
  (NULL::uuid, 'Área Rural de Campinas', 'area-rural-de-campinas', 'V1-D-1560246')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Limpo Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Limpo Paulista', 'SP', 'campo-limpo-paulista', 'V1-C-109026', 3509601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Botujuru (Botujuru)', 'botujuru-botujuru', 'V1-D-516842'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516843'),
  (NULL::uuid, 'Chácara Ivoturucaia', 'chacara-ivoturucaia', 'V1-D-516847'),
  (NULL::uuid, 'Chácara Lagoa Branca', 'chacara-lagoa-branca', 'V1-D-516848'),
  (NULL::uuid, 'Chácara Nova Essen', 'chacara-nova-essen', 'V1-D-516849'),
  (NULL::uuid, 'Chácara Serra Morena', 'chacara-serra-morena', 'V1-D-516845'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-516844'),
  (NULL::uuid, 'Chácaras Bonsucesso', 'chacaras-bonsucesso', 'V1-D-553643'),
  (NULL::uuid, 'Chácaras Campo Limpo', 'chacaras-campo-limpo', 'V1-D-516846'),
  (NULL::uuid, 'Chácaras Nova Germânia', 'chacaras-nova-germania', 'V1-D-516850'),
  (NULL::uuid, 'Chácaras Novo Hamburgo', 'chacaras-novo-hamburgo', 'V1-D-516851'),
  (NULL::uuid, 'Chácaras Santa Cecília', 'chacaras-santa-cecilia', 'V1-D-553638'),
  (NULL::uuid, 'Colinas do Pontal (Botujuru)', 'colinas-do-pontal-botujuru', 'V1-D-516852'),
  (NULL::uuid, 'Condomínio Cerro Azul', 'condominio-cerro-azul', 'V1-D-516853'),
  (NULL::uuid, 'Conjunto Habitacional São José', 'conjunto-habitacional-sao-jose', 'V1-D-516854'),
  (NULL::uuid, 'Conjunto Habitacional Vila da Conquista', 'conjunto-habitacional-vila-da-conquista', 'V1-D-553639'),
  (NULL::uuid, 'Estância Figueira Branca', 'estancia-figueira-branca', 'V1-D-516855'),
  (NULL::uuid, 'Estância São Paulo', 'estancia-sao-paulo', 'V1-D-516856'),
  (NULL::uuid, 'Fazenda Marajoara', 'fazenda-marajoara', 'V1-D-516857'),
  (NULL::uuid, 'Jardim Amarilis', 'jardim-amarilis', 'V1-D-548463'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-516858'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-516859'),
  (NULL::uuid, 'Jardim Brasília (Botujuru)', 'jardim-brasilia-botujuru', 'V1-D-516860'),
  (NULL::uuid, 'Jardim Campo Limpo', 'jardim-campo-limpo', 'V1-D-516861'),
  (NULL::uuid, 'Jardim Corcovado', 'jardim-corcovado', 'V1-D-516862'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-516864'),
  (NULL::uuid, 'Jardim Fritz (Botujuru)', 'jardim-fritz-botujuru', 'V1-D-516865'),
  (NULL::uuid, 'Jardim Guanciale', 'jardim-guanciale', 'V1-D-516866'),
  (NULL::uuid, 'Jardim Laura', 'jardim-laura', 'V1-D-516867'),
  (NULL::uuid, 'Jardim Marcheti', 'jardim-marcheti', 'V1-D-516868'),
  (NULL::uuid, 'Jardim Maria', 'jardim-maria', 'V1-D-516869'),
  (NULL::uuid, 'Jardim Marsola', 'jardim-marsola', 'V1-D-516870'),
  (NULL::uuid, 'Jardim Paiol', 'jardim-paiol', 'V1-D-516871'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-516872'),
  (NULL::uuid, 'Jardim Santa Branca', 'jardim-santa-branca', 'V1-D-549414'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-516873'),
  (NULL::uuid, 'Jardim Santa Isabel (Botujuru)', 'jardim-santa-isabel-botujuru', 'V1-D-516874'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-516875'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-516876'),
  (NULL::uuid, 'Jardim Santhiago', 'jardim-santhiago', 'V1-D-516877'),
  (NULL::uuid, 'Jardim Santo Antônio I', 'jardim-santo-antonio-i', 'V1-D-516878'),
  (NULL::uuid, 'Jardim Santo Antônio II', 'jardim-santo-antonio-ii', 'V1-D-516879'),
  (NULL::uuid, 'Jardim Solange', 'jardim-solange', 'V1-D-516882'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-516880'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-516881'),
  (NULL::uuid, 'Jardim Timbara', 'jardim-timbara', 'V1-D-516883'),
  (NULL::uuid, 'Jardim Vera Regina', 'jardim-vera-regina', 'V1-D-516884'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-516885'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-516886'),
  (NULL::uuid, 'Jardim das Palmeiras (Botujuru)', 'jardim-das-palmeiras-botujuru', 'V1-D-516863'),
  (NULL::uuid, 'Loteamento Champs Privés', 'loteamento-champs-prives', 'V1-D-553642'),
  (NULL::uuid, 'Moinho', 'moinho', 'V1-D-549170'),
  (NULL::uuid, 'Núcleo Industrial - 2', 'nucleo-industrial-2', 'V1-D-516888'),
  (NULL::uuid, 'Núcleo Industrial - 3', 'nucleo-industrial-3', 'V1-D-516889'),
  (NULL::uuid, 'Outeiro das Paineiras (Botujuru)', 'outeiro-das-paineiras-botujuru', 'V1-D-516890'),
  (NULL::uuid, 'Parque Internacional', 'parque-internacional', 'V1-D-516891'),
  (NULL::uuid, 'Parque Iramaia', 'parque-iramaia', 'V1-D-516892'),
  (NULL::uuid, 'Parque Loja da China (Botujuru)', 'parque-loja-da-china-botujuru', 'V1-D-516893'),
  (NULL::uuid, 'Parque Niágara', 'parque-niagara', 'V1-D-516894'),
  (NULL::uuid, 'Parque Residencial Califórnia', 'parque-residencial-california', 'V1-D-516895'),
  (NULL::uuid, 'Parque Santana (Botujuru)', 'parque-santana-botujuru', 'V1-D-516896'),
  (NULL::uuid, 'Pau Arcado', 'pau-arcado', 'V1-D-516897'),
  (NULL::uuid, 'Portal da Primavera', 'portal-da-primavera', 'V1-D-553637'),
  (NULL::uuid, 'Privê Gramados de Santa Rita', 'prive-gramados-de-santa-rita', 'V1-D-543572'),
  (NULL::uuid, 'Privê Gramados de Santa Rita II', 'prive-gramados-de-santa-rita-ii', 'V1-D-550722'),
  (NULL::uuid, 'Recanto Campo Verde', 'recanto-campo-verde', 'V1-D-516898'),
  (NULL::uuid, 'Recanto das Rosas', 'recanto-das-rosas', 'V1-D-553644'),
  (NULL::uuid, 'Recanto das Videiras', 'recanto-das-videiras', 'V1-D-516899'),
  (NULL::uuid, 'Recanto do Lago', 'recanto-do-lago', 'V1-D-516900'),
  (NULL::uuid, 'Recanto do Sapê', 'recanto-do-sape', 'V1-D-516901'),
  (NULL::uuid, 'Residencial Monte Alegre', 'residencial-monte-alegre', 'V1-D-516902'),
  (NULL::uuid, 'Vila Cardoso', 'vila-cardoso', 'V1-D-516903'),
  (NULL::uuid, 'Vila Chacrinha (Botujuru)', 'vila-chacrinha-botujuru', 'V1-D-516904'),
  (NULL::uuid, 'Vila Constança (Botujuru)', 'vila-constanca-botujuru', 'V1-D-516905'),
  (NULL::uuid, 'Vila Firenze (Botujuru)', 'vila-firenze-botujuru', 'V1-D-516906'),
  (NULL::uuid, 'Vila Imape', 'vila-imape', 'V1-D-516907'),
  (NULL::uuid, 'Vila Ipê (Botujuru)', 'vila-ipe-botujuru', 'V1-D-543571'),
  (NULL::uuid, 'Vila Marieta (Botujuru)', 'vila-marieta-botujuru', 'V1-D-516908'),
  (NULL::uuid, 'Vila Olímpia', 'vila-olimpia', 'V1-D-516909'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-516910'),
  (NULL::uuid, 'Vila Tavares', 'vila-tavares', 'V1-D-516911'),
  (NULL::uuid, 'Vila Thomazina', 'vila-thomazina', 'V1-D-516912'),
  (NULL::uuid, 'Ville Saint James I', 'ville-saint-james-i', 'V1-D-516913'),
  (NULL::uuid, 'Ville Saint James II', 'ville-saint-james-ii', 'V1-D-516914'),
  (NULL::uuid, 'Área Industrial - 3', 'area-industrial-3', 'V1-D-530951')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campos do Jordão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campos do Jordão', 'SP', 'campos-do-jordao', 'V1-C-109028', 3509700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Boa Vista', 'alto-boa-vista', 'V1-D-491981'),
  (NULL::uuid, 'Alto Capivari', 'alto-capivari', 'V1-D-493331'),
  (NULL::uuid, 'Alto Vale Encantado', 'alto-vale-encantado', 'V1-D-491976'),
  (NULL::uuid, 'Alto da Vila Inglesa', 'alto-da-vila-inglesa', 'V1-D-492026'),
  (NULL::uuid, 'Campista', 'campista', 'V1-D-491301'),
  (NULL::uuid, 'Campos do Jordao', 'campos-do-jordao', 'V1-D-309992'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-499272'),
  (NULL::uuid, 'Descansopolis', 'descansopolis', 'V1-D-492025'),
  (NULL::uuid, 'Gavião Gonzaga', 'gaviao-gonzaga', 'V1-D-491980'),
  (NULL::uuid, 'Jaguaribe', 'jaguaribe', 'V1-D-491979'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-491295'),
  (NULL::uuid, 'Jardim Embaixador', 'jardim-embaixador', 'V1-D-491978'),
  (NULL::uuid, 'Jardim Manancial', 'jardim-manancial', 'V1-D-491977'),
  (NULL::uuid, 'Jardim Monte Belo', 'jardim-monte-belo', 'V1-D-491606'),
  (NULL::uuid, 'Lagoinha', 'lagoinha', 'V1-D-490682'),
  (NULL::uuid, 'Monte Carmelo', 'monte-carmelo', 'V1-D-491116'),
  (NULL::uuid, 'Nova Capivari', 'nova-capivari', 'V1-D-494356'),
  (NULL::uuid, 'Parque Pedra Baú', 'parque-pedra-bau', 'V1-D-492024'),
  (NULL::uuid, 'Parque Água Santa', 'parque-agua-santa', 'V1-D-493358'),
  (NULL::uuid, 'Recanto Fojo', 'recanto-fojo', 'V1-D-492030'),
  (NULL::uuid, 'Serra Azul', 'serra-azul', 'V1-D-490667'),
  (NULL::uuid, 'Vila Abernéssia', 'vila-abernessia', 'V1-D-530923'),
  (NULL::uuid, 'Vila Backer', 'vila-backer', 'V1-D-1558180'),
  (NULL::uuid, 'Vila Capivari', 'vila-capivari', 'V1-D-492148'),
  (NULL::uuid, 'Vila Cláudia', 'vila-claudia', 'V1-D-490681'),
  (NULL::uuid, 'Vila Inglesa', 'vila-inglesa', 'V1-D-492068'),
  (NULL::uuid, 'Vila Mathilde', 'vila-mathilde', 'V1-D-494355'),
  (NULL::uuid, 'Vila Médica', 'vila-medica', 'V1-D-1561303'),
  (NULL::uuid, 'Vila Natal', 'vila-natal', 'V1-D-491975'),
  (NULL::uuid, 'Vila Nova Suíça', 'vila-nova-suica', 'V1-D-492058'),
  (NULL::uuid, 'Vila Porã', 'vila-pora', 'V1-D-492023'),
  (NULL::uuid, 'Vila Sapucaí', 'vila-sapucai', 'V1-D-492329')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campos Novos Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campos Novos Paulista', 'SP', 'campos-novos-paulista', 'V1-C-109029', 3509809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535585')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cananéia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cananéia', 'SP', 'cananeia', 'V1-C-109030', 3509908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acaraú', 'acarau', 'V1-D-492708'),
  (NULL::uuid, 'Carijo', 'carijo', 'V1-D-556360'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531683'),
  (NULL::uuid, 'Itapitangui', 'itapitangui', 'V1-D-534915'),
  (NULL::uuid, 'Porto Cubatão', 'porto-cubatao', 'V1-D-556361'),
  (NULL::uuid, 'Retiro das Caravelas', 'retiro-das-caravelas', 'V1-D-491183'),
  (NULL::uuid, 'Rocio', 'rocio', 'V1-D-556358'),
  (NULL::uuid, 'Vila Cabana', 'vila-cabana', 'V1-D-556359')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Canas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Canas', 'SP', 'canas', 'V1-C-109031', 3509957, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537654')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3509957
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cândido Mota/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cândido Mota', 'SP', 'candido-mota', 'V1-C-109033', 3510005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535803')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cândido Rodrigues/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cândido Rodrigues', 'SP', 'candido-rodrigues', 'V1-C-109034', 3510104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535800')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Canitar/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Canitar', 'SP', 'canitar', 'V1-C-109036', 3510153, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537602')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510153
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capão Bonito/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capão Bonito', 'SP', 'capao-bonito', 'V1-C-109037', 3510203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516915'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-516916'),
  (NULL::uuid, 'Ferreira das Almas', 'ferreira-das-almas', 'V1-D-491005'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-516917'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-516918'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-516919'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-516921'),
  (NULL::uuid, 'Jardim Querência do Turvo', 'jardim-querencia-do-turvo', 'V1-D-552378'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-516924'),
  (NULL::uuid, 'Jardim da Amizade', 'jardim-da-amizade', 'V1-D-516920'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-555203'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-516926'),
  (NULL::uuid, 'Recanto do Pescador', 'recanto-do-pescador', 'V1-D-516927'),
  (NULL::uuid, 'Terras do Embiruçu', 'terras-do-embirucu', 'V1-D-516928'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-516929'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-516931'),
  (NULL::uuid, 'Vila Boa Esperança', 'vila-boa-esperanca', 'V1-D-516932'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-543636'),
  (NULL::uuid, 'Vila Guanabara', 'vila-guanabara', 'V1-D-516934'),
  (NULL::uuid, 'Vila Nova Capão Bonito', 'vila-nova-capao-bonito', 'V1-D-516936'),
  (NULL::uuid, 'Vila Santa Isabel', 'vila-santa-isabel', 'V1-D-516938'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-516939'),
  (NULL::uuid, 'Vila São Francisco de Assis', 'vila-sao-francisco-de-assis', 'V1-D-516941'),
  (NULL::uuid, 'Vila São Judas Thadeu', 'vila-sao-judas-thadeu', 'V1-D-516943'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-516944')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capela do Alto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capela do Alto', 'SP', 'capela-do-alto', 'V1-C-109038', 3510302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barreiro', 'barreiro', 'V1-D-492587'),
  (NULL::uuid, 'Capanema', 'capanema', 'V1-D-490733'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534333'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-493840'),
  (NULL::uuid, 'Guarapiranga', 'guarapiranga', 'V1-D-491317'),
  (NULL::uuid, 'Higino Moreira', 'higino-moreira', 'V1-D-492586'),
  (NULL::uuid, 'Iperozinho', 'iperozinho', 'V1-D-554970'),
  (NULL::uuid, 'Itarassu', 'itarassu', 'V1-D-493964'),
  (NULL::uuid, 'Jardim Nova Capela', 'jardim-nova-capela', 'V1-D-491179'),
  (NULL::uuid, 'Jutuba', 'jutuba', 'V1-D-494620'),
  (NULL::uuid, 'Morro', 'morro', 'V1-D-493586'),
  (NULL::uuid, 'Portal São Francisco', 'portal-sao-francisco', 'V1-D-493111'),
  (NULL::uuid, 'Porto', 'porto', 'V1-D-548628')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capivari/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capivari', 'SP', 'capivari', 'V1-C-109039', 3510401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bosque Pinheiros', 'bosque-pinheiros', 'V1-D-491579'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535539'),
  (NULL::uuid, 'Morro Amarelo', 'morro-amarelo', 'V1-D-491022'),
  (NULL::uuid, 'Nova Capi', 'nova-capi', 'V1-D-491886'),
  (NULL::uuid, 'Vila Clemente', 'vila-clemente', 'V1-D-556096')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Caraguatatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Caraguatatuba', 'SP', 'caraguatatuba', 'V1-C-109043', 3510500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Balneário Califórnia', 'balneario-california', 'V1-D-551314'),
  (NULL::uuid, 'Balneário Copacabana', 'balneario-copacabana', 'V1-D-550694'),
  (NULL::uuid, 'Balneário Gardem Mar', 'balneario-gardem-mar', 'V1-D-1559707'),
  (NULL::uuid, 'Balneário Mar Azul', 'balneario-mar-azul', 'V1-D-556838'),
  (NULL::uuid, 'Balneário Recanto do Sol', 'balneario-recanto-do-sol', 'V1-D-552058'),
  (NULL::uuid, 'Balneário dos Golfinhos', 'balneario-dos-golfinhos', 'V1-D-539546'),
  (NULL::uuid, 'Barranco Alto', 'barranco-alto', 'V1-D-516947'),
  (NULL::uuid, 'Benfica', 'benfica', 'V1-D-552680'),
  (NULL::uuid, 'Capricórnio I', 'capricornio-i', 'V1-D-1557685'),
  (NULL::uuid, 'Capricórnio II', 'capricornio-ii', 'V1-D-551568'),
  (NULL::uuid, 'Capricórnio III', 'capricornio-iii', 'V1-D-1558223'),
  (NULL::uuid, 'Caputera', 'caputera', 'V1-D-516951'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516952'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-516953'),
  (NULL::uuid, 'Condomínio Amorim', 'condominio-amorim', 'V1-D-1560895'),
  (NULL::uuid, 'Condomínio Residencial Vila do Sol', 'condominio-residencial-vila-do-sol', 'V1-D-1559708'),
  (NULL::uuid, 'Costa Nova', 'costa-nova', 'V1-D-551288'),
  (NULL::uuid, 'Costa Verde Tabatinga', 'costa-verde-tabatinga', 'V1-D-556255'),
  (NULL::uuid, 'Delfim Verde', 'delfim-verde', 'V1-D-551563'),
  (NULL::uuid, 'Estrela D''Alva', 'estrela-dalva', 'V1-D-516954'),
  (NULL::uuid, 'Getuba', 'getuba', 'V1-D-516955'),
  (NULL::uuid, 'Golfinhos', 'golfinhos', 'V1-D-1560891'),
  (NULL::uuid, 'Indaiá', 'indaia', 'V1-D-516956'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-552681'),
  (NULL::uuid, 'Jaraguazinho', 'jaraguazinho', 'V1-D-516959'),
  (NULL::uuid, 'Jaraguá', 'jaragua', 'V1-D-516958'),
  (NULL::uuid, 'Jardim Arouca', 'jardim-arouca', 'V1-D-1560884'),
  (NULL::uuid, 'Jardim Aruan', 'jardim-aruan', 'V1-D-491003'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-1560838'),
  (NULL::uuid, 'Jardim Britânia', 'jardim-britania', 'V1-D-516949'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-553411'),
  (NULL::uuid, 'Jardim Camburí', 'jardim-camburi', 'V1-D-1560888'),
  (NULL::uuid, 'Jardim Capricórnio', 'jardim-capricornio', 'V1-D-516962'),
  (NULL::uuid, 'Jardim Casa Branca', 'jardim-casa-branca', 'V1-D-516963'),
  (NULL::uuid, 'Jardim Forest', 'jardim-forest', 'V1-D-490858'),
  (NULL::uuid, 'Jardim Itaúna', 'jardim-itauna', 'V1-D-1560885'),
  (NULL::uuid, 'Jardim Jaqueira', 'jardim-jaqueira', 'V1-D-516966'),
  (NULL::uuid, 'Jardim Manari', 'jardim-manari', 'V1-D-553627'),
  (NULL::uuid, 'Jardim Mariella', 'jardim-mariella', 'V1-D-543650'),
  (NULL::uuid, 'Jardim Maristela', 'jardim-maristela', 'V1-D-554114'),
  (NULL::uuid, 'Jardim Nomar', 'jardim-nomar', 'V1-D-1560843'),
  (NULL::uuid, 'Jardim Olaria', 'jardim-olaria', 'V1-D-516967'),
  (NULL::uuid, 'Jardim Parnaso', 'jardim-parnaso', 'V1-D-1560836'),
  (NULL::uuid, 'Jardim Porto Novo', 'jardim-porto-novo', 'V1-D-1560835'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-516968'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-1560883'),
  (NULL::uuid, 'Jardim Rio Claro', 'jardim-rio-claro', 'V1-D-556618'),
  (NULL::uuid, 'Jardim Rio Santos', 'jardim-rio-santos', 'V1-D-550740'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-551570'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-1558263'),
  (NULL::uuid, 'Jardim Tarumãs', 'jardim-tarumas', 'V1-D-552484'),
  (NULL::uuid, 'Jardim Terralão', 'jardim-terralao', 'V1-D-551287'),
  (NULL::uuid, 'Jardim das Flecheiras', 'jardim-das-flecheiras', 'V1-D-1560842'),
  (NULL::uuid, 'Jardim das Gaivotas', 'jardim-das-gaivotas', 'V1-D-516964'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-1558264'),
  (NULL::uuid, 'Jardim dos Sindicatos', 'jardim-dos-sindicatos', 'V1-D-1560837'),
  (NULL::uuid, 'Loteamento Altamir Tibiriça Pimenta', 'loteamento-altamir-tibirica-pimenta', 'V1-D-1560889'),
  (NULL::uuid, 'Loteamento Balneário Camburi', 'loteamento-balneario-camburi', 'V1-D-1560839'),
  (NULL::uuid, 'Loteamento Estância Mirante de Caraguatatuba', 'loteamento-estancia-mirante-de-caraguatatuba', 'V1-D-1560886'),
  (NULL::uuid, 'Loteamento Recreio Juqueriquerê', 'loteamento-recreio-juqueriquere', 'V1-D-1560890'),
  (NULL::uuid, 'Loteamento Residencial Nova Caraguá II', 'loteamento-residencial-nova-caragua-ii', 'V1-D-1560896'),
  (NULL::uuid, 'Loteamento Rio Marinas', 'loteamento-rio-marinas', 'V1-D-556617'),
  (NULL::uuid, 'Loteamento Roteiro do Sol', 'loteamento-roteiro-do-sol', 'V1-D-1560894'),
  (NULL::uuid, 'Mar Verde', 'mar-verde', 'V1-D-556606'),
  (NULL::uuid, 'Mar Verde II', 'mar-verde-ii', 'V1-D-1560897'),
  (NULL::uuid, 'Martim de Sá', 'martim-de-sa', 'V1-D-516970'),
  (NULL::uuid, 'Massaguaçu', 'massaguacu', 'V1-D-516971'),
  (NULL::uuid, 'Mirante da Orla', 'mirante-da-orla', 'V1-D-551571'),
  (NULL::uuid, 'Morro do Algodão', 'morro-do-algodao', 'V1-D-516972'),
  (NULL::uuid, 'Park Imperial', 'park-imperial', 'V1-D-551289'),
  (NULL::uuid, 'Parque Balneário Poiares', 'parque-balneario-poiares', 'V1-D-551046'),
  (NULL::uuid, 'Pegorelli', 'pegorelli', 'V1-D-516973'),
  (NULL::uuid, 'Perequê Mirim', 'pereque-mirim', 'V1-D-516974'),
  (NULL::uuid, 'Poiares', 'poiares', 'V1-D-516975'),
  (NULL::uuid, 'Pontal de Santa Marina', 'pontal-de-santa-marina', 'V1-D-516976'),
  (NULL::uuid, 'Ponte Seca', 'ponte-seca', 'V1-D-516977'),
  (NULL::uuid, 'Portal da Fazendinha', 'portal-da-fazendinha', 'V1-D-551565'),
  (NULL::uuid, 'Portal do Patrimonium', 'portal-do-patrimonium', 'V1-D-1558262'),
  (NULL::uuid, 'Porto Novo', 'porto-novo', 'V1-D-516979'),
  (NULL::uuid, 'Praia Brava', 'praia-brava', 'V1-D-495259'),
  (NULL::uuid, 'Praia da Cocanha', 'praia-da-cocanha', 'V1-D-494923'),
  (NULL::uuid, 'Praia da Mococa', 'praia-da-mococa', 'V1-D-551041'),
  (NULL::uuid, 'Praia das Palmeiras', 'praia-das-palmeiras', 'V1-D-516980'),
  (NULL::uuid, 'Prainha', 'prainha', 'V1-D-516981'),
  (NULL::uuid, 'Recanto Som do Mar', 'recanto-som-do-mar', 'V1-D-550651'),
  (NULL::uuid, 'Rio do Ouro', 'rio-do-ouro', 'V1-D-516982'),
  (NULL::uuid, 'Sertão dos Tourinhos', 'sertao-dos-tourinhos', 'V1-D-1559711'),
  (NULL::uuid, 'Sumaré', 'sumare', 'V1-D-516983'),
  (NULL::uuid, 'Tabatinga', 'tabatinga', 'V1-D-516984'),
  (NULL::uuid, 'Tinga', 'tinga', 'V1-D-516985'),
  (NULL::uuid, 'Travessão', 'travessao', 'V1-D-516986'),
  (NULL::uuid, 'Verde Mar', 'verde-mar', 'V1-D-1560840'),
  (NULL::uuid, 'Vila Atlântica', 'vila-atlantica', 'V1-D-1560882'),
  (NULL::uuid, 'Vila Balneário Santa Martha', 'vila-balneario-santa-martha', 'V1-D-1560844'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-550741'),
  (NULL::uuid, 'Vila Ponte Seca', 'vila-ponte-seca', 'V1-D-550742'),
  (NULL::uuid, 'Vila Portal das Flores', 'vila-portal-das-flores', 'V1-D-1560841')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Carapicuíba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Carapicuíba', 'SP', 'carapicuiba', 'V1-C-109044', 3510609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia da Fazendinha', 'aldeia-da-fazendinha', 'V1-D-552369'),
  (NULL::uuid, 'Aldeia de Carapicuíba', 'aldeia-de-carapicuiba', 'V1-D-492218'),
  (NULL::uuid, 'Alto da Vila Menck', 'alto-da-vila-menck', 'V1-D-539587'),
  (NULL::uuid, 'Altos da Santa Lúcia', 'altos-da-santa-lucia', 'V1-D-516989'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-516990'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-516991'),
  (NULL::uuid, 'Chácara Adriana Aparecida', 'chacara-adriana-aparecida', 'V1-D-516992'),
  (NULL::uuid, 'Chácara Granja Velha', 'chacara-granja-velha', 'V1-D-517000'),
  (NULL::uuid, 'Chácara Moinho Velho', 'chacara-moinho-velho', 'V1-D-517001'),
  (NULL::uuid, 'Chácara Noel Antônio', 'chacara-noel-antonio', 'V1-D-517002'),
  (NULL::uuid, 'Chácara Quiriri', 'chacara-quiriri', 'V1-D-517003'),
  (NULL::uuid, 'Chácara Santa Lúcia', 'chacara-santa-lucia', 'V1-D-517004'),
  (NULL::uuid, 'Chácara Santa Lúcia dos Ypes', 'chacara-santa-lucia-dos-ypes', 'V1-D-517005'),
  (NULL::uuid, 'Chácara Santo Antônio', 'chacara-santo-antonio', 'V1-D-493403'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-517006'),
  (NULL::uuid, 'Chácara Vale do Rio Cotia', 'chacara-vale-do-rio-cotia', 'V1-D-517007'),
  (NULL::uuid, 'Chácara das Candeias', 'chacara-das-candeias', 'V1-D-516993'),
  (NULL::uuid, 'Chácara das Flores', 'chacara-das-flores', 'V1-D-516994'),
  (NULL::uuid, 'Chácara das Paineiras', 'chacara-das-paineiras', 'V1-D-516995'),
  (NULL::uuid, 'Chácara de La Rocca', 'chacara-de-la-rocca', 'V1-D-516996'),
  (NULL::uuid, 'Chácara do Refúgio', 'chacara-do-refugio', 'V1-D-516997'),
  (NULL::uuid, 'Chácara dos Junqueiras', 'chacara-dos-junqueiras', 'V1-D-516998'),
  (NULL::uuid, 'Chácara dos Lagos', 'chacara-dos-lagos', 'V1-D-516999'),
  (NULL::uuid, 'Cidade Ariston Estela Azevedo', 'cidade-ariston-estela-azevedo', 'V1-D-517008'),
  (NULL::uuid, 'Cohab II', 'cohab-ii', 'V1-D-492611'),
  (NULL::uuid, 'Cohab V', 'cohab-v', 'V1-D-495319'),
  (NULL::uuid, 'Condomínio Splendido', 'condominio-splendido', 'V1-D-492876'),
  (NULL::uuid, 'Conjunto Habitacional 120 Casas', 'conjunto-habitacional-120-casas', 'V1-D-516988'),
  (NULL::uuid, 'Conjunto Habitacional Presidente Castelo Branco', 'conjunto-habitacional-presidente-castelo-branco', 'V1-D-517009'),
  (NULL::uuid, 'Corintinha', 'corintinha', 'V1-D-490771'),
  (NULL::uuid, 'Golf Gardens', 'golf-gardens', 'V1-D-1557203'),
  (NULL::uuid, 'Golf Village', 'golf-village', 'V1-D-493441'),
  (NULL::uuid, 'Granja Santa Maria', 'granja-santa-maria', 'V1-D-517010'),
  (NULL::uuid, 'Granja Viana', 'granja-viana', 'V1-D-492817'),
  (NULL::uuid, 'Jardim Alfredo Soncini', 'jardim-alfredo-soncini', 'V1-D-517011'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-517012'),
  (NULL::uuid, 'Jardim Ampermag', 'jardim-ampermag', 'V1-D-517013'),
  (NULL::uuid, 'Jardim Ana Estela', 'jardim-ana-estela', 'V1-D-517014'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-517015'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-529410'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-517017'),
  (NULL::uuid, 'Jardim Bom Pastor', 'jardim-bom-pastor', 'V1-D-517018'),
  (NULL::uuid, 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'V1-D-517019'),
  (NULL::uuid, 'Jardim Carapicuíba', 'jardim-carapicuiba', 'V1-D-517020'),
  (NULL::uuid, 'Jardim Cecília Cristina', 'jardim-cecilia-cristina', 'V1-D-517021'),
  (NULL::uuid, 'Jardim Cibele', 'jardim-cibele', 'V1-D-517022'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-517023'),
  (NULL::uuid, 'Jardim Copiúva', 'jardim-copiuva', 'V1-D-517024'),
  (NULL::uuid, 'Jardim D''Ângelo', 'jardim-dangelo', 'V1-D-517025'),
  (NULL::uuid, 'Jardim Edi', 'jardim-edi', 'V1-D-517030'),
  (NULL::uuid, 'Jardim Elzinha', 'jardim-elzinha', 'V1-D-517031'),
  (NULL::uuid, 'Jardim Ercy', 'jardim-ercy', 'V1-D-517032'),
  (NULL::uuid, 'Jardim Felipe', 'jardim-felipe', 'V1-D-517033'),
  (NULL::uuid, 'Jardim Guiomar', 'jardim-guiomar', 'V1-D-517034'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-517035'),
  (NULL::uuid, 'Jardim Hermínia', 'jardim-herminia', 'V1-D-517036'),
  (NULL::uuid, 'Jardim Jandaia', 'jardim-jandaia', 'V1-D-492217'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-517037'),
  (NULL::uuid, 'Jardim Leopoldina', 'jardim-leopoldina', 'V1-D-517038'),
  (NULL::uuid, 'Jardim Lice', 'jardim-lice', 'V1-D-517039'),
  (NULL::uuid, 'Jardim Maria Beatriz', 'jardim-maria-beatriz', 'V1-D-517040'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-517041'),
  (NULL::uuid, 'Jardim Maria Rita', 'jardim-maria-rita', 'V1-D-517042'),
  (NULL::uuid, 'Jardim Marilu', 'jardim-marilu', 'V1-D-517043'),
  (NULL::uuid, 'Jardim Mesquita', 'jardim-mesquita', 'V1-D-517044'),
  (NULL::uuid, 'Jardim Monteiro Lobato', 'jardim-monteiro-lobato', 'V1-D-517045'),
  (NULL::uuid, 'Jardim Nova Carapicuíba', 'jardim-nova-carapicuiba', 'V1-D-517121'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-517046'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-517047'),
  (NULL::uuid, 'Jardim Pignatary', 'jardim-pignatary', 'V1-D-517048'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-517049'),
  (NULL::uuid, 'Jardim Popular', 'jardim-popular', 'V1-D-517050'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-517051'),
  (NULL::uuid, 'Jardim Primeiro de Maio', 'jardim-primeiro-de-maio', 'V1-D-517052'),
  (NULL::uuid, 'Jardim Rosa Maria', 'jardim-rosa-maria', 'V1-D-517053'),
  (NULL::uuid, 'Jardim Roseli', 'jardim-roseli', 'V1-D-517054'),
  (NULL::uuid, 'Jardim Sandra Regina', 'jardim-sandra-regina', 'V1-D-517055'),
  (NULL::uuid, 'Jardim Santa Brígida', 'jardim-santa-brigida', 'V1-D-517056'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-517057'),
  (NULL::uuid, 'Jardim Santa Tereza', 'jardim-santa-tereza', 'V1-D-517058'),
  (NULL::uuid, 'Jardim Santo Estêvão', 'jardim-santo-estevao', 'V1-D-517059'),
  (NULL::uuid, 'Jardim Ster-Za', 'jardim-ster-za', 'V1-D-517061'),
  (NULL::uuid, 'Jardim São Daniel', 'jardim-sao-daniel', 'V1-D-530393'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-517060'),
  (NULL::uuid, 'Jardim Tonato', 'jardim-tonato', 'V1-D-517062'),
  (NULL::uuid, 'Jardim Tucunduva', 'jardim-tucunduva', 'V1-D-517063'),
  (NULL::uuid, 'Jardim Yaya', 'jardim-yaya', 'V1-D-517064'),
  (NULL::uuid, 'Jardim das Belezas', 'jardim-das-belezas', 'V1-D-517026'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-517027'),
  (NULL::uuid, 'Jardim das Pedras', 'jardim-das-pedras', 'V1-D-517028'),
  (NULL::uuid, 'Jardim dos Manacás', 'jardim-dos-manacas', 'V1-D-517029'),
  (NULL::uuid, 'Jardim Ângela Maria', 'jardim-angela-maria', 'V1-D-517016'),
  (NULL::uuid, 'Massaguacu', 'massaguacu', 'V1-D-495318'),
  (NULL::uuid, 'Mont Blanc Residence', 'mont-blanc-residence', 'V1-D-493440'),
  (NULL::uuid, 'Nova Fazendinha', 'nova-fazendinha', 'V1-D-517065'),
  (NULL::uuid, 'Palos Verdes', 'palos-verdes', 'V1-D-517066'),
  (NULL::uuid, 'Parque Flórida', 'parque-florida', 'V1-D-517067'),
  (NULL::uuid, 'Parque Ideal', 'parque-ideal', 'V1-D-517068'),
  (NULL::uuid, 'Parque Jandaia', 'parque-jandaia', 'V1-D-517069'),
  (NULL::uuid, 'Parque José Alex André', 'parque-jose-alex-andre', 'V1-D-517070'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-517071'),
  (NULL::uuid, 'Parque Roseira', 'parque-roseira', 'V1-D-517072'),
  (NULL::uuid, 'Parque Sampaio Viana', 'parque-sampaio-viana', 'V1-D-517073'),
  (NULL::uuid, 'Parque Santa Teresa', 'parque-santa-teresa', 'V1-D-517074'),
  (NULL::uuid, 'Parque da Figueira', 'parque-da-figueira', 'V1-D-492875'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-499415'),
  (NULL::uuid, 'Pontal da Fazendinha', 'pontal-da-fazendinha', 'V1-D-517075'),
  (NULL::uuid, 'Portal da Granja', 'portal-da-granja', 'V1-D-492874'),
  (NULL::uuid, 'Pousada dos Bandeirantes', 'pousada-dos-bandeirantes', 'V1-D-517076'),
  (NULL::uuid, 'Recantinho', 'recantinho', 'V1-D-517077'),
  (NULL::uuid, 'Recanto Campy', 'recanto-campy', 'V1-D-517078'),
  (NULL::uuid, 'Recanto Impla', 'recanto-impla', 'V1-D-517079'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-517080'),
  (NULL::uuid, 'Residencial Euroville', 'residencial-euroville', 'V1-D-517081'),
  (NULL::uuid, 'Residencial Ouro Preto', 'residencial-ouro-preto', 'V1-D-493439'),
  (NULL::uuid, 'Residencial Willy', 'residencial-willy', 'V1-D-492868'),
  (NULL::uuid, 'Sítio Guarehy', 'sitio-guarehy', 'V1-D-539590'),
  (NULL::uuid, 'Sítio Pereira Leite', 'sitio-pereira-leite', 'V1-D-538015'),
  (NULL::uuid, 'Terras do Madeira', 'terras-do-madeira', 'V1-D-517082'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-517083'),
  (NULL::uuid, 'Vila Anunciata', 'vila-anunciata', 'V1-D-517084'),
  (NULL::uuid, 'Vila Appia Antica', 'vila-appia-antica', 'V1-D-517085'),
  (NULL::uuid, 'Vila Artem', 'vila-artem', 'V1-D-517086'),
  (NULL::uuid, 'Vila Balog', 'vila-balog', 'V1-D-517087'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-517088'),
  (NULL::uuid, 'Vila Bolivar', 'vila-bolivar', 'V1-D-517089'),
  (NULL::uuid, 'Vila Caldas', 'vila-caldas', 'V1-D-517090'),
  (NULL::uuid, 'Vila Capriotti', 'vila-capriotti', 'V1-D-517091'),
  (NULL::uuid, 'Vila Clara', 'vila-clara', 'V1-D-517092'),
  (NULL::uuid, 'Vila Conquista', 'vila-conquista', 'V1-D-517093'),
  (NULL::uuid, 'Vila Creti', 'vila-creti', 'V1-D-517094'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-550728'),
  (NULL::uuid, 'Vila Dirce', 'vila-dirce', 'V1-D-517096'),
  (NULL::uuid, 'Vila Diva', 'vila-diva', 'V1-D-517097'),
  (NULL::uuid, 'Vila Ema', 'vila-ema', 'V1-D-517099'),
  (NULL::uuid, 'Vila Ester', 'vila-ester', 'V1-D-517100'),
  (NULL::uuid, 'Vila Freitas', 'vila-freitas', 'V1-D-517101'),
  (NULL::uuid, 'Vila Gobbi', 'vila-gobbi', 'V1-D-517102'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-517103'),
  (NULL::uuid, 'Vila Gustavo Correia', 'vila-gustavo-correia', 'V1-D-517104'),
  (NULL::uuid, 'Vila Helemar', 'vila-helemar', 'V1-D-517105'),
  (NULL::uuid, 'Vila Iza', 'vila-iza', 'V1-D-517106'),
  (NULL::uuid, 'Vila Janete', 'vila-janete', 'V1-D-517107'),
  (NULL::uuid, 'Vila Jataí', 'vila-jatai', 'V1-D-1557204'),
  (NULL::uuid, 'Vila Jussara', 'vila-jussara', 'V1-D-517108'),
  (NULL::uuid, 'Vila Leopoldo', 'vila-leopoldo', 'V1-D-517109'),
  (NULL::uuid, 'Vila Lisboa', 'vila-lisboa', 'V1-D-517110'),
  (NULL::uuid, 'Vila Lourdes', 'vila-lourdes', 'V1-D-517111'),
  (NULL::uuid, 'Vila Marcondes', 'vila-marcondes', 'V1-D-517112'),
  (NULL::uuid, 'Vila Margarida', 'vila-margarida', 'V1-D-517113'),
  (NULL::uuid, 'Vila Maria Helena', 'vila-maria-helena', 'V1-D-517114'),
  (NULL::uuid, 'Vila Martins', 'vila-martins', 'V1-D-517115'),
  (NULL::uuid, 'Vila Menk', 'vila-menk', 'V1-D-517116'),
  (NULL::uuid, 'Vila Mercês', 'vila-merces', 'V1-D-517117'),
  (NULL::uuid, 'Vila Mor', 'vila-mor', 'V1-D-517118'),
  (NULL::uuid, 'Vila Municipal', 'vila-municipal', 'V1-D-517119'),
  (NULL::uuid, 'Vila Nossa Senhora Aparecida', 'vila-nossa-senhora-aparecida', 'V1-D-517120'),
  (NULL::uuid, 'Vila Odete', 'vila-odete', 'V1-D-517122'),
  (NULL::uuid, 'Vila Olivina', 'vila-olivina', 'V1-D-517123'),
  (NULL::uuid, 'Vila Quintino', 'vila-quintino', 'V1-D-517124'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-517125'),
  (NULL::uuid, 'Vila Santa Lúcia', 'vila-santa-lucia', 'V1-D-517126'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-517127'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-517128'),
  (NULL::uuid, 'Vila Silva Ribeiro', 'vila-silva-ribeiro', 'V1-D-517131'),
  (NULL::uuid, 'Vila Silviânia', 'vila-silviania', 'V1-D-517134'),
  (NULL::uuid, 'Vila Sul Americana', 'vila-sul-americana', 'V1-D-517135'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-517129'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-517130'),
  (NULL::uuid, 'Vila Tambory', 'vila-tambory', 'V1-D-517136'),
  (NULL::uuid, 'Vila Teresa', 'vila-teresa', 'V1-D-517137'),
  (NULL::uuid, 'Vila Terezinha', 'vila-terezinha', 'V1-D-517138'),
  (NULL::uuid, 'Vila Três Irmãos', 'vila-tres-irmaos', 'V1-D-517139'),
  (NULL::uuid, 'Vila Velha', 'vila-velha', 'V1-D-493438'),
  (NULL::uuid, 'Vila Veloso', 'vila-veloso', 'V1-D-517140'),
  (NULL::uuid, 'Vila da Oportunidade', 'vila-da-oportunidade', 'V1-D-517095'),
  (NULL::uuid, 'Vila dos Andrades', 'vila-dos-andrades', 'V1-D-517098'),
  (NULL::uuid, 'Vilarejo', 'vilarejo', 'V1-D-517141'),
  (NULL::uuid, 'Águas da Fazendinha', 'aguas-da-fazendinha', 'V1-D-551020')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cardoso/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cardoso', 'SP', 'cardoso', 'V1-C-109046', 3510708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535720'),
  (NULL::uuid, 'Vila Alves', 'vila-alves', 'V1-D-534557')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Casa Branca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Casa Branca', 'SP', 'casa-branca', 'V1-C-109049', 3510807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534178'),
  (NULL::uuid, 'Jardim Coesa', 'jardim-coesa', 'V1-D-491589')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cássia dos Coqueiros/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cássia dos Coqueiros', 'SP', 'cassia-dos-coqueiros', 'V1-C-109050', 3510906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537553')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3510906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Castilho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Castilho', 'SP', 'castilho', 'V1-C-109051', 3511003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535808')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Catanduva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Catanduva', 'SP', 'catanduva', 'V1-C-109052', 3511102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agrícola', 'agricola', 'V1-D-550605'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517142'),
  (NULL::uuid, 'Conjunto  Habitacional Vereador Lucio Cacciari', 'conjunto-habitacional-vereador-lucio-cacciari', 'V1-D-530667'),
  (NULL::uuid, 'Conjunto Habitacional Carlos Alberto Magalhães', 'conjunto-habitacional-carlos-alberto-magalhaes', 'V1-D-517143'),
  (NULL::uuid, 'Conjunto Habitacional Comendador José A Borelli', 'conjunto-habitacional-comendador-jose-a-borelli', 'V1-D-517144'),
  (NULL::uuid, 'Conjunto Habitacional Deputado Antônio Mastrocola', 'conjunto-habitacional-deputado-antonio-mastrocola', 'V1-D-517145'),
  (NULL::uuid, 'Conjunto Habitacional Dona Júlia B Caparroz', 'conjunto-habitacional-dona-julia-b-caparroz', 'V1-D-517146'),
  (NULL::uuid, 'Conjunto Habitacional Euclides Figueiredo', 'conjunto-habitacional-euclides-figueiredo', 'V1-D-517147'),
  (NULL::uuid, 'Conjunto Habitacional Gabriel Hernandez', 'conjunto-habitacional-gabriel-hernandez', 'V1-D-517148'),
  (NULL::uuid, 'Conjunto Habitacional Giuseppe Spina', 'conjunto-habitacional-giuseppe-spina', 'V1-D-554175'),
  (NULL::uuid, 'Conjunto Habitacional Orlando Facci', 'conjunto-habitacional-orlando-facci', 'V1-D-517149'),
  (NULL::uuid, 'Conjunto Habitacional Pedro Luis Boso', 'conjunto-habitacional-pedro-luis-boso', 'V1-D-530695'),
  (NULL::uuid, 'Conjunto Habitacional Prefeito João Righini', 'conjunto-habitacional-prefeito-joao-righini', 'V1-D-517150'),
  (NULL::uuid, 'Conjunto Habitacional Prefeito Pedro Nechar', 'conjunto-habitacional-prefeito-pedro-nechar', 'V1-D-517151'),
  (NULL::uuid, 'Conjunto Polo Comercial e Industrial Giordano Mestrinelli', 'conjunto-polo-comercial-e-industrial-giordano-mestrinelli', 'V1-D-517152'),
  (NULL::uuid, 'Conjunto Residencial Anuar Pacha', 'conjunto-residencial-anuar-pacha', 'V1-D-530663'),
  (NULL::uuid, 'Distrito Industrial Antônio Zácaro', 'distrito-industrial-antonio-zacaro', 'V1-D-517153'),
  (NULL::uuid, 'Distrito Industrial José Antônio Boso', 'distrito-industrial-jose-antonio-boso', 'V1-D-517154'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-517155'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-517156'),
  (NULL::uuid, 'Jardim Alpino', 'jardim-alpino', 'V1-D-517157'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-517158'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-517160'),
  (NULL::uuid, 'Jardim Amêndola', 'jardim-amendola', 'V1-D-517159'),
  (NULL::uuid, 'Jardim Augusta', 'jardim-augusta', 'V1-D-517161'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-517162'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-517163'),
  (NULL::uuid, 'Jardim Caparroz', 'jardim-caparroz', 'V1-D-517164'),
  (NULL::uuid, 'Jardim Clélia', 'jardim-clelia', 'V1-D-517165'),
  (NULL::uuid, 'Jardim Del Rey', 'jardim-del-rey', 'V1-D-517167'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-549754'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-517172'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-517173'),
  (NULL::uuid, 'Jardim Glória II', 'jardim-gloria-ii', 'V1-D-517174'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-517175'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-517176'),
  (NULL::uuid, 'Jardim Irradiação', 'jardim-irradiacao', 'V1-D-517177'),
  (NULL::uuid, 'Jardim Monte Líbano', 'jardim-monte-libano', 'V1-D-517178'),
  (NULL::uuid, 'Jardim Nova Catanduva', 'jardim-nova-catanduva', 'V1-D-517179'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-517180'),
  (NULL::uuid, 'Jardim Pedro Borgoni', 'jardim-pedro-borgoni', 'V1-D-517181'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-517182'),
  (NULL::uuid, 'Jardim Residencial Chiodini', 'jardim-residencial-chiodini', 'V1-D-517183'),
  (NULL::uuid, 'Jardim Residencial Diolfen Martani', 'jardim-residencial-diolfen-martani', 'V1-D-517184'),
  (NULL::uuid, 'Jardim Salles', 'jardim-salles', 'V1-D-517185'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-517186'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-517187'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-517188'),
  (NULL::uuid, 'Jardim Shangri-lá', 'jardim-shangri-la', 'V1-D-517190'),
  (NULL::uuid, 'Jardim Soto', 'jardim-soto', 'V1-D-517191'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-517189'),
  (NULL::uuid, 'Jardim Vertoni', 'jardim-vertoni', 'V1-D-517192'),
  (NULL::uuid, 'Jardim da Torre', 'jardim-da-torre', 'V1-D-517166'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-517168'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-517169'),
  (NULL::uuid, 'Jardim dos Coqueiros', 'jardim-dos-coqueiros', 'V1-D-517170'),
  (NULL::uuid, 'Jardim dos Coqueiros II', 'jardim-dos-coqueiros-ii', 'V1-D-517171'),
  (NULL::uuid, 'Loteamento Altos do Higienópolis', 'loteamento-altos-do-higienopolis', 'V1-D-517193'),
  (NULL::uuid, 'Loteamento Antônio M Carvalho', 'loteamento-antonio-m-carvalho', 'V1-D-517194'),
  (NULL::uuid, 'Loteamento Bom Pastor', 'loteamento-bom-pastor', 'V1-D-517195'),
  (NULL::uuid, 'Loteamento Cerradinho', 'loteamento-cerradinho', 'V1-D-517196'),
  (NULL::uuid, 'Loteamento Cidade Jardim', 'loteamento-cidade-jardim', 'V1-D-530687'),
  (NULL::uuid, 'Loteamento Colina do Sol', 'loteamento-colina-do-sol', 'V1-D-517197'),
  (NULL::uuid, 'Loteamento Conjunto Habitacional Comendador Theodoro Rosa Filho', 'loteamento-conjunto-habitacional-comendador-theodoro-rosa-filho', 'V1-D-530830'),
  (NULL::uuid, 'Loteamento Jorge Mauad', 'loteamento-jorge-mauad', 'V1-D-517198'),
  (NULL::uuid, 'Loteamento Miguel Elias', 'loteamento-miguel-elias', 'V1-D-517199'),
  (NULL::uuid, 'Loteamento Morada dos Executivos', 'loteamento-morada-dos-executivos', 'V1-D-517200'),
  (NULL::uuid, 'Loteamento Morada dos Pássaros', 'loteamento-morada-dos-passaros', 'V1-D-517201'),
  (NULL::uuid, 'Loteamento Nações Unidas', 'loteamento-nacoes-unidas', 'V1-D-517202'),
  (NULL::uuid, 'Loteamento Parque José Cury', 'loteamento-parque-jose-cury', 'V1-D-553498'),
  (NULL::uuid, 'Loteamento Residencial Isabella', 'loteamento-residencial-isabella', 'V1-D-530666'),
  (NULL::uuid, 'Loteamento Solo Sagrado', 'loteamento-solo-sagrado', 'V1-D-517204'),
  (NULL::uuid, 'Loteamento São Pedro', 'loteamento-sao-pedro', 'V1-D-517203'),
  (NULL::uuid, 'Parque Glória I', 'parque-gloria-i', 'V1-D-517205'),
  (NULL::uuid, 'Parque Glória II', 'parque-gloria-ii', 'V1-D-517206'),
  (NULL::uuid, 'Parque Glória III', 'parque-gloria-iii', 'V1-D-517207'),
  (NULL::uuid, 'Parque Glória IV', 'parque-gloria-iv', 'V1-D-517208'),
  (NULL::uuid, 'Parque Glória V', 'parque-gloria-v', 'V1-D-517209'),
  (NULL::uuid, 'Parque Glória VI', 'parque-gloria-vi', 'V1-D-530665'),
  (NULL::uuid, 'Parque Ipiranga', 'parque-ipiranga', 'V1-D-517210'),
  (NULL::uuid, 'Parque Iracema', 'parque-iracema', 'V1-D-517211'),
  (NULL::uuid, 'Parque Joaquim Lopes', 'parque-joaquim-lopes', 'V1-D-517212'),
  (NULL::uuid, 'Parque Residencial Agudo Romão', 'parque-residencial-agudo-romao', 'V1-D-517213'),
  (NULL::uuid, 'Parque Residencial Agudo Romão II', 'parque-residencial-agudo-romao-ii', 'V1-D-530681'),
  (NULL::uuid, 'Parque Residencial Comendador João Amêndola', 'parque-residencial-comendador-joao-amendola', 'V1-D-517214'),
  (NULL::uuid, 'Parque Residencial Flamingo', 'parque-residencial-flamingo', 'V1-D-517215'),
  (NULL::uuid, 'Parque Residencial Maria L P Faria', 'parque-residencial-maria-l-p-faria', 'V1-D-517216'),
  (NULL::uuid, 'Parque Residencial Paraíso', 'parque-residencial-paraiso', 'V1-D-517217'),
  (NULL::uuid, 'Parque Residencial Santa Paula', 'parque-residencial-santa-paula', 'V1-D-517218'),
  (NULL::uuid, 'Polo Comercial Industrial Raul de Carvalho', 'polo-comercial-industrial-raul-de-carvalho', 'V1-D-530831'),
  (NULL::uuid, 'Pólo Industrial Pedro Luís Boso', 'polo-industrial-pedro-luis-boso', 'V1-D-530669'),
  (NULL::uuid, 'Quilômetro Sete', 'quilometro-sete', 'V1-D-550604'),
  (NULL::uuid, 'Residencial Acapulco', 'residencial-acapulco', 'V1-D-555220'),
  (NULL::uuid, 'Residencial Comendador Pedro Monteleone', 'residencial-comendador-pedro-monteleone', 'V1-D-517219'),
  (NULL::uuid, 'Residencial Granville', 'residencial-granville', 'V1-D-517220'),
  (NULL::uuid, 'Residencial Granville II', 'residencial-granville-ii', 'V1-D-517221'),
  (NULL::uuid, 'Residencial Juliatti Carvalho', 'residencial-juliatti-carvalho', 'V1-D-530671'),
  (NULL::uuid, 'Residencial Júlia Caparroz', 'residencial-julia-caparroz', 'V1-D-517222'),
  (NULL::uuid, 'Residencial Lluminar', 'residencial-lluminar', 'V1-D-554176'),
  (NULL::uuid, 'Residencial Lunardelli', 'residencial-lunardelli', 'V1-D-517223'),
  (NULL::uuid, 'Residencial Moreschi', 'residencial-moreschi', 'V1-D-543697'),
  (NULL::uuid, 'Residencial Novo Tarraf', 'residencial-novo-tarraf', 'V1-D-517224'),
  (NULL::uuid, 'Residencial Primavera', 'residencial-primavera', 'V1-D-517225'),
  (NULL::uuid, 'Residencial San Remo', 'residencial-san-remo', 'V1-D-517226'),
  (NULL::uuid, 'Residencial Sebastião Moraes', 'residencial-sebastiao-moraes', 'V1-D-530672'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-517227'),
  (NULL::uuid, 'Vila Alexandria', 'vila-alexandria', 'V1-D-517228'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-517229'),
  (NULL::uuid, 'Vila Celso Mauad', 'vila-celso-mauad', 'V1-D-517230'),
  (NULL::uuid, 'Vila Dona Engracia Agudo Romão', 'vila-dona-engracia-agudo-romao', 'V1-D-517232'),
  (NULL::uuid, 'Vila Guzzo', 'vila-guzzo', 'V1-D-517233'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-517234'),
  (NULL::uuid, 'Vila Juca Pedro', 'vila-juca-pedro', 'V1-D-517235'),
  (NULL::uuid, 'Vila Maria Jorge', 'vila-maria-jorge', 'V1-D-517236'),
  (NULL::uuid, 'Vila Motta', 'vila-motta', 'V1-D-517237'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-517238'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-517239'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-517240'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-517242'),
  (NULL::uuid, 'Vila de Roses', 'vila-de-roses', 'V1-D-517231')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Catiguá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Catiguá', 'SP', 'catigua', 'V1-C-109053', 3511201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535789')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cedral/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cedral', 'SP', 'cedral', 'V1-C-109056', 3511300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535721'),
  (NULL::uuid, 'Estância Bortoluzzo', 'estancia-bortoluzzo', 'V1-D-491590')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cerqueira César/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cerqueira César', 'SP', 'cerqueira-cesar', 'V1-C-109057', 3511409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535832')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cerquilho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cerquilho', 'SP', 'cerquilho', 'V1-C-109058', 3511508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'CECAP', 'cecap', 'V1-D-556723'),
  (NULL::uuid, 'Capoava', 'capoava', 'V1-D-556722'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530758'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-556724'),
  (NULL::uuid, 'Di Napoli', 'di-napoli', 'V1-D-491897'),
  (NULL::uuid, 'Galo de Ouro', 'galo-de-ouro', 'V1-D-494619'),
  (NULL::uuid, 'Jardim Aliança', 'jardim-alianca', 'V1-D-556733'),
  (NULL::uuid, 'Jardim Bella Vista', 'jardim-bella-vista', 'V1-D-556734'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-491019'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-556735'),
  (NULL::uuid, 'Jardim Portal Pilares', 'jardim-portal-pilares', 'V1-D-492124'),
  (NULL::uuid, 'Nova Cerquilho', 'nova-cerquilho', 'V1-D-556737'),
  (NULL::uuid, 'Recanto da Colina', 'recanto-da-colina', 'V1-D-556725'),
  (NULL::uuid, 'Recanto das Rosas I', 'recanto-das-rosas-i', 'V1-D-556740'),
  (NULL::uuid, 'Recanto do Sol', 'recanto-do-sol', 'V1-D-556741'),
  (NULL::uuid, 'Residencial Domingos Grechi', 'residencial-domingos-grechi', 'V1-D-556731'),
  (NULL::uuid, 'Residencial Flamboyant', 'residencial-flamboyant', 'V1-D-556726'),
  (NULL::uuid, 'Residencial Forte Ville I', 'residencial-forte-ville-i', 'V1-D-556732'),
  (NULL::uuid, 'Residencial Green Valley', 'residencial-green-valley', 'V1-D-556728'),
  (NULL::uuid, 'Residencial Módena', 'residencial-modena', 'V1-D-556736'),
  (NULL::uuid, 'Residencial Paradiso', 'residencial-paradiso', 'V1-D-556729'),
  (NULL::uuid, 'Residencial Parque Alvorada', 'residencial-parque-alvorada', 'V1-D-556738'),
  (NULL::uuid, 'Residencial Parque Árvores', 'residencial-parque-arvores', 'V1-D-492125'),
  (NULL::uuid, 'Residencial Real Parque', 'residencial-real-parque', 'V1-D-556739'),
  (NULL::uuid, 'Residencial Sebastiani', 'residencial-sebastiani', 'V1-D-556742'),
  (NULL::uuid, 'Residencial Vitória II', 'residencial-vitoria-ii', 'V1-D-556743'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-556744'),
  (NULL::uuid, 'Village San Raphael', 'village-san-raphael', 'V1-D-556730'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490658')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cesário Lange/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cesário Lange', 'SP', 'cesario-lange', 'V1-C-109059', 3511607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535590'),
  (NULL::uuid, 'Distrito Fazenda Velha', 'distrito-fazenda-velha', 'V1-D-548621'),
  (NULL::uuid, 'Fazenda Velha', 'fazenda-velha', 'V1-D-537758'),
  (NULL::uuid, 'Passa Três', 'passa-tres', 'V1-D-556256'),
  (NULL::uuid, 'Turvo', 'turvo', 'V1-D-537632')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Charqueada/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Charqueada', 'SP', 'charqueada', 'V1-C-109061', 3511706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535636'),
  (NULL::uuid, 'Córrego da Onça', 'corrego-da-onca', 'V1-D-490625'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-490947'),
  (NULL::uuid, 'Paraisolândia', 'paraisolandia', 'V1-D-537643'),
  (NULL::uuid, 'Recanto Nobre', 'recanto-nobre', 'V1-D-490946'),
  (NULL::uuid, 'Recreio', 'recreio', 'V1-D-537638'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-537644'),
  (NULL::uuid, 'Serra Azul II', 'serra-azul-ii', 'V1-D-490676')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Clementina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Clementina', 'SP', 'clementina', 'V1-C-109065', 3511904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535809')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3511904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Colina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Colina', 'SP', 'colina', 'V1-C-109067', 3512001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537554')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Colômbia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Colômbia', 'SP', 'colombia', 'V1-C-109068', 3512100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535801'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-553171')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Conchal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Conchal', 'SP', 'conchal', 'V1-C-109070', 3512209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535637'),
  (NULL::uuid, 'Martinho Prado', 'martinho-prado', 'V1-D-493047'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492518')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Conchas/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Conchas', 'SP', 'conchas', 'V1-C-109071', 3512308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535599'),
  (NULL::uuid, 'Santo Antônio', 'santo-antonio', 'V1-D-556094'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-492372')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cordeirópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cordeirópolis', 'SP', 'cordeiropolis', 'V1-C-109072', 3512407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535638')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coroados/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coroados', 'SP', 'coroados', 'V1-C-109073', 3512506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535810')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coronel Macedo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coronel Macedo', 'SP', 'coronel-macedo', 'V1-C-109075', 3512605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535600')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Corumbataí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Corumbataí', 'SP', 'corumbatai', 'V1-C-109078', 3512704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535639')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cosmópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cosmópolis', 'SP', 'cosmopolis', 'V1-C-109079', 3512803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista IV', 'bela-vista-iv', 'V1-D-492053'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535558'),
  (NULL::uuid, 'Chácara Recreio Uirapuru', 'chacara-recreio-uirapuru', 'V1-D-493100'),
  (NULL::uuid, 'Ext. Estudante Exper. Sercicultura', 'ext-estudante-exper-sercicultura', 'V1-D-491831'),
  (NULL::uuid, 'Itapavussu', 'itapavussu', 'V1-D-494354'),
  (NULL::uuid, 'Jardim Beto Spana', 'jardim-beto-spana', 'V1-D-491132'),
  (NULL::uuid, 'Jardim Lourdes', 'jardim-lourdes', 'V1-D-493585'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-490653'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-494353'),
  (NULL::uuid, 'Parque Residencial Rosamélia', 'parque-residencial-rosamelia', 'V1-D-1560449'),
  (NULL::uuid, 'Parque San Giovani', 'parque-san-giovani', 'V1-D-492052'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-1560447'),
  (NULL::uuid, 'Recanto Novo Cosmópolis', 'recanto-novo-cosmopolis', 'V1-D-491990'),
  (NULL::uuid, 'Residencial Cidade Jardim', 'residencial-cidade-jardim', 'V1-D-1560446'),
  (NULL::uuid, 'Vila José Kalil Aun', 'vila-jose-kalil-aun', 'V1-D-1560448')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cosmorama/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cosmorama', 'SP', 'cosmorama', 'V1-C-109080', 3512902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535722')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3512902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cotia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cotia', 'SP', 'cotia', 'V1-C-109082', 3513009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Algarve', 'algarve', 'V1-D-529169'),
  (NULL::uuid, 'Altos de Caucaia (Caucaia do Alto)', 'altos-de-caucaia-caucaia-do-alto', 'V1-D-517244'),
  (NULL::uuid, 'Avelino Pires de Oliveira', 'avelino-pires-de-oliveira', 'V1-D-529355'),
  (NULL::uuid, 'Bairro da Capelinha', 'bairro-da-capelinha', 'V1-D-551174'),
  (NULL::uuid, 'Bairro das Brotas', 'bairro-das-brotas', 'V1-D-554936'),
  (NULL::uuid, 'Bairro das Graças', 'bairro-das-gracas', 'V1-D-531037'),
  (NULL::uuid, 'Bairro do Ribeirão', 'bairro-do-ribeirao', 'V1-D-551995'),
  (NULL::uuid, 'Bairro do Tijuco Preto', 'bairro-do-tijuco-preto', 'V1-D-543155'),
  (NULL::uuid, 'Bairro dos Neves', 'bairro-dos-neves', 'V1-D-552832'),
  (NULL::uuid, 'Bairro dos Pereiras', 'bairro-dos-pereiras', 'V1-D-517361'),
  (NULL::uuid, 'Bosque do Vianna', 'bosque-do-vianna', 'V1-D-517245'),
  (NULL::uuid, 'Boulevard Granja Viana', 'boulevard-granja-viana', 'V1-D-493437'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-517246'),
  (NULL::uuid, 'Caminho das Artes', 'caminho-das-artes', 'V1-D-493379'),
  (NULL::uuid, 'Caminho do Sol', 'caminho-do-sol', 'V1-D-517248'),
  (NULL::uuid, 'Capuava', 'capuava', 'V1-D-493405'),
  (NULL::uuid, 'Caputera', 'caputera', 'V1-D-517249'),
  (NULL::uuid, 'Centreville', 'centreville', 'V1-D-517250'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517251'),
  (NULL::uuid, 'Centro (Caucaia do Alto)', 'centro-caucaia-do-alto', 'V1-D-517252'),
  (NULL::uuid, 'Chácara Canta Galo', 'chacara-canta-galo', 'V1-D-517253'),
  (NULL::uuid, 'Chácara Eliana', 'chacara-eliana', 'V1-D-529357'),
  (NULL::uuid, 'Chácara Granja Velha', 'chacara-granja-velha', 'V1-D-529192'),
  (NULL::uuid, 'Chácara Nossa Senhora de Fátima', 'chacara-nossa-senhora-de-fatima', 'V1-D-529360'),
  (NULL::uuid, 'Chácara Nossa Senhora de Fátima Taboleiro Verde', 'chacara-nossa-senhora-de-fatima-taboleiro-verde', 'V1-D-529211'),
  (NULL::uuid, 'Chácara Ondas Verdes', 'chacara-ondas-verdes', 'V1-D-529180'),
  (NULL::uuid, 'Chácara Pavoeiro', 'chacara-pavoeiro', 'V1-D-1557684'),
  (NULL::uuid, 'Chácara Progresso', 'chacara-progresso', 'V1-D-529170'),
  (NULL::uuid, 'Chácara Real (Caucaia do Alto)', 'chacara-real-caucaia-do-alto', 'V1-D-517255'),
  (NULL::uuid, 'Chácara Recanto', 'chacara-recanto', 'V1-D-529351'),
  (NULL::uuid, 'Chácara Recanto Verde', 'chacara-recanto-verde', 'V1-D-529160'),
  (NULL::uuid, 'Chácara Remanso (Caucaia do Alto)', 'chacara-remanso-caucaia-do-alto', 'V1-D-517256'),
  (NULL::uuid, 'Chácara Represinha', 'chacara-represinha', 'V1-D-529158'),
  (NULL::uuid, 'Chácara Rincão', 'chacara-rincao', 'V1-D-517257'),
  (NULL::uuid, 'Chácara Roselândia', 'chacara-roselandia', 'V1-D-517258'),
  (NULL::uuid, 'Chácara Santa Maria', 'chacara-santa-maria', 'V1-D-517259'),
  (NULL::uuid, 'Chácara Santa Rosa', 'chacara-santa-rosa', 'V1-D-517260'),
  (NULL::uuid, 'Chácara São José', 'chacara-sao-jose', 'V1-D-529181'),
  (NULL::uuid, 'Chácara Tropical (Caucaia do Alto)', 'chacara-tropical-caucaia-do-alto', 'V1-D-517261'),
  (NULL::uuid, 'Chácara Vista Alegre', 'chacara-vista-alegre', 'V1-D-517262'),
  (NULL::uuid, 'Chácara das Rosas', 'chacara-das-rosas', 'V1-D-529167'),
  (NULL::uuid, 'Chácara do Refúgio', 'chacara-do-refugio', 'V1-D-495221'),
  (NULL::uuid, 'Chácaras São Carlos', 'chacaras-sao-carlos', 'V1-D-553850'),
  (NULL::uuid, 'Chácaras dos Lagos', 'chacaras-dos-lagos', 'V1-D-529356'),
  (NULL::uuid, 'Colina (Caucaia do Alto)', 'colina-caucaia-do-alto', 'V1-D-529212'),
  (NULL::uuid, 'Colinas de Cotia', 'colinas-de-cotia', 'V1-D-517263'),
  (NULL::uuid, 'Colinas de São Fernando', 'colinas-de-sao-fernando', 'V1-D-529343'),
  (NULL::uuid, 'Colonial Village (Caucaia do Alto)', 'colonial-village-caucaia-do-alto', 'V1-D-529345'),
  (NULL::uuid, 'Condomínio Arvoretto', 'condominio-arvoretto', 'V1-D-493380'),
  (NULL::uuid, 'Condomínio Granja Colonial', 'condominio-granja-colonial', 'V1-D-529358'),
  (NULL::uuid, 'Condomínio Vila Espanha', 'condominio-vila-espanha', 'V1-D-493374'),
  (NULL::uuid, 'Condomínio das Graças', 'condominio-das-gracas', 'V1-D-529359'),
  (NULL::uuid, 'Do Apache', 'do-apache', 'V1-D-538053'),
  (NULL::uuid, 'Do Cruzeirão (Caucaia do Alto)', 'do-cruzeirao-caucaia-do-alto', 'V1-D-555307'),
  (NULL::uuid, 'Esmeralda Park (Caucaia do Alto)', 'esmeralda-park-caucaia-do-alto', 'V1-D-517264'),
  (NULL::uuid, 'Flores do Aguassaí', 'flores-do-aguassai', 'V1-D-492395'),
  (NULL::uuid, 'Furquim', 'furquim', 'V1-D-517265'),
  (NULL::uuid, 'Gramado', 'gramado', 'V1-D-517266'),
  (NULL::uuid, 'Granja Caiapiá', 'granja-caiapia', 'V1-D-529168'),
  (NULL::uuid, 'Granja Carneiro Viana', 'granja-carneiro-viana', 'V1-D-530340'),
  (NULL::uuid, 'Granja Carolina', 'granja-carolina', 'V1-D-517267'),
  (NULL::uuid, 'Granja Clotilde', 'granja-clotilde', 'V1-D-517268'),
  (NULL::uuid, 'Granja Viana', 'granja-viana', 'V1-D-517269'),
  (NULL::uuid, 'Granja Viana II', 'granja-viana-ii', 'V1-D-517270'),
  (NULL::uuid, 'Green Ville', 'green-ville', 'V1-D-493378'),
  (NULL::uuid, 'Haras Bela Vista', 'haras-bela-vista', 'V1-D-493443'),
  (NULL::uuid, 'Haras Guancan', 'haras-guancan', 'V1-D-492873'),
  (NULL::uuid, 'Haras Santa Bárbara', 'haras-santa-barbara', 'V1-D-517271'),
  (NULL::uuid, 'Horizontal Park', 'horizontal-park', 'V1-D-517272'),
  (NULL::uuid, 'Jardim Acoty', 'jardim-acoty', 'V1-D-530724'),
  (NULL::uuid, 'Jardim Adelina', 'jardim-adelina', 'V1-D-517273'),
  (NULL::uuid, 'Jardim Ana Cristina (Caucaia do Alto)', 'jardim-ana-cristina-caucaia-do-alto', 'V1-D-517274'),
  (NULL::uuid, 'Jardim Araruama', 'jardim-araruama', 'V1-D-517275'),
  (NULL::uuid, 'Jardim Arco-Íris', 'jardim-arco-iris', 'V1-D-517276'),
  (NULL::uuid, 'Jardim Atalaia', 'jardim-atalaia', 'V1-D-517277'),
  (NULL::uuid, 'Jardim Barbacena', 'jardim-barbacena', 'V1-D-517278'),
  (NULL::uuid, 'Jardim Barro Branco', 'jardim-barro-branco', 'V1-D-517279'),
  (NULL::uuid, 'Jardim Belizário', 'jardim-belizario', 'V1-D-517280'),
  (NULL::uuid, 'Jardim Caiapia', 'jardim-caiapia', 'V1-D-517281'),
  (NULL::uuid, 'Jardim Carmel', 'jardim-carmel', 'V1-D-517282'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-517283'),
  (NULL::uuid, 'Jardim Cláudio', 'jardim-claudio', 'V1-D-517284'),
  (NULL::uuid, 'Jardim Colibri', 'jardim-colibri', 'V1-D-517285'),
  (NULL::uuid, 'Jardim Cotia', 'jardim-cotia', 'V1-D-517286'),
  (NULL::uuid, 'Jardim Dinorah', 'jardim-dinorah', 'V1-D-517290'),
  (NULL::uuid, 'Jardim Eliane', 'jardim-eliane', 'V1-D-517294'),
  (NULL::uuid, 'Jardim Elias', 'jardim-elias', 'V1-D-517295'),
  (NULL::uuid, 'Jardim Empirio', 'jardim-empirio', 'V1-D-517296'),
  (NULL::uuid, 'Jardim Estela Mari', 'jardim-estela-mari', 'V1-D-517297'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-493436'),
  (NULL::uuid, 'Jardim Fontana', 'jardim-fontana', 'V1-D-517298'),
  (NULL::uuid, 'Jardim Glória', 'jardim-gloria', 'V1-D-529176'),
  (NULL::uuid, 'Jardim Gramado II', 'jardim-gramado-ii', 'V1-D-529193'),
  (NULL::uuid, 'Jardim Guerreiro', 'jardim-guerreiro', 'V1-D-517299'),
  (NULL::uuid, 'Jardim Honória', 'jardim-honoria', 'V1-D-529213'),
  (NULL::uuid, 'Jardim Ipês', 'jardim-ipes', 'V1-D-529364'),
  (NULL::uuid, 'Jardim Japão (Caucaia do Alto)', 'jardim-japao-caucaia-do-alto', 'V1-D-517301'),
  (NULL::uuid, 'Jardim Lambreta', 'jardim-lambreta', 'V1-D-517302'),
  (NULL::uuid, 'Jardim Lavapes das Graças', 'jardim-lavapes-das-gracas', 'V1-D-517303'),
  (NULL::uuid, 'Jardim Leonor', 'jardim-leonor', 'V1-D-517304'),
  (NULL::uuid, 'Jardim Lina', 'jardim-lina', 'V1-D-517305'),
  (NULL::uuid, 'Jardim Maranhão', 'jardim-maranhao', 'V1-D-529157'),
  (NULL::uuid, 'Jardim Maria Tereza', 'jardim-maria-tereza', 'V1-D-517306'),
  (NULL::uuid, 'Jardim Mediterrâneo', 'jardim-mediterraneo', 'V1-D-529174'),
  (NULL::uuid, 'Jardim Miranda', 'jardim-miranda', 'V1-D-517307'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-517308'),
  (NULL::uuid, 'Jardim Monte Verde (Caucaia do Alto)', 'jardim-monte-verde-caucaia-do-alto', 'V1-D-529346'),
  (NULL::uuid, 'Jardim Museu', 'jardim-museu', 'V1-D-529166'),
  (NULL::uuid, 'Jardim Nara Lúcia', 'jardim-nara-lucia', 'V1-D-517309'),
  (NULL::uuid, 'Jardim Nomura', 'jardim-nomura', 'V1-D-517310'),
  (NULL::uuid, 'Jardim Nossa Senhora das Graças', 'jardim-nossa-senhora-das-gracas', 'V1-D-517288'),
  (NULL::uuid, 'Jardim Nova Coimbra', 'jardim-nova-coimbra', 'V1-D-517311'),
  (NULL::uuid, 'Jardim Nova Cotia', 'jardim-nova-cotia', 'V1-D-517312'),
  (NULL::uuid, 'Jardim Nova Pacaembu', 'jardim-nova-pacaembu', 'V1-D-529161'),
  (NULL::uuid, 'Jardim Nova Vida', 'jardim-nova-vida', 'V1-D-517313'),
  (NULL::uuid, 'Jardim Paineira', 'jardim-paineira', 'V1-D-529363'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-517314'),
  (NULL::uuid, 'Jardim Passárgada I', 'jardim-passargada-i', 'V1-D-517315'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-517317'),
  (NULL::uuid, 'Jardim Pioneira', 'jardim-pioneira', 'V1-D-517318'),
  (NULL::uuid, 'Jardim Pioneiro', 'jardim-pioneiro', 'V1-D-1559776'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-543995'),
  (NULL::uuid, 'Jardim Rebelato', 'jardim-rebelato', 'V1-D-517319'),
  (NULL::uuid, 'Jardim Recanto Suave', 'jardim-recanto-suave', 'V1-D-517320'),
  (NULL::uuid, 'Jardim Rio das Pedras', 'jardim-rio-das-pedras', 'V1-D-517322'),
  (NULL::uuid, 'Jardim Rosa Azul (Caucaia do Alto)', 'jardim-rosa-azul-caucaia-do-alto', 'V1-D-517323'),
  (NULL::uuid, 'Jardim Rosalina', 'jardim-rosalina', 'V1-D-517324'),
  (NULL::uuid, 'Jardim Rosemary', 'jardim-rosemary', 'V1-D-517325'),
  (NULL::uuid, 'Jardim Sabiá', 'jardim-sabia', 'V1-D-517326'),
  (NULL::uuid, 'Jardim San Ressore (Caucaia do Alto)', 'jardim-san-ressore-caucaia-do-alto', 'V1-D-517327'),
  (NULL::uuid, 'Jardim Sandra', 'jardim-sandra', 'V1-D-517328'),
  (NULL::uuid, 'Jardim Santa Izabel', 'jardim-santa-izabel', 'V1-D-517329'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-517330'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-517331'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-517332'),
  (NULL::uuid, 'Jardim Semiramis', 'jardim-semiramis', 'V1-D-517338'),
  (NULL::uuid, 'Jardim São Luiz (Caucaia do Alto)', 'jardim-sao-luiz-caucaia-do-alto', 'V1-D-517333'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-517334'),
  (NULL::uuid, 'Jardim São Paulo II', 'jardim-sao-paulo-ii', 'V1-D-517335'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-517336'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-517337'),
  (NULL::uuid, 'Jardim Torino', 'jardim-torino', 'V1-D-530418'),
  (NULL::uuid, 'Jardim Wanda', 'jardim-wanda', 'V1-D-517339'),
  (NULL::uuid, 'Jardim da Glória', 'jardim-da-gloria', 'V1-D-517287'),
  (NULL::uuid, 'Jardim das Cerejeiras', 'jardim-das-cerejeiras', 'V1-D-535392'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-529149'),
  (NULL::uuid, 'Jardim das Graças', 'jardim-das-gracas', 'V1-D-530423'),
  (NULL::uuid, 'Jardim das Oliveiras (Caucaia do Alto)', 'jardim-das-oliveiras-caucaia-do-alto', 'V1-D-517289'),
  (NULL::uuid, 'Jardim do Engenho', 'jardim-do-engenho', 'V1-D-517291'),
  (NULL::uuid, 'Jardim do Rio Cotia', 'jardim-do-rio-cotia', 'V1-D-517321'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-517292'),
  (NULL::uuid, 'Jardim dos Pereiras (Caucaia do Alto)', 'jardim-dos-pereiras-caucaia-do-alto', 'V1-D-517293'),
  (NULL::uuid, 'Jardim Ísis', 'jardim-isis', 'V1-D-517300'),
  (NULL::uuid, 'Lageadinho', 'lageadinho', 'V1-D-517340'),
  (NULL::uuid, 'Maranhão', 'maranhao', 'V1-D-555340'),
  (NULL::uuid, 'Moinho Velho', 'moinho-velho', 'V1-D-517341'),
  (NULL::uuid, 'Morada Santa Fé', 'morada-santa-fe', 'V1-D-529164'),
  (NULL::uuid, 'Moradas da Granja', 'moradas-da-granja', 'V1-D-493434'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-517343'),
  (NULL::uuid, 'Nakamura Park', 'nakamura-park', 'V1-D-517344'),
  (NULL::uuid, 'Nativo Clube', 'nativo-clube', 'V1-D-493377'),
  (NULL::uuid, 'New Village', 'new-village', 'V1-D-493433'),
  (NULL::uuid, 'Nhambuca ( Caucaia do Alto)', 'nhambuca-caucaia-do-alto', 'V1-D-548669'),
  (NULL::uuid, 'Nova Vida', 'nova-vida', 'V1-D-529370'),
  (NULL::uuid, 'Outeiro de Passárgada', 'outeiro-de-passargada', 'V1-D-549808'),
  (NULL::uuid, 'Paisagem Casa Grande', 'paisagem-casa-grande', 'V1-D-529348'),
  (NULL::uuid, 'Paisagem Renoir', 'paisagem-renoir', 'V1-D-517345'),
  (NULL::uuid, 'Palm Hills', 'palm-hills', 'V1-D-493432'),
  (NULL::uuid, 'Palos Verdes', 'palos-verdes', 'V1-D-529165'),
  (NULL::uuid, 'Parque Alexandre', 'parque-alexandre', 'V1-D-517346'),
  (NULL::uuid, 'Parque Bahia', 'parque-bahia', 'V1-D-517347'),
  (NULL::uuid, 'Parque Dom Henrique', 'parque-dom-henrique', 'V1-D-517349'),
  (NULL::uuid, 'Parque Frondoso', 'parque-frondoso', 'V1-D-529175'),
  (NULL::uuid, 'Parque Green Village', 'parque-green-village', 'V1-D-529377'),
  (NULL::uuid, 'Parque Industrial San José', 'parque-industrial-san-jose', 'V1-D-531087'),
  (NULL::uuid, 'Parque Isaac Pires', 'parque-isaac-pires', 'V1-D-517350'),
  (NULL::uuid, 'Parque Miguel Mirizola', 'parque-miguel-mirizola', 'V1-D-517351'),
  (NULL::uuid, 'Parque Mirante da Mata', 'parque-mirante-da-mata', 'V1-D-517352'),
  (NULL::uuid, 'Parque Monjolo', 'parque-monjolo', 'V1-D-517353'),
  (NULL::uuid, 'Parque Paulistano', 'parque-paulistano', 'V1-D-517354'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-493442'),
  (NULL::uuid, 'Parque Realeza', 'parque-realeza', 'V1-D-529183'),
  (NULL::uuid, 'Parque Renção', 'parque-rencao', 'V1-D-494252'),
  (NULL::uuid, 'Parque Rincão', 'parque-rincao', 'V1-D-517355'),
  (NULL::uuid, 'Parque Rizzo', 'parque-rizzo', 'V1-D-529151'),
  (NULL::uuid, 'Parque Rizzo II', 'parque-rizzo-ii', 'V1-D-517356'),
  (NULL::uuid, 'Parque Santa Rita de Cássia', 'parque-santa-rita-de-cassia', 'V1-D-517357'),
  (NULL::uuid, 'Parque Silvino Pereira', 'parque-silvino-pereira', 'V1-D-529353'),
  (NULL::uuid, 'Parque São George', 'parque-sao-george', 'V1-D-517358'),
  (NULL::uuid, 'Parque São Paulo', 'parque-sao-paulo', 'V1-D-529184'),
  (NULL::uuid, 'Parque Turiguara', 'parque-turiguara', 'V1-D-517359'),
  (NULL::uuid, 'Parque das Rosas', 'parque-das-rosas', 'V1-D-517348'),
  (NULL::uuid, 'Parque dos Manacás', 'parque-dos-manacas', 'V1-D-548992'),
  (NULL::uuid, 'Pedras', 'pedras', 'V1-D-517360'),
  (NULL::uuid, 'Petit Village', 'petit-village', 'V1-D-529173'),
  (NULL::uuid, 'Pinheiros Tênis Village', 'pinheiros-tenis-village', 'V1-D-529349'),
  (NULL::uuid, 'Pinus Park', 'pinus-park', 'V1-D-517362'),
  (NULL::uuid, 'Pitas', 'pitas', 'V1-D-517363'),
  (NULL::uuid, 'Planalto (Caucaia do Alto)', 'planalto-caucaia-do-alto', 'V1-D-517364'),
  (NULL::uuid, 'Portal Roselândia', 'portal-roselandia', 'V1-D-529376'),
  (NULL::uuid, 'Portal da Primavera', 'portal-da-primavera', 'V1-D-517365'),
  (NULL::uuid, 'Portal do Areião (Caucaia do Alto)', 'portal-do-areiao-caucaia-do-alto', 'V1-D-550503'),
  (NULL::uuid, 'Portal do Santa Paula', 'portal-do-santa-paula', 'V1-D-517366'),
  (NULL::uuid, 'Porto Seguro', 'porto-seguro', 'V1-D-493376'),
  (NULL::uuid, 'Portão', 'portao', 'V1-D-499481'),
  (NULL::uuid, 'Pununduva', 'pununduva', 'V1-D-529179'),
  (NULL::uuid, 'Quinta dos Angicos', 'quinta-dos-angicos', 'V1-D-517367'),
  (NULL::uuid, 'Recanto Arco Verde', 'recanto-arco-verde', 'V1-D-517368'),
  (NULL::uuid, 'Recanto Belfiore', 'recanto-belfiore', 'V1-D-493431'),
  (NULL::uuid, 'Recanto Suave', 'recanto-suave', 'V1-D-517370'),
  (NULL::uuid, 'Recanto Vista Alegre', 'recanto-vista-alegre', 'V1-D-517371'),
  (NULL::uuid, 'Recanto dos Victor''s', 'recanto-dos-victors', 'V1-D-517369'),
  (NULL::uuid, 'Recreio Topázio (Caucaia do Alto)', 'recreio-topazio-caucaia-do-alto', 'V1-D-552168'),
  (NULL::uuid, 'Refúgio Cantagalo III', 'refugio-cantagalo-iii', 'V1-D-493375'),
  (NULL::uuid, 'Residencial Nova Vianna', 'residencial-nova-vianna', 'V1-D-492880'),
  (NULL::uuid, 'Residencial Palma de Maiorca', 'residencial-palma-de-maiorca', 'V1-D-517372'),
  (NULL::uuid, 'Residencial Park', 'residencial-park', 'V1-D-529162'),
  (NULL::uuid, 'Residencial Pastoreiro', 'residencial-pastoreiro', 'V1-D-530862'),
  (NULL::uuid, 'Residencial Recanto Verde', 'residencial-recanto-verde', 'V1-D-529207'),
  (NULL::uuid, 'Residencial The Way', 'residencial-the-way', 'V1-D-493430'),
  (NULL::uuid, 'Residencial Viva Vida', 'residencial-viva-vida', 'V1-D-493429'),
  (NULL::uuid, 'Residencial dos Lagos', 'residencial-dos-lagos', 'V1-D-554938'),
  (NULL::uuid, 'Ressaca', 'ressaca', 'V1-D-517373'),
  (NULL::uuid, 'San Diego Park', 'san-diego-park', 'V1-D-529341'),
  (NULL::uuid, 'San Fernando Park', 'san-fernando-park', 'V1-D-529378'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-529209'),
  (NULL::uuid, 'São Paulo II', 'sao-paulo-ii', 'V1-D-529150'),
  (NULL::uuid, 'Sítio Boa Vista', 'sitio-boa-vista', 'V1-D-517374'),
  (NULL::uuid, 'Sítio Mandu', 'sitio-mandu', 'V1-D-529380'),
  (NULL::uuid, 'Taboleiro Verde', 'taboleiro-verde', 'V1-D-517375'),
  (NULL::uuid, 'Terras de São Felipe (Caucaia do Alto)', 'terras-de-sao-felipe-caucaia-do-alto', 'V1-D-517376'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-495317'),
  (NULL::uuid, 'Vila Clara', 'vila-clara', 'V1-D-517377'),
  (NULL::uuid, 'Vila Hortência', 'vila-hortencia', 'V1-D-517378'),
  (NULL::uuid, 'Vila Inglesa', 'vila-inglesa', 'V1-D-493373'),
  (NULL::uuid, 'Vila Itália', 'vila-italia', 'V1-D-493372'),
  (NULL::uuid, 'Vila Jovina', 'vila-jovina', 'V1-D-517379'),
  (NULL::uuid, 'Vila Monte Serrat', 'vila-monte-serrat', 'V1-D-517380'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-492872'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-517381'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-517382'),
  (NULL::uuid, 'Vila Santo Antônio do Portão', 'vila-santo-antonio-do-portao', 'V1-D-529191'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-517383'),
  (NULL::uuid, 'Vila São Francisco de Assis', 'vila-sao-francisco-de-assis', 'V1-D-529185'),
  (NULL::uuid, 'Vila São Joaquim', 'vila-sao-joaquim', 'V1-D-517384'),
  (NULL::uuid, 'Vila São Roque (Caucaia do Alto)', 'vila-sao-roque-caucaia-do-alto', 'V1-D-517385'),
  (NULL::uuid, 'Vila Vianna', 'vila-vianna', 'V1-D-493404'),
  (NULL::uuid, 'Vila de São Fernando', 'vila-de-sao-fernando', 'V1-D-529347'),
  (NULL::uuid, 'Village Los Angeles', 'village-los-angeles', 'V1-D-493435'),
  (NULL::uuid, 'Villagio Monte Verde', 'villagio-monte-verde', 'V1-D-493371'),
  (NULL::uuid, 'Água Espraiada (Caucaia do Alto)', 'agua-espraiada-caucaia-do-alto', 'V1-D-517243')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cravinhos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cravinhos', 'SP', 'cravinhos', 'V1-C-109083', 3513108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537555'),
  (NULL::uuid, 'Jardim Alto das Acácias', 'jardim-alto-das-acacias', 'V1-D-556198')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cristais Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cristais Paulista', 'SP', 'cristais-paulista', 'V1-C-109084', 3513207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537556')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzália/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzália', 'SP', 'cruzalia', 'V1-C-109086', 3513306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535864')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzeiro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzeiro', 'SP', 'cruzeiro', 'V1-C-109087', 3513405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517388'),
  (NULL::uuid, 'Entre Rios', 'entre-rios', 'V1-D-555807'),
  (NULL::uuid, 'Itagaçaba', 'itagacaba', 'V1-D-517391'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-517392'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-549668'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-517394'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-517395'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-549815'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-517397'),
  (NULL::uuid, 'Lagoa Dourada', 'lagoa-dourada', 'V1-D-517398'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-517402'),
  (NULL::uuid, 'Retiro da Mantiqueira', 'retiro-da-mantiqueira', 'V1-D-517403'),
  (NULL::uuid, 'Rufino Almeida', 'rufino-almeida', 'V1-D-490742'),
  (NULL::uuid, 'Vila Ana Rosa Novaes', 'vila-ana-rosa-novaes', 'V1-D-517406'),
  (NULL::uuid, 'Vila Bionde', 'vila-bionde', 'V1-D-517409'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-517410'),
  (NULL::uuid, 'Vila Canevari', 'vila-canevari', 'V1-D-517411'),
  (NULL::uuid, 'Vila Celestina', 'vila-celestina', 'V1-D-517412'),
  (NULL::uuid, 'Vila Comerciários', 'vila-comerciarios', 'V1-D-543258'),
  (NULL::uuid, 'Vila Doutor João Batista (Parte Alta)', 'vila-doutor-joao-batista-parte-alta', 'V1-D-517415'),
  (NULL::uuid, 'Vila Doutor João Batista (Parte Baixa)', 'vila-doutor-joao-batista-parte-baixa', 'V1-D-517416'),
  (NULL::uuid, 'Vila Expedicionários Cruzeirenses', 'vila-expedicionarios-cruzeirenses', 'V1-D-517419'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-550581'),
  (NULL::uuid, 'Vila Paulo Romeu', 'vila-paulo-romeu', 'V1-D-517430'),
  (NULL::uuid, 'Vila Pontilhão', 'vila-pontilhao', 'V1-D-517431'),
  (NULL::uuid, 'Vila Regina Célia', 'vila-regina-celia', 'V1-D-517432'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-517434'),
  (NULL::uuid, 'Vila Suely', 'vila-suely', 'V1-D-517438'),
  (NULL::uuid, 'Vila Washington Beleza', 'vila-washington-beleza', 'V1-D-517440')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cubatão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cubatão', 'SP', 'cubatao', 'V1-C-109088', 3513504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Afonso Schmidt', 'afonso-schmidt', 'V1-D-549040'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517443'),
  (NULL::uuid, 'Conjunto Afonso Schmidt', 'conjunto-afonso-schmidt', 'V1-D-517444'),
  (NULL::uuid, 'Conjunto Marechal Rondon', 'conjunto-marechal-rondon', 'V1-D-517445'),
  (NULL::uuid, 'Fabril', 'fabril', 'V1-D-517446'),
  (NULL::uuid, 'Jardim Casqueiro', 'jardim-casqueiro', 'V1-D-517447'),
  (NULL::uuid, 'Jardim Costa e Silva', 'jardim-costa-e-silva', 'V1-D-517448'),
  (NULL::uuid, 'Jardim Nova República', 'jardim-nova-republica', 'V1-D-517450'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-553191'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-517451'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-517452'),
  (NULL::uuid, 'Jardim Trinta e Um de Março', 'jardim-trinta-e-um-de-marco', 'V1-D-517453'),
  (NULL::uuid, 'Jardim das Indústrias', 'jardim-das-industrias', 'V1-D-517449'),
  (NULL::uuid, 'Padre Manoel da Nóbrega', 'padre-manoel-da-nobrega', 'V1-D-517454'),
  (NULL::uuid, 'Parque Fernando Jorge', 'parque-fernando-jorge', 'V1-D-517455'),
  (NULL::uuid, 'Parque São Luis', 'parque-sao-luis', 'V1-D-517456'),
  (NULL::uuid, 'Piacaguera', 'piacaguera', 'V1-D-517457'),
  (NULL::uuid, 'Pica-Pau', 'pica-pau', 'V1-D-517458'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-517459'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-529468'),
  (NULL::uuid, 'Vila Caraguata', 'vila-caraguata', 'V1-D-517460'),
  (NULL::uuid, 'Vila Costa Muniz', 'vila-costa-muniz', 'V1-D-517461'),
  (NULL::uuid, 'Vila Couto', 'vila-couto', 'V1-D-517462'),
  (NULL::uuid, 'Vila Elizabeth', 'vila-elizabeth', 'V1-D-517464'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-517465'),
  (NULL::uuid, 'Vila Natal', 'vila-natal', 'V1-D-517466'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-517467'),
  (NULL::uuid, 'Vila Parisi', 'vila-parisi', 'V1-D-517468'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-517469'),
  (NULL::uuid, 'Vila Pelicas', 'vila-pelicas', 'V1-D-517470'),
  (NULL::uuid, 'Vila Ponte Nova', 'vila-ponte-nova', 'V1-D-517471'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-517472'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-517473'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-517474'),
  (NULL::uuid, 'Vila dos Pescadores', 'vila-dos-pescadores', 'V1-D-517463')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cunha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cunha', 'SP', 'cunha', 'V1-C-109090', 3513603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535650')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Descalvado/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Descalvado', 'SP', 'descalvado', 'V1-C-109093', 3513702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535691'),
  (NULL::uuid, 'Jardim Belém', 'jardim-belem', 'V1-D-491830'),
  (NULL::uuid, 'Jardim Cambará', 'jardim-cambara', 'V1-D-491918'),
  (NULL::uuid, 'Vila Franco', 'vila-franco', 'V1-D-491608')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Diadema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Diadema', 'SP', 'diadema', 'V1-C-109094', 3513801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campanário', 'campanario', 'V1-D-517475'),
  (NULL::uuid, 'Canhema', 'canhema', 'V1-D-517476'),
  (NULL::uuid, 'Casa Grande', 'casa-grande', 'V1-D-517477'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517478'),
  (NULL::uuid, 'Chácara Húngara', 'chacara-hungara', 'V1-D-517479'),
  (NULL::uuid, 'Conceição', 'conceicao', 'V1-D-517582'),
  (NULL::uuid, 'Eldorado', 'eldorado', 'V1-D-517482'),
  (NULL::uuid, 'Eucaliptos', 'eucaliptos', 'V1-D-517484'),
  (NULL::uuid, 'Inamar', 'inamar', 'V1-D-517517'),
  (NULL::uuid, 'Jardim Abc', 'jardim-abc', 'V1-D-494830'),
  (NULL::uuid, 'Jardim Campanário', 'jardim-campanario', 'V1-D-517497'),
  (NULL::uuid, 'Jardim Canhema', 'jardim-canhema', 'V1-D-517498'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-517500'),
  (NULL::uuid, 'Jardim Concórdia', 'jardim-concordia', 'V1-D-517501'),
  (NULL::uuid, 'Jardim Damasco', 'jardim-damasco', 'V1-D-517502'),
  (NULL::uuid, 'Jardim Diadema', 'jardim-diadema', 'V1-D-517505'),
  (NULL::uuid, 'Jardim Donini', 'jardim-donini', 'V1-D-517508'),
  (NULL::uuid, 'Jardim Dupont', 'jardim-dupont', 'V1-D-517510'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-517511'),
  (NULL::uuid, 'Jardim Elisa', 'jardim-elisa', 'V1-D-517512'),
  (NULL::uuid, 'Jardim Elite', 'jardim-elite', 'V1-D-517513'),
  (NULL::uuid, 'Jardim Ellen', 'jardim-ellen', 'V1-D-517514'),
  (NULL::uuid, 'Jardim Fraternal', 'jardim-fraternal', 'V1-D-517515'),
  (NULL::uuid, 'Jardim Gabriel Correia', 'jardim-gabriel-correia', 'V1-D-517516'),
  (NULL::uuid, 'Jardim Ingaí', 'jardim-ingai', 'V1-D-517518'),
  (NULL::uuid, 'Jardim Lilianeli', 'jardim-lilianeli', 'V1-D-517519'),
  (NULL::uuid, 'Jardim Mafalda', 'jardim-mafalda', 'V1-D-517520'),
  (NULL::uuid, 'Jardim Marajá', 'jardim-maraja', 'V1-D-517521'),
  (NULL::uuid, 'Jardim Maravilha', 'jardim-maravilha', 'V1-D-517523'),
  (NULL::uuid, 'Jardim Maria Cláudia', 'jardim-maria-claudia', 'V1-D-517524'),
  (NULL::uuid, 'Jardim Maria Helena(Serraria)', 'jardim-maria-helenaserraria', 'V1-D-517525'),
  (NULL::uuid, 'Jardim Maria Tereza', 'jardim-maria-tereza', 'V1-D-517526'),
  (NULL::uuid, 'Jardim Marilene', 'jardim-marilene', 'V1-D-517527'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-517528'),
  (NULL::uuid, 'Jardim Marão', 'jardim-marao', 'V1-D-517522'),
  (NULL::uuid, 'Jardim Mombae', 'jardim-mombae', 'V1-D-517529'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-517530'),
  (NULL::uuid, 'Jardim Novo Lar', 'jardim-novo-lar', 'V1-D-517531'),
  (NULL::uuid, 'Jardim Olga', 'jardim-olga', 'V1-D-517532'),
  (NULL::uuid, 'Jardim Pean', 'jardim-pean', 'V1-D-517533'),
  (NULL::uuid, 'Jardim Piraporinha', 'jardim-piraporinha', 'V1-D-517534'),
  (NULL::uuid, 'Jardim Pitangueiras', 'jardim-pitangueiras', 'V1-D-517535'),
  (NULL::uuid, 'Jardim Portinari', 'jardim-portinari', 'V1-D-517536'),
  (NULL::uuid, 'Jardim Promissão', 'jardim-promissao', 'V1-D-517537'),
  (NULL::uuid, 'Jardim Recanto', 'jardim-recanto', 'V1-D-517538'),
  (NULL::uuid, 'Jardim Remanso', 'jardim-remanso', 'V1-D-517539'),
  (NULL::uuid, 'Jardim Rey', 'jardim-rey', 'V1-D-517540'),
  (NULL::uuid, 'Jardim Rosinha', 'jardim-rosinha', 'V1-D-517541'),
  (NULL::uuid, 'Jardim Ruyce', 'jardim-ruyce', 'V1-D-517542'),
  (NULL::uuid, 'Jardim Sandra', 'jardim-sandra', 'V1-D-517543'),
  (NULL::uuid, 'Jardim Santa Cândida', 'jardim-santa-candida', 'V1-D-517544'),
  (NULL::uuid, 'Jardim Santa Dirce', 'jardim-santa-dirce', 'V1-D-517545'),
  (NULL::uuid, 'Jardim Santa Elizabeth', 'jardim-santa-elizabeth', 'V1-D-517546'),
  (NULL::uuid, 'Jardim Santa Filomena', 'jardim-santa-filomena', 'V1-D-517547'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-517548'),
  (NULL::uuid, 'Jardim Santo Inácio', 'jardim-santo-inacio', 'V1-D-535403'),
  (NULL::uuid, 'Jardim Sara Regina', 'jardim-sara-regina', 'V1-D-517550'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-517549'),
  (NULL::uuid, 'Jardim Sônia', 'jardim-sonia', 'V1-D-517551'),
  (NULL::uuid, 'Jardim Takebe', 'jardim-takebe', 'V1-D-517552'),
  (NULL::uuid, 'Jardim Tamoio', 'jardim-tamoio', 'V1-D-517553'),
  (NULL::uuid, 'Jardim Tijuco', 'jardim-tijuco', 'V1-D-517554'),
  (NULL::uuid, 'Jardim Tiradentes', 'jardim-tiradentes', 'V1-D-517555'),
  (NULL::uuid, 'Jardim Transilvânia', 'jardim-transilvania', 'V1-D-517556'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-517557'),
  (NULL::uuid, 'Jardim Vera Lúcia', 'jardim-vera-lucia', 'V1-D-517558'),
  (NULL::uuid, 'Jardim Yamberê', 'jardim-yambere', 'V1-D-517559'),
  (NULL::uuid, 'Jardim Yvone', 'jardim-yvone', 'V1-D-517560'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-517503'),
  (NULL::uuid, 'Jardim das Paineiras', 'jardim-das-paineiras', 'V1-D-517504'),
  (NULL::uuid, 'Jardim das Pirâmides', 'jardim-das-piramides', 'V1-D-529243'),
  (NULL::uuid, 'Jardim do Comércio', 'jardim-do-comercio', 'V1-D-517506'),
  (NULL::uuid, 'Jardim do Parque', 'jardim-do-parque', 'V1-D-517507'),
  (NULL::uuid, 'Jardim dos Navegantes', 'jardim-dos-navegantes', 'V1-D-517509'),
  (NULL::uuid, 'Loteamento Elbio Camilo', 'loteamento-elbio-camilo', 'V1-D-517561'),
  (NULL::uuid, 'Loteamento Joaquim de Oliveira', 'loteamento-joaquim-de-oliveira', 'V1-D-517562'),
  (NULL::uuid, 'Loteamento Júlio Adaí', 'loteamento-julio-adai', 'V1-D-517563'),
  (NULL::uuid, 'Núcleo Habitacional Caviúna', 'nucleo-habitacional-caviuna', 'V1-D-529216'),
  (NULL::uuid, 'Núcleo Habitacional José Bonifácio', 'nucleo-habitacional-jose-bonifacio', 'V1-D-530711'),
  (NULL::uuid, 'Núcleo Habitacional União', 'nucleo-habitacional-uniao', 'V1-D-529314'),
  (NULL::uuid, 'Núcleo Habitacional Vila Olinda', 'nucleo-habitacional-vila-olinda', 'V1-D-529241'),
  (NULL::uuid, 'Parque Galícia', 'parque-galicia', 'V1-D-517565'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-536459'),
  (NULL::uuid, 'Parque Mamede', 'parque-mamede', 'V1-D-517566'),
  (NULL::uuid, 'Parque Real', 'parque-real', 'V1-D-517567'),
  (NULL::uuid, 'Parque Reid', 'parque-reid', 'V1-D-517568'),
  (NULL::uuid, 'Parque Sete de Setembro', 'parque-sete-de-setembro', 'V1-D-517569'),
  (NULL::uuid, 'Parque das Jaboticabeiras', 'parque-das-jaboticabeiras', 'V1-D-517564'),
  (NULL::uuid, 'Piraporinha', 'piraporinha', 'V1-D-517570'),
  (NULL::uuid, 'Praia Vermelha', 'praia-vermelha', 'V1-D-517571'),
  (NULL::uuid, 'Serraria', 'serraria', 'V1-D-517572'),
  (NULL::uuid, 'Sítio Mato Dentro', 'sitio-mato-dentro', 'V1-D-517573'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-517574'),
  (NULL::uuid, 'Vila Diadema', 'vila-diadema', 'V1-D-517583'),
  (NULL::uuid, 'Vila Ester', 'vila-ester', 'V1-D-517588'),
  (NULL::uuid, 'Vila Flávia', 'vila-flavia', 'V1-D-517589'),
  (NULL::uuid, 'Vila Gazuza', 'vila-gazuza', 'V1-D-529242'),
  (NULL::uuid, 'Vila Goyotin', 'vila-goyotin', 'V1-D-517590'),
  (NULL::uuid, 'Vila Hellas', 'vila-hellas', 'V1-D-517591'),
  (NULL::uuid, 'Vila Ida', 'vila-ida', 'V1-D-517593'),
  (NULL::uuid, 'Vila Idealópolis', 'vila-idealopolis', 'V1-D-517594'),
  (NULL::uuid, 'Vila Iran', 'vila-iran', 'V1-D-517595'),
  (NULL::uuid, 'Vila Jacira', 'vila-jacira', 'V1-D-517596'),
  (NULL::uuid, 'Vila Lia', 'vila-lia', 'V1-D-517597'),
  (NULL::uuid, 'Vila Lídia', 'vila-lidia', 'V1-D-517598'),
  (NULL::uuid, 'Vila Maria Leonor', 'vila-maria-leonor', 'V1-D-517599'),
  (NULL::uuid, 'Vila Marina', 'vila-marina', 'V1-D-517600'),
  (NULL::uuid, 'Vila Marques', 'vila-marques', 'V1-D-517601'),
  (NULL::uuid, 'Vila Marta', 'vila-marta', 'V1-D-517602'),
  (NULL::uuid, 'Vila Mulford', 'vila-mulford', 'V1-D-517603'),
  (NULL::uuid, 'Vila Nogueira', 'vila-nogueira', 'V1-D-517604'),
  (NULL::uuid, 'Vila Nova Conceição', 'vila-nova-conceicao', 'V1-D-530708'),
  (NULL::uuid, 'Vila Nova Esperança', 'vila-nova-esperanca', 'V1-D-517605'),
  (NULL::uuid, 'Vila Nova Santa Luzia', 'vila-nova-santa-luzia', 'V1-D-517606'),
  (NULL::uuid, 'Vila Odete', 'vila-odete', 'V1-D-517607'),
  (NULL::uuid, 'Vila Oriental', 'vila-oriental', 'V1-D-517608'),
  (NULL::uuid, 'Vila Padre Anchieta', 'vila-padre-anchieta', 'V1-D-494266'),
  (NULL::uuid, 'Vila Paulina', 'vila-paulina', 'V1-D-517610'),
  (NULL::uuid, 'Vila Poente', 'vila-poente', 'V1-D-517611'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-517612'),
  (NULL::uuid, 'Vila Santa Antônia', 'vila-santa-antonia', 'V1-D-517613'),
  (NULL::uuid, 'Vila Santa Cecília', 'vila-santa-cecilia', 'V1-D-517614'),
  (NULL::uuid, 'Vila Santa Fé', 'vila-santa-fe', 'V1-D-517615'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-517616'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-517617'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-517618'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-517619'),
  (NULL::uuid, 'Vila Sofia', 'vila-sofia', 'V1-D-517622'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-517620'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-517621'),
  (NULL::uuid, 'Vila Tachibana', 'vila-tachibana', 'V1-D-517623')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dirce Reis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dirce Reis', 'SP', 'dirce-reis', 'V1-C-109095', 3513850, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537557')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513850
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Divinolândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Divinolândia', 'SP', 'divinolandia', 'V1-C-109097', 3513900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535692'),
  (NULL::uuid, 'Três Barras', 'tres-barras', 'V1-D-494352')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3513900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dobrada/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dobrada', 'SP', 'dobrada', 'V1-C-109098', 3514007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535804')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dois Córregos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dois Córregos', 'SP', 'dois-corregos', 'V1-C-109099', 3514106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535788'),
  (NULL::uuid, 'Guarapuã', 'guarapua', 'V1-D-491566')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dolcinópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dolcinópolis', 'SP', 'dolcinopolis', 'V1-C-109100', 3514205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535742')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dourado/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dourado', 'SP', 'dourado', 'V1-C-109102', 3514304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496431'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-537558')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dracena/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dracena', 'SP', 'dracena', 'V1-C-109103', 3514403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530763')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Duartina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Duartina', 'SP', 'duartina', 'V1-C-109104', 3514502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535609')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dumont/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dumont', 'SP', 'dumont', 'V1-C-109105', 3514601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537559')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Echaporã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Echaporã', 'SP', 'echapora', 'V1-C-109107', 3514700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535865')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Eldorado/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Eldorado', 'SP', 'eldorado', 'V1-C-109108', 3514809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Abobral', 'abobral', 'V1-D-495446'),
  (NULL::uuid, 'Batatal', 'batatal', 'V1-D-531686'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531685'),
  (NULL::uuid, 'Itapeuna', 'itapeuna', 'V1-D-490571'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-495445'),
  (NULL::uuid, 'Jardim Lorena', 'jardim-lorena', 'V1-D-495444'),
  (NULL::uuid, 'Meninos', 'meninos', 'V1-D-495443'),
  (NULL::uuid, 'Nova Eldorado', 'nova-eldorado', 'V1-D-494821'),
  (NULL::uuid, 'Vergueiro', 'vergueiro', 'V1-D-531687'),
  (NULL::uuid, 'Vila Incomager', 'vila-incomager', 'V1-D-495442'),
  (NULL::uuid, 'Vila Nova Esperança', 'vila-nova-esperanca', 'V1-D-495441')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Elias Fausto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Elias Fausto', 'SP', 'elias-fausto', 'V1-C-109110', 3514908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Benfica', 'benfica', 'V1-D-494351'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535559'),
  (NULL::uuid, 'Chaves Stein', 'chaves-stein', 'V1-D-491495'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-493554'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-490694'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-492673'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-491494'),
  (NULL::uuid, 'Parque Balneário Carimã', 'parque-balneario-carima', 'V1-D-491493'),
  (NULL::uuid, 'Residencial Tornatore', 'residencial-tornatore', 'V1-D-491492'),
  (NULL::uuid, 'Samambaia', 'samambaia', 'V1-D-491203'),
  (NULL::uuid, 'Vila Anchieta', 'vila-anchieta', 'V1-D-491491')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Elisiário/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Elisiário', 'SP', 'elisiario', 'V1-C-109111', 3514924, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537560')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514924
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Embaúba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Embaúba', 'SP', 'embauba', 'V1-C-109112', 3514957, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537561')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3514957
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Embu das Artes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Embu das Artes', 'SP', 'embu-das-artes', 'V1-C-109113', 3515004, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Capuava', 'capuava', 'V1-D-517628'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517630'),
  (NULL::uuid, 'Chácara Vale da Boa Vida', 'chacara-vale-da-boa-vida', 'V1-D-517631'),
  (NULL::uuid, 'Chácaras Ana Lúcia', 'chacaras-ana-lucia', 'V1-D-517633'),
  (NULL::uuid, 'Chácaras Aurora', 'chacaras-aurora', 'V1-D-517634'),
  (NULL::uuid, 'Chácaras Bartira', 'chacaras-bartira', 'V1-D-517635'),
  (NULL::uuid, 'Chácaras Bosque do Embu', 'chacaras-bosque-do-embu', 'V1-D-517636'),
  (NULL::uuid, 'Chácaras Caxingui', 'chacaras-caxingui', 'V1-D-517637'),
  (NULL::uuid, 'Chácaras Embu', 'chacaras-embu', 'V1-D-517639'),
  (NULL::uuid, 'Chácaras Embu Colonial', 'chacaras-embu-colonial', 'V1-D-517640'),
  (NULL::uuid, 'Chácaras Esplanada do Embu', 'chacaras-esplanada-do-embu', 'V1-D-517641'),
  (NULL::uuid, 'Chácaras Estância Panorama', 'chacaras-estancia-panorama', 'V1-D-517642'),
  (NULL::uuid, 'Chácaras Jardim Colibri', 'chacaras-jardim-colibri', 'V1-D-517659'),
  (NULL::uuid, 'Chácaras Lydia', 'chacaras-lydia', 'V1-D-517643'),
  (NULL::uuid, 'Chácaras Marajuara', 'chacaras-marajuara', 'V1-D-517644'),
  (NULL::uuid, 'Chácaras Maria Alice', 'chacaras-maria-alice', 'V1-D-517645'),
  (NULL::uuid, 'Chácaras Pirajussara', 'chacaras-pirajussara', 'V1-D-548653'),
  (NULL::uuid, 'Chácaras Santa Maria', 'chacaras-santa-maria', 'V1-D-517707'),
  (NULL::uuid, 'Chácaras São Cristóvão', 'chacaras-sao-cristovao', 'V1-D-517646'),
  (NULL::uuid, 'Chácaras São Marcos', 'chacaras-sao-marcos', 'V1-D-517647'),
  (NULL::uuid, 'Chácaras Três Paineiras', 'chacaras-tres-paineiras', 'V1-D-548672'),
  (NULL::uuid, 'Chácaras Uirapuru', 'chacaras-uirapuru', 'V1-D-517648'),
  (NULL::uuid, 'Chácaras do Pinheirinho', 'chacaras-do-pinheirinho', 'V1-D-517638'),
  (NULL::uuid, 'Condomínio Green Valley', 'condominio-green-valley', 'V1-D-517650'),
  (NULL::uuid, 'Condomínio Meu Recanto', 'condominio-meu-recanto', 'V1-D-517651'),
  (NULL::uuid, 'Conjunto Habitacional Embu N', 'conjunto-habitacional-embu-n', 'V1-D-548866'),
  (NULL::uuid, 'Conjunto Residencial Vila Carvalho', 'conjunto-residencial-vila-carvalho', 'V1-D-517652'),
  (NULL::uuid, 'Desembargador Aroaldo Azevedo', 'desembargador-aroaldo-azevedo', 'V1-D-529195'),
  (NULL::uuid, 'Desmembramento Prado Rangel', 'desmembramento-prado-rangel', 'V1-D-552723'),
  (NULL::uuid, 'Embu-Mirim', 'embu-mirim', 'V1-D-548645'),
  (NULL::uuid, 'Estância Embuarama', 'estancia-embuarama', 'V1-D-517649'),
  (NULL::uuid, 'Fazenda Atalaia', 'fazenda-atalaia', 'V1-D-549809'),
  (NULL::uuid, 'Granja Nossa Senhora Aparecida', 'granja-nossa-senhora-aparecida', 'V1-D-549507'),
  (NULL::uuid, 'Granja Viana', 'granja-viana', 'V1-D-491729'),
  (NULL::uuid, 'Invernada', 'invernada', 'V1-D-555378'),
  (NULL::uuid, 'Jardim Arabutan', 'jardim-arabutan', 'V1-D-517654'),
  (NULL::uuid, 'Jardim Batista', 'jardim-batista', 'V1-D-517655'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-550021'),
  (NULL::uuid, 'Jardim Campo Limpo', 'jardim-campo-limpo', 'V1-D-517694'),
  (NULL::uuid, 'Jardim Casa Branca', 'jardim-casa-branca', 'V1-D-517656'),
  (NULL::uuid, 'Jardim Castilho', 'jardim-castilho', 'V1-D-517657'),
  (NULL::uuid, 'Jardim Cultura Física', 'jardim-cultura-fisica', 'V1-D-517660'),
  (NULL::uuid, 'Jardim Dom José', 'jardim-dom-jose', 'V1-D-517665'),
  (NULL::uuid, 'Jardim Elisa', 'jardim-elisa', 'V1-D-517668'),
  (NULL::uuid, 'Jardim Embuema', 'jardim-embuema', 'V1-D-517669'),
  (NULL::uuid, 'Jardim Emílio Carlos', 'jardim-emilio-carlos', 'V1-D-517670'),
  (NULL::uuid, 'Jardim Estela', 'jardim-estela', 'V1-D-517671'),
  (NULL::uuid, 'Jardim Fabiana', 'jardim-fabiana', 'V1-D-517672'),
  (NULL::uuid, 'Jardim Ferraz', 'jardim-ferraz', 'V1-D-517673'),
  (NULL::uuid, 'Jardim Ferreira', 'jardim-ferreira', 'V1-D-517674'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-517675'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-548824'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-517676'),
  (NULL::uuid, 'Jardim Independência II', 'jardim-independencia-ii', 'V1-D-517677'),
  (NULL::uuid, 'Jardim Irapiranga', 'jardim-irapiranga', 'V1-D-517678'),
  (NULL::uuid, 'Jardim Irene', 'jardim-irene', 'V1-D-517679'),
  (NULL::uuid, 'Jardim Itatiaia', 'jardim-itatiaia', 'V1-D-517680'),
  (NULL::uuid, 'Jardim Jurema', 'jardim-jurema', 'V1-D-517682'),
  (NULL::uuid, 'Jardim Júlia', 'jardim-julia', 'V1-D-517681'),
  (NULL::uuid, 'Jardim Laila', 'jardim-laila', 'V1-D-517683'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-517684'),
  (NULL::uuid, 'Jardim Mabilia', 'jardim-mabilia', 'V1-D-517685'),
  (NULL::uuid, 'Jardim Maciel', 'jardim-maciel', 'V1-D-517686'),
  (NULL::uuid, 'Jardim Magali', 'jardim-magali', 'V1-D-517687'),
  (NULL::uuid, 'Jardim Maranhão', 'jardim-maranhao', 'V1-D-517688'),
  (NULL::uuid, 'Jardim Marina', 'jardim-marina', 'V1-D-517689'),
  (NULL::uuid, 'Jardim Mascarenhas', 'jardim-mascarenhas', 'V1-D-517690'),
  (NULL::uuid, 'Jardim Mimas', 'jardim-mimas', 'V1-D-517691'),
  (NULL::uuid, 'Jardim Nayara', 'jardim-nayara', 'V1-D-548868'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-517692'),
  (NULL::uuid, 'Jardim Nova República', 'jardim-nova-republica', 'V1-D-517693'),
  (NULL::uuid, 'Jardim Novo Embu', 'jardim-novo-embu', 'V1-D-517695'),
  (NULL::uuid, 'Jardim Olímpia', 'jardim-olimpia', 'V1-D-517696'),
  (NULL::uuid, 'Jardim Pindorama', 'jardim-pindorama', 'V1-D-517697'),
  (NULL::uuid, 'Jardim Pinheirinho', 'jardim-pinheirinho', 'V1-D-517698'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-517699'),
  (NULL::uuid, 'Jardim Presidente Kennedy', 'jardim-presidente-kennedy', 'V1-D-517700'),
  (NULL::uuid, 'Jardim Recanto da Fonte', 'jardim-recanto-da-fonte', 'V1-D-517701'),
  (NULL::uuid, 'Jardim Sadie', 'jardim-sadie', 'V1-D-517702'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-517703'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-517704'),
  (NULL::uuid, 'Jardim Santa Emília', 'jardim-santa-emilia', 'V1-D-517705'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-517706'),
  (NULL::uuid, 'Jardim Santa Rita (Km 25)', 'jardim-santa-rita-km-25', 'V1-D-517708'),
  (NULL::uuid, 'Jardim Santa Rita (Valo Velho)', 'jardim-santa-rita-valo-velho', 'V1-D-548821'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-517709'),
  (NULL::uuid, 'Jardim Santa Tereza', 'jardim-santa-tereza', 'V1-D-548678'),
  (NULL::uuid, 'Jardim Santa Tereza Novo', 'jardim-santa-tereza-novo', 'V1-D-517710'),
  (NULL::uuid, 'Jardim Santarém', 'jardim-santarem', 'V1-D-517711'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-517712'),
  (NULL::uuid, 'Jardim Santo Eduardo', 'jardim-santo-eduardo', 'V1-D-517713'),
  (NULL::uuid, 'Jardim Silvana', 'jardim-silvana', 'V1-D-517719'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-517714'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-517715'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-517716'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-517717'),
  (NULL::uuid, 'Jardim Sérgio', 'jardim-sergio', 'V1-D-517718'),
  (NULL::uuid, 'Jardim Sílvia', 'jardim-silvia', 'V1-D-517720'),
  (NULL::uuid, 'Jardim Taima', 'jardim-taima', 'V1-D-517721'),
  (NULL::uuid, 'Jardim Tomé', 'jardim-tome', 'V1-D-517722'),
  (NULL::uuid, 'Jardim Valo Verde', 'jardim-valo-verde', 'V1-D-517723'),
  (NULL::uuid, 'Jardim Vazame', 'jardim-vazame', 'V1-D-517724'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-517725'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-539518'),
  (NULL::uuid, 'Jardim da Luz', 'jardim-da-luz', 'V1-D-517661'),
  (NULL::uuid, 'Jardim das Colinas', 'jardim-das-colinas', 'V1-D-517662'),
  (NULL::uuid, 'Jardim de Lourdes', 'jardim-de-lourdes', 'V1-D-517663'),
  (NULL::uuid, 'Jardim do Colégio', 'jardim-do-colegio', 'V1-D-517658'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-517664'),
  (NULL::uuid, 'Jardim dos Moraes', 'jardim-dos-moraes', 'V1-D-517733'),
  (NULL::uuid, 'Jardim dos Oliveiras', 'jardim-dos-oliveiras', 'V1-D-517667'),
  (NULL::uuid, 'Jardim dos Ypês', 'jardim-dos-ypes', 'V1-D-539589'),
  (NULL::uuid, 'Jardim Ângela', 'jardim-angela', 'V1-D-517653'),
  (NULL::uuid, 'Lotes Vale da Boa Vida', 'lotes-vale-da-boa-vida', 'V1-D-517726'),
  (NULL::uuid, 'Parque Esplanada do Embu', 'parque-esplanada-do-embu', 'V1-D-517728'),
  (NULL::uuid, 'Parque Industrial Ramos de Freitas', 'parque-industrial-ramos-de-freitas', 'V1-D-517729'),
  (NULL::uuid, 'Parque Industrial de Embu', 'parque-industrial-de-embu', 'V1-D-552646'),
  (NULL::uuid, 'Parque Jane', 'parque-jane', 'V1-D-517730'),
  (NULL::uuid, 'Parque Luíza', 'parque-luiza', 'V1-D-517731'),
  (NULL::uuid, 'Parque Pirajussara', 'parque-pirajussara', 'V1-D-517732'),
  (NULL::uuid, 'Parque das Chácaras', 'parque-das-chacaras', 'V1-D-517727'),
  (NULL::uuid, 'Parque dos Caetes', 'parque-dos-caetes', 'V1-D-517666'),
  (NULL::uuid, 'Quinhaú', 'quinhau', 'V1-D-551724'),
  (NULL::uuid, 'Retiro Vale do Sol', 'retiro-vale-do-sol', 'V1-D-517734'),
  (NULL::uuid, 'Sítio Seis Amigos', 'sitio-seis-amigos', 'V1-D-517735'),
  (NULL::uuid, 'Tingidor', 'tingidor', 'V1-D-555670'),
  (NULL::uuid, 'Vila Alice', 'vila-alice', 'V1-D-517737'),
  (NULL::uuid, 'Vila Anchieta', 'vila-anchieta', 'V1-D-517738'),
  (NULL::uuid, 'Vila Bonfim', 'vila-bonfim', 'V1-D-548822'),
  (NULL::uuid, 'Vila Carmem', 'vila-carmem', 'V1-D-517739'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-517740'),
  (NULL::uuid, 'Vila Cercado Grande', 'vila-cercado-grande', 'V1-D-517742'),
  (NULL::uuid, 'Vila Célia Regina', 'vila-celia-regina', 'V1-D-517741'),
  (NULL::uuid, 'Vila Engenho Velho', 'vila-engenho-velho', 'V1-D-517743'),
  (NULL::uuid, 'Vila Marajoara', 'vila-marajoara', 'V1-D-517746'),
  (NULL::uuid, 'Vila Maria Auxiliadora', 'vila-maria-auxiliadora', 'V1-D-517747'),
  (NULL::uuid, 'Vila Maísa', 'vila-maisa', 'V1-D-517745'),
  (NULL::uuid, 'Vila Mei', 'vila-mei', 'V1-D-517748'),
  (NULL::uuid, 'Vila Olinda', 'vila-olinda', 'V1-D-517749'),
  (NULL::uuid, 'Vila Perequê', 'vila-pereque', 'V1-D-517750'),
  (NULL::uuid, 'Vila Real do Moinho Velho', 'vila-real-do-moinho-velho', 'V1-D-517751'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-517752'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-517753'),
  (NULL::uuid, 'Vila Salim', 'vila-salim', 'V1-D-517754'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-517755'),
  (NULL::uuid, 'Vila Simone', 'vila-simone', 'V1-D-517757'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-517756'),
  (NULL::uuid, 'Vila Triângulo', 'vila-triangulo', 'V1-D-517758'),
  (NULL::uuid, 'Vila Ísis Cristina', 'vila-isis-cristina', 'V1-D-517744'),
  (NULL::uuid, 'Votorantim', 'votorantim', 'V1-D-517759')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515004
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Embu-Guaçu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Embu-Guaçu', 'SP', 'embu-guacu', 'V1-C-109114', 3515103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531690'),
  (NULL::uuid, 'Chácara Flórida', 'chacara-florida', 'V1-D-1560877'),
  (NULL::uuid, 'Cipó', 'cipo', 'V1-D-531691'),
  (NULL::uuid, 'Congonhal', 'congonhal', 'V1-D-499414'),
  (NULL::uuid, 'Filipinho', 'filipinho', 'V1-D-491128'),
  (NULL::uuid, 'Interlagos Sul', 'interlagos-sul', 'V1-D-494475'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-491204'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-1560871'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-1560875'),
  (NULL::uuid, 'Lagoa Grande', 'lagoa-grande', 'V1-D-495048'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-491127'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-490850'),
  (NULL::uuid, 'Paulistinha', 'paulistinha', 'V1-D-556310'),
  (NULL::uuid, 'Recanto Vamboria', 'recanto-vamboria', 'V1-D-490660'),
  (NULL::uuid, 'Val Flor', 'val-flor', 'V1-D-492336'),
  (NULL::uuid, 'Vale das Fontes', 'vale-das-fontes', 'V1-D-1557675'),
  (NULL::uuid, 'Vila Louro', 'vila-louro', 'V1-D-1560874')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Emilianópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Emilianópolis', 'SP', 'emilianopolis', 'V1-C-109115', 3515129, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537562')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515129
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Engenheiro Coelho/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Engenheiro Coelho', 'SP', 'engenheiro-coelho', 'V1-C-109118', 3515152, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537563'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490714')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515152
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Espírito Santo do Pinhal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Espírito Santo do Pinhal', 'SP', 'espirito-santo-do-pinhal', 'V1-C-109124', 3515186, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Agreste', 'agreste', 'V1-D-490760'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535699'),
  (NULL::uuid, 'Jardim Espírito Santo', 'jardim-espirito-santo', 'V1-D-491051')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515186
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Espírito Santo do Turvo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Espírito Santo do Turvo', 'SP', 'espirito-santo-do-turvo', 'V1-C-109125', 3515194, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537564')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515194
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Estrela d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Estrela d''Oeste', 'SP', 'estrela-doeste', 'V1-C-109127', 3515202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535725')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Estrela do Norte/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Estrela do Norte', 'SP', 'estrela-do-norte', 'V1-C-109128', 3515301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535866')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Euclides da Cunha Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Euclides da Cunha Paulista', 'SP', 'euclides-da-cunha-paulista', 'V1-C-109129', 3515350, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535885')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515350
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fartura/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fartura', 'SP', 'fartura', 'V1-C-109131', 3515400, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535601')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515400
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fernandópolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fernandópolis', 'SP', 'fernandopolis', 'V1-C-109136', 3515509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Brasilândia', 'brasilandia', 'V1-D-493828'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530731'),
  (NULL::uuid, 'Coester', 'coester', 'V1-D-553821')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fernando Prestes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fernando Prestes', 'SP', 'fernando-prestes', 'V1-C-109135', 3515608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535805')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fernão/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fernão', 'SP', 'fernao', 'V1-C-109137', 3515657, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537868')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515657
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ferraz de Vasconcelos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ferraz de Vasconcelos', 'SP', 'ferraz-de-vasconcelos', 'V1-C-109138', 3515707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro do Tanquinho', 'bairro-do-tanquinho', 'V1-D-537991'),
  (NULL::uuid, 'CDHU Fazenda Itajuíbe', 'cdhu-fazenda-itajuibe', 'V1-D-548484'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517761'),
  (NULL::uuid, 'Chácara Bogossian', 'chacara-bogossian', 'V1-D-548780'),
  (NULL::uuid, 'Chácara Descansolândia', 'chacara-descansolandia', 'V1-D-517763'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-517764'),
  (NULL::uuid, 'Chácara Guaio', 'chacara-guaio', 'V1-D-517765'),
  (NULL::uuid, 'Chácara Laguna', 'chacara-laguna', 'V1-D-517766'),
  (NULL::uuid, 'Chácara Quinze de Novembro', 'chacara-quinze-de-novembro', 'V1-D-517767'),
  (NULL::uuid, 'Chácara Servidone', 'chacara-servidone', 'V1-D-517768'),
  (NULL::uuid, 'Chácara das Uvas', 'chacara-das-uvas', 'V1-D-517762'),
  (NULL::uuid, 'Cidade Kemel', 'cidade-kemel', 'V1-D-517769'),
  (NULL::uuid, 'Conjunto Habitacional José Chacon Moriel', 'conjunto-habitacional-jose-chacon-moriel', 'V1-D-548779'),
  (NULL::uuid, 'Conjunto Residencial Bandeirantes', 'conjunto-residencial-bandeirantes', 'V1-D-517770'),
  (NULL::uuid, 'Conjunto Residencial Itajuíbe', 'conjunto-residencial-itajuibe', 'V1-D-548483'),
  (NULL::uuid, 'Conjunto Residencial José Chacon Moriel', 'conjunto-residencial-jose-chacon-moriel', 'V1-D-517771'),
  (NULL::uuid, 'Conjunto Residencial Presidente Castello Branco', 'conjunto-residencial-presidente-castello-branco', 'V1-D-517772'),
  (NULL::uuid, 'Conjunto Residencial Santa Teresa', 'conjunto-residencial-santa-teresa', 'V1-D-517773'),
  (NULL::uuid, 'Jardim  Hernandez', 'jardim-hernandez', 'V1-D-548790'),
  (NULL::uuid, 'Jardim Alexandre', 'jardim-alexandre', 'V1-D-517775'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-517776'),
  (NULL::uuid, 'Jardim Amalfi', 'jardim-amalfi', 'V1-D-517777'),
  (NULL::uuid, 'Jardim Anchieta', 'jardim-anchieta', 'V1-D-517778'),
  (NULL::uuid, 'Jardim Angelina', 'jardim-angelina', 'V1-D-517779'),
  (NULL::uuid, 'Jardim Arakaki', 'jardim-arakaki', 'V1-D-548759'),
  (NULL::uuid, 'Jardim Ayda', 'jardim-ayda', 'V1-D-517780'),
  (NULL::uuid, 'Jardim Ayres', 'jardim-ayres', 'V1-D-548787'),
  (NULL::uuid, 'Jardim Barroso', 'jardim-barroso', 'V1-D-548794'),
  (NULL::uuid, 'Jardim Barão', 'jardim-barao', 'V1-D-548793'),
  (NULL::uuid, 'Jardim Bataglia', 'jardim-bataglia', 'V1-D-548791'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-517781'),
  (NULL::uuid, 'Jardim Brígida', 'jardim-brigida', 'V1-D-517782'),
  (NULL::uuid, 'Jardim Burza', 'jardim-burza', 'V1-D-517783'),
  (NULL::uuid, 'Jardim Cambiri', 'jardim-cambiri', 'V1-D-517784'),
  (NULL::uuid, 'Jardim Capim-Guassu', 'jardim-capim-guassu', 'V1-D-548786'),
  (NULL::uuid, 'Jardim Dayse', 'jardim-dayse', 'V1-D-517785'),
  (NULL::uuid, 'Jardim Débora', 'jardim-debora', 'V1-D-517786'),
  (NULL::uuid, 'Jardim Elizabethy', 'jardim-elizabethy', 'V1-D-548774'),
  (NULL::uuid, 'Jardim Espinha', 'jardim-espinha', 'V1-D-517793'),
  (NULL::uuid, 'Jardim Eugênia', 'jardim-eugenia', 'V1-D-548777'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-542000'),
  (NULL::uuid, 'Jardim Faleiros', 'jardim-faleiros', 'V1-D-548781'),
  (NULL::uuid, 'Jardim Ferrazense', 'jardim-ferrazense', 'V1-D-517797'),
  (NULL::uuid, 'Jardim Figueiredo', 'jardim-figueiredo', 'V1-D-517798'),
  (NULL::uuid, 'Jardim Freire', 'jardim-freire', 'V1-D-517799'),
  (NULL::uuid, 'Jardim Galimberti', 'jardim-galimberti', 'V1-D-548772'),
  (NULL::uuid, 'Jardim Gentile', 'jardim-gentile', 'V1-D-548778'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-517801'),
  (NULL::uuid, 'Jardim Hélio Fugagnolli', 'jardim-helio-fugagnolli', 'V1-D-548769'),
  (NULL::uuid, 'Jardim Igaratá', 'jardim-igarata', 'V1-D-548771'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-517803'),
  (NULL::uuid, 'Jardim José Ferreira', 'jardim-jose-ferreira', 'V1-D-548782'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-517804'),
  (NULL::uuid, 'Jardim Júlio de Carvalho', 'jardim-julio-de-carvalho', 'V1-D-517805'),
  (NULL::uuid, 'Jardim Leila', 'jardim-leila', 'V1-D-517806'),
  (NULL::uuid, 'Jardim Lourdes', 'jardim-lourdes', 'V1-D-517807'),
  (NULL::uuid, 'Jardim Lozano', 'jardim-lozano', 'V1-D-517808'),
  (NULL::uuid, 'Jardim Luiz Mauro', 'jardim-luiz-mauro', 'V1-D-517809'),
  (NULL::uuid, 'Jardim Malda', 'jardim-malda', 'V1-D-517810'),
  (NULL::uuid, 'Jardim Maria Cecília', 'jardim-maria-cecilia', 'V1-D-517811'),
  (NULL::uuid, 'Jardim Melilo', 'jardim-melilo', 'V1-D-517812'),
  (NULL::uuid, 'Jardim Mercedes', 'jardim-mercedes', 'V1-D-517813'),
  (NULL::uuid, 'Jardim Metrópole', 'jardim-metropole', 'V1-D-548758'),
  (NULL::uuid, 'Jardim Nossa Senhora do Caminho', 'jardim-nossa-senhora-do-caminho', 'V1-D-517815'),
  (NULL::uuid, 'Jardim Nosso Recanto', 'jardim-nosso-recanto', 'V1-D-517816'),
  (NULL::uuid, 'Jardim Nova Cidade', 'jardim-nova-cidade', 'V1-D-548795'),
  (NULL::uuid, 'Jardim Nove de Julho', 'jardim-nove-de-julho', 'V1-D-517817'),
  (NULL::uuid, 'Jardim Oséias Genuíno', 'jardim-oseias-genuino', 'V1-D-548481'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-548789'),
  (NULL::uuid, 'Jardim Planalto Bancário', 'jardim-planalto-bancario', 'V1-D-517821'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-517822'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-517820'),
  (NULL::uuid, 'Jardim Recanto dos Pássaros', 'jardim-recanto-dos-passaros', 'V1-D-548482'),
  (NULL::uuid, 'Jardim Renata', 'jardim-renata', 'V1-D-517823'),
  (NULL::uuid, 'Jardim Rodrigues Alves', 'jardim-rodrigues-alves', 'V1-D-517824'),
  (NULL::uuid, 'Jardim Rosana', 'jardim-rosana', 'V1-D-517825'),
  (NULL::uuid, 'Jardim San Giovani', 'jardim-san-giovani', 'V1-D-517826'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-548773'),
  (NULL::uuid, 'Jardim Santa Izabel', 'jardim-santa-izabel', 'V1-D-548757'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-517827'),
  (NULL::uuid, 'Jardim Santiago', 'jardim-santiago', 'V1-D-517828'),
  (NULL::uuid, 'Jardim Sara', 'jardim-sara', 'V1-D-517838'),
  (NULL::uuid, 'Jardim Selma Helena', 'jardim-selma-helena', 'V1-D-517840'),
  (NULL::uuid, 'Jardim Seminário', 'jardim-seminario', 'V1-D-517841'),
  (NULL::uuid, 'Jardim Soeiro', 'jardim-soeiro', 'V1-D-548792'),
  (NULL::uuid, 'Jardim Sol Nascente', 'jardim-sol-nascente', 'V1-D-548756'),
  (NULL::uuid, 'Jardim São Benedito', 'jardim-sao-benedito', 'V1-D-517829'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-517830'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-517831'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-517833'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-517832'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-517835'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-517837'),
  (NULL::uuid, 'Jardim São Lázaro', 'jardim-sao-lazaro', 'V1-D-517836'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-517854'),
  (NULL::uuid, 'Jardim TV', 'jardim-tv', 'V1-D-517846'),
  (NULL::uuid, 'Jardim Temporim', 'jardim-temporim', 'V1-D-517843'),
  (NULL::uuid, 'Jardim Tinoco', 'jardim-tinoco', 'V1-D-517844'),
  (NULL::uuid, 'Jardim Triângulo', 'jardim-triangulo', 'V1-D-517845'),
  (NULL::uuid, 'Jardim Valentim', 'jardim-valentim', 'V1-D-548770'),
  (NULL::uuid, 'Jardim Vasconcelos', 'jardim-vasconcelos', 'V1-D-548768'),
  (NULL::uuid, 'Jardim Verão', 'jardim-verao', 'V1-D-548785'),
  (NULL::uuid, 'Jardim Vico', 'jardim-vico', 'V1-D-517849'),
  (NULL::uuid, 'Jardim Vista Alegre', 'jardim-vista-alegre', 'V1-D-517850'),
  (NULL::uuid, 'Jardim Viviane', 'jardim-viviane', 'V1-D-517851'),
  (NULL::uuid, 'Jardim Yone', 'jardim-yone', 'V1-D-517852'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-548776'),
  (NULL::uuid, 'Jardim do Castelo', 'jardim-do-castelo', 'V1-D-517787'),
  (NULL::uuid, 'Jardim do Papai', 'jardim-do-papai', 'V1-D-517788'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-517790'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-517853'),
  (NULL::uuid, 'Loteamento Baxmann', 'loteamento-baxmann', 'V1-D-554866'),
  (NULL::uuid, 'Meinho', 'meinho', 'V1-D-517855'),
  (NULL::uuid, 'Núcleo Itaim', 'nucleo-itaim', 'V1-D-517856'),
  (NULL::uuid, 'Paiol Velho', 'paiol-velho', 'V1-D-517857'),
  (NULL::uuid, 'Parque Atlântica', 'parque-atlantica', 'V1-D-554863'),
  (NULL::uuid, 'Parque Dourado', 'parque-dourado', 'V1-D-517858'),
  (NULL::uuid, 'Parque Imperial', 'parque-imperial', 'V1-D-517859'),
  (NULL::uuid, 'Parque Santa Laura', 'parque-santa-laura', 'V1-D-535994'),
  (NULL::uuid, 'Parque São Francisco', 'parque-sao-francisco', 'V1-D-517860'),
  (NULL::uuid, 'Parque São Judas Tadeu', 'parque-sao-judas-tadeu', 'V1-D-517861'),
  (NULL::uuid, 'Rosado', 'rosado', 'V1-D-517863'),
  (NULL::uuid, 'Roseiras', 'roseiras', 'V1-D-517864'),
  (NULL::uuid, 'Sitio Alferes', 'sitio-alferes', 'V1-D-517865'),
  (NULL::uuid, 'Sitio Florencios', 'sitio-florencios', 'V1-D-517866'),
  (NULL::uuid, 'Sitio Paredão', 'sitio-paredao', 'V1-D-517868'),
  (NULL::uuid, 'Sitio Sebastião Soares', 'sitio-sebastiao-soares', 'V1-D-517869'),
  (NULL::uuid, 'Sítio do Paiolzinho', 'sitio-do-paiolzinho', 'V1-D-548775'),
  (NULL::uuid, 'Tanquinho', 'tanquinho', 'V1-D-517870'),
  (NULL::uuid, 'Vila Alayde', 'vila-alayde', 'V1-D-517871'),
  (NULL::uuid, 'Vila Ana Maria', 'vila-ana-maria', 'V1-D-517873'),
  (NULL::uuid, 'Vila Andeyara', 'vila-andeyara', 'V1-D-517874'),
  (NULL::uuid, 'Vila Andrea', 'vila-andrea', 'V1-D-517875'),
  (NULL::uuid, 'Vila Arbame', 'vila-arbame', 'V1-D-517876'),
  (NULL::uuid, 'Vila Ayda', 'vila-ayda', 'V1-D-517877'),
  (NULL::uuid, 'Vila Bianchi', 'vila-bianchi', 'V1-D-517878'),
  (NULL::uuid, 'Vila Central', 'vila-central', 'V1-D-517879'),
  (NULL::uuid, 'Vila Correa', 'vila-correa', 'V1-D-517880'),
  (NULL::uuid, 'Vila Cristina', 'vila-cristina', 'V1-D-517882'),
  (NULL::uuid, 'Vila Jamil', 'vila-jamil', 'V1-D-517887'),
  (NULL::uuid, 'Vila Joana D''Arc', 'vila-joana-darc', 'V1-D-517888'),
  (NULL::uuid, 'Vila Jurema', 'vila-jurema', 'V1-D-517889'),
  (NULL::uuid, 'Vila Leite', 'vila-leite', 'V1-D-517890'),
  (NULL::uuid, 'Vila Loanda', 'vila-loanda', 'V1-D-517891'),
  (NULL::uuid, 'Vila Maria Rosa', 'vila-maria-rosa', 'V1-D-517892'),
  (NULL::uuid, 'Vila Mariana', 'vila-mariana', 'V1-D-517893'),
  (NULL::uuid, 'Vila Mariano', 'vila-mariano', 'V1-D-517894'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-517895'),
  (NULL::uuid, 'Vila Oliveira', 'vila-oliveira', 'V1-D-517896'),
  (NULL::uuid, 'Vila Panucce', 'vila-panucce', 'V1-D-517897'),
  (NULL::uuid, 'Vila Pereira', 'vila-pereira', 'V1-D-517898'),
  (NULL::uuid, 'Vila Pery', 'vila-pery', 'V1-D-548784'),
  (NULL::uuid, 'Vila Primavera', 'vila-primavera', 'V1-D-517900'),
  (NULL::uuid, 'Vila Romanópolis', 'vila-romanopolis', 'V1-D-517901'),
  (NULL::uuid, 'Vila Santa Margarida', 'vila-santa-margarida', 'V1-D-517902'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-517903'),
  (NULL::uuid, 'Vila Sofia', 'vila-sofia', 'V1-D-517907'),
  (NULL::uuid, 'Vila Solar', 'vila-solar', 'V1-D-517908'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-548788'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-517905'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-517906'),
  (NULL::uuid, 'Vila Tanquinho', 'vila-tanquinho', 'V1-D-517909'),
  (NULL::uuid, 'Vila Zita', 'vila-zita', 'V1-D-517911'),
  (NULL::uuid, 'Vila das Nações', 'vila-das-nacoes', 'V1-D-517883'),
  (NULL::uuid, 'Vila das Pedreiras', 'vila-das-pedreiras', 'V1-D-517884'),
  (NULL::uuid, 'Vila das Roseiras', 'vila-das-roseiras', 'V1-D-517885'),
  (NULL::uuid, 'Vila do Americano', 'vila-do-americano', 'V1-D-517872')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Flora Rica/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Flora Rica', 'SP', 'flora-rica', 'V1-C-109139', 3515806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496422'),
  (NULL::uuid, 'Terminal Rodoviario', 'terminal-rodoviario', 'V1-D-535811')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Floreal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Floreal', 'SP', 'floreal', 'V1-C-109140', 3515905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535714')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3515905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Flórida Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Flórida Paulista', 'SP', 'florida-paulista', 'V1-C-109142', 3516002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535611')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Franca/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Franca', 'SP', 'franca', 'V1-C-109144', 3516200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Belvedere Bandeirante', 'belvedere-bandeirante', 'V1-D-517912'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-517913'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-517914'),
  (NULL::uuid, 'Chácara Espraiado', 'chacara-espraiado', 'V1-D-517916'),
  (NULL::uuid, 'Chácara Ouro Verde', 'chacara-ouro-verde', 'V1-D-532876'),
  (NULL::uuid, 'Chácara Santo Antônio', 'chacara-santo-antonio', 'V1-D-517918'),
  (NULL::uuid, 'Chácaras Residenciais Ana Dorothéa', 'chacaras-residenciais-ana-dorothea', 'V1-D-550412'),
  (NULL::uuid, 'Chácaras São Paulo', 'chacaras-sao-paulo', 'V1-D-517919'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-517920'),
  (NULL::uuid, 'City Petrópolis', 'city-petropolis', 'V1-D-517921'),
  (NULL::uuid, 'Conjunto Habitacional Octávio Cirluzo', 'conjunto-habitacional-octavio-cirluzo', 'V1-D-535177'),
  (NULL::uuid, 'Distrito Industrial Abdalla Hajel', 'distrito-industrial-abdalla-hajel', 'V1-D-552364'),
  (NULL::uuid, 'Distrito Industrial Antônio Della - Torre', 'distrito-industrial-antonio-della-torre', 'V1-D-517922'),
  (NULL::uuid, 'Distrito Industrial Onofre Jacometi', 'distrito-industrial-onofre-jacometi', 'V1-D-552365'),
  (NULL::uuid, 'Esplanada Primo Menegheti', 'esplanada-primo-menegheti', 'V1-D-550937'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-517923'),
  (NULL::uuid, 'Franca Pólo Club', 'franca-polo-club', 'V1-D-550413'),
  (NULL::uuid, 'Higienópolis', 'higienopolis', 'V1-D-517924'),
  (NULL::uuid, 'Jardim Aeroporto I', 'jardim-aeroporto-i', 'V1-D-517925'),
  (NULL::uuid, 'Jardim Aeroporto II', 'jardim-aeroporto-ii', 'V1-D-517926'),
  (NULL::uuid, 'Jardim Aeroporto III', 'jardim-aeroporto-iii', 'V1-D-517927'),
  (NULL::uuid, 'Jardim Aeroporto IV', 'jardim-aeroporto-iv', 'V1-D-517928'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-517929'),
  (NULL::uuid, 'Jardim Anita', 'jardim-anita', 'V1-D-517932'),
  (NULL::uuid, 'Jardim Aviação', 'jardim-aviacao', 'V1-D-517933'),
  (NULL::uuid, 'Jardim Barão', 'jardim-barao', 'V1-D-517934'),
  (NULL::uuid, 'Jardim Bethânia', 'jardim-bethania', 'V1-D-517935'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-517936'),
  (NULL::uuid, 'Jardim Bonsucesso', 'jardim-bonsucesso', 'V1-D-517937'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-517938'),
  (NULL::uuid, 'Jardim Brasilândia', 'jardim-brasilandia', 'V1-D-517939'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-517941'),
  (NULL::uuid, 'Jardim Cambuí', 'jardim-cambui', 'V1-D-530966'),
  (NULL::uuid, 'Jardim Castelo Soberano', 'jardim-castelo-soberano', 'V1-D-517942'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-517944'),
  (NULL::uuid, 'Jardim Conceição Leite', 'jardim-conceicao-leite', 'V1-D-517945'),
  (NULL::uuid, 'Jardim Consolação', 'jardim-consolacao', 'V1-D-517946'),
  (NULL::uuid, 'Jardim Dermínio', 'jardim-derminio', 'V1-D-517948'),
  (NULL::uuid, 'Jardim Doutor Antônio Petráglia', 'jardim-doutor-antonio-petraglia', 'V1-D-517949'),
  (NULL::uuid, 'Jardim Espraiado', 'jardim-espraiado', 'V1-D-517952'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-517953'),
  (NULL::uuid, 'Jardim Francano', 'jardim-francano', 'V1-D-517954'),
  (NULL::uuid, 'Jardim Integração', 'jardim-integracao', 'V1-D-517956'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-517957'),
  (NULL::uuid, 'Jardim Lima', 'jardim-lima', 'V1-D-517960'),
  (NULL::uuid, 'Jardim Luiza', 'jardim-luiza', 'V1-D-517961'),
  (NULL::uuid, 'Jardim Luiza II', 'jardim-luiza-ii', 'V1-D-537592'),
  (NULL::uuid, 'Jardim Líbano', 'jardim-libano', 'V1-D-517959'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-517962'),
  (NULL::uuid, 'Jardim Maria Gabriela', 'jardim-maria-gabriela', 'V1-D-517963'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-517964'),
  (NULL::uuid, 'Jardim Martins', 'jardim-martins', 'V1-D-517966'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-517969'),
  (NULL::uuid, 'Jardim Noêmia', 'jardim-noemia', 'V1-D-517970'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-517971'),
  (NULL::uuid, 'Jardim Palestina', 'jardim-palestina', 'V1-D-517972'),
  (NULL::uuid, 'Jardim Palma', 'jardim-palma', 'V1-D-517973'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-517974'),
  (NULL::uuid, 'Jardim Paraty', 'jardim-paraty', 'V1-D-517975'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-517976'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-517977'),
  (NULL::uuid, 'Jardim Paulo Archetti', 'jardim-paulo-archetti', 'V1-D-543676'),
  (NULL::uuid, 'Jardim Pinheiros I', 'jardim-pinheiros-i', 'V1-D-517979'),
  (NULL::uuid, 'Jardim Pinheiros II', 'jardim-pinheiros-ii', 'V1-D-517980'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-550938'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-517981'),
  (NULL::uuid, 'Jardim Portinari', 'jardim-portinari', 'V1-D-517982'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-517983'),
  (NULL::uuid, 'Jardim Pulicano', 'jardim-pulicano', 'V1-D-537591'),
  (NULL::uuid, 'Jardim Redentor', 'jardim-redentor', 'V1-D-517985'),
  (NULL::uuid, 'Jardim Riviera', 'jardim-riviera', 'V1-D-517987'),
  (NULL::uuid, 'Jardim Roselândia', 'jardim-roselandia', 'V1-D-517988'),
  (NULL::uuid, 'Jardim Samel Park', 'jardim-samel-park', 'V1-D-517989'),
  (NULL::uuid, 'Jardim Samello IV', 'jardim-samello-iv', 'V1-D-517992'),
  (NULL::uuid, 'Jardim Samello V', 'jardim-samello-v', 'V1-D-517993'),
  (NULL::uuid, 'Jardim Samello Woods', 'jardim-samello-woods', 'V1-D-517995'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-517996'),
  (NULL::uuid, 'Jardim Santa Efigênia', 'jardim-santa-efigenia', 'V1-D-517997'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-517999'),
  (NULL::uuid, 'Jardim Seminário', 'jardim-seminario', 'V1-D-518006'),
  (NULL::uuid, 'Jardim Simões', 'jardim-simoes', 'V1-D-530965'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-518000'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-518001'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-518002'),
  (NULL::uuid, 'Jardim São Luiz II', 'jardim-sao-luiz-ii', 'V1-D-518003'),
  (NULL::uuid, 'Jardim São Vicente de Paula', 'jardim-sao-vicente-de-paula', 'V1-D-518005'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-518008'),
  (NULL::uuid, 'Jardim Tropical II', 'jardim-tropical-ii', 'V1-D-518009'),
  (NULL::uuid, 'Jardim Três Colinas', 'jardim-tres-colinas', 'V1-D-518007'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-518010'),
  (NULL::uuid, 'Jardim Vera Cruz III', 'jardim-vera-cruz-iii', 'V1-D-543677'),
  (NULL::uuid, 'Jardim Zelinda', 'jardim-zelinda', 'V1-D-518011'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-517947'),
  (NULL::uuid, 'Jardim Ângela Rosa', 'jardim-angela-rosa', 'V1-D-517931'),
  (NULL::uuid, 'Jardim Éden', 'jardim-eden', 'V1-D-517950'),
  (NULL::uuid, 'Miramontes', 'miramontes', 'V1-D-518013'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-518014'),
  (NULL::uuid, 'Morada do Verde', 'morada-do-verde', 'V1-D-518015'),
  (NULL::uuid, 'Núcleo Agrícola Alpha', 'nucleo-agricola-alpha', 'V1-D-518017'),
  (NULL::uuid, 'Parque Continental', 'parque-continental', 'V1-D-518019'),
  (NULL::uuid, 'Parque Dom Pedro I', 'parque-dom-pedro-i', 'V1-D-518026'),
  (NULL::uuid, 'Parque Doutor Carrão', 'parque-doutor-carrao', 'V1-D-518030'),
  (NULL::uuid, 'Parque Florestal', 'parque-florestal', 'V1-D-518032'),
  (NULL::uuid, 'Parque Francal', 'parque-francal', 'V1-D-518033'),
  (NULL::uuid, 'Parque Franville', 'parque-franville', 'V1-D-532875'),
  (NULL::uuid, 'Parque Moema', 'parque-moema', 'V1-D-518034'),
  (NULL::uuid, 'Parque Mundo Novo', 'parque-mundo-novo', 'V1-D-518035'),
  (NULL::uuid, 'Parque Progresso', 'parque-progresso', 'V1-D-518037'),
  (NULL::uuid, 'Parque Residencial Nova Franca', 'parque-residencial-nova-franca', 'V1-D-518039'),
  (NULL::uuid, 'Parque Residencial Santa Maria', 'parque-residencial-santa-maria', 'V1-D-518040'),
  (NULL::uuid, 'Parque Santa Adélia', 'parque-santa-adelia', 'V1-D-518041'),
  (NULL::uuid, 'Parque Santa Hilda', 'parque-santa-hilda', 'V1-D-518042'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-518043'),
  (NULL::uuid, 'Parque Universitário', 'parque-universitario', 'V1-D-518046'),
  (NULL::uuid, 'Parque Vicente Leporace I', 'parque-vicente-leporace-i', 'V1-D-518047'),
  (NULL::uuid, 'Parque das Esmeraldas', 'parque-das-esmeraldas', 'V1-D-518023'),
  (NULL::uuid, 'Parque das Águas', 'parque-das-aguas', 'V1-D-554715'),
  (NULL::uuid, 'Parque das Árvores', 'parque-das-arvores', 'V1-D-518022'),
  (NULL::uuid, 'Parque do Castelo', 'parque-do-castelo', 'V1-D-518024'),
  (NULL::uuid, 'Parque do Horto', 'parque-do-horto', 'V1-D-518025'),
  (NULL::uuid, 'Parque dos Lima', 'parque-dos-lima', 'V1-D-518028'),
  (NULL::uuid, 'Parque dos Pinhais', 'parque-dos-pinhais', 'V1-D-518029'),
  (NULL::uuid, 'Polo Industrial Abilio Nogueira', 'polo-industrial-abilio-nogueira', 'V1-D-552180'),
  (NULL::uuid, 'Polo Industrial São Bernardo', 'polo-industrial-sao-bernardo', 'V1-D-548524'),
  (NULL::uuid, 'Prolongamento Jardim Aeroporto I', 'prolongamento-jardim-aeroporto-i', 'V1-D-518054'),
  (NULL::uuid, 'Prolongamento Jardim Aeroporto II', 'prolongamento-jardim-aeroporto-ii', 'V1-D-518055'),
  (NULL::uuid, 'Prolongamento Jardim Doutor Antônio Petráglia', 'prolongamento-jardim-doutor-antonio-petraglia', 'V1-D-518061'),
  (NULL::uuid, 'Prolongamento Jardim Flórida', 'prolongamento-jardim-florida', 'V1-D-518062'),
  (NULL::uuid, 'Prolongamento Jardim Lima', 'prolongamento-jardim-lima', 'V1-D-518064'),
  (NULL::uuid, 'Prolongamento Jardim Paulista', 'prolongamento-jardim-paulista', 'V1-D-518065'),
  (NULL::uuid, 'Prolongamento Jardim Ângela Rosa', 'prolongamento-jardim-angela-rosa', 'V1-D-518056'),
  (NULL::uuid, 'Prolongamento Parque das Esmeraldas', 'prolongamento-parque-das-esmeraldas', 'V1-D-552585'),
  (NULL::uuid, 'Prolongamento Recanto Elimar', 'prolongamento-recanto-elimar', 'V1-D-530961'),
  (NULL::uuid, 'Prolongamento Residencial Ana Dorothéa', 'prolongamento-residencial-ana-dorothea', 'V1-D-555676'),
  (NULL::uuid, 'Prolongamento Vila Aparecida II', 'prolongamento-vila-aparecida-ii', 'V1-D-518071'),
  (NULL::uuid, 'Prolongamento Vila Duque de Caxias', 'prolongamento-vila-duque-de-caxias', 'V1-D-518074'),
  (NULL::uuid, 'Prolongamento Vila Industrial', 'prolongamento-vila-industrial', 'V1-D-518077'),
  (NULL::uuid, 'Prolongamento Vila Santa Cruz', 'prolongamento-vila-santa-cruz', 'V1-D-518081'),
  (NULL::uuid, 'Pólo Industrial Amazonas', 'polo-industrial-amazonas', 'V1-D-552179'),
  (NULL::uuid, 'Recanto Capitão Heliodoro', 'recanto-capitao-heliodoro', 'V1-D-518088'),
  (NULL::uuid, 'Recanto Elimar', 'recanto-elimar', 'V1-D-518090'),
  (NULL::uuid, 'Recanto Elimar II', 'recanto-elimar-ii', 'V1-D-530960'),
  (NULL::uuid, 'Recanto Fortuna', 'recanto-fortuna', 'V1-D-518091'),
  (NULL::uuid, 'Recanto do Itambé', 'recanto-do-itambe', 'V1-D-518089'),
  (NULL::uuid, 'Recreio Campo Belo', 'recreio-campo-belo', 'V1-D-518092'),
  (NULL::uuid, 'Residencial Amazonas', 'residencial-amazonas', 'V1-D-543678'),
  (NULL::uuid, 'Residencial Ana Dorothéa', 'residencial-ana-dorothea', 'V1-D-537594'),
  (NULL::uuid, 'Residencial Anna Terra', 'residencial-anna-terra', 'V1-D-551748'),
  (NULL::uuid, 'Residencial Antônio Gonzáles', 'residencial-antonio-gonzales', 'V1-D-553843'),
  (NULL::uuid, 'Residencial Atlanta Park', 'residencial-atlanta-park', 'V1-D-530964'),
  (NULL::uuid, 'Residencial Baldassari', 'residencial-baldassari', 'V1-D-518093'),
  (NULL::uuid, 'Residencial Chico Neca', 'residencial-chico-neca', 'V1-D-537593'),
  (NULL::uuid, 'Residencial Colina do Espraiado', 'residencial-colina-do-espraiado', 'V1-D-537588'),
  (NULL::uuid, 'Residencial Dourado', 'residencial-dourado', 'V1-D-543679'),
  (NULL::uuid, 'Residencial Engenho Queimado', 'residencial-engenho-queimado', 'V1-D-554802'),
  (NULL::uuid, 'Residencial Itapuã', 'residencial-itapua', 'V1-D-551705'),
  (NULL::uuid, 'Residencial Jardim Vera Cruz', 'residencial-jardim-vera-cruz', 'V1-D-518094'),
  (NULL::uuid, 'Residencial José de Carlos', 'residencial-jose-de-carlos', 'V1-D-537589'),
  (NULL::uuid, 'Residencial Jovita de Melo', 'residencial-jovita-de-melo', 'V1-D-530963'),
  (NULL::uuid, 'Residencial Júlio D''Élia', 'residencial-julio-delia', 'V1-D-543680'),
  (NULL::uuid, 'Residencial Meireles', 'residencial-meireles', 'V1-D-554087'),
  (NULL::uuid, 'Residencial Moreira Júnior', 'residencial-moreira-junior', 'V1-D-518096'),
  (NULL::uuid, 'Residencial Nosso Lar', 'residencial-nosso-lar', 'V1-D-518097'),
  (NULL::uuid, 'Residencial Olavo Pinheiro', 'residencial-olavo-pinheiro', 'V1-D-518098'),
  (NULL::uuid, 'Residencial Oswaldo Maciel', 'residencial-oswaldo-maciel', 'V1-D-518099'),
  (NULL::uuid, 'Residencial Palermo', 'residencial-palermo', 'V1-D-554804'),
  (NULL::uuid, 'Residencial Palermo City', 'residencial-palermo-city', 'V1-D-554803'),
  (NULL::uuid, 'Residencial Paraíso', 'residencial-paraiso', 'V1-D-518100'),
  (NULL::uuid, 'Residencial Peres Elias', 'residencial-peres-elias', 'V1-D-552507'),
  (NULL::uuid, 'Residencial Rodrigo Salloum', 'residencial-rodrigo-salloum', 'V1-D-554801'),
  (NULL::uuid, 'Residencial San Diego', 'residencial-san-diego', 'V1-D-554094'),
  (NULL::uuid, 'Residencial Santa Clara', 'residencial-santa-clara', 'V1-D-552523'),
  (NULL::uuid, 'Residencial São Domingos', 'residencial-sao-domingos', 'V1-D-551129'),
  (NULL::uuid, 'Residencial São Jerônimo', 'residencial-sao-jeronimo', 'V1-D-556078'),
  (NULL::uuid, 'Residencial São Tomaz', 'residencial-sao-tomaz', 'V1-D-518101'),
  (NULL::uuid, 'Residencial São Vicente', 'residencial-sao-vicente', 'V1-D-543684'),
  (NULL::uuid, 'Residencial Zanetti', 'residencial-zanetti', 'V1-D-554806'),
  (NULL::uuid, 'Santo Agostinho', 'santo-agostinho', 'V1-D-518102'),
  (NULL::uuid, 'São Joaquim', 'sao-joaquim', 'V1-D-518104'),
  (NULL::uuid, 'São José', 'sao-jose', 'V1-D-518105'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-518106'),
  (NULL::uuid, 'Vale Belo', 'vale-belo', 'V1-D-554824'),
  (NULL::uuid, 'Vale da Lua Azul', 'vale-da-lua-azul', 'V1-D-518107'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-518110'),
  (NULL::uuid, 'Vila Champagnat', 'vila-champagnat', 'V1-D-518112'),
  (NULL::uuid, 'Vila Chico Júlio', 'vila-chico-julio', 'V1-D-518113'),
  (NULL::uuid, 'Vila Coronel Antônio J Sobrinho', 'vila-coronel-antonio-j-sobrinho', 'V1-D-518115'),
  (NULL::uuid, 'Vila Europa', 'vila-europa', 'V1-D-518117'),
  (NULL::uuid, 'Vila Exposição', 'vila-exposicao', 'V1-D-518118'),
  (NULL::uuid, 'Vila Flores', 'vila-flores', 'V1-D-518119'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-518120'),
  (NULL::uuid, 'Vila Hípica', 'vila-hipica', 'V1-D-518125'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-518127'),
  (NULL::uuid, 'Vila Marta', 'vila-marta', 'V1-D-518129'),
  (NULL::uuid, 'Vila Monte Verde', 'vila-monte-verde', 'V1-D-543685'),
  (NULL::uuid, 'Vila Nicácio', 'vila-nicacio', 'V1-D-518132'),
  (NULL::uuid, 'Vila Nossa Senhora das Graças', 'vila-nossa-senhora-das-gracas', 'V1-D-518133'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-518134'),
  (NULL::uuid, 'Vila Pandolfo', 'vila-pandolfo', 'V1-D-518135'),
  (NULL::uuid, 'Vila Raycos', 'vila-raycos', 'V1-D-518140'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-537590'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-518141'),
  (NULL::uuid, 'Vila Rezende', 'vila-rezende', 'V1-D-518142'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-518144'),
  (NULL::uuid, 'Vila Santa Eugênia', 'vila-santa-eugenia', 'V1-D-554825'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-518145'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-518146'),
  (NULL::uuid, 'Vila Santa Maria do Carmo', 'vila-santa-maria-do-carmo', 'V1-D-518147'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-518148'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-518150'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-518151'),
  (NULL::uuid, 'Vila Santos Dumont', 'vila-santos-dumont', 'V1-D-518152'),
  (NULL::uuid, 'Vila Scarabucci', 'vila-scarabucci', 'V1-D-518154'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-518153'),
  (NULL::uuid, 'Vila Totoli', 'vila-totoli', 'V1-D-518156'),
  (NULL::uuid, 'Villa Santa Gianna', 'villa-santa-gianna', 'V1-D-555675'),
  (NULL::uuid, 'Village de São Vicente', 'village-de-sao-vicente', 'V1-D-518157'),
  (NULL::uuid, 'Villaggio Di Firenze', 'villaggio-di-firenze', 'V1-D-553833'),
  (NULL::uuid, 'Villagio Novo Mundo', 'villagio-novo-mundo', 'V1-D-554805')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Francisco Morato/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Francisco Morato', 'SP', 'francisco-morato', 'V1-C-109145', 3516309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Belém Capela', 'belem-capela', 'V1-D-518159'),
  (NULL::uuid, 'Belém Estação', 'belem-estacao', 'V1-D-518160'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518163'),
  (NULL::uuid, 'Chácara Alto de Belém', 'chacara-alto-de-belem', 'V1-D-518164'),
  (NULL::uuid, 'Chácara Camponesa', 'chacara-camponesa', 'V1-D-518165'),
  (NULL::uuid, 'Chácara Jacob Kutner', 'chacara-jacob-kutner', 'V1-D-518170'),
  (NULL::uuid, 'Chácara Martha', 'chacara-martha', 'V1-D-518171'),
  (NULL::uuid, 'Chácara Moreira', 'chacara-moreira', 'V1-D-518172'),
  (NULL::uuid, 'Chácara Santo Antônio', 'chacara-santo-antonio', 'V1-D-518173'),
  (NULL::uuid, 'Chácara Santo Onofre', 'chacara-santo-onofre', 'V1-D-518174'),
  (NULL::uuid, 'Chácara Vista Alegre', 'chacara-vista-alegre', 'V1-D-518175'),
  (NULL::uuid, 'Chácara da Campininha', 'chacara-da-campininha', 'V1-D-518166'),
  (NULL::uuid, 'Chácara das Cascatas', 'chacara-das-cascatas', 'V1-D-518167'),
  (NULL::uuid, 'Chácara das Rosas', 'chacara-das-rosas', 'V1-D-518168'),
  (NULL::uuid, 'Chácara de Recreio Santa Catarina', 'chacara-de-recreio-santa-catarina', 'V1-D-518169'),
  (NULL::uuid, 'Chácaras R S Aleixo', 'chacaras-r-s-aleixo', 'V1-D-518162'),
  (NULL::uuid, 'Chácaras e Ranchos Córrego das Favas', 'chacaras-e-ranchos-corrego-das-favas', 'V1-D-518161'),
  (NULL::uuid, 'Estância Belém', 'estancia-belem', 'V1-D-518176'),
  (NULL::uuid, 'Jardim', 'jardim', 'V1-D-518177'),
  (NULL::uuid, 'Jardim Alegria', 'jardim-alegria', 'V1-D-518178'),
  (NULL::uuid, 'Jardim Alexandra', 'jardim-alexandra', 'V1-D-518179'),
  (NULL::uuid, 'Jardim Alpino', 'jardim-alpino', 'V1-D-518180'),
  (NULL::uuid, 'Jardim Anita', 'jardim-anita', 'V1-D-518181'),
  (NULL::uuid, 'Jardim Antomar', 'jardim-antomar', 'V1-D-518182'),
  (NULL::uuid, 'Jardim Arpoador', 'jardim-arpoador', 'V1-D-518183'),
  (NULL::uuid, 'Jardim Asturias', 'jardim-asturias', 'V1-D-518184'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-518185'),
  (NULL::uuid, 'Jardim Bom Sucesso', 'jardim-bom-sucesso', 'V1-D-518186'),
  (NULL::uuid, 'Jardim Buenos Aires', 'jardim-buenos-aires', 'V1-D-518187'),
  (NULL::uuid, 'Jardim Cachoeira', 'jardim-cachoeira', 'V1-D-518188'),
  (NULL::uuid, 'Jardim Constância', 'jardim-constancia', 'V1-D-518189'),
  (NULL::uuid, 'Jardim Eglen', 'jardim-eglen', 'V1-D-518190'),
  (NULL::uuid, 'Jardim Elba', 'jardim-elba', 'V1-D-530912'),
  (NULL::uuid, 'Jardim Eliza', 'jardim-eliza', 'V1-D-518191'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-518192'),
  (NULL::uuid, 'Jardim Ferrão', 'jardim-ferrao', 'V1-D-518193'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-518194'),
  (NULL::uuid, 'Jardim Gennari', 'jardim-gennari', 'V1-D-518195'),
  (NULL::uuid, 'Jardim Liliane', 'jardim-liliane', 'V1-D-518196'),
  (NULL::uuid, 'Jardim Luíza', 'jardim-luiza', 'V1-D-518197'),
  (NULL::uuid, 'Jardim Magalhães', 'jardim-magalhaes', 'V1-D-518198'),
  (NULL::uuid, 'Jardim Meu Recanto', 'jardim-meu-recanto', 'V1-D-518199'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-518200'),
  (NULL::uuid, 'Jardim Nossa Senhora do Rosário', 'jardim-nossa-senhora-do-rosario', 'V1-D-545964'),
  (NULL::uuid, 'Jardim Nova Belém', 'jardim-nova-belem', 'V1-D-518202'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-518203'),
  (NULL::uuid, 'Jardim Nova Morada', 'jardim-nova-morada', 'V1-D-518204'),
  (NULL::uuid, 'Jardim Olga', 'jardim-olga', 'V1-D-518205'),
  (NULL::uuid, 'Jardim Ouro Preto', 'jardim-ouro-preto', 'V1-D-518206'),
  (NULL::uuid, 'Jardim Planalto do Belém', 'jardim-planalto-do-belem', 'V1-D-518207'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-518208'),
  (NULL::uuid, 'Jardim Professor Francisco Morato', 'jardim-professor-francisco-morato', 'V1-D-518209'),
  (NULL::uuid, 'Jardim Rogerio Levorin', 'jardim-rogerio-levorin', 'V1-D-518210'),
  (NULL::uuid, 'Jardim Rosa', 'jardim-rosa', 'V1-D-518211'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-518212'),
  (NULL::uuid, 'Jardim Santa Catarina II', 'jardim-santa-catarina-ii', 'V1-D-518213'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-518214'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-518215'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-518216'),
  (NULL::uuid, 'Jardim Silvia', 'jardim-silvia', 'V1-D-518221'),
  (NULL::uuid, 'Jardim Sinobe', 'jardim-sinobe', 'V1-D-518222'),
  (NULL::uuid, 'Jardim São Joaquim', 'jardim-sao-joaquim', 'V1-D-518217'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-518218'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-518219'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-530775'),
  (NULL::uuid, 'Jardim São Severino', 'jardim-sao-severino', 'V1-D-518220'),
  (NULL::uuid, 'Jardim Vagliengo', 'jardim-vagliengo', 'V1-D-518223'),
  (NULL::uuid, 'Jardim Vassouras', 'jardim-vassouras', 'V1-D-518224'),
  (NULL::uuid, 'Jardim Vassouras I', 'jardim-vassouras-i', 'V1-D-530776'),
  (NULL::uuid, 'Jardim Vassouras II', 'jardim-vassouras-ii', 'V1-D-518225'),
  (NULL::uuid, 'Jardim Vila Belém', 'jardim-vila-belem', 'V1-D-518226'),
  (NULL::uuid, 'Jardim Virginia', 'jardim-virginia', 'V1-D-518227'),
  (NULL::uuid, 'Moinho', 'moinho', 'V1-D-553626'),
  (NULL::uuid, 'Núcleo João Jungle', 'nucleo-joao-jungle', 'V1-D-518228'),
  (NULL::uuid, 'Parque Belém', 'parque-belem', 'V1-D-518230'),
  (NULL::uuid, 'Parque Cento e Vinte', 'parque-cento-e-vinte', 'V1-D-518231'),
  (NULL::uuid, 'Parque Climateric Rolland', 'parque-climateric-rolland', 'V1-D-518232'),
  (NULL::uuid, 'Parque Morumbi', 'parque-morumbi', 'V1-D-518234'),
  (NULL::uuid, 'Parque Paulista', 'parque-paulista', 'V1-D-518235'),
  (NULL::uuid, 'Parque Santana', 'parque-santana', 'V1-D-518236'),
  (NULL::uuid, 'Parque São Joaquim', 'parque-sao-joaquim', 'V1-D-545965'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-518233'),
  (NULL::uuid, 'Parque Água Vermelha', 'parque-agua-vermelha', 'V1-D-518229'),
  (NULL::uuid, 'Portal do Lago', 'portal-do-lago', 'V1-D-518237'),
  (NULL::uuid, 'Recanto Feliz', 'recanto-feliz', 'V1-D-518238'),
  (NULL::uuid, 'Recanto Regina', 'recanto-regina', 'V1-D-518239'),
  (NULL::uuid, 'Recanto Soraya', 'recanto-soraya', 'V1-D-518240'),
  (NULL::uuid, 'Residencial Casa Grande I', 'residencial-casa-grande-i', 'V1-D-518241'),
  (NULL::uuid, 'Residencial Casa Grande II', 'residencial-casa-grande-ii', 'V1-D-518242'),
  (NULL::uuid, 'Residencial Ferrão', 'residencial-ferrao', 'V1-D-518243'),
  (NULL::uuid, 'Residencial Parque', 'residencial-parque', 'V1-D-518244'),
  (NULL::uuid, 'Residencial São Luis', 'residencial-sao-luis', 'V1-D-518245'),
  (NULL::uuid, 'Residencial União dos Palmares', 'residencial-uniao-dos-palmares', 'V1-D-530910'),
  (NULL::uuid, 'Vila Borges', 'vila-borges', 'V1-D-518247'),
  (NULL::uuid, 'Vila Capua', 'vila-capua', 'V1-D-518248'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-518249'),
  (NULL::uuid, 'Vila Heloísa', 'vila-heloisa', 'V1-D-518250'),
  (NULL::uuid, 'Vila João Marques', 'vila-joao-marques', 'V1-D-518251'),
  (NULL::uuid, 'Vila Luiza', 'vila-luiza', 'V1-D-518252'),
  (NULL::uuid, 'Vila Maria Luiza', 'vila-maria-luiza', 'V1-D-518253'),
  (NULL::uuid, 'Vila Natal', 'vila-natal', 'V1-D-518254'),
  (NULL::uuid, 'Vila Nunes', 'vila-nunes', 'V1-D-518255'),
  (NULL::uuid, 'Vila Primavera', 'vila-primavera', 'V1-D-518256'),
  (NULL::uuid, 'Vila Rossi', 'vila-rossi', 'V1-D-518257'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-518258'),
  (NULL::uuid, 'Vila Sileia', 'vila-sileia', 'V1-D-518259'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-518260'),
  (NULL::uuid, 'Vila Suiça', 'vila-suica', 'V1-D-518261'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-545966')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Franco da Rocha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Franco da Rocha', 'SP', 'franco-da-rocha', 'V1-C-109146', 3516408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia Ivoturucaia', 'aldeia-ivoturucaia', 'V1-D-534972'),
  (NULL::uuid, 'Bairro da Vargem Grande', 'bairro-da-vargem-grande', 'V1-D-554055'),
  (NULL::uuid, 'Bairro dos Penhas', 'bairro-dos-penhas', 'V1-D-554054'),
  (NULL::uuid, 'Bairro dos Valos', 'bairro-dos-valos', 'V1-D-554056'),
  (NULL::uuid, 'Campos de São Benedito', 'campos-de-sao-benedito', 'V1-D-535011'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518262'),
  (NULL::uuid, 'Chácara São Luiz', 'chacara-sao-luiz', 'V1-D-518266'),
  (NULL::uuid, 'Chácara das Colinas', 'chacara-das-colinas', 'V1-D-518263'),
  (NULL::uuid, 'Chácaras Bom Tempo', 'chacaras-bom-tempo', 'V1-D-518267'),
  (NULL::uuid, 'Chácaras Maristela', 'chacaras-maristela', 'V1-D-518269'),
  (NULL::uuid, 'Chácaras Rutina Strauss', 'chacaras-rutina-strauss', 'V1-D-518270'),
  (NULL::uuid, 'Chácaras São José', 'chacaras-sao-jose', 'V1-D-518265'),
  (NULL::uuid, 'Chácaras das Colinas', 'chacaras-das-colinas', 'V1-D-534941'),
  (NULL::uuid, 'Chácaras do Rosário', 'chacaras-do-rosario', 'V1-D-535026'),
  (NULL::uuid, 'Companhia Fazenda Belém', 'companhia-fazenda-belem', 'V1-D-518271'),
  (NULL::uuid, 'Cristal Parque', 'cristal-parque', 'V1-D-518272'),
  (NULL::uuid, 'Estância Green Valley', 'estancia-green-valley', 'V1-D-534946'),
  (NULL::uuid, 'Estância Lago Azul', 'estancia-lago-azul', 'V1-D-518274'),
  (NULL::uuid, 'Glebas', 'glebas', 'V1-D-518275'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-518276'),
  (NULL::uuid, 'Jardim Alpino', 'jardim-alpino', 'V1-D-518277'),
  (NULL::uuid, 'Jardim Benintendi', 'jardim-benintendi', 'V1-D-518278'),
  (NULL::uuid, 'Jardim Cedro do Líbano', 'jardim-cedro-do-libano', 'V1-D-518279'),
  (NULL::uuid, 'Jardim Cruzeiro', 'jardim-cruzeiro', 'V1-D-518280'),
  (NULL::uuid, 'Jardim Luciana', 'jardim-luciana', 'V1-D-518287'),
  (NULL::uuid, 'Jardim Luiza', 'jardim-luiza', 'V1-D-518288'),
  (NULL::uuid, 'Jardim Pinho', 'jardim-pinho', 'V1-D-534762'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-518289'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-518290'),
  (NULL::uuid, 'Jardim Santa Filomena', 'jardim-santa-filomena', 'V1-D-518293'),
  (NULL::uuid, 'Jardim Sinki', 'jardim-sinki', 'V1-D-518294'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-518295'),
  (NULL::uuid, 'Jardim das Colinas', 'jardim-das-colinas', 'V1-D-518281'),
  (NULL::uuid, 'Jardim das Jabuticabeiras', 'jardim-das-jabuticabeiras', 'V1-D-518282'),
  (NULL::uuid, 'Jardim dos Bandeirantes', 'jardim-dos-bandeirantes', 'V1-D-518283'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-518284'),
  (NULL::uuid, 'Jardim dos Lagos', 'jardim-dos-lagos', 'V1-D-518285'),
  (NULL::uuid, 'Jardim dos Reis', 'jardim-dos-reis', 'V1-D-518286'),
  (NULL::uuid, 'Jorge Verpa', 'jorge-verpa', 'V1-D-518296'),
  (NULL::uuid, 'Lago Azul Ortiz', 'lago-azul-ortiz', 'V1-D-549180'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-518298'),
  (NULL::uuid, 'Parque Lanel', 'parque-lanel', 'V1-D-518299'),
  (NULL::uuid, 'Parque Monte Verde', 'parque-monte-verde', 'V1-D-518300'),
  (NULL::uuid, 'Parque Monte Verde Novo', 'parque-monte-verde-novo', 'V1-D-553455'),
  (NULL::uuid, 'Parque Montreal', 'parque-montreal', 'V1-D-518301'),
  (NULL::uuid, 'Parque Munhos', 'parque-munhos', 'V1-D-518302'),
  (NULL::uuid, 'Parque Paulista', 'parque-paulista', 'V1-D-518303'),
  (NULL::uuid, 'Parque Pretoria', 'parque-pretoria', 'V1-D-534761'),
  (NULL::uuid, 'Parque Santa Delfa', 'parque-santa-delfa', 'V1-D-518304'),
  (NULL::uuid, 'Parque Vitória', 'parque-vitoria', 'V1-D-518305'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-534760'),
  (NULL::uuid, 'Portal da Estação', 'portal-da-estacao', 'V1-D-550698'),
  (NULL::uuid, 'Portal das Alamedas', 'portal-das-alamedas', 'V1-D-550118'),
  (NULL::uuid, 'Pouso Alegre', 'pouso-alegre', 'V1-D-518306'),
  (NULL::uuid, 'Pólo Industrial', 'polo-industrial', 'V1-D-534947'),
  (NULL::uuid, 'Recanto da Lapa', 'recanto-da-lapa', 'V1-D-518268'),
  (NULL::uuid, 'Residencial Santo Antônio', 'residencial-santo-antonio', 'V1-D-491122'),
  (NULL::uuid, 'Sitio Borda da Mata', 'sitio-borda-da-mata', 'V1-D-518307'),
  (NULL::uuid, 'Sitio Marilene', 'sitio-marilene', 'V1-D-518308'),
  (NULL::uuid, 'Vila Alves', 'vila-alves', 'V1-D-518309'),
  (NULL::uuid, 'Vila Amália', 'vila-amalia', 'V1-D-518310'),
  (NULL::uuid, 'Vila Artur Sestini', 'vila-artur-sestini', 'V1-D-518311'),
  (NULL::uuid, 'Vila Barbosa', 'vila-barbosa', 'V1-D-518312'),
  (NULL::uuid, 'Vila Bazu', 'vila-bazu', 'V1-D-518313'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-518314'),
  (NULL::uuid, 'Vila Cariri', 'vila-cariri', 'V1-D-518315'),
  (NULL::uuid, 'Vila Carmela de Túlio', 'vila-carmela-de-tulio', 'V1-D-518316'),
  (NULL::uuid, 'Vila Eliza', 'vila-eliza', 'V1-D-518317'),
  (NULL::uuid, 'Vila Francisco de Tulio', 'vila-francisco-de-tulio', 'V1-D-518318'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-518319'),
  (NULL::uuid, 'Vila Humbelina', 'vila-humbelina', 'V1-D-518320'),
  (NULL::uuid, 'Vila Ida', 'vila-ida', 'V1-D-518321'),
  (NULL::uuid, 'Vila Irma', 'vila-irma', 'V1-D-518322'),
  (NULL::uuid, 'Vila Josefina', 'vila-josefina', 'V1-D-518324'),
  (NULL::uuid, 'Vila José Palma', 'vila-jose-palma', 'V1-D-518323'),
  (NULL::uuid, 'Vila Lanfranchi', 'vila-lanfranchi', 'V1-D-518325'),
  (NULL::uuid, 'Vila Lemar', 'vila-lemar', 'V1-D-518326'),
  (NULL::uuid, 'Vila Leopolis', 'vila-leopolis', 'V1-D-534759'),
  (NULL::uuid, 'Vila Linharte', 'vila-linharte', 'V1-D-518328'),
  (NULL::uuid, 'Vila Luciana', 'vila-luciana', 'V1-D-518329'),
  (NULL::uuid, 'Vila Machado', 'vila-machado', 'V1-D-518330'),
  (NULL::uuid, 'Vila Maggi', 'vila-maggi', 'V1-D-518331'),
  (NULL::uuid, 'Vila Margarida', 'vila-margarida', 'V1-D-518332'),
  (NULL::uuid, 'Vila Martinho', 'vila-martinho', 'V1-D-518333'),
  (NULL::uuid, 'Vila Nita', 'vila-nita', 'V1-D-518334'),
  (NULL::uuid, 'Vila Olinda', 'vila-olinda', 'V1-D-518336'),
  (NULL::uuid, 'Vila Palmares', 'vila-palmares', 'V1-D-534758'),
  (NULL::uuid, 'Vila Ramos', 'vila-ramos', 'V1-D-518337'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-518338'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-518339'),
  (NULL::uuid, 'Vila Rosalina', 'vila-rosalina', 'V1-D-518340'),
  (NULL::uuid, 'Vila Rosemeire', 'vila-rosemeire', 'V1-D-518341'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-518342'),
  (NULL::uuid, 'Vila Santista', 'vila-santista', 'V1-D-518343'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-518345'),
  (NULL::uuid, 'Vila São Benedito', 'vila-sao-benedito', 'V1-D-518344'),
  (NULL::uuid, 'Vila Vera Cruz', 'vila-vera-cruz', 'V1-D-518346'),
  (NULL::uuid, 'Vila Zanela', 'vila-zanela', 'V1-D-518347'),
  (NULL::uuid, 'Vila dos Comerciários', 'vila-dos-comerciarios', 'V1-D-534757'),
  (NULL::uuid, 'Villa Verde', 'villa-verde', 'V1-D-553573')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gabriel Monteiro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gabriel Monteiro', 'SP', 'gabriel-monteiro', 'V1-C-109148', 3516507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535812')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gália/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gália', 'SP', 'galia', 'V1-C-109149', 3516606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535614')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Garça/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Garça', 'SP', 'garca', 'V1-C-109150', 3516705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530753')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gastão Vidigal/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gastão Vidigal', 'SP', 'gastao-vidigal', 'V1-C-109152', 3516804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535728')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Gavião Peixoto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Gavião Peixoto', 'SP', 'gaviao-peixoto', 'V1-C-109153', 3516853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537930')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- General Salgado/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'General Salgado', 'SP', 'general-salgado', 'V1-C-109154', 3516903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535729'),
  (NULL::uuid, 'Nova Palmira', 'nova-palmira', 'V1-D-537705'),
  (NULL::uuid, 'São Luiz do Japiúba', 'sao-luiz-do-japiuba', 'V1-D-537706')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3516903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Getulina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Getulina', 'SP', 'getulina', 'V1-C-109155', 3517000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535615')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Glicério/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Glicério', 'SP', 'glicerio', 'V1-C-109156', 3517109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535813')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaiçara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaiçara', 'SP', 'guaicara', 'V1-C-109160', 3517208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535672')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaimbê/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaimbê', 'SP', 'guaimbe', 'V1-C-109161', 3517307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535673')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaíra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaíra', 'SP', 'guaira', 'V1-C-109162', 3517406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537574'),
  (NULL::uuid, 'São José do Albertópolis', 'sao-jose-do-albertopolis', 'V1-D-537893')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guapiaçu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guapiaçu', 'SP', 'guapiacu', 'V1-C-109164', 3517505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bem Brasil', 'bem-brasil', 'V1-D-490925'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535730')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guapiara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guapiara', 'SP', 'guapiara', 'V1-C-109165', 3517604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535591')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guará/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guará', 'SP', 'guara', 'V1-C-109167', 3517703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537597')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraçaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraçaí', 'SP', 'guaracai', 'V1-C-109168', 3517802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535814')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraci/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraci', 'SP', 'guaraci', 'V1-C-109169', 3517901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535731')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3517901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarani d'Oeste/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarani d''Oeste', 'SP', 'guarani-doeste', 'V1-C-109171', 3518008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535743')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarantã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarantã', 'SP', 'guaranta', 'V1-C-109172', 3518107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535676')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guararapes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guararapes', 'SP', 'guararapes', 'V1-C-109175', 3518206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535623')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guararema/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guararema', 'SP', 'guararema', 'V1-C-109176', 3518305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bellard', 'bellard', 'V1-D-1559914'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530764'),
  (NULL::uuid, 'Cerejeira', 'cerejeira', 'V1-D-1559920'),
  (NULL::uuid, 'Chácara Guanabara', 'chacara-guanabara', 'V1-D-491157'),
  (NULL::uuid, 'Chácaras Guanabara', 'chacaras-guanabara', 'V1-D-1559922'),
  (NULL::uuid, 'Fazenda Palao (Alpes de Guararema)', 'fazenda-palao-alpes-de-guararema', 'V1-D-1558758'),
  (NULL::uuid, 'Freguesia da Escada', 'freguesia-da-escada', 'V1-D-1558759'),
  (NULL::uuid, 'Fukushima', 'fukushima', 'V1-D-1559926'),
  (NULL::uuid, 'Itaoca', 'itaoca', 'V1-D-1559937'),
  (NULL::uuid, 'Itapema', 'itapema', 'V1-D-491615'),
  (NULL::uuid, 'Itapeti', 'itapeti', 'V1-D-1559928'),
  (NULL::uuid, 'Jardim Dulce', 'jardim-dulce', 'V1-D-1559932'),
  (NULL::uuid, 'Jardim Itapema', 'jardim-itapema', 'V1-D-1559918'),
  (NULL::uuid, 'Jardim Luiza', 'jardim-luiza', 'V1-D-1559924'),
  (NULL::uuid, 'Jardim Parateí', 'jardim-paratei', 'V1-D-1559934'),
  (NULL::uuid, 'Lambari', 'lambari', 'V1-D-531664'),
  (NULL::uuid, 'Luiz Carlos', 'luiz-carlos', 'V1-D-491974'),
  (NULL::uuid, 'Maracatu', 'maracatu', 'V1-D-1559930'),
  (NULL::uuid, 'Nogueira', 'nogueira', 'V1-D-1559938'),
  (NULL::uuid, 'Parateí', 'paratei', 'V1-D-490603'),
  (NULL::uuid, 'Ribeiro Botuquara', 'ribeiro-botuquara', 'V1-D-1559916'),
  (NULL::uuid, 'Salto', 'salto', 'V1-D-1559940'),
  (NULL::uuid, 'Salto Itapeti', 'salto-itapeti', 'V1-D-491056'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490770')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaratinguetá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaratinguetá', 'SP', 'guaratingueta', 'V1-C-109177', 3518404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto das Almas', 'alto-das-almas', 'V1-D-550295'),
  (NULL::uuid, 'Aroeira', 'aroeira', 'V1-D-555777'),
  (NULL::uuid, 'Beira Rio II', 'beira-rio-ii', 'V1-D-554410'),
  (NULL::uuid, 'Belvedere Club dos 500', 'belvedere-club-dos-500', 'V1-D-518353'),
  (NULL::uuid, 'Bom Jardim I', 'bom-jardim-i', 'V1-D-518355'),
  (NULL::uuid, 'Bom Jardim II', 'bom-jardim-ii', 'V1-D-549764'),
  (NULL::uuid, 'Bom Jardim III', 'bom-jardim-iii', 'V1-D-549765'),
  (NULL::uuid, 'Bosque dos Ipês', 'bosque-dos-ipes', 'V1-D-518358'),
  (NULL::uuid, 'CECAP', 'cecap', 'V1-D-549738'),
  (NULL::uuid, 'Campinho', 'campinho', 'V1-D-554412'),
  (NULL::uuid, 'Campo do Galvão', 'campo-do-galvao', 'V1-D-518360'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518362'),
  (NULL::uuid, 'Chácara Selles', 'chacara-selles', 'V1-D-548831'),
  (NULL::uuid, 'Chácaras Piagui', 'chacaras-piagui', 'V1-D-550668'),
  (NULL::uuid, 'Chácaras Santa Maria I', 'chacaras-santa-maria-i', 'V1-D-555656'),
  (NULL::uuid, 'Chácaras Vitória', 'chacaras-vitoria', 'V1-D-555655'),
  (NULL::uuid, 'Cooperi', 'cooperi', 'V1-D-543023'),
  (NULL::uuid, 'Engenheiro Neiva', 'engenheiro-neiva', 'V1-D-518371'),
  (NULL::uuid, 'Escola Especialista da Aeronáutica', 'escola-especialista-da-aeronautica', 'V1-D-518372'),
  (NULL::uuid, 'Figueira', 'figueira', 'V1-D-518373'),
  (NULL::uuid, 'Internacional Park', 'internacional-park', 'V1-D-555654'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-518376'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-549767'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-549695'),
  (NULL::uuid, 'Jardim Bela Vista II', 'jardim-bela-vista-ii', 'V1-D-549696'),
  (NULL::uuid, 'Jardim Coelho Neto', 'jardim-coelho-neto', 'V1-D-518379'),
  (NULL::uuid, 'Jardim David Fernandes Coelho', 'jardim-david-fernandes-coelho', 'V1-D-550296'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-550171'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-518384'),
  (NULL::uuid, 'Jardim França I', 'jardim-franca-i', 'V1-D-554870'),
  (NULL::uuid, 'Jardim Indepedência', 'jardim-indepedencia', 'V1-D-549737'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-544272'),
  (NULL::uuid, 'Jardim Padroeira', 'jardim-padroeira', 'V1-D-555779'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-555808'),
  (NULL::uuid, 'Jardim Panorama II', 'jardim-panorama-ii', 'V1-D-555809'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-554529'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-550597'),
  (NULL::uuid, 'Jardim Rony', 'jardim-rony', 'V1-D-518395'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-549756'),
  (NULL::uuid, 'Jardim Tamandaré', 'jardim-tamandare', 'V1-D-518433'),
  (NULL::uuid, 'Jardim do Vale', 'jardim-do-vale', 'V1-D-518380'),
  (NULL::uuid, 'Jardim do Vale I', 'jardim-do-vale-i', 'V1-D-550676'),
  (NULL::uuid, 'Jardim do Vale II', 'jardim-do-vale-ii', 'V1-D-550677'),
  (NULL::uuid, 'Jardim Ícaro', 'jardim-icaro', 'V1-D-549840'),
  (NULL::uuid, 'Loteamento São Pedro', 'loteamento-sao-pedro', 'V1-D-549735'),
  (NULL::uuid, 'Nova Guará', 'nova-guara', 'V1-D-518401'),
  (NULL::uuid, 'Núcleo Residencial Adhemar de Barros', 'nucleo-residencial-adhemar-de-barros', 'V1-D-549736'),
  (NULL::uuid, 'Núcleo Residencial Costa e Silva', 'nucleo-residencial-costa-e-silva', 'V1-D-551010'),
  (NULL::uuid, 'Parque Residencial André Broca Filho', 'parque-residencial-andre-broca-filho', 'V1-D-550417'),
  (NULL::uuid, 'Parque Residencial Anna Guilhermina Rois Alves', 'parque-residencial-anna-guilhermina-rois-alves', 'V1-D-539547'),
  (NULL::uuid, 'Parque Residencial Beira Rio', 'parque-residencial-beira-rio', 'V1-D-539549'),
  (NULL::uuid, 'Parque Residencial Mirante do Vale', 'parque-residencial-mirante-do-vale', 'V1-D-548762'),
  (NULL::uuid, 'Parque Santa Clara', 'parque-santa-clara', 'V1-D-550419'),
  (NULL::uuid, 'Parque São Francisco', 'parque-sao-francisco', 'V1-D-518410'),
  (NULL::uuid, 'Parque São Francisco III', 'parque-sao-francisco-iii', 'V1-D-550418'),
  (NULL::uuid, 'Parque das Alamedas', 'parque-das-alamedas', 'V1-D-539548'),
  (NULL::uuid, 'Parque das Garças', 'parque-das-garcas', 'V1-D-549766'),
  (NULL::uuid, 'Parque das Árvores', 'parque-das-arvores', 'V1-D-551701'),
  (NULL::uuid, 'Parque do Sol', 'parque-do-sol', 'V1-D-518405'),
  (NULL::uuid, 'Pedregulho', 'pedregulho', 'V1-D-518413'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-550294'),
  (NULL::uuid, 'Pedrinha', 'pedrinha', 'V1-D-549763'),
  (NULL::uuid, 'Pilões', 'piloes', 'V1-D-556113'),
  (NULL::uuid, 'Pingo de Ouro', 'pingo-de-ouro', 'V1-D-518415'),
  (NULL::uuid, 'Portal das Colinas', 'portal-das-colinas', 'V1-D-518416'),
  (NULL::uuid, 'Pólo Industrial José Pires de Castro', 'polo-industrial-jose-pires-de-castro', 'V1-D-555652'),
  (NULL::uuid, 'Residencial Alberto Byington', 'residencial-alberto-byington', 'V1-D-550278'),
  (NULL::uuid, 'Residencial Augusto Filippo', 'residencial-augusto-filippo', 'V1-D-555776'),
  (NULL::uuid, 'Residencial COOPEMI I', 'residencial-coopemi-i', 'V1-D-553687'),
  (NULL::uuid, 'Residencial Esplanada', 'residencial-esplanada', 'V1-D-549739'),
  (NULL::uuid, 'Residencial Hípica', 'residencial-hipica', 'V1-D-554411'),
  (NULL::uuid, 'Residencial Nino', 'residencial-nino', 'V1-D-553961'),
  (NULL::uuid, 'Residencial Santa Bárbara', 'residencial-santa-barbara', 'V1-D-554403'),
  (NULL::uuid, 'Residencial Village Santana', 'residencial-village-santana', 'V1-D-539550'),
  (NULL::uuid, 'Rocinha', 'rocinha', 'V1-D-518425'),
  (NULL::uuid, 'Santa Edwirges', 'santa-edwirges', 'V1-D-556167'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-518426'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-553872'),
  (NULL::uuid, 'São Benedito', 'sao-benedito', 'V1-D-518428'),
  (NULL::uuid, 'São Dimas', 'sao-dimas', 'V1-D-518430'),
  (NULL::uuid, 'São Gonçalo', 'sao-goncalo', 'V1-D-554413'),
  (NULL::uuid, 'Vila Alves', 'vila-alves', 'V1-D-544271'),
  (NULL::uuid, 'Vila Angelina', 'vila-angelina', 'V1-D-554527'),
  (NULL::uuid, 'Vila Antunes', 'vila-antunes', 'V1-D-554414'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-544220'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-554528'),
  (NULL::uuid, 'Vila Comendador Rodrigues Alves', 'vila-comendador-rodrigues-alves', 'V1-D-518440'),
  (NULL::uuid, 'Vila Eliana Maria', 'vila-eliana-maria', 'V1-D-545915'),
  (NULL::uuid, 'Vila Frei Galvão', 'vila-frei-galvao', 'V1-D-554415'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-549697'),
  (NULL::uuid, 'Vila Guará', 'vila-guara', 'V1-D-555651'),
  (NULL::uuid, 'Vila Indiana', 'vila-indiana', 'V1-D-551011'),
  (NULL::uuid, 'Vila Jacobelli', 'vila-jacobelli', 'V1-D-555649'),
  (NULL::uuid, 'Vila Municipal I', 'vila-municipal-i', 'V1-D-550422'),
  (NULL::uuid, 'Vila Paraiba', 'vila-paraiba', 'V1-D-552664'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-555653'),
  (NULL::uuid, 'Vila Rosa', 'vila-rosa', 'V1-D-518452'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-555778'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-518454'),
  (NULL::uuid, 'Vila São Bento', 'vila-sao-bento', 'V1-D-555650'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-518431'),
  (NULL::uuid, 'Vila dos Comerciários I', 'vila-dos-comerciarios-i', 'V1-D-550420'),
  (NULL::uuid, 'Vila dos Comerciários II', 'vila-dos-comerciarios-ii', 'V1-D-550421'),
  (NULL::uuid, 'Village Mantiqueira', 'village-mantiqueira', 'V1-D-549415')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guareí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guareí', 'SP', 'guarei', 'V1-C-109178', 3518503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535592'),
  (NULL::uuid, 'Jacutinga', 'jacutinga', 'V1-D-490599'),
  (NULL::uuid, 'Ribeirão Grande', 'ribeirao-grande', 'V1-D-490598'),
  (NULL::uuid, 'Rincão', 'rincao', 'V1-D-490597'),
  (NULL::uuid, 'Sarandi', 'sarandi', 'V1-D-490594'),
  (NULL::uuid, 'Sobar', 'sobar', 'V1-D-490593'),
  (NULL::uuid, 'Vileta', 'vileta', 'V1-D-490595'),
  (NULL::uuid, 'Vitória', 'vitoria', 'V1-D-490596')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guariba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guariba', 'SP', 'guariba', 'V1-C-109179', 3518602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535806')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarujá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarujá', 'SP', 'guaruja', 'V1-C-109182', 3518701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acapulco', 'acapulco', 'V1-D-518457'),
  (NULL::uuid, 'Arujamerica', 'arujamerica', 'V1-D-492973'),
  (NULL::uuid, 'Balneario Praia do Perequê', 'balneario-praia-do-pereque', 'V1-D-518461'),
  (NULL::uuid, 'Balneário Cidade Atlântica', 'balneario-cidade-atlantica', 'V1-D-518458'),
  (NULL::uuid, 'Balneário Guarujá', 'balneario-guaruja', 'V1-D-518459'),
  (NULL::uuid, 'Balneário Mar Casado', 'balneario-mar-casado', 'V1-D-518460'),
  (NULL::uuid, 'Balneário Praia do Pernambuco', 'balneario-praia-do-pernambuco', 'V1-D-518462'),
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-518463'),
  (NULL::uuid, 'CING', 'cing', 'V1-D-549027'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-518464'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518465'),
  (NULL::uuid, 'Condomínio Arujá Country Club', 'condominio-aruja-country-club', 'V1-D-492974'),
  (NULL::uuid, 'Costão do Pernambuco', 'costao-do-pernambuco', 'V1-D-499103'),
  (NULL::uuid, 'Enseada', 'enseada', 'V1-D-499101'),
  (NULL::uuid, 'Golf Club', 'golf-club', 'V1-D-499095'),
  (NULL::uuid, 'Guararu', 'guararu', 'V1-D-1558017'),
  (NULL::uuid, 'Iporanga', 'iporanga', 'V1-D-499099'),
  (NULL::uuid, 'Itapema', 'itapema', 'V1-D-1558014'),
  (NULL::uuid, 'Jardim Acapulco', 'jardim-acapulco', 'V1-D-1560626'),
  (NULL::uuid, 'Jardim Albamar', 'jardim-albamar', 'V1-D-499371'),
  (NULL::uuid, 'Jardim Alvorada (Vicente de Carvalho)', 'jardim-alvorada-vicente-de-carvalho', 'V1-D-518469'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-518470'),
  (NULL::uuid, 'Jardim Astúrias', 'jardim-asturias', 'V1-D-518471'),
  (NULL::uuid, 'Jardim Belmar', 'jardim-belmar', 'V1-D-518472'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-549038'),
  (NULL::uuid, 'Jardim Boa Esperança (Vicente de Carvalho)', 'jardim-boa-esperanca-vicente-de-carvalho', 'V1-D-518473'),
  (NULL::uuid, 'Jardim Brasil I', 'jardim-brasil-i', 'V1-D-550374'),
  (NULL::uuid, 'Jardim Brasil II', 'jardim-brasil-ii', 'V1-D-550375'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-518474'),
  (NULL::uuid, 'Jardim Conceiçãozinha', 'jardim-conceicaozinha', 'V1-D-549039'),
  (NULL::uuid, 'Jardim Conceiçãozinha (Vicente de Carvalho)', 'jardim-conceicaozinha-vicente-de-carvalho', 'V1-D-518475'),
  (NULL::uuid, 'Jardim Cunhambebe', 'jardim-cunhambebe', 'V1-D-549035'),
  (NULL::uuid, 'Jardim Cunhambebe (Vicente de Carvalho)', 'jardim-cunhambebe-vicente-de-carvalho', 'V1-D-518476'),
  (NULL::uuid, 'Jardim Enguaguassu (Vicente de Carvalho)', 'jardim-enguaguassu-vicente-de-carvalho', 'V1-D-518479'),
  (NULL::uuid, 'Jardim Enseada', 'jardim-enseada', 'V1-D-518480'),
  (NULL::uuid, 'Jardim Esplanada do Castelo (Vicente de Carvalho)', 'jardim-esplanada-do-castelo-vicente-de-carvalho', 'V1-D-518481'),
  (NULL::uuid, 'Jardim Guaiuba', 'jardim-guaiuba', 'V1-D-518482'),
  (NULL::uuid, 'Jardim Helena Maria', 'jardim-helena-maria', 'V1-D-518483'),
  (NULL::uuid, 'Jardim Ideal', 'jardim-ideal', 'V1-D-518484'),
  (NULL::uuid, 'Jardim Las Palmas', 'jardim-las-palmas', 'V1-D-518485'),
  (NULL::uuid, 'Jardim Mar e Céu', 'jardim-mar-e-ceu', 'V1-D-518486'),
  (NULL::uuid, 'Jardim Maravilha (Vicente de Carvalho)', 'jardim-maravilha-vicente-de-carvalho', 'V1-D-518487'),
  (NULL::uuid, 'Jardim Monteiro da Cruz (Vicente de Carvalho)', 'jardim-monteiro-da-cruz-vicente-de-carvalho', 'V1-D-518488'),
  (NULL::uuid, 'Jardim Nancy', 'jardim-nancy', 'V1-D-518489'),
  (NULL::uuid, 'Jardim Pernambuco I', 'jardim-pernambuco-i', 'V1-D-499105'),
  (NULL::uuid, 'Jardim Pernambuco II', 'jardim-pernambuco-ii', 'V1-D-499104'),
  (NULL::uuid, 'Jardim Praiano', 'jardim-praiano', 'V1-D-518490'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-518491'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-518492'),
  (NULL::uuid, 'Jardim Santa Genoveva', 'jardim-santa-genoveva', 'V1-D-518493'),
  (NULL::uuid, 'Jardim Santa Isabel', 'jardim-santa-isabel', 'V1-D-518494'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-518495'),
  (NULL::uuid, 'Jardim Santana (Vicente de Carvalho)', 'jardim-santana-vicente-de-carvalho', 'V1-D-518496'),
  (NULL::uuid, 'Jardim Santense (Vicente de Carvalho)', 'jardim-santense-vicente-de-carvalho', 'V1-D-518497'),
  (NULL::uuid, 'Jardim Santo Amaro', 'jardim-santo-amaro', 'V1-D-518498'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-518499'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-518500'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-518501'),
  (NULL::uuid, 'Jardim Tejereba', 'jardim-tejereba', 'V1-D-518502'),
  (NULL::uuid, 'Jardim Três Marias', 'jardim-tres-marias', 'V1-D-518503'),
  (NULL::uuid, 'Jardim Umuarama', 'jardim-umuarama', 'V1-D-549033'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-518504'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-518505'),
  (NULL::uuid, 'Jardim das Conchas', 'jardim-das-conchas', 'V1-D-518477'),
  (NULL::uuid, 'Jardim dos Pássaros', 'jardim-dos-passaros', 'V1-D-518478'),
  (NULL::uuid, 'Loteamento João Batista Julião', 'loteamento-joao-batista-juliao', 'V1-D-518506'),
  (NULL::uuid, 'Loteamento Silex', 'loteamento-silex', 'V1-D-518507'),
  (NULL::uuid, 'Marinas Guarujá', 'marinas-guaruja', 'V1-D-499102'),
  (NULL::uuid, 'Maré Mansa', 'mare-mansa', 'V1-D-549034'),
  (NULL::uuid, 'Morrinhos', 'morrinhos', 'V1-D-518508'),
  (NULL::uuid, 'Morro Sorocotuba', 'morro-sorocotuba', 'V1-D-549031'),
  (NULL::uuid, 'Morro do Engenho', 'morro-do-engenho', 'V1-D-549029'),
  (NULL::uuid, 'Morro do Maluf', 'morro-do-maluf', 'V1-D-518509'),
  (NULL::uuid, 'Paecara', 'paecara', 'V1-D-530662'),
  (NULL::uuid, 'Park Lane', 'park-lane', 'V1-D-499301'),
  (NULL::uuid, 'Parque Enseada', 'parque-enseada', 'V1-D-518510'),
  (NULL::uuid, 'Parque Estuário (Vicente de Carvalho)', 'parque-estuario-vicente-de-carvalho', 'V1-D-518511'),
  (NULL::uuid, 'Península', 'peninsula', 'V1-D-499100'),
  (NULL::uuid, 'Pitangueiras', 'pitangueiras', 'V1-D-499625'),
  (NULL::uuid, 'Porto', 'porto', 'V1-D-1558016'),
  (NULL::uuid, 'Praia São Pedro', 'praia-sao-pedro', 'V1-D-493468'),
  (NULL::uuid, 'Santa Cruz dos Navegantes', 'santa-cruz-dos-navegantes', 'V1-D-518512'),
  (NULL::uuid, 'Sitio Conceiçãozinha (Vicente de Carvalho)', 'sitio-conceicaozinha-vicente-de-carvalho', 'V1-D-518513'),
  (NULL::uuid, 'Sítio Paecara', 'sitio-paecara', 'V1-D-549036'),
  (NULL::uuid, 'Sítio Paecara (Vicente de Carvalho)', 'sitio-paecara-vicente-de-carvalho', 'V1-D-518514'),
  (NULL::uuid, 'Sítio São Pedro', 'sitio-sao-pedro', 'V1-D-499098'),
  (NULL::uuid, 'Sítio Tijucopava', 'sitio-tijucopava', 'V1-D-499097'),
  (NULL::uuid, 'Taguaíba', 'taguaiba', 'V1-D-499096'),
  (NULL::uuid, 'Tombo', 'tombo', 'V1-D-518515'),
  (NULL::uuid, 'Tortugas', 'tortugas', 'V1-D-499094'),
  (NULL::uuid, 'Vicente de Carvalho', 'vicente-de-carvalho', 'V1-D-499757'),
  (NULL::uuid, 'Vila Alice (Vicente de Carvalho)', 'vila-alice-vicente-de-carvalho', 'V1-D-518516'),
  (NULL::uuid, 'Vila Alzira', 'vila-alzira', 'V1-D-518517'),
  (NULL::uuid, 'Vila Carla', 'vila-carla', 'V1-D-518519'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-518520'),
  (NULL::uuid, 'Vila Júlia', 'vila-julia', 'V1-D-518521'),
  (NULL::uuid, 'Vila Ligya', 'vila-ligya', 'V1-D-518522'),
  (NULL::uuid, 'Vila Luis Antônio', 'vila-luis-antonio', 'V1-D-518523'),
  (NULL::uuid, 'Vila Maia', 'vila-maia', 'V1-D-518524'),
  (NULL::uuid, 'Vila Nova Perequê', 'vila-nova-pereque', 'V1-D-549032'),
  (NULL::uuid, 'Vila Outeiro', 'vila-outeiro', 'V1-D-518525'),
  (NULL::uuid, 'Vila Rosalina', 'vila-rosalina', 'V1-D-518526'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-518527'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-518528'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-518529'),
  (NULL::uuid, 'Vila Selma', 'vila-selma', 'V1-D-549030'),
  (NULL::uuid, 'Vila Zilda', 'vila-zilda', 'V1-D-518530'),
  (NULL::uuid, 'Vila da Noite', 'vila-da-noite', 'V1-D-549028'),
  (NULL::uuid, 'Vila Áurea', 'vila-aurea', 'V1-D-549037'),
  (NULL::uuid, 'Vila Áurea (Vicente de Carvalho)', 'vila-aurea-vicente-de-carvalho', 'V1-D-518518')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarulhos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarulhos', 'SP', 'guarulhos', 'V1-C-109183', 3518800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-535931'),
  (NULL::uuid, 'Anita Garibaldi', 'anita-garibaldi', 'V1-D-553370'),
  (NULL::uuid, 'Bonsucesso', 'bonsucesso', 'V1-D-518531'),
  (NULL::uuid, 'Bosque Maia', 'bosque-maia', 'V1-D-495440'),
  (NULL::uuid, 'Camargos', 'camargos', 'V1-D-518532'),
  (NULL::uuid, 'Campos de Gopouva', 'campos-de-gopouva', 'V1-D-518533'),
  (NULL::uuid, 'Capelinha', 'capelinha', 'V1-D-492700'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-518534'),
  (NULL::uuid, 'Cerâmica São Caetano', 'ceramica-sao-caetano', 'V1-D-518535'),
  (NULL::uuid, 'Chácara Cabuçu', 'chacara-cabucu', 'V1-D-518536'),
  (NULL::uuid, 'Chácara Dora', 'chacara-dora', 'V1-D-518538'),
  (NULL::uuid, 'Chácara São Judas Tadeu', 'chacara-sao-judas-tadeu', 'V1-D-518539'),
  (NULL::uuid, 'Chácara São Luis', 'chacara-sao-luis', 'V1-D-518540'),
  (NULL::uuid, 'Chácara das Lavras', 'chacara-das-lavras', 'V1-D-529204'),
  (NULL::uuid, 'Chácara do Vovô', 'chacara-do-vovo', 'V1-D-518537'),
  (NULL::uuid, 'Cidade Aracilia', 'cidade-aracilia', 'V1-D-518541'),
  (NULL::uuid, 'Cidade Brasil', 'cidade-brasil', 'V1-D-518542'),
  (NULL::uuid, 'Cidade Industrial Satélite de São Paulo', 'cidade-industrial-satelite-de-sao-paulo', 'V1-D-518543'),
  (NULL::uuid, 'Cidade Jardim Cumbica', 'cidade-jardim-cumbica', 'V1-D-518544'),
  (NULL::uuid, 'Cidade Maia', 'cidade-maia', 'V1-D-518545'),
  (NULL::uuid, 'Cidade Martins', 'cidade-martins', 'V1-D-518546'),
  (NULL::uuid, 'Cidade Nova Bonsucesso', 'cidade-nova-bonsucesso', 'V1-D-518547'),
  (NULL::uuid, 'Cidade Parque Alvorada', 'cidade-parque-alvorada', 'V1-D-518548'),
  (NULL::uuid, 'Cidade Parque Brasília', 'cidade-parque-brasilia', 'V1-D-518549'),
  (NULL::uuid, 'Cidade Parque São Luiz', 'cidade-parque-sao-luiz', 'V1-D-518550'),
  (NULL::uuid, 'Cidade SOIMCO', 'cidade-soimco', 'V1-D-518553'),
  (NULL::uuid, 'Cidade Seródio', 'cidade-serodio', 'V1-D-518551'),
  (NULL::uuid, 'Cidade Soberana', 'cidade-soberana', 'V1-D-518552'),
  (NULL::uuid, 'Cidade Tupinambá', 'cidade-tupinamba', 'V1-D-518554'),
  (NULL::uuid, 'Cocaia', 'cocaia', 'V1-D-518555'),
  (NULL::uuid, 'Conjunto Inocoop-Bonsucesso', 'conjunto-inocoop-bonsucesso', 'V1-D-518556'),
  (NULL::uuid, 'Conjunto Marcos Freire', 'conjunto-marcos-freire', 'V1-D-543279'),
  (NULL::uuid, 'Conjunto Residencial Haroldo Veloso', 'conjunto-residencial-haroldo-veloso', 'V1-D-518557'),
  (NULL::uuid, 'Conjunto Residencial Paes de Barros', 'conjunto-residencial-paes-de-barros', 'V1-D-518558'),
  (NULL::uuid, 'Conjunto Residencial Refal', 'conjunto-residencial-refal', 'V1-D-518559'),
  (NULL::uuid, 'Cumbica', 'cumbica', 'V1-D-518560'),
  (NULL::uuid, 'Fazenda Cocaia', 'fazenda-cocaia', 'V1-D-518561'),
  (NULL::uuid, 'Gopoúva', 'gopouva', 'V1-D-518562'),
  (NULL::uuid, 'Granja Kida', 'granja-kida', 'V1-D-518564'),
  (NULL::uuid, 'Granja Nakashina', 'granja-nakashina', 'V1-D-518565'),
  (NULL::uuid, 'Granja Yoshida', 'granja-yoshida', 'V1-D-518566'),
  (NULL::uuid, 'Invernada', 'invernada', 'V1-D-1557207'),
  (NULL::uuid, 'Itapegica', 'itapegica', 'V1-D-518567'),
  (NULL::uuid, 'Jardim Acácio', 'jardim-acacio', 'V1-D-530007'),
  (NULL::uuid, 'Jardim Adriana', 'jardim-adriana', 'V1-D-518568'),
  (NULL::uuid, 'Jardim Aeródromo', 'jardim-aerodromo', 'V1-D-542102'),
  (NULL::uuid, 'Jardim Aida', 'jardim-aida', 'V1-D-518569'),
  (NULL::uuid, 'Jardim Albertina', 'jardim-albertina', 'V1-D-518571'),
  (NULL::uuid, 'Jardim Aliança', 'jardim-alianca', 'V1-D-518572'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-518573'),
  (NULL::uuid, 'Jardim Almeida Prado', 'jardim-almeida-prado', 'V1-D-518574'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-518575'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-518576'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-518577'),
  (NULL::uuid, 'Jardim Angélica', 'jardim-angelica', 'V1-D-518578'),
  (NULL::uuid, 'Jardim Anny', 'jardim-anny', 'V1-D-518579'),
  (NULL::uuid, 'Jardim Ansalca', 'jardim-ansalca', 'V1-D-518580'),
  (NULL::uuid, 'Jardim Arapongas', 'jardim-arapongas', 'V1-D-518581'),
  (NULL::uuid, 'Jardim Artidoro', 'jardim-artidoro', 'V1-D-518582'),
  (NULL::uuid, 'Jardim Arujá', 'jardim-aruja', 'V1-D-518583'),
  (NULL::uuid, 'Jardim Bananal', 'jardim-bananal', 'V1-D-518584'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-518585'),
  (NULL::uuid, 'Jardim Barbosa', 'jardim-barbosa', 'V1-D-518586'),
  (NULL::uuid, 'Jardim Baruch', 'jardim-baruch', 'V1-D-518587'),
  (NULL::uuid, 'Jardim Bebedouro', 'jardim-bebedouro', 'V1-D-518588'),
  (NULL::uuid, 'Jardim Beirute', 'jardim-beirute', 'V1-D-530022'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-518589'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-518590'),
  (NULL::uuid, 'Jardim Betel', 'jardim-betel', 'V1-D-518591'),
  (NULL::uuid, 'Jardim Bom Clima', 'jardim-bom-clima', 'V1-D-518592'),
  (NULL::uuid, 'Jardim Bondança', 'jardim-bondanca', 'V1-D-518753'),
  (NULL::uuid, 'Jardim Bonsucesso', 'jardim-bonsucesso', 'V1-D-518593'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-518594'),
  (NULL::uuid, 'Jardim Campestre', 'jardim-campestre', 'V1-D-518595'),
  (NULL::uuid, 'Jardim Capri', 'jardim-capri', 'V1-D-518596'),
  (NULL::uuid, 'Jardim Carioca', 'jardim-carioca', 'V1-D-518597'),
  (NULL::uuid, 'Jardim Carvalho', 'jardim-carvalho', 'V1-D-518598'),
  (NULL::uuid, 'Jardim Castanha', 'jardim-castanha', 'V1-D-530174'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-518600'),
  (NULL::uuid, 'Jardim Cidade São Luis', 'jardim-cidade-sao-luis', 'V1-D-518601'),
  (NULL::uuid, 'Jardim City', 'jardim-city', 'V1-D-554378'),
  (NULL::uuid, 'Jardim Cocaia', 'jardim-cocaia', 'V1-D-518602'),
  (NULL::uuid, 'Jardim Crepúsculo', 'jardim-crepusculo', 'V1-D-530518'),
  (NULL::uuid, 'Jardim Cristin Alice', 'jardim-cristin-alice', 'V1-D-537820'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-518604'),
  (NULL::uuid, 'Jardim Cumbica', 'jardim-cumbica', 'V1-D-518605'),
  (NULL::uuid, 'Jardim Célia', 'jardim-celia', 'V1-D-518599'),
  (NULL::uuid, 'Jardim Diogo', 'jardim-diogo', 'V1-D-518612'),
  (NULL::uuid, 'Jardim Divinolândia', 'jardim-divinolandia', 'V1-D-518613'),
  (NULL::uuid, 'Jardim Dona Luiza', 'jardim-dona-luiza', 'V1-D-518616'),
  (NULL::uuid, 'Jardim Dona Meri', 'jardim-dona-meri', 'V1-D-518617'),
  (NULL::uuid, 'Jardim Doraly', 'jardim-doraly', 'V1-D-518618'),
  (NULL::uuid, 'Jardim Dourado', 'jardim-dourado', 'V1-D-518620'),
  (NULL::uuid, 'Jardim Eliana', 'jardim-eliana', 'V1-D-518621'),
  (NULL::uuid, 'Jardim Elizabeth', 'jardim-elizabeth', 'V1-D-518622'),
  (NULL::uuid, 'Jardim Ema', 'jardim-ema', 'V1-D-518623'),
  (NULL::uuid, 'Jardim Eugênia', 'jardim-eugenia', 'V1-D-518624'),
  (NULL::uuid, 'Jardim Eusonia', 'jardim-eusonia', 'V1-D-518625'),
  (NULL::uuid, 'Jardim Ferrão', 'jardim-ferrao', 'V1-D-518627'),
  (NULL::uuid, 'Jardim Figueira', 'jardim-figueira', 'V1-D-518628'),
  (NULL::uuid, 'Jardim Flor da Montanha', 'jardim-flor-da-montanha', 'V1-D-518629'),
  (NULL::uuid, 'Jardim Flor do Campo', 'jardim-flor-do-campo', 'V1-D-518630'),
  (NULL::uuid, 'Jardim Fortaleza', 'jardim-fortaleza', 'V1-D-518631'),
  (NULL::uuid, 'Jardim Frizzo', 'jardim-frizzo', 'V1-D-518632'),
  (NULL::uuid, 'Jardim Fátima', 'jardim-fatima', 'V1-D-518626'),
  (NULL::uuid, 'Jardim Gabriela', 'jardim-gabriela', 'V1-D-518633'),
  (NULL::uuid, 'Jardim Giovana', 'jardim-giovana', 'V1-D-551061'),
  (NULL::uuid, 'Jardim Gonçalves', 'jardim-goncalves', 'V1-D-518634'),
  (NULL::uuid, 'Jardim Gopoúva', 'jardim-gopouva', 'V1-D-518635'),
  (NULL::uuid, 'Jardim Gracinda', 'jardim-gracinda', 'V1-D-518636'),
  (NULL::uuid, 'Jardim Guaracy', 'jardim-guaracy', 'V1-D-537631'),
  (NULL::uuid, 'Jardim Guarulhos', 'jardim-guarulhos', 'V1-D-518637'),
  (NULL::uuid, 'Jardim Guilhermino', 'jardim-guilhermino', 'V1-D-518638'),
  (NULL::uuid, 'Jardim Guimarães', 'jardim-guimaraes', 'V1-D-518639'),
  (NULL::uuid, 'Jardim Gumercindo', 'jardim-gumercindo', 'V1-D-518640'),
  (NULL::uuid, 'Jardim Gurupa', 'jardim-gurupa', 'V1-D-518641'),
  (NULL::uuid, 'Jardim Hanna', 'jardim-hanna', 'V1-D-530176'),
  (NULL::uuid, 'Jardim IV Centenário', 'jardim-iv-centenario', 'V1-D-518694'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-518642'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-518643'),
  (NULL::uuid, 'Jardim Iporanga', 'jardim-iporanga', 'V1-D-518644'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-518645'),
  (NULL::uuid, 'Jardim Irene', 'jardim-irene', 'V1-D-518646'),
  (NULL::uuid, 'Jardim Izildinha', 'jardim-izildinha', 'V1-D-518647'),
  (NULL::uuid, 'Jardim Jacy', 'jardim-jacy', 'V1-D-518648'),
  (NULL::uuid, 'Jardim Jade', 'jardim-jade', 'V1-D-518649'),
  (NULL::uuid, 'Jardim Joemi', 'jardim-joemi', 'V1-D-518650'),
  (NULL::uuid, 'Jardim Jovaia', 'jardim-jovaia', 'V1-D-518651'),
  (NULL::uuid, 'Jardim Kawamoto', 'jardim-kawamoto', 'V1-D-518652'),
  (NULL::uuid, 'Jardim Kida', 'jardim-kida', 'V1-D-518653'),
  (NULL::uuid, 'Jardim Kátia', 'jardim-katia', 'V1-D-548488'),
  (NULL::uuid, 'Jardim Las Vegas', 'jardim-las-vegas', 'V1-D-518654'),
  (NULL::uuid, 'Jardim Leblon', 'jardim-leblon', 'V1-D-518655'),
  (NULL::uuid, 'Jardim Leda', 'jardim-leda', 'V1-D-518656'),
  (NULL::uuid, 'Jardim Leila', 'jardim-leila', 'V1-D-518657'),
  (NULL::uuid, 'Jardim Lenize', 'jardim-lenize', 'V1-D-518658'),
  (NULL::uuid, 'Jardim Luciara', 'jardim-luciara', 'V1-D-518659'),
  (NULL::uuid, 'Jardim Madeirense', 'jardim-madeirense', 'V1-D-518660'),
  (NULL::uuid, 'Jardim Maia', 'jardim-maia', 'V1-D-518661'),
  (NULL::uuid, 'Jardim Maria Aparecida', 'jardim-maria-aparecida', 'V1-D-518662'),
  (NULL::uuid, 'Jardim Maria Clara', 'jardim-maria-clara', 'V1-D-550111'),
  (NULL::uuid, 'Jardim Maria Dirce', 'jardim-maria-dirce', 'V1-D-518664'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-518665'),
  (NULL::uuid, 'Jardim Maria Joana', 'jardim-maria-joana', 'V1-D-518666'),
  (NULL::uuid, 'Jardim Maria de Lourdes', 'jardim-maria-de-lourdes', 'V1-D-518663'),
  (NULL::uuid, 'Jardim Maria do Carmo', 'jardim-maria-do-carmo', 'V1-D-543250'),
  (NULL::uuid, 'Jardim Marilena', 'jardim-marilena', 'V1-D-518667'),
  (NULL::uuid, 'Jardim Mediterrâneo', 'jardim-mediterraneo', 'V1-D-543178'),
  (NULL::uuid, 'Jardim Miriam', 'jardim-miriam', 'V1-D-518668'),
  (NULL::uuid, 'Jardim Monte Alegre', 'jardim-monte-alegre', 'V1-D-518670'),
  (NULL::uuid, 'Jardim Monte Alto', 'jardim-monte-alto', 'V1-D-534334'),
  (NULL::uuid, 'Jardim Monte Carmelo', 'jardim-monte-carmelo', 'V1-D-518671'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-518672'),
  (NULL::uuid, 'Jardim Moreira', 'jardim-moreira', 'V1-D-518673'),
  (NULL::uuid, 'Jardim Munhoz', 'jardim-munhoz', 'V1-D-518674'),
  (NULL::uuid, 'Jardim Munira', 'jardim-munira', 'V1-D-540651'),
  (NULL::uuid, 'Jardim Mônaco', 'jardim-monaco', 'V1-D-518669'),
  (NULL::uuid, 'Jardim Nazaret', 'jardim-nazaret', 'V1-D-518675'),
  (NULL::uuid, 'Jardim Normandia', 'jardim-normandia', 'V1-D-518676'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-518677'),
  (NULL::uuid, 'Jardim Nova Canaã', 'jardim-nova-canaa', 'V1-D-551116'),
  (NULL::uuid, 'Jardim Nova Cidade', 'jardim-nova-cidade', 'V1-D-530183'),
  (NULL::uuid, 'Jardim Nova Guarulhos', 'jardim-nova-guarulhos', 'V1-D-518679'),
  (NULL::uuid, 'Jardim Nova Ipanema', 'jardim-nova-ipanema', 'V1-D-518680'),
  (NULL::uuid, 'Jardim Nova Taboão', 'jardim-nova-taboao', 'V1-D-518681'),
  (NULL::uuid, 'Jardim Novo Iporanga', 'jardim-novo-iporanga', 'V1-D-518682'),
  (NULL::uuid, 'Jardim Novo Itaim', 'jardim-novo-itaim', 'V1-D-554038'),
  (NULL::uuid, 'Jardim Novo Portugal', 'jardim-novo-portugal', 'V1-D-518683'),
  (NULL::uuid, 'Jardim Odete', 'jardim-odete', 'V1-D-530023'),
  (NULL::uuid, 'Jardim Okuyama', 'jardim-okuyama', 'V1-D-530519'),
  (NULL::uuid, 'Jardim Oliveira', 'jardim-oliveira', 'V1-D-518684'),
  (NULL::uuid, 'Jardim Oliveira I', 'jardim-oliveira-i', 'V1-D-550109'),
  (NULL::uuid, 'Jardim Oliveira II', 'jardim-oliveira-ii', 'V1-D-550110'),
  (NULL::uuid, 'Jardim Ottawa', 'jardim-ottawa', 'V1-D-518685'),
  (NULL::uuid, 'Jardim Palmira', 'jardim-palmira', 'V1-D-518686'),
  (NULL::uuid, 'Jardim Paraventi', 'jardim-paraventi', 'V1-D-518688'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-518687'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-518689'),
  (NULL::uuid, 'Jardim Pereira', 'jardim-pereira', 'V1-D-518690'),
  (NULL::uuid, 'Jardim Pinhal', 'jardim-pinhal', 'V1-D-518691'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-518692'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-548881'),
  (NULL::uuid, 'Jardim Ponte Alta I', 'jardim-ponte-alta-i', 'V1-D-518772'),
  (NULL::uuid, 'Jardim Ponte Alta II', 'jardim-ponte-alta-ii', 'V1-D-530172'),
  (NULL::uuid, 'Jardim Presidente Dutra', 'jardim-presidente-dutra', 'V1-D-518693'),
  (NULL::uuid, 'Jardim Princesa', 'jardim-princesa', 'V1-D-550023'),
  (NULL::uuid, 'Jardim Regina', 'jardim-regina', 'V1-D-518695'),
  (NULL::uuid, 'Jardim Renee', 'jardim-renee', 'V1-D-518696'),
  (NULL::uuid, 'Jardim Renzo', 'jardim-renzo', 'V1-D-492678'),
  (NULL::uuid, 'Jardim Rizzo', 'jardim-rizzo', 'V1-D-518697'),
  (NULL::uuid, 'Jardim Rodolfo', 'jardim-rodolfo', 'V1-D-550665'),
  (NULL::uuid, 'Jardim Rodrigues', 'jardim-rodrigues', 'V1-D-518698'),
  (NULL::uuid, 'Jardim Rosa de Franca', 'jardim-rosa-de-franca', 'V1-D-518699'),
  (NULL::uuid, 'Jardim Rosana', 'jardim-rosana', 'V1-D-518700'),
  (NULL::uuid, 'Jardim Rossi', 'jardim-rossi', 'V1-D-518701'),
  (NULL::uuid, 'Jardim Santa Beatriz', 'jardim-santa-beatriz', 'V1-D-518703'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-518702'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-518704'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-518705'),
  (NULL::uuid, 'Jardim Santa Edwirges', 'jardim-santa-edwirges', 'V1-D-530516'),
  (NULL::uuid, 'Jardim Santa Emilia', 'jardim-santa-emilia', 'V1-D-518706'),
  (NULL::uuid, 'Jardim Santa Francisca', 'jardim-santa-francisca', 'V1-D-518707'),
  (NULL::uuid, 'Jardim Santa Gema', 'jardim-santa-gema', 'V1-D-518708'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-518709'),
  (NULL::uuid, 'Jardim Santa Inês', 'jardim-santa-ines', 'V1-D-518710'),
  (NULL::uuid, 'Jardim Santa Lídia', 'jardim-santa-lidia', 'V1-D-529210'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-518711'),
  (NULL::uuid, 'Jardim Santa Mena', 'jardim-santa-mena', 'V1-D-518712'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-537962'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-518713'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-518714'),
  (NULL::uuid, 'Jardim Santa Vicência', 'jardim-santa-vicencia', 'V1-D-518715'),
  (NULL::uuid, 'Jardim Santo Afonso', 'jardim-santo-afonso', 'V1-D-518716'),
  (NULL::uuid, 'Jardim Santo Eduardo', 'jardim-santo-eduardo', 'V1-D-518717'),
  (NULL::uuid, 'Jardim Santo Expedito', 'jardim-santo-expedito', 'V1-D-518718'),
  (NULL::uuid, 'Jardim Scyntila', 'jardim-scyntila', 'V1-D-518733'),
  (NULL::uuid, 'Jardim Silvestre', 'jardim-silvestre', 'V1-D-518734'),
  (NULL::uuid, 'Jardim Silvia', 'jardim-silvia', 'V1-D-518736'),
  (NULL::uuid, 'Jardim Sueli', 'jardim-sueli', 'V1-D-518735'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-518719'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-518720'),
  (NULL::uuid, 'Jardim São Gabriel', 'jardim-sao-gabriel', 'V1-D-518721'),
  (NULL::uuid, 'Jardim São Geraldo', 'jardim-sao-geraldo', 'V1-D-518722'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-518724'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-518725'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-518723'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-518726'),
  (NULL::uuid, 'Jardim São Luis', 'jardim-sao-luis', 'V1-D-518727'),
  (NULL::uuid, 'Jardim São Manoel', 'jardim-sao-manoel', 'V1-D-518728'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-518729'),
  (NULL::uuid, 'Jardim São Ricardo', 'jardim-sao-ricardo', 'V1-D-518730'),
  (NULL::uuid, 'Jardim São Roberto', 'jardim-sao-roberto', 'V1-D-518731'),
  (NULL::uuid, 'Jardim São Vicente', 'jardim-sao-vicente', 'V1-D-518732'),
  (NULL::uuid, 'Jardim Tabatinga', 'jardim-tabatinga', 'V1-D-518737'),
  (NULL::uuid, 'Jardim Taboão', 'jardim-taboao', 'V1-D-518738'),
  (NULL::uuid, 'Jardim Tamassia', 'jardim-tamassia', 'V1-D-518739'),
  (NULL::uuid, 'Jardim Terezópolis', 'jardim-terezopolis', 'V1-D-518740'),
  (NULL::uuid, 'Jardim Testae', 'jardim-testae', 'V1-D-518741'),
  (NULL::uuid, 'Jardim Tijuco', 'jardim-tijuco', 'V1-D-518742'),
  (NULL::uuid, 'Jardim Toscana', 'jardim-toscana', 'V1-D-518743'),
  (NULL::uuid, 'Jardim Tranqüilidade', 'jardim-tranquilidade', 'V1-D-518744'),
  (NULL::uuid, 'Jardim Uirapuru', 'jardim-uirapuru', 'V1-D-518745'),
  (NULL::uuid, 'Jardim Valéria', 'jardim-valeria', 'V1-D-518746'),
  (NULL::uuid, 'Jardim Vanira', 'jardim-vanira', 'V1-D-518747'),
  (NULL::uuid, 'Jardim Vera', 'jardim-vera', 'V1-D-518748'),
  (NULL::uuid, 'Jardim Vermelhão', 'jardim-vermelhao', 'V1-D-549312'),
  (NULL::uuid, 'Jardim Vida Nova', 'jardim-vida-nova', 'V1-D-550112'),
  (NULL::uuid, 'Jardim Vila Galvão', 'jardim-vila-galvao', 'V1-D-518749'),
  (NULL::uuid, 'Jardim Vila Rica', 'jardim-vila-rica', 'V1-D-518750'),
  (NULL::uuid, 'Jardim Zaira', 'jardim-zaira', 'V1-D-518751'),
  (NULL::uuid, 'Jardim Zimbardi', 'jardim-zimbardi', 'V1-D-518752'),
  (NULL::uuid, 'Jardim da Mamãe', 'jardim-da-mamae', 'V1-D-518606'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-518607'),
  (NULL::uuid, 'Jardim das Andorinhas', 'jardim-das-andorinhas', 'V1-D-518608'),
  (NULL::uuid, 'Jardim das Hortências', 'jardim-das-hortencias', 'V1-D-518609'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-518610'),
  (NULL::uuid, 'Jardim do Papai', 'jardim-do-papai', 'V1-D-518614'),
  (NULL::uuid, 'Jardim do Triunfo', 'jardim-do-triunfo', 'V1-D-518615'),
  (NULL::uuid, 'Jardim dos Afonsos', 'jardim-dos-afonsos', 'V1-D-518619'),
  (NULL::uuid, 'Jardim dos Cardoso', 'jardim-dos-cardoso', 'V1-D-549208'),
  (NULL::uuid, 'Jardim dos Olivas', 'jardim-dos-olivas', 'V1-D-543021'),
  (NULL::uuid, 'Jardim dos Pimentas', 'jardim-dos-pimentas', 'V1-D-518611'),
  (NULL::uuid, 'Jardim Álamo', 'jardim-alamo', 'V1-D-518570'),
  (NULL::uuid, 'Macedo', 'macedo', 'V1-D-518754'),
  (NULL::uuid, 'Mato das Cobras', 'mato-das-cobras', 'V1-D-1557208'),
  (NULL::uuid, 'Mikail II', 'mikail-ii', 'V1-D-530021'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-1557209'),
  (NULL::uuid, 'Nova Ponte Alta', 'nova-ponte-alta', 'V1-D-537976'),
  (NULL::uuid, 'Orquidiama Parque Ribeirão', 'orquidiama-parque-ribeirao', 'V1-D-529202'),
  (NULL::uuid, 'Parque Cecap', 'parque-cecap', 'V1-D-553510'),
  (NULL::uuid, 'Parque Continental', 'parque-continental', 'V1-D-518756'),
  (NULL::uuid, 'Parque Continental I', 'parque-continental-i', 'V1-D-530140'),
  (NULL::uuid, 'Parque Continental II', 'parque-continental-ii', 'V1-D-530142'),
  (NULL::uuid, 'Parque Continental III', 'parque-continental-iii', 'V1-D-530207'),
  (NULL::uuid, 'Parque Continental IV', 'parque-continental-iv', 'V1-D-535959'),
  (NULL::uuid, 'Parque Flamengo', 'parque-flamengo', 'V1-D-534310'),
  (NULL::uuid, 'Parque Gonçalves Junior', 'parque-goncalves-junior', 'V1-D-518758'),
  (NULL::uuid, 'Parque Industrial Arami', 'parque-industrial-arami', 'V1-D-553032'),
  (NULL::uuid, 'Parque Industrial Cumbica', 'parque-industrial-cumbica', 'V1-D-518759'),
  (NULL::uuid, 'Parque Industrial do Jardim São Geraldo', 'parque-industrial-do-jardim-sao-geraldo', 'V1-D-530062'),
  (NULL::uuid, 'Parque Jandaia', 'parque-jandaia', 'V1-D-518760'),
  (NULL::uuid, 'Parque Jandaia II', 'parque-jandaia-ii', 'V1-D-551117'),
  (NULL::uuid, 'Parque Jurema', 'parque-jurema', 'V1-D-518761'),
  (NULL::uuid, 'Parque Marabá', 'parque-maraba', 'V1-D-518762'),
  (NULL::uuid, 'Parque Maria Helena', 'parque-maria-helena', 'V1-D-518763'),
  (NULL::uuid, 'Parque Mikail', 'parque-mikail', 'V1-D-518764'),
  (NULL::uuid, 'Parque Novo Mundo', 'parque-novo-mundo', 'V1-D-492677'),
  (NULL::uuid, 'Parque Piratininga', 'parque-piratininga', 'V1-D-553133'),
  (NULL::uuid, 'Parque Primavera', 'parque-primavera', 'V1-D-530019'),
  (NULL::uuid, 'Parque Renato Maia', 'parque-renato-maia', 'V1-D-518765'),
  (NULL::uuid, 'Parque Residencial Bambi', 'parque-residencial-bambi', 'V1-D-529205'),
  (NULL::uuid, 'Parque Santo Agostinho', 'parque-santo-agostinho', 'V1-D-529407'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-518766'),
  (NULL::uuid, 'Parque Santos Dumont', 'parque-santos-dumont', 'V1-D-518767'),
  (NULL::uuid, 'Parque São Miguel', 'parque-sao-miguel', 'V1-D-518769'),
  (NULL::uuid, 'Parque Uirapuru', 'parque-uirapuru', 'V1-D-518770'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-530024'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-518757'),
  (NULL::uuid, 'Parque das Seringueiras', 'parque-das-seringueiras', 'V1-D-545896'),
  (NULL::uuid, 'Picanço', 'picanco', 'V1-D-518771'),
  (NULL::uuid, 'Ponte Grande', 'ponte-grande', 'V1-D-518773'),
  (NULL::uuid, 'Portal dos Gramados', 'portal-dos-gramados', 'V1-D-535954'),
  (NULL::uuid, 'Porto', 'porto', 'V1-D-518774'),
  (NULL::uuid, 'Porto da Igreja', 'porto-da-igreja', 'V1-D-518755'),
  (NULL::uuid, 'Recanto Bom Jesus', 'recanto-bom-jesus', 'V1-D-518775'),
  (NULL::uuid, 'Recanto do Sol', 'recanto-do-sol', 'V1-D-518776'),
  (NULL::uuid, 'Recreio São Jorge', 'recreio-sao-jorge', 'V1-D-518777'),
  (NULL::uuid, 'Residencial Cerconi', 'residencial-cerconi', 'V1-D-530020'),
  (NULL::uuid, 'Residencial Mazzei', 'residencial-mazzei', 'V1-D-535953'),
  (NULL::uuid, 'Residencial Parque Cumbica', 'residencial-parque-cumbica', 'V1-D-518778'),
  (NULL::uuid, 'Sanatório do Padre Bento', 'sanatorio-do-padre-bento', 'V1-D-518779'),
  (NULL::uuid, 'Sede', 'sede', 'V1-D-518781'),
  (NULL::uuid, 'São Roque', 'sao-roque', 'V1-D-518780'),
  (NULL::uuid, 'Sítio São Francisco', 'sitio-sao-francisco', 'V1-D-544226'),
  (NULL::uuid, 'Sítio dos Britos', 'sitio-dos-britos', 'V1-D-554032'),
  (NULL::uuid, 'Sítios de Recreio "Rober"', 'sitios-de-recreio-rober', 'V1-D-542992'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-518782'),
  (NULL::uuid, 'Torres Tibagy', 'torres-tibagy', 'V1-D-554102'),
  (NULL::uuid, 'Tranquilidade', 'tranquilidade', 'V1-D-1557210'),
  (NULL::uuid, 'Vale dos Machados', 'vale-dos-machados', 'V1-D-544067'),
  (NULL::uuid, 'Vila Adelaide Perella', 'vila-adelaide-perella', 'V1-D-518785'),
  (NULL::uuid, 'Vila Adelita', 'vila-adelita', 'V1-D-518786'),
  (NULL::uuid, 'Vila Aeroporto', 'vila-aeroporto', 'V1-D-518787'),
  (NULL::uuid, 'Vila Aliança', 'vila-alianca', 'V1-D-518788'),
  (NULL::uuid, 'Vila Almeida', 'vila-almeida', 'V1-D-518789'),
  (NULL::uuid, 'Vila Alzira', 'vila-alzira', 'V1-D-518790'),
  (NULL::uuid, 'Vila Anny', 'vila-anny', 'V1-D-518791'),
  (NULL::uuid, 'Vila Antonieta', 'vila-antonieta', 'V1-D-518792'),
  (NULL::uuid, 'Vila Aprazível', 'vila-aprazivel', 'V1-D-518793'),
  (NULL::uuid, 'Vila Augusta', 'vila-augusta', 'V1-D-518794'),
  (NULL::uuid, 'Vila Bananal', 'vila-bananal', 'V1-D-518795'),
  (NULL::uuid, 'Vila Bancária', 'vila-bancaria', 'V1-D-518796'),
  (NULL::uuid, 'Vila Barbosa', 'vila-barbosa', 'V1-D-518797'),
  (NULL::uuid, 'Vila Barros', 'vila-barros', 'V1-D-518798'),
  (NULL::uuid, 'Vila Bernardino', 'vila-bernardino', 'V1-D-518799'),
  (NULL::uuid, 'Vila Bom Lar', 'vila-bom-lar', 'V1-D-518800'),
  (NULL::uuid, 'Vila Branca', 'vila-branca', 'V1-D-553134'),
  (NULL::uuid, 'Vila Bremen', 'vila-bremen', 'V1-D-518801'),
  (NULL::uuid, 'Vila Calegari', 'vila-calegari', 'V1-D-518802'),
  (NULL::uuid, 'Vila Camargos', 'vila-camargos', 'V1-D-518803'),
  (NULL::uuid, 'Vila Capitão Rabelo', 'vila-capitao-rabelo', 'V1-D-518804'),
  (NULL::uuid, 'Vila Carioca', 'vila-carioca', 'V1-D-518805'),
  (NULL::uuid, 'Vila Carmela I', 'vila-carmela-i', 'V1-D-518806'),
  (NULL::uuid, 'Vila Carmela II', 'vila-carmela-ii', 'V1-D-518807'),
  (NULL::uuid, 'Vila Cavadas', 'vila-cavadas', 'V1-D-518808'),
  (NULL::uuid, 'Vila Clotilde', 'vila-clotilde', 'V1-D-518809'),
  (NULL::uuid, 'Vila Cocaia', 'vila-cocaia', 'V1-D-529456'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-518810'),
  (NULL::uuid, 'Vila Dona Antonia', 'vila-dona-antonia', 'V1-D-518816'),
  (NULL::uuid, 'Vila Edgar', 'vila-edgar', 'V1-D-518817'),
  (NULL::uuid, 'Vila Endres', 'vila-endres', 'V1-D-518818'),
  (NULL::uuid, 'Vila Esplanada', 'vila-esplanada', 'V1-D-518819'),
  (NULL::uuid, 'Vila Ester', 'vila-ester', 'V1-D-518820'),
  (NULL::uuid, 'Vila Fanganielo', 'vila-fanganielo', 'V1-D-518821'),
  (NULL::uuid, 'Vila Fiuza', 'vila-fiuza', 'V1-D-518823'),
  (NULL::uuid, 'Vila Flora', 'vila-flora', 'V1-D-518824'),
  (NULL::uuid, 'Vila Flórida', 'vila-florida', 'V1-D-518825'),
  (NULL::uuid, 'Vila Francisco Mineiro', 'vila-francisco-mineiro', 'V1-D-518826'),
  (NULL::uuid, 'Vila Fátima', 'vila-fatima', 'V1-D-518822'),
  (NULL::uuid, 'Vila GPM', 'vila-gpm', 'V1-D-530514'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-518827'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-518828'),
  (NULL::uuid, 'Vila Girassol', 'vila-girassol', 'V1-D-518829'),
  (NULL::uuid, 'Vila Gopoúva', 'vila-gopouva', 'V1-D-518830'),
  (NULL::uuid, 'Vila Harmonia', 'vila-harmonia', 'V1-D-518831'),
  (NULL::uuid, 'Vila Hermínia', 'vila-herminia', 'V1-D-518832'),
  (NULL::uuid, 'Vila Hulda', 'vila-hulda', 'V1-D-518833'),
  (NULL::uuid, 'Vila Imaculada', 'vila-imaculada', 'V1-D-518834'),
  (NULL::uuid, 'Vila Iris', 'vila-iris', 'V1-D-518835'),
  (NULL::uuid, 'Vila Itai', 'vila-itai', 'V1-D-518836'),
  (NULL::uuid, 'Vila Itapegica', 'vila-itapegica', 'V1-D-518837'),
  (NULL::uuid, 'Vila Itapoan', 'vila-itapoan', 'V1-D-518838'),
  (NULL::uuid, 'Vila Izabel', 'vila-izabel', 'V1-D-518839'),
  (NULL::uuid, 'Vila Izinha', 'vila-izinha', 'V1-D-518840'),
  (NULL::uuid, 'Vila Kida', 'vila-kida', 'V1-D-518841'),
  (NULL::uuid, 'Vila Lanzara', 'vila-lanzara', 'V1-D-518842'),
  (NULL::uuid, 'Vila Laurita', 'vila-laurita', 'V1-D-518843'),
  (NULL::uuid, 'Vila Leda', 'vila-leda', 'V1-D-518844'),
  (NULL::uuid, 'Vila Leonor', 'vila-leonor', 'V1-D-518845'),
  (NULL::uuid, 'Vila Lidio Santana', 'vila-lidio-santana', 'V1-D-518846'),
  (NULL::uuid, 'Vila Marajó', 'vila-marajo', 'V1-D-518847'),
  (NULL::uuid, 'Vila Maranduba', 'vila-maranduba', 'V1-D-518848'),
  (NULL::uuid, 'Vila Maria Luiza', 'vila-maria-luiza', 'V1-D-518849'),
  (NULL::uuid, 'Vila Maria Tereza', 'vila-maria-tereza', 'V1-D-518850'),
  (NULL::uuid, 'Vila Maricy', 'vila-maricy', 'V1-D-518851'),
  (NULL::uuid, 'Vila Marilda', 'vila-marilda', 'V1-D-518852'),
  (NULL::uuid, 'Vila Melliani', 'vila-melliani', 'V1-D-518853'),
  (NULL::uuid, 'Vila Mesquita', 'vila-mesquita', 'V1-D-518854'),
  (NULL::uuid, 'Vila Militar de Cumbica', 'vila-militar-de-cumbica', 'V1-D-518855'),
  (NULL::uuid, 'Vila Milton', 'vila-milton', 'V1-D-518856'),
  (NULL::uuid, 'Vila Miriam', 'vila-miriam', 'V1-D-518857'),
  (NULL::uuid, 'Vila Miss Velta', 'vila-miss-velta', 'V1-D-518858'),
  (NULL::uuid, 'Vila Monteiro Lobato', 'vila-monteiro-lobato', 'V1-D-518859'),
  (NULL::uuid, 'Vila Moreira', 'vila-moreira', 'V1-D-518860'),
  (NULL::uuid, 'Vila Nisia', 'vila-nisia', 'V1-D-518861'),
  (NULL::uuid, 'Vila Nossa Senhora de Fátima', 'vila-nossa-senhora-de-fatima', 'V1-D-518862'),
  (NULL::uuid, 'Vila Nova Bonsucesso', 'vila-nova-bonsucesso', 'V1-D-518863'),
  (NULL::uuid, 'Vila Nova Cumbica', 'vila-nova-cumbica', 'V1-D-518864'),
  (NULL::uuid, 'Vila Nova União', 'vila-nova-uniao', 'V1-D-530679'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-535955'),
  (NULL::uuid, 'Vila Otilia', 'vila-otilia', 'V1-D-518865'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-518866'),
  (NULL::uuid, 'Vila Pascoal', 'vila-pascoal', 'V1-D-518867'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-518868'),
  (NULL::uuid, 'Vila Pedro Moreira', 'vila-pedro-moreira', 'V1-D-518869'),
  (NULL::uuid, 'Vila Pires', 'vila-pires', 'V1-D-518870'),
  (NULL::uuid, 'Vila Planalto', 'vila-planalto', 'V1-D-518871'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-518872'),
  (NULL::uuid, 'Vila Queiroz', 'vila-queiroz', 'V1-D-518873'),
  (NULL::uuid, 'Vila Rachid', 'vila-rachid', 'V1-D-518874'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-549903'),
  (NULL::uuid, 'Vila Renata', 'vila-renata', 'V1-D-518875'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-530144'),
  (NULL::uuid, 'Vila Rio de Janeiro', 'vila-rio-de-janeiro', 'V1-D-518876'),
  (NULL::uuid, 'Vila Ristori', 'vila-ristori', 'V1-D-518877'),
  (NULL::uuid, 'Vila Rosa Minelia', 'vila-rosa-minelia', 'V1-D-518878'),
  (NULL::uuid, 'Vila Rosália', 'vila-rosalia', 'V1-D-518879'),
  (NULL::uuid, 'Vila Rute', 'vila-rute', 'V1-D-518880'),
  (NULL::uuid, 'Vila SOIMCO', 'vila-soimco', 'V1-D-518903'),
  (NULL::uuid, 'Vila Sabatino', 'vila-sabatino', 'V1-D-518881'),
  (NULL::uuid, 'Vila Sadokim', 'vila-sadokim', 'V1-D-518882'),
  (NULL::uuid, 'Vila Saiago', 'vila-saiago', 'V1-D-518883'),
  (NULL::uuid, 'Vila Sant Anna', 'vila-sant-anna', 'V1-D-518884'),
  (NULL::uuid, 'Vila Santa Maria', 'vila-santa-maria', 'V1-D-518885'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-518886'),
  (NULL::uuid, 'Vila Silveira', 'vila-silveira', 'V1-D-518900'),
  (NULL::uuid, 'Vila Sirena', 'vila-sirena', 'V1-D-518901'),
  (NULL::uuid, 'Vila Sorocabana', 'vila-sorocabana', 'V1-D-518904'),
  (NULL::uuid, 'Vila Souza', 'vila-souza', 'V1-D-518905'),
  (NULL::uuid, 'Vila São Caetano', 'vila-sao-caetano', 'V1-D-518887'),
  (NULL::uuid, 'Vila São Carlos', 'vila-sao-carlos', 'V1-D-518888'),
  (NULL::uuid, 'Vila São Gabriel', 'vila-sao-gabriel', 'V1-D-518889'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-518892'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-518893'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-518890'),
  (NULL::uuid, 'Vila São João Batista', 'vila-sao-joao-batista', 'V1-D-518891'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-518894'),
  (NULL::uuid, 'Vila São Luis', 'vila-sao-luis', 'V1-D-518895'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-518896'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-518897'),
  (NULL::uuid, 'Vila São Rafael', 'vila-sao-rafael', 'V1-D-518898'),
  (NULL::uuid, 'Vila São Ricardo', 'vila-sao-ricardo', 'V1-D-518899'),
  (NULL::uuid, 'Vila Sítio dos Morros', 'vila-sitio-dos-morros', 'V1-D-518902'),
  (NULL::uuid, 'Vila Tibagi', 'vila-tibagi', 'V1-D-518906'),
  (NULL::uuid, 'Vila Tijuco', 'vila-tijuco', 'V1-D-518907'),
  (NULL::uuid, 'Vila Trabalhista', 'vila-trabalhista', 'V1-D-518908'),
  (NULL::uuid, 'Vila União', 'vila-uniao', 'V1-D-530060'),
  (NULL::uuid, 'Vila Venditti', 'vila-venditti', 'V1-D-518909'),
  (NULL::uuid, 'Vila Vicentina', 'vila-vicentina', 'V1-D-518910'),
  (NULL::uuid, 'Vila Yaya', 'vila-yaya', 'V1-D-518911'),
  (NULL::uuid, 'Vila Zaira', 'vila-zaira', 'V1-D-518912'),
  (NULL::uuid, 'Vila Zamataro', 'vila-zamataro', 'V1-D-518913'),
  (NULL::uuid, 'Vila Zanardi', 'vila-zanardi', 'V1-D-518914'),
  (NULL::uuid, 'Vila da Fábrica', 'vila-da-fabrica', 'V1-D-518811'),
  (NULL::uuid, 'Vila das Bandeiras', 'vila-das-bandeiras', 'V1-D-518812'),
  (NULL::uuid, 'Vila das Castanhas', 'vila-das-castanhas', 'V1-D-518813'),
  (NULL::uuid, 'Vila das Malvinas', 'vila-das-malvinas', 'V1-D-530515'),
  (NULL::uuid, 'Vila das Palmeiras', 'vila-das-palmeiras', 'V1-D-518814'),
  (NULL::uuid, 'Vila dos Telles', 'vila-dos-telles', 'V1-D-518783'),
  (NULL::uuid, 'Várzea do Palácio', 'varzea-do-palacio', 'V1-D-518784'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1557211'),
  (NULL::uuid, 'Água Azul', 'agua-azul', 'V1-D-529203'),
  (NULL::uuid, 'Água Chata', 'agua-chata', 'V1-D-544066')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guatapará/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guatapará', 'SP', 'guatapara', 'V1-C-109184', 3518859, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537580')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518859
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guzolândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guzolândia', 'SP', 'guzolandia', 'V1-C-109185', 3518909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3518909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Herculândia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Herculândia', 'SP', 'herculandia', 'V1-C-109186', 3519006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535815')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Holambra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Holambra', 'SP', 'holambra', 'V1-C-109187', 3519055, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535669'),
  (NULL::uuid, 'Chácaras Camanducaia', 'chacaras-camanducaia', 'V1-D-491879'),
  (NULL::uuid, 'Jardim das Tulipas', 'jardim-das-tulipas', 'V1-D-490802'),
  (NULL::uuid, 'Parque Ipês', 'parque-ipes', 'V1-D-492510'),
  (NULL::uuid, 'Parque Residencial Nova Holanda', 'parque-residencial-nova-holanda', 'V1-D-491720'),
  (NULL::uuid, 'Pedra Grande', 'pedra-grande', 'V1-D-492067'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492051')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3519055
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

