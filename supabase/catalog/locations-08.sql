-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Sorocaba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sorocaba', 'SP', 'sorocaba', 'V1-C-109696', 3552205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia dos Laranjais', 'aldeia-dos-laranjais', 'V1-D-491614'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-491086'),
  (NULL::uuid, 'Altos do Trujillo', 'altos-do-trujillo', 'V1-D-495378'),
  (NULL::uuid, 'Além Linha', 'alem-linha', 'V1-D-527264'),
  (NULL::uuid, 'Além Ponte', 'alem-ponte', 'V1-D-527265'),
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-527268'),
  (NULL::uuid, 'Aparecidinha', 'aparecidinha', 'V1-D-533495'),
  (NULL::uuid, 'Bairro da Vossoroca', 'bairro-da-vossoroca', 'V1-D-553804'),
  (NULL::uuid, 'Bairro dos Morros', 'bairro-dos-morros', 'V1-D-1561539'),
  (NULL::uuid, 'Bananal', 'bananal', 'V1-D-492208'),
  (NULL::uuid, 'Barreirinho', 'barreirinho', 'V1-D-493294'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-527271'),
  (NULL::uuid, 'Bom Jardim', 'bom-jardim', 'V1-D-494511'),
  (NULL::uuid, 'Bosque dos Eucaliptos', 'bosque-dos-eucaliptos', 'V1-D-494594'),
  (NULL::uuid, 'Brigadeiro Tobias', 'brigadeiro-tobias', 'V1-D-527273'),
  (NULL::uuid, 'CESO - Centro Empresarial de Sorocaba', 'ceso-centro-empresarial-de-sorocaba', 'V1-D-1560956'),
  (NULL::uuid, 'Caguassu', 'caguassu', 'V1-D-527274'),
  (NULL::uuid, 'Cajuru do Sul', 'cajuru-do-sul', 'V1-D-527275'),
  (NULL::uuid, 'Campininha', 'campininha', 'V1-D-494704'),
  (NULL::uuid, 'Caputera', 'caputera', 'V1-D-527276'),
  (NULL::uuid, 'Caximba', 'caximba', 'V1-D-494401'),
  (NULL::uuid, 'Central Parque Sorocaba', 'central-parque-sorocaba', 'V1-D-527278'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-527279'),
  (NULL::uuid, 'Cerrado', 'cerrado', 'V1-D-494826'),
  (NULL::uuid, 'Chácara Refúgio', 'chacara-refugio', 'V1-D-1561514'),
  (NULL::uuid, 'Chácara São João', 'chacara-sao-joao', 'V1-D-1561415'),
  (NULL::uuid, 'Chácara Terras de São Lucas', 'chacara-terras-de-sao-lucas', 'V1-D-1561126'),
  (NULL::uuid, 'Chácara Três Marias', 'chacara-tres-marias', 'V1-D-527286'),
  (NULL::uuid, 'Chácara do Galera', 'chacara-do-galera', 'V1-D-1560969'),
  (NULL::uuid, 'Chácaras Ana Maria', 'chacaras-ana-maria', 'V1-D-1561124'),
  (NULL::uuid, 'Chácaras Antão Arruda', 'chacaras-antao-arruda', 'V1-D-1561231'),
  (NULL::uuid, 'Chácaras Barreiro', 'chacaras-barreiro', 'V1-D-1561213'),
  (NULL::uuid, 'Chácaras Castanheira', 'chacaras-castanheira', 'V1-D-1561462'),
  (NULL::uuid, 'Chácaras Reunidas Maria', 'chacaras-reunidas-maria', 'V1-D-1561497'),
  (NULL::uuid, 'Chácaras Reunidas Patrízia', 'chacaras-reunidas-patrizia', 'V1-D-1560922'),
  (NULL::uuid, 'Chácaras Reunidas São Jorge', 'chacaras-reunidas-sao-jorge', 'V1-D-527288'),
  (NULL::uuid, 'Chácaras São Judas Tadeu', 'chacaras-sao-judas-tadeu', 'V1-D-1561591'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-527289'),
  (NULL::uuid, 'City Castelo', 'city-castelo', 'V1-D-492583'),
  (NULL::uuid, 'Ciudade Jardim', 'ciudade-jardim', 'V1-D-1561435'),
  (NULL::uuid, 'Comunidade União', 'comunidade-uniao', 'V1-D-1560941'),
  (NULL::uuid, 'Comunidade Urbana Ipanema Ville', 'comunidade-urbana-ipanema-ville', 'V1-D-1561576'),
  (NULL::uuid, 'Comunidade Urbana Jardim Itapemirim', 'comunidade-urbana-jardim-itapemirim', 'V1-D-1561498'),
  (NULL::uuid, 'Comunidade Urbana Jardim Kauany', 'comunidade-urbana-jardim-kauany', 'V1-D-1561577'),
  (NULL::uuid, 'Condominio Alphaville', 'condominio-alphaville', 'V1-D-494469'),
  (NULL::uuid, 'Condominio Alta Vista', 'condominio-alta-vista', 'V1-D-494468'),
  (NULL::uuid, 'Condominio Angelo Vial', 'condominio-angelo-vial', 'V1-D-494510'),
  (NULL::uuid, 'Condominio Bosque Ipanema', 'condominio-bosque-ipanema', 'V1-D-494813'),
  (NULL::uuid, 'Condominio Boulevard Victoria', 'condominio-boulevard-victoria', 'V1-D-494600'),
  (NULL::uuid, 'Condominio Branca Lua', 'condominio-branca-lua', 'V1-D-494698'),
  (NULL::uuid, 'Condominio Chácara Santa Maria', 'condominio-chacara-santa-maria', 'V1-D-494835'),
  (NULL::uuid, 'Condominio Fazenda Imperial', 'condominio-fazenda-imperial', 'V1-D-495377'),
  (NULL::uuid, 'Condominio Giverny', 'condominio-giverny', 'V1-D-494599'),
  (NULL::uuid, 'Condominio Ibirapuera', 'condominio-ibirapuera', 'V1-D-494588'),
  (NULL::uuid, 'Condominio Isaura', 'condominio-isaura', 'V1-D-494697'),
  (NULL::uuid, 'Condominio Karolyne', 'condominio-karolyne', 'V1-D-494466'),
  (NULL::uuid, 'Condominio La Fontana', 'condominio-la-fontana', 'V1-D-494593'),
  (NULL::uuid, 'Condominio Lago da Boa Vista', 'condominio-lago-da-boa-vista', 'V1-D-495375'),
  (NULL::uuid, 'Condominio Moradas de São Guilherme', 'condominio-moradas-de-sao-guilherme', 'V1-D-494414'),
  (NULL::uuid, 'Condominio Portal do Morumbi', 'condominio-portal-do-morumbi', 'V1-D-494800'),
  (NULL::uuid, 'Condominio Portal dos Bandeirantes', 'condominio-portal-dos-bandeirantes', 'V1-D-494391'),
  (NULL::uuid, 'Condominio PortoBello', 'condominio-portobello', 'V1-D-494801'),
  (NULL::uuid, 'Condominio Principes', 'condominio-principes', 'V1-D-494694'),
  (NULL::uuid, 'Condominio Pérola', 'condominio-perola', 'V1-D-494413'),
  (NULL::uuid, 'Condominio Reserva Olga', 'condominio-reserva-olga', 'V1-D-494411'),
  (NULL::uuid, 'Condominio Residencial Renaissance', 'condominio-residencial-renaissance', 'V1-D-494840'),
  (NULL::uuid, 'Condominio Solar Do Bosque', 'condominio-solar-do-bosque', 'V1-D-494512'),
  (NULL::uuid, 'Condominio Terra Nova', 'condominio-terra-nova', 'V1-D-494398'),
  (NULL::uuid, 'Condominio Via Reggio', 'condominio-via-reggio', 'V1-D-494693'),
  (NULL::uuid, 'Condominio Vila Azul', 'condominio-vila-azul', 'V1-D-494804'),
  (NULL::uuid, 'Condominio Vila Suiça', 'condominio-vila-suica', 'V1-D-494590'),
  (NULL::uuid, 'Condominio Villa Chiari', 'condominio-villa-chiari', 'V1-D-493838'),
  (NULL::uuid, 'Condominio Villa D Ampizzo', 'condominio-villa-d-ampizzo', 'V1-D-494596'),
  (NULL::uuid, 'Condominio Villa Grimaldi', 'condominio-villa-grimaldi', 'V1-D-494691'),
  (NULL::uuid, 'Condominio Villa Verona', 'condominio-villa-verona', 'V1-D-494839'),
  (NULL::uuid, 'Condominio Villa do Bosque', 'condominio-villa-do-bosque', 'V1-D-494827'),
  (NULL::uuid, 'Condominio Village Sarria', 'condominio-village-sarria', 'V1-D-494589'),
  (NULL::uuid, 'Condominio Village Siriema', 'condominio-village-siriema', 'V1-D-494395'),
  (NULL::uuid, 'Condominio Villagio Di Treviso Residencial Club', 'condominio-villagio-di-treviso-residencial-club', 'V1-D-494405'),
  (NULL::uuid, 'Condomínio Aldeia da Mata', 'condominio-aldeia-da-mata', 'V1-D-494421'),
  (NULL::uuid, 'Condomínio Bayard', 'condominio-bayard', 'V1-D-494699'),
  (NULL::uuid, 'Condomínio Bela Vista', 'condominio-bela-vista', 'V1-D-494825'),
  (NULL::uuid, 'Condomínio Bella Europa', 'condominio-bella-europa', 'V1-D-494420'),
  (NULL::uuid, 'Condomínio Bosque São Bento II', 'condominio-bosque-sao-bento-ii', 'V1-D-494419'),
  (NULL::uuid, 'Condomínio Campos do Conde', 'condominio-campos-do-conde', 'V1-D-494788'),
  (NULL::uuid, 'Condomínio Chacara Ondina', 'condominio-chacara-ondina', 'V1-D-494796'),
  (NULL::uuid, 'Condomínio Chácara Sônia Maria', 'condominio-chacara-sonia-maria', 'V1-D-493143'),
  (NULL::uuid, 'Condomínio Club Vale Do Lago', 'condominio-club-vale-do-lago', 'V1-D-1561595'),
  (NULL::uuid, 'Condomínio Clube Reserva do Lago', 'condominio-clube-reserva-do-lago', 'V1-D-1561597'),
  (NULL::uuid, 'Condomínio Constantino Matucci', 'condominio-constantino-matucci', 'V1-D-493775'),
  (NULL::uuid, 'Condomínio Dacha', 'condominio-dacha', 'V1-D-494268'),
  (NULL::uuid, 'Condomínio Di Parma', 'condominio-di-parma', 'V1-D-494797'),
  (NULL::uuid, 'Condomínio Edificio Jardim Lenira', 'condominio-edificio-jardim-lenira', 'V1-D-493756'),
  (NULL::uuid, 'Condomínio Elegance', 'condominio-elegance', 'V1-D-494400'),
  (NULL::uuid, 'Condomínio Empresarial Panamericano', 'condominio-empresarial-panamericano', 'V1-D-1561209'),
  (NULL::uuid, 'Condomínio Encanto', 'condominio-encanto', 'V1-D-493275'),
  (NULL::uuid, 'Condomínio Evidence', 'condominio-evidence', 'V1-D-493675'),
  (NULL::uuid, 'Condomínio Família Granatti', 'condominio-familia-granatti', 'V1-D-493135'),
  (NULL::uuid, 'Condomínio Fazenda Jequitibá', 'condominio-fazenda-jequitiba', 'V1-D-493329'),
  (NULL::uuid, 'Condomínio Giardino di Ravello', 'condominio-giardino-di-ravello', 'V1-D-1561136'),
  (NULL::uuid, 'Condomínio Golden Park Alfa', 'condominio-golden-park-alfa', 'V1-D-494841'),
  (NULL::uuid, 'Condomínio Golden Park Residence', 'condominio-golden-park-residence', 'V1-D-493774'),
  (NULL::uuid, 'Condomínio Golden Park Sigma', 'condominio-golden-park-sigma', 'V1-D-493328'),
  (NULL::uuid, 'Condomínio Granja Deolinda', 'condominio-granja-deolinda', 'V1-D-494824'),
  (NULL::uuid, 'Condomínio Green Garden', 'condominio-green-garden', 'V1-D-494416'),
  (NULL::uuid, 'Condomínio Horizonte de Sorocaba', 'condominio-horizonte-de-sorocaba', 'V1-D-495376'),
  (NULL::uuid, 'Condomínio Horto Florestal I', 'condominio-horto-florestal-i', 'V1-D-493142'),
  (NULL::uuid, 'Condomínio Horto Florestal II', 'condominio-horto-florestal-ii', 'V1-D-493141'),
  (NULL::uuid, 'Condomínio Horto Florestal III', 'condominio-horto-florestal-iii', 'V1-D-493140'),
  (NULL::uuid, 'Condomínio Horto Florestal IV', 'condominio-horto-florestal-iv', 'V1-D-492381'),
  (NULL::uuid, 'Condomínio Ibiti Reserva', 'condominio-ibiti-reserva', 'V1-D-494598'),
  (NULL::uuid, 'Condomínio Ibiti do Paço', 'condominio-ibiti-do-paco', 'V1-D-493773'),
  (NULL::uuid, 'Condomínio Jardim Portugal', 'condominio-jardim-portugal', 'V1-D-494798'),
  (NULL::uuid, 'Condomínio Jardim das Colinas', 'condominio-jardim-das-colinas', 'V1-D-1561603'),
  (NULL::uuid, 'Condomínio Lago Azul', 'condominio-lago-azul', 'V1-D-494509'),
  (NULL::uuid, 'Condomínio Lar Dallas', 'condominio-lar-dallas', 'V1-D-1560855'),
  (NULL::uuid, 'Condomínio Lar Montreal', 'condominio-lar-montreal', 'V1-D-1561486'),
  (NULL::uuid, 'Condomínio Le Parc Itavuvu', 'condominio-le-parc-itavuvu', 'V1-D-1560859'),
  (NULL::uuid, 'Condomínio Marbella', 'condominio-marbella', 'V1-D-493755'),
  (NULL::uuid, 'Condomínio Mirante de Ipanema', 'condominio-mirante-de-ipanema', 'V1-D-494696'),
  (NULL::uuid, 'Condomínio Mont Blanc', 'condominio-mont-blanc', 'V1-D-493771'),
  (NULL::uuid, 'Condomínio Monte Bello', 'condominio-monte-bello', 'V1-D-494415'),
  (NULL::uuid, 'Condomínio Morada Das Artes', 'condominio-morada-das-artes', 'V1-D-494399'),
  (NULL::uuid, 'Condomínio Morada das Américas', 'condominio-morada-das-americas', 'V1-D-494592'),
  (NULL::uuid, 'Condomínio Morro Alto', 'condominio-morro-alto', 'V1-D-494799'),
  (NULL::uuid, 'Condomínio Olga Ville', 'condominio-olga-ville', 'V1-D-493753'),
  (NULL::uuid, 'Condomínio Parque Esplanada', 'condominio-parque-esplanada', 'V1-D-493056'),
  (NULL::uuid, 'Condomínio Parque Salém', 'condominio-parque-salem', 'V1-D-1560929'),
  (NULL::uuid, 'Condomínio Parque das Árvores', 'condominio-parque-das-arvores', 'V1-D-494802'),
  (NULL::uuid, 'Condomínio Portal da Primavera', 'condominio-portal-da-primavera', 'V1-D-494695'),
  (NULL::uuid, 'Condomínio Portal da Raposo', 'condominio-portal-da-raposo', 'V1-D-494412'),
  (NULL::uuid, 'Condomínio Portal do Saira II', 'condominio-portal-do-saira-ii', 'V1-D-493384'),
  (NULL::uuid, 'Condomínio Real Villas Europa', 'condominio-real-villas-europa', 'V1-D-493326'),
  (NULL::uuid, 'Condomínio Residencial Aeroporto', 'condominio-residencial-aeroporto', 'V1-D-494803'),
  (NULL::uuid, 'Condomínio Residencial Bella Fiore', 'condominio-residencial-bella-fiore', 'V1-D-1561221'),
  (NULL::uuid, 'Condomínio Residencial Castanheira', 'condominio-residencial-castanheira', 'V1-D-494811'),
  (NULL::uuid, 'Condomínio Residencial Dunas', 'condominio-residencial-dunas', 'V1-D-1561223'),
  (NULL::uuid, 'Condomínio Residencial Dálias', 'condominio-residencial-dalias', 'V1-D-494422'),
  (NULL::uuid, 'Condomínio Residencial Estoril', 'condominio-residencial-estoril', 'V1-D-1560637'),
  (NULL::uuid, 'Condomínio Residencial Gramados', 'condominio-residencial-gramados', 'V1-D-493767'),
  (NULL::uuid, 'Condomínio Residencial Itália', 'condominio-residencial-italia', 'V1-D-1560937'),
  (NULL::uuid, 'Condomínio Residencial Jardim', 'condominio-residencial-jardim', 'V1-D-1559959'),
  (NULL::uuid, 'Condomínio Residencial Planalto', 'condominio-residencial-planalto', 'V1-D-491731'),
  (NULL::uuid, 'Condomínio Residencial Spazio Saragoza', 'condominio-residencial-spazio-saragoza', 'V1-D-1561457'),
  (NULL::uuid, 'Condomínio Residencial Tropeiros', 'condominio-residencial-tropeiros', 'V1-D-493839'),
  (NULL::uuid, 'Condomínio Residencial Valença', 'condominio-residencial-valenca', 'V1-D-494396'),
  (NULL::uuid, 'Condomínio Residencial Village D''Avignon', 'condominio-residencial-village-davignon', 'V1-D-527291'),
  (NULL::uuid, 'Condomínio Residencial Village Salermo', 'condominio-residencial-village-salermo', 'V1-D-493754'),
  (NULL::uuid, 'Condomínio Residencial Village Splendore', 'condominio-residencial-village-splendore', 'V1-D-492382'),
  (NULL::uuid, 'Condomínio Residencial Village Vert', 'condominio-residencial-village-vert', 'V1-D-527290'),
  (NULL::uuid, 'Condomínio San Lorenzo', 'condominio-san-lorenzo', 'V1-D-494410'),
  (NULL::uuid, 'Condomínio San Paolo', 'condominio-san-paolo', 'V1-D-494409'),
  (NULL::uuid, 'Condomínio Sartori Di Vicenza', 'condominio-sartori-di-vicenza', 'V1-D-494465'),
  (NULL::uuid, 'Condomínio Spazio Santorini', 'condominio-spazio-santorini', 'V1-D-1561441'),
  (NULL::uuid, 'Condomínio Spazio Splendido', 'condominio-spazio-splendido', 'V1-D-494591'),
  (NULL::uuid, 'Condomínio Sunset', 'condominio-sunset', 'V1-D-494597'),
  (NULL::uuid, 'Condomínio Terras de São Francisco', 'condominio-terras-de-sao-francisco', 'V1-D-556621'),
  (NULL::uuid, 'Condomínio Terras de São Lucas', 'condominio-terras-de-sao-lucas', 'V1-D-490734'),
  (NULL::uuid, 'Condomínio Tivoli Park', 'condominio-tivoli-park', 'V1-D-493770'),
  (NULL::uuid, 'Condomínio Torremolinos', 'condominio-torremolinos', 'V1-D-494397'),
  (NULL::uuid, 'Condomínio Vale das Águas', 'condominio-vale-das-aguas', 'V1-D-494408'),
  (NULL::uuid, 'Condomínio Vale do Lago', 'condominio-vale-do-lago', 'V1-D-494836'),
  (NULL::uuid, 'Condomínio Verde Vale', 'condominio-verde-vale', 'V1-D-494407'),
  (NULL::uuid, 'Condomínio Vila Imperial', 'condominio-vila-imperial', 'V1-D-494690'),
  (NULL::uuid, 'Condomínio Vila Inglesa', 'condominio-vila-inglesa', 'V1-D-494806'),
  (NULL::uuid, 'Condomínio Vila Olympia', 'condominio-vila-olympia', 'V1-D-493769'),
  (NULL::uuid, 'Condomínio Villa Allegro', 'condominio-villa-allegro', 'V1-D-494786'),
  (NULL::uuid, 'Condomínio Villa Damalfi', 'condominio-villa-damalfi', 'V1-D-494508'),
  (NULL::uuid, 'Condomínio Villa Flora', 'condominio-villa-flora', 'V1-D-494805'),
  (NULL::uuid, 'Condomínio Villa Florença', 'condominio-villa-florenca', 'V1-D-1561215'),
  (NULL::uuid, 'Condomínio Villa di Treviso', 'condominio-villa-di-treviso', 'V1-D-1561436'),
  (NULL::uuid, 'Condomínio Village Colina do Sol', 'condominio-village-colina-do-sol', 'V1-D-493772'),
  (NULL::uuid, 'Condomínio Village Saint Claire', 'condominio-village-saint-claire', 'V1-D-493768'),
  (NULL::uuid, 'Condomínio Villagio Di Lucca', 'condominio-villagio-di-lucca', 'V1-D-494406'),
  (NULL::uuid, 'Condomínio Villagio Milano', 'condominio-villagio-milano', 'V1-D-493385'),
  (NULL::uuid, 'Condomínio Villagio Vita Bella', 'condominio-villagio-vita-bella', 'V1-D-494692'),
  (NULL::uuid, 'Condomínio Vista Garden', 'condominio-vista-garden', 'V1-D-1561455'),
  (NULL::uuid, 'Condomínio Vista Verde', 'condominio-vista-verde', 'V1-D-1561048'),
  (NULL::uuid, 'Condomínio Vivendas de Sorocaba', 'condominio-vivendas-de-sorocaba', 'V1-D-1561099'),
  (NULL::uuid, 'Condomínio Vizzon Ville', 'condominio-vizzon-ville', 'V1-D-494703'),
  (NULL::uuid, 'Condomínio dos Pássaros', 'condominio-dos-passaros', 'V1-D-494418'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Ulisses Guimarães', 'conjunto-habitacional-doutor-ulisses-guimaraes', 'V1-D-527294'),
  (NULL::uuid, 'Conjunto Habitacional Herbert de Souza', 'conjunto-habitacional-herbert-de-souza', 'V1-D-527292'),
  (NULL::uuid, 'Conjunto Habitacional Júlio de Mesquita Filho', 'conjunto-habitacional-julio-de-mesquita-filho', 'V1-D-527293'),
  (NULL::uuid, 'Conjunto Habitacional Professor Benedicto Cleto', 'conjunto-habitacional-professor-benedicto-cleto', 'V1-D-530696'),
  (NULL::uuid, 'Conjunto Residencial Jardim Villagio Torino', 'conjunto-residencial-jardim-villagio-torino', 'V1-D-493592'),
  (NULL::uuid, 'Cândido Ribeiro', 'candido-ribeiro', 'V1-D-1560992'),
  (NULL::uuid, 'Distrital', 'distrital', 'V1-D-494587'),
  (NULL::uuid, 'Distrito Bacaetava', 'distrito-bacaetava', 'V1-D-494647'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-491625'),
  (NULL::uuid, 'Fazenda Alta Vista', 'fazenda-alta-vista', 'V1-D-494417'),
  (NULL::uuid, 'Genebra Morros', 'genebra-morros', 'V1-D-494394'),
  (NULL::uuid, 'Granja Olga I', 'granja-olga-i', 'V1-D-527299'),
  (NULL::uuid, 'Granja Olga II', 'granja-olga-ii', 'V1-D-548502'),
  (NULL::uuid, 'Granja Olga III', 'granja-olga-iii', 'V1-D-527301'),
  (NULL::uuid, 'Green Valley', 'green-valley', 'V1-D-494404'),
  (NULL::uuid, 'Habiteto - Ana Paula Eleutério', 'habiteto-ana-paula-eleuterio', 'V1-D-530698'),
  (NULL::uuid, 'Horto Florestal', 'horto-florestal', 'V1-D-555505'),
  (NULL::uuid, 'Ibiti Royal Park', 'ibiti-royal-park', 'V1-D-552317'),
  (NULL::uuid, 'Inhayba', 'inhayba', 'V1-D-549467'),
  (NULL::uuid, 'Ipanema Ville', 'ipanema-ville', 'V1-D-527305'),
  (NULL::uuid, 'Ipanema das Pedras', 'ipanema-das-pedras', 'V1-D-527360'),
  (NULL::uuid, 'Ipanema do Meio', 'ipanema-do-meio', 'V1-D-527304'),
  (NULL::uuid, 'Ipatinga', 'ipatinga', 'V1-D-527403'),
  (NULL::uuid, 'Ipiranga', 'ipiranga', 'V1-D-527306'),
  (NULL::uuid, 'Iporanga', 'iporanga', 'V1-D-527307'),
  (NULL::uuid, 'Itavuvu', 'itavuvu', 'V1-D-552191'),
  (NULL::uuid, 'Itinga', 'itinga', 'V1-D-493601'),
  (NULL::uuid, 'Jardim Abaeté', 'jardim-abaete', 'V1-D-527311'),
  (NULL::uuid, 'Jardim Abatiá', 'jardim-abatia', 'V1-D-527312'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-527315'),
  (NULL::uuid, 'Jardim Alegria', 'jardim-alegria', 'V1-D-527316'),
  (NULL::uuid, 'Jardim Alpes de Sorocaba', 'jardim-alpes-de-sorocaba', 'V1-D-554902'),
  (NULL::uuid, 'Jardim Alpino', 'jardim-alpino', 'V1-D-1561080'),
  (NULL::uuid, 'Jardim Altos do Ipanema', 'jardim-altos-do-ipanema', 'V1-D-1561333'),
  (NULL::uuid, 'Jardim Altos do Itavuvu', 'jardim-altos-do-itavuvu', 'V1-D-527317'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-527318'),
  (NULL::uuid, 'Jardim Amalia', 'jardim-amalia', 'V1-D-549841'),
  (NULL::uuid, 'Jardim Americano', 'jardim-americano', 'V1-D-527320'),
  (NULL::uuid, 'Jardim Ametista', 'jardim-ametista', 'V1-D-1560909'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-527319'),
  (NULL::uuid, 'Jardim Ana Maria', 'jardim-ana-maria', 'V1-D-527321'),
  (NULL::uuid, 'Jardim Ana Moreno', 'jardim-ana-moreno', 'V1-D-1560761'),
  (NULL::uuid, 'Jardim Andrea Pilungo', 'jardim-andrea-pilungo', 'V1-D-1561227'),
  (NULL::uuid, 'Jardim Antônio Gomes', 'jardim-antonio-gomes', 'V1-D-1560902'),
  (NULL::uuid, 'Jardim Arco Íris', 'jardim-arco-iris', 'V1-D-491588'),
  (NULL::uuid, 'Jardim Aristocrata', 'jardim-aristocrata', 'V1-D-1561418'),
  (NULL::uuid, 'Jardim Astro', 'jardim-astro', 'V1-D-549839'),
  (NULL::uuid, 'Jardim Atílio Silvano', 'jardim-atilio-silvano', 'V1-D-527326'),
  (NULL::uuid, 'Jardim Avore Pilungo', 'jardim-avore-pilungo', 'V1-D-527327'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-527328'),
  (NULL::uuid, 'Jardim Baronesa', 'jardim-baronesa', 'V1-D-1561482'),
  (NULL::uuid, 'Jardim Barros França', 'jardim-barros-franca', 'V1-D-1561243'),
  (NULL::uuid, 'Jardim Barão de Tatuí', 'jardim-barao-de-tatui', 'V1-D-1561521'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-1561203'),
  (NULL::uuid, 'Jardim Belvedere', 'jardim-belvedere', 'V1-D-1561459'),
  (NULL::uuid, 'Jardim Bermejo', 'jardim-bermejo', 'V1-D-1561471'),
  (NULL::uuid, 'Jardim Bertanha', 'jardim-bertanha', 'V1-D-527333'),
  (NULL::uuid, 'Jardim Betânia', 'jardim-betania', 'V1-D-527334'),
  (NULL::uuid, 'Jardim Boa Esperança', 'jardim-boa-esperanca', 'V1-D-527335'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-527336'),
  (NULL::uuid, 'Jardim Bonsucesso', 'jardim-bonsucesso', 'V1-D-535152'),
  (NULL::uuid, 'Jardim Botucatu', 'jardim-botucatu', 'V1-D-527338'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-527337'),
  (NULL::uuid, 'Jardim Brasilândia', 'jardim-brasilandia', 'V1-D-527339'),
  (NULL::uuid, 'Jardim Brigadeiro', 'jardim-brigadeiro', 'V1-D-1561046'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-527341'),
  (NULL::uuid, 'Jardim Camila', 'jardim-camila', 'V1-D-527342'),
  (NULL::uuid, 'Jardim Campos do Conde', 'jardim-campos-do-conde', 'V1-D-1561207'),
  (NULL::uuid, 'Jardim Campos do Conde II', 'jardim-campos-do-conde-ii', 'V1-D-1560931'),
  (NULL::uuid, 'Jardim Capitão', 'jardim-capitao', 'V1-D-527343'),
  (NULL::uuid, 'Jardim Carandá', 'jardim-caranda', 'V1-D-1561335'),
  (NULL::uuid, 'Jardim Cardoso', 'jardim-cardoso', 'V1-D-551306'),
  (NULL::uuid, 'Jardim Carmen Blanco', 'jardim-carmen-blanco', 'V1-D-1561090'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-527344'),
  (NULL::uuid, 'Jardim Casa Branca', 'jardim-casa-branca', 'V1-D-527345'),
  (NULL::uuid, 'Jardim Casagrande', 'jardim-casagrande', 'V1-D-1560914'),
  (NULL::uuid, 'Jardim Castanheira', 'jardim-castanheira', 'V1-D-1561461'),
  (NULL::uuid, 'Jardim Celeste', 'jardim-celeste', 'V1-D-527346'),
  (NULL::uuid, 'Jardim Celisa Maria', 'jardim-celisa-maria', 'V1-D-1561000'),
  (NULL::uuid, 'Jardim Colinas de São Guilherme', 'jardim-colinas-de-sao-guilherme', 'V1-D-1561341'),
  (NULL::uuid, 'Jardim Colinas do Sol', 'jardim-colinas-do-sol', 'V1-D-1560959'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-494689'),
  (NULL::uuid, 'Jardim Colégio', 'jardim-colegio', 'V1-D-1561522'),
  (NULL::uuid, 'Jardim Conceição', 'jardim-conceicao', 'V1-D-1561042'),
  (NULL::uuid, 'Jardim Constantino Matucci', 'jardim-constantino-matucci', 'V1-D-527352'),
  (NULL::uuid, 'Jardim Copaíba', 'jardim-copaiba', 'V1-D-548677'),
  (NULL::uuid, 'Jardim Costa Dias', 'jardim-costa-dias', 'V1-D-491134'),
  (NULL::uuid, 'Jardim Cruz de Ferro', 'jardim-cruz-de-ferro', 'V1-D-1561572'),
  (NULL::uuid, 'Jardim Cruzeiro do Sul', 'jardim-cruzeiro-do-sul', 'V1-D-527354'),
  (NULL::uuid, 'Jardim Dacha Sorocaba', 'jardim-dacha-sorocaba', 'V1-D-1561332'),
  (NULL::uuid, 'Jardim Das Pedras', 'jardim-das-pedras', 'V1-D-494686'),
  (NULL::uuid, 'Jardim Dias Lopes', 'jardim-dias-lopes', 'V1-D-1560768'),
  (NULL::uuid, 'Jardim Dois Corações', 'jardim-dois-coracoes', 'V1-D-527365'),
  (NULL::uuid, 'Jardim Dona Tereza', 'jardim-dona-tereza', 'V1-D-1560915'),
  (NULL::uuid, 'Jardim Doutor Tavares', 'jardim-doutor-tavares', 'V1-D-1560970'),
  (NULL::uuid, 'Jardim Débora', 'jardim-debora', 'V1-D-1561496'),
  (NULL::uuid, 'Jardim Eden Ville', 'jardim-eden-ville', 'V1-D-549200'),
  (NULL::uuid, 'Jardim Edgar Marques', 'jardim-edgar-marques', 'V1-D-527371'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-1561469'),
  (NULL::uuid, 'Jardim Eliana', 'jardim-eliana', 'V1-D-493602'),
  (NULL::uuid, 'Jardim Elisabeth', 'jardim-elisabeth', 'V1-D-1560924'),
  (NULL::uuid, 'Jardim Eltonville', 'jardim-eltonville', 'V1-D-527373'),
  (NULL::uuid, 'Jardim Embaixador', 'jardim-embaixador', 'V1-D-527375'),
  (NULL::uuid, 'Jardim Empresarial Alfa', 'jardim-empresarial-alfa', 'V1-D-1561144'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-527376'),
  (NULL::uuid, 'Jardim Eucalíptos', 'jardim-eucaliptos', 'V1-D-1560861'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-527377'),
  (NULL::uuid, 'Jardim Excelsior', 'jardim-excelsior', 'V1-D-527378'),
  (NULL::uuid, 'Jardim Faculdade', 'jardim-faculdade', 'V1-D-527379'),
  (NULL::uuid, 'Jardim Ferreira', 'jardim-ferreira', 'V1-D-527381'),
  (NULL::uuid, 'Jardim Flamboyant', 'jardim-flamboyant', 'V1-D-543060'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-1561643'),
  (NULL::uuid, 'Jardim Francini', 'jardim-francini', 'V1-D-527383'),
  (NULL::uuid, 'Jardim Germiniani', 'jardim-germiniani', 'V1-D-527385'),
  (NULL::uuid, 'Jardim Golden Park Residencial', 'jardim-golden-park-residencial', 'V1-D-552770'),
  (NULL::uuid, 'Jardim Golden Park Residencial II', 'jardim-golden-park-residencial-ii', 'V1-D-1561336'),
  (NULL::uuid, 'Jardim Gonçalves', 'jardim-goncalves', 'V1-D-527386'),
  (NULL::uuid, 'Jardim Gramados de Sorocaba', 'jardim-gramados-de-sorocaba', 'V1-D-527387'),
  (NULL::uuid, 'Jardim Granja Deolinda', 'jardim-granja-deolinda', 'V1-D-1561143'),
  (NULL::uuid, 'Jardim Guadalajara', 'jardim-guadalajara', 'V1-D-527388'),
  (NULL::uuid, 'Jardim Guadalupe', 'jardim-guadalupe', 'V1-D-527389'),
  (NULL::uuid, 'Jardim Guaporé', 'jardim-guapore', 'V1-D-1561510'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-527393'),
  (NULL::uuid, 'Jardim Guaíba', 'jardim-guaiba', 'V1-D-527391'),
  (NULL::uuid, 'Jardim Guaíba II', 'jardim-guaiba-ii', 'V1-D-492209'),
  (NULL::uuid, 'Jardim Gulaberto Moreira', 'jardim-gulaberto-moreira', 'V1-D-1560764'),
  (NULL::uuid, 'Jardim Gutierres', 'jardim-gutierres', 'V1-D-527414'),
  (NULL::uuid, 'Jardim Habitacional', 'jardim-habitacional', 'V1-D-1561523'),
  (NULL::uuid, 'Jardim Harmonia', 'jardim-harmonia', 'V1-D-527394'),
  (NULL::uuid, 'Jardim Helena Cristina', 'jardim-helena-cristina', 'V1-D-527395'),
  (NULL::uuid, 'Jardim Henrique', 'jardim-henrique', 'V1-D-527396'),
  (NULL::uuid, 'Jardim Horizonte', 'jardim-horizonte', 'V1-D-543055'),
  (NULL::uuid, 'Jardim Horizontes de Sorocaba', 'jardim-horizontes-de-sorocaba', 'V1-D-1561088'),
  (NULL::uuid, 'Jardim Humberto de Campos', 'jardim-humberto-de-campos', 'V1-D-543061'),
  (NULL::uuid, 'Jardim Hungares', 'jardim-hungares', 'V1-D-527397'),
  (NULL::uuid, 'Jardim Ibiti do Paço', 'jardim-ibiti-do-paco', 'V1-D-527398'),
  (NULL::uuid, 'Jardim Icatu', 'jardim-icatu', 'V1-D-494393'),
  (NULL::uuid, 'Jardim Iguatemi', 'jardim-iguatemi', 'V1-D-493953'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-527401'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-527402'),
  (NULL::uuid, 'Jardim Ipatinga', 'jardim-ipatinga', 'V1-D-493255'),
  (NULL::uuid, 'Jardim Ipiranga (Lilú)', 'jardim-ipiranga-lilu', 'V1-D-1561429'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-527404'),
  (NULL::uuid, 'Jardim Isafer', 'jardim-isafer', 'V1-D-491956'),
  (NULL::uuid, 'Jardim Isaura', 'jardim-isaura', 'V1-D-527407'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-1561495'),
  (NULL::uuid, 'Jardim Itanguá', 'jardim-itangua', 'V1-D-527408'),
  (NULL::uuid, 'Jardim Itanguá II', 'jardim-itangua-ii', 'V1-D-1561426'),
  (NULL::uuid, 'Jardim Itapemirim', 'jardim-itapemirim', 'V1-D-527410'),
  (NULL::uuid, 'Jardim Itapoã', 'jardim-itapoa', 'V1-D-1561581'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-527411'),
  (NULL::uuid, 'Jardim Itatinga', 'jardim-itatinga', 'V1-D-1561599'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-491715'),
  (NULL::uuid, 'Jardim Izabel', 'jardim-izabel', 'V1-D-1561529'),
  (NULL::uuid, 'Jardim J S Carvalho', 'jardim-j-s-carvalho', 'V1-D-527504'),
  (NULL::uuid, 'Jardim Jatobá', 'jardim-jatoba', 'V1-D-527412'),
  (NULL::uuid, 'Jardim Josane', 'jardim-josane', 'V1-D-527415'),
  (NULL::uuid, 'Jardim João Gutierres', 'jardim-joao-gutierres', 'V1-D-1561094'),
  (NULL::uuid, 'Jardim Judith', 'jardim-judith', 'V1-D-527416'),
  (NULL::uuid, 'Jardim Juliana', 'jardim-juliana', 'V1-D-527417'),
  (NULL::uuid, 'Jardim Le France', 'jardim-le-france', 'V1-D-1560846'),
  (NULL::uuid, 'Jardim Leandro', 'jardim-leandro', 'V1-D-1560986'),
  (NULL::uuid, 'Jardim Leandro Dromani', 'jardim-leandro-dromani', 'V1-D-527418'),
  (NULL::uuid, 'Jardim Lena', 'jardim-lena', 'V1-D-1560928'),
  (NULL::uuid, 'Jardim Leocádia', 'jardim-leocadia', 'V1-D-527419'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-527420'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-527423'),
  (NULL::uuid, 'Jardim Los Angeles II', 'jardim-los-angeles-ii', 'V1-D-492581'),
  (NULL::uuid, 'Jardim Luciana Maria', 'jardim-luciana-maria', 'V1-D-527425'),
  (NULL::uuid, 'Jardim Luciana Maria II', 'jardim-luciana-maria-ii', 'V1-D-492580'),
  (NULL::uuid, 'Jardim Magnólias', 'jardim-magnolias', 'V1-D-1561468'),
  (NULL::uuid, 'Jardim Marcelo Augusto', 'jardim-marcelo-augusto', 'V1-D-527429'),
  (NULL::uuid, 'Jardim Marco Antônio', 'jardim-marco-antonio', 'V1-D-527430'),
  (NULL::uuid, 'Jardim Maria', 'jardim-maria', 'V1-D-1561380'),
  (NULL::uuid, 'Jardim Maria Antônia Prado', 'jardim-maria-antonia-prado', 'V1-D-527434'),
  (NULL::uuid, 'Jardim Maria Cristina', 'jardim-maria-cristina', 'V1-D-527435'),
  (NULL::uuid, 'Jardim Maria Elvira', 'jardim-maria-elvira', 'V1-D-551307'),
  (NULL::uuid, 'Jardim Maria Eugênia', 'jardim-maria-eugenia', 'V1-D-527437'),
  (NULL::uuid, 'Jardim Maria do Carmo', 'jardim-maria-do-carmo', 'V1-D-527436'),
  (NULL::uuid, 'Jardim Mariana', 'jardim-mariana', 'V1-D-1561519'),
  (NULL::uuid, 'Jardim Marita', 'jardim-marita', 'V1-D-1561378'),
  (NULL::uuid, 'Jardim Marnilda', 'jardim-marnilda', 'V1-D-527442'),
  (NULL::uuid, 'Jardim Martinez', 'jardim-martinez', 'V1-D-1561104'),
  (NULL::uuid, 'Jardim Mathilde', 'jardim-mathilde', 'V1-D-1561201'),
  (NULL::uuid, 'Jardim Matilde Gavin', 'jardim-matilde-gavin', 'V1-D-493060'),
  (NULL::uuid, 'Jardim Millenium', 'jardim-millenium', 'V1-D-551742'),
  (NULL::uuid, 'Jardim Moncayo', 'jardim-moncayo', 'V1-D-494685'),
  (NULL::uuid, 'Jardim Mont Blanc', 'jardim-mont-blanc', 'V1-D-1561410'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-1561509'),
  (NULL::uuid, 'Jardim Monte Hey', 'jardim-monte-hey', 'V1-D-527449'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-1561008'),
  (NULL::uuid, 'Jardim Monte Yehi', 'jardim-monte-yehi', 'V1-D-1561156'),
  (NULL::uuid, 'Jardim Monterrey', 'jardim-monterrey', 'V1-D-527450'),
  (NULL::uuid, 'Jardim Montevidéo', 'jardim-montevideo', 'V1-D-527451'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-527452'),
  (NULL::uuid, 'Jardim Morada das Artes', 'jardim-morada-das-artes', 'V1-D-1561055'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-527453'),
  (NULL::uuid, 'Jardim Morumbi III', 'jardim-morumbi-iii', 'V1-D-494586'),
  (NULL::uuid, 'Jardim Mércia María', 'jardim-mercia-maria', 'V1-D-1561580'),
  (NULL::uuid, 'Jardim Mônica1', 'jardim-monica1', 'V1-D-1561232'),
  (NULL::uuid, 'Jardim Nair', 'jardim-nair', 'V1-D-527457'),
  (NULL::uuid, 'Jardim Nelisa', 'jardim-nelisa', 'V1-D-1561096'),
  (NULL::uuid, 'Jardim Neuza Maria', 'jardim-neuza-maria', 'V1-D-1561225'),
  (NULL::uuid, 'Jardim Nikkey', 'jardim-nikkey', 'V1-D-1561605'),
  (NULL::uuid, 'Jardim Nilton Torres', 'jardim-nilton-torres', 'V1-D-543054'),
  (NULL::uuid, 'Jardim Nogueira', 'jardim-nogueira', 'V1-D-527460'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-1561044'),
  (NULL::uuid, 'Jardim Nova Aparecidinha', 'jardim-nova-aparecidinha', 'V1-D-550370'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-527463'),
  (NULL::uuid, 'Jardim Nova Ipanema', 'jardim-nova-ipanema', 'V1-D-527471'),
  (NULL::uuid, 'Jardim Nova Manchester', 'jardim-nova-manchester', 'V1-D-527464'),
  (NULL::uuid, 'Jardim Novo Astúrias', 'jardim-novo-asturias', 'V1-D-1561040'),
  (NULL::uuid, 'Jardim Novo Bandeirantes', 'jardim-novo-bandeirantes', 'V1-D-527466'),
  (NULL::uuid, 'Jardim Novo Cajuru', 'jardim-novo-cajuru', 'V1-D-1560911'),
  (NULL::uuid, 'Jardim Novo Eldorado', 'jardim-novo-eldorado', 'V1-D-527469'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-527470'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-527472'),
  (NULL::uuid, 'Jardim Nápoli', 'jardim-napoli', 'V1-D-549410'),
  (NULL::uuid, 'Jardim Ouro Fino', 'jardim-ouro-fino', 'V1-D-493283'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-527475'),
  (NULL::uuid, 'Jardim Paes de Almeida', 'jardim-paes-de-almeida', 'V1-D-1561532'),
  (NULL::uuid, 'Jardim Pagliato', 'jardim-pagliato', 'V1-D-527477'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-493282'),
  (NULL::uuid, 'Jardim Pampulha', 'jardim-pampulha', 'V1-D-1561078'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-1561511'),
  (NULL::uuid, 'Jardim Panorâmico', 'jardim-panoramico', 'V1-D-494595'),
  (NULL::uuid, 'Jardim Parada do Alto', 'jardim-parada-do-alto', 'V1-D-550586'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-527481'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-527480'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-1561150'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-549599'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-1561325'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-527483'),
  (NULL::uuid, 'Jardim Pelegrino', 'jardim-pelegrino', 'V1-D-527484'),
  (NULL::uuid, 'Jardim Perimetral', 'jardim-perimetral', 'V1-D-1561535'),
  (NULL::uuid, 'Jardim Piazza Di Roma II', 'jardim-piazza-di-roma-ii', 'V1-D-543044'),
  (NULL::uuid, 'Jardim Piazza di Roma', 'jardim-piazza-di-roma', 'V1-D-530646'),
  (NULL::uuid, 'Jardim Piratininga', 'jardim-piratininga', 'V1-D-527487'),
  (NULL::uuid, 'Jardim Pires de Mello', 'jardim-pires-de-mello', 'V1-D-527488'),
  (NULL::uuid, 'Jardim Pitangui', 'jardim-pitangui', 'V1-D-527489'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-527490'),
  (NULL::uuid, 'Jardim Portal da Colina', 'jardim-portal-da-colina', 'V1-D-527492'),
  (NULL::uuid, 'Jardim Portal do Itavuvu', 'jardim-portal-do-itavuvu', 'V1-D-530645'),
  (NULL::uuid, 'Jardim Portobello', 'jardim-portobello', 'V1-D-551743'),
  (NULL::uuid, 'Jardim Portugal', 'jardim-portugal', 'V1-D-1560975'),
  (NULL::uuid, 'Jardim Prestes de Barros', 'jardim-prestes-de-barros', 'V1-D-527493'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-543053'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-527496'),
  (NULL::uuid, 'Jardim Redenção', 'jardim-redencao', 'V1-D-494462'),
  (NULL::uuid, 'Jardim Refúgio', 'jardim-refugio', 'V1-D-527498'),
  (NULL::uuid, 'Jardim Regente', 'jardim-regente', 'V1-D-493600'),
  (NULL::uuid, 'Jardim Renascence', 'jardim-renascence', 'V1-D-1561052'),
  (NULL::uuid, 'Jardim Renascer', 'jardim-renascer', 'V1-D-553401'),
  (NULL::uuid, 'Jardim Residencial Colinas do Sol', 'jardim-residencial-colinas-do-sol', 'V1-D-554903'),
  (NULL::uuid, 'Jardim Residencial Deolinda Guerra', 'jardim-residencial-deolinda-guerra', 'V1-D-530700'),
  (NULL::uuid, 'Jardim Residencial Giverny', 'jardim-residencial-giverny', 'V1-D-1561408'),
  (NULL::uuid, 'Jardim Residencial Ibirapuera', 'jardim-residencial-ibirapuera', 'V1-D-1561131'),
  (NULL::uuid, 'Jardim Residencial Imperatriz', 'jardim-residencial-imperatriz', 'V1-D-549598'),
  (NULL::uuid, 'Jardim Residencial Martinez', 'jardim-residencial-martinez', 'V1-D-548675'),
  (NULL::uuid, 'Jardim Residencial Mont Blanc', 'jardim-residencial-mont-blanc', 'V1-D-555325'),
  (NULL::uuid, 'Jardim Residencial Morada das Flores', 'jardim-residencial-morada-das-flores', 'V1-D-554873'),
  (NULL::uuid, 'Jardim Residencial Saint Patrick', 'jardim-residencial-saint-patrick', 'V1-D-556848'),
  (NULL::uuid, 'Jardim Residencial Saint Patrick 2', 'jardim-residencial-saint-patrick-2', 'V1-D-1561419'),
  (NULL::uuid, 'Jardim Residencial Sunset Village', 'jardim-residencial-sunset-village', 'V1-D-1561407'),
  (NULL::uuid, 'Jardim Residencial Terras D´Oro', 'jardim-residencial-terras-doro', 'V1-D-1561594'),
  (NULL::uuid, 'Jardim Residencial Tivoli Park', 'jardim-residencial-tivoli-park', 'V1-D-530697'),
  (NULL::uuid, 'Jardim Residencial Vale Do Lago', 'jardim-residencial-vale-do-lago', 'V1-D-1561331'),
  (NULL::uuid, 'Jardim Residencial Vale Verde', 'jardim-residencial-vale-verde', 'V1-D-1561159'),
  (NULL::uuid, 'Jardim Residencial Vicente de Moraes', 'jardim-residencial-vicente-de-moraes', 'V1-D-533490'),
  (NULL::uuid, 'Jardim Residencial Vilazul', 'jardim-residencial-vilazul', 'V1-D-1561064'),
  (NULL::uuid, 'Jardim Residencial Villa Amato', 'jardim-residencial-villa-amato', 'V1-D-549439'),
  (NULL::uuid, 'Jardim Residencial Villa Olympia', 'jardim-residencial-villa-olympia', 'V1-D-553417'),
  (NULL::uuid, 'Jardim Residencial Villagio Ipanema I', 'jardim-residencial-villagio-ipanema-i', 'V1-D-1557202'),
  (NULL::uuid, 'Jardim Residencial Villagio Ipanema II', 'jardim-residencial-villagio-ipanema-ii', 'V1-D-556556'),
  (NULL::uuid, 'Jardim Residencial Vivenda do Itavuvu', 'jardim-residencial-vivenda-do-itavuvu', 'V1-D-553042'),
  (NULL::uuid, 'Jardim Residencial dos Reis', 'jardim-residencial-dos-reis', 'V1-D-493295'),
  (NULL::uuid, 'Jardim Residencial Ângelo', 'jardim-residencial-angelo', 'V1-D-1561571'),
  (NULL::uuid, 'Jardim Rodrigo', 'jardim-rodrigo', 'V1-D-527500'),
  (NULL::uuid, 'Jardim Romilda', 'jardim-romilda', 'V1-D-1561148'),
  (NULL::uuid, 'Jardim Rosa', 'jardim-rosa', 'V1-D-1561473'),
  (NULL::uuid, 'Jardim Rosa Maria', 'jardim-rosa-maria', 'V1-D-1561372'),
  (NULL::uuid, 'Jardim Rosária Alcolea', 'jardim-rosaria-alcolea', 'V1-D-1561092'),
  (NULL::uuid, 'Jardim Rubi', 'jardim-rubi', 'V1-D-543048'),
  (NULL::uuid, 'Jardim Saint Monic', 'jardim-saint-monic', 'V1-D-1561218'),
  (NULL::uuid, 'Jardim Saira', 'jardim-saira', 'V1-D-527506'),
  (NULL::uuid, 'Jardim Salesiano', 'jardim-salesiano', 'V1-D-1561524'),
  (NULL::uuid, 'Jardim San Raphael', 'jardim-san-raphael', 'V1-D-1560945'),
  (NULL::uuid, 'Jardim Sandra', 'jardim-sandra', 'V1-D-527510'),
  (NULL::uuid, 'Jardim Santa Bárbara', 'jardim-santa-barbara', 'V1-D-527511'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-549597'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-527512'),
  (NULL::uuid, 'Jardim Santa Claudia', 'jardim-santa-claudia', 'V1-D-527349'),
  (NULL::uuid, 'Jardim Santa Esmeralda', 'jardim-santa-esmeralda', 'V1-D-548987'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-527513'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-551224'),
  (NULL::uuid, 'Jardim Santa Lucinda', 'jardim-santa-lucinda', 'V1-D-494390'),
  (NULL::uuid, 'Jardim Santa Luiza', 'jardim-santa-luiza', 'V1-D-527516'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-530644'),
  (NULL::uuid, 'Jardim Santa Madre Paulina', 'jardim-santa-madre-paulina', 'V1-D-491016'),
  (NULL::uuid, 'Jardim Santa Marina', 'jardim-santa-marina', 'V1-D-527609'),
  (NULL::uuid, 'Jardim Santa Marina II', 'jardim-santa-marina-ii', 'V1-D-1560943'),
  (NULL::uuid, 'Jardim Santa Marta', 'jardim-santa-marta', 'V1-D-493280'),
  (NULL::uuid, 'Jardim Santa Márcia', 'jardim-santa-marcia', 'V1-D-1560951'),
  (NULL::uuid, 'Jardim Santa Paula', 'jardim-santa-paula', 'V1-D-551954'),
  (NULL::uuid, 'Jardim Santa Paula II', 'jardim-santa-paula-ii', 'V1-D-1561329'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-1560988'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-549613'),
  (NULL::uuid, 'Jardim Santa Rosália', 'jardim-santa-rosalia', 'V1-D-527522'),
  (NULL::uuid, 'Jardim Santinon', 'jardim-santinon', 'V1-D-1561579'),
  (NULL::uuid, 'Jardim Santo Agostinho', 'jardim-santo-agostinho', 'V1-D-1561516'),
  (NULL::uuid, 'Jardim Santo Amaro', 'jardim-santo-amaro', 'V1-D-527524'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-527525'),
  (NULL::uuid, 'Jardim Santo André II', 'jardim-santo-andre-ii', 'V1-D-491955'),
  (NULL::uuid, 'Jardim Simus', 'jardim-simus', 'V1-D-527542'),
  (NULL::uuid, 'Jardim Simus II', 'jardim-simus-ii', 'V1-D-1561438'),
  (NULL::uuid, 'Jardim Simus III', 'jardim-simus-iii', 'V1-D-1561440'),
  (NULL::uuid, 'Jardim Siriema', 'jardim-siriema', 'V1-D-527543'),
  (NULL::uuid, 'Jardim Soares', 'jardim-soares', 'V1-D-1560789'),
  (NULL::uuid, 'Jardim Sol Nascente', 'jardim-sol-nascente', 'V1-D-527545'),
  (NULL::uuid, 'Jardim Solar do Bosque', 'jardim-solar-do-bosque', 'V1-D-1561128'),
  (NULL::uuid, 'Jardim Sorocaba Park', 'jardim-sorocaba-park', 'V1-D-548986'),
  (NULL::uuid, 'Jardim Sorocabano', 'jardim-sorocabano', 'V1-D-527547'),
  (NULL::uuid, 'Jardim Sueli', 'jardim-sueli', 'V1-D-1561493'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-1560758'),
  (NULL::uuid, 'Jardim São Camilo', 'jardim-sao-camilo', 'V1-D-527528'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-527529'),
  (NULL::uuid, 'Jardim São Conrado', 'jardim-sao-conrado', 'V1-D-527530'),
  (NULL::uuid, 'Jardim São Fernando', 'jardim-sao-fernando', 'V1-D-1561234'),
  (NULL::uuid, 'Jardim São Guilherme', 'jardim-sao-guilherme', 'V1-D-527531'),
  (NULL::uuid, 'Jardim São Guilherme II', 'jardim-sao-guilherme-ii', 'V1-D-1561338'),
  (NULL::uuid, 'Jardim São Guilherme III', 'jardim-sao-guilherme-iii', 'V1-D-1561340'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-527534'),
  (NULL::uuid, 'Jardim São Lorenzo', 'jardim-sao-lorenzo', 'V1-D-1560953'),
  (NULL::uuid, 'Jardim São Lourenzo', 'jardim-sao-lourenzo', 'V1-D-527535'),
  (NULL::uuid, 'Jardim São Lourenço', 'jardim-sao-lourenco', 'V1-D-493952'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-1560790'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-527538'),
  (NULL::uuid, 'Jardim São Mateus', 'jardim-sao-mateus', 'V1-D-1560949'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-527540'),
  (NULL::uuid, 'Jardim Sônia Maria', 'jardim-sonia-maria', 'V1-D-527546'),
  (NULL::uuid, 'Jardim Tatiana', 'jardim-tatiana', 'V1-D-527550'),
  (NULL::uuid, 'Jardim Terras de São Francisco', 'jardim-terras-de-sao-francisco', 'V1-D-556610'),
  (NULL::uuid, 'Jardim Topázio', 'jardim-topazio', 'V1-D-553359'),
  (NULL::uuid, 'Jardim Tortelli', 'jardim-tortelli', 'V1-D-527551'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-530640'),
  (NULL::uuid, 'Jardim Tulipas', 'jardim-tulipas', 'V1-D-549834'),
  (NULL::uuid, 'Jardim Tupinambá', 'jardim-tupinamba', 'V1-D-527552'),
  (NULL::uuid, 'Jardim Turmalina', 'jardim-turmalina', 'V1-D-549842'),
  (NULL::uuid, 'Jardim Uirapuru', 'jardim-uirapuru', 'V1-D-1561512'),
  (NULL::uuid, 'Jardim Vale do Sereno', 'jardim-vale-do-sereno', 'V1-D-1561434'),
  (NULL::uuid, 'Jardim Valença', 'jardim-valenca', 'V1-D-1561098'),
  (NULL::uuid, 'Jardim Valera', 'jardim-valera', 'V1-D-1561228'),
  (NULL::uuid, 'Jardim Vem Viver', 'jardim-vem-viver', 'V1-D-1561575'),
  (NULL::uuid, 'Jardim Vera Cruz', 'jardim-vera-cruz', 'V1-D-527554'),
  (NULL::uuid, 'Jardim Vera Cruz II', 'jardim-vera-cruz-ii', 'V1-D-1561162'),
  (NULL::uuid, 'Jardim Vergueiro', 'jardim-vergueiro', 'V1-D-527557'),
  (NULL::uuid, 'Jardim Vergínia', 'jardim-verginia', 'V1-D-1560908'),
  (NULL::uuid, 'Jardim Vicente Silvano', 'jardim-vicente-silvano', 'V1-D-1560947'),
  (NULL::uuid, 'Jardim Vila Inglesa', 'jardim-vila-inglesa', 'V1-D-543049'),
  (NULL::uuid, 'Jardim Vila São Domingos', 'jardim-vila-sao-domingos', 'V1-D-548676'),
  (NULL::uuid, 'Jardim Villa Verona', 'jardim-villa-verona', 'V1-D-1561324'),
  (NULL::uuid, 'Jardim Villa do Bosque', 'jardim-villa-do-bosque', 'V1-D-1561140'),
  (NULL::uuid, 'Jardim Village Saint Claire', 'jardim-village-saint-claire', 'V1-D-527561'),
  (NULL::uuid, 'Jardim Village Verti', 'jardim-village-verti', 'V1-D-1561083'),
  (NULL::uuid, 'Jardim Vittorio Emanuelle', 'jardim-vittorio-emanuelle', 'V1-D-1560850'),
  (NULL::uuid, 'Jardim Vitória Ville', 'jardim-vitoria-ville', 'V1-D-1561433'),
  (NULL::uuid, 'Jardim Vivendas Do Itavuvu', 'jardim-vivendas-do-itavuvu', 'V1-D-1561327'),
  (NULL::uuid, 'Jardim Wanel Ville I', 'jardim-wanel-ville-i', 'V1-D-1561430'),
  (NULL::uuid, 'Jardim Wanel Ville II', 'jardim-wanel-ville-ii', 'V1-D-1561431'),
  (NULL::uuid, 'Jardim Wanel Ville III', 'jardim-wanel-ville-iii', 'V1-D-1561432'),
  (NULL::uuid, 'Jardim Wanel Ville IV', 'jardim-wanel-ville-iv', 'V1-D-543046'),
  (NULL::uuid, 'Jardim Wanel Ville V', 'jardim-wanel-ville-v', 'V1-D-549209'),
  (NULL::uuid, 'Jardim Zezo Miguel', 'jardim-zezo-miguel', 'V1-D-527564'),
  (NULL::uuid, 'Jardim Zulmira', 'jardim-zulmira', 'V1-D-527565'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-527313'),
  (NULL::uuid, 'Jardim das Azaléias', 'jardim-das-azaleias', 'V1-D-554057'),
  (NULL::uuid, 'Jardim das Estrelas', 'jardim-das-estrelas', 'V1-D-527355'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-527356'),
  (NULL::uuid, 'Jardim das Magnólias', 'jardim-das-magnolias', 'V1-D-527357'),
  (NULL::uuid, 'Jardim das Tulipas', 'jardim-das-tulipas', 'V1-D-1561421'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-554614'),
  (NULL::uuid, 'Jardim do Paço', 'jardim-do-paco', 'V1-D-527363'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-527364'),
  (NULL::uuid, 'Jardim dos Estados', 'jardim-dos-estados', 'V1-D-527368'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-493327'),
  (NULL::uuid, 'Jardim dos Pássaros', 'jardim-dos-passaros', 'V1-D-553787'),
  (NULL::uuid, 'Jundiaquara', 'jundiaquara', 'V1-D-492582'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-493276'),
  (NULL::uuid, 'Lopes de Oliveira', 'lopes-de-oliveira', 'V1-D-527568'),
  (NULL::uuid, 'Loteamento Bom Jardim', 'loteamento-bom-jardim', 'V1-D-1561604'),
  (NULL::uuid, 'Loteamento Dinorá Rosa', 'loteamento-dinora-rosa', 'V1-D-527569'),
  (NULL::uuid, 'Loteamento Residencial Villas D´Oro', 'loteamento-residencial-villas-doro', 'V1-D-1561593'),
  (NULL::uuid, 'Mangal', 'mangal', 'V1-D-495374'),
  (NULL::uuid, 'Monte Verde', 'monte-verde', 'V1-D-492210'),
  (NULL::uuid, 'Morros', 'morros', 'V1-D-527574'),
  (NULL::uuid, 'Nature Residencial Clube', 'nature-residencial-clube', 'V1-D-1561157'),
  (NULL::uuid, 'Núcleo Habitacional Itanguá II', 'nucleo-habitacional-itangua-ii', 'V1-D-1561427'),
  (NULL::uuid, 'Ouro Branco', 'ouro-branco', 'V1-D-1561598'),
  (NULL::uuid, 'Panorama', 'panorama', 'V1-D-494464'),
  (NULL::uuid, 'Parque Campolim', 'parque-campolim', 'V1-D-527577'),
  (NULL::uuid, 'Parque Chácara Ondina', 'parque-chacara-ondina', 'V1-D-1561056'),
  (NULL::uuid, 'Parque Ecoresidencial Fazenda Jequitibá', 'parque-ecoresidencial-fazenda-jequitiba', 'V1-D-1561119'),
  (NULL::uuid, 'Parque Empresarial das Mangueiras', 'parque-empresarial-das-mangueiras', 'V1-D-1560955'),
  (NULL::uuid, 'Parque Esmeralda', 'parque-esmeralda', 'V1-D-527581'),
  (NULL::uuid, 'Parque Ibiti Reserva', 'parque-ibiti-reserva', 'V1-D-1560958'),
  (NULL::uuid, 'Parque Manchester', 'parque-manchester', 'V1-D-527582'),
  (NULL::uuid, 'Parque Ouro Fino', 'parque-ouro-fino', 'V1-D-533297'),
  (NULL::uuid, 'Parque Reserva Fazenda Imperial', 'parque-reserva-fazenda-imperial', 'V1-D-527586'),
  (NULL::uuid, 'Parque Residencial Vila Dos Ingleses', 'parque-residencial-vila-dos-ingleses', 'V1-D-543045'),
  (NULL::uuid, 'Parque Santa Isabel', 'parque-santa-isabel', 'V1-D-527583'),
  (NULL::uuid, 'Parque São Bento', 'parque-sao-bento', 'V1-D-527584'),
  (NULL::uuid, 'Parque Tecnológico de Sorocaba', 'parque-tecnologico-de-sorocaba', 'V1-D-493599'),
  (NULL::uuid, 'Parque Terras de Santa Clara', 'parque-terras-de-santa-clara', 'V1-D-1561123'),
  (NULL::uuid, 'Parque Três Meninos', 'parque-tres-meninos', 'V1-D-527585'),
  (NULL::uuid, 'Parque Vereda Bandeirantes', 'parque-vereda-bandeirantes', 'V1-D-494463'),
  (NULL::uuid, 'Parque Vista Barbara', 'parque-vista-barbara', 'V1-D-1560934'),
  (NULL::uuid, 'Parque Vitória Régia', 'parque-vitoria-regia', 'V1-D-527587'),
  (NULL::uuid, 'Parque Vitória Régia III', 'parque-vitoria-regia-iii', 'V1-D-1560979'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-527578'),
  (NULL::uuid, 'Parque das Paineiras', 'parque-das-paineiras', 'V1-D-527589'),
  (NULL::uuid, 'Parque dos Eucaliptos', 'parque-dos-eucaliptos', 'V1-D-527580'),
  (NULL::uuid, 'Paulista III', 'paulista-iii', 'V1-D-494785'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-493281'),
  (NULL::uuid, 'Portal de São Francisco', 'portal-de-sao-francisco', 'V1-D-554064'),
  (NULL::uuid, 'Portal do Éden I', 'portal-do-eden-i', 'V1-D-1560916'),
  (NULL::uuid, 'Portal do Éden II', 'portal-do-eden-ii', 'V1-D-1560918'),
  (NULL::uuid, 'Quintais do Imperador', 'quintais-do-imperador', 'V1-D-527495'),
  (NULL::uuid, 'Rancho Dirce', 'rancho-dirce', 'V1-D-527598'),
  (NULL::uuid, 'Rancho Ecoas', 'rancho-ecoas', 'V1-D-1561129'),
  (NULL::uuid, 'Recanto do Jataí', 'recanto-do-jatai', 'V1-D-527599'),
  (NULL::uuid, 'Recanto dos Juritis', 'recanto-dos-juritis', 'V1-D-548954'),
  (NULL::uuid, 'Recreio Marajoara', 'recreio-marajoara', 'V1-D-527601'),
  (NULL::uuid, 'Recreio dos Sorocabanos', 'recreio-dos-sorocabanos', 'V1-D-527600'),
  (NULL::uuid, 'Reserva Olga', 'reserva-olga', 'V1-D-1561073'),
  (NULL::uuid, 'Residencial Ana Bella', 'residencial-ana-bella', 'V1-D-1560963'),
  (NULL::uuid, 'Residencial Bella Flora', 'residencial-bella-flora', 'V1-D-1561602'),
  (NULL::uuid, 'Residencial Bosque São Paulo', 'residencial-bosque-sao-paulo', 'V1-D-1561068'),
  (NULL::uuid, 'Residencial Bosque do Ipanema', 'residencial-bosque-do-ipanema', 'V1-D-1561574'),
  (NULL::uuid, 'Residencial Bouganville', 'residencial-bouganville', 'V1-D-1561066'),
  (NULL::uuid, 'Residencial Buriti', 'residencial-buriti', 'V1-D-1561138'),
  (NULL::uuid, 'Residencial Chácaras Castello', 'residencial-chacaras-castello', 'V1-D-1560857'),
  (NULL::uuid, 'Residencial Chácaras das Planicies', 'residencial-chacaras-das-planicies', 'V1-D-1561118'),
  (NULL::uuid, 'Residencial Coimbra', 'residencial-coimbra', 'V1-D-1560639'),
  (NULL::uuid, 'Residencial Espanha', 'residencial-espanha', 'V1-D-1560939'),
  (NULL::uuid, 'Residencial Esplanada', 'residencial-esplanada', 'V1-D-494787'),
  (NULL::uuid, 'Residencial Felicitá', 'residencial-felicita', 'V1-D-1561491'),
  (NULL::uuid, 'Residencial França', 'residencial-franca', 'V1-D-1560936'),
  (NULL::uuid, 'Residencial Granja Olga I', 'residencial-granja-olga-i', 'V1-D-1561058'),
  (NULL::uuid, 'Residencial Granja Olga II', 'residencial-granja-olga-ii', 'V1-D-1561059'),
  (NULL::uuid, 'Residencial Granja Olga III', 'residencial-granja-olga-iii', 'V1-D-1561070'),
  (NULL::uuid, 'Residencial Helena María', 'residencial-helena-maria', 'V1-D-1560634'),
  (NULL::uuid, 'Residencial Horto Florestal Villagio', 'residencial-horto-florestal-villagio', 'V1-D-1559960'),
  (NULL::uuid, 'Residencial Ilha Bela', 'residencial-ilha-bela', 'V1-D-1561219'),
  (NULL::uuid, 'Residencial Itaimbé', 'residencial-itaimbe', 'V1-D-1560972'),
  (NULL::uuid, 'Residencial Jardim Botânico', 'residencial-jardim-botanico', 'V1-D-1561494'),
  (NULL::uuid, 'Residencial Jardim Nathália', 'residencial-jardim-nathalia', 'V1-D-1560925'),
  (NULL::uuid, 'Residencial Jardim Villagio Sola', 'residencial-jardim-villagio-sola', 'V1-D-548637'),
  (NULL::uuid, 'Residencial Lar Toronto', 'residencial-lar-toronto', 'V1-D-1561488'),
  (NULL::uuid, 'Residencial Lirios', 'residencial-lirios', 'V1-D-1561133'),
  (NULL::uuid, 'Residencial Lisboa', 'residencial-lisboa', 'V1-D-1560641'),
  (NULL::uuid, 'Residencial Marbella', 'residencial-marbella', 'V1-D-1561492'),
  (NULL::uuid, 'Residencial Montebello', 'residencial-montebello', 'V1-D-1561161'),
  (NULL::uuid, 'Residencial Olga Park', 'residencial-olga-park', 'V1-D-1561082'),
  (NULL::uuid, 'Residencial Parque Sicília', 'residencial-parque-sicilia', 'V1-D-1561412'),
  (NULL::uuid, 'Residencial Parque dos Pássaros', 'residencial-parque-dos-passaros', 'V1-D-1561600'),
  (NULL::uuid, 'Residencial Portal dos Alpes', 'residencial-portal-dos-alpes', 'V1-D-1561596'),
  (NULL::uuid, 'Residencial Reserva Ipanema', 'residencial-reserva-ipanema', 'V1-D-493538'),
  (NULL::uuid, 'Residencial Reserva Ipanema II', 'residencial-reserva-ipanema-ii', 'V1-D-1559962'),
  (NULL::uuid, 'Residencial Reserva dos Lagos', 'residencial-reserva-dos-lagos', 'V1-D-1561120'),
  (NULL::uuid, 'Residencial Serra Bonita', 'residencial-serra-bonita', 'V1-D-1561422'),
  (NULL::uuid, 'Residencial Solar dos Pinheiros', 'residencial-solar-dos-pinheiros', 'V1-D-1561103'),
  (NULL::uuid, 'Residencial Spazio Moinho Velho', 'residencial-spazio-moinho-velho', 'V1-D-1561439'),
  (NULL::uuid, 'Residencial Spazio Splendido', 'residencial-spazio-splendido', 'V1-D-1561414'),
  (NULL::uuid, 'Residencial Spazio della Vita', 'residencial-spazio-della-vita', 'V1-D-1561164'),
  (NULL::uuid, 'Residencial Tereza María', 'residencial-tereza-maria', 'V1-D-1560966'),
  (NULL::uuid, 'Residencial Terranova', 'residencial-terranova', 'V1-D-1560635'),
  (NULL::uuid, 'Residencial Vale Verde', 'residencial-vale-verde', 'V1-D-1561641'),
  (NULL::uuid, 'Residencial Vale do Apoenã', 'residencial-vale-do-apoena', 'V1-D-1560967'),
  (NULL::uuid, 'Residencial Villa Bella', 'residencial-villa-bella', 'V1-D-1560904'),
  (NULL::uuid, 'Residencial Village Saint Claire', 'residencial-village-saint-claire', 'V1-D-1560851'),
  (NULL::uuid, 'Residencial Village Verti', 'residencial-village-verti', 'V1-D-1561085'),
  (NULL::uuid, 'Residencial Village di Satore', 'residencial-village-di-satore', 'V1-D-1561437'),
  (NULL::uuid, 'Residencial Villagio Itália', 'residencial-villagio-italia', 'V1-D-1560845'),
  (NULL::uuid, 'Residencial Villagio Wanel', 'residencial-villagio-wanel', 'V1-D-1560631'),
  (NULL::uuid, 'Residencial Villazul', 'residencial-villazul', 'V1-D-548820'),
  (NULL::uuid, 'Residencial Éden Village', 'residencial-eden-village', 'V1-D-1560977'),
  (NULL::uuid, 'Retiro São João', 'retiro-sao-joao', 'V1-D-527604'),
  (NULL::uuid, 'Retiro São Leopoldo', 'retiro-sao-leopoldo', 'V1-D-1560980'),
  (NULL::uuid, 'Santa Cristina', 'santa-cristina', 'V1-D-1559964'),
  (NULL::uuid, 'Santa Marina II', 'santa-marina-ii', 'V1-D-494392'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-494461'),
  (NULL::uuid, 'Santa Paula I', 'santa-paula-i', 'V1-D-494714'),
  (NULL::uuid, 'Santa Paula II', 'santa-paula-ii', 'V1-D-494715'),
  (NULL::uuid, 'Santa Paulina', 'santa-paulina', 'V1-D-494713'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-495373'),
  (NULL::uuid, 'Sitio Portal de Sorocaba', 'sitio-portal-de-sorocaba', 'V1-D-1561601'),
  (NULL::uuid, 'São Guilherme II', 'sao-guilherme-ii', 'V1-D-494460'),
  (NULL::uuid, 'Terra Vermelha', 'terra-vermelha', 'V1-D-494684'),
  (NULL::uuid, 'Terras de Arieta', 'terras-de-arieta', 'V1-D-550428'),
  (NULL::uuid, 'Terras do Sol Poente', 'terras-do-sol-poente', 'V1-D-1560961'),
  (NULL::uuid, 'Vila Acácia Marina', 'vila-acacia-marina', 'V1-D-527616'),
  (NULL::uuid, 'Vila Adélia', 'vila-adelia', 'V1-D-527617'),
  (NULL::uuid, 'Vila Aeroporto', 'vila-aeroporto', 'V1-D-527619'),
  (NULL::uuid, 'Vila Alice', 'vila-alice', 'V1-D-1561531'),
  (NULL::uuid, 'Vila Almeida', 'vila-almeida', 'V1-D-527624'),
  (NULL::uuid, 'Vila Amélia', 'vila-amelia', 'V1-D-494403'),
  (NULL::uuid, 'Vila Ana Maria', 'vila-ana-maria', 'V1-D-527626'),
  (NULL::uuid, 'Vila Angélica', 'vila-angelica', 'V1-D-527627'),
  (NULL::uuid, 'Vila Antão', 'vila-antao', 'V1-D-527628'),
  (NULL::uuid, 'Vila Arnaldo Cunha', 'vila-arnaldo-cunha', 'V1-D-1561004'),
  (NULL::uuid, 'Vila Arruda', 'vila-arruda', 'V1-D-492070'),
  (NULL::uuid, 'Vila Artura', 'vila-artura', 'V1-D-533610'),
  (NULL::uuid, 'Vila Asseituno', 'vila-asseituno', 'V1-D-1561237'),
  (NULL::uuid, 'Vila Assis', 'vila-assis', 'V1-D-527633'),
  (NULL::uuid, 'Vila Asturias', 'vila-asturias', 'V1-D-494402'),
  (NULL::uuid, 'Vila Augusta', 'vila-augusta', 'V1-D-527635'),
  (NULL::uuid, 'Vila Azzi', 'vila-azzi', 'V1-D-1561515'),
  (NULL::uuid, 'Vila Balbina', 'vila-balbina', 'V1-D-1561381'),
  (NULL::uuid, 'Vila Bandeirante', 'vila-bandeirante', 'V1-D-1561533'),
  (NULL::uuid, 'Vila Barcelona', 'vila-barcelona', 'V1-D-527640'),
  (NULL::uuid, 'Vila Barros', 'vila-barros', 'V1-D-1561236'),
  (NULL::uuid, 'Vila Barão', 'vila-barao', 'V1-D-527639'),
  (NULL::uuid, 'Vila Beatriz A. Rosa', 'vila-beatriz-a-rosa', 'V1-D-1561006'),
  (NULL::uuid, 'Vila Berti', 'vila-berti', 'V1-D-1560767'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-1560756'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-527642'),
  (NULL::uuid, 'Vila Borghesi', 'vila-borghesi', 'V1-D-490862'),
  (NULL::uuid, 'Vila Botelho', 'vila-botelho', 'V1-D-1561518'),
  (NULL::uuid, 'Vila Calhambeque', 'vila-calhambeque', 'V1-D-1560932'),
  (NULL::uuid, 'Vila Camargo', 'vila-camargo', 'V1-D-1561537'),
  (NULL::uuid, 'Vila Campos', 'vila-campos', 'V1-D-1560994'),
  (NULL::uuid, 'Vila Carol', 'vila-carol', 'V1-D-494683'),
  (NULL::uuid, 'Vila Carvalho', 'vila-carvalho', 'V1-D-527652'),
  (NULL::uuid, 'Vila Casanova', 'vila-casanova', 'V1-D-527653'),
  (NULL::uuid, 'Vila Celso Moraes', 'vila-celso-moraes', 'V1-D-1561536'),
  (NULL::uuid, 'Vila Clara Margarida', 'vila-clara-margarida', 'V1-D-1560898'),
  (NULL::uuid, 'Vila Colorau', 'vila-colorau', 'V1-D-527661'),
  (NULL::uuid, 'Vila Cristal', 'vila-cristal', 'V1-D-1561538'),
  (NULL::uuid, 'Vila Cássia Maria', 'vila-cassia-maria', 'V1-D-527654'),
  (NULL::uuid, 'Vila Delgado Romano', 'vila-delgado-romano', 'V1-D-1561476'),
  (NULL::uuid, 'Vila Dionízia', 'vila-dionizia', 'V1-D-1561002'),
  (NULL::uuid, 'Vila Do Netinho', 'vila-do-netinho', 'V1-D-1561242'),
  (NULL::uuid, 'Vila Dálmatas', 'vila-dalmatas', 'V1-D-527666'),
  (NULL::uuid, 'Vila Elpídio', 'vila-elpidio', 'V1-D-1561578'),
  (NULL::uuid, 'Vila Elza', 'vila-elza', 'V1-D-527671'),
  (NULL::uuid, 'Vila Elías', 'vila-elias', 'V1-D-1561464'),
  (NULL::uuid, 'Vila Emílio Peres', 'vila-emilio-peres', 'V1-D-1561368'),
  (NULL::uuid, 'Vila Eros', 'vila-eros', 'V1-D-527673'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-527674'),
  (NULL::uuid, 'Vila Espírito Santo', 'vila-espirito-santo', 'V1-D-527675'),
  (NULL::uuid, 'Vila Eufrásio', 'vila-eufrasio', 'V1-D-1561526'),
  (NULL::uuid, 'Vila Excelsior', 'vila-excelsior', 'V1-D-1561424'),
  (NULL::uuid, 'Vila Ferreira Leão', 'vila-ferreira-leao', 'V1-D-1560786'),
  (NULL::uuid, 'Vila Fiori', 'vila-fiori', 'V1-D-527678'),
  (NULL::uuid, 'Vila Fleury', 'vila-fleury', 'V1-D-527679'),
  (NULL::uuid, 'Vila Florinda', 'vila-florinda', 'V1-D-494682'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-527681'),
  (NULL::uuid, 'Vila Franco', 'vila-franco', 'V1-D-1560770'),
  (NULL::uuid, 'Vila Gabriel', 'vila-gabriel', 'V1-D-527683'),
  (NULL::uuid, 'Vila Gagliardi', 'vila-gagliardi', 'V1-D-1560776'),
  (NULL::uuid, 'Vila Godoy', 'vila-godoy', 'V1-D-1561374'),
  (NULL::uuid, 'Vila Gomes', 'vila-gomes', 'V1-D-527688'),
  (NULL::uuid, 'Vila Gracinda', 'vila-gracinda', 'V1-D-1560765'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-527690'),
  (NULL::uuid, 'Vila Guimarães', 'vila-guimaraes', 'V1-D-527691'),
  (NULL::uuid, 'Vila Hanickel', 'vila-hanickel', 'V1-D-527692'),
  (NULL::uuid, 'Vila Haro', 'vila-haro', 'V1-D-527693'),
  (NULL::uuid, 'Vila Helena', 'vila-helena', 'V1-D-527694'),
  (NULL::uuid, 'Vila Hortência', 'vila-hortencia', 'V1-D-527696'),
  (NULL::uuid, 'Vila Hortência II', 'vila-hortencia-ii', 'V1-D-1561525'),
  (NULL::uuid, 'Vila Hortência III', 'vila-hortencia-iii', 'V1-D-1561527'),
  (NULL::uuid, 'Vila Hortência IV', 'vila-hortencia-iv', 'V1-D-1561530'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-527697'),
  (NULL::uuid, 'Vila Isadora', 'vila-isadora', 'V1-D-1561050'),
  (NULL::uuid, 'Vila Jardini', 'vila-jardini', 'V1-D-527701'),
  (NULL::uuid, 'Vila Jorge Guilherme Senger', 'vila-jorge-guilherme-senger', 'V1-D-1561211'),
  (NULL::uuid, 'Vila Josefina', 'vila-josefina', 'V1-D-527705'),
  (NULL::uuid, 'Vila Josué Dos Santos', 'vila-josue-dos-santos', 'V1-D-1560982'),
  (NULL::uuid, 'Vila João Rodrigues Bueno', 'vila-joao-rodrigues-bueno', 'V1-D-1561582'),
  (NULL::uuid, 'Vila João Romão', 'vila-joao-romao', 'V1-D-527704'),
  (NULL::uuid, 'Vila Juliana', 'vila-juliana', 'V1-D-1560984'),
  (NULL::uuid, 'Vila Leopoldina', 'vila-leopoldina', 'V1-D-527709'),
  (NULL::uuid, 'Vila Leão', 'vila-leao', 'V1-D-527708'),
  (NULL::uuid, 'Vila Louzada', 'vila-louzada', 'V1-D-527710'),
  (NULL::uuid, 'Vila Lucy', 'vila-lucy', 'V1-D-527711'),
  (NULL::uuid, 'Vila Magalhaes', 'vila-magalhaes', 'V1-D-1560774'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-1561152'),
  (NULL::uuid, 'Vila Maria dos Prazeres', 'vila-maria-dos-prazeres', 'V1-D-1560906'),
  (NULL::uuid, 'Vila Marina Dias', 'vila-marina-dias', 'V1-D-527717'),
  (NULL::uuid, 'Vila Marize', 'vila-marize', 'V1-D-1561484'),
  (NULL::uuid, 'Vila Marques', 'vila-marques', 'V1-D-1561541'),
  (NULL::uuid, 'Vila Marta', 'vila-marta', 'V1-D-1561520'),
  (NULL::uuid, 'Vila Matielo', 'vila-matielo', 'V1-D-1561534'),
  (NULL::uuid, 'Vila Melges', 'vila-melges', 'V1-D-527723'),
  (NULL::uuid, 'Vila Mineirão', 'vila-mineirao', 'V1-D-527725'),
  (NULL::uuid, 'Vila Mirante de Ipanema', 'vila-mirante-de-ipanema', 'V1-D-1561134'),
  (NULL::uuid, 'Vila Márcia', 'vila-marcia', 'V1-D-1561528'),
  (NULL::uuid, 'Vila Netinho', 'vila-netinho', 'V1-D-527726'),
  (NULL::uuid, 'Vila Nicanor Marques', 'vila-nicanor-marques', 'V1-D-527727'),
  (NULL::uuid, 'Vila Nova Esperança', 'vila-nova-esperanca', 'V1-D-1561480'),
  (NULL::uuid, 'Vila Nova Manchester', 'vila-nova-manchester', 'V1-D-1561146'),
  (NULL::uuid, 'Vila Nova Sorocaba', 'vila-nova-sorocaba', 'V1-D-527731'),
  (NULL::uuid, 'Vila Nova Sorocabana', 'vila-nova-sorocabana', 'V1-D-491881'),
  (NULL::uuid, 'Vila Novo Éden', 'vila-novo-eden', 'V1-D-1560926'),
  (NULL::uuid, 'Vila Odim Antão', 'vila-odim-antao', 'V1-D-549437'),
  (NULL::uuid, 'Vila Odin', 'vila-odin', 'V1-D-527733'),
  (NULL::uuid, 'Vila Olga', 'vila-olga', 'V1-D-1561474'),
  (NULL::uuid, 'Vila Olímpia', 'vila-olimpia', 'V1-D-527735'),
  (NULL::uuid, 'Vila Palmeiras', 'vila-palmeiras', 'V1-D-1560996'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-1561105'),
  (NULL::uuid, 'Vila Pedreira Sorocaba', 'vila-pedreira-sorocaba', 'V1-D-1561376'),
  (NULL::uuid, 'Vila Pedro Ribeiro', 'vila-pedro-ribeiro', 'V1-D-1560777'),
  (NULL::uuid, 'Vila Pereira', 'vila-pereira', 'V1-D-1560990'),
  (NULL::uuid, 'Vila Pereira de Souza', 'vila-pereira-de-souza', 'V1-D-1561370'),
  (NULL::uuid, 'Vila Perrela', 'vila-perrela', 'V1-D-493383'),
  (NULL::uuid, 'Vila Pinheiro', 'vila-pinheiro', 'V1-D-1560754'),
  (NULL::uuid, 'Vila Porcel', 'vila-porcel', 'V1-D-494681'),
  (NULL::uuid, 'Vila Primavera', 'vila-primavera', 'V1-D-527744'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-527745'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-527749'),
  (NULL::uuid, 'Vila Riva', 'vila-riva', 'V1-D-1560760'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-1561101'),
  (NULL::uuid, 'Vila Sabiá', 'vila-sabia', 'V1-D-527755'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-1561106'),
  (NULL::uuid, 'Vila Santa Francisca', 'vila-santa-francisca', 'V1-D-527757'),
  (NULL::uuid, 'Vila Santa Rita', 'vila-santa-rita', 'V1-D-527759'),
  (NULL::uuid, 'Vila Santa Tereza', 'vila-santa-tereza', 'V1-D-527760'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-1560779'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-527762'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-1560775'),
  (NULL::uuid, 'Vila Saúde', 'vila-saude', 'V1-D-1560782'),
  (NULL::uuid, 'Vila Sene', 'vila-sene', 'V1-D-1561154'),
  (NULL::uuid, 'Vila Senger', 'vila-senger', 'V1-D-1560752'),
  (NULL::uuid, 'Vila Soares', 'vila-soares', 'V1-D-527780'),
  (NULL::uuid, 'Vila Souza Pinto', 'vila-souza-pinto', 'V1-D-1561517'),
  (NULL::uuid, 'Vila São Bernardo', 'vila-sao-bernardo', 'V1-D-527767'),
  (NULL::uuid, 'Vila São Caetano', 'vila-sao-caetano', 'V1-D-527768'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-1560998'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-527771'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-527770'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-1560852'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-1561165'),
  (NULL::uuid, 'Vila Sônia', 'vila-sonia', 'V1-D-527782'),
  (NULL::uuid, 'Vila Teodolinda', 'vila-teodolinda', 'V1-D-527784'),
  (NULL::uuid, 'Vila Terron', 'vila-terron', 'V1-D-527785'),
  (NULL::uuid, 'Vila Theodolinda', 'vila-theodolinda', 'V1-D-1561342'),
  (NULL::uuid, 'Vila Tortelli', 'vila-tortelli', 'V1-D-527786'),
  (NULL::uuid, 'Vila Trujillo', 'vila-trujillo', 'V1-D-527787'),
  (NULL::uuid, 'Vila Tupã', 'vila-tupa', 'V1-D-492393'),
  (NULL::uuid, 'Vila Tupã 2', 'vila-tupa-2', 'V1-D-1561074'),
  (NULL::uuid, 'Vila Urbina', 'vila-urbina', 'V1-D-1561540'),
  (NULL::uuid, 'Vila Yolanda', 'vila-yolanda', 'V1-D-1560784'),
  (NULL::uuid, 'Vila Zacarias', 'vila-zacarias', 'V1-D-527790'),
  (NULL::uuid, 'Vila Zélia', 'vila-zelia', 'V1-D-1561465'),
  (NULL::uuid, 'Vila da Fonte', 'vila-da-fonte', 'V1-D-527665'),
  (NULL::uuid, 'Vila Álvaro Soares', 'vila-alvaro-soares', 'V1-D-1560900'),
  (NULL::uuid, 'Villa Augusto', 'villa-augusto', 'V1-D-1560780'),
  (NULL::uuid, 'Village Cajuru', 'village-cajuru', 'V1-D-1560910'),
  (NULL::uuid, 'Village Davignon', 'village-davignon', 'V1-D-1561060'),
  (NULL::uuid, 'Vita Bella Villagio', 'vita-bella-villagio', 'V1-D-1561490'),
  (NULL::uuid, 'Vivendas do Lago', 'vivendas-do-lago', 'V1-D-527794'),
  (NULL::uuid, 'Wanel Ville', 'wanel-ville', 'V1-D-527796'),
  (NULL::uuid, 'Wanel Ville II', 'wanel-ville-ii', 'V1-D-494389'),
  (NULL::uuid, 'Zona Industrial', 'zona-industrial', 'V1-D-527799'),
  (NULL::uuid, 'Água Vermelha', 'agua-vermelha', 'V1-D-494700'),
  (NULL::uuid, 'Árvore Grande', 'arvore-grande', 'V1-D-494705'),
  (NULL::uuid, 'Éden', 'eden', 'V1-D-527297')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sud Mennucci/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sud Mennucci', 'SP', 'sud-mennucci', 'V1-C-109698', 3552304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535776')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Sumaré/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Sumaré', 'SP', 'sumare', 'V1-C-109700', 3552403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Altos de Sumaré', 'altos-de-sumare', 'V1-D-527800'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-527804'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-527805'),
  (NULL::uuid, 'Chácara Cruzeiro do Sul', 'chacara-cruzeiro-do-sul', 'V1-D-527806'),
  (NULL::uuid, 'Chácara Estrela D''Alva', 'chacara-estrela-dalva', 'V1-D-527807'),
  (NULL::uuid, 'Chácara Monte Alegre', 'chacara-monte-alegre', 'V1-D-527808'),
  (NULL::uuid, 'Chácara Primavera', 'chacara-primavera', 'V1-D-527810'),
  (NULL::uuid, 'Chácara Santa Antonieta (Nova Veneza)', 'chacara-santa-antonieta-nova-veneza', 'V1-D-527812'),
  (NULL::uuid, 'Chácaras Reunidas Anhangüera (Nova Veneza)', 'chacaras-reunidas-anhanguera-nova-veneza', 'V1-D-527814'),
  (NULL::uuid, 'Condomínio Coronel (Nova Veneza)', 'condominio-coronel-nova-veneza', 'V1-D-527815'),
  (NULL::uuid, 'Conjunto Habitacional Angelo Tomazin', 'conjunto-habitacional-angelo-tomazin', 'V1-D-527816'),
  (NULL::uuid, 'Estância Árvore da Vida', 'estancia-arvore-da-vida', 'V1-D-556836'),
  (NULL::uuid, 'Jardim Aclimação (Nova Veneza)', 'jardim-aclimacao-nova-veneza', 'V1-D-527818'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-527819'),
  (NULL::uuid, 'Jardim Amélia', 'jardim-amelia', 'V1-D-527820'),
  (NULL::uuid, 'Jardim Barcelona (Nova Veneza)', 'jardim-barcelona-nova-veneza', 'V1-D-527821'),
  (NULL::uuid, 'Jardim Basilicata', 'jardim-basilicata', 'V1-D-527822'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-527823'),
  (NULL::uuid, 'Jardim Bom Retiro (Nova Veneza)', 'jardim-bom-retiro-nova-veneza', 'V1-D-527824'),
  (NULL::uuid, 'Jardim Calegari (Nova Veneza)', 'jardim-calegari-nova-veneza', 'V1-D-527825'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-527826'),
  (NULL::uuid, 'Jardim Casa Verde', 'jardim-casa-verde', 'V1-D-546513'),
  (NULL::uuid, 'Jardim Cidade Nova (Nova Veneza)', 'jardim-cidade-nova-nova-veneza', 'V1-D-527828'),
  (NULL::uuid, 'Jardim Conceição (Nova Veneza)', 'jardim-conceicao-nova-veneza', 'V1-D-527829'),
  (NULL::uuid, 'Jardim Conceição II (Nova Veneza)', 'jardim-conceicao-ii-nova-veneza', 'V1-D-555023'),
  (NULL::uuid, 'Jardim Consteca', 'jardim-consteca', 'V1-D-527830'),
  (NULL::uuid, 'Jardim Dall''Orto', 'jardim-dallorto', 'V1-D-527831'),
  (NULL::uuid, 'Jardim Danúbio Azul (Nova Veneza)', 'jardim-danubio-azul-nova-veneza', 'V1-D-527832'),
  (NULL::uuid, 'Jardim Denadai (Nova Veneza)', 'jardim-denadai-nova-veneza', 'V1-D-527835'),
  (NULL::uuid, 'Jardim Dom Bosco I', 'jardim-dom-bosco-i', 'V1-D-540302'),
  (NULL::uuid, 'Jardim Dulce (Nova Veneza)', 'jardim-dulce-nova-veneza', 'V1-D-527838'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-527839'),
  (NULL::uuid, 'Jardim Eunice (Nova Veneza)', 'jardim-eunice-nova-veneza', 'V1-D-527840'),
  (NULL::uuid, 'Jardim Fantinatti (Nova Veneza)', 'jardim-fantinatti-nova-veneza', 'V1-D-527842'),
  (NULL::uuid, 'Jardim Interlagos', 'jardim-interlagos', 'V1-D-492549'),
  (NULL::uuid, 'Jardim Ipiranga (Nova Veneza)', 'jardim-ipiranga-nova-veneza', 'V1-D-527843'),
  (NULL::uuid, 'Jardim João Paulo II', 'jardim-joao-paulo-ii', 'V1-D-527844'),
  (NULL::uuid, 'Jardim Lucélia', 'jardim-lucelia', 'V1-D-527845'),
  (NULL::uuid, 'Jardim Luiz Cia', 'jardim-luiz-cia', 'V1-D-527847'),
  (NULL::uuid, 'Jardim Lúcia (Nova Veneza)', 'jardim-lucia-nova-veneza', 'V1-D-527846'),
  (NULL::uuid, 'Jardim Macarenko', 'jardim-macarenko', 'V1-D-527849'),
  (NULL::uuid, 'Jardim Manchester (Nova Veneza)', 'jardim-manchester-nova-veneza', 'V1-D-527850'),
  (NULL::uuid, 'Jardim Maracanã (Nova Veneza)', 'jardim-maracana-nova-veneza', 'V1-D-527851'),
  (NULL::uuid, 'Jardim Marchissolo', 'jardim-marchissolo', 'V1-D-527853'),
  (NULL::uuid, 'Jardim Maria Antonia (Nova Veneza)', 'jardim-maria-antonia-nova-veneza', 'V1-D-527852'),
  (NULL::uuid, 'Jardim Maria Luíza', 'jardim-maria-luiza', 'V1-D-548527'),
  (NULL::uuid, 'Jardim Martins (Nova Veneza)', 'jardim-martins-nova-veneza', 'V1-D-527854'),
  (NULL::uuid, 'Jardim Minezotta (Nova Veneza)', 'jardim-minezotta-nova-veneza', 'V1-D-527856'),
  (NULL::uuid, 'Jardim Mineápolis (Nova Veneza)', 'jardim-mineapolis-nova-veneza', 'V1-D-527855'),
  (NULL::uuid, 'Jardim Monte Santo', 'jardim-monte-santo', 'V1-D-527858'),
  (NULL::uuid, 'Jardim Morumbi (Nova Veneza)', 'jardim-morumbi-nova-veneza', 'V1-D-527859'),
  (NULL::uuid, 'Jardim Nova Aurora (Nova Veneza)', 'jardim-nova-aurora-nova-veneza', 'V1-D-527861'),
  (NULL::uuid, 'Jardim Nova Esperança I', 'jardim-nova-esperanca-i', 'V1-D-527801'),
  (NULL::uuid, 'Jardim Nova Esperança II', 'jardim-nova-esperanca-ii', 'V1-D-527802'),
  (NULL::uuid, 'Jardim Nova Esperança III', 'jardim-nova-esperanca-iii', 'V1-D-527803'),
  (NULL::uuid, 'Jardim Nova Terra (Nova Veneza)', 'jardim-nova-terra-nova-veneza', 'V1-D-527862'),
  (NULL::uuid, 'Jardim Nova Veneza (Nova Veneza)', 'jardim-nova-veneza-nova-veneza', 'V1-D-527863'),
  (NULL::uuid, 'Jardim Novo Paraná', 'jardim-novo-parana', 'V1-D-527864'),
  (NULL::uuid, 'Jardim Paraíso I (Nova Veneza)', 'jardim-paraiso-i-nova-veneza', 'V1-D-527865'),
  (NULL::uuid, 'Jardim Paraíso II (Nova Veneza)', 'jardim-paraiso-ii-nova-veneza', 'V1-D-527866'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-527867'),
  (NULL::uuid, 'Jardim Paulistano', 'jardim-paulistano', 'V1-D-527868'),
  (NULL::uuid, 'Jardim Picerno I', 'jardim-picerno-i', 'V1-D-527870'),
  (NULL::uuid, 'Jardim Picerno II', 'jardim-picerno-ii', 'V1-D-527871'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-527872'),
  (NULL::uuid, 'Jardim Puch', 'jardim-puch', 'V1-D-527873'),
  (NULL::uuid, 'Jardim Recanto dos Sonhos', 'jardim-recanto-dos-sonhos', 'V1-D-545955'),
  (NULL::uuid, 'Jardim Residencial Parque da Floresta', 'jardim-residencial-parque-da-floresta', 'V1-D-540303'),
  (NULL::uuid, 'Jardim Residencial Ravagnani', 'jardim-residencial-ravagnani', 'V1-D-552778'),
  (NULL::uuid, 'Jardim Residencial Vaughan', 'jardim-residencial-vaughan', 'V1-D-556095'),
  (NULL::uuid, 'Jardim Residencial Veccon', 'jardim-residencial-veccon', 'V1-D-548750'),
  (NULL::uuid, 'Jardim San Martins (Nova Veneza)', 'jardim-san-martins-nova-veneza', 'V1-D-527876'),
  (NULL::uuid, 'Jardim Santa Carolina (Nova Veneza)', 'jardim-santa-carolina-nova-veneza', 'V1-D-527878'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-550606'),
  (NULL::uuid, 'Jardim Santa Clara (Nova Veneza)', 'jardim-santa-clara-nova-veneza', 'V1-D-527880'),
  (NULL::uuid, 'Jardim Santa Eliza (Nova Veneza)', 'jardim-santa-eliza-nova-veneza', 'V1-D-527881'),
  (NULL::uuid, 'Jardim Santa Julia (Nova Veneza)', 'jardim-santa-julia-nova-veneza', 'V1-D-527882'),
  (NULL::uuid, 'Jardim Santa Lúcia (Nova Veneza)', 'jardim-santa-lucia-nova-veneza', 'V1-D-527883'),
  (NULL::uuid, 'Jardim Santa Madalena', 'jardim-santa-madalena', 'V1-D-527884'),
  (NULL::uuid, 'Jardim Santa Maria (Nova Veneza)', 'jardim-santa-maria-nova-veneza', 'V1-D-527885'),
  (NULL::uuid, 'Jardim Santa Olivia (Nova Veneza)', 'jardim-santa-olivia-nova-veneza', 'V1-D-527886'),
  (NULL::uuid, 'Jardim Santa Rosa (Nova Veneza)', 'jardim-santa-rosa-nova-veneza', 'V1-D-527887'),
  (NULL::uuid, 'Jardim Santa Terezinha (Nova Veneza)', 'jardim-santa-terezinha-nova-veneza', 'V1-D-527888'),
  (NULL::uuid, 'Jardim Santiago (Nova Veneza)', 'jardim-santiago-nova-veneza', 'V1-D-527889'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-527891'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-527892'),
  (NULL::uuid, 'Jardim São Francisco (Nova Veneza)', 'jardim-sao-francisco-nova-veneza', 'V1-D-527893'),
  (NULL::uuid, 'Jardim São Gerônimo (Nova Veneza)', 'jardim-sao-geronimo-nova-veneza', 'V1-D-527894'),
  (NULL::uuid, 'Jardim São Judas Tadeu (Nova Veneza)', 'jardim-sao-judas-tadeu-nova-veneza', 'V1-D-527896'),
  (NULL::uuid, 'Jardim São Luiz (Nova Veneza)', 'jardim-sao-luiz-nova-veneza', 'V1-D-527897'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-527898'),
  (NULL::uuid, 'Jardim Viel', 'jardim-viel', 'V1-D-527900'),
  (NULL::uuid, 'Jardim Vitória (Nova Veneza)', 'jardim-vitoria-nova-veneza', 'V1-D-527902'),
  (NULL::uuid, 'Jardim Volobueff (Nova Veneza)', 'jardim-volobueff-nova-veneza', 'V1-D-527903'),
  (NULL::uuid, 'Jardim das Oliveiras (Nova Veneza)', 'jardim-das-oliveiras-nova-veneza', 'V1-D-527833'),
  (NULL::uuid, 'Jardim das Orquídeas', 'jardim-das-orquideas', 'V1-D-530952'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-527834'),
  (NULL::uuid, 'Jardim do Trevo (Nova Veneza)', 'jardim-do-trevo-nova-veneza', 'V1-D-527837'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-548528'),
  (NULL::uuid, 'Loteamento Industrial Veccon Zeta', 'loteamento-industrial-veccon-zeta', 'V1-D-554059'),
  (NULL::uuid, 'Matão', 'matao', 'V1-D-495192'),
  (NULL::uuid, 'Parque Bandeirantes I (Nova Veneza)', 'parque-bandeirantes-i-nova-veneza', 'V1-D-527905'),
  (NULL::uuid, 'Parque Bandeirantes II (Nova Veneza)', 'parque-bandeirantes-ii-nova-veneza', 'V1-D-527906'),
  (NULL::uuid, 'Parque Dante Marmiroli', 'parque-dante-marmiroli', 'V1-D-527908'),
  (NULL::uuid, 'Parque Emília', 'parque-emilia', 'V1-D-527911'),
  (NULL::uuid, 'Parque Euclides Miranda', 'parque-euclides-miranda', 'V1-D-527912'),
  (NULL::uuid, 'Parque Florely (Nova Veneza)', 'parque-florely-nova-veneza', 'V1-D-527913'),
  (NULL::uuid, 'Parque Florença', 'parque-florenca', 'V1-D-530959'),
  (NULL::uuid, 'Parque Franceschini', 'parque-franceschini', 'V1-D-527915'),
  (NULL::uuid, 'Parque General Osório (Nova Veneza)', 'parque-general-osorio-nova-veneza', 'V1-D-527916'),
  (NULL::uuid, 'Parque Hongaro', 'parque-hongaro', 'V1-D-527917'),
  (NULL::uuid, 'Parque Ideal (Nova Veneza)', 'parque-ideal-nova-veneza', 'V1-D-527918'),
  (NULL::uuid, 'Parque Itália (Nova Veneza)', 'parque-italia-nova-veneza', 'V1-D-527919'),
  (NULL::uuid, 'Parque Jatobá (Nova Veneza)', 'parque-jatoba-nova-veneza', 'V1-D-527920'),
  (NULL::uuid, 'Parque João de Vasconcelos', 'parque-joao-de-vasconcelos', 'V1-D-527921'),
  (NULL::uuid, 'Parque Manoel de Vasconcelos', 'parque-manoel-de-vasconcelos', 'V1-D-527922'),
  (NULL::uuid, 'Parque Nova Veneza/Inocoop (Nova Veneza)', 'parque-nova-venezainocoop-nova-veneza', 'V1-D-527923'),
  (NULL::uuid, 'Parque Progresso (Nova Veneza)', 'parque-progresso-nova-veneza', 'V1-D-527924'),
  (NULL::uuid, 'Parque Residencial Casarão', 'parque-residencial-casarao', 'V1-D-527925'),
  (NULL::uuid, 'Parque Residencial Florença', 'parque-residencial-florenca', 'V1-D-527914'),
  (NULL::uuid, 'Parque Residencial Regina (Nova Veneza)', 'parque-residencial-regina-nova-veneza', 'V1-D-527926'),
  (NULL::uuid, 'Parque Residencial Salerno (Nova Veneza)', 'parque-residencial-salerno-nova-veneza', 'V1-D-527927'),
  (NULL::uuid, 'Parque Residencial Versailles', 'parque-residencial-versailles', 'V1-D-527933'),
  (NULL::uuid, 'Parque Residencial Virginio Basso', 'parque-residencial-virginio-basso', 'V1-D-527901'),
  (NULL::uuid, 'Parque Rosa e Silva', 'parque-rosa-e-silva', 'V1-D-527874'),
  (NULL::uuid, 'Parque Santo Antônio (Nova Veneza)', 'parque-santo-antonio-nova-veneza', 'V1-D-527928'),
  (NULL::uuid, 'Parque Sevilha (Nova Veneza)', 'parque-sevilha-nova-veneza', 'V1-D-527931'),
  (NULL::uuid, 'Parque Silva Azevedo (Nova Veneza)', 'parque-silva-azevedo-nova-veneza', 'V1-D-527932'),
  (NULL::uuid, 'Parque São Bento', 'parque-sao-bento', 'V1-D-527929'),
  (NULL::uuid, 'Parque Villa Flores', 'parque-villa-flores', 'V1-D-530956'),
  (NULL::uuid, 'Parque Virgílio Viel', 'parque-virgilio-viel', 'V1-D-527934'),
  (NULL::uuid, 'Parque Yolanda (Nova Veneza)', 'parque-yolanda-nova-veneza', 'V1-D-527935'),
  (NULL::uuid, 'Parque da Amizade (Nova Veneza)', 'parque-da-amizade-nova-veneza', 'V1-D-527907'),
  (NULL::uuid, 'Parque das Indústrias (Nova Veneza)', 'parque-das-industrias-nova-veneza', 'V1-D-527909'),
  (NULL::uuid, 'Parque das Nações (Nova Veneza)', 'parque-das-nacoes-nova-veneza', 'V1-D-527910'),
  (NULL::uuid, 'Planalto do Sol', 'planalto-do-sol', 'V1-D-527936'),
  (NULL::uuid, 'Real Park', 'real-park', 'V1-D-494893'),
  (NULL::uuid, 'Residencial Amália Luíza', 'residencial-amalia-luiza', 'V1-D-552655'),
  (NULL::uuid, 'Residencial Bordon', 'residencial-bordon', 'V1-D-543537'),
  (NULL::uuid, 'Residencial Guaira', 'residencial-guaira', 'V1-D-494027'),
  (NULL::uuid, 'Residencial Parque Pavan', 'residencial-parque-pavan', 'V1-D-549287'),
  (NULL::uuid, 'Residencial Portal Bordon II', 'residencial-portal-bordon-ii', 'V1-D-491570'),
  (NULL::uuid, 'Residencial Portal do Lago', 'residencial-portal-do-lago', 'V1-D-493798'),
  (NULL::uuid, 'Residencial Real Park Sumaré', 'residencial-real-park-sumare', 'V1-D-1557608'),
  (NULL::uuid, 'Residencial Recanto das Árvores', 'residencial-recanto-das-arvores', 'V1-D-527937'),
  (NULL::uuid, 'Sítio Sertãozinho', 'sitio-sertaozinho', 'V1-D-555980'),
  (NULL::uuid, 'Taquara Branca', 'taquara-branca', 'V1-D-492039'),
  (NULL::uuid, 'Vila Carlos Basso', 'vila-carlos-basso', 'V1-D-527939'),
  (NULL::uuid, 'Vila Carlota', 'vila-carlota', 'V1-D-527940'),
  (NULL::uuid, 'Vila Davina', 'vila-davina', 'V1-D-530958'),
  (NULL::uuid, 'Vila Diva (Nova Veneza)', 'vila-diva-nova-veneza', 'V1-D-527942'),
  (NULL::uuid, 'Vila Juliana', 'vila-juliana', 'V1-D-527943'),
  (NULL::uuid, 'Vila Menuzzo', 'vila-menuzzo', 'V1-D-527944'),
  (NULL::uuid, 'Vila Miranda', 'vila-miranda', 'V1-D-527945'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-492550'),
  (NULL::uuid, 'Vila Rebouças', 'vila-reboucas', 'V1-D-527947'),
  (NULL::uuid, 'Vila San Martin (Nova Veneza)', 'vila-san-martin-nova-veneza', 'V1-D-527811'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-527948'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-527949'),
  (NULL::uuid, 'Vila Sol Nascente', 'vila-sol-nascente', 'V1-D-530849'),
  (NULL::uuid, 'Vila Valle', 'vila-valle', 'V1-D-527950'),
  (NULL::uuid, 'Vila Yolanda Costa e Silva', 'vila-yolanda-costa-e-silva', 'V1-D-527951'),
  (NULL::uuid, 'Vila Zilda Natel', 'vila-zilda-natel', 'V1-D-527953'),
  (NULL::uuid, 'Villa Flora', 'villa-flora', 'V1-D-494867')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Suzano/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Suzano', 'SP', 'suzano', 'V1-C-109703', 3552502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Baruel', 'baruel', 'V1-D-531108'),
  (NULL::uuid, 'Caxangá', 'caxanga', 'V1-D-527956'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-527957'),
  (NULL::uuid, 'Chácara Boa Vista Palmeiras', 'chacara-boa-vista-palmeiras', 'V1-D-543169'),
  (NULL::uuid, 'Chácara Estância Paulista', 'chacara-estancia-paulista', 'V1-D-527958'),
  (NULL::uuid, 'Chácara Faggion', 'chacara-faggion', 'V1-D-527959'),
  (NULL::uuid, 'Chácara Nossa Senhora Aparecida I', 'chacara-nossa-senhora-aparecida-i', 'V1-D-527961'),
  (NULL::uuid, 'Chácara Nossa Senhora Aparecida II', 'chacara-nossa-senhora-aparecida-ii', 'V1-D-527971'),
  (NULL::uuid, 'Chácara Ouro Branco', 'chacara-ouro-branco', 'V1-D-527962'),
  (NULL::uuid, 'Chácara Primavera', 'chacara-primavera', 'V1-D-527963'),
  (NULL::uuid, 'Chácara Recreio Internacional', 'chacara-recreio-internacional', 'V1-D-527964'),
  (NULL::uuid, 'Chácara Sete Cruzes', 'chacara-sete-cruzes', 'V1-D-529324'),
  (NULL::uuid, 'Chácaras Bonanza', 'chacaras-bonanza', 'V1-D-527965'),
  (NULL::uuid, 'Chácaras Casemiro', 'chacaras-casemiro', 'V1-D-527966'),
  (NULL::uuid, 'Chácaras Ceres', 'chacaras-ceres', 'V1-D-527967'),
  (NULL::uuid, 'Chácaras Duchen', 'chacaras-duchen', 'V1-D-527969'),
  (NULL::uuid, 'Chácaras Monte Carlo', 'chacaras-monte-carlo', 'V1-D-527970'),
  (NULL::uuid, 'Chácaras Nova Suzano', 'chacaras-nova-suzano', 'V1-D-527972'),
  (NULL::uuid, 'Chácaras Reunidas Guaio', 'chacaras-reunidas-guaio', 'V1-D-527973'),
  (NULL::uuid, 'Chácaras São Judas Tadeu', 'chacaras-sao-judas-tadeu', 'V1-D-527974'),
  (NULL::uuid, 'Chácaras Virginia', 'chacaras-virginia', 'V1-D-527975'),
  (NULL::uuid, 'Cidade Boa Vista', 'cidade-boa-vista', 'V1-D-527976'),
  (NULL::uuid, 'Cidade Cruzeiro do Sul', 'cidade-cruzeiro-do-sul', 'V1-D-527977'),
  (NULL::uuid, 'Cidade Edson', 'cidade-edson', 'V1-D-527978'),
  (NULL::uuid, 'Cidade Miguel Badra', 'cidade-miguel-badra', 'V1-D-530563'),
  (NULL::uuid, 'Cidade Miguel Badra (Gleba 02)', 'cidade-miguel-badra-gleba-02', 'V1-D-527960'),
  (NULL::uuid, 'Clube dos Oficiais', 'clube-dos-oficiais', 'V1-D-527979'),
  (NULL::uuid, 'Conjunto Residencial Irai', 'conjunto-residencial-irai', 'V1-D-527981'),
  (NULL::uuid, 'Estância Americana', 'estancia-americana', 'V1-D-527982'),
  (NULL::uuid, 'Estância Angelina', 'estancia-angelina', 'V1-D-527983'),
  (NULL::uuid, 'Estância Piratininga', 'estancia-piratininga', 'V1-D-527984'),
  (NULL::uuid, 'Estância São Luís', 'estancia-sao-luis', 'V1-D-527985'),
  (NULL::uuid, 'Estância Tijuco Preto', 'estancia-tijuco-preto', 'V1-D-527986'),
  (NULL::uuid, 'Estância dos Pinheirais', 'estancia-dos-pinheirais', 'V1-D-529483'),
  (NULL::uuid, 'Fazenda Aya', 'fazenda-aya', 'V1-D-527987'),
  (NULL::uuid, 'Ipelândia', 'ipelandia', 'V1-D-527988'),
  (NULL::uuid, 'Jardim Aeródromo Internacional', 'jardim-aerodromo-internacional', 'V1-D-527989'),
  (NULL::uuid, 'Jardim Alterópolis', 'jardim-alteropolis', 'V1-D-527990'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-531013'),
  (NULL::uuid, 'Jardim Altos de Suzano', 'jardim-altos-de-suzano', 'V1-D-527991'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-527992'),
  (NULL::uuid, 'Jardim Ana Rosa', 'jardim-ana-rosa', 'V1-D-537785'),
  (NULL::uuid, 'Jardim Ana Rosa (Palmeiras)', 'jardim-ana-rosa-palmeiras', 'V1-D-537783'),
  (NULL::uuid, 'Jardim Anzai', 'jardim-anzai', 'V1-D-527994'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-530850'),
  (NULL::uuid, 'Jardim Belém', 'jardim-belem', 'V1-D-527995'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-527996'),
  (NULL::uuid, 'Jardim Cacique', 'jardim-cacique', 'V1-D-527997'),
  (NULL::uuid, 'Jardim Campestre', 'jardim-campestre', 'V1-D-527998'),
  (NULL::uuid, 'Jardim Carla', 'jardim-carla', 'V1-D-532367'),
  (NULL::uuid, 'Jardim Carlos Cooper', 'jardim-carlos-cooper', 'V1-D-527999'),
  (NULL::uuid, 'Jardim Carmem', 'jardim-carmem', 'V1-D-528000'),
  (NULL::uuid, 'Jardim Casa Branca', 'jardim-casa-branca', 'V1-D-528001'),
  (NULL::uuid, 'Jardim Chácara Méa', 'jardim-chacara-mea', 'V1-D-528002'),
  (NULL::uuid, 'Jardim Dona Benta', 'jardim-dona-benta', 'V1-D-528008'),
  (NULL::uuid, 'Jardim Dora', 'jardim-dora', 'V1-D-528009'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-528012'),
  (NULL::uuid, 'Jardim Etan', 'jardim-etan', 'V1-D-528013'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-528014'),
  (NULL::uuid, 'Jardim Fernandes', 'jardim-fernandes', 'V1-D-528015'),
  (NULL::uuid, 'Jardim Gardênia Azul', 'jardim-gardenia-azul', 'V1-D-528016'),
  (NULL::uuid, 'Jardim Graziela', 'jardim-graziela', 'V1-D-528017'),
  (NULL::uuid, 'Jardim Guaio', 'jardim-guaio', 'V1-D-494080'),
  (NULL::uuid, 'Jardim Guatambu', 'jardim-guatambu', 'V1-D-528019'),
  (NULL::uuid, 'Jardim Ikeda', 'jardim-ikeda', 'V1-D-528020'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-528021'),
  (NULL::uuid, 'Jardim Itamaracá', 'jardim-itamaraca', 'V1-D-528022'),
  (NULL::uuid, 'Jardim Japão', 'jardim-japao', 'V1-D-528024'),
  (NULL::uuid, 'Jardim Josué', 'jardim-josue', 'V1-D-528025'),
  (NULL::uuid, 'Jardim Lazzareschi', 'jardim-lazzareschi', 'V1-D-528026'),
  (NULL::uuid, 'Jardim Leblon', 'jardim-leblon', 'V1-D-528027'),
  (NULL::uuid, 'Jardim Leymar', 'jardim-leymar', 'V1-D-528028'),
  (NULL::uuid, 'Jardim Lincoln', 'jardim-lincoln', 'V1-D-528030'),
  (NULL::uuid, 'Jardim Luella', 'jardim-luella', 'V1-D-528031'),
  (NULL::uuid, 'Jardim Lígia', 'jardim-ligia', 'V1-D-528029'),
  (NULL::uuid, 'Jardim Maite', 'jardim-maite', 'V1-D-528032'),
  (NULL::uuid, 'Jardim Marcato', 'jardim-marcato', 'V1-D-528033'),
  (NULL::uuid, 'Jardim Margareth', 'jardim-margareth', 'V1-D-528034'),
  (NULL::uuid, 'Jardim Maria Emília', 'jardim-maria-emilia', 'V1-D-528035'),
  (NULL::uuid, 'Jardim Maria Helenice', 'jardim-maria-helenice', 'V1-D-495078'),
  (NULL::uuid, 'Jardim Mimosa', 'jardim-mimosa', 'V1-D-528036'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-528038'),
  (NULL::uuid, 'Jardim Monte Cristo', 'jardim-monte-cristo', 'V1-D-528039'),
  (NULL::uuid, 'Jardim Márcia', 'jardim-marcia', 'V1-D-534171'),
  (NULL::uuid, 'Jardim Míriam', 'jardim-miriam', 'V1-D-528037'),
  (NULL::uuid, 'Jardim Natal', 'jardim-natal', 'V1-D-528040'),
  (NULL::uuid, 'Jardim Nazareth', 'jardim-nazareth', 'V1-D-528041'),
  (NULL::uuid, 'Jardim Nena', 'jardim-nena', 'V1-D-528042'),
  (NULL::uuid, 'Jardim Nova América', 'jardim-nova-america', 'V1-D-528043'),
  (NULL::uuid, 'Jardim Nova Ipelândia', 'jardim-nova-ipelandia', 'V1-D-528044'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-531012'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528046'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-528047'),
  (NULL::uuid, 'Jardim Pompéia', 'jardim-pompeia', 'V1-D-528048'),
  (NULL::uuid, 'Jardim Quaresmeira', 'jardim-quaresmeira', 'V1-D-545869'),
  (NULL::uuid, 'Jardim Realce', 'jardim-realce', 'V1-D-528050'),
  (NULL::uuid, 'Jardim Residencial Suzano', 'jardim-residencial-suzano', 'V1-D-528052'),
  (NULL::uuid, 'Jardim Restinga', 'jardim-restinga', 'V1-D-528053'),
  (NULL::uuid, 'Jardim Revista', 'jardim-revista', 'V1-D-528054'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-528055'),
  (NULL::uuid, 'Jardim Santa Inês', 'jardim-santa-ines', 'V1-D-528056'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-528057'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-528058'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-528059'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-528060'),
  (NULL::uuid, 'Jardim Santos', 'jardim-santos', 'V1-D-538029'),
  (NULL::uuid, 'Jardim Saúde', 'jardim-saude', 'V1-D-528069'),
  (NULL::uuid, 'Jardim Silvestre', 'jardim-silvestre', 'V1-D-527954'),
  (NULL::uuid, 'Jardim Suzano', 'jardim-suzano', 'V1-D-528070'),
  (NULL::uuid, 'Jardim Suzanópolis', 'jardim-suzanopolis', 'V1-D-528071'),
  (NULL::uuid, 'Jardim São Bernardino', 'jardim-sao-bernardino', 'V1-D-528062'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-528063'),
  (NULL::uuid, 'Jardim São Luís', 'jardim-sao-luis', 'V1-D-528064'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-528066'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-528067'),
  (NULL::uuid, 'Jardim São Silvestre', 'jardim-sao-silvestre', 'V1-D-528068'),
  (NULL::uuid, 'Jardim Três Américas', 'jardim-tres-americas', 'V1-D-531138'),
  (NULL::uuid, 'Jardim Varan', 'jardim-varan', 'V1-D-528073'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-528074'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-528003'),
  (NULL::uuid, 'Jardim das Lavras', 'jardim-das-lavras', 'V1-D-528004'),
  (NULL::uuid, 'Jardim das Lavras II', 'jardim-das-lavras-ii', 'V1-D-528005'),
  (NULL::uuid, 'Jardim das Lavras Mirim', 'jardim-das-lavras-mirim', 'V1-D-528006'),
  (NULL::uuid, 'Jardim do Bosque', 'jardim-do-bosque', 'V1-D-529408'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-528007'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-528010'),
  (NULL::uuid, 'Jardim dos Ipês', 'jardim-dos-ipes', 'V1-D-530674'),
  (NULL::uuid, 'Jardim dos Pinheirais', 'jardim-dos-pinheirais', 'V1-D-528011'),
  (NULL::uuid, 'Meu Cantinho', 'meu-cantinho', 'V1-D-528075'),
  (NULL::uuid, 'Meu Sossego', 'meu-sossego', 'V1-D-528076'),
  (NULL::uuid, 'Palmeiras de São Paulo', 'palmeiras-de-sao-paulo', 'V1-D-528077'),
  (NULL::uuid, 'Parque Alvorada', 'parque-alvorada', 'V1-D-528078'),
  (NULL::uuid, 'Parque Astúrias', 'parque-asturias', 'V1-D-528079'),
  (NULL::uuid, 'Parque Buenos Aires', 'parque-buenos-aires', 'V1-D-528080'),
  (NULL::uuid, 'Parque Cerejeiras', 'parque-cerejeiras', 'V1-D-528081'),
  (NULL::uuid, 'Parque Maria Helena', 'parque-maria-helena', 'V1-D-528085'),
  (NULL::uuid, 'Parque Mirim', 'parque-mirim', 'V1-D-528086'),
  (NULL::uuid, 'Parque Palmeiras', 'parque-palmeiras', 'V1-D-528087'),
  (NULL::uuid, 'Parque Residencial Casa Branca', 'parque-residencial-casa-branca', 'V1-D-528088'),
  (NULL::uuid, 'Parque Residencial Samambaia', 'parque-residencial-samambaia', 'V1-D-528089'),
  (NULL::uuid, 'Parque Santa Rosa', 'parque-santa-rosa', 'V1-D-528090'),
  (NULL::uuid, 'Parque Suzano', 'parque-suzano', 'V1-D-528091'),
  (NULL::uuid, 'Parque Umuarama', 'parque-umuarama', 'V1-D-528092'),
  (NULL::uuid, 'Parque das Lavras', 'parque-das-lavras', 'V1-D-528082'),
  (NULL::uuid, 'Parque do Colégio', 'parque-do-colegio', 'V1-D-528083'),
  (NULL::uuid, 'Parque do Heroísmo', 'parque-do-heroismo', 'V1-D-528084'),
  (NULL::uuid, 'Quinta Divisão', 'quinta-divisao', 'V1-D-549406'),
  (NULL::uuid, 'Recanto Feliz', 'recanto-feliz', 'V1-D-528094'),
  (NULL::uuid, 'Recanto Maria de Jesus', 'recanto-maria-de-jesus', 'V1-D-528095'),
  (NULL::uuid, 'Recanto Ouro Fino', 'recanto-ouro-fino', 'V1-D-528096'),
  (NULL::uuid, 'Recanto São José', 'recanto-sao-jose', 'V1-D-528097'),
  (NULL::uuid, 'Recreio Bela Vista', 'recreio-bela-vista', 'V1-D-528098'),
  (NULL::uuid, 'Recreio Rio Bonito', 'recreio-rio-bonito', 'V1-D-528100'),
  (NULL::uuid, 'Recreio Santa Rita', 'recreio-santa-rita', 'V1-D-528101'),
  (NULL::uuid, 'Recreio Sertãozinho', 'recreio-sertaozinho', 'V1-D-528102'),
  (NULL::uuid, 'Recreio das Palmas', 'recreio-das-palmas', 'V1-D-528099'),
  (NULL::uuid, 'Rincão das Lendas', 'rincao-das-lendas', 'V1-D-528103'),
  (NULL::uuid, 'Rio Abaixo', 'rio-abaixo', 'V1-D-528104'),
  (NULL::uuid, 'Sesc', 'sesc', 'V1-D-528105'),
  (NULL::uuid, 'Sítio São José', 'sitio-sao-jose', 'V1-D-528106'),
  (NULL::uuid, 'Taba Marajoara', 'taba-marajoara', 'V1-D-528108'),
  (NULL::uuid, 'Vale das Serras', 'vale-das-serras', 'V1-D-528109'),
  (NULL::uuid, 'Veraneio Juruá', 'veraneio-jurua', 'V1-D-528110'),
  (NULL::uuid, 'Veraneio Suzano', 'veraneio-suzano', 'V1-D-528111'),
  (NULL::uuid, 'Vila Adelina', 'vila-adelina', 'V1-D-528112'),
  (NULL::uuid, 'Vila Adelino', 'vila-adelino', 'V1-D-528113'),
  (NULL::uuid, 'Vila Amorim', 'vila-amorim', 'V1-D-528115'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-528116'),
  (NULL::uuid, 'Vila Barros', 'vila-barros', 'V1-D-528117'),
  (NULL::uuid, 'Vila Beatriz', 'vila-beatriz', 'V1-D-528118'),
  (NULL::uuid, 'Vila Bela Vista', 'vila-bela-vista', 'V1-D-528119'),
  (NULL::uuid, 'Vila Cabrera', 'vila-cabrera', 'V1-D-528121'),
  (NULL::uuid, 'Vila Colorado', 'vila-colorado', 'V1-D-528124'),
  (NULL::uuid, 'Vila Costa', 'vila-costa', 'V1-D-528125'),
  (NULL::uuid, 'Vila Célia', 'vila-celia', 'V1-D-528122'),
  (NULL::uuid, 'Vila Figueira', 'vila-figueira', 'V1-D-528127'),
  (NULL::uuid, 'Vila Fátima', 'vila-fatima', 'V1-D-528126'),
  (NULL::uuid, 'Vila Helena', 'vila-helena', 'V1-D-528128'),
  (NULL::uuid, 'Vila Laura', 'vila-laura', 'V1-D-528130'),
  (NULL::uuid, 'Vila Maluf', 'vila-maluf', 'V1-D-528131'),
  (NULL::uuid, 'Vila Maneira', 'vila-maneira', 'V1-D-528132'),
  (NULL::uuid, 'Vila Maria de Maggi', 'vila-maria-de-maggi', 'V1-D-528133'),
  (NULL::uuid, 'Vila Mazza', 'vila-mazza', 'V1-D-528134'),
  (NULL::uuid, 'Vila Mifune', 'vila-mifune', 'V1-D-528135'),
  (NULL::uuid, 'Vila Monte Sion', 'vila-monte-sion', 'V1-D-528136'),
  (NULL::uuid, 'Vila Nova Amorim', 'vila-nova-amorim', 'V1-D-528137'),
  (NULL::uuid, 'Vila Nova Urupês', 'vila-nova-urupes', 'V1-D-528139'),
  (NULL::uuid, 'Vila Nova das Lavras', 'vila-nova-das-lavras', 'V1-D-528138'),
  (NULL::uuid, 'Vila Paiva', 'vila-paiva', 'V1-D-528140'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-530327'),
  (NULL::uuid, 'Vila Real Santista', 'vila-real-santista', 'V1-D-528142'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-528143'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-528147'),
  (NULL::uuid, 'Vila Sol Nascente', 'vila-sol-nascente', 'V1-D-528151'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-528148'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-528149'),
  (NULL::uuid, 'Vila São Pedro', 'vila-sao-pedro', 'V1-D-528150'),
  (NULL::uuid, 'Vila Theodoro', 'vila-theodoro', 'V1-D-528154'),
  (NULL::uuid, 'Vila Urupês', 'vila-urupes', 'V1-D-528155'),
  (NULL::uuid, 'Vila Varpa', 'vila-varpa', 'V1-D-530647'),
  (NULL::uuid, 'Vila Voeges', 'vila-voeges', 'V1-D-528156'),
  (NULL::uuid, 'Zona Jaguari', 'zona-jaguari', 'V1-D-528157'),
  (NULL::uuid, 'Zona Planalto', 'zona-planalto', 'V1-D-528158'),
  (NULL::uuid, 'Zona Ribeirão', 'zona-ribeirao', 'V1-D-528160')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Suzanápolis/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Suzanápolis', 'SP', 'suzanapolis', 'V1-C-109702', 3552551, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537872')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552551
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tabapuã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tabapuã', 'SP', 'tabapua', 'V1-C-109705', 3552601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535778')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tabatinga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tabatinga', 'SP', 'tabatinga', 'V1-C-109706', 3552700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537646')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taboão da Serra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taboão da Serra', 'SP', 'taboao-da-serra', 'V1-C-109707', 3552809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Arraial Paulista', 'arraial-paulista', 'V1-D-528161'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528162'),
  (NULL::uuid, 'Chácara Agrindus', 'chacara-agrindus', 'V1-D-528163'),
  (NULL::uuid, 'Cidade Intercap', 'cidade-intercap', 'V1-D-528164'),
  (NULL::uuid, 'Condomínio Iolanda', 'condominio-iolanda', 'V1-D-528165'),
  (NULL::uuid, 'Conjunto Residencial Belo Horizonte', 'conjunto-residencial-belo-horizonte', 'V1-D-529319'),
  (NULL::uuid, 'Jardim Altos do Taboao', 'jardim-altos-do-taboao', 'V1-D-528166'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-493674'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-528167'),
  (NULL::uuid, 'Jardim Beatriz', 'jardim-beatriz', 'V1-D-528168'),
  (NULL::uuid, 'Jardim Bom Tempo', 'jardim-bom-tempo', 'V1-D-528169'),
  (NULL::uuid, 'Jardim Bonanza', 'jardim-bonanza', 'V1-D-528170'),
  (NULL::uuid, 'Jardim Caner', 'jardim-caner', 'V1-D-528171'),
  (NULL::uuid, 'Jardim Clementino', 'jardim-clementino', 'V1-D-528172'),
  (NULL::uuid, 'Jardim Comunitário', 'jardim-comunitario', 'V1-D-531239'),
  (NULL::uuid, 'Jardim Elizabete', 'jardim-elizabete', 'V1-D-528174'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-528175'),
  (NULL::uuid, 'Jardim Frei Galvão', 'jardim-frei-galvao', 'V1-D-528176'),
  (NULL::uuid, 'Jardim Freitas Júnior', 'jardim-freitas-junior', 'V1-D-528177'),
  (NULL::uuid, 'Jardim Guaciara', 'jardim-guaciara', 'V1-D-528178'),
  (NULL::uuid, 'Jardim Guayana', 'jardim-guayana', 'V1-D-528179'),
  (NULL::uuid, 'Jardim Helena', 'jardim-helena', 'V1-D-528180'),
  (NULL::uuid, 'Jardim Henriqueta', 'jardim-henriqueta', 'V1-D-528181'),
  (NULL::uuid, 'Jardim Iracema', 'jardim-iracema', 'V1-D-528182'),
  (NULL::uuid, 'Jardim Irapua', 'jardim-irapua', 'V1-D-528183'),
  (NULL::uuid, 'Jardim Kuabara', 'jardim-kuabara', 'V1-D-528184'),
  (NULL::uuid, 'Jardim Leme', 'jardim-leme', 'V1-D-528185'),
  (NULL::uuid, 'Jardim Lotec', 'jardim-lotec', 'V1-D-528186'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-528187'),
  (NULL::uuid, 'Jardim Maria Helena', 'jardim-maria-helena', 'V1-D-528189'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-528190'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-528191'),
  (NULL::uuid, 'Jardim Maria Sampaio', 'jardim-maria-sampaio', 'V1-D-528192'),
  (NULL::uuid, 'Jardim Maria da Costa', 'jardim-maria-da-costa', 'V1-D-528188'),
  (NULL::uuid, 'Jardim Marlene', 'jardim-marlene', 'V1-D-528193'),
  (NULL::uuid, 'Jardim Mirna', 'jardim-mirna', 'V1-D-528194'),
  (NULL::uuid, 'Jardim Mituzi', 'jardim-mituzi', 'V1-D-528195'),
  (NULL::uuid, 'Jardim Monte Alegre', 'jardim-monte-alegre', 'V1-D-528196'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-530416'),
  (NULL::uuid, 'Jardim Novo Record', 'jardim-novo-record', 'V1-D-549215'),
  (NULL::uuid, 'Jardim Olinda', 'jardim-olinda', 'V1-D-528197'),
  (NULL::uuid, 'Jardim Oliveiras', 'jardim-oliveiras', 'V1-D-528198'),
  (NULL::uuid, 'Jardim Ouro Preto', 'jardim-ouro-preto', 'V1-D-528199'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-528200'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-528201'),
  (NULL::uuid, 'Jardim Pazini', 'jardim-pazini', 'V1-D-528202'),
  (NULL::uuid, 'Jardim Pedro Gonçalves', 'jardim-pedro-goncalves', 'V1-D-528203'),
  (NULL::uuid, 'Jardim Pirajussara', 'jardim-pirajussara', 'V1-D-528204'),
  (NULL::uuid, 'Jardim Record', 'jardim-record', 'V1-D-528205'),
  (NULL::uuid, 'Jardim Roberto', 'jardim-roberto', 'V1-D-528206'),
  (NULL::uuid, 'Jardim Saint Moritz', 'jardim-saint-moritz', 'V1-D-528207'),
  (NULL::uuid, 'Jardim Salete', 'jardim-salete', 'V1-D-528208'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-528209'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-528210'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-528211'),
  (NULL::uuid, 'Jardim Santa Terezinha', 'jardim-santa-terezinha', 'V1-D-528212'),
  (NULL::uuid, 'Jardim Santo Onofre', 'jardim-santo-onofre', 'V1-D-528213'),
  (NULL::uuid, 'Jardim Saporito', 'jardim-saporito', 'V1-D-528221'),
  (NULL::uuid, 'Jardim Scândia', 'jardim-scandia', 'V1-D-528222'),
  (NULL::uuid, 'Jardim Suína', 'jardim-suina', 'V1-D-528225'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-528214'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-528215'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-528216'),
  (NULL::uuid, 'Jardim São Mateus', 'jardim-sao-mateus', 'V1-D-528217'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-528218'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-528219'),
  (NULL::uuid, 'Jardim São Salvador', 'jardim-sao-salvador', 'V1-D-528220'),
  (NULL::uuid, 'Jardim Sílvia', 'jardim-silvia', 'V1-D-528223'),
  (NULL::uuid, 'Jardim Sílvio Sampaio', 'jardim-silvio-sampaio', 'V1-D-528224'),
  (NULL::uuid, 'Jardim Taboão', 'jardim-taboao', 'V1-D-528226'),
  (NULL::uuid, 'Jardim Trianon', 'jardim-trianon', 'V1-D-528230'),
  (NULL::uuid, 'Jardim Triângulo', 'jardim-triangulo', 'V1-D-528229'),
  (NULL::uuid, 'Jardim Três Irmãos', 'jardim-tres-irmaos', 'V1-D-528227'),
  (NULL::uuid, 'Jardim Três Marias', 'jardim-tres-marias', 'V1-D-528228'),
  (NULL::uuid, 'Jardim Virgínia', 'jardim-virginia', 'V1-D-528231'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-531036'),
  (NULL::uuid, 'Jardim Wanda', 'jardim-wanda', 'V1-D-528232'),
  (NULL::uuid, 'Jardim da Glória', 'jardim-da-gloria', 'V1-D-528173'),
  (NULL::uuid, 'Núcleo Residencial Isabela', 'nucleo-residencial-isabela', 'V1-D-528233'),
  (NULL::uuid, 'Parque Albina', 'parque-albina', 'V1-D-528234'),
  (NULL::uuid, 'Parque Assunção', 'parque-assuncao', 'V1-D-528235'),
  (NULL::uuid, 'Parque Industrial Daci', 'parque-industrial-daci', 'V1-D-528237'),
  (NULL::uuid, 'Parque Industrial Taboão da Serra', 'parque-industrial-taboao-da-serra', 'V1-D-528239'),
  (NULL::uuid, 'Parque Industrial das Oliveiras', 'parque-industrial-das-oliveiras', 'V1-D-528238'),
  (NULL::uuid, 'Parque Iracema', 'parque-iracema', 'V1-D-530673'),
  (NULL::uuid, 'Parque Jacarandá', 'parque-jacaranda', 'V1-D-528240'),
  (NULL::uuid, 'Parque Laguna', 'parque-laguna', 'V1-D-528241'),
  (NULL::uuid, 'Parque Marabá', 'parque-maraba', 'V1-D-528242'),
  (NULL::uuid, 'Parque Monte Alegre', 'parque-monte-alegre', 'V1-D-528243'),
  (NULL::uuid, 'Parque Pinheiros', 'parque-pinheiros', 'V1-D-528244'),
  (NULL::uuid, 'Parque Residencial Mônica', 'parque-residencial-monica', 'V1-D-528245'),
  (NULL::uuid, 'Parque Santos Dumont', 'parque-santos-dumont', 'V1-D-528246'),
  (NULL::uuid, 'Parque São Joaquim', 'parque-sao-joaquim', 'V1-D-528247'),
  (NULL::uuid, 'Parque Taboão', 'parque-taboao', 'V1-D-528248'),
  (NULL::uuid, 'Parque das Cigarreiras', 'parque-das-cigarreiras', 'V1-D-528236'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-493387'),
  (NULL::uuid, 'Sítio das Madres', 'sitio-das-madres', 'V1-D-528249'),
  (NULL::uuid, 'Vila Carmelina Gonçalves', 'vila-carmelina-goncalves', 'V1-D-528251'),
  (NULL::uuid, 'Vila Francisco Remeikis', 'vila-francisco-remeikis', 'V1-D-528253'),
  (NULL::uuid, 'Vila Iasi', 'vila-iasi', 'V1-D-528254'),
  (NULL::uuid, 'Vila Indiana', 'vila-indiana', 'V1-D-528255'),
  (NULL::uuid, 'Vila Mafalda', 'vila-mafalda', 'V1-D-528256'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-528257'),
  (NULL::uuid, 'Vila Sônia do Taboão', 'vila-sonia-do-taboao', 'V1-D-528258'),
  (NULL::uuid, 'Vila das Oliveiras', 'vila-das-oliveiras', 'V1-D-528252')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taciba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taciba', 'SP', 'taciba', 'V1-C-109708', 3552908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535880')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3552908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taguaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taguaí', 'SP', 'taguai', 'V1-C-109709', 3553005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535629')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taiaçu/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taiaçu', 'SP', 'taiacu', 'V1-C-109710', 3553104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537647')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taiúva/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taiúva', 'SP', 'taiuva', 'V1-C-109712', 3553203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537666')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tambaú/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tambaú', 'SP', 'tambau', 'V1-C-109714', 3553302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537669')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tanabi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tanabi', 'SP', 'tanabi', 'V1-C-109715', 3553401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535779'),
  (NULL::uuid, 'Ecatu', 'ecatu', 'V1-D-537851')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tapiraí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tapiraí', 'SP', 'tapirai', 'V1-C-109717', 3553500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro da Corujas', 'bairro-da-corujas', 'V1-D-493296'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535625'),
  (NULL::uuid, 'Loteamento Aguas de Sarapui', 'loteamento-aguas-de-sarapui', 'V1-D-494459'),
  (NULL::uuid, 'Recanto das Pedras', 'recanto-das-pedras', 'V1-D-493591'),
  (NULL::uuid, 'Turvo', 'turvo', 'V1-D-548630')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tapiratiba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tapiratiba', 'SP', 'tapiratiba', 'V1-C-109718', 3553609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535701'),
  (NULL::uuid, 'Itaiquara', 'itaiquara', 'V1-D-548623')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taquaral/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taquaral', 'SP', 'taquaral', 'V1-C-109719', 3553658, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537717')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553658
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taquaritinga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taquaritinga', 'SP', 'taquaritinga', 'V1-C-109720', 3553708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-530747'),
  (NULL::uuid, 'Vila Negri', 'vila-negri', 'V1-D-537723')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taquarituba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taquarituba', 'SP', 'taquarituba', 'V1-C-109721', 3553807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535630')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taquarivaí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taquarivaí', 'SP', 'taquarivai', 'V1-C-109722', 3553856, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537663')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553856
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tarabai/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tarabai', 'SP', 'tarabai', 'V1-C-109723', 3553906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535882')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tarumã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tarumã', 'SP', 'taruma', 'V1-C-109724', 3553955, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537670')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3553955
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tatuí/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tatuí', 'SP', 'tatui', 'V1-C-109725', 3554003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-552379'),
  (NULL::uuid, 'Bosques do Junqueira', 'bosques-do-junqueira', 'V1-D-533625'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-528263'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528264'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-528265'),
  (NULL::uuid, 'Chácara Junqueira', 'chacara-junqueira', 'V1-D-528267'),
  (NULL::uuid, 'Chácara Ramiro Soares', 'chacara-ramiro-soares', 'V1-D-550633'),
  (NULL::uuid, 'City Parque', 'city-parque', 'V1-D-543533'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-528269'),
  (NULL::uuid, 'Congonhal', 'congonhal', 'V1-D-491512'),
  (NULL::uuid, 'Conjunto Habitacional Amaro Padilha', 'conjunto-habitacional-amaro-padilha', 'V1-D-528270'),
  (NULL::uuid, 'Conjunto Habitacional Orlando Lisboa de Almeida', 'conjunto-habitacional-orlando-lisboa-de-almeida', 'V1-D-528271'),
  (NULL::uuid, 'Conjunto Habitacional Osvaldo Del Fiol', 'conjunto-habitacional-osvaldo-del-fiol', 'V1-D-549534'),
  (NULL::uuid, 'Enxovia', 'enxovia', 'V1-D-528272'),
  (NULL::uuid, 'Europark', 'europark', 'V1-D-533677'),
  (NULL::uuid, 'Fundação Educacional Manoel Guedes', 'fundacao-educacional-manoel-guedes', 'V1-D-528273'),
  (NULL::uuid, 'Guaxingu', 'guaxingu', 'V1-D-492211'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-528275'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-528276'),
  (NULL::uuid, 'Jardim Andrea Ville', 'jardim-andrea-ville', 'V1-D-528278'),
  (NULL::uuid, 'Jardim Andrea Ville II', 'jardim-andrea-ville-ii', 'V1-D-528279'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-528280'),
  (NULL::uuid, 'Jardim Camargo', 'jardim-camargo', 'V1-D-555202'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-528282'),
  (NULL::uuid, 'Jardim Fortunato Minghini', 'jardim-fortunato-minghini', 'V1-D-528283'),
  (NULL::uuid, 'Jardim Gonzaga', 'jardim-gonzaga', 'V1-D-528285'),
  (NULL::uuid, 'Jardim Gramado', 'jardim-gramado', 'V1-D-528286'),
  (NULL::uuid, 'Jardim Lageado', 'jardim-lageado', 'V1-D-543534'),
  (NULL::uuid, 'Jardim Lucila', 'jardim-lucila', 'V1-D-528288'),
  (NULL::uuid, 'Jardim Lírio', 'jardim-lirio', 'V1-D-528287'),
  (NULL::uuid, 'Jardim Manoel de Abreu', 'jardim-manoel-de-abreu', 'V1-D-528289'),
  (NULL::uuid, 'Jardim Mantovani', 'jardim-mantovani', 'V1-D-551992'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-528290'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-528291'),
  (NULL::uuid, 'Jardim Ordália', 'jardim-ordalia', 'V1-D-553788'),
  (NULL::uuid, 'Jardim Palmira', 'jardim-palmira', 'V1-D-528292'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528293'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-533675'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-528294'),
  (NULL::uuid, 'Jardim Primavera II', 'jardim-primavera-ii', 'V1-D-528295'),
  (NULL::uuid, 'Jardim Rosa Garcia', 'jardim-rosa-garcia', 'V1-D-528297'),
  (NULL::uuid, 'Jardim Saba', 'jardim-saba', 'V1-D-528298'),
  (NULL::uuid, 'Jardim San Raphael', 'jardim-san-raphael', 'V1-D-553127'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-528262'),
  (NULL::uuid, 'Jardim Santa Rita de Cássia', 'jardim-santa-rita-de-cassia', 'V1-D-528301'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-528303'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-528304'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-528305'),
  (NULL::uuid, 'Jardim Tatuí', 'jardim-tatui', 'V1-D-528306'),
  (NULL::uuid, 'Jardim Ternura', 'jardim-ternura', 'V1-D-528307'),
  (NULL::uuid, 'Jardim Thomaz Guedes', 'jardim-thomaz-guedes', 'V1-D-528308'),
  (NULL::uuid, 'Jardim Tokio', 'jardim-tokio', 'V1-D-528309'),
  (NULL::uuid, 'Jardim Vale da Lua', 'jardim-vale-da-lua', 'V1-D-528310'),
  (NULL::uuid, 'Jardim Wanderley', 'jardim-wanderley', 'V1-D-528311'),
  (NULL::uuid, 'Jardim XI de Agosto', 'jardim-xi-de-agosto', 'V1-D-528312'),
  (NULL::uuid, 'Jardim das Garças', 'jardim-das-garcas', 'V1-D-528284'),
  (NULL::uuid, 'Jardim das Perdizes', 'jardim-das-perdizes', 'V1-D-528281'),
  (NULL::uuid, 'Jardins Tatuí', 'jardins-tatui', 'V1-D-533630'),
  (NULL::uuid, 'Jardins de Tatuí', 'jardins-de-tatui', 'V1-D-543482'),
  (NULL::uuid, 'Jurumirim', 'jurumirim', 'V1-D-556076'),
  (NULL::uuid, 'Lincoln Parque', 'lincoln-parque', 'V1-D-528313'),
  (NULL::uuid, 'Loteamento Amaro Padilha', 'loteamento-amaro-padilha', 'V1-D-528314'),
  (NULL::uuid, 'Loteamento Empresarial Tatuí-I', 'loteamento-empresarial-tatui-i', 'V1-D-543485'),
  (NULL::uuid, 'Loteamento Modena', 'loteamento-modena', 'V1-D-528315'),
  (NULL::uuid, 'Mirandas', 'mirandas', 'V1-D-491477'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-494458'),
  (NULL::uuid, 'Nova Tatuí', 'nova-tatui', 'V1-D-528316'),
  (NULL::uuid, 'Parque Gerbeli', 'parque-gerbeli', 'V1-D-528317'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-533673'),
  (NULL::uuid, 'Parque Marajoara', 'parque-marajoara', 'V1-D-528318'),
  (NULL::uuid, 'Parque Residencial Colina das Estrelas', 'parque-residencial-colina-das-estrelas', 'V1-D-528319'),
  (NULL::uuid, 'Parque Residencial São Marcos', 'parque-residencial-sao-marcos', 'V1-D-528321'),
  (NULL::uuid, 'Parque Santa Maria', 'parque-santa-maria', 'V1-D-528322'),
  (NULL::uuid, 'Parque São Rafael', 'parque-sao-rafael', 'V1-D-528323'),
  (NULL::uuid, 'Pederneiras', 'pederneiras', 'V1-D-544248'),
  (NULL::uuid, 'Ponte Preta', 'ponte-preta', 'V1-D-550227'),
  (NULL::uuid, 'Portal das Nogueiras', 'portal-das-nogueiras', 'V1-D-528325'),
  (NULL::uuid, 'Residencial Alvorada', 'residencial-alvorada', 'V1-D-534321'),
  (NULL::uuid, 'Residencial Astória', 'residencial-astoria', 'V1-D-533678'),
  (NULL::uuid, 'Residencial Atlanta', 'residencial-atlanta', 'V1-D-533676'),
  (NULL::uuid, 'Residencial Donato Flores', 'residencial-donato-flores', 'V1-D-543483'),
  (NULL::uuid, 'Residencial Ecopark', 'residencial-ecopark', 'V1-D-533638'),
  (NULL::uuid, 'Residencial Guedes', 'residencial-guedes', 'V1-D-528320'),
  (NULL::uuid, 'Residencial São Conrado', 'residencial-sao-conrado', 'V1-D-533679'),
  (NULL::uuid, 'Residencial Vice-Prefeito Nelson Fiuza', 'residencial-vice-prefeito-nelson-fiuza', 'V1-D-543484'),
  (NULL::uuid, 'Residencial Village Vitória', 'residencial-village-vitoria', 'V1-D-543531'),
  (NULL::uuid, 'San Marino', 'san-marino', 'V1-D-543491'),
  (NULL::uuid, 'Sena Ville', 'sena-ville', 'V1-D-550905'),
  (NULL::uuid, 'São Judas Tadeu', 'sao-judas-tadeu', 'V1-D-528326'),
  (NULL::uuid, 'Tanque Novo', 'tanque-novo', 'V1-D-550414'),
  (NULL::uuid, 'Tanquinho', 'tanquinho', 'V1-D-555201'),
  (NULL::uuid, 'Vale dos Lagos', 'vale-dos-lagos', 'V1-D-528327'),
  (NULL::uuid, 'Vila Americana', 'vila-americana', 'V1-D-528328'),
  (NULL::uuid, 'Vila Angélica', 'vila-angelica', 'V1-D-528329'),
  (NULL::uuid, 'Vila Bandeirantes', 'vila-bandeirantes', 'V1-D-528330'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-528331'),
  (NULL::uuid, 'Vila Doutor Laurindo', 'vila-doutor-laurindo', 'V1-D-528334'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-528335'),
  (NULL::uuid, 'Vila Ezequiel', 'vila-ezequiel', 'V1-D-528336'),
  (NULL::uuid, 'Vila Juca Menezes', 'vila-juca-menezes', 'V1-D-528338'),
  (NULL::uuid, 'Vila Jurema', 'vila-jurema', 'V1-D-528339'),
  (NULL::uuid, 'Vila Monte Verde', 'vila-monte-verde', 'V1-D-533674'),
  (NULL::uuid, 'Vila Paulina', 'vila-paulina', 'V1-D-528340'),
  (NULL::uuid, 'Vila Santa Adelia', 'vila-santa-adelia', 'V1-D-528342'),
  (NULL::uuid, 'Vila Santa Emília', 'vila-santa-emilia', 'V1-D-528343'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-528344'),
  (NULL::uuid, 'Vila Santa Luzia', 'vila-santa-luzia', 'V1-D-528345'),
  (NULL::uuid, 'Vila São Cristóvão', 'vila-sao-cristovao', 'V1-D-528346'),
  (NULL::uuid, 'Vila São Lázaro', 'vila-sao-lazaro', 'V1-D-528347'),
  (NULL::uuid, 'Vila São Manoel', 'vila-sao-manoel', 'V1-D-528348'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-528349'),
  (NULL::uuid, 'Village Engenheiro Campos', 'village-engenheiro-campos', 'V1-D-533628')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Taubaté/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Taubaté', 'SP', 'taubate', 'V1-C-109726', 3554102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Adélia Afonso', 'adelia-afonso', 'V1-D-550827'),
  (NULL::uuid, 'Alto São Pedro', 'alto-sao-pedro', 'V1-D-528355'),
  (NULL::uuid, 'Alto de São João', 'alto-de-sao-joao', 'V1-D-550822'),
  (NULL::uuid, 'Alto do Cristo', 'alto-do-cristo', 'V1-D-494718'),
  (NULL::uuid, 'Areao', 'areao', 'V1-D-550576'),
  (NULL::uuid, 'Barranco', 'barranco', 'V1-D-549258'),
  (NULL::uuid, 'Barreiro', 'barreiro', 'V1-D-550603'),
  (NULL::uuid, 'Bel Recanto', 'bel-recanto', 'V1-D-528357'),
  (NULL::uuid, 'Belém', 'belem', 'V1-D-553966'),
  (NULL::uuid, 'Bosque da Saúde', 'bosque-da-saude', 'V1-D-528359'),
  (NULL::uuid, 'Caixa D''água', 'caixa-dagua', 'V1-D-551702'),
  (NULL::uuid, 'Campos Elíseos', 'campos-eliseos', 'V1-D-528360'),
  (NULL::uuid, 'Cavex', 'cavex', 'V1-D-495276'),
  (NULL::uuid, 'Cecap', 'cecap', 'V1-D-528362'),
  (NULL::uuid, 'Central Parque', 'central-parque', 'V1-D-555657'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528364'),
  (NULL::uuid, 'Chácara Doutor Hipólito', 'chacara-doutor-hipolito', 'V1-D-550823'),
  (NULL::uuid, 'Chácara Guisard', 'chacara-guisard', 'V1-D-495372'),
  (NULL::uuid, 'Chácara Leal', 'chacara-leal', 'V1-D-550732'),
  (NULL::uuid, 'Chácara Olaria', 'chacara-olaria', 'V1-D-555659'),
  (NULL::uuid, 'Chácara Santa Luzia', 'chacara-santa-luzia', 'V1-D-551694'),
  (NULL::uuid, 'Chácara São Félix', 'chacara-sao-felix', 'V1-D-528374'),
  (NULL::uuid, 'Chácara São Silvestre', 'chacara-sao-silvestre', 'V1-D-528375'),
  (NULL::uuid, 'Chácara do Visconde', 'chacara-do-visconde', 'V1-D-528366'),
  (NULL::uuid, 'Chácaras Cataguá', 'chacaras-catagua', 'V1-D-528377'),
  (NULL::uuid, 'Chácaras Reunidas Brasil', 'chacaras-reunidas-brasil', 'V1-D-551704'),
  (NULL::uuid, 'Cidade Deus', 'cidade-deus', 'V1-D-550828'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-528380'),
  (NULL::uuid, 'Colinas', 'colinas', 'V1-D-494875'),
  (NULL::uuid, 'Condomínio Cataguá Way', 'condominio-catagua-way', 'V1-D-1558532'),
  (NULL::uuid, 'Conjunto Habitacional C.D.H.U.', 'conjunto-habitacional-cdhu', 'V1-D-530363'),
  (NULL::uuid, 'Conjunto Habitacional Humberto Passarelli', 'conjunto-habitacional-humberto-passarelli', 'V1-D-550168'),
  (NULL::uuid, 'Conjunto Habitacional José Benedito de Moura Bona', 'conjunto-habitacional-jose-benedito-de-moura-bona', 'V1-D-552144'),
  (NULL::uuid, 'Conjunto Habitacional Taubaté E', 'conjunto-habitacional-taubate-e', 'V1-D-549748'),
  (NULL::uuid, 'Conjunto Habitacional Água Quente', 'conjunto-habitacional-agua-quente', 'V1-D-543634'),
  (NULL::uuid, 'Conjunto Residencial Alaor Ferreira Lima', 'conjunto-residencial-alaor-ferreira-lima', 'V1-D-553695'),
  (NULL::uuid, 'Conjunto Residencial São Francisco', 'conjunto-residencial-sao-francisco', 'V1-D-555658'),
  (NULL::uuid, 'Constroem', 'constroem', 'V1-D-495371'),
  (NULL::uuid, 'Distrito Industrial do Una II', 'distrito-industrial-do-una-ii', 'V1-D-548509'),
  (NULL::uuid, 'Emecal', 'emecal', 'V1-D-495370'),
  (NULL::uuid, 'Esplanada Independência', 'esplanada-independencia', 'V1-D-528392'),
  (NULL::uuid, 'Esplanada Santa Helena', 'esplanada-santa-helena', 'V1-D-550743'),
  (NULL::uuid, 'Esplanada Santa Terezinha', 'esplanada-santa-terezinha', 'V1-D-528393'),
  (NULL::uuid, 'Estiva', 'estiva', 'V1-D-528394'),
  (NULL::uuid, 'Flor do Vale', 'flor-do-vale', 'V1-D-495369'),
  (NULL::uuid, 'Fonte Imaculada', 'fonte-imaculada', 'V1-D-553691'),
  (NULL::uuid, 'Granja Daniel', 'granja-daniel', 'V1-D-549750'),
  (NULL::uuid, 'Granjas Panorama', 'granjas-panorama', 'V1-D-554560'),
  (NULL::uuid, 'Granjas Rurais Reunidas São Judas Tadeu', 'granjas-rurais-reunidas-sao-judas-tadeu', 'V1-D-528398'),
  (NULL::uuid, 'Granjas Santa Terezinha', 'granjas-santa-terezinha', 'V1-D-554876'),
  (NULL::uuid, 'Granville', 'granville', 'V1-D-499130'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-555819'),
  (NULL::uuid, 'Itaim', 'itaim', 'V1-D-549760'),
  (NULL::uuid, 'Jaraguá Novo', 'jaragua-novo', 'V1-D-494876'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-555783'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-545954'),
  (NULL::uuid, 'Jardim Ana Emilia', 'jardim-ana-emilia', 'V1-D-549473'),
  (NULL::uuid, 'Jardim Ana Rosa', 'jardim-ana-rosa', 'V1-D-528403'),
  (NULL::uuid, 'Jardim Baronesa', 'jardim-baronesa', 'V1-D-528404'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-528406'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-555780'),
  (NULL::uuid, 'Jardim Canuto Borges', 'jardim-canuto-borges', 'V1-D-549729'),
  (NULL::uuid, 'Jardim Columbia', 'jardim-columbia', 'V1-D-550678'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-543134'),
  (NULL::uuid, 'Jardim Eulália', 'jardim-eulalia', 'V1-D-528419'),
  (NULL::uuid, 'Jardim Garcez', 'jardim-garcez', 'V1-D-550798'),
  (NULL::uuid, 'Jardim Gurilândia', 'jardim-gurilandia', 'V1-D-528422'),
  (NULL::uuid, 'Jardim Humaitá', 'jardim-humaita', 'V1-D-550829'),
  (NULL::uuid, 'Jardim Hípica Pinheiro', 'jardim-hipica-pinheiro', 'V1-D-550339'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-528426'),
  (NULL::uuid, 'Jardim Jaraguá', 'jardim-jaragua', 'V1-D-528428'),
  (NULL::uuid, 'Jardim Julieta', 'jardim-julieta', 'V1-D-528429'),
  (NULL::uuid, 'Jardim Liete', 'jardim-liete', 'V1-D-551703'),
  (NULL::uuid, 'Jardim Maria Augusta', 'jardim-maria-augusta', 'V1-D-528431'),
  (NULL::uuid, 'Jardim Marlene Miranda', 'jardim-marlene-miranda', 'V1-D-528433'),
  (NULL::uuid, 'Jardim Mesquita', 'jardim-mesquita', 'V1-D-493150'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-495367'),
  (NULL::uuid, 'Jardim Morumby', 'jardim-morumby', 'V1-D-550575'),
  (NULL::uuid, 'Jardim Mourisco', 'jardim-mourisco', 'V1-D-550797'),
  (NULL::uuid, 'Jardim Neusa Maria', 'jardim-neusa-maria', 'V1-D-555682'),
  (NULL::uuid, 'Jardim Oásis', 'jardim-oasis', 'V1-D-499129'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-554877'),
  (NULL::uuid, 'Jardim Russi', 'jardim-russi', 'V1-D-550824'),
  (NULL::uuid, 'Jardim Sandra Maria', 'jardim-sandra-maria', 'V1-D-528440'),
  (NULL::uuid, 'Jardim Santa Catarina', 'jardim-santa-catarina', 'V1-D-552388'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-528442'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-528443'),
  (NULL::uuid, 'Jardim Santa Tereza', 'jardim-santa-tereza', 'V1-D-528445'),
  (NULL::uuid, 'Jardim Sonia Maria', 'jardim-sonia-maria', 'V1-D-549770'),
  (NULL::uuid, 'Jardim São Benedito', 'jardim-sao-benedito', 'V1-D-550713'),
  (NULL::uuid, 'Jardim da Luz', 'jardim-da-luz', 'V1-D-528411'),
  (NULL::uuid, 'Jardim das Bandeiras', 'jardim-das-bandeiras', 'V1-D-528412'),
  (NULL::uuid, 'Jardim das Monções', 'jardim-das-moncoes', 'V1-D-528414'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-528415'),
  (NULL::uuid, 'Jardim de Alah', 'jardim-de-alah', 'V1-D-495368'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-550588'),
  (NULL::uuid, 'Jardim dos Estados', 'jardim-dos-estados', 'V1-D-549655'),
  (NULL::uuid, 'Lavadouro de Areia', 'lavadouro-de-areia', 'V1-D-549731'),
  (NULL::uuid, 'Loteamento Industrial', 'loteamento-industrial', 'V1-D-528454'),
  (NULL::uuid, 'Loteamento Residencial Fazenda Casa Grande', 'loteamento-residencial-fazenda-casa-grande', 'V1-D-1558272'),
  (NULL::uuid, 'Loteamento Residencial e Comercial Bosque Flamboyant', 'loteamento-residencial-e-comercial-bosque-flamboyant', 'V1-D-1558271'),
  (NULL::uuid, 'Monjolinho', 'monjolinho', 'V1-D-495366'),
  (NULL::uuid, 'Monte Belo', 'monte-belo', 'V1-D-528460'),
  (NULL::uuid, 'Monção', 'moncao', 'V1-D-550744'),
  (NULL::uuid, 'Morada do Vale', 'morada-do-vale', 'V1-D-499300'),
  (NULL::uuid, 'Morada dos Nobres', 'morada-dos-nobres', 'V1-D-528461'),
  (NULL::uuid, 'Padre Cursino', 'padre-cursino', 'V1-D-555818'),
  (NULL::uuid, 'Parque Aeroporto', 'parque-aeroporto', 'V1-D-528463'),
  (NULL::uuid, 'Parque Arco Íris', 'parque-arco-iris', 'V1-D-550799'),
  (NULL::uuid, 'Parque Esperança', 'parque-esperanca', 'V1-D-548843'),
  (NULL::uuid, 'Parque Ipanema', 'parque-ipanema', 'V1-D-554525'),
  (NULL::uuid, 'Parque Jaraguá', 'parque-jaragua', 'V1-D-549654'),
  (NULL::uuid, 'Parque Mauá', 'parque-maua', 'V1-D-555782'),
  (NULL::uuid, 'Parque Paduan', 'parque-paduan', 'V1-D-550589'),
  (NULL::uuid, 'Parque Piratininga', 'parque-piratininga', 'V1-D-528471'),
  (NULL::uuid, 'Parque Residencial Bom Conselho', 'parque-residencial-bom-conselho', 'V1-D-528475'),
  (NULL::uuid, 'Parque Sabará', 'parque-sabara', 'V1-D-550800'),
  (NULL::uuid, 'Parque Santo Antônio', 'parque-santo-antonio', 'V1-D-528478'),
  (NULL::uuid, 'Parque Senhor do Bonfim', 'parque-senhor-do-bonfim', 'V1-D-528482'),
  (NULL::uuid, 'Parque São Cristóvão', 'parque-sao-cristovao', 'V1-D-528479'),
  (NULL::uuid, 'Parque São Jorge', 'parque-sao-jorge', 'V1-D-550795'),
  (NULL::uuid, 'Parque São Luís', 'parque-sao-luis', 'V1-D-528481'),
  (NULL::uuid, 'Parque Tabaeté', 'parque-tabaete', 'V1-D-550714'),
  (NULL::uuid, 'Parque Taubateguassu', 'parque-taubateguassu', 'V1-D-549727'),
  (NULL::uuid, 'Parque Três Marias', 'parque-tres-marias', 'V1-D-499362'),
  (NULL::uuid, 'Parque Urupês', 'parque-urupes', 'V1-D-549726'),
  (NULL::uuid, 'Parque das Flores', 'parque-das-flores', 'V1-D-550733'),
  (NULL::uuid, 'Pinhão', 'pinhao', 'V1-D-550592'),
  (NULL::uuid, 'Piracangaguá', 'piracangagua', 'V1-D-553714'),
  (NULL::uuid, 'Piracangaguá (Chácara Flórida)', 'piracangagua-chacara-florida', 'V1-D-528368'),
  (NULL::uuid, 'Piracangaguá (Jardim dos Pássaros)', 'piracangagua-jardim-dos-passaros', 'V1-D-548680'),
  (NULL::uuid, 'Quinta das Frutas', 'quinta-das-frutas', 'V1-D-495365'),
  (NULL::uuid, 'Quiririm', 'quiririm', 'V1-D-528489'),
  (NULL::uuid, 'Recanto dos Coqueirais', 'recanto-dos-coqueirais', 'V1-D-554524'),
  (NULL::uuid, 'Registro', 'registro', 'V1-D-552009'),
  (NULL::uuid, 'Residencial Bardan', 'residencial-bardan', 'V1-D-549725'),
  (NULL::uuid, 'Residencial Colinas', 'residencial-colinas', 'V1-D-495364'),
  (NULL::uuid, 'Residencial D''Napoli', 'residencial-dnapoli', 'V1-D-543133'),
  (NULL::uuid, 'Residencial Dalla Rosa', 'residencial-dalla-rosa', 'V1-D-528493'),
  (NULL::uuid, 'Residencial Estoril', 'residencial-estoril', 'V1-D-530335'),
  (NULL::uuid, 'Residencial Flamboyant', 'residencial-flamboyant', 'V1-D-499396'),
  (NULL::uuid, 'Residencial Novo Horizonte', 'residencial-novo-horizonte', 'V1-D-545881'),
  (NULL::uuid, 'Residencial Ouroville', 'residencial-ouroville', 'V1-D-1557671'),
  (NULL::uuid, 'Residencial Paraíso', 'residencial-paraiso', 'V1-D-528496'),
  (NULL::uuid, 'Residencial Portal da Mantiqueira', 'residencial-portal-da-mantiqueira', 'V1-D-550320'),
  (NULL::uuid, 'Residencial Santa Inês', 'residencial-santa-ines', 'V1-D-494444'),
  (NULL::uuid, 'Residencial São Charbel', 'residencial-sao-charbel', 'V1-D-555781'),
  (NULL::uuid, 'Residencial Sítio Santo Antônio', 'residencial-sitio-santo-antonio', 'V1-D-528499'),
  (NULL::uuid, 'Residencial Vila Velha', 'residencial-vila-velha', 'V1-D-550734'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-550825'),
  (NULL::uuid, 'Santa Luzia Rural', 'santa-luzia-rural', 'V1-D-551695'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-550830'),
  (NULL::uuid, 'Santo Antonio do Pastinho', 'santo-antonio-do-pastinho', 'V1-D-494877'),
  (NULL::uuid, 'Sete Voltas', 'sete-voltas', 'V1-D-499218'),
  (NULL::uuid, 'Shalom', 'shalom', 'V1-D-494527'),
  (NULL::uuid, 'São Gonçalo', 'sao-goncalo', 'V1-D-533470'),
  (NULL::uuid, 'Taboão', 'taboao', 'V1-D-550617'),
  (NULL::uuid, 'Terra Nova', 'terra-nova', 'V1-D-528507'),
  (NULL::uuid, 'UNA', 'una', 'V1-D-530368'),
  (NULL::uuid, 'Vale dos Cristais', 'vale-dos-cristais', 'V1-D-1558322'),
  (NULL::uuid, 'Vila Albina', 'vila-albina', 'V1-D-549728'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-548723'),
  (NULL::uuid, 'Vila Areao', 'vila-areao', 'V1-D-550796'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-528509'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-550579'),
  (NULL::uuid, 'Vila Costa', 'vila-costa', 'V1-D-550712'),
  (NULL::uuid, 'Vila Das Graças', 'vila-das-gracas', 'V1-D-495363'),
  (NULL::uuid, 'Vila Edmundo', 'vila-edmundo', 'V1-D-550710'),
  (NULL::uuid, 'Vila Elvira', 'vila-elvira', 'V1-D-554526'),
  (NULL::uuid, 'Vila Iapi', 'vila-iapi', 'V1-D-528516'),
  (NULL::uuid, 'Vila Jaboticabeira', 'vila-jaboticabeira', 'V1-D-528517'),
  (NULL::uuid, 'Vila Jaboticabeiras', 'vila-jaboticabeiras', 'V1-D-550826'),
  (NULL::uuid, 'Vila José Pedro da Cunha', 'vila-jose-pedro-da-cunha', 'V1-D-550831'),
  (NULL::uuid, 'Vila Marly', 'vila-marly', 'V1-D-550577'),
  (NULL::uuid, 'Vila Mathilde', 'vila-mathilde', 'V1-D-555683'),
  (NULL::uuid, 'Vila Nogueira', 'vila-nogueira', 'V1-D-550580'),
  (NULL::uuid, 'Vila Nossa Senhora das Graças', 'vila-nossa-senhora-das-gracas', 'V1-D-528526'),
  (NULL::uuid, 'Vila Odete', 'vila-odete', 'V1-D-550735'),
  (NULL::uuid, 'Vila Olímpia', 'vila-olimpia', 'V1-D-499299'),
  (NULL::uuid, 'Vila Paulista', 'vila-paulista', 'V1-D-555820'),
  (NULL::uuid, 'Vila Prosperidade', 'vila-prosperidade', 'V1-D-554523'),
  (NULL::uuid, 'Vila Regedor', 'vila-regedor', 'V1-D-528531'),
  (NULL::uuid, 'Vila Rezende', 'vila-rezende', 'V1-D-554522'),
  (NULL::uuid, 'Vila Santa Fé', 'vila-santa-fe', 'V1-D-550711'),
  (NULL::uuid, 'Vila Santa Isabel', 'vila-santa-isabel', 'V1-D-550731'),
  (NULL::uuid, 'Vila São Carlos', 'vila-sao-carlos', 'V1-D-555684'),
  (NULL::uuid, 'Vila São Geraldo', 'vila-sao-geraldo', 'V1-D-528537'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-550578'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-528539'),
  (NULL::uuid, 'Vila Velha II', 'vila-velha-ii', 'V1-D-552665'),
  (NULL::uuid, 'Vila dos Comerciarios II', 'vila-dos-comerciarios-ii', 'V1-D-552145'),
  (NULL::uuid, 'Água Quente', 'agua-quente', 'V1-D-550745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tejupá/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tejupá', 'SP', 'tejupa', 'V1-C-109728', 3554201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535632'),
  (NULL::uuid, 'Ribeirão Bonito', 'ribeirao-bonito', 'V1-D-548555'),
  (NULL::uuid, 'Águas Virtuosas', 'aguas-virtuosas', 'V1-D-537614')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Teodoro Sampaio/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Teodoro Sampaio', 'SP', 'teodoro-sampaio', 'V1-C-109729', 3554300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535883')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Terra Roxa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Terra Roxa', 'SP', 'terra-roxa', 'V1-C-109732', 3554409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537671')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tietê/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tietê', 'SP', 'tiete', 'V1-C-109735', 3554508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Caixa Dom Água', 'caixa-dom-agua', 'V1-D-491891'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496308'),
  (NULL::uuid, 'Jardim Bacili', 'jardim-bacili', 'V1-D-493112'),
  (NULL::uuid, 'Jardim Bonanza', 'jardim-bonanza', 'V1-D-491844'),
  (NULL::uuid, 'Nova Tietê', 'nova-tiete', 'V1-D-530759'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491451')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Timburi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Timburi', 'SP', 'timburi', 'V1-C-109736', 3554607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535633')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Torre de Pedra/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Torre de Pedra', 'SP', 'torre-de-pedra', 'V1-C-109738', 3554656, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537672')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554656
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Torrinha/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Torrinha', 'SP', 'torrinha', 'V1-C-109739', 3554706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535777'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491174')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Trabiju/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Trabiju', 'SP', 'trabiju', 'V1-C-109740', 3554755, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537886')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554755
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tremembé/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tremembé', 'SP', 'tremembe', 'V1-C-109741', 3554805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos Guedes', 'bairro-dos-guedes', 'V1-D-495362'),
  (NULL::uuid, 'Benvirá', 'benvira', 'V1-D-494656'),
  (NULL::uuid, 'Bosque dos Pássaros', 'bosque-dos-passaros', 'V1-D-1558313'),
  (NULL::uuid, 'Caminho Novo', 'caminho-novo', 'V1-D-1558268'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534177'),
  (NULL::uuid, 'Condomínio Campos do Conde', 'condominio-campos-do-conde', 'V1-D-499409'),
  (NULL::uuid, 'Condomínio Eldorado', 'condominio-eldorado', 'V1-D-495361'),
  (NULL::uuid, 'Condomínio Morada do Visconde', 'condominio-morada-do-visconde', 'V1-D-1558314'),
  (NULL::uuid, 'Condomínio Pinheiros de Tremembé', 'condominio-pinheiros-de-tremembe', 'V1-D-1558311'),
  (NULL::uuid, 'Condomínio Portal Do Sol', 'condominio-portal-do-sol', 'V1-D-1558309'),
  (NULL::uuid, 'Condomínio vale do Sol', 'condominio-vale-do-sol', 'V1-D-1558308'),
  (NULL::uuid, 'Flor do Vale', 'flor-do-vale', 'V1-D-499217'),
  (NULL::uuid, 'Jardim Bica da Gloria', 'jardim-bica-da-gloria', 'V1-D-1559715'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-493149'),
  (NULL::uuid, 'Jardim dos Eucaliptos', 'jardim-dos-eucaliptos', 'V1-D-495359'),
  (NULL::uuid, 'Loteamento Res Campos do Conde II', 'loteamento-res-campos-do-conde-ii', 'V1-D-1558306'),
  (NULL::uuid, 'Loteamento Residencial Porto Seguro', 'loteamento-residencial-porto-seguro', 'V1-D-1558267'),
  (NULL::uuid, 'Pérola do Vale', 'perola-do-vale', 'V1-D-1558312'),
  (NULL::uuid, 'Residencial Barão de Tremembé', 'residencial-barao-de-tremembe', 'V1-D-1558310'),
  (NULL::uuid, 'Residencial Florada da Serra', 'residencial-florada-da-serra', 'V1-D-495360'),
  (NULL::uuid, 'Residencial Jatobá', 'residencial-jatoba', 'V1-D-495275'),
  (NULL::uuid, 'Vale das Flores', 'vale-das-flores', 'V1-D-499128'),
  (NULL::uuid, 'Village da Serra', 'village-da-serra', 'V1-D-1559713')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Três Fronteiras/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Três Fronteiras', 'SP', 'tres-fronteiras', 'V1-C-109743', 3554904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535781')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tuiuti/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tuiuti', 'SP', 'tuiuti', 'V1-C-109746', 3554953, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537726'),
  (NULL::uuid, 'Passa Três', 'passa-tres', 'V1-D-556796')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3554953
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tupã/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tupã', 'SP', 'tupa', 'V1-C-109748', 3555000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528541'),
  (NULL::uuid, 'Chácara Velini', 'chacara-velini', 'V1-D-528542'),
  (NULL::uuid, 'Conjunto Habitacional Antônio Pereira Gaspar', 'conjunto-habitacional-antonio-pereira-gaspar', 'V1-D-528543'),
  (NULL::uuid, 'Conjunto Habitacional Cinqüentenário', 'conjunto-habitacional-cinquentenario', 'V1-D-528544'),
  (NULL::uuid, 'Conjunto Habitacional Cônego Eduardo Rebouças de Carvalho', 'conjunto-habitacional-conego-eduardo-reboucas-de-carvalho', 'V1-D-528545'),
  (NULL::uuid, 'Conjunto Habitacional Deputado Jamil Dualibi', 'conjunto-habitacional-deputado-jamil-dualibi', 'V1-D-555989'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Walter Pimentel', 'conjunto-habitacional-doutor-walter-pimentel', 'V1-D-528546'),
  (NULL::uuid, 'Conjunto Habitacional José Maria Gonçalves Gameiro', 'conjunto-habitacional-jose-maria-goncalves-gameiro', 'V1-D-528547'),
  (NULL::uuid, 'Conjunto Habitacional Pioneiro José Feliciano', 'conjunto-habitacional-pioneiro-jose-feliciano', 'V1-D-533289'),
  (NULL::uuid, 'Conjunto Habitacional Severino Fortunato da Silva', 'conjunto-habitacional-severino-fortunato-da-silva', 'V1-D-528548'),
  (NULL::uuid, 'Conjunto Habitacional Vereador Antônio Caran', 'conjunto-habitacional-vereador-antonio-caran', 'V1-D-534039'),
  (NULL::uuid, 'Conjunto Habitacional Vereador Joaquim Ribeiro Porto', 'conjunto-habitacional-vereador-joaquim-ribeiro-porto', 'V1-D-528550'),
  (NULL::uuid, 'Delta Ville Tênis Club', 'delta-ville-tenis-club', 'V1-D-533086'),
  (NULL::uuid, 'Distrito Industrial Eizi Hirano', 'distrito-industrial-eizi-hirano', 'V1-D-533275'),
  (NULL::uuid, 'Fredyville', 'fredyville', 'V1-D-528551'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-528552'),
  (NULL::uuid, 'Jardim Apoema', 'jardim-apoema', 'V1-D-528553'),
  (NULL::uuid, 'Jardim Aritana', 'jardim-aritana', 'V1-D-528554'),
  (NULL::uuid, 'Jardim Cerejeiras', 'jardim-cerejeiras', 'V1-D-528556'),
  (NULL::uuid, 'Jardim Cybelle', 'jardim-cybelle', 'V1-D-528557'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-528558'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-528559'),
  (NULL::uuid, 'Jardim Ideal', 'jardim-ideal', 'V1-D-528560'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-528561'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-528562'),
  (NULL::uuid, 'Jardim Jaçanã', 'jardim-jacana', 'V1-D-528564'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-528565'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-549454'),
  (NULL::uuid, 'Jardim Nossa Senhora de Fátima', 'jardim-nossa-senhora-de-fatima', 'V1-D-528566'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528567'),
  (NULL::uuid, 'Jardim Residencial Aoki', 'jardim-residencial-aoki', 'V1-D-540300'),
  (NULL::uuid, 'Jardim Rubiácea', 'jardim-rubiacea', 'V1-D-528568'),
  (NULL::uuid, 'Jardim Santa Adélia', 'jardim-santa-adelia', 'V1-D-528569'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-528570'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-528571'),
  (NULL::uuid, 'Jardim Unesp', 'jardim-unesp', 'V1-D-528563'),
  (NULL::uuid, 'Nova Tupã', 'nova-tupa', 'V1-D-549452'),
  (NULL::uuid, 'Núcleo Habitacional Augusto Rosin', 'nucleo-habitacional-augusto-rosin', 'V1-D-528574'),
  (NULL::uuid, 'Parnaso', 'parnaso', 'V1-D-550458'),
  (NULL::uuid, 'Parque Aliança', 'parque-alianca', 'V1-D-528575'),
  (NULL::uuid, 'Parque Bela Vista', 'parque-bela-vista', 'V1-D-528576'),
  (NULL::uuid, 'Parque Carajás I', 'parque-carajas-i', 'V1-D-550299'),
  (NULL::uuid, 'Parque Carajás II', 'parque-carajas-ii', 'V1-D-549451'),
  (NULL::uuid, 'Parque Dom Bosco', 'parque-dom-bosco', 'V1-D-528578'),
  (NULL::uuid, 'Parque Guaianazes', 'parque-guaianazes', 'V1-D-528579'),
  (NULL::uuid, 'Parque Ibirapuera', 'parque-ibirapuera', 'V1-D-528580'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-528581'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-528582'),
  (NULL::uuid, 'Parque Ipanema', 'parque-ipanema', 'V1-D-528583'),
  (NULL::uuid, 'Parque Ipiranga', 'parque-ipiranga', 'V1-D-528584'),
  (NULL::uuid, 'Parque Irajá', 'parque-iraja', 'V1-D-528585'),
  (NULL::uuid, 'Parque Maria Cristina', 'parque-maria-cristina', 'V1-D-528586'),
  (NULL::uuid, 'Parque Presidente Kenedy', 'parque-presidente-kenedy', 'V1-D-528587'),
  (NULL::uuid, 'Parque Residencial Casari', 'parque-residencial-casari', 'V1-D-533085'),
  (NULL::uuid, 'Parque São Pedro', 'parque-sao-pedro', 'V1-D-528589'),
  (NULL::uuid, 'Parque Tabajaras', 'parque-tabajaras', 'V1-D-528590'),
  (NULL::uuid, 'Parque Universitário', 'parque-universitario', 'V1-D-528591'),
  (NULL::uuid, 'Parque Universitário III', 'parque-universitario-iii', 'V1-D-549453'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-528577'),
  (NULL::uuid, 'Universo', 'universo', 'V1-D-550457'),
  (NULL::uuid, 'Varpa', 'varpa', 'V1-D-550456'),
  (NULL::uuid, 'Vila Abarca', 'vila-abarca', 'V1-D-528592'),
  (NULL::uuid, 'Vila Alvorada', 'vila-alvorada', 'V1-D-528594'),
  (NULL::uuid, 'Vila Aviação', 'vila-aviacao', 'V1-D-528598'),
  (NULL::uuid, 'Vila Barcelona', 'vila-barcelona', 'V1-D-528600'),
  (NULL::uuid, 'Vila Brasília', 'vila-brasilia', 'V1-D-528602'),
  (NULL::uuid, 'Vila Espanha', 'vila-espanha', 'V1-D-528605'),
  (NULL::uuid, 'Vila Europa', 'vila-europa', 'V1-D-528606'),
  (NULL::uuid, 'Vila Faut', 'vila-faut', 'V1-D-528607'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-528608'),
  (NULL::uuid, 'Vila Frias', 'vila-frias', 'V1-D-528609'),
  (NULL::uuid, 'Vila Giovanetti', 'vila-giovanetti', 'V1-D-528610'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-528611'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-533084'),
  (NULL::uuid, 'Vila Inglesa', 'vila-inglesa', 'V1-D-528612'),
  (NULL::uuid, 'Vila Lahoz', 'vila-lahoz', 'V1-D-528614'),
  (NULL::uuid, 'Vila Liberdade', 'vila-liberdade', 'V1-D-528615'),
  (NULL::uuid, 'Vila Marajoara', 'vila-marajoara', 'V1-D-528616'),
  (NULL::uuid, 'Vila Munhoz', 'vila-munhoz', 'V1-D-528618'),
  (NULL::uuid, 'Vila Naibra', 'vila-naibra', 'V1-D-528619'),
  (NULL::uuid, 'Vila Nova I', 'vila-nova-i', 'V1-D-528620'),
  (NULL::uuid, 'Vila Nova II', 'vila-nova-ii', 'V1-D-528621'),
  (NULL::uuid, 'Vila Paraíso', 'vila-paraiso', 'V1-D-528622'),
  (NULL::uuid, 'Vila Romana', 'vila-romana', 'V1-D-528624'),
  (NULL::uuid, 'Vila Santa Amália', 'vila-santa-amalia', 'V1-D-528625'),
  (NULL::uuid, 'Vila Santa Clara', 'vila-santa-clara', 'V1-D-528627'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-528628'),
  (NULL::uuid, 'Vila Santa Inez', 'vila-santa-inez', 'V1-D-528629'),
  (NULL::uuid, 'Vila Santa Rita de Cássia', 'vila-santa-rita-de-cassia', 'V1-D-528630'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-528631'),
  (NULL::uuid, 'Vila Sevilha', 'vila-sevilha', 'V1-D-528635'),
  (NULL::uuid, 'Vila Siduro', 'vila-siduro', 'V1-D-528636'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-528632'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-528633'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-528634'),
  (NULL::uuid, 'Vila Teixeira', 'vila-teixeira', 'V1-D-528637'),
  (NULL::uuid, 'Vila Tupã Mirim I', 'vila-tupa-mirim-i', 'V1-D-528638'),
  (NULL::uuid, 'Vila Vargas', 'vila-vargas', 'V1-D-528640'),
  (NULL::uuid, 'Vila Viaduto', 'vila-viaduto', 'V1-D-528641'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-528642'),
  (NULL::uuid, 'Vila das Indústrias', 'vila-das-industrias', 'V1-D-528603')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Tupi Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Tupi Paulista', 'SP', 'tupi-paulista', 'V1-C-109750', 3555109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535686'),
  (NULL::uuid, 'Jardim Aparecida', 'jardim-aparecida', 'V1-D-492982')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Turiúba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Turiúba', 'SP', 'turiuba', 'V1-C-109752', 3555208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535738')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Turmalina/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Turmalina', 'SP', 'turmalina', 'V1-C-109753', 3555307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535780')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ubarana/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ubarana', 'SP', 'ubarana', 'V1-C-109755', 3555356, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537883')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555356
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ubatuba/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ubatuba', 'SP', 'ubatuba', 'V1-C-109756', 3555406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Acaraú', 'acarau', 'V1-D-556976'),
  (NULL::uuid, 'Almada', 'almada', 'V1-D-490717'),
  (NULL::uuid, 'Balneário Santa Cruz', 'balneario-santa-cruz', 'V1-D-1559809'),
  (NULL::uuid, 'Barra Seca', 'barra-seca', 'V1-D-556977'),
  (NULL::uuid, 'Barra da Lagoa', 'barra-da-lagoa', 'V1-D-1557481'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-556974'),
  (NULL::uuid, 'Casanga', 'casanga', 'V1-D-556115'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-551758'),
  (NULL::uuid, 'Corcovado', 'corcovado', 'V1-D-1559811'),
  (NULL::uuid, 'Enseada', 'enseada', 'V1-D-495358'),
  (NULL::uuid, 'Estufa', 'estufa', 'V1-D-1557688'),
  (NULL::uuid, 'Estufa I', 'estufa-i', 'V1-D-495357'),
  (NULL::uuid, 'Estufa II', 'estufa-ii', 'V1-D-495356'),
  (NULL::uuid, 'Figueira (Pé da Serra)', 'figueira-pe-da-serra', 'V1-D-1559813'),
  (NULL::uuid, 'Folha Seca', 'folha-seca', 'V1-D-556863'),
  (NULL::uuid, 'Félix', 'felix', 'V1-D-491436'),
  (NULL::uuid, 'Horto (Morro das Moças)', 'horto-morro-das-mocas', 'V1-D-1559944'),
  (NULL::uuid, 'Horto Florestal', 'horto-florestal', 'V1-D-495355'),
  (NULL::uuid, 'Ipiranguinha', 'ipiranguinha', 'V1-D-491177'),
  (NULL::uuid, 'Itaguá', 'itagua', 'V1-D-499370'),
  (NULL::uuid, 'Jardim Carolina', 'jardim-carolina', 'V1-D-1559815'),
  (NULL::uuid, 'Jardim Cidade Carolina', 'jardim-cidade-carolina', 'V1-D-491437'),
  (NULL::uuid, 'Jardim Marisol', 'jardim-marisol', 'V1-D-1559946'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-1559687'),
  (NULL::uuid, 'Jardim Santa Luzia', 'jardim-santa-luzia', 'V1-D-492932'),
  (NULL::uuid, 'Lagoinha', 'lagoinha', 'V1-D-495354'),
  (NULL::uuid, 'Marafunda', 'marafunda', 'V1-D-556872'),
  (NULL::uuid, 'Mato Dentro', 'mato-dentro', 'V1-D-556077'),
  (NULL::uuid, 'Monte Valério', 'monte-valerio', 'V1-D-495314'),
  (NULL::uuid, 'Parque dos Ministérios', 'parque-dos-ministerios', 'V1-D-556169'),
  (NULL::uuid, 'Pedra Verde (Domingas Dias)', 'pedra-verde-domingas-dias', 'V1-D-1559953'),
  (NULL::uuid, 'Pedreira', 'pedreira', 'V1-D-556978'),
  (NULL::uuid, 'Perequê Açu', 'pereque-acu', 'V1-D-495353'),
  (NULL::uuid, 'Perequê-Mirim', 'pereque-mirim', 'V1-D-492694'),
  (NULL::uuid, 'Picinguaba', 'picinguaba', 'V1-D-1559954'),
  (NULL::uuid, 'Ponta Aguda', 'ponta-aguda', 'V1-D-494924'),
  (NULL::uuid, 'Ponta Grossa', 'ponta-grossa', 'V1-D-1557853'),
  (NULL::uuid, 'Portal Praia Dura', 'portal-praia-dura', 'V1-D-1559956'),
  (NULL::uuid, 'Praia Domingas Dias', 'praia-domingas-dias', 'V1-D-494932'),
  (NULL::uuid, 'Praia Dura', 'praia-dura', 'V1-D-494934'),
  (NULL::uuid, 'Praia Grande', 'praia-grande', 'V1-D-499613'),
  (NULL::uuid, 'Praia Vermelha do Sul', 'praia-vermelha-do-sul', 'V1-D-494930'),
  (NULL::uuid, 'Praia da Fazenda', 'praia-da-fazenda', 'V1-D-1560825'),
  (NULL::uuid, 'Praia da Fortaleza', 'praia-da-fortaleza', 'V1-D-494929'),
  (NULL::uuid, 'Praia da Maranduba', 'praia-da-maranduba', 'V1-D-495077'),
  (NULL::uuid, 'Praia da Sununga', 'praia-da-sununga', 'V1-D-491964'),
  (NULL::uuid, 'Praia das Galhetas', 'praia-das-galhetas', 'V1-D-494925'),
  (NULL::uuid, 'Praia das Toninhas', 'praia-das-toninhas', 'V1-D-499361'),
  (NULL::uuid, 'Praia de Itamambuca', 'praia-de-itamambuca', 'V1-D-492324'),
  (NULL::uuid, 'Praia do Bonete', 'praia-do-bonete', 'V1-D-1559942'),
  (NULL::uuid, 'Praia do Estaleiro', 'praia-do-estaleiro', 'V1-D-556983'),
  (NULL::uuid, 'Praia do Lázaro', 'praia-do-lazaro', 'V1-D-494931'),
  (NULL::uuid, 'Praia do Pulso', 'praia-do-pulso', 'V1-D-494928'),
  (NULL::uuid, 'Praia do Puruba', 'praia-do-puruba', 'V1-D-1560823'),
  (NULL::uuid, 'Praia do Sapê', 'praia-do-sape', 'V1-D-494933'),
  (NULL::uuid, 'Prumirim', 'prumirim', 'V1-D-492259'),
  (NULL::uuid, 'Residencial Park Hills', 'residencial-park-hills', 'V1-D-556975'),
  (NULL::uuid, 'Ressaca', 'ressaca', 'V1-D-495352'),
  (NULL::uuid, 'Rio Escuro', 'rio-escuro', 'V1-D-556972'),
  (NULL::uuid, 'Rio da Prata', 'rio-da-prata', 'V1-D-556862'),
  (NULL::uuid, 'Saco da Ribeira', 'saco-da-ribeira', 'V1-D-494926'),
  (NULL::uuid, 'Santa Rita', 'santa-rita', 'V1-D-492258'),
  (NULL::uuid, 'Sertão da Quina', 'sertao-da-quina', 'V1-D-1560827'),
  (NULL::uuid, 'Sertão do Arariba', 'sertao-do-arariba', 'V1-D-1560833'),
  (NULL::uuid, 'Sertão do Ingá', 'sertao-do-inga', 'V1-D-1560829'),
  (NULL::uuid, 'Sertão do Meio', 'sertao-do-meio', 'V1-D-1560831'),
  (NULL::uuid, 'Sesmaria', 'sesmaria', 'V1-D-556973'),
  (NULL::uuid, 'Silop', 'silop', 'V1-D-530730'),
  (NULL::uuid, 'Sumaré', 'sumare', 'V1-D-556979'),
  (NULL::uuid, 'Tabatinga', 'tabatinga', 'V1-D-494927'),
  (NULL::uuid, 'Taquaral', 'taquaral', 'V1-D-556116'),
  (NULL::uuid, 'Tenório', 'tenorio', 'V1-D-495351'),
  (NULL::uuid, 'Toninhas', 'toninhas', 'V1-D-1559948'),
  (NULL::uuid, 'Ubatumirim', 'ubatumirim', 'V1-D-556808'),
  (NULL::uuid, 'Umuarama', 'umuarama', 'V1-D-1559950'),
  (NULL::uuid, 'Vermelha do Centro', 'vermelha-do-centro', 'V1-D-495350'),
  (NULL::uuid, 'Vila Picinguaba', 'vila-picinguaba', 'V1-D-491967')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ubirajara/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ubirajara', 'SP', 'ubirajara', 'V1-C-109757', 3555505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535782'),
  (NULL::uuid, 'Vila Maria', 'vila-maria', 'V1-D-544296')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Uchoa/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Uchoa', 'SP', 'uchoa', 'V1-C-109758', 3555604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535783')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- União Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'União Paulista', 'SP', 'uniao-paulista', 'V1-C-109759', 3555703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535739')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Urânia/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Urânia', 'SP', 'urania', 'V1-C-109761', 3555802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535784')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Uru/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Uru', 'SP', 'uru', 'V1-C-109762', 3555901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535791')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3555901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Urupês/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Urupês', 'SP', 'urupes', 'V1-C-109763', 3556008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537673')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Valentim Gentil/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Valentim Gentil', 'SP', 'valentim-gentil', 'V1-C-109767', 3556107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535786')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Valinhos/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Valinhos', 'SP', 'valinhos', 'V1-C-109768', 3556206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Apaga Fogo', 'apaga-fogo', 'V1-D-530406'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-528643'),
  (NULL::uuid, 'Bella Guarda Del Bosco', 'bella-guarda-del-bosco', 'V1-D-1558400'),
  (NULL::uuid, 'Bosque dos Eucaliptos', 'bosque-dos-eucaliptos', 'V1-D-550636'),
  (NULL::uuid, 'Capivari', 'capivari', 'V1-D-553679'),
  (NULL::uuid, 'Capuava', 'capuava', 'V1-D-528644'),
  (NULL::uuid, 'Castelo', 'castelo', 'V1-D-528645'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528646'),
  (NULL::uuid, 'Centro Empresarial Vertice', 'centro-empresarial-vertice', 'V1-D-494843'),
  (NULL::uuid, 'Chácara Flora', 'chacara-flora', 'V1-D-528648'),
  (NULL::uuid, 'Chácara Nova Era', 'chacara-nova-era', 'V1-D-528649'),
  (NULL::uuid, 'Chácara Previtale', 'chacara-previtale', 'V1-D-528650'),
  (NULL::uuid, 'Chácara das Nações', 'chacara-das-nacoes', 'V1-D-528647'),
  (NULL::uuid, 'Chácara das Rosas', 'chacara-das-rosas', 'V1-D-493098'),
  (NULL::uuid, 'Chácaras Alpina', 'chacaras-alpina', 'V1-D-528651'),
  (NULL::uuid, 'Chácaras Silvania', 'chacaras-silvania', 'V1-D-528653'),
  (NULL::uuid, 'Chácaras São Bento', 'chacaras-sao-bento', 'V1-D-528652'),
  (NULL::uuid, 'Colina dos Pinheiros', 'colina-dos-pinheiros', 'V1-D-528654'),
  (NULL::uuid, 'Colinas dos Álamos', 'colinas-dos-alamos', 'V1-D-528655'),
  (NULL::uuid, 'Condominio Le Village', 'condominio-le-village', 'V1-D-493833'),
  (NULL::uuid, 'Condominio Portal do Jequitiba', 'condominio-portal-do-jequitiba', 'V1-D-494772'),
  (NULL::uuid, 'Condomínio Aldeia da Mata', 'condominio-aldeia-da-mata', 'V1-D-493609'),
  (NULL::uuid, 'Condomínio Bosque dos Cambarás', 'condominio-bosque-dos-cambaras', 'V1-D-495042'),
  (NULL::uuid, 'Condomínio Canterville Residence', 'condominio-canterville-residence', 'V1-D-1557859'),
  (NULL::uuid, 'Condomínio Clube de Campos Valinhos', 'condominio-clube-de-campos-valinhos', 'V1-D-493694'),
  (NULL::uuid, 'Condomínio Colina dos Coqueiros', 'condominio-colina-dos-coqueiros', 'V1-D-1557856'),
  (NULL::uuid, 'Condomínio Fiorella', 'condominio-fiorella', 'V1-D-493639'),
  (NULL::uuid, 'Condomínio Flor da Serra', 'condominio-flor-da-serra', 'V1-D-493638'),
  (NULL::uuid, 'Condomínio Green Boulevard', 'condominio-green-boulevard', 'V1-D-493096'),
  (NULL::uuid, 'Condomínio Moinho de Vento', 'condominio-moinho-de-vento', 'V1-D-493637'),
  (NULL::uuid, 'Condomínio Parque dos Pássaros', 'condominio-parque-dos-passaros', 'V1-D-493635'),
  (NULL::uuid, 'Condomínio Querência', 'condominio-querencia', 'V1-D-493095'),
  (NULL::uuid, 'Condomínio Residencial Itamambuca', 'condominio-residencial-itamambuca', 'V1-D-1560180'),
  (NULL::uuid, 'Condomínio Residencial Mirante do Lenheiro', 'condominio-residencial-mirante-do-lenheiro', 'V1-D-531010'),
  (NULL::uuid, 'Condomínio Residencial Morada das Nascentes', 'condominio-residencial-morada-das-nascentes', 'V1-D-493636'),
  (NULL::uuid, 'Condomínio Residencial Reserva das Palmeiras', 'condominio-residencial-reserva-das-palmeiras', 'V1-D-492554'),
  (NULL::uuid, 'Condomínio Residencial São Joaquim', 'condominio-residencial-sao-joaquim', 'V1-D-1558401'),
  (NULL::uuid, 'Condomínio Residencial Terras do Caribe', 'condominio-residencial-terras-do-caribe', 'V1-D-537406'),
  (NULL::uuid, 'Condomínio Residencial Terras do Oriente', 'condominio-residencial-terras-do-oriente', 'V1-D-537407'),
  (NULL::uuid, 'Condomínio Residencial Village Monet', 'condominio-residencial-village-monet', 'V1-D-492552'),
  (NULL::uuid, 'Condomínio Residencial Villagio Di Fiori', 'condominio-residencial-villagio-di-fiori', 'V1-D-493634'),
  (NULL::uuid, 'Condomínio Residencial Vivenda das Quaresmeiras', 'condominio-residencial-vivenda-das-quaresmeiras', 'V1-D-1557860'),
  (NULL::uuid, 'Condomínio Resindencial Camburi', 'condominio-resindencial-camburi', 'V1-D-493642'),
  (NULL::uuid, 'Condomínio San Marino', 'condominio-san-marino', 'V1-D-494980'),
  (NULL::uuid, 'Condomínio Santa Tereza', 'condominio-santa-tereza', 'V1-D-493633'),
  (NULL::uuid, 'Condomínio São Domingos', 'condominio-sao-domingos', 'V1-D-1558397'),
  (NULL::uuid, 'Condomínio São Lourenço', 'condominio-sao-lourenco', 'V1-D-493632'),
  (NULL::uuid, 'Condomínio Tabatinga', 'condominio-tabatinga', 'V1-D-493641'),
  (NULL::uuid, 'Condomínio Vila Fontana', 'condominio-vila-fontana', 'V1-D-493386'),
  (NULL::uuid, 'Condomínio Vila Lombarda', 'condominio-vila-lombarda', 'V1-D-493032'),
  (NULL::uuid, 'Condomínio Vila Real', 'condominio-vila-real', 'V1-D-493631'),
  (NULL::uuid, 'Condomínio Vila Romana', 'condominio-vila-romana', 'V1-D-1557857'),
  (NULL::uuid, 'Condomínio Vila Ventura', 'condominio-vila-ventura', 'V1-D-495043'),
  (NULL::uuid, 'Condomínio Village Santa Clara', 'condominio-village-santa-clara', 'V1-D-493629'),
  (NULL::uuid, 'Condomínio Villaggio Fiorentino', 'condominio-villaggio-fiorentino', 'V1-D-493628'),
  (NULL::uuid, 'Condomínio Villagio Di Napoli', 'condominio-villagio-di-napoli', 'V1-D-493630'),
  (NULL::uuid, 'Condomínio Água da Serra', 'condominio-agua-da-serra', 'V1-D-493640'),
  (NULL::uuid, 'Contendas', 'contendas', 'V1-D-543528'),
  (NULL::uuid, 'Country Club', 'country-club', 'V1-D-494866'),
  (NULL::uuid, 'Country Ville', 'country-ville', 'V1-D-495499'),
  (NULL::uuid, 'Dois Córregos', 'dois-corregos', 'V1-D-528656'),
  (NULL::uuid, 'Estância Recreativa San Fernando', 'estancia-recreativa-san-fernando', 'V1-D-528657'),
  (NULL::uuid, 'Fazenda Hotel São Bento do Recreio', 'fazenda-hotel-sao-bento-do-recreio', 'V1-D-528658'),
  (NULL::uuid, 'Fazenda Santana', 'fazenda-santana', 'V1-D-530411'),
  (NULL::uuid, 'Fonte Mécia', 'fonte-mecia', 'V1-D-493097'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-528659'),
  (NULL::uuid, 'Jardim Alto da Colina', 'jardim-alto-da-colina', 'V1-D-528660'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-530408'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-528661'),
  (NULL::uuid, 'Jardim América II', 'jardim-america-ii', 'V1-D-528662'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-528663'),
  (NULL::uuid, 'Jardim Bom Retiro', 'jardim-bom-retiro', 'V1-D-528664'),
  (NULL::uuid, 'Jardim Celani', 'jardim-celani', 'V1-D-528665'),
  (NULL::uuid, 'Jardim Centenário', 'jardim-centenario', 'V1-D-528666'),
  (NULL::uuid, 'Jardim Eliza', 'jardim-eliza', 'V1-D-528672'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-528673'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-528674'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-528675'),
  (NULL::uuid, 'Jardim Jurema', 'jardim-jurema', 'V1-D-528676'),
  (NULL::uuid, 'Jardim Lorena', 'jardim-lorena', 'V1-D-528677'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-528678'),
  (NULL::uuid, 'Jardim Maria Ilydia', 'jardim-maria-ilydia', 'V1-D-543530'),
  (NULL::uuid, 'Jardim Maria Rosa', 'jardim-maria-rosa', 'V1-D-528679'),
  (NULL::uuid, 'Jardim Monte Verde', 'jardim-monte-verde', 'V1-D-528680'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-530404'),
  (NULL::uuid, 'Jardim Nova Palmares', 'jardim-nova-palmares', 'V1-D-530405'),
  (NULL::uuid, 'Jardim Nova Palmares II', 'jardim-nova-palmares-ii', 'V1-D-552389'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-528682'),
  (NULL::uuid, 'Jardim Novo Milênio', 'jardim-novo-milenio', 'V1-D-1560280'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-528683'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-530601'),
  (NULL::uuid, 'Jardim Paiquerê', 'jardim-paiquere', 'V1-D-528684'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-528685'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-492553'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528686'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-528687'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-528688'),
  (NULL::uuid, 'Jardim Portugal', 'jardim-portugal', 'V1-D-528689'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-528690'),
  (NULL::uuid, 'Jardim Recanto', 'jardim-recanto', 'V1-D-528691'),
  (NULL::uuid, 'Jardim Recanto dos Pássaros II', 'jardim-recanto-dos-passaros-ii', 'V1-D-530412'),
  (NULL::uuid, 'Jardim Residencial Morumbi', 'jardim-residencial-morumbi', 'V1-D-1560220'),
  (NULL::uuid, 'Jardim Ribeiro', 'jardim-ribeiro', 'V1-D-528692'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-530410'),
  (NULL::uuid, 'Jardim Samaritano', 'jardim-samaritano', 'V1-D-1560419'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-549732'),
  (NULL::uuid, 'Jardim Santa Elisa', 'jardim-santa-elisa', 'V1-D-493002'),
  (NULL::uuid, 'Jardim Santa Emília', 'jardim-santa-emilia', 'V1-D-493608'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-550215'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-528693'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-528694'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-528695'),
  (NULL::uuid, 'Jardim Soleil', 'jardim-soleil', 'V1-D-528702'),
  (NULL::uuid, 'Jardim São Bento do Recreio', 'jardim-sao-bento-do-recreio', 'V1-D-1558324'),
  (NULL::uuid, 'Jardim São Felipe', 'jardim-sao-felipe', 'V1-D-528696'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-528697'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-528698'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-528699'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-530407'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-528700'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-528701'),
  (NULL::uuid, 'Jardim Universo', 'jardim-universo', 'V1-D-530409'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-528703'),
  (NULL::uuid, 'Jardim Valença', 'jardim-valenca', 'V1-D-528704'),
  (NULL::uuid, 'Jardim Vila Rosa', 'jardim-vila-rosa', 'V1-D-528705'),
  (NULL::uuid, 'Jardim das Figueiras', 'jardim-das-figueiras', 'V1-D-528667'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-528668'),
  (NULL::uuid, 'Jardim das Vitórias Régias', 'jardim-das-vitorias-regias', 'V1-D-528669'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-528670'),
  (NULL::uuid, 'Jardim dos Manacás', 'jardim-dos-manacas', 'V1-D-528671'),
  (NULL::uuid, 'Joapiranga', 'joapiranga', 'V1-D-528706'),
  (NULL::uuid, 'Joaquim Egídio', 'joaquim-egidio', 'V1-D-494978'),
  (NULL::uuid, 'Le Village', 'le-village', 'V1-D-1560157'),
  (NULL::uuid, 'Lenheiro', 'lenheiro', 'V1-D-528707'),
  (NULL::uuid, 'Lopes', 'lopes', 'V1-D-543529'),
  (NULL::uuid, 'Loteamento Ana Carolina II', 'loteamento-ana-carolina-ii', 'V1-D-553625'),
  (NULL::uuid, 'Loteamento Nova Espírito Santo', 'loteamento-nova-espirito-santo', 'V1-D-530402'),
  (NULL::uuid, 'Loteamento Paiquerê', 'loteamento-paiquere', 'V1-D-530399'),
  (NULL::uuid, 'Loteamento Pedra Verde', 'loteamento-pedra-verde', 'V1-D-530400'),
  (NULL::uuid, 'Loteamento Porto Seguro Village', 'loteamento-porto-seguro-village', 'V1-D-543526'),
  (NULL::uuid, 'Loteamento Reserva das Palmeiras', 'loteamento-reserva-das-palmeiras', 'V1-D-1560313'),
  (NULL::uuid, 'Loteamento Residencial Ana Carolina', 'loteamento-residencial-ana-carolina', 'V1-D-530397'),
  (NULL::uuid, 'Loteamento Residencial Fazenda São José', 'loteamento-residencial-fazenda-sao-jose', 'V1-D-530600'),
  (NULL::uuid, 'Loteamento Residencial Fonte Nova', 'loteamento-residencial-fonte-nova', 'V1-D-530599'),
  (NULL::uuid, 'Loteamento Residencial Madre Maria Vilac', 'loteamento-residencial-madre-maria-vilac', 'V1-D-495609'),
  (NULL::uuid, 'Loteamento Residencial Nova Itália', 'loteamento-residencial-nova-italia', 'V1-D-530398'),
  (NULL::uuid, 'Loteamento Residencial Santa Gertrudes', 'loteamento-residencial-santa-gertrudes', 'V1-D-530401'),
  (NULL::uuid, 'Loteamento Residencial e Comercial Cedros do Líbano', 'loteamento-residencial-e-comercial-cedros-do-libano', 'V1-D-1560420'),
  (NULL::uuid, 'Loteamento Residencial Água Nova', 'loteamento-residencial-agua-nova', 'V1-D-543525'),
  (NULL::uuid, 'Loteamento Shangrilá', 'loteamento-shangrila', 'V1-D-543527'),
  (NULL::uuid, 'Macuco', 'macuco', 'V1-D-528708'),
  (NULL::uuid, 'Mais Campos Salles', 'mais-campos-salles', 'V1-D-1557858'),
  (NULL::uuid, 'Morro das Pedras', 'morro-das-pedras', 'V1-D-537955'),
  (NULL::uuid, 'Nações', 'nacoes', 'V1-D-553290'),
  (NULL::uuid, 'Ortizes', 'ortizes', 'V1-D-528710'),
  (NULL::uuid, 'Oruam', 'oruam', 'V1-D-490652'),
  (NULL::uuid, 'Parque Cecap', 'parque-cecap', 'V1-D-528711'),
  (NULL::uuid, 'Parque Florence', 'parque-florence', 'V1-D-528713'),
  (NULL::uuid, 'Parque Lausanne', 'parque-lausanne', 'V1-D-528714'),
  (NULL::uuid, 'Parque Nova Suíça', 'parque-nova-suica', 'V1-D-528681'),
  (NULL::uuid, 'Parque Residencial Colina do Sol', 'parque-residencial-colina-do-sol', 'V1-D-528715'),
  (NULL::uuid, 'Parque Residencial Maison Blanche', 'parque-residencial-maison-blanche', 'V1-D-528716'),
  (NULL::uuid, 'Parque Residencial Planalto Paulista', 'parque-residencial-planalto-paulista', 'V1-D-528717'),
  (NULL::uuid, 'Parque Santana', 'parque-santana', 'V1-D-528718'),
  (NULL::uuid, 'Parque Terranova', 'parque-terranova', 'V1-D-528719'),
  (NULL::uuid, 'Parque Valinhos', 'parque-valinhos', 'V1-D-528720'),
  (NULL::uuid, 'Parque das Colinas', 'parque-das-colinas', 'V1-D-528712'),
  (NULL::uuid, 'Parque dos Cocais', 'parque-dos-cocais', 'V1-D-552399'),
  (NULL::uuid, 'Pinheiro', 'pinheiro', 'V1-D-528721'),
  (NULL::uuid, 'Ponte Alta', 'ponte-alta', 'V1-D-528722'),
  (NULL::uuid, 'Reforma Agrária', 'reforma-agraria', 'V1-D-553678'),
  (NULL::uuid, 'Reserva Colonial', 'reserva-colonial', 'V1-D-494892'),
  (NULL::uuid, 'Residencial Jardim Paraná', 'residencial-jardim-parana', 'V1-D-543532'),
  (NULL::uuid, 'Residencial Mont'' Alcino', 'residencial-mont-alcino', 'V1-D-1560107'),
  (NULL::uuid, 'Residencial Nova Era', 'residencial-nova-era', 'V1-D-548944'),
  (NULL::uuid, 'Residencial Santa Maria', 'residencial-santa-maria', 'V1-D-530403'),
  (NULL::uuid, 'Residencial São Domingos', 'residencial-sao-domingos', 'V1-D-1560245'),
  (NULL::uuid, 'Residencial São Luiz', 'residencial-sao-luiz', 'V1-D-528723'),
  (NULL::uuid, 'Residencial Vila Lombarda', 'residencial-vila-lombarda', 'V1-D-1560156'),
  (NULL::uuid, 'Residencial Vila do Sol', 'residencial-vila-do-sol', 'V1-D-1560126'),
  (NULL::uuid, 'Residencial Villaggio Fiorentino', 'residencial-villaggio-fiorentino', 'V1-D-1560201'),
  (NULL::uuid, 'Residencial Vivenda das Pitangueiras', 'residencial-vivenda-das-pitangueiras', 'V1-D-1557855'),
  (NULL::uuid, 'Residencial Zurich Dorf', 'residencial-zurich-dorf', 'V1-D-495044'),
  (NULL::uuid, 'Roncáglia', 'roncaglia', 'V1-D-537951'),
  (NULL::uuid, 'Samambaia', 'samambaia', 'V1-D-528724'),
  (NULL::uuid, 'Santa Claudina', 'santa-claudina', 'V1-D-494858'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-528725'),
  (NULL::uuid, 'Santa Escolástica', 'santa-escolastica', 'V1-D-490890'),
  (NULL::uuid, 'Santa Marina', 'santa-marina', 'V1-D-528726'),
  (NULL::uuid, 'Santana dos Cuiabanos', 'santana-dos-cuiabanos', 'V1-D-1560224'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-1560200'),
  (NULL::uuid, 'Sítio Recreio dos Cafezais', 'sitio-recreio-dos-cafezais', 'V1-D-528727'),
  (NULL::uuid, 'Sítios Frutal', 'sitios-frutal', 'V1-D-1560039'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-528729'),
  (NULL::uuid, 'Vale do Itamaracá', 'vale-do-itamaraca', 'V1-D-528728'),
  (NULL::uuid, 'Veneza', 'veneza', 'V1-D-494979'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-493795'),
  (NULL::uuid, 'Vila Angeli', 'vila-angeli', 'V1-D-528730'),
  (NULL::uuid, 'Vila Anhangüera', 'vila-anhanguera', 'V1-D-528731'),
  (NULL::uuid, 'Vila Bissoto', 'vila-bissoto', 'V1-D-528732'),
  (NULL::uuid, 'Vila Boa Esperança', 'vila-boa-esperanca', 'V1-D-528733'),
  (NULL::uuid, 'Vila Capuava', 'vila-capuava', 'V1-D-528734'),
  (NULL::uuid, 'Vila Clayton', 'vila-clayton', 'V1-D-528735'),
  (NULL::uuid, 'Vila Coqueiro', 'vila-coqueiro', 'V1-D-528736'),
  (NULL::uuid, 'Vila D''Agostinho', 'vila-dagostinho', 'V1-D-528737'),
  (NULL::uuid, 'Vila El Aiub', 'vila-el-aiub', 'V1-D-528738'),
  (NULL::uuid, 'Vila Embaré', 'vila-embare', 'V1-D-528739'),
  (NULL::uuid, 'Vila Faustina I', 'vila-faustina-i', 'V1-D-528740'),
  (NULL::uuid, 'Vila Faustina II', 'vila-faustina-ii', 'V1-D-528741'),
  (NULL::uuid, 'Vila Franceschini', 'vila-franceschini', 'V1-D-528742'),
  (NULL::uuid, 'Vila Genoveva', 'vila-genoveva', 'V1-D-528743'),
  (NULL::uuid, 'Vila Independência', 'vila-independencia', 'V1-D-528744'),
  (NULL::uuid, 'Vila Jair', 'vila-jair', 'V1-D-528745'),
  (NULL::uuid, 'Vila Martina', 'vila-martina', 'V1-D-528746'),
  (NULL::uuid, 'Vila Moletta', 'vila-moletta', 'V1-D-528747'),
  (NULL::uuid, 'Vila Negrello', 'vila-negrello', 'V1-D-528748'),
  (NULL::uuid, 'Vila Norma', 'vila-norma', 'V1-D-528749'),
  (NULL::uuid, 'Vila Nova São Sebastião', 'vila-nova-sao-sebastiao', 'V1-D-528750'),
  (NULL::uuid, 'Vila Nova Valinhos', 'vila-nova-valinhos', 'V1-D-528751'),
  (NULL::uuid, 'Vila Olivo', 'vila-olivo', 'V1-D-528752'),
  (NULL::uuid, 'Vila Pagano', 'vila-pagano', 'V1-D-528753'),
  (NULL::uuid, 'Vila Papelão', 'vila-papelao', 'V1-D-528754'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-528755'),
  (NULL::uuid, 'Vila Ramaciotti', 'vila-ramaciotti', 'V1-D-528756'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-528757'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-528758'),
  (NULL::uuid, 'Vila Sonia', 'vila-sonia', 'V1-D-528764'),
  (NULL::uuid, 'Vila São Cristóvão', 'vila-sao-cristovao', 'V1-D-528759'),
  (NULL::uuid, 'Vila São Joaquim', 'vila-sao-joaquim', 'V1-D-528760'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-528761'),
  (NULL::uuid, 'Vila São Luiz', 'vila-sao-luiz', 'V1-D-528762'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-528763'),
  (NULL::uuid, 'Vila Thereza', 'vila-thereza', 'V1-D-528766'),
  (NULL::uuid, 'Village Sans Souci', 'village-sans-souci', 'V1-D-528767'),
  (NULL::uuid, 'Village Santa Clara', 'village-santa-clara', 'V1-D-1560215'),
  (NULL::uuid, 'Village Visconde de Itamaracá', 'village-visconde-de-itamaraca', 'V1-D-528768'),
  (NULL::uuid, 'Vivenda das Cerejeiras', 'vivenda-das-cerejeiras', 'V1-D-553524'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-1560421'),
  (NULL::uuid, 'Área Rural de Valinhos', 'area-rural-de-valinhos', 'V1-D-1560422')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Valparaíso/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Valparaíso', 'SP', 'valparaiso', 'V1-C-109769', 3556305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535674')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargem/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargem', 'SP', 'vargem', 'V1-C-109771', 3556354, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537662'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-491251')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556354
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargem Grande do Sul/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargem Grande do Sul', 'SP', 'vargem-grande-do-sul', 'V1-C-109772', 3556404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535703'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491533')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vargem Grande Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vargem Grande Paulista', 'SP', 'vargem-grande-paulista', 'V1-C-109773', 3556453, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Capela de São Pedro', 'capela-de-sao-pedro', 'V1-D-494702'),
  (NULL::uuid, 'Casa Blanca', 'casa-blanca', 'V1-D-494306'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531721'),
  (NULL::uuid, 'Chácara Belverde', 'chacara-belverde', 'V1-D-490710'),
  (NULL::uuid, 'Chácara Planalto', 'chacara-planalto', 'V1-D-490748'),
  (NULL::uuid, 'Chácara do Carmo', 'chacara-do-carmo', 'V1-D-556497'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-490780'),
  (NULL::uuid, 'Condomínio Santa Adélia', 'condominio-santa-adelia', 'V1-D-493699'),
  (NULL::uuid, 'Domingos Albano', 'domingos-albano', 'V1-D-494286'),
  (NULL::uuid, 'Granja Cristiana', 'granja-cristiana', 'V1-D-494784'),
  (NULL::uuid, 'Haras Bela Vista', 'haras-bela-vista', 'V1-D-494342'),
  (NULL::uuid, 'Haras Mjm', 'haras-mjm', 'V1-D-493703'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-492315'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-499070'),
  (NULL::uuid, 'Jardim Floresta', 'jardim-floresta', 'V1-D-494299'),
  (NULL::uuid, 'Jardim Giane', 'jardim-giane', 'V1-D-494300'),
  (NULL::uuid, 'Jardim Haras Bela Vista Gl Um', 'jardim-haras-bela-vista-gl-um', 'V1-D-1561350'),
  (NULL::uuid, 'Jardim Helena Maria', 'jardim-helena-maria', 'V1-D-492314'),
  (NULL::uuid, 'Jardim Madalena', 'jardim-madalena', 'V1-D-494309'),
  (NULL::uuid, 'Jardim Margarida', 'jardim-margarida', 'V1-D-494303'),
  (NULL::uuid, 'Jardim Marialda', 'jardim-marialda', 'V1-D-494304'),
  (NULL::uuid, 'Jardim Mirador', 'jardim-mirador', 'V1-D-494297'),
  (NULL::uuid, 'Jardim Miriam', 'jardim-miriam', 'V1-D-494310'),
  (NULL::uuid, 'Jardim Olímpia', 'jardim-olimpia', 'V1-D-1561356'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-494308'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-494302'),
  (NULL::uuid, 'Jardim Vargem Grande', 'jardim-vargem-grande', 'V1-D-1561360'),
  (NULL::uuid, 'Lagoa', 'lagoa', 'V1-D-491240'),
  (NULL::uuid, 'Los Álamos', 'los-alamos', 'V1-D-493453'),
  (NULL::uuid, 'Maracanduva', 'maracanduva', 'V1-D-1561352'),
  (NULL::uuid, 'Matão', 'matao', 'V1-D-490645'),
  (NULL::uuid, 'Monte Catine', 'monte-catine', 'V1-D-493702'),
  (NULL::uuid, 'Nagoya Garden', 'nagoya-garden', 'V1-D-494285'),
  (NULL::uuid, 'Nara Garden', 'nara-garden', 'V1-D-490779'),
  (NULL::uuid, 'Narita Garden', 'narita-garden', 'V1-D-495086'),
  (NULL::uuid, 'Novo Centro', 'novo-centro', 'V1-D-1561362'),
  (NULL::uuid, 'Parque Agreste Gleba I', 'parque-agreste-gleba-i', 'V1-D-492565'),
  (NULL::uuid, 'Parque Industrial - Polo 40', 'parque-industrial-polo-40', 'V1-D-1561354'),
  (NULL::uuid, 'Parque Ruth Maria', 'parque-ruth-maria', 'V1-D-494301'),
  (NULL::uuid, 'Parque do Agreste', 'parque-do-agreste', 'V1-D-494646'),
  (NULL::uuid, 'Paysage Bella Vittà', 'paysage-bella-vitta', 'V1-D-492316'),
  (NULL::uuid, 'Paysage Brise', 'paysage-brise', 'V1-D-494642'),
  (NULL::uuid, 'Paysage Clair', 'paysage-clair', 'V1-D-494783'),
  (NULL::uuid, 'Paysage Noble', 'paysage-noble', 'V1-D-494457'),
  (NULL::uuid, 'Paysage Serein', 'paysage-serein', 'V1-D-494782'),
  (NULL::uuid, 'Paysage Vert', 'paysage-vert', 'V1-D-494456'),
  (NULL::uuid, 'Portão Vermelho', 'portao-vermelho', 'V1-D-494298'),
  (NULL::uuid, 'Recanto Suíço', 'recanto-suico', 'V1-D-492877'),
  (NULL::uuid, 'Recanto Verde', 'recanto-verde', 'V1-D-492313'),
  (NULL::uuid, 'Recanto dos Pássaros', 'recanto-dos-passaros', 'V1-D-492878'),
  (NULL::uuid, 'Remanso II', 'remanso-ii', 'V1-D-493701'),
  (NULL::uuid, 'Residencial América', 'residencial-america', 'V1-D-493700'),
  (NULL::uuid, 'Residencial Itapark', 'residencial-itapark', 'V1-D-492814'),
  (NULL::uuid, 'Residencial Reserva Jatobá', 'residencial-reserva-jatoba', 'V1-D-1561358'),
  (NULL::uuid, 'Santo Afonso', 'santo-afonso', 'V1-D-492312'),
  (NULL::uuid, 'Sossego', 'sossego', 'V1-D-494305'),
  (NULL::uuid, 'Tanque Velho', 'tanque-velho', 'V1-D-1561364'),
  (NULL::uuid, 'Terras de Santa Adélia', 'terras-de-santa-adelia', 'V1-D-494344'),
  (NULL::uuid, 'Tijuco Preto', 'tijuco-preto', 'V1-D-495085'),
  (NULL::uuid, 'Vila São Judas Tadeu', 'vila-sao-judas-tadeu', 'V1-D-494307'),
  (NULL::uuid, 'Villa Rica', 'villa-rica', 'V1-D-494343'),
  (NULL::uuid, 'Villa dos Ipes', 'villa-dos-ipes', 'V1-D-494844')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556453
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Várzea Paulista/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Várzea Paulista', 'SP', 'varzea-paulista', 'V1-C-109775', 3556503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aldeia Primavera', 'aldeia-primavera', 'V1-D-528769'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528771'),
  (NULL::uuid, 'Chácaras Aracary', 'chacaras-aracary', 'V1-D-528772'),
  (NULL::uuid, 'Chácaras Clube Castanheiro', 'chacaras-clube-castanheiro', 'V1-D-528773'),
  (NULL::uuid, 'Chácaras Paulista', 'chacaras-paulista', 'V1-D-528774'),
  (NULL::uuid, 'Chácaras Santa Martha', 'chacaras-santa-martha', 'V1-D-528775'),
  (NULL::uuid, 'Chácaras São Guido', 'chacaras-sao-guido', 'V1-D-528776'),
  (NULL::uuid, 'Cidade Nova II', 'cidade-nova-ii', 'V1-D-528777'),
  (NULL::uuid, 'Condomínio Chacur', 'condominio-chacur', 'V1-D-552375'),
  (NULL::uuid, 'Ieiri', 'ieiri', 'V1-D-528778'),
  (NULL::uuid, 'Jardim Alessandra', 'jardim-alessandra', 'V1-D-528780'),
  (NULL::uuid, 'Jardim América I', 'jardim-america-i', 'V1-D-528781'),
  (NULL::uuid, 'Jardim América II', 'jardim-america-ii', 'V1-D-528782'),
  (NULL::uuid, 'Jardim América III', 'jardim-america-iii', 'V1-D-528783'),
  (NULL::uuid, 'Jardim América IV', 'jardim-america-iv', 'V1-D-528784'),
  (NULL::uuid, 'Jardim Bahia', 'jardim-bahia', 'V1-D-492147'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-528785'),
  (NULL::uuid, 'Jardim Bertioga', 'jardim-bertioga', 'V1-D-528786'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-528787'),
  (NULL::uuid, 'Jardim Buriti', 'jardim-buriti', 'V1-D-528788'),
  (NULL::uuid, 'Jardim Continente', 'jardim-continente', 'V1-D-530180'),
  (NULL::uuid, 'Jardim Cruz Alta', 'jardim-cruz-alta', 'V1-D-528789'),
  (NULL::uuid, 'Jardim Diana', 'jardim-diana', 'V1-D-528793'),
  (NULL::uuid, 'Jardim Gauchinha', 'jardim-gauchinha', 'V1-D-530025'),
  (NULL::uuid, 'Jardim Gianfrancesco', 'jardim-gianfrancesco', 'V1-D-550249'),
  (NULL::uuid, 'Jardim Itajaí', 'jardim-itajai', 'V1-D-528795'),
  (NULL::uuid, 'Jardim Itapoan', 'jardim-itapoan', 'V1-D-528779'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-548634'),
  (NULL::uuid, 'Jardim Itália II', 'jardim-italia-ii', 'V1-D-550423'),
  (NULL::uuid, 'Jardim Maria de Fátima', 'jardim-maria-de-fatima', 'V1-D-528796'),
  (NULL::uuid, 'Jardim Mirante', 'jardim-mirante', 'V1-D-528797'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-553298'),
  (NULL::uuid, 'Jardim Olívio Moro', 'jardim-olivio-moro', 'V1-D-528798'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-528823'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528799'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-528800'),
  (NULL::uuid, 'Jardim Promeca', 'jardim-promeca', 'V1-D-528801'),
  (NULL::uuid, 'Jardim Santa Lúcia', 'jardim-santa-lucia', 'V1-D-528802'),
  (NULL::uuid, 'Jardim São Gonçalo', 'jardim-sao-goncalo', 'V1-D-528803'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-530028'),
  (NULL::uuid, 'Jardim Tanque Velho', 'jardim-tanque-velho', 'V1-D-553829'),
  (NULL::uuid, 'Jardim da Felicidade', 'jardim-da-felicidade', 'V1-D-528790'),
  (NULL::uuid, 'Jardim das Acácias', 'jardim-das-acacias', 'V1-D-528791'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-528792'),
  (NULL::uuid, 'Jardim do Lar', 'jardim-do-lar', 'V1-D-528794'),
  (NULL::uuid, 'Loteamento Olaria Parque Empresarial', 'loteamento-olaria-parque-empresarial', 'V1-D-490995'),
  (NULL::uuid, 'Loteamento Serra dos Cristais', 'loteamento-serra-dos-cristais', 'V1-D-490834'),
  (NULL::uuid, 'Núcleo Residencial Satélite', 'nucleo-residencial-satelite', 'V1-D-528804'),
  (NULL::uuid, 'Núcleo Residencial Sequoia', 'nucleo-residencial-sequoia', 'V1-D-528805'),
  (NULL::uuid, 'Parque Guarani', 'parque-guarani', 'V1-D-528806'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-528807'),
  (NULL::uuid, 'Portal das Azaléias', 'portal-das-azaleias', 'V1-D-528808'),
  (NULL::uuid, 'Portal das Hortências', 'portal-das-hortencias', 'V1-D-528809'),
  (NULL::uuid, 'Portal das Paineiras', 'portal-das-paineiras', 'V1-D-528810'),
  (NULL::uuid, 'Residencial Aimoré', 'residencial-aimore', 'V1-D-528811'),
  (NULL::uuid, 'Residencial Alexandria', 'residencial-alexandria', 'V1-D-530181'),
  (NULL::uuid, 'Residencial das Flores', 'residencial-das-flores', 'V1-D-528812'),
  (NULL::uuid, 'Sítio São José', 'sitio-sao-jose', 'V1-D-553505'),
  (NULL::uuid, 'Sítio do Moinho', 'sitio-do-moinho', 'V1-D-528813'),
  (NULL::uuid, 'Sítio do Morro', 'sitio-do-morro', 'V1-D-528814'),
  (NULL::uuid, 'Sítio do Mursa', 'sitio-do-mursa', 'V1-D-528815'),
  (NULL::uuid, 'Vale da Colina', 'vale-da-colina', 'V1-D-528816'),
  (NULL::uuid, 'Vila Bela Cintra', 'vila-bela-cintra', 'V1-D-528817'),
  (NULL::uuid, 'Vila Cristo Redentor', 'vila-cristo-redentor', 'V1-D-528818'),
  (NULL::uuid, 'Vila Iguaçu', 'vila-iguacu', 'V1-D-528819'),
  (NULL::uuid, 'Vila Indaia', 'vila-indaia', 'V1-D-528820'),
  (NULL::uuid, 'Vila Jeriva', 'vila-jeriva', 'V1-D-528821'),
  (NULL::uuid, 'Vila Marajó', 'vila-marajo', 'V1-D-528822'),
  (NULL::uuid, 'Vila Popular', 'vila-popular', 'V1-D-528824'),
  (NULL::uuid, 'Vila Real', 'vila-real', 'V1-D-533681'),
  (NULL::uuid, 'Vila Santa Catarina', 'vila-santa-catarina', 'V1-D-528825'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-528826'),
  (NULL::uuid, 'Vila Souza', 'vila-souza', 'V1-D-528828'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-528827'),
  (NULL::uuid, 'Vila Tupi', 'vila-tupi', 'V1-D-528829'),
  (NULL::uuid, 'Área Industrial', 'area-industrial', 'V1-D-528770')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vera Cruz/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vera Cruz', 'SP', 'vera-cruz', 'V1-C-109777', 3556602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535675')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vinhedo/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vinhedo', 'SP', 'vinhedo', 'V1-C-109783', 3556701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Altos do Morumbi', 'altos-do-morumbi', 'V1-D-492490'),
  (NULL::uuid, 'América', 'america', 'V1-D-495281'),
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-530743'),
  (NULL::uuid, 'Bosque', 'bosque', 'V1-D-494455'),
  (NULL::uuid, 'Bosque da Mata Residencial', 'bosque-da-mata-residencial', 'V1-D-1559693'),
  (NULL::uuid, 'Buracão', 'buracao', 'V1-D-492451'),
  (NULL::uuid, 'Caixa D Água', 'caixa-d-agua', 'V1-D-493794'),
  (NULL::uuid, 'Canjaranas', 'canjaranas', 'V1-D-492455'),
  (NULL::uuid, 'Capela', 'capela', 'V1-D-537891'),
  (NULL::uuid, 'Casa Verde', 'casa-verde', 'V1-D-492491'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-543861'),
  (NULL::uuid, 'Chácara Lago', 'chacara-lago', 'V1-D-493793'),
  (NULL::uuid, 'Chácara do Trevo', 'chacara-do-trevo', 'V1-D-492475'),
  (NULL::uuid, 'Chácaras São Bento', 'chacaras-sao-bento', 'V1-D-491002'),
  (NULL::uuid, 'Colinas de San Diego', 'colinas-de-san-diego', 'V1-D-492450'),
  (NULL::uuid, 'Condominio Fazenda São Joaquim', 'condominio-fazenda-sao-joaquim', 'V1-D-1558389'),
  (NULL::uuid, 'Condominio Jardim Paulista II', 'condominio-jardim-paulista-ii', 'V1-D-491452'),
  (NULL::uuid, 'Condomínio Alpes de Vinhedo', 'condominio-alpes-de-vinhedo', 'V1-D-495608'),
  (NULL::uuid, 'Condomínio Bosque das Araras', 'condominio-bosque-das-araras', 'V1-D-492493'),
  (NULL::uuid, 'Condomínio Bosque de Grevílea', 'condominio-bosque-de-grevilea', 'V1-D-492458'),
  (NULL::uuid, 'Condomínio Campo de Toscana', 'condominio-campo-de-toscana', 'V1-D-492453'),
  (NULL::uuid, 'Condomínio Estância Marambaia', 'condominio-estancia-marambaia', 'V1-D-493627'),
  (NULL::uuid, 'Condomínio Grape Village', 'condominio-grape-village', 'V1-D-491039'),
  (NULL::uuid, 'Condomínio II Paraíso', 'condominio-ii-paraiso', 'V1-D-492492'),
  (NULL::uuid, 'Condomínio Ipê Velho', 'condominio-ipe-velho', 'V1-D-493626'),
  (NULL::uuid, 'Condomínio Jardim América', 'condominio-jardim-america', 'V1-D-1561026'),
  (NULL::uuid, 'Condomínio Jardim Paulista', 'condominio-jardim-paulista', 'V1-D-492447'),
  (NULL::uuid, 'Condomínio Jardim das Palmeiras', 'condominio-jardim-das-palmeiras', 'V1-D-493625'),
  (NULL::uuid, 'Condomínio Residencial Morada do Sol', 'condominio-residencial-morada-do-sol', 'V1-D-492456'),
  (NULL::uuid, 'Condomínio Riviera de Vinhedo', 'condominio-riviera-de-vinhedo', 'V1-D-493624'),
  (NULL::uuid, 'Condomínio Sol Vinhedo', 'condominio-sol-vinhedo', 'V1-D-492476'),
  (NULL::uuid, 'Condomínio São Miguel', 'condominio-sao-miguel', 'V1-D-494004'),
  (NULL::uuid, 'Condomínio Terras de Vinhedo', 'condominio-terras-de-vinhedo', 'V1-D-492446'),
  (NULL::uuid, 'Condomínio Villa D''Oro', 'condominio-villa-doro', 'V1-D-1561036'),
  (NULL::uuid, 'Condomínio Villa di Treviso', 'condominio-villa-di-treviso', 'V1-D-494995'),
  (NULL::uuid, 'Condomínio Vista Alegre - Café', 'condominio-vista-alegre-cafe', 'V1-D-493623'),
  (NULL::uuid, 'Condomínio Vista Verde', 'condominio-vista-verde', 'V1-D-1561038'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-549648'),
  (NULL::uuid, 'Estância das Flores', 'estancia-das-flores', 'V1-D-491577'),
  (NULL::uuid, 'Fazenda Pau a Pique', 'fazenda-pau-a-pique', 'V1-D-492469'),
  (NULL::uuid, 'Fazenda Santana', 'fazenda-santana', 'V1-D-493622'),
  (NULL::uuid, 'Fazenda Serra Azul', 'fazenda-serra-azul', 'V1-D-1558388'),
  (NULL::uuid, 'Jardim Alba', 'jardim-alba', 'V1-D-492439'),
  (NULL::uuid, 'Jardim Alves Nogueira', 'jardim-alves-nogueira', 'V1-D-492438'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-1561028'),
  (NULL::uuid, 'Jardim Bela Vista I', 'jardim-bela-vista-i', 'V1-D-492745'),
  (NULL::uuid, 'Jardim Bela Vista II', 'jardim-bela-vista-ii', 'V1-D-492489'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-494003'),
  (NULL::uuid, 'Jardim Cachoeira', 'jardim-cachoeira', 'V1-D-493031'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-493030'),
  (NULL::uuid, 'Jardim Emília', 'jardim-emilia', 'V1-D-492444'),
  (NULL::uuid, 'Jardim Flora', 'jardim-flora', 'V1-D-492445'),
  (NULL::uuid, 'Jardim Florido', 'jardim-florido', 'V1-D-494754'),
  (NULL::uuid, 'Jardim Florência', 'jardim-florencia', 'V1-D-492461'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-543862'),
  (NULL::uuid, 'Jardim Junco', 'jardim-junco', 'V1-D-493007'),
  (NULL::uuid, 'Jardim Marambaia', 'jardim-marambaia', 'V1-D-493136'),
  (NULL::uuid, 'Jardim Melle', 'jardim-melle', 'V1-D-492459'),
  (NULL::uuid, 'Jardim Miriam', 'jardim-miriam', 'V1-D-492462'),
  (NULL::uuid, 'Jardim Monte Verde', 'jardim-monte-verde', 'V1-D-492482'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-1559696'),
  (NULL::uuid, 'Jardim Nova Canudos', 'jardim-nova-canudos', 'V1-D-492443'),
  (NULL::uuid, 'Jardim Nova Palmares', 'jardim-nova-palmares', 'V1-D-492484'),
  (NULL::uuid, 'Jardim Paineiras', 'jardim-paineiras', 'V1-D-492487'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-494996'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-493335'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-492454'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-492448'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-492485'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-492488'),
  (NULL::uuid, 'Jardim São Matheus', 'jardim-sao-matheus', 'V1-D-493029'),
  (NULL::uuid, 'Jardim Trevisan', 'jardim-trevisan', 'V1-D-492744'),
  (NULL::uuid, 'Jardim Três Irmãos', 'jardim-tres-irmaos', 'V1-D-492495'),
  (NULL::uuid, 'Jardim Von Zuben', 'jardim-von-zuben', 'V1-D-492486'),
  (NULL::uuid, 'Jardim das Nogueiras', 'jardim-das-nogueiras', 'V1-D-492483'),
  (NULL::uuid, 'Jardim do Trevo', 'jardim-do-trevo', 'V1-D-492436'),
  (NULL::uuid, 'Loteamento Banespa', 'loteamento-banespa', 'V1-D-491342'),
  (NULL::uuid, 'Loteamento Recanto dos Paturis', 'loteamento-recanto-dos-paturis', 'V1-D-494891'),
  (NULL::uuid, 'Marambaia', 'marambaia', 'V1-D-495194'),
  (NULL::uuid, 'Mirante das Estrelas', 'mirante-das-estrelas', 'V1-D-492551'),
  (NULL::uuid, 'Moinho', 'moinho', 'V1-D-492470'),
  (NULL::uuid, 'Mont Blanc Village', 'mont-blanc-village', 'V1-D-1559691'),
  (NULL::uuid, 'Monte Alegre', 'monte-alegre', 'V1-D-494770'),
  (NULL::uuid, 'Morada da Lua', 'morada-da-lua', 'V1-D-492457'),
  (NULL::uuid, 'Nova Vinhedo', 'nova-vinhedo', 'V1-D-494751'),
  (NULL::uuid, 'Paiol Velho', 'paiol-velho', 'V1-D-492452'),
  (NULL::uuid, 'Parque Iolanda', 'parque-iolanda', 'V1-D-492460'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-495193'),
  (NULL::uuid, 'Pompéia', 'pompeia', 'V1-D-492463'),
  (NULL::uuid, 'Portal', 'portal', 'V1-D-493299'),
  (NULL::uuid, 'Recanto Florido', 'recanto-florido', 'V1-D-490616'),
  (NULL::uuid, 'Reserva da Mata', 'reserva-da-mata', 'V1-D-494890'),
  (NULL::uuid, 'Residencial Acrópole', 'residencial-acropole', 'V1-D-1558387'),
  (NULL::uuid, 'Residencial Aquário', 'residencial-aquario', 'V1-D-493621'),
  (NULL::uuid, 'Residencial Arco-Íris', 'residencial-arco-iris', 'V1-D-492494'),
  (NULL::uuid, 'Residencial HM Intense Valinhos', 'residencial-hm-intense-valinhos', 'V1-D-1559698'),
  (NULL::uuid, 'Residencial Jardim Europa', 'residencial-jardim-europa', 'V1-D-1561030'),
  (NULL::uuid, 'Residencial Joana', 'residencial-joana', 'V1-D-492468'),
  (NULL::uuid, 'Residencial Morada do Bosque', 'residencial-morada-do-bosque', 'V1-D-1561032'),
  (NULL::uuid, 'Residencial Nova Aliança', 'residencial-nova-alianca', 'V1-D-490615'),
  (NULL::uuid, 'Residencial San Lucca', 'residencial-san-lucca', 'V1-D-1559703'),
  (NULL::uuid, 'Residencial Terras de São Francisco', 'residencial-terras-de-sao-francisco', 'V1-D-495345'),
  (NULL::uuid, 'Residencial Vida Nova I', 'residencial-vida-nova-i', 'V1-D-492479'),
  (NULL::uuid, 'Residencial Vida Nova II', 'residencial-vida-nova-ii', 'V1-D-492478'),
  (NULL::uuid, 'Residencial Vida Nova III', 'residencial-vida-nova-iii', 'V1-D-492477'),
  (NULL::uuid, 'Residencial Vértice Vinhedo', 'residencial-vertice-vinhedo', 'V1-D-1559689'),
  (NULL::uuid, 'Saint Michel Village', 'saint-michel-village', 'V1-D-1559701'),
  (NULL::uuid, 'Santa Claudina', 'santa-claudina', 'V1-D-492496'),
  (NULL::uuid, 'Santa Cândida', 'santa-candida', 'V1-D-492474'),
  (NULL::uuid, 'Santa Rosa', 'santa-rosa', 'V1-D-492440'),
  (NULL::uuid, 'Santa Tereza', 'santa-tereza', 'V1-D-494701'),
  (NULL::uuid, 'São Joaquim', 'sao-joaquim', 'V1-D-494869'),
  (NULL::uuid, 'São Thomé', 'sao-thome', 'V1-D-492464'),
  (NULL::uuid, 'Vale Verde', 'vale-verde', 'V1-D-492473'),
  (NULL::uuid, 'Vale da Santa Fé', 'vale-da-santa-fe', 'V1-D-494453'),
  (NULL::uuid, 'Vila Cascais', 'vila-cascais', 'V1-D-492437'),
  (NULL::uuid, 'Vila Fontaine', 'vila-fontaine', 'V1-D-491531'),
  (NULL::uuid, 'Vila Gallo', 'vila-gallo', 'V1-D-492442'),
  (NULL::uuid, 'Vila Garcez', 'vila-garcez', 'V1-D-492481'),
  (NULL::uuid, 'Vila Hípica I', 'vila-hipica-i', 'V1-D-492472'),
  (NULL::uuid, 'Vila Hípica II', 'vila-hipica-ii', 'V1-D-492471'),
  (NULL::uuid, 'Vila João XXIII', 'vila-joao-xxiii', 'V1-D-492467'),
  (NULL::uuid, 'Vila Junqueira', 'vila-junqueira', 'V1-D-492465'),
  (NULL::uuid, 'Vila Lorençon', 'vila-lorencon', 'V1-D-492441'),
  (NULL::uuid, 'Vila Milanez', 'vila-milanez', 'V1-D-491001'),
  (NULL::uuid, 'Vila Planalto', 'vila-planalto', 'V1-D-494742'),
  (NULL::uuid, 'Vila Renascer', 'vila-renascer', 'V1-D-492449'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-492466'),
  (NULL::uuid, 'Vila Savian', 'vila-savian', 'V1-D-492480'),
  (NULL::uuid, 'Villaggio Santa Anna', 'villaggio-santa-anna', 'V1-D-1559699'),
  (NULL::uuid, 'Villagio di Verrona', 'villagio-di-verrona', 'V1-D-1558385'),
  (NULL::uuid, 'Vinhas Vista Alegre', 'vinhas-vista-alegre', 'V1-D-491370'),
  (NULL::uuid, 'Vista Alegre', 'vista-alegre', 'V1-D-494741')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Viradouro/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Viradouro', 'SP', 'viradouro', 'V1-C-109784', 3556800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537675')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vista Alegre do Alto/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vista Alegre do Alto', 'SP', 'vista-alegre-do-alto', 'V1-C-109785', 3556909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537677')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Vitória Brasil/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Vitória Brasil', 'SP', 'vitoria-brasil', 'V1-C-109786', 3556958, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537661')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3556958
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Votorantim/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Votorantim', 'SP', 'votorantim', 'V1-C-109788', 3557006, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alphaville Nova Esplanada', 'alphaville-nova-esplanada', 'V1-D-493589'),
  (NULL::uuid, 'Alphaville Nova Esplanada 2', 'alphaville-nova-esplanada-2', 'V1-D-1560569'),
  (NULL::uuid, 'Alphaville Nova Esplanada 3', 'alphaville-nova-esplanada-3', 'V1-D-556616'),
  (NULL::uuid, 'Altos da Fortaleza', 'altos-da-fortaleza', 'V1-D-550114'),
  (NULL::uuid, 'Altos de Votorantim', 'altos-de-votorantim', 'V1-D-550115'),
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-528830'),
  (NULL::uuid, 'Bosque São Francisco', 'bosque-sao-francisco', 'V1-D-543598'),
  (NULL::uuid, 'Capoavinha', 'capoavinha', 'V1-D-543599'),
  (NULL::uuid, 'Caputera', 'caputera', 'V1-D-493297'),
  (NULL::uuid, 'Carafá', 'carafa', 'V1-D-543605'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-528832'),
  (NULL::uuid, 'Chave', 'chave', 'V1-D-528834'),
  (NULL::uuid, 'Chácaras Leão', 'chacaras-leao', 'V1-D-543608'),
  (NULL::uuid, 'Chácaras Residenciais Santa Maria', 'chacaras-residenciais-santa-maria', 'V1-D-528833'),
  (NULL::uuid, 'Colina Santa Mônica', 'colina-santa-monica', 'V1-D-528835'),
  (NULL::uuid, 'Condominio Alphaville', 'condominio-alphaville', 'V1-D-494386'),
  (NULL::uuid, 'Condominio Mont Blanc', 'condominio-mont-blanc', 'V1-D-494815'),
  (NULL::uuid, 'Condominio Sunset', 'condominio-sunset', 'V1-D-494680'),
  (NULL::uuid, 'Condominio Village Salermo', 'condominio-village-salermo', 'V1-D-494679'),
  (NULL::uuid, 'Condomínio Aldeia da Mata', 'condominio-aldeia-da-mata', 'V1-D-494814'),
  (NULL::uuid, 'Condomínio Belvedere', 'condominio-belvedere', 'V1-D-494388'),
  (NULL::uuid, 'Condomínio Belvedere II', 'condominio-belvedere-ii', 'V1-D-494387'),
  (NULL::uuid, 'Condomínio Giverny', 'condominio-giverny', 'V1-D-494781'),
  (NULL::uuid, 'Condomínio Parque Esplanada', 'condominio-parque-esplanada', 'V1-D-494780'),
  (NULL::uuid, 'Condomínio Recanto das Cascatas', 'condominio-recanto-das-cascatas', 'V1-D-494385'),
  (NULL::uuid, 'Condomínio Residencial Flores', 'condominio-residencial-flores', 'V1-D-555183'),
  (NULL::uuid, 'Condomínio Villa Flora', 'condominio-villa-flora', 'V1-D-493277'),
  (NULL::uuid, 'Condomínio Villagio Di Capri', 'condominio-villagio-di-capri', 'V1-D-1560567'),
  (NULL::uuid, 'Conjunto Habitacional Augustinho Kriguer', 'conjunto-habitacional-augustinho-kriguer', 'V1-D-543600'),
  (NULL::uuid, 'Conjunto Habitacional Jardim Serrano', 'conjunto-habitacional-jardim-serrano', 'V1-D-528837'),
  (NULL::uuid, 'Conjunto Habitacional Santa Maria', 'conjunto-habitacional-santa-maria', 'V1-D-528838'),
  (NULL::uuid, 'Conjunto Habitacional Votorantim C', 'conjunto-habitacional-votorantim-c', 'V1-D-543601'),
  (NULL::uuid, 'Curtume', 'curtume', 'V1-D-491304'),
  (NULL::uuid, 'Cyrela Landscape Esplanada', 'cyrela-landscape-esplanada', 'V1-D-556846'),
  (NULL::uuid, 'Fornazari', 'fornazari', 'V1-D-528840'),
  (NULL::uuid, 'Green Valley', 'green-valley', 'V1-D-528841'),
  (NULL::uuid, 'Itapeva', 'itapeva', 'V1-D-528842'),
  (NULL::uuid, 'Jardim Ana Claudia', 'jardim-ana-claudia', 'V1-D-528843'),
  (NULL::uuid, 'Jardim Antônio Cassillo', 'jardim-antonio-cassillo', 'V1-D-528844'),
  (NULL::uuid, 'Jardim Antônio Rodrigues e Rodrigues', 'jardim-antonio-rodrigues-e-rodrigues', 'V1-D-528845'),
  (NULL::uuid, 'Jardim Araújo', 'jardim-araujo', 'V1-D-528846'),
  (NULL::uuid, 'Jardim Archila', 'jardim-archila', 'V1-D-528847'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-528854'),
  (NULL::uuid, 'Jardim Bertioga', 'jardim-bertioga', 'V1-D-528848'),
  (NULL::uuid, 'Jardim Clarice I', 'jardim-clarice-i', 'V1-D-528849'),
  (NULL::uuid, 'Jardim Clarice II', 'jardim-clarice-ii', 'V1-D-492212'),
  (NULL::uuid, 'Jardim Daniel Antônio', 'jardim-daniel-antonio', 'V1-D-528851'),
  (NULL::uuid, 'Jardim Devito', 'jardim-devito', 'V1-D-528853'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-528855'),
  (NULL::uuid, 'Jardim Fortaleza', 'jardim-fortaleza', 'V1-D-493121'),
  (NULL::uuid, 'Jardim Icatu', 'jardim-icatu', 'V1-D-528856'),
  (NULL::uuid, 'Jardim Icatu II', 'jardim-icatu-ii', 'V1-D-493590'),
  (NULL::uuid, 'Jardim Karolyne', 'jardim-karolyne', 'V1-D-528859'),
  (NULL::uuid, 'Jardim Maria José', 'jardim-maria-jose', 'V1-D-528918'),
  (NULL::uuid, 'Jardim Maria Lúcia', 'jardim-maria-lucia', 'V1-D-528861'),
  (NULL::uuid, 'Jardim Mirante dos Ovnis', 'jardim-mirante-dos-ovnis', 'V1-D-528862'),
  (NULL::uuid, 'Jardim Monte Sião', 'jardim-monte-siao', 'V1-D-528863'),
  (NULL::uuid, 'Jardim Novo Mundo', 'jardim-novo-mundo', 'V1-D-528864'),
  (NULL::uuid, 'Jardim Palmira', 'jardim-palmira', 'V1-D-528865'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-528866'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-528867'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-543602'),
  (NULL::uuid, 'Jardim Residencial Chácara Ondina', 'jardim-residencial-chacara-ondina', 'V1-D-554636'),
  (NULL::uuid, 'Jardim Santo Antônio I', 'jardim-santo-antonio-i', 'V1-D-543603'),
  (NULL::uuid, 'Jardim Santo Antônio II', 'jardim-santo-antonio-ii', 'V1-D-528870'),
  (NULL::uuid, 'Jardim Sarkis Abibe', 'jardim-sarkis-abibe', 'V1-D-543604'),
  (NULL::uuid, 'Jardim Serrano', 'jardim-serrano', 'V1-D-528875'),
  (NULL::uuid, 'Jardim Simone', 'jardim-simone', 'V1-D-528877'),
  (NULL::uuid, 'Jardim São Lucas', 'jardim-sao-lucas', 'V1-D-528871'),
  (NULL::uuid, 'Jardim São Luís', 'jardim-sao-luis', 'V1-D-528872'),
  (NULL::uuid, 'Jardim São Matheus', 'jardim-sao-matheus', 'V1-D-528873'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-528874'),
  (NULL::uuid, 'Jardim Tatiana', 'jardim-tatiana', 'V1-D-528878'),
  (NULL::uuid, 'Jardim Toledo', 'jardim-toledo', 'V1-D-528879'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-528880'),
  (NULL::uuid, 'Jardim das Colinas', 'jardim-das-colinas', 'V1-D-528852'),
  (NULL::uuid, 'Lageado', 'lageado', 'V1-D-494678'),
  (NULL::uuid, 'Morros', 'morros', 'V1-D-543597'),
  (NULL::uuid, 'Nova Votorantim', 'nova-votorantim', 'V1-D-528883'),
  (NULL::uuid, 'Parque Bela Vista', 'parque-bela-vista', 'V1-D-528884'),
  (NULL::uuid, 'Parque Jataí', 'parque-jatai', 'V1-D-528885'),
  (NULL::uuid, 'Parque Morumbi', 'parque-morumbi', 'V1-D-528887'),
  (NULL::uuid, 'Parque Santa Márcia', 'parque-santa-marcia', 'V1-D-528888'),
  (NULL::uuid, 'Parque Santos Dumont', 'parque-santos-dumont', 'V1-D-528889'),
  (NULL::uuid, 'Parque São João', 'parque-sao-joao', 'V1-D-543606'),
  (NULL::uuid, 'Pro-Morar', 'pro-morar', 'V1-D-528890'),
  (NULL::uuid, 'Protestantes', 'protestantes', 'V1-D-528891'),
  (NULL::uuid, 'Real Park', 'real-park', 'V1-D-494507'),
  (NULL::uuid, 'Residencial Vasques Martins', 'residencial-vasques-martins', 'V1-D-543607'),
  (NULL::uuid, 'Residencial Votorantim Park I', 'residencial-votorantim-park-i', 'V1-D-553739'),
  (NULL::uuid, 'Residencial Votorantim Park II', 'residencial-votorantim-park-ii', 'V1-D-553740'),
  (NULL::uuid, 'Rio Acima', 'rio-acima', 'V1-D-528892'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-528894'),
  (NULL::uuid, 'Vila Albertina', 'vila-albertina', 'V1-D-492402'),
  (NULL::uuid, 'Vila Aldo Damini', 'vila-aldo-damini', 'V1-D-528896'),
  (NULL::uuid, 'Vila Amorim', 'vila-amorim', 'V1-D-528897'),
  (NULL::uuid, 'Vila Angelo Vial', 'vila-angelo-vial', 'V1-D-528898'),
  (NULL::uuid, 'Vila Domingues', 'vila-domingues', 'V1-D-528901'),
  (NULL::uuid, 'Vila Dominguinho', 'vila-dominguinho', 'V1-D-528902'),
  (NULL::uuid, 'Vila Dylze', 'vila-dylze', 'V1-D-528900'),
  (NULL::uuid, 'Vila Gali', 'vila-gali', 'V1-D-528904'),
  (NULL::uuid, 'Vila Garcia', 'vila-garcia', 'V1-D-494775'),
  (NULL::uuid, 'Vila Guilherme', 'vila-guilherme', 'V1-D-528906'),
  (NULL::uuid, 'Vila Helena', 'vila-helena', 'V1-D-528893'),
  (NULL::uuid, 'Vila Irineu', 'vila-irineu', 'V1-D-528907'),
  (NULL::uuid, 'Vila José Ramos', 'vila-jose-ramos', 'V1-D-528908'),
  (NULL::uuid, 'Vila Mercedes', 'vila-mercedes', 'V1-D-528910'),
  (NULL::uuid, 'Vila Pardini', 'vila-pardini', 'V1-D-528913'),
  (NULL::uuid, 'Vila Pedroso', 'vila-pedroso', 'V1-D-528914'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-528916'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-528917'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-555674'),
  (NULL::uuid, 'Vila Vasques', 'vila-vasques', 'V1-D-528920'),
  (NULL::uuid, 'Vila Votocel', 'vila-votocel', 'V1-D-528921'),
  (NULL::uuid, 'Vossoroca', 'vossoroca', 'V1-D-528922'),
  (NULL::uuid, 'Área Industrial', 'area-industrial', 'V1-D-553754')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3557006
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Votuporanga/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Votuporanga', 'SP', 'votuporanga', 'V1-C-109789', 3557105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'COHAB', 'cohab', 'V1-D-528934'),
  (NULL::uuid, 'Café', 'cafe', 'V1-D-550236'),
  (NULL::uuid, 'Cecap I', 'cecap-i', 'V1-D-528925'),
  (NULL::uuid, 'Cecap II', 'cecap-ii', 'V1-D-528926'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-496291'),
  (NULL::uuid, 'Chris II', 'chris-ii', 'V1-D-528933'),
  (NULL::uuid, 'Chácara Aviação', 'chacara-aviacao', 'V1-D-528928'),
  (NULL::uuid, 'Chácara Vera', 'chacara-vera', 'V1-D-528932'),
  (NULL::uuid, 'Chácara das Paineiras', 'chacara-das-paineiras', 'V1-D-528929'),
  (NULL::uuid, 'Conjunto Habitacional Jamir D''Antônio', 'conjunto-habitacional-jamir-dantonio', 'V1-D-550451'),
  (NULL::uuid, 'Conjunto Habitacional Sonho Meu', 'conjunto-habitacional-sonho-meu', 'V1-D-550656'),
  (NULL::uuid, 'Conjunto Habitacional Votuporanga C', 'conjunto-habitacional-votuporanga-c', 'V1-D-550333'),
  (NULL::uuid, 'Estação', 'estacao', 'V1-D-528936'),
  (NULL::uuid, 'Estela Parque Residencial', 'estela-parque-residencial', 'V1-D-528937'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-528938'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-528939'),
  (NULL::uuid, 'Jardim Bom Clima', 'jardim-bom-clima', 'V1-D-528940'),
  (NULL::uuid, 'Jardim Botura', 'jardim-botura', 'V1-D-528941'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-528944'),
  (NULL::uuid, 'Jardim Marim', 'jardim-marim', 'V1-D-528945'),
  (NULL::uuid, 'Jardim Monte Alto', 'jardim-monte-alto', 'V1-D-555021'),
  (NULL::uuid, 'Jardim Morini', 'jardim-morini', 'V1-D-533329'),
  (NULL::uuid, 'Jardim Orlando Mastrocola', 'jardim-orlando-mastrocola', 'V1-D-550446'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-528947'),
  (NULL::uuid, 'Jardim Portal das Brisas', 'jardim-portal-das-brisas', 'V1-D-554719'),
  (NULL::uuid, 'Jardim Portal dos Lagos', 'jardim-portal-dos-lagos', 'V1-D-553392'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-528948'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-528949'),
  (NULL::uuid, 'Jardim Residencial Dharma', 'jardim-residencial-dharma', 'V1-D-550448'),
  (NULL::uuid, 'Jardim Residencial Eulália', 'jardim-residencial-eulalia', 'V1-D-554724'),
  (NULL::uuid, 'Jardim Residencial Monte Verde', 'jardim-residencial-monte-verde', 'V1-D-554718'),
  (NULL::uuid, 'Jardim Residencial Noroeste', 'jardim-residencial-noroeste', 'V1-D-550657'),
  (NULL::uuid, 'Jardim Residencial Portal do Sol', 'jardim-residencial-portal-do-sol', 'V1-D-550659'),
  (NULL::uuid, 'Jardim Residencial Vilar', 'jardim-residencial-vilar', 'V1-D-554226'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-528950'),
  (NULL::uuid, 'Jardim Santos Dumont', 'jardim-santos-dumont', 'V1-D-528951'),
  (NULL::uuid, 'Jardim São Judas Tadeu', 'jardim-sao-judas-tadeu', 'V1-D-528952'),
  (NULL::uuid, 'Jardim Umuarama', 'jardim-umuarama', 'V1-D-528954'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-554725'),
  (NULL::uuid, 'Jardim Yolanda', 'jardim-yolanda', 'V1-D-528955'),
  (NULL::uuid, 'Jardim das Palmeiras I', 'jardim-das-palmeiras-i', 'V1-D-528942'),
  (NULL::uuid, 'Jardim das Palmeiras II', 'jardim-das-palmeiras-ii', 'V1-D-528943'),
  (NULL::uuid, 'Jardim dos Pinheiros', 'jardim-dos-pinheiros', 'V1-D-534124'),
  (NULL::uuid, 'Jardim dos Ypês', 'jardim-dos-ypes', 'V1-D-550658'),
  (NULL::uuid, 'Loteamento Bandeirantes', 'loteamento-bandeirantes', 'V1-D-528957'),
  (NULL::uuid, 'Loteamento José Marin Cruz', 'loteamento-jose-marin-cruz', 'V1-D-528958'),
  (NULL::uuid, 'Loteamento Nova Boa Vista', 'loteamento-nova-boa-vista', 'V1-D-528959'),
  (NULL::uuid, 'Loteamento Residencial Jardim Santa Paula', 'loteamento-residencial-jardim-santa-paula', 'V1-D-528960'),
  (NULL::uuid, 'Loteamento São Vicente de Paula', 'loteamento-sao-vicente-de-paula', 'V1-D-550331'),
  (NULL::uuid, 'Marão', 'marao', 'V1-D-528961'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-550449'),
  (NULL::uuid, 'Park Residencial Colinas', 'park-residencial-colinas', 'V1-D-550233'),
  (NULL::uuid, 'Parque Brasília', 'parque-brasilia', 'V1-D-528962'),
  (NULL::uuid, 'Parque Guarani', 'parque-guarani', 'V1-D-528966'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-528967'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-528968'),
  (NULL::uuid, 'Parque Oito de Agosto', 'parque-oito-de-agosto', 'V1-D-528969'),
  (NULL::uuid, 'Parque Residencial Friozi', 'parque-residencial-friozi', 'V1-D-528971'),
  (NULL::uuid, 'Parque Residencial Santa Amélia', 'parque-residencial-santa-amelia', 'V1-D-528973'),
  (NULL::uuid, 'Parque Residencial do Lago', 'parque-residencial-do-lago', 'V1-D-528970'),
  (NULL::uuid, 'Parque Rio Vermelho', 'parque-rio-vermelho', 'V1-D-528974'),
  (NULL::uuid, 'Parque Roselândia', 'parque-roselandia', 'V1-D-528975'),
  (NULL::uuid, 'Parque Santa Felícia', 'parque-santa-felicia', 'V1-D-528976'),
  (NULL::uuid, 'Parque das Brisas', 'parque-das-brisas', 'V1-D-528963'),
  (NULL::uuid, 'Parque das Nações', 'parque-das-nacoes', 'V1-D-528964'),
  (NULL::uuid, 'Patrimônio Novo', 'patrimonio-novo', 'V1-D-528977'),
  (NULL::uuid, 'Patrimônio Velho', 'patrimonio-velho', 'V1-D-528978'),
  (NULL::uuid, 'Pozzobon', 'pozzobon', 'V1-D-528980'),
  (NULL::uuid, 'Propovo', 'propovo', 'V1-D-528981'),
  (NULL::uuid, 'Pólo Comercial e Industrial de Votuporanga', 'polo-comercial-e-industrial-de-votuporanga', 'V1-D-528979'),
  (NULL::uuid, 'Recanto dos Esportes', 'recanto-dos-esportes', 'V1-D-528982'),
  (NULL::uuid, 'Residencial Bortoloti', 'residencial-bortoloti', 'V1-D-549724'),
  (NULL::uuid, 'Residencial Esther', 'residencial-esther', 'V1-D-550167'),
  (NULL::uuid, 'Residencial Jardins Athenas', 'residencial-jardins-athenas', 'V1-D-554670'),
  (NULL::uuid, 'Residencial Parque Saúde', 'residencial-parque-saude', 'V1-D-550447'),
  (NULL::uuid, 'San Remo', 'san-remo', 'V1-D-528983'),
  (NULL::uuid, 'Santa Eliza', 'santa-eliza', 'V1-D-528984'),
  (NULL::uuid, 'Santa Luzia', 'santa-luzia', 'V1-D-528985'),
  (NULL::uuid, 'São Cosme', 'sao-cosme', 'V1-D-528986'),
  (NULL::uuid, 'São Damião', 'sao-damiao', 'V1-D-528987'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-528988'),
  (NULL::uuid, 'V Distrito Industrial Alcides Alves da Silva', 'v-distrito-industrial-alcides-alves-da-silva', 'V1-D-533328'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-528989'),
  (NULL::uuid, 'Vila América', 'vila-america', 'V1-D-528990'),
  (NULL::uuid, 'Vila Anna', 'vila-anna', 'V1-D-550332'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-554722'),
  (NULL::uuid, 'Vila Budin', 'vila-budin', 'V1-D-528991'),
  (NULL::uuid, 'Vila Comercial Ramalho Mota', 'vila-comercial-ramalho-mota', 'V1-D-554720'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-528992'),
  (NULL::uuid, 'Vila Hercília', 'vila-hercilia', 'V1-D-528994'),
  (NULL::uuid, 'Vila Lupo', 'vila-lupo', 'V1-D-550444'),
  (NULL::uuid, 'Vila Marim', 'vila-marim', 'V1-D-528995'),
  (NULL::uuid, 'Vila Muniz', 'vila-muniz', 'V1-D-528996'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-534103'),
  (NULL::uuid, 'Vila Paes', 'vila-paes', 'V1-D-528997'),
  (NULL::uuid, 'Vila Recanto das Águas', 'vila-recanto-das-aguas', 'V1-D-554723'),
  (NULL::uuid, 'Vila Residencial Morini', 'vila-residencial-morini', 'V1-D-550450'),
  (NULL::uuid, 'Vila Residencial Orlando Nogueira Cardoso', 'vila-residencial-orlando-nogueira-cardoso', 'V1-D-554721'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-528998'),
  (NULL::uuid, 'Villágio San Remo', 'villagio-san-remo', 'V1-D-550445'),
  (NULL::uuid, 'Votuporanga I', 'votuporanga-i', 'V1-D-534102')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3557105
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Zacarias/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Zacarias', 'SP', 'zacarias', 'V1-C-109790', 3557154, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-537678')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3557154
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Chavantes/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Chavantes', 'SP', 'chavantes', 'V1-C-109062', 3557204, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-535833')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3557204
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Estiva Gerbi/SP
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Estiva Gerbi', 'SP', 'estiva-gerbi', 'V1-C-109126', 3557303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536783')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 3557303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

