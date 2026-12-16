-- GERADO por scripts/build-portal-catalog.ts --locations. Idempotente.

-- Abatiá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Abatiá', 'PR', 'abatia', 'V1-C-105731', 4100103, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532475')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100103
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Adrianópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Adrianópolis', 'PR', 'adrianopolis', 'V1-C-105735', 4100202, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532474'),
  (NULL::uuid, 'Vila Mota', 'vila-mota', 'V1-D-548813')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100202
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Agudos do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Agudos do Sul', 'PR', 'agudos-do-sul', 'V1-C-105743', 4100301, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532476'),
  (NULL::uuid, 'Lavras', 'lavras', 'V1-D-541938'),
  (NULL::uuid, 'Leão', 'leao', 'V1-D-541939'),
  (NULL::uuid, 'Pavão', 'pavao', 'V1-D-499348'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-493662')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100301
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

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

-- Altamira do Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Altamira do Paraná', 'PR', 'altamira-do-parana', 'V1-C-105747', 4100459, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532477')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100459
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Altônia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Altônia', 'PR', 'altonia', 'V1-C-105761', 4100509, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532478')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100509
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alto Paraná/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alto Paraná', 'PR', 'alto-parana', 'V1-C-105755', 4100608, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531143')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100608
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alto Piquiri/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alto Piquiri', 'PR', 'alto-piquiri', 'V1-C-105756', 4100707, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531776')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100707
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Alvorada do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Alvorada do Sul', 'PR', 'alvorada-do-sul', 'V1-C-105763', 4100806, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532479'),
  (NULL::uuid, 'Condomínio Riviera do Poente', 'condominio-riviera-do-poente', 'V1-D-492776')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100806
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Amaporã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Amaporã', 'PR', 'amapora', 'V1-C-105764', 4100905, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532480')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4100905
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ampére/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ampére', 'PR', 'ampere', 'V1-C-105766', 4101002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532481')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Anahy/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Anahy', 'PR', 'anahy', 'V1-C-105767', 4101051, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533203')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101051
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Andirá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Andirá', 'PR', 'andira', 'V1-C-105768', 4101101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532482')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ângulo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ângulo', 'PR', 'angulo', 'V1-C-105771', 4101150, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532483')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101150
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Antonina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Antonina', 'PR', 'antonina', 'V1-C-105774', 4101200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro Alto', 'bairro-alto', 'V1-D-551373'),
  (NULL::uuid, 'Barigui', 'barigui', 'V1-D-551374'),
  (NULL::uuid, 'Batel', 'batel', 'V1-D-491202'),
  (NULL::uuid, 'Braço da Figueira', 'braco-da-figueira', 'V1-D-493109'),
  (NULL::uuid, 'Cachoeira', 'cachoeira', 'V1-D-495349'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532469'),
  (NULL::uuid, 'Faisqueira', 'faisqueira', 'V1-D-495402'),
  (NULL::uuid, 'Itapema', 'itapema', 'V1-D-491201'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-491200'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-491199'),
  (NULL::uuid, 'Ponta da Pita', 'ponta-da-pita', 'V1-D-551375'),
  (NULL::uuid, 'Rio do Cedro', 'rio-do-cedro', 'V1-D-551376'),
  (NULL::uuid, 'Rio do Nunes', 'rio-do-nunes', 'V1-D-491167'),
  (NULL::uuid, 'Saiva', 'saiva', 'V1-D-491198'),
  (NULL::uuid, 'Tucunduva', 'tucunduva', 'V1-D-491197')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Antônio Olinto/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Antônio Olinto', 'PR', 'antonio-olinto', 'V1-C-105776', 4101309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Butiá', 'butia', 'V1-D-541454'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532484'),
  (NULL::uuid, 'Imbuial', 'imbuial', 'V1-D-541458'),
  (NULL::uuid, 'Lagoa da Cruz', 'lagoa-da-cruz', 'V1-D-541457'),
  (NULL::uuid, 'Lavador', 'lavador', 'V1-D-548810'),
  (NULL::uuid, 'Água Amarela de Baixo', 'agua-amarela-de-baixo', 'V1-D-541455'),
  (NULL::uuid, 'Água Amarela de Cima', 'agua-amarela-de-cima', 'V1-D-541456')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Apucarana/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Apucarana', 'PR', 'apucarana', 'V1-C-105780', 4101408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra Funda', 'barra-funda', 'V1-D-507710'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-507711'),
  (NULL::uuid, 'Chácara Mate Amargo', 'chacara-mate-amargo', 'V1-D-529394'),
  (NULL::uuid, 'Cidade do Trabalho - IBC', 'cidade-do-trabalho-ibc', 'V1-D-548898'),
  (NULL::uuid, 'Colônia dos Novos Produtores', 'colonia-dos-novos-produtores', 'V1-D-507712'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-507714'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-507716'),
  (NULL::uuid, 'Jardim Albino Biachi', 'jardim-albino-biachi', 'V1-D-507717'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-507718'),
  (NULL::uuid, 'Jardim Amizade', 'jardim-amizade', 'V1-D-548899'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-507719'),
  (NULL::uuid, 'Jardim Apucarana', 'jardim-apucarana', 'V1-D-507721'),
  (NULL::uuid, 'Jardim Aviação', 'jardim-aviacao', 'V1-D-529395'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-507722'),
  (NULL::uuid, 'Jardim Catuaí', 'jardim-catuai', 'V1-D-529490'),
  (NULL::uuid, 'Jardim Catuaí II', 'jardim-catuai-ii', 'V1-D-529491'),
  (NULL::uuid, 'Jardim Catuaí III', 'jardim-catuai-iii', 'V1-D-529396'),
  (NULL::uuid, 'Jardim Celmira', 'jardim-celmira', 'V1-D-507725'),
  (NULL::uuid, 'Jardim Cidade Alta', 'jardim-cidade-alta', 'V1-D-507726'),
  (NULL::uuid, 'Jardim Colonial II', 'jardim-colonial-ii', 'V1-D-529397'),
  (NULL::uuid, 'Jardim Curitiba', 'jardim-curitiba', 'V1-D-554842'),
  (NULL::uuid, 'Jardim Diamantina', 'jardim-diamantina', 'V1-D-507732'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-507734'),
  (NULL::uuid, 'Jardim Espanha', 'jardim-espanha', 'V1-D-529399'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-507736'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-507737'),
  (NULL::uuid, 'Jardim Figueira', 'jardim-figueira', 'V1-D-507738'),
  (NULL::uuid, 'Jardim Flamingos', 'jardim-flamingos', 'V1-D-507739'),
  (NULL::uuid, 'Jardim Guanabara', 'jardim-guanabara', 'V1-D-507742'),
  (NULL::uuid, 'Jardim Guarujá', 'jardim-guaruja', 'V1-D-507743'),
  (NULL::uuid, 'Jardim Iguatemi', 'jardim-iguatemi', 'V1-D-507745'),
  (NULL::uuid, 'Jardim Independência', 'jardim-independencia', 'V1-D-507746'),
  (NULL::uuid, 'Jardim Kiri', 'jardim-kiri', 'V1-D-507747'),
  (NULL::uuid, 'Jardim Laranjeiras', 'jardim-laranjeiras', 'V1-D-507748'),
  (NULL::uuid, 'Jardim Marabá', 'jardim-maraba', 'V1-D-507749'),
  (NULL::uuid, 'Jardim Marissol', 'jardim-marissol', 'V1-D-529414'),
  (NULL::uuid, 'Jardim Marissol II', 'jardim-marissol-ii', 'V1-D-529415'),
  (NULL::uuid, 'Jardim Menegazzo', 'jardim-menegazzo', 'V1-D-507751'),
  (NULL::uuid, 'Jardim Monções', 'jardim-moncoes', 'V1-D-507752'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-507753'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-507754'),
  (NULL::uuid, 'Jardim Ouro Verde', 'jardim-ouro-verde', 'V1-D-507757'),
  (NULL::uuid, 'Jardim Paineiras I', 'jardim-paineiras-i', 'V1-D-529417'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-507758'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-507760'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-529416'),
  (NULL::uuid, 'Jardim Ponta Grossa', 'jardim-ponta-grossa', 'V1-D-507761'),
  (NULL::uuid, 'Jardim Portal do Lago', 'jardim-portal-do-lago', 'V1-D-529418'),
  (NULL::uuid, 'Jardim Presidente Kennedy', 'jardim-presidente-kennedy', 'V1-D-507762'),
  (NULL::uuid, 'Jardim Recanto dos Palmares', 'jardim-recanto-dos-palmares', 'V1-D-507763'),
  (NULL::uuid, 'Jardim Residencial Franca', 'jardim-residencial-franca', 'V1-D-548895'),
  (NULL::uuid, 'Jardim Residencial Garcia', 'jardim-residencial-garcia', 'V1-D-529419'),
  (NULL::uuid, 'Jardim Santiago', 'jardim-santiago', 'V1-D-548901'),
  (NULL::uuid, 'Jardim Santos Dumont I', 'jardim-santos-dumont-i', 'V1-D-529420'),
  (NULL::uuid, 'Jardim Santos Dumont III', 'jardim-santos-dumont-iii', 'V1-D-529421'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-507765'),
  (NULL::uuid, 'Jardim Tarobá', 'jardim-taroba', 'V1-D-507766'),
  (NULL::uuid, 'Jardim Tibagi', 'jardim-tibagi', 'V1-D-507767'),
  (NULL::uuid, 'Jardim Trabalhista', 'jardim-trabalhista', 'V1-D-507768'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-507769'),
  (NULL::uuid, 'Jardim das Flores I', 'jardim-das-flores-i', 'V1-D-507728'),
  (NULL::uuid, 'Jardim das Flores II', 'jardim-das-flores-ii', 'V1-D-507729'),
  (NULL::uuid, 'Jardim das Flores III', 'jardim-das-flores-iii', 'V1-D-507730'),
  (NULL::uuid, 'Jardim das Flores V', 'jardim-das-flores-v', 'V1-D-529398'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-507731'),
  (NULL::uuid, 'Lago Jaboti', 'lago-jaboti', 'V1-D-507771'),
  (NULL::uuid, 'Loteamento Belvedere', 'loteamento-belvedere', 'V1-D-507772'),
  (NULL::uuid, 'Loteamento Biguaçu', 'loteamento-biguacu', 'V1-D-507773'),
  (NULL::uuid, 'Loteamento Central', 'loteamento-central', 'V1-D-507774'),
  (NULL::uuid, 'Loteamento Domício Scaramello', 'loteamento-domicio-scaramello', 'V1-D-507775'),
  (NULL::uuid, 'Loteamento Jardim Gramados', 'loteamento-jardim-gramados', 'V1-D-529422'),
  (NULL::uuid, 'Loteamento Jardim Por do Sol', 'loteamento-jardim-por-do-sol', 'V1-D-529423'),
  (NULL::uuid, 'Loteamento Monte Belo', 'loteamento-monte-belo', 'V1-D-555822'),
  (NULL::uuid, 'Loteamento Recanto do Lago II', 'loteamento-recanto-do-lago-ii', 'V1-D-555828'),
  (NULL::uuid, 'Loteamento Residencial Cazarin', 'loteamento-residencial-cazarin', 'V1-D-529425'),
  (NULL::uuid, 'Loteamento Residencial Cidade Educação', 'loteamento-residencial-cidade-educacao', 'V1-D-554843'),
  (NULL::uuid, 'Loteamento Residencial Miguel Sochacki', 'loteamento-residencial-miguel-sochacki', 'V1-D-529426'),
  (NULL::uuid, 'Loteamento Residencial Ouro Fino', 'loteamento-residencial-ouro-fino', 'V1-D-555367'),
  (NULL::uuid, 'Loteamento Residencial Parque da Raposa II', 'loteamento-residencial-parque-da-raposa-ii', 'V1-D-529427'),
  (NULL::uuid, 'Loteamento Residencial Tami', 'loteamento-residencial-tami', 'V1-D-529428'),
  (NULL::uuid, 'Loteamento Residencial Uirapuru', 'loteamento-residencial-uirapuru', 'V1-D-555826'),
  (NULL::uuid, 'Loteamento Residencial das Grevilhas', 'loteamento-residencial-das-grevilhas', 'V1-D-555827'),
  (NULL::uuid, 'Loteamento Sanches dos Santos', 'loteamento-sanches-dos-santos', 'V1-D-529429'),
  (NULL::uuid, 'Loteamento Santa Cândida', 'loteamento-santa-candida', 'V1-D-507779'),
  (NULL::uuid, 'Loteamento Santa Maria', 'loteamento-santa-maria', 'V1-D-507781'),
  (NULL::uuid, 'Loteamento Sol Nascente', 'loteamento-sol-nascente', 'V1-D-529432'),
  (NULL::uuid, 'Loteamento São Geraldo', 'loteamento-sao-geraldo', 'V1-D-507783'),
  (NULL::uuid, 'Loteamento São Sebastião', 'loteamento-sao-sebastiao', 'V1-D-507785'),
  (NULL::uuid, 'Loteamento Vila das Paineiras', 'loteamento-vila-das-paineiras', 'V1-D-529435'),
  (NULL::uuid, 'Mutirão Projeto Bóia Fria', 'mutirao-projeto-boia-fria', 'V1-D-507786'),
  (NULL::uuid, 'Núcleo Habitacional Adriano Correia', 'nucleo-habitacional-adriano-correia', 'V1-D-507788'),
  (NULL::uuid, 'Núcleo Habitacional Afonso Alves de Camargo', 'nucleo-habitacional-afonso-alves-de-camargo', 'V1-D-507789'),
  (NULL::uuid, 'Núcleo Habitacional Castelo Branco', 'nucleo-habitacional-castelo-branco', 'V1-D-507790'),
  (NULL::uuid, 'Núcleo Habitacional Colonial', 'nucleo-habitacional-colonial', 'V1-D-507791'),
  (NULL::uuid, 'Núcleo Habitacional Djalma Mendes de Oliveira', 'nucleo-habitacional-djalma-mendes-de-oliveira', 'V1-D-529436'),
  (NULL::uuid, 'Núcleo Habitacional Dom Romeu Alberti', 'nucleo-habitacional-dom-romeu-alberti', 'V1-D-507794'),
  (NULL::uuid, 'Núcleo Habitacional Heitor S Pinheiro', 'nucleo-habitacional-heitor-s-pinheiro', 'V1-D-507795'),
  (NULL::uuid, 'Núcleo Habitacional José Mercadante', 'nucleo-habitacional-jose-mercadante', 'V1-D-507797'),
  (NULL::uuid, 'Núcleo Habitacional João Goulart', 'nucleo-habitacional-joao-goulart', 'V1-D-507796'),
  (NULL::uuid, 'Núcleo Habitacional Marcos Freire', 'nucleo-habitacional-marcos-freire', 'V1-D-507799'),
  (NULL::uuid, 'Núcleo Habitacional Mathias Hoffman', 'nucleo-habitacional-mathias-hoffman', 'V1-D-529438'),
  (NULL::uuid, 'Núcleo Habitacional Michel Soni', 'nucleo-habitacional-michel-soni', 'V1-D-507800'),
  (NULL::uuid, 'Núcleo Habitacional Nossa Senhora Aparecida', 'nucleo-habitacional-nossa-senhora-aparecida', 'V1-D-529437'),
  (NULL::uuid, 'Núcleo Habitacional Osmar G Freire', 'nucleo-habitacional-osmar-g-freire', 'V1-D-507802'),
  (NULL::uuid, 'Núcleo Habitacional Papa João Paulo I', 'nucleo-habitacional-papa-joao-paulo-i', 'V1-D-507803'),
  (NULL::uuid, 'Núcleo Habitacional Parigot de Souza', 'nucleo-habitacional-parigot-de-souza', 'V1-D-507804'),
  (NULL::uuid, 'Núcleo Habitacional Tancredo Neves', 'nucleo-habitacional-tancredo-neves', 'V1-D-507805'),
  (NULL::uuid, 'Núcleo Habitacional Vale Verde', 'nucleo-habitacional-vale-verde', 'V1-D-507806'),
  (NULL::uuid, 'Núcleo Habitacional da Fraternidade', 'nucleo-habitacional-da-fraternidade', 'V1-D-507792'),
  (NULL::uuid, 'Núcleo Habitacional das Indústrias', 'nucleo-habitacional-das-industrias', 'V1-D-507793'),
  (NULL::uuid, 'Parque Bela Vista', 'parque-bela-vista', 'V1-D-507808'),
  (NULL::uuid, 'Parque Industrial Zona Norte', 'parque-industrial-zona-norte', 'V1-D-507812'),
  (NULL::uuid, 'Parque Industrial Zona Oeste', 'parque-industrial-zona-oeste', 'V1-D-529439'),
  (NULL::uuid, 'Parque Industrial Zona Oeste II', 'parque-industrial-zona-oeste-ii', 'V1-D-530182'),
  (NULL::uuid, 'Parque Industrial Zona Sul', 'parque-industrial-zona-sul', 'V1-D-507813'),
  (NULL::uuid, 'Parque Residencial Milani', 'parque-residencial-milani', 'V1-D-507814'),
  (NULL::uuid, 'Parque de Exposições', 'parque-de-exposicoes', 'V1-D-507810'),
  (NULL::uuid, 'Recanto Bom Retiro', 'recanto-bom-retiro', 'V1-D-529441'),
  (NULL::uuid, 'Recanto Estoril', 'recanto-estoril', 'V1-D-507817'),
  (NULL::uuid, 'Recanto Mundo Novo', 'recanto-mundo-novo', 'V1-D-507818'),
  (NULL::uuid, 'Recanto Residencial Ana Luísa', 'recanto-residencial-ana-luisa', 'V1-D-554853'),
  (NULL::uuid, 'Recanto das Araras', 'recanto-das-araras', 'V1-D-507816'),
  (NULL::uuid, 'Recanto das Águas', 'recanto-das-aguas', 'V1-D-554845'),
  (NULL::uuid, 'Residencial Araucária', 'residencial-araucaria', 'V1-D-554682'),
  (NULL::uuid, 'Residencial Casa Grande', 'residencial-casa-grande', 'V1-D-555823'),
  (NULL::uuid, 'Residencial Interlagos', 'residencial-interlagos', 'V1-D-548896'),
  (NULL::uuid, 'Residencial Itália', 'residencial-italia', 'V1-D-548897'),
  (NULL::uuid, 'Residencial Jaboti', 'residencial-jaboti', 'V1-D-507819'),
  (NULL::uuid, 'Residencial Parque da Raposa', 'residencial-parque-da-raposa', 'V1-D-529443'),
  (NULL::uuid, 'Residencial Parque da Raposa III', 'residencial-parque-da-raposa-iii', 'V1-D-548900'),
  (NULL::uuid, 'Residêncial Joaquim Vicente de Castro', 'residencial-joaquim-vicente-de-castro', 'V1-D-554847'),
  (NULL::uuid, 'Solar de Toscana', 'solar-de-toscana', 'V1-D-554852'),
  (NULL::uuid, 'Vila Agari', 'vila-agari', 'V1-D-507820'),
  (NULL::uuid, 'Vila Andrea', 'vila-andrea', 'V1-D-507823'),
  (NULL::uuid, 'Vila Apucaraninha', 'vila-apucaraninha', 'V1-D-507824'),
  (NULL::uuid, 'Vila Boa Vista', 'vila-boa-vista', 'V1-D-507827'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-507829'),
  (NULL::uuid, 'Vila Bruna', 'vila-bruna', 'V1-D-507830'),
  (NULL::uuid, 'Vila Country Club', 'vila-country-club', 'V1-D-507834'),
  (NULL::uuid, 'Vila Feliz', 'vila-feliz', 'V1-D-507841'),
  (NULL::uuid, 'Vila Flamboyant', 'vila-flamboyant', 'V1-D-507842'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-507843'),
  (NULL::uuid, 'Vila Franko', 'vila-franko', 'V1-D-507844'),
  (NULL::uuid, 'Vila Isabel', 'vila-isabel', 'V1-D-507847'),
  (NULL::uuid, 'Vila Ivone', 'vila-ivone', 'V1-D-507848'),
  (NULL::uuid, 'Vila Martins', 'vila-martins', 'V1-D-507853'),
  (NULL::uuid, 'Vila Minas Gerais', 'vila-minas-gerais', 'V1-D-529445'),
  (NULL::uuid, 'Vila Monte Castelo', 'vila-monte-castelo', 'V1-D-507854'),
  (NULL::uuid, 'Vila Nossa Senhora da Aparecida', 'vila-nossa-senhora-da-aparecida', 'V1-D-507857'),
  (NULL::uuid, 'Vila Nossa Senhora da Conceição', 'vila-nossa-senhora-da-conceicao', 'V1-D-507858'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-507859'),
  (NULL::uuid, 'Vila Nova II', 'vila-nova-ii', 'V1-D-529446'),
  (NULL::uuid, 'Vila Operária 1', 'vila-operaria-1', 'V1-D-507862'),
  (NULL::uuid, 'Vila Operária 2', 'vila-operaria-2', 'V1-D-507863'),
  (NULL::uuid, 'Vila Operária Stabile', 'vila-operaria-stabile', 'V1-D-507861'),
  (NULL::uuid, 'Vila Presidente Getulio Vargas', 'vila-presidente-getulio-vargas', 'V1-D-507867'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-507869'),
  (NULL::uuid, 'Vila Residencial Isabela', 'vila-residencial-isabela', 'V1-D-529444'),
  (NULL::uuid, 'Vila Residencial Isabela II', 'vila-residencial-isabela-ii', 'V1-D-548902'),
  (NULL::uuid, 'Vila Residencial Malibu', 'vila-residencial-malibu', 'V1-D-507870'),
  (NULL::uuid, 'Vila Rural Nova Ukrania', 'vila-rural-nova-ukrania', 'V1-D-529451'),
  (NULL::uuid, 'Vila Santa Helena', 'vila-santa-helena', 'V1-D-507875'),
  (NULL::uuid, 'Vila Santa Lorena', 'vila-santa-lorena', 'V1-D-507876'),
  (NULL::uuid, 'Vila Santa Rosa', 'vila-santa-rosa', 'V1-D-507878'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-507879'),
  (NULL::uuid, 'Vila Shangri-La', 'vila-shangri-la', 'V1-D-507893'),
  (NULL::uuid, 'Vila Social', 'vila-social', 'V1-D-507894'),
  (NULL::uuid, 'Vila São Carlos', 'vila-sao-carlos', 'V1-D-507884'),
  (NULL::uuid, 'Vila São Francisco', 'vila-sao-francisco', 'V1-D-507885'),
  (NULL::uuid, 'Vila São Jerônimo', 'vila-sao-jeronimo', 'V1-D-507886'),
  (NULL::uuid, 'Vila São Jorge', 'vila-sao-jorge', 'V1-D-507887'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-507888'),
  (NULL::uuid, 'Vila São José Bassa', 'vila-sao-jose-bassa', 'V1-D-507889'),
  (NULL::uuid, 'Vila São Miguel', 'vila-sao-miguel', 'V1-D-507891'),
  (NULL::uuid, 'Vila São Paulo', 'vila-sao-paulo', 'V1-D-507892'),
  (NULL::uuid, 'Vila Vera Cruz', 'vila-vera-cruz', 'V1-D-507898'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-507899'),
  (NULL::uuid, 'Vila Vitória Régia', 'vila-vitoria-regia', 'V1-D-507900'),
  (NULL::uuid, 'Vila das Lebres', 'vila-das-lebres', 'V1-D-507836'),
  (NULL::uuid, 'Vila do Colégio', 'vila-do-colegio', 'V1-D-507837'),
  (NULL::uuid, 'Vilage de Roma', 'vilage-de-roma', 'V1-D-555151')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arapongas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arapongas', 'PR', 'arapongas', 'V1-C-105783', 4101507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aricanduva', 'aricanduva', 'V1-D-507902'),
  (NULL::uuid, 'Campinho', 'campinho', 'V1-D-554812'),
  (NULL::uuid, 'Casa Família Arapongas I', 'casa-familia-arapongas-i', 'V1-D-507904'),
  (NULL::uuid, 'Casa Família Arapongas II', 'casa-familia-arapongas-ii', 'V1-D-507905'),
  (NULL::uuid, 'Casa Família Arapongas IV', 'casa-familia-arapongas-iv', 'V1-D-507906'),
  (NULL::uuid, 'Casa da Família', 'casa-da-familia', 'V1-D-507903'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-507908'),
  (NULL::uuid, 'Condomínio Residencial Italian Ville', 'condominio-residencial-italian-ville', 'V1-D-537970'),
  (NULL::uuid, 'Conjunto Centauro', 'conjunto-centauro', 'V1-D-507910'),
  (NULL::uuid, 'Conjunto Del Condor', 'conjunto-del-condor', 'V1-D-507911'),
  (NULL::uuid, 'Conjunto Flamingos', 'conjunto-flamingos', 'V1-D-507912'),
  (NULL::uuid, 'Conjunto Flamingos III', 'conjunto-flamingos-iii', 'V1-D-507913'),
  (NULL::uuid, 'Conjunto Novo Centauro', 'conjunto-novo-centauro', 'V1-D-507917'),
  (NULL::uuid, 'Conjunto Padre Bernardo Merckel', 'conjunto-padre-bernardo-merckel', 'V1-D-507918'),
  (NULL::uuid, 'Conjunto Padre Chico', 'conjunto-padre-chico', 'V1-D-507919'),
  (NULL::uuid, 'Conjunto Palmares', 'conjunto-palmares', 'V1-D-507920'),
  (NULL::uuid, 'Conjunto Tropical', 'conjunto-tropical', 'V1-D-507923'),
  (NULL::uuid, 'Conjunto Ulisses Guimarães', 'conjunto-ulisses-guimaraes', 'V1-D-507924'),
  (NULL::uuid, 'Conjunto Águias', 'conjunto-aguias', 'V1-D-507909'),
  (NULL::uuid, 'Gleba Arapongas', 'gleba-arapongas', 'V1-D-507925'),
  (NULL::uuid, 'Gleba Ribeirão Bandeirantes do Norte', 'gleba-ribeirao-bandeirantes-do-norte', 'V1-D-554709'),
  (NULL::uuid, 'Golden Garden Residence Condomínio', 'golden-garden-residence-condominio', 'V1-D-554460'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-507926'),
  (NULL::uuid, 'Jardim Alto da Boa Vista', 'jardim-alto-da-boa-vista', 'V1-D-537968'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-507978'),
  (NULL::uuid, 'Jardim Arapongas', 'jardim-arapongas', 'V1-D-543640'),
  (NULL::uuid, 'Jardim Astúrias', 'jardim-asturias', 'V1-D-507927'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-507928'),
  (NULL::uuid, 'Jardim Baroneza', 'jardim-baroneza', 'V1-D-507929'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-507930'),
  (NULL::uuid, 'Jardim Bononi', 'jardim-bononi', 'V1-D-507932'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-554461'),
  (NULL::uuid, 'Jardim Caravelle', 'jardim-caravelle', 'V1-D-507933'),
  (NULL::uuid, 'Jardim Casa Grande', 'jardim-casa-grande', 'V1-D-548852'),
  (NULL::uuid, 'Jardim Casa Grande II', 'jardim-casa-grande-ii', 'V1-D-554463'),
  (NULL::uuid, 'Jardim Columbia II', 'jardim-columbia-ii', 'V1-D-507935'),
  (NULL::uuid, 'Jardim Colúmbia I', 'jardim-columbia-i', 'V1-D-507934'),
  (NULL::uuid, 'Jardim Colúmbia III', 'jardim-columbia-iii', 'V1-D-507936'),
  (NULL::uuid, 'Jardim Colúmbia IV', 'jardim-columbia-iv', 'V1-D-507937'),
  (NULL::uuid, 'Jardim Coroados', 'jardim-coroados', 'V1-D-507938'),
  (NULL::uuid, 'Jardim Cultura', 'jardim-cultura', 'V1-D-507939'),
  (NULL::uuid, 'Jardim Dona Martinha', 'jardim-dona-martinha', 'V1-D-537971'),
  (NULL::uuid, 'Jardim Dona Pina', 'jardim-dona-pina', 'V1-D-537969'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-507944'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-507945'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-507946'),
  (NULL::uuid, 'Jardim Império', 'jardim-imperio', 'V1-D-507947'),
  (NULL::uuid, 'Jardim Interlagos', 'jardim-interlagos', 'V1-D-554811'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-507948'),
  (NULL::uuid, 'Jardim Lorena', 'jardim-lorena', 'V1-D-507949'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-507951'),
  (NULL::uuid, 'Jardim Monte Carlo II', 'jardim-monte-carlo-ii', 'V1-D-507952'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-507953'),
  (NULL::uuid, 'Jardim Morumbi II', 'jardim-morumbi-ii', 'V1-D-554462'),
  (NULL::uuid, 'Jardim Mônaco', 'jardim-monaco', 'V1-D-537973'),
  (NULL::uuid, 'Jardim Nova Baroneza', 'jardim-nova-baroneza', 'V1-D-507954'),
  (NULL::uuid, 'Jardim Novo Centauro III', 'jardim-novo-centauro-iii', 'V1-D-554467'),
  (NULL::uuid, 'Jardim Novo Flamingos', 'jardim-novo-flamingos', 'V1-D-537972'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-548850'),
  (NULL::uuid, 'Jardim Novo Imperial', 'jardim-novo-imperial', 'V1-D-537975'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-548853'),
  (NULL::uuid, 'Jardim Palotino', 'jardim-palotino', 'V1-D-537966'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-507956'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-554849'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-507957'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-554822'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-507958'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-543644'),
  (NULL::uuid, 'Jardim Portal das Flores', 'jardim-portal-das-flores', 'V1-D-507959'),
  (NULL::uuid, 'Jardim Portal das Flores II', 'jardim-portal-das-flores-ii', 'V1-D-554464'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-507960'),
  (NULL::uuid, 'Jardim San Pablo', 'jardim-san-pablo', 'V1-D-543643'),
  (NULL::uuid, 'Jardim San Rafael', 'jardim-san-rafael', 'V1-D-507965'),
  (NULL::uuid, 'Jardim San Rafael II', 'jardim-san-rafael-ii', 'V1-D-537967'),
  (NULL::uuid, 'Jardim San Rafael III', 'jardim-san-rafael-iii', 'V1-D-543642'),
  (NULL::uuid, 'Jardim San Rafael IV', 'jardim-san-rafael-iv', 'V1-D-551988'),
  (NULL::uuid, 'Jardim Santa Alice', 'jardim-santa-alice', 'V1-D-548848'),
  (NULL::uuid, 'Jardim Santa Ana', 'jardim-santa-ana', 'V1-D-507961'),
  (NULL::uuid, 'Jardim Santa Efigênia', 'jardim-santa-efigenia', 'V1-D-548851'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-507962'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-534986'),
  (NULL::uuid, 'Jardim São Carlos', 'jardim-sao-carlos', 'V1-D-507963'),
  (NULL::uuid, 'Jardim São Cristóvão', 'jardim-sao-cristovao', 'V1-D-507964'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-507966'),
  (NULL::uuid, 'Jardim Universidade', 'jardim-universidade', 'V1-D-543641'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-507967'),
  (NULL::uuid, 'Jardim Vale das Perobas', 'jardim-vale-das-perobas', 'V1-D-551989'),
  (NULL::uuid, 'Jardim Vale das Perobas II', 'jardim-vale-das-perobas-ii', 'V1-D-551990'),
  (NULL::uuid, 'Jardim do Café', 'jardim-do-cafe', 'V1-D-507940'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-507941'),
  (NULL::uuid, 'Jardim do Sol', 'jardim-do-sol', 'V1-D-507942'),
  (NULL::uuid, 'Jardim dos Pássaros', 'jardim-dos-passaros', 'V1-D-507943'),
  (NULL::uuid, 'Morro Alto da Boa Vista', 'morro-alto-da-boa-vista', 'V1-D-507931'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-507968'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-507969'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-507970'),
  (NULL::uuid, 'Parque Industrial III', 'parque-industrial-iii', 'V1-D-507971'),
  (NULL::uuid, 'Parque Industrial IV', 'parque-industrial-iv', 'V1-D-507972'),
  (NULL::uuid, 'Parque Industrial São Paulo', 'parque-industrial-sao-paulo', 'V1-D-548849'),
  (NULL::uuid, 'Parque Industrial V', 'parque-industrial-v', 'V1-D-507973'),
  (NULL::uuid, 'Parque Industrial VI', 'parque-industrial-vi', 'V1-D-507974'),
  (NULL::uuid, 'Parque Monterrey', 'parque-monterrey', 'V1-D-498926'),
  (NULL::uuid, 'Parque Pioneiro Wielewik', 'parque-pioneiro-wielewik', 'V1-D-543639'),
  (NULL::uuid, 'Parque Siomara', 'parque-siomara', 'V1-D-507975'),
  (NULL::uuid, 'Parque Veneza', 'parque-veneza', 'V1-D-507976'),
  (NULL::uuid, 'Residencial Araucárias', 'residencial-araucarias', 'V1-D-551991'),
  (NULL::uuid, 'Residencial Araucárias I', 'residencial-araucarias-i', 'V1-D-554465'),
  (NULL::uuid, 'Residencial Bella Morada', 'residencial-bella-morada', 'V1-D-554466'),
  (NULL::uuid, 'Residencial Tereza Morciani Bononi', 'residencial-tereza-morciani-bononi', 'V1-D-554468'),
  (NULL::uuid, 'Spazi Condomínio', 'spazi-condominio', 'V1-D-554850'),
  (NULL::uuid, 'Vila Aparecida', 'vila-aparecida', 'V1-D-507980'),
  (NULL::uuid, 'Vila Araponguinha', 'vila-araponguinha', 'V1-D-507981'),
  (NULL::uuid, 'Vila Aratimbo', 'vila-aratimbo', 'V1-D-507983'),
  (NULL::uuid, 'Vila Aymoré', 'vila-aymore', 'V1-D-507984'),
  (NULL::uuid, 'Vila Bernardes', 'vila-bernardes', 'V1-D-507985'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-507986'),
  (NULL::uuid, 'Vila Cascata', 'vila-cascata', 'V1-D-507987'),
  (NULL::uuid, 'Vila Castelo', 'vila-castelo', 'V1-D-507988'),
  (NULL::uuid, 'Vila Coelho', 'vila-coelho', 'V1-D-537974'),
  (NULL::uuid, 'Vila Conceição', 'vila-conceicao', 'V1-D-507991'),
  (NULL::uuid, 'Vila Dalva', 'vila-dalva', 'V1-D-507994'),
  (NULL::uuid, 'Vila Domingos', 'vila-domingos', 'V1-D-507996'),
  (NULL::uuid, 'Vila Edio', 'vila-edio', 'V1-D-507997'),
  (NULL::uuid, 'Vila Estrela', 'vila-estrela', 'V1-D-507999'),
  (NULL::uuid, 'Vila Evereste', 'vila-evereste', 'V1-D-508000'),
  (NULL::uuid, 'Vila Fortunato', 'vila-fortunato', 'V1-D-508002'),
  (NULL::uuid, 'Vila Iguaçu', 'vila-iguacu', 'V1-D-508007'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-508008'),
  (NULL::uuid, 'Vila Natal', 'vila-natal', 'V1-D-508016'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-508017'),
  (NULL::uuid, 'Vila Passos', 'vila-passos', 'V1-D-508019'),
  (NULL::uuid, 'Vila Paulo', 'vila-paulo', 'V1-D-508021'),
  (NULL::uuid, 'Vila Rugna', 'vila-rugna', 'V1-D-508026'),
  (NULL::uuid, 'Vila Sampaio', 'vila-sampaio', 'V1-D-508027'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-508035'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-508033'),
  (NULL::uuid, 'Vila São Lazaro', 'vila-sao-lazaro', 'V1-D-508036'),
  (NULL::uuid, 'Vila São Vicente', 'vila-sao-vicente', 'V1-D-508038'),
  (NULL::uuid, 'Vila Trinta e Três', 'vila-trinta-e-tres', 'V1-D-508042'),
  (NULL::uuid, 'Vila Triângulo', 'vila-triangulo', 'V1-D-508041'),
  (NULL::uuid, 'Vila Vicentini', 'vila-vicentini', 'V1-D-508044'),
  (NULL::uuid, 'Vila Zanin', 'vila-zanin', 'V1-D-508046')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arapoti/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arapoti', 'PR', 'arapoti', 'V1-C-105784', 4101606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532485'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492775')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Arapuã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Arapuã', 'PR', 'arapua', 'V1-C-105785', 4101655, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533321')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101655
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Araruna/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Araruna', 'PR', 'araruna', 'V1-C-105788', 4101705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532486')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101705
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

-- Ariranha do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ariranha do Ivaí', 'PR', 'ariranha-do-ivai', 'V1-C-105793', 4101853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533204')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Assaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Assaí', 'PR', 'assai', 'V1-C-105796', 4101903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532487')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4101903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Assis Chateaubriand/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Assis Chateaubriand', 'PR', 'assis-chateaubriand', 'V1-C-105797', 4102000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532488')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Astorga/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Astorga', 'PR', 'astorga', 'V1-C-105798', 4102109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532489')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Atalaia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Atalaia', 'PR', 'atalaia', 'V1-C-105799', 4102208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532490')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Balsa Nova/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Balsa Nova', 'PR', 'balsa-nova', 'V1-C-105804', 4102307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bugre', 'bugre', 'V1-D-499783'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532491'),
  (NULL::uuid, 'Jardim Serrinha', 'jardim-serrinha', 'V1-D-543496'),
  (NULL::uuid, 'Mineiro', 'mineiro', 'V1-D-494735'),
  (NULL::uuid, 'Rodeiozinho', 'rodeiozinho', 'V1-D-490810'),
  (NULL::uuid, 'Santo Antonio', 'santo-antonio', 'V1-D-549495'),
  (NULL::uuid, 'São Caetano', 'sao-caetano', 'V1-D-541449'),
  (NULL::uuid, 'São Luiz do Purunã', 'sao-luiz-do-puruna', 'V1-D-499745')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bandeirantes/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bandeirantes', 'PR', 'bandeirantes', 'V1-C-105805', 4102406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532492')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barbosa Ferraz/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barbosa Ferraz', 'PR', 'barbosa-ferraz', 'V1-C-105809', 4102505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532493'),
  (NULL::uuid, 'Paraíso do Sul', 'paraiso-do-sul', 'V1-D-541941')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barracão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barracão', 'PR', 'barracao', 'V1-C-105819', 4102604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532495')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Barra do Jacaré/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Barra do Jacaré', 'PR', 'barra-do-jacare', 'V1-C-105812', 4102703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532494')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bela Vista da Caroba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bela Vista da Caroba', 'PR', 'bela-vista-da-caroba', 'V1-C-105834', 4102752, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533205')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102752
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bela Vista do Paraíso/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bela Vista do Paraíso', 'PR', 'bela-vista-do-paraiso', 'V1-C-105836', 4102802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532496')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bituruna/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bituruna', 'PR', 'bituruna', 'V1-C-105842', 4102901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532497')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4102901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boa Esperança/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boa Esperança', 'PR', 'boa-esperanca', 'V1-C-105843', 4103008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534163')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boa Esperança do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boa Esperança do Iguaçu', 'PR', 'boa-esperanca-do-iguacu', 'V1-C-105845', 4103024, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533206')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103024
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boa Ventura de São Roque/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boa Ventura de São Roque', 'PR', 'boa-ventura-de-sao-roque', 'V1-C-105846', 4103040, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533207')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103040
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Boa Vista da Aparecida/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Boa Vista da Aparecida', 'PR', 'boa-vista-da-aparecida', 'V1-C-105852', 4103057, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532498')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103057
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bocaiúva do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bocaiúva do Sul', 'PR', 'bocaiuva-do-sul', 'V1-C-105854', 4103107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aterradinho', 'aterradinho', 'V1-D-493685'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532473'),
  (NULL::uuid, 'Guabirotuba', 'guabirotuba', 'V1-D-494337'),
  (NULL::uuid, 'Invernada', 'invernada', 'V1-D-494170'),
  (NULL::uuid, 'Jardim Santo Antonio', 'jardim-santo-antonio', 'V1-D-495387'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-494336')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Jesus do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Jesus do Sul', 'PR', 'bom-jesus-do-sul', 'V1-C-105856', 4103156, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533208')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103156
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Sucesso/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Sucesso', 'PR', 'bom-sucesso', 'V1-C-105862', 4103206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-534164')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Bom Sucesso do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Bom Sucesso do Sul', 'PR', 'bom-sucesso-do-sul', 'V1-C-105864', 4103222, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533209')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103222
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Borrazópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Borrazópolis', 'PR', 'borrazopolis', 'V1-C-105868', 4103305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532499')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Braganey/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Braganey', 'PR', 'braganey', 'V1-C-105871', 4103354, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532500')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103354
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Brasilândia do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Brasilândia do Sul', 'PR', 'brasilandia-do-sul', 'V1-C-105873', 4103370, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531777')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103370
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cafeara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cafeara', 'PR', 'cafeara', 'V1-C-105886', 4103404, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532501')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103404
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cafelândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cafelândia', 'PR', 'cafelandia', 'V1-C-105888', 4103453, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-491819'),
  (NULL::uuid, 'Bairro Exp. Achilaes', 'bairro-exp-achilaes', 'V1-D-491784'),
  (NULL::uuid, 'Benjamim Antônio Motter - Mutirão V', 'benjamim-antonio-motter-mutirao-v', 'V1-D-491789'),
  (NULL::uuid, 'Benjamim Antônio Motter - Mutirão VI', 'benjamim-antonio-motter-mutirao-vi', 'V1-D-491788'),
  (NULL::uuid, 'Central Santa Cruz', 'central-santa-cruz', 'V1-D-491820'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532502'),
  (NULL::uuid, 'Chácaras Cafelândia', 'chacaras-cafelandia', 'V1-D-491821'),
  (NULL::uuid, 'Colônia Pindorama', 'colonia-pindorama', 'V1-D-491795'),
  (NULL::uuid, 'Condomínio Residencial Cândido Portinari', 'condominio-residencial-candido-portinari', 'V1-D-491786'),
  (NULL::uuid, 'Condomínio Residencial Montreal', 'condominio-residencial-montreal', 'V1-D-491797'),
  (NULL::uuid, 'Consolata', 'consolata', 'V1-D-491824'),
  (NULL::uuid, 'Daniel Folle', 'daniel-folle', 'V1-D-491807'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-491794'),
  (NULL::uuid, 'Ema Feltrin', 'ema-feltrin', 'V1-D-491803'),
  (NULL::uuid, 'Ema Feltrin II', 'ema-feltrin-ii', 'V1-D-491801'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-491811'),
  (NULL::uuid, 'Guilhermina Tenfen - Mutirão II', 'guilhermina-tenfen-mutirao-ii', 'V1-D-491792'),
  (NULL::uuid, 'Guilhermina Tenfen - Mutirão III', 'guilhermina-tenfen-mutirao-iii', 'V1-D-491791'),
  (NULL::uuid, 'Guilhermina Tenfen - Mutirão IV', 'guilhermina-tenfen-mutirao-iv', 'V1-D-491790'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-491805'),
  (NULL::uuid, 'Jardim Novo Milênio', 'jardim-novo-milenio', 'V1-D-491812'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-491802'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-491796'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-491799'),
  (NULL::uuid, 'Loteamento Bom Jesus', 'loteamento-bom-jesus', 'V1-D-491804'),
  (NULL::uuid, 'Loteamento Cataratas', 'loteamento-cataratas', 'V1-D-491814'),
  (NULL::uuid, 'Loteamento Skura', 'loteamento-skura', 'V1-D-491785'),
  (NULL::uuid, 'Morada Nova', 'morada-nova', 'V1-D-491806'),
  (NULL::uuid, 'Os Pioneiros', 'os-pioneiros', 'V1-D-491818'),
  (NULL::uuid, 'Os Pioneiros II', 'os-pioneiros-ii', 'V1-D-491815'),
  (NULL::uuid, 'Ouro Verde', 'ouro-verde', 'V1-D-491793'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-491810'),
  (NULL::uuid, 'Parque São Paulo', 'parque-sao-paulo', 'V1-D-491816'),
  (NULL::uuid, 'Parque São Paulo II', 'parque-sao-paulo-ii', 'V1-D-491809'),
  (NULL::uuid, 'Parque Verde', 'parque-verde', 'V1-D-491822'),
  (NULL::uuid, 'Parque do Café', 'parque-do-cafe', 'V1-D-491798'),
  (NULL::uuid, 'Primavera', 'primavera', 'V1-D-491823'),
  (NULL::uuid, 'Primavera II', 'primavera-ii', 'V1-D-491817'),
  (NULL::uuid, 'Professor André Luiz da Silva Prestes', 'professor-andre-luiz-da-silva-prestes', 'V1-D-491787'),
  (NULL::uuid, 'Residencial Alba', 'residencial-alba', 'V1-D-491800'),
  (NULL::uuid, 'Residencial Pioneiro III', 'residencial-pioneiro-iii', 'V1-D-491808'),
  (NULL::uuid, 'Tancredo de Almeida Neves', 'tancredo-de-almeida-neves', 'V1-D-491825'),
  (NULL::uuid, 'Vila Rural', 'vila-rural', 'V1-D-491813')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103453
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cafezal do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cafezal do Sul', 'PR', 'cafezal-do-sul', 'V1-C-105889', 4103479, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531778')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103479
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Califórnia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Califórnia', 'PR', 'california', 'V1-C-105892', 4103503, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532503')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103503
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cambará/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cambará', 'PR', 'cambara', 'V1-C-105894', 4103602, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532504')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103602
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cambé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cambé', 'PR', 'cambe', 'V1-C-105895', 4103701, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508066'),
  (NULL::uuid, 'Chácara Manella', 'chacara-manella', 'V1-D-508069'),
  (NULL::uuid, 'Chácara Santa Maria', 'chacara-santa-maria', 'V1-D-508070'),
  (NULL::uuid, 'Chácaras Cambé Londrina', 'chacaras-cambe-londrina', 'V1-D-508067'),
  (NULL::uuid, 'Conjunto Habitacional Collor de Melo', 'conjunto-habitacional-collor-de-melo', 'V1-D-508072'),
  (NULL::uuid, 'Conjunto Habitacional Cristal', 'conjunto-habitacional-cristal', 'V1-D-508073'),
  (NULL::uuid, 'Conjunto Habitacional Waldomiro M Gomes', 'conjunto-habitacional-waldomiro-m-gomes', 'V1-D-508076'),
  (NULL::uuid, 'Conjunto Residencial Roberto Conceição', 'conjunto-residencial-roberto-conceicao', 'V1-D-508078'),
  (NULL::uuid, 'Estância Cabral', 'estancia-cabral', 'V1-D-551715'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-508079'),
  (NULL::uuid, 'Jardim Ana Eliza', 'jardim-ana-eliza', 'V1-D-508080'),
  (NULL::uuid, 'Jardim Atlanta', 'jardim-atlanta', 'V1-D-553659'),
  (NULL::uuid, 'Jardim Bela Itália', 'jardim-bela-italia', 'V1-D-551713'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-541302'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-508081'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-532145'),
  (NULL::uuid, 'Jardim Campos Verdes', 'jardim-campos-verdes', 'V1-D-551714'),
  (NULL::uuid, 'Jardim Casa Grande', 'jardim-casa-grande', 'V1-D-508082'),
  (NULL::uuid, 'Jardim Cidade Verde', 'jardim-cidade-verde', 'V1-D-549629'),
  (NULL::uuid, 'Jardim Dona Catarina', 'jardim-dona-catarina', 'V1-D-508085'),
  (NULL::uuid, 'Jardim Ecoville I', 'jardim-ecoville-i', 'V1-D-541305'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-548477'),
  (NULL::uuid, 'Jardim Elizabeth', 'jardim-elizabeth', 'V1-D-529466'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-541301'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-508086'),
  (NULL::uuid, 'Jardim Flórida II', 'jardim-florida-ii', 'V1-D-529465'),
  (NULL::uuid, 'Jardim Imperatriz', 'jardim-imperatriz', 'V1-D-508088'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-532148'),
  (NULL::uuid, 'Jardim Josiane', 'jardim-josiane', 'V1-D-508090'),
  (NULL::uuid, 'Jardim José Favaro', 'jardim-jose-favaro', 'V1-D-508089'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-541300'),
  (NULL::uuid, 'Jardim Monte Alto', 'jardim-monte-alto', 'V1-D-549631'),
  (NULL::uuid, 'Jardim Montecatini', 'jardim-montecatini', 'V1-D-532147'),
  (NULL::uuid, 'Jardim Morada do Sol', 'jardim-morada-do-sol', 'V1-D-508091'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-508092'),
  (NULL::uuid, 'Jardim Nestor Ferrari', 'jardim-nestor-ferrari', 'V1-D-541306'),
  (NULL::uuid, 'Jardim Nova Cambé', 'jardim-nova-cambe', 'V1-D-551712'),
  (NULL::uuid, 'Jardim Planalto Verde', 'jardim-planalto-verde', 'V1-D-508094'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-508095'),
  (NULL::uuid, 'Jardim Rejane', 'jardim-rejane', 'V1-D-508096'),
  (NULL::uuid, 'Jardim Rian', 'jardim-rian', 'V1-D-508097'),
  (NULL::uuid, 'Jardim Riviera', 'jardim-riviera', 'V1-D-508098'),
  (NULL::uuid, 'Jardim Santa Adelaide', 'jardim-santa-adelaide', 'V1-D-508099'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-541298'),
  (NULL::uuid, 'Jardim Santa Izabel', 'jardim-santa-izabel', 'V1-D-508100'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-508101'),
  (NULL::uuid, 'Jardim Santo Amaro', 'jardim-santo-amaro', 'V1-D-508103'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-508104'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-508105'),
  (NULL::uuid, 'Jardim Silvino', 'jardim-silvino', 'V1-D-508109'),
  (NULL::uuid, 'Jardim São Caetano', 'jardim-sao-caetano', 'V1-D-541303'),
  (NULL::uuid, 'Jardim São José', 'jardim-sao-jose', 'V1-D-508107'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-508106'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-508108'),
  (NULL::uuid, 'Jardim Tarobá', 'jardim-taroba', 'V1-D-508110'),
  (NULL::uuid, 'Jardim Terra Nova', 'jardim-terra-nova', 'V1-D-548838'),
  (NULL::uuid, 'Jardim Tupi', 'jardim-tupi', 'V1-D-508111'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-508112'),
  (NULL::uuid, 'Jardim Vila Rica', 'jardim-vila-rica', 'V1-D-508114'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-532144'),
  (NULL::uuid, 'Jardim Vô Zezinho', 'jardim-vo-zezinho', 'V1-D-532150'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-549630'),
  (NULL::uuid, 'Jardim das Mansões', 'jardim-das-mansoes', 'V1-D-541307'),
  (NULL::uuid, 'Jardim do Café', 'jardim-do-cafe', 'V1-D-532146'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-508084'),
  (NULL::uuid, 'Moradias Doutor José dos Santos Rocha', 'moradias-doutor-jose-dos-santos-rocha', 'V1-D-508075'),
  (NULL::uuid, 'Novo Bandeirantes', 'novo-bandeirantes', 'V1-D-508115'),
  (NULL::uuid, 'Parque Industrial José Garcia Gimenes', 'parque-industrial-jose-garcia-gimenes', 'V1-D-551711'),
  (NULL::uuid, 'Parque Maracanã', 'parque-maracana', 'V1-D-508117'),
  (NULL::uuid, 'Parque Residencial Ana Rosa', 'parque-residencial-ana-rosa', 'V1-D-508118'),
  (NULL::uuid, 'Parque Residencial Cambé', 'parque-residencial-cambe', 'V1-D-508119'),
  (NULL::uuid, 'Parque Residencial Guilherme Pagnan', 'parque-residencial-guilherme-pagnan', 'V1-D-554120'),
  (NULL::uuid, 'Parque Residencial Manela', 'parque-residencial-manela', 'V1-D-508120'),
  (NULL::uuid, 'Parque Santa Helena', 'parque-santa-helena', 'V1-D-508122'),
  (NULL::uuid, 'Planta São Francisco', 'planta-sao-francisco', 'V1-D-508125'),
  (NULL::uuid, 'Recanto Lago Azul', 'recanto-lago-azul', 'V1-D-548841'),
  (NULL::uuid, 'Recanto Rancho Ringo', 'recanto-rancho-ringo', 'V1-D-555229'),
  (NULL::uuid, 'Recanto Santa Andréa', 'recanto-santa-andrea', 'V1-D-508126'),
  (NULL::uuid, 'Recanto Sumaré', 'recanto-sumare', 'V1-D-551716'),
  (NULL::uuid, 'Recanto dos Pinheiros', 'recanto-dos-pinheiros', 'V1-D-548840'),
  (NULL::uuid, 'Residencial Abussafe', 'residencial-abussafe', 'V1-D-548842'),
  (NULL::uuid, 'Residencial Golden Park', 'residencial-golden-park', 'V1-D-508087'),
  (NULL::uuid, 'Residencial Laranjeiras', 'residencial-laranjeiras', 'V1-D-549478'),
  (NULL::uuid, 'Residencial Maria Flora', 'residencial-maria-flora', 'V1-D-556016'),
  (NULL::uuid, 'Residencial Monte Castelo', 'residencial-monte-castelo', 'V1-D-508127'),
  (NULL::uuid, 'Residencial Nossa Terra', 'residencial-nossa-terra', 'V1-D-548839'),
  (NULL::uuid, 'Residencial Vale Verde', 'residencial-vale-verde', 'V1-D-556015'),
  (NULL::uuid, 'Vila Atalaia', 'vila-atalaia', 'V1-D-508129'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-508130'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-508131'),
  (NULL::uuid, 'Vila Mesquita', 'vila-mesquita', 'V1-D-508132'),
  (NULL::uuid, 'Vila Prata', 'vila-prata', 'V1-D-508133'),
  (NULL::uuid, 'Vila Salomé', 'vila-salome', 'V1-D-508135'),
  (NULL::uuid, 'Vila Santana', 'vila-santana', 'V1-D-508102'),
  (NULL::uuid, 'Vila Santos', 'vila-santos', 'V1-D-508136'),
  (NULL::uuid, 'Vila Zelina', 'vila-zelina', 'V1-D-508137')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103701
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cambira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cambira', 'PR', 'cambira', 'V1-C-105897', 4103800, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532505'),
  (NULL::uuid, 'Sete de Maio', 'sete-de-maio', 'V1-D-541676')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103800
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campina da Lagoa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campina da Lagoa', 'PR', 'campina-da-lagoa', 'V1-C-105902', 4103909, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532506')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103909
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campina do Simão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campina do Simão', 'PR', 'campina-do-simao', 'V1-C-105904', 4103958, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533210')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4103958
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

-- Campo Bonito/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Bonito', 'PR', 'campo-bonito', 'V1-C-105908', 4104055, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532507')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104055
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo do Tenente/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo do Tenente', 'PR', 'campo-do-tenente', 'V1-C-105910', 4104105, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-492600'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533211'),
  (NULL::uuid, 'Serrinha', 'serrinha', 'V1-D-495004')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104105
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

-- Campo Magro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Magro', 'PR', 'campo-magro', 'V1-C-105913', 4104253, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-554416'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533343'),
  (NULL::uuid, 'Colônia Rodrigues', 'colonia-rodrigues', 'V1-D-492560'),
  (NULL::uuid, 'Jardim Boa Vista I', 'jardim-boa-vista-i', 'V1-D-492308'),
  (NULL::uuid, 'Jardim Boa Vista III', 'jardim-boa-vista-iii', 'V1-D-494776'),
  (NULL::uuid, 'Jardim Bom Pastor', 'jardim-bom-pastor', 'V1-D-551386'),
  (NULL::uuid, 'Jardim Cecília', 'jardim-cecilia', 'V1-D-495385'),
  (NULL::uuid, 'Jardim Novos Horizontes', 'jardim-novos-horizontes', 'V1-D-549306'),
  (NULL::uuid, 'Jardim Pioneiro', 'jardim-pioneiro', 'V1-D-495481'),
  (NULL::uuid, 'Jardim São Roque', 'jardim-sao-roque', 'V1-D-495160'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-492559'),
  (NULL::uuid, 'Jardim Viviane', 'jardim-viviane', 'V1-D-549305'),
  (NULL::uuid, 'Nova Villa', 'nova-villa', 'V1-D-493287'),
  (NULL::uuid, 'Passauna', 'passauna', 'V1-D-494168'),
  (NULL::uuid, 'Samambaia', 'samambaia', 'V1-D-494075'),
  (NULL::uuid, 'São Benedito', 'sao-benedito', 'V1-D-499451'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-494480'),
  (NULL::uuid, 'Água Boa', 'agua-boa', 'V1-D-549307')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104253
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Campo Mourão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Campo Mourão', 'PR', 'campo-mourao', 'V1-C-105914', 4104303, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508267'),
  (NULL::uuid, 'Conjunto Habitacional Governador José Richa', 'conjunto-habitacional-governador-jose-richa', 'V1-D-553649'),
  (NULL::uuid, 'Conjunto Habitacional Mario Figueiredo', 'conjunto-habitacional-mario-figueiredo', 'V1-D-508268'),
  (NULL::uuid, 'Conjunto Habitacional Mendes', 'conjunto-habitacional-mendes', 'V1-D-508269'),
  (NULL::uuid, 'Conjunto Habitacional Milton Luiz Pereira', 'conjunto-habitacional-milton-luiz-pereira', 'V1-D-508270'),
  (NULL::uuid, 'Conjunto Habitacional Milton de Paula Walter', 'conjunto-habitacional-milton-de-paula-walter', 'V1-D-555368'),
  (NULL::uuid, 'Conjunto Habitacional Montes Claros', 'conjunto-habitacional-montes-claros', 'V1-D-508271'),
  (NULL::uuid, 'Conjunto Habitacional Parigot de Souza', 'conjunto-habitacional-parigot-de-souza', 'V1-D-508272'),
  (NULL::uuid, 'Conjunto Habitacional Parque Verde', 'conjunto-habitacional-parque-verde', 'V1-D-508273'),
  (NULL::uuid, 'Conjunto Habitacional Primavera', 'conjunto-habitacional-primavera', 'V1-D-508274'),
  (NULL::uuid, 'Conjunto Habitacional São Francisco de Assis', 'conjunto-habitacional-sao-francisco-de-assis', 'V1-D-553650'),
  (NULL::uuid, 'Conjunto Residencial Antilhas', 'conjunto-residencial-antilhas', 'V1-D-508276'),
  (NULL::uuid, 'Conjunto Residencial Athilhas', 'conjunto-residencial-athilhas', 'V1-D-508277'),
  (NULL::uuid, 'Conjunto Residencial Diamante Azul', 'conjunto-residencial-diamante-azul', 'V1-D-508278'),
  (NULL::uuid, 'Conjunto Residencial Ilha Bela', 'conjunto-residencial-ilha-bela', 'V1-D-508279'),
  (NULL::uuid, 'Conjunto Residencial Novo Mundo', 'conjunto-residencial-novo-mundo', 'V1-D-508280'),
  (NULL::uuid, 'Conjunto Residencial Piacentini', 'conjunto-residencial-piacentini', 'V1-D-508281'),
  (NULL::uuid, 'Distrito Industrial I', 'distrito-industrial-i', 'V1-D-508282'),
  (NULL::uuid, 'Distrito Industrial II', 'distrito-industrial-ii', 'V1-D-508283'),
  (NULL::uuid, 'Distrito Industrial III', 'distrito-industrial-iii', 'V1-D-508284'),
  (NULL::uuid, 'Jardim Aeroporto', 'jardim-aeroporto', 'V1-D-508285'),
  (NULL::uuid, 'Jardim Alcantara', 'jardim-alcantara', 'V1-D-508286'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-508287'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-553651'),
  (NULL::uuid, 'Jardim Ana Eliza', 'jardim-ana-eliza', 'V1-D-508288'),
  (NULL::uuid, 'Jardim Araucária', 'jardim-araucaria', 'V1-D-508289'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-508290'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-508291'),
  (NULL::uuid, 'Jardim Batel', 'jardim-batel', 'V1-D-552366'),
  (NULL::uuid, 'Jardim Batel II', 'jardim-batel-ii', 'V1-D-553799'),
  (NULL::uuid, 'Jardim Botânico I', 'jardim-botanico-i', 'V1-D-554819'),
  (NULL::uuid, 'Jardim Botânico II', 'jardim-botanico-ii', 'V1-D-555371'),
  (NULL::uuid, 'Jardim Bralia', 'jardim-bralia', 'V1-D-508292'),
  (NULL::uuid, 'Jardim Capricórnio', 'jardim-capricornio', 'V1-D-508293'),
  (NULL::uuid, 'Jardim Casali', 'jardim-casali', 'V1-D-554818'),
  (NULL::uuid, 'Jardim Cidade Alta', 'jardim-cidade-alta', 'V1-D-553652'),
  (NULL::uuid, 'Jardim Cidade Nova', 'jardim-cidade-nova', 'V1-D-508294'),
  (NULL::uuid, 'Jardim Conrado', 'jardim-conrado', 'V1-D-508295'),
  (NULL::uuid, 'Jardim Constantino', 'jardim-constantino', 'V1-D-508296'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-508297'),
  (NULL::uuid, 'Jardim Copacabana II', 'jardim-copacabana-ii', 'V1-D-554817'),
  (NULL::uuid, 'Jardim Copacabana III', 'jardim-copacabana-iii', 'V1-D-555369'),
  (NULL::uuid, 'Jardim Corinthias', 'jardim-corinthias', 'V1-D-508298'),
  (NULL::uuid, 'Jardim Country Club', 'jardim-country-club', 'V1-D-508299'),
  (NULL::uuid, 'Jardim Curitiba', 'jardim-curitiba', 'V1-D-508300'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-508301'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-555370'),
  (NULL::uuid, 'Jardim Fernando', 'jardim-fernando', 'V1-D-508302'),
  (NULL::uuid, 'Jardim Flora', 'jardim-flora', 'V1-D-548989'),
  (NULL::uuid, 'Jardim Flora II', 'jardim-flora-ii', 'V1-D-553653'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-508303'),
  (NULL::uuid, 'Jardim Francisco Ferreira Albuquerque', 'jardim-francisco-ferreira-albuquerque', 'V1-D-508304'),
  (NULL::uuid, 'Jardim Gutierrez', 'jardim-gutierrez', 'V1-D-508305'),
  (NULL::uuid, 'Jardim Horizonte', 'jardim-horizonte', 'V1-D-508306'),
  (NULL::uuid, 'Jardim Indianopolis', 'jardim-indianopolis', 'V1-D-508307'),
  (NULL::uuid, 'Jardim Ione', 'jardim-ione', 'V1-D-508308'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-508309'),
  (NULL::uuid, 'Jardim Izabel', 'jardim-izabel', 'V1-D-508310'),
  (NULL::uuid, 'Jardim Joana D''Arc', 'jardim-joana-darc', 'V1-D-508311'),
  (NULL::uuid, 'Jardim John Kennedy', 'jardim-john-kennedy', 'V1-D-508312'),
  (NULL::uuid, 'Jardim Lar Paraná', 'jardim-lar-parana', 'V1-D-508313'),
  (NULL::uuid, 'Jardim Laura', 'jardim-laura', 'V1-D-508314'),
  (NULL::uuid, 'Jardim Lopes', 'jardim-lopes', 'V1-D-508315'),
  (NULL::uuid, 'Jardim Lourdes', 'jardim-lourdes', 'V1-D-508316'),
  (NULL::uuid, 'Jardim M Emer', 'jardim-m-emer', 'V1-D-508317'),
  (NULL::uuid, 'Jardim Maia', 'jardim-maia', 'V1-D-508318'),
  (NULL::uuid, 'Jardim Maria Barleta', 'jardim-maria-barleta', 'V1-D-508319'),
  (NULL::uuid, 'Jardim Marino', 'jardim-marino', 'V1-D-554816'),
  (NULL::uuid, 'Jardim Modelo', 'jardim-modelo', 'V1-D-508320'),
  (NULL::uuid, 'Jardim Nossa Senhora Aparecida', 'jardim-nossa-senhora-aparecida', 'V1-D-508321'),
  (NULL::uuid, 'Jardim Orly', 'jardim-orly', 'V1-D-555465'),
  (NULL::uuid, 'Jardim Paraíso do Campo', 'jardim-paraiso-do-campo', 'V1-D-508322'),
  (NULL::uuid, 'Jardim Paulino', 'jardim-paulino', 'V1-D-508323'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-508324'),
  (NULL::uuid, 'Jardim Paulista II', 'jardim-paulista-ii', 'V1-D-508325'),
  (NULL::uuid, 'Jardim Pio XII', 'jardim-pio-xii', 'V1-D-508326'),
  (NULL::uuid, 'Jardim Residencial do Lago', 'jardim-residencial-do-lago', 'V1-D-554820'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-508327'),
  (NULL::uuid, 'Jardim Santa Nilce', 'jardim-santa-nilce', 'V1-D-508328'),
  (NULL::uuid, 'Jardim Santa Nilce I', 'jardim-santa-nilce-i', 'V1-D-508329'),
  (NULL::uuid, 'Jardim Santa Nilce II', 'jardim-santa-nilce-ii', 'V1-D-508330'),
  (NULL::uuid, 'Jardim Silvana', 'jardim-silvana', 'V1-D-508332'),
  (NULL::uuid, 'Jardim São Sebastião', 'jardim-sao-sebastiao', 'V1-D-508331'),
  (NULL::uuid, 'Jardim Tomasi', 'jardim-tomasi', 'V1-D-555458'),
  (NULL::uuid, 'Jardim Tropical I', 'jardim-tropical-i', 'V1-D-508334'),
  (NULL::uuid, 'Jardim Tropical II', 'jardim-tropical-ii', 'V1-D-508335'),
  (NULL::uuid, 'Jardim Três Marias', 'jardim-tres-marias', 'V1-D-508333'),
  (NULL::uuid, 'Jardim Urupês', 'jardim-urupes', 'V1-D-508336'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-508337'),
  (NULL::uuid, 'Jardim Vitória Régia', 'jardim-vitoria-regia', 'V1-D-554815'),
  (NULL::uuid, 'Jardim Voidelo', 'jardim-voidelo', 'V1-D-555462'),
  (NULL::uuid, 'Jardim Zoraide', 'jardim-zoraide', 'V1-D-554813'),
  (NULL::uuid, 'Moradias Avelino Piacentini', 'moradias-avelino-piacentini', 'V1-D-553798'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-508338'),
  (NULL::uuid, 'Parque São João', 'parque-sao-joao', 'V1-D-554814'),
  (NULL::uuid, 'Parque das Acácias', 'parque-das-acacias', 'V1-D-548991'),
  (NULL::uuid, 'Recreio Entre Lagos', 'recreio-entre-lagos', 'V1-D-499418'),
  (NULL::uuid, 'Vila Carolo', 'vila-carolo', 'V1-D-508340'),
  (NULL::uuid, 'Vila Cândida', 'vila-candida', 'V1-D-508339'),
  (NULL::uuid, 'Vila Guarujá', 'vila-guaruja', 'V1-D-548990'),
  (NULL::uuid, 'Vila Rio Grande', 'vila-rio-grande', 'V1-D-508341'),
  (NULL::uuid, 'Vila Teixeira', 'vila-teixeira', 'V1-D-508342'),
  (NULL::uuid, 'Área Urbanizada I', 'area-urbanizada-i', 'V1-D-555372'),
  (NULL::uuid, 'Área Urbanizada II', 'area-urbanizada-ii', 'V1-D-555373')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104303
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cândido de Abreu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cândido de Abreu', 'PR', 'candido-de-abreu', 'V1-C-105915', 4104402, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532508')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104402
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Candói/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Candói', 'PR', 'candoi', 'V1-C-105916', 4104428, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-498747'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532509'),
  (NULL::uuid, 'Distrito de Paz', 'distrito-de-paz', 'V1-D-495170'),
  (NULL::uuid, 'Jardim Farah', 'jardim-farah', 'V1-D-498993'),
  (NULL::uuid, 'Marinsana II', 'marinsana-ii', 'V1-D-498994'),
  (NULL::uuid, 'Pioneiros', 'pioneiros', 'V1-D-499347'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-492575')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104428
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cantagalo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cantagalo', 'PR', 'cantagalo', 'V1-C-105918', 4104451, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532510')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104451
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capanema/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capanema', 'PR', 'capanema', 'V1-C-105920', 4104501, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532511'),
  (NULL::uuid, 'Marechal Lott', 'marechal-lott', 'V1-D-541465'),
  (NULL::uuid, 'Santa Clara', 'santa-clara', 'V1-D-541466')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104501
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Capitão Leônidas Marques/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Capitão Leônidas Marques', 'PR', 'capitao-leonidas-marques', 'V1-C-105927', 4104600, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532512')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104600
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Carambeí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Carambeí', 'PR', 'carambei', 'V1-C-105933', 4104659, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Catanduva', 'catanduva', 'V1-D-556183'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532513')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104659
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Carlópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Carlópolis', 'PR', 'carlopolis', 'V1-C-105938', 4104709, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532514')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104709
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cascavel/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cascavel', 'PR', 'cascavel', 'V1-C-105941', 4104808, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, '14 de Novembro', '14-de-novembro', 'V1-D-508387'),
  (NULL::uuid, 'Alto Alegre', 'alto-alegre', 'V1-D-508343'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-553514'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-508344'),
  (NULL::uuid, 'Brazmadeira', 'brazmadeira', 'V1-D-508345'),
  (NULL::uuid, 'Canadá', 'canada', 'V1-D-508346'),
  (NULL::uuid, 'Cancelli', 'cancelli', 'V1-D-508347'),
  (NULL::uuid, 'Cascavel Velho', 'cascavel-velho', 'V1-D-508348'),
  (NULL::uuid, 'Cataratas', 'cataratas', 'V1-D-508349'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508350'),
  (NULL::uuid, 'Ciro Nardi', 'ciro-nardi', 'V1-D-508351'),
  (NULL::uuid, 'Claudete', 'claudete', 'V1-D-508352'),
  (NULL::uuid, 'Coqueiral', 'coqueiral', 'V1-D-508353'),
  (NULL::uuid, 'Country', 'country', 'V1-D-508354'),
  (NULL::uuid, 'Esmeralda', 'esmeralda', 'V1-D-508355'),
  (NULL::uuid, 'Espigão Azul', 'espigao-azul', 'V1-D-550480'),
  (NULL::uuid, 'Florença', 'florenca', 'V1-D-491376'),
  (NULL::uuid, 'Floresta', 'floresta', 'V1-D-508356'),
  (NULL::uuid, 'Gramado', 'gramado', 'V1-D-508357'),
  (NULL::uuid, 'Guarujá', 'guaruja', 'V1-D-508358'),
  (NULL::uuid, 'Independência', 'independencia', 'V1-D-508359'),
  (NULL::uuid, 'Interlagos', 'interlagos', 'V1-D-508360'),
  (NULL::uuid, 'Jardim Cidade Verde', 'jardim-cidade-verde', 'V1-D-490951'),
  (NULL::uuid, 'Jardim FAG', 'jardim-fag', 'V1-D-491310'),
  (NULL::uuid, 'Jardim Padovani', 'jardim-padovani', 'V1-D-491416'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-491415'),
  (NULL::uuid, 'Jardim União', 'jardim-uniao', 'V1-D-491414'),
  (NULL::uuid, 'Lago Azul', 'lago-azul', 'V1-D-530371'),
  (NULL::uuid, 'Maria Luiza', 'maria-luiza', 'V1-D-508361'),
  (NULL::uuid, 'Morumbi', 'morumbi', 'V1-D-508362'),
  (NULL::uuid, 'Neva', 'neva', 'V1-D-508385'),
  (NULL::uuid, 'Nova Cidade', 'nova-cidade', 'V1-D-508364'),
  (NULL::uuid, 'Nucleo de Produção III', 'nucleo-de-producao-iii', 'V1-D-508365'),
  (NULL::uuid, 'Pacaembu', 'pacaembu', 'V1-D-508367'),
  (NULL::uuid, 'Parque São Paulo', 'parque-sao-paulo', 'V1-D-508368'),
  (NULL::uuid, 'Parque Verde', 'parque-verde', 'V1-D-508369'),
  (NULL::uuid, 'Periolo', 'periolo', 'V1-D-508370'),
  (NULL::uuid, 'Pioneiros Catarinenses', 'pioneiros-catarinenses', 'V1-D-508371'),
  (NULL::uuid, 'Presidente', 'presidente', 'V1-D-508372'),
  (NULL::uuid, 'Recanto Tropical', 'recanto-tropical', 'V1-D-508373'),
  (NULL::uuid, 'Região do Lago', 'regiao-do-lago', 'V1-D-508374'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-508379'),
  (NULL::uuid, 'Santa Felicidade', 'santa-felicidade', 'V1-D-508380'),
  (NULL::uuid, 'Santo Inácio', 'santo-inacio', 'V1-D-1557371'),
  (NULL::uuid, 'Santo Onofre', 'santo-onofre', 'V1-D-508381'),
  (NULL::uuid, 'Santos Dumont', 'santos-dumont', 'V1-D-508382'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-508383'),
  (NULL::uuid, 'São Salvador', 'sao-salvador', 'V1-D-543742'),
  (NULL::uuid, 'Tarumã', 'taruma', 'V1-D-491413'),
  (NULL::uuid, 'Turisparque', 'turisparque', 'V1-D-491412'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-508384'),
  (NULL::uuid, 'Vila Dione', 'vila-dione', 'V1-D-491411'),
  (NULL::uuid, 'Vila Tolentino', 'vila-tolentino', 'V1-D-491410'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491217')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104808
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Castro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Castro', 'PR', 'castro', 'V1-C-105942', 4104907, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bom Sucesso', 'bom-sucesso', 'V1-D-508389'),
  (NULL::uuid, 'Cantagalo', 'cantagalo', 'V1-D-508390'),
  (NULL::uuid, 'Castroville', 'castroville', 'V1-D-508391'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508392'),
  (NULL::uuid, 'Invernada do Matadouro', 'invernada-do-matadouro', 'V1-D-508393'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-508394'),
  (NULL::uuid, 'Jardim Colonial', 'jardim-colonial', 'V1-D-508395'),
  (NULL::uuid, 'Jardim Dona Helena', 'jardim-dona-helena', 'V1-D-508399'),
  (NULL::uuid, 'Jardim Samambaia', 'jardim-samambaia', 'V1-D-508401'),
  (NULL::uuid, 'Jardim Social Arapongas', 'jardim-social-arapongas', 'V1-D-508403'),
  (NULL::uuid, 'Jardim Social Primavera', 'jardim-social-primavera', 'V1-D-508404'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-508402'),
  (NULL::uuid, 'Jardim Termas Riviera', 'jardim-termas-riviera', 'V1-D-508405'),
  (NULL::uuid, 'Jardim das Araucárias', 'jardim-das-araucarias', 'V1-D-508396'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-508398'),
  (NULL::uuid, 'Jardim dos Bancários', 'jardim-dos-bancarios', 'V1-D-508400'),
  (NULL::uuid, 'Loteamento Jardim Pandorf', 'loteamento-jardim-pandorf', 'V1-D-535708'),
  (NULL::uuid, 'Morada do Sol', 'morada-do-sol', 'V1-D-508406'),
  (NULL::uuid, 'Núcleo Habitacional Padre Piva', 'nucleo-habitacional-padre-piva', 'V1-D-508407'),
  (NULL::uuid, 'Vila Farias', 'vila-farias', 'V1-D-508410'),
  (NULL::uuid, 'Vila Frei Mathias', 'vila-frei-mathias', 'V1-D-508411'),
  (NULL::uuid, 'Vila Rio Branco', 'vila-rio-branco', 'V1-D-508412'),
  (NULL::uuid, 'Vila Santa Cruz', 'vila-santa-cruz', 'V1-D-508413'),
  (NULL::uuid, 'Vila do Rosário', 'vila-do-rosario', 'V1-D-508409'),
  (NULL::uuid, 'Água Suja', 'agua-suja', 'V1-D-508388')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4104907
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Catanduvas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Catanduvas', 'PR', 'catanduvas', 'V1-C-105944', 4105003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497200')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Centenário do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Centenário do Sul', 'PR', 'centenario-do-sul', 'V1-C-105949', 4105102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532518')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cerro Azul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cerro Azul', 'PR', 'cerro-azul', 'V1-C-105955', 4105201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Boi Perdido', 'boi-perdido', 'V1-D-495400'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532519'),
  (NULL::uuid, 'Morro Grande', 'morro-grande', 'V1-D-495399')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Céu Azul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Céu Azul', 'PR', 'ceu-azul', 'V1-C-105957', 4105300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532520')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Chopinzinho/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Chopinzinho', 'PR', 'chopinzinho', 'V1-C-105958', 4105409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532521')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cianorte/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cianorte', 'PR', 'cianorte', 'V1-C-105959', 4105508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497192'),
  (NULL::uuid, 'Complexo Industrial Bataglia', 'complexo-industrial-bataglia', 'V1-D-555972'),
  (NULL::uuid, 'Conjunto Beatriz Guimarães', 'conjunto-beatriz-guimaraes', 'V1-D-555920'),
  (NULL::uuid, 'Conjunto Bela Vista', 'conjunto-bela-vista', 'V1-D-555927'),
  (NULL::uuid, 'Conjunto Century Park', 'conjunto-century-park', 'V1-D-555882'),
  (NULL::uuid, 'Conjunto Cianorte II', 'conjunto-cianorte-ii', 'V1-D-555929'),
  (NULL::uuid, 'Conjunto Cidade Alta', 'conjunto-cidade-alta', 'V1-D-555928'),
  (NULL::uuid, 'Conjunto Hilda Stevanato', 'conjunto-hilda-stevanato', 'V1-D-555909'),
  (NULL::uuid, 'Conjunto Ilha Bela', 'conjunto-ilha-bela', 'V1-D-555946'),
  (NULL::uuid, 'Conjunto João de Barro', 'conjunto-joao-de-barro', 'V1-D-555931'),
  (NULL::uuid, 'Conjunto Novo Centro - Complexo Industrial do Vestuário', 'conjunto-novo-centro-complexo-industrial-do-vestuario', 'V1-D-555973'),
  (NULL::uuid, 'Conjunto Ovidio Franzoni', 'conjunto-ovidio-franzoni', 'V1-D-555957'),
  (NULL::uuid, 'Conjunto Pedro Moreira', 'conjunto-pedro-moreira', 'V1-D-555914'),
  (NULL::uuid, 'Conjunto Portal das Américas', 'conjunto-portal-das-americas', 'V1-D-555907'),
  (NULL::uuid, 'Distrito Industrial Adelino Pagani', 'distrito-industrial-adelino-pagani', 'V1-D-555944'),
  (NULL::uuid, 'Jardim Aeroporto I', 'jardim-aeroporto-i', 'V1-D-555935'),
  (NULL::uuid, 'Jardim Aeroporto II', 'jardim-aeroporto-ii', 'V1-D-555937'),
  (NULL::uuid, 'Jardim Alto da Cidade', 'jardim-alto-da-cidade', 'V1-D-555918'),
  (NULL::uuid, 'Jardim Angelo Liberati', 'jardim-angelo-liberati', 'V1-D-555917'),
  (NULL::uuid, 'Jardim Asa Branca I', 'jardim-asa-branca-i', 'V1-D-555925'),
  (NULL::uuid, 'Jardim Asa Branca II', 'jardim-asa-branca-ii', 'V1-D-555950'),
  (NULL::uuid, 'Jardim Céu Azul', 'jardim-ceu-azul', 'V1-D-555923'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-555939'),
  (NULL::uuid, 'Jardim Gralha Azul', 'jardim-gralha-azul', 'V1-D-555932'),
  (NULL::uuid, 'Jardim Império do Sol', 'jardim-imperio-do-sol', 'V1-D-555964'),
  (NULL::uuid, 'Jardim Mafra I', 'jardim-mafra-i', 'V1-D-555955'),
  (NULL::uuid, 'Jardim Maringá', 'jardim-maringa', 'V1-D-555905'),
  (NULL::uuid, 'Jardim Nossa Senhora do Rocio', 'jardim-nossa-senhora-do-rocio', 'V1-D-555915'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-555902'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-555926'),
  (NULL::uuid, 'Jardim Santa Ana', 'jardim-santa-ana', 'V1-D-555948'),
  (NULL::uuid, 'Jardim Santa Felicidade', 'jardim-santa-felicidade', 'V1-D-555970'),
  (NULL::uuid, 'Jardim Santa Mônica', 'jardim-santa-monica', 'V1-D-555953'),
  (NULL::uuid, 'Jardim Santa Mônica II', 'jardim-santa-monica-ii', 'V1-D-555954'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-555949'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-555913'),
  (NULL::uuid, 'Jardim Universidade I', 'jardim-universidade-i', 'V1-D-555895'),
  (NULL::uuid, 'Jardim Universidade II', 'jardim-universidade-ii', 'V1-D-555899'),
  (NULL::uuid, 'Jardim Universidade III', 'jardim-universidade-iii', 'V1-D-555893'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-555916'),
  (NULL::uuid, 'Jardim Verdes Campos', 'jardim-verdes-campos', 'V1-D-555940'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-555952'),
  (NULL::uuid, 'Jardim Vó Geny', 'jardim-vo-geny', 'V1-D-555947'),
  (NULL::uuid, 'Jardim das Grevilhas', 'jardim-das-grevilhas', 'V1-D-555933'),
  (NULL::uuid, 'Jardim das Oliveiras', 'jardim-das-oliveiras', 'V1-D-555912'),
  (NULL::uuid, 'Moradias Marselha', 'moradias-marselha', 'V1-D-555958'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-555945'),
  (NULL::uuid, 'Residencial Alpha Club', 'residencial-alpha-club', 'V1-D-555881'),
  (NULL::uuid, 'Residencial América I', 'residencial-america-i', 'V1-D-555908'),
  (NULL::uuid, 'Residencial América II', 'residencial-america-ii', 'V1-D-555911'),
  (NULL::uuid, 'Residencial Aquiles Cômar', 'residencial-aquiles-comar', 'V1-D-555966'),
  (NULL::uuid, 'Residencial Atlântico I', 'residencial-atlantico-i', 'V1-D-555883'),
  (NULL::uuid, 'Residencial Atlântico II', 'residencial-atlantico-ii', 'V1-D-555884'),
  (NULL::uuid, 'Residencial Atlântico III', 'residencial-atlantico-iii', 'V1-D-555885'),
  (NULL::uuid, 'Residencial Atlântico IV', 'residencial-atlantico-iv', 'V1-D-555886'),
  (NULL::uuid, 'Residencial Ilha do Mel', 'residencial-ilha-do-mel', 'V1-D-555887'),
  (NULL::uuid, 'Residencial Ipanema', 'residencial-ipanema', 'V1-D-555900'),
  (NULL::uuid, 'Residencial José Guimarães', 'residencial-jose-guimaraes', 'V1-D-555963'),
  (NULL::uuid, 'Residencial José Hohl', 'residencial-jose-hohl', 'V1-D-555951'),
  (NULL::uuid, 'Residencial Laranjeiras', 'residencial-laranjeiras', 'V1-D-555941'),
  (NULL::uuid, 'Residencial Morada do Sol I', 'residencial-morada-do-sol-i', 'V1-D-555965'),
  (NULL::uuid, 'Residencial Morada do Sol II', 'residencial-morada-do-sol-ii', 'V1-D-555967'),
  (NULL::uuid, 'Residencial Morada do Sol III', 'residencial-morada-do-sol-iii', 'V1-D-555968'),
  (NULL::uuid, 'Residencial Morada do Sol IV', 'residencial-morada-do-sol-iv', 'V1-D-555969'),
  (NULL::uuid, 'Residencial Nova Itália', 'residencial-nova-italia', 'V1-D-555891'),
  (NULL::uuid, 'Residencial Nova Itália II', 'residencial-nova-italia-ii', 'V1-D-555892'),
  (NULL::uuid, 'Residencial Olímpico', 'residencial-olimpico', 'V1-D-555897'),
  (NULL::uuid, 'Residencial Parque das Nações', 'residencial-parque-das-nacoes', 'V1-D-555888'),
  (NULL::uuid, 'Residencial Parque do Bosque', 'residencial-parque-do-bosque', 'V1-D-555889'),
  (NULL::uuid, 'Residencial Viviani', 'residencial-viviani', 'V1-D-555890'),
  (NULL::uuid, 'Zona 01', 'zona-01', 'V1-D-532522'),
  (NULL::uuid, 'Zona 02', 'zona-02', 'V1-D-555880'),
  (NULL::uuid, 'Zona 03', 'zona-03', 'V1-D-555960'),
  (NULL::uuid, 'Zona 04', 'zona-04', 'V1-D-555962'),
  (NULL::uuid, 'Zona 06', 'zona-06', 'V1-D-555904'),
  (NULL::uuid, 'Zona 07', 'zona-07', 'V1-D-555956'),
  (NULL::uuid, 'Zona 11A', 'zona-11a', 'V1-D-555971'),
  (NULL::uuid, 'Zona 11B', 'zona-11b', 'V1-D-555961'),
  (NULL::uuid, 'Zona 11C', 'zona-11c', 'V1-D-555959'),
  (NULL::uuid, 'Zona de Armazém', 'zona-de-armazem', 'V1-D-555942')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cidade Gaúcha/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cidade Gaúcha', 'PR', 'cidade-gaucha', 'V1-C-105960', 4105607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532523')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Clevelândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Clevelândia', 'PR', 'clevelandia', 'V1-C-105962', 4105706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532524')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105706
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

-- Colorado/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Colorado', 'PR', 'colorado', 'V1-C-105983', 4105904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532525')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4105904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Congonhinhas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Congonhinhas', 'PR', 'congonhinhas', 'V1-C-105990', 4106001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532526'),
  (NULL::uuid, 'Nossa Senhora do Carmo', 'nossa-senhora-do-carmo', 'V1-D-541734')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Conselheiro Mairinck/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Conselheiro Mairinck', 'PR', 'conselheiro-mairinck', 'V1-C-105991', 4106100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532527')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Contenda/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Contenda', 'PR', 'contenda', 'V1-C-105993', 4106209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Campestre', 'campestre', 'V1-D-493681'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532528'),
  (NULL::uuid, 'Guajuvira', 'guajuvira', 'V1-D-495398'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-490640'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-494634'),
  (NULL::uuid, 'Rio do Cacho', 'rio-do-cacho', 'V1-D-499474'),
  (NULL::uuid, 'São João', 'sao-joao', 'V1-D-493993')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Corbélia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Corbélia', 'PR', 'corbelia', 'V1-C-105995', 4106308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro Paraná', 'bairro-parana', 'V1-D-492619'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532529'),
  (NULL::uuid, 'Cidade das Flores', 'cidade-das-flores', 'V1-D-492615'),
  (NULL::uuid, 'Jardim Lunardelli', 'jardim-lunardelli', 'V1-D-492727'),
  (NULL::uuid, 'Jardim Nova Nazaré', 'jardim-nova-nazare', 'V1-D-492620'),
  (NULL::uuid, 'Jardim Nova República(BNH)', 'jardim-nova-republicabnh', 'V1-D-492613'),
  (NULL::uuid, 'Jardim Vera Lúcia', 'jardim-vera-lucia', 'V1-D-492728'),
  (NULL::uuid, 'Loteamento Boniatti', 'loteamento-boniatti', 'V1-D-492616'),
  (NULL::uuid, 'Loteamento Mantovani', 'loteamento-mantovani', 'V1-D-492612'),
  (NULL::uuid, 'Loteamento Nossa Senhora Aparecida', 'loteamento-nossa-senhora-aparecida', 'V1-D-492617'),
  (NULL::uuid, 'Penha', 'penha', 'V1-D-491439'),
  (NULL::uuid, 'Residencial Berté', 'residencial-berte', 'V1-D-492614'),
  (NULL::uuid, 'Residencial das Violetas', 'residencial-das-violetas', 'V1-D-492621'),
  (NULL::uuid, 'Saio Santa Catarina', 'saio-santa-catarina', 'V1-D-492618'),
  (NULL::uuid, 'Vila São José', 'vila-sao-jose', 'V1-D-492729'),
  (NULL::uuid, 'Vila Unida', 'vila-unida', 'V1-D-492730')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cornélio Procópio/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cornélio Procópio', 'PR', 'cornelio-procopio', 'V1-C-105996', 4106407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532088')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coronel Domingos Soares/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coronel Domingos Soares', 'PR', 'coronel-domingos-soares', 'V1-C-105997', 4106456, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533212')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106456
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Coronel Vivida/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Coronel Vivida', 'PR', 'coronel-vivida', 'V1-C-105999', 4106506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532530')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Corumbataí do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Corumbataí do Sul', 'PR', 'corumbatai-do-sul', 'V1-C-106001', 4106555, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532531')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106555
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzeiro do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzeiro do Iguaçu', 'PR', 'cruzeiro-do-iguacu', 'V1-C-106009', 4106571, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533213')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106571
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzeiro do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzeiro do Oeste', 'PR', 'cruzeiro-do-oeste', 'V1-C-106011', 4106605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532533'),
  (NULL::uuid, 'Santa Olga', 'santa-olga', 'V1-D-551389')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzeiro do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzeiro do Sul', 'PR', 'cruzeiro-do-sul', 'V1-C-106012', 4106704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532534')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruz Machado/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruz Machado', 'PR', 'cruz-machado', 'V1-C-106008', 4106803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532532')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Cruzmaltina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Cruzmaltina', 'PR', 'cruzmaltina', 'V1-C-106013', 4106852, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533214')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4106852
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

-- Curiúva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Curiúva', 'PR', 'curiuva', 'V1-C-106016', 4107009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532535')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Diamante do Norte/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Diamante do Norte', 'PR', 'diamante-do-norte', 'V1-C-106024', 4107108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532536')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Diamante do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Diamante do Sul', 'PR', 'diamante-do-sul', 'V1-C-106025', 4107124, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533215')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107124
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Diamante D'Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Diamante D''Oeste', 'PR', 'diamante-doeste', 'V1-C-106023', 4107157, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532537')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107157
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Dois Vizinhos/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Dois Vizinhos', 'PR', 'dois-vizinhos', 'V1-C-106030', 4107207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532538')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Douradina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Douradina', 'PR', 'douradina', 'V1-C-106033', 4107256, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532539'),
  (NULL::uuid, 'Jardim Indo Ivaí', 'jardim-indo-ivai', 'V1-D-541937'),
  (NULL::uuid, 'Vila Formosa', 'vila-formosa', 'V1-D-541943')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107256
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Doutor Camargo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Doutor Camargo', 'PR', 'doutor-camargo', 'V1-C-106035', 4107306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532540')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Enéas Marques/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Enéas Marques', 'PR', 'eneas-marques', 'V1-C-106046', 4107405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532542')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Engenheiro Beltrão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Engenheiro Beltrão', 'PR', 'engenheiro-beltrao', 'V1-C-106047', 4107504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532543'),
  (NULL::uuid, 'Ivailândia', 'ivailandia', 'V1-D-548799')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Esperança Nova/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Esperança Nova', 'PR', 'esperanca-nova', 'V1-C-106051', 4107520, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531779')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107520
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Entre Rios do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Entre Rios do Oeste', 'PR', 'entre-rios-do-oeste', 'V1-C-106049', 4107538, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532544')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107538
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Espigão Alto do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Espigão Alto do Iguaçu', 'PR', 'espigao-alto-do-iguacu', 'V1-C-106052', 4107546, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533216')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107546
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Farol/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Farol', 'PR', 'farol', 'V1-C-106059', 4107553, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533217')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107553
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Faxinal/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Faxinal', 'PR', 'faxinal', 'V1-C-106061', 4107603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532545')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107603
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

-- Fênix/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fênix', 'PR', 'fenix', 'V1-C-106072', 4107702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532547')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Fernandes Pinheiro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Fernandes Pinheiro', 'PR', 'fernandes-pinheiro', 'V1-C-106073', 4107736, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533218')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107736
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Figueira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Figueira', 'PR', 'figueira', 'V1-C-106077', 4107751, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532549')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107751
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Floraí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Floraí', 'PR', 'florai', 'V1-C-106082', 4107801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532550')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Flor da Serra do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Flor da Serra do Sul', 'PR', 'flor-da-serra-do-sul', 'V1-C-106081', 4107850, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533219')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107850
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Floresta/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Floresta', 'PR', 'floresta', 'V1-C-106083', 4107900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532551')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4107900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Florestópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Florestópolis', 'PR', 'florestopolis', 'V1-C-106084', 4108007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532552')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Flórida/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Flórida', 'PR', 'florida', 'V1-C-106086', 4108106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532553'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492771')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Formosa do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Formosa do Oeste', 'PR', 'formosa-do-oeste', 'V1-C-106090', 4108205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532554')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Foz do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Foz do Iguaçu', 'PR', 'foz-do-iguacu', 'V1-C-106091', 4108304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto São Francisco', 'alto-sao-francisco', 'V1-D-508694'),
  (NULL::uuid, 'Arroio Leão', 'arroio-leao', 'V1-D-554422'),
  (NULL::uuid, 'Beverly Falls Park', 'beverly-falls-park', 'V1-D-508695'),
  (NULL::uuid, 'Campos do Iguaçu', 'campos-do-iguacu', 'V1-D-508697'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508698'),
  (NULL::uuid, 'Chácara Dom Emílio', 'chacara-dom-emilio', 'V1-D-508699'),
  (NULL::uuid, 'Chácara Iguacu', 'chacara-iguacu', 'V1-D-508700'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-534939'),
  (NULL::uuid, 'Cidade Nova II', 'cidade-nova-ii', 'V1-D-541356'),
  (NULL::uuid, 'Cohapar I', 'cohapar-i', 'V1-D-508701'),
  (NULL::uuid, 'Cohapar II', 'cohapar-ii', 'V1-D-508702'),
  (NULL::uuid, 'Cohapar III', 'cohapar-iii', 'V1-D-508703'),
  (NULL::uuid, 'Condomínio Izadora Parque', 'condominio-izadora-parque', 'V1-D-508705'),
  (NULL::uuid, 'Condomínio de Lazer Helena', 'condominio-de-lazer-helena', 'V1-D-508704'),
  (NULL::uuid, 'Conjunto B', 'conjunto-b', 'V1-D-508707'),
  (NULL::uuid, 'Conjunto Habitacional Buba', 'conjunto-habitacional-buba', 'V1-D-554154'),
  (NULL::uuid, 'Conjunto Habitacional Fernanda', 'conjunto-habitacional-fernanda', 'V1-D-508709'),
  (NULL::uuid, 'Conjunto Habitacional Novo Mundo', 'conjunto-habitacional-novo-mundo', 'V1-D-508710'),
  (NULL::uuid, 'Conjunto Habitacional Parque Imperatriz', 'conjunto-habitacional-parque-imperatriz', 'V1-D-539078'),
  (NULL::uuid, 'Conjunto Habitacional Plazza', 'conjunto-habitacional-plazza', 'V1-D-508711'),
  (NULL::uuid, 'Conjunto Habitacional Tucurui', 'conjunto-habitacional-tucurui', 'V1-D-508712'),
  (NULL::uuid, 'Conjunto Libra', 'conjunto-libra', 'V1-D-508713'),
  (NULL::uuid, 'Conjunto Libra II', 'conjunto-libra-ii', 'V1-D-508714'),
  (NULL::uuid, 'Conjunto Residencial Apora', 'conjunto-residencial-apora', 'V1-D-508715'),
  (NULL::uuid, 'Conjunto Residencial Dourados', 'conjunto-residencial-dourados', 'V1-D-543173'),
  (NULL::uuid, 'Conjunto Residencial Graúna', 'conjunto-residencial-grauna', 'V1-D-508716'),
  (NULL::uuid, 'Conjunto Residencial Sol de Maio', 'conjunto-residencial-sol-de-maio', 'V1-D-508717'),
  (NULL::uuid, 'Conjunto Residencial Yang Ming', 'conjunto-residencial-yang-ming', 'V1-D-508718'),
  (NULL::uuid, 'Cr 1', 'cr-1', 'V1-D-508719'),
  (NULL::uuid, 'Distrito Industrial', 'distrito-industrial', 'V1-D-508720'),
  (NULL::uuid, 'Foz do Iguacu', 'foz-do-iguacu', 'V1-D-508721'),
  (NULL::uuid, 'Imóvel Alwin', 'imovel-alwin', 'V1-D-550382'),
  (NULL::uuid, 'Imóvel Cataratas - Gleba II', 'imovel-cataratas-gleba-ii', 'V1-D-549321'),
  (NULL::uuid, 'Imóvel Cataratas - Gleba III', 'imovel-cataratas-gleba-iii', 'V1-D-549322'),
  (NULL::uuid, 'Imóvel Foz do Iguaçu - Parte I', 'imovel-foz-do-iguacu-parte-i', 'V1-D-549318'),
  (NULL::uuid, 'Imóvel Foz do Iguaçu - Parte II', 'imovel-foz-do-iguacu-parte-ii', 'V1-D-549319'),
  (NULL::uuid, 'Imóvel Tamanduazinho', 'imovel-tamanduazinho', 'V1-D-508722'),
  (NULL::uuid, 'Jardim Acaray', 'jardim-acaray', 'V1-D-508723'),
  (NULL::uuid, 'Jardim Alice', 'jardim-alice', 'V1-D-508724'),
  (NULL::uuid, 'Jardim Alice I', 'jardim-alice-i', 'V1-D-508725'),
  (NULL::uuid, 'Jardim Alice II', 'jardim-alice-ii', 'V1-D-508726'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-508727'),
  (NULL::uuid, 'Jardim Amazonas', 'jardim-amazonas', 'V1-D-508728'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-508729'),
  (NULL::uuid, 'Jardim Ana Cristina', 'jardim-ana-cristina', 'V1-D-508730'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-508732'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-508733'),
  (NULL::uuid, 'Jardim Belvedere I', 'jardim-belvedere-i', 'V1-D-508734'),
  (NULL::uuid, 'Jardim Belvedere II', 'jardim-belvedere-ii', 'V1-D-508735'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-508736'),
  (NULL::uuid, 'Jardim Caiobá', 'jardim-caioba', 'V1-D-552167'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-508737'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-508738'),
  (NULL::uuid, 'Jardim Canadá II', 'jardim-canada-ii', 'V1-D-552359'),
  (NULL::uuid, 'Jardim Cecília', 'jardim-cecilia', 'V1-D-508739'),
  (NULL::uuid, 'Jardim Cedro', 'jardim-cedro', 'V1-D-508740'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-508741'),
  (NULL::uuid, 'Jardim Cláudia', 'jardim-claudia', 'V1-D-508742'),
  (NULL::uuid, 'Jardim Coimbra', 'jardim-coimbra', 'V1-D-508743'),
  (NULL::uuid, 'Jardim Congonhas', 'jardim-congonhas', 'V1-D-543180'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-508746'),
  (NULL::uuid, 'Jardim Copacabana II', 'jardim-copacabana-ii', 'V1-D-508747'),
  (NULL::uuid, 'Jardim Cristina', 'jardim-cristina', 'V1-D-508748'),
  (NULL::uuid, 'Jardim Curitiba IV', 'jardim-curitiba-iv', 'V1-D-508749'),
  (NULL::uuid, 'Jardim Curitibano', 'jardim-curitibano', 'V1-D-508750'),
  (NULL::uuid, 'Jardim Curitibano I', 'jardim-curitibano-i', 'V1-D-508751'),
  (NULL::uuid, 'Jardim Curitibano II', 'jardim-curitibano-ii', 'V1-D-508752'),
  (NULL::uuid, 'Jardim Curitibano III', 'jardim-curitibano-iii', 'V1-D-508753'),
  (NULL::uuid, 'Jardim Curitibano IV', 'jardim-curitibano-iv', 'V1-D-508754'),
  (NULL::uuid, 'Jardim Dom Miguel Osman', 'jardim-dom-miguel-osman', 'V1-D-508763'),
  (NULL::uuid, 'Jardim Dom Pedro I', 'jardim-dom-pedro-i', 'V1-D-508764'),
  (NULL::uuid, 'Jardim Don Ricardo', 'jardim-don-ricardo', 'V1-D-508765'),
  (NULL::uuid, 'Jardim Dona Fátima Osman', 'jardim-dona-fatima-osman', 'V1-D-508766'),
  (NULL::uuid, 'Jardim Dona Leila', 'jardim-dona-leila', 'V1-D-508767'),
  (NULL::uuid, 'Jardim Duarte', 'jardim-duarte', 'V1-D-508769'),
  (NULL::uuid, 'Jardim Eldorado', 'jardim-eldorado', 'V1-D-508770'),
  (NULL::uuid, 'Jardim Eliza', 'jardim-eliza', 'V1-D-508771'),
  (NULL::uuid, 'Jardim Eliza I', 'jardim-eliza-i', 'V1-D-508772'),
  (NULL::uuid, 'Jardim Eliza II', 'jardim-eliza-ii', 'V1-D-508773'),
  (NULL::uuid, 'Jardim Esmeralda', 'jardim-esmeralda', 'V1-D-508774'),
  (NULL::uuid, 'Jardim Estrela', 'jardim-estrela', 'V1-D-508775'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-508776'),
  (NULL::uuid, 'Jardim Evangélico', 'jardim-evangelico', 'V1-D-508777'),
  (NULL::uuid, 'Jardim Florença', 'jardim-florenca', 'V1-D-508779'),
  (NULL::uuid, 'Jardim Floresta', 'jardim-floresta', 'V1-D-508780'),
  (NULL::uuid, 'Jardim Guarapuava', 'jardim-guarapuava', 'V1-D-508783'),
  (NULL::uuid, 'Jardim Guarapuava II', 'jardim-guarapuava-ii', 'V1-D-508784'),
  (NULL::uuid, 'Jardim Guaíra', 'jardim-guaira', 'V1-D-508781'),
  (NULL::uuid, 'Jardim Iara', 'jardim-iara', 'V1-D-508785'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-508786'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-508787'),
  (NULL::uuid, 'Jardim Ipê', 'jardim-ipe', 'V1-D-508788'),
  (NULL::uuid, 'Jardim Ipê II', 'jardim-ipe-ii', 'V1-D-508789'),
  (NULL::uuid, 'Jardim Ipê III', 'jardim-ipe-iii', 'V1-D-508790'),
  (NULL::uuid, 'Jardim Irmã', 'jardim-irma', 'V1-D-508791'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-508792'),
  (NULL::uuid, 'Jardim Itamaraty', 'jardim-itamaraty', 'V1-D-508793'),
  (NULL::uuid, 'Jardim Jasmim', 'jardim-jasmim', 'V1-D-508794'),
  (NULL::uuid, 'Jardim João Paulo II', 'jardim-joao-paulo-ii', 'V1-D-508795'),
  (NULL::uuid, 'Jardim Jupira', 'jardim-jupira', 'V1-D-508796'),
  (NULL::uuid, 'Jardim Lancaster', 'jardim-lancaster', 'V1-D-508798'),
  (NULL::uuid, 'Jardim Lancaster II', 'jardim-lancaster-ii', 'V1-D-508800'),
  (NULL::uuid, 'Jardim Lancaster IV', 'jardim-lancaster-iv', 'V1-D-508801'),
  (NULL::uuid, 'Jardim Lancaster V', 'jardim-lancaster-v', 'V1-D-508802'),
  (NULL::uuid, 'Jardim Langwinski', 'jardim-langwinski', 'V1-D-543154'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-508803'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-508804'),
  (NULL::uuid, 'Jardim Madre Tereza ll', 'jardim-madre-tereza-ll', 'V1-D-543174'),
  (NULL::uuid, 'Jardim Manaus', 'jardim-manaus', 'V1-D-508805'),
  (NULL::uuid, 'Jardim Maravilha', 'jardim-maravilha', 'V1-D-508806'),
  (NULL::uuid, 'Jardim Marisa', 'jardim-marisa', 'V1-D-508807'),
  (NULL::uuid, 'Jardim Morenita', 'jardim-morenita', 'V1-D-550424'),
  (NULL::uuid, 'Jardim Morenita ll', 'jardim-morenita-ll', 'V1-D-543251'),
  (NULL::uuid, 'Jardim Mônaco', 'jardim-monaco', 'V1-D-508808'),
  (NULL::uuid, 'Jardim N Horizonte', 'jardim-n-horizonte', 'V1-D-508809'),
  (NULL::uuid, 'Jardim Nacional', 'jardim-nacional', 'V1-D-508810'),
  (NULL::uuid, 'Jardim Naipi', 'jardim-naipi', 'V1-D-508811'),
  (NULL::uuid, 'Jardim Niterói', 'jardim-niteroi', 'V1-D-508812'),
  (NULL::uuid, 'Jardim Norma', 'jardim-norma', 'V1-D-508813'),
  (NULL::uuid, 'Jardim Nossa Senhora da Luz', 'jardim-nossa-senhora-da-luz', 'V1-D-508814'),
  (NULL::uuid, 'Jardim Olaria', 'jardim-olaria', 'V1-D-508815'),
  (NULL::uuid, 'Jardim Olivia', 'jardim-olivia', 'V1-D-508816'),
  (NULL::uuid, 'Jardim Oriente', 'jardim-oriente', 'V1-D-508817'),
  (NULL::uuid, 'Jardim Pacaembu', 'jardim-pacaembu', 'V1-D-508818'),
  (NULL::uuid, 'Jardim Panorama', 'jardim-panorama', 'V1-D-508819'),
  (NULL::uuid, 'Jardim Panorama II', 'jardim-panorama-ii', 'V1-D-508820'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-508821'),
  (NULL::uuid, 'Jardim Petropólis', 'jardim-petropolis', 'V1-D-508822'),
  (NULL::uuid, 'Jardim Polo Centro', 'jardim-polo-centro', 'V1-D-508823'),
  (NULL::uuid, 'Jardim Polônia', 'jardim-polonia', 'V1-D-508744'),
  (NULL::uuid, 'Jardim Porto Belo', 'jardim-porto-belo', 'V1-D-508824'),
  (NULL::uuid, 'Jardim Princesa Daiana', 'jardim-princesa-daiana', 'V1-D-508825'),
  (NULL::uuid, 'Jardim Quinta do Sol', 'jardim-quinta-do-sol', 'V1-D-508826'),
  (NULL::uuid, 'Jardim Renato Festugato', 'jardim-renato-festugato', 'V1-D-508778'),
  (NULL::uuid, 'Jardim Residencial Atlanta', 'jardim-residencial-atlanta', 'V1-D-508827'),
  (NULL::uuid, 'Jardim Residencial Bela Vista', 'jardim-residencial-bela-vista', 'V1-D-508828'),
  (NULL::uuid, 'Jardim Residencial Cataratas', 'jardim-residencial-cataratas', 'V1-D-508829'),
  (NULL::uuid, 'Jardim Residencial São Roque', 'jardim-residencial-sao-roque', 'V1-D-508830'),
  (NULL::uuid, 'Jardim Rose Magalhães', 'jardim-rose-magalhaes', 'V1-D-543153'),
  (NULL::uuid, 'Jardim Santa Cecília', 'jardim-santa-cecilia', 'V1-D-508831'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-508832'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-508833'),
  (NULL::uuid, 'Jardim Social I', 'jardim-social-i', 'V1-D-508842'),
  (NULL::uuid, 'Jardim Social II', 'jardim-social-ii', 'V1-D-508843'),
  (NULL::uuid, 'Jardim Soledade', 'jardim-soledade', 'V1-D-508844'),
  (NULL::uuid, 'Jardim São Bento', 'jardim-sao-bento', 'V1-D-508834'),
  (NULL::uuid, 'Jardim São Luiz', 'jardim-sao-luiz', 'V1-D-540310'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-508835'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-508836'),
  (NULL::uuid, 'Jardim São Paulo I', 'jardim-sao-paulo-i', 'V1-D-508837'),
  (NULL::uuid, 'Jardim São Paulo II', 'jardim-sao-paulo-ii', 'V1-D-508838'),
  (NULL::uuid, 'Jardim São Rafael I', 'jardim-sao-rafael-i', 'V1-D-508839'),
  (NULL::uuid, 'Jardim São Rafael II', 'jardim-sao-rafael-ii', 'V1-D-508840'),
  (NULL::uuid, 'Jardim São Roque III', 'jardim-sao-roque-iii', 'V1-D-550343'),
  (NULL::uuid, 'Jardim Tarobá', 'jardim-taroba', 'V1-D-508845'),
  (NULL::uuid, 'Jardim Terra e Lar', 'jardim-terra-e-lar', 'V1-D-508846'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-508847'),
  (NULL::uuid, 'Jardim Vale do Sol', 'jardim-vale-do-sol', 'V1-D-508848'),
  (NULL::uuid, 'Jardim Vasco da Gama', 'jardim-vasco-da-gama', 'V1-D-508849'),
  (NULL::uuid, 'Jardim Veneza', 'jardim-veneza', 'V1-D-508850'),
  (NULL::uuid, 'Jardim Veraneio', 'jardim-veraneio', 'V1-D-508851'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-508852'),
  (NULL::uuid, 'Jardim das Bandeiras', 'jardim-das-bandeiras', 'V1-D-508755'),
  (NULL::uuid, 'Jardim das Flores', 'jardim-das-flores', 'V1-D-508756'),
  (NULL::uuid, 'Jardim das Laranjeiras', 'jardim-das-laranjeiras', 'V1-D-508757'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-508758'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-508759'),
  (NULL::uuid, 'Jardim das Palmeiras II', 'jardim-das-palmeiras-ii', 'V1-D-508760'),
  (NULL::uuid, 'Jardim do Horto', 'jardim-do-horto', 'V1-D-508761'),
  (NULL::uuid, 'Jardim do Norte', 'jardim-do-norte', 'V1-D-508762'),
  (NULL::uuid, 'Lago dos Cisnes', 'lago-dos-cisnes', 'V1-D-508853'),
  (NULL::uuid, 'Loteamento Bela Vista', 'loteamento-bela-vista', 'V1-D-543177'),
  (NULL::uuid, 'Loteamento Bourbon', 'loteamento-bourbon', 'V1-D-508854'),
  (NULL::uuid, 'Loteamento Budel', 'loteamento-budel', 'V1-D-508873'),
  (NULL::uuid, 'Loteamento Campos do Iguaçu', 'loteamento-campos-do-iguacu', 'V1-D-508855'),
  (NULL::uuid, 'Loteamento Comercial e Residencial Cataratas', 'loteamento-comercial-e-residencial-cataratas', 'V1-D-508856'),
  (NULL::uuid, 'Loteamento Dona Amanda', 'loteamento-dona-amanda', 'V1-D-508874'),
  (NULL::uuid, 'Loteamento Jardim Colombelli', 'loteamento-jardim-colombelli', 'V1-D-508875'),
  (NULL::uuid, 'Loteamento Jardim Madre Tereza', 'loteamento-jardim-madre-tereza', 'V1-D-554953'),
  (NULL::uuid, 'Loteamento João Gonçalves Batista', 'loteamento-joao-goncalves-batista', 'V1-D-508857'),
  (NULL::uuid, 'Loteamento João Paulo II', 'loteamento-joao-paulo-ii', 'V1-D-508858'),
  (NULL::uuid, 'Loteamento Lindóia', 'loteamento-lindoia', 'V1-D-508859'),
  (NULL::uuid, 'Loteamento Mata Verde', 'loteamento-mata-verde', 'V1-D-508860'),
  (NULL::uuid, 'Loteamento Menger', 'loteamento-menger', 'V1-D-508861'),
  (NULL::uuid, 'Loteamento Novo Mundo', 'loteamento-novo-mundo', 'V1-D-508862'),
  (NULL::uuid, 'Loteamento Paraguaçu', 'loteamento-paraguacu', 'V1-D-508863'),
  (NULL::uuid, 'Loteamento Parque das Três Fronteiras', 'loteamento-parque-das-tres-fronteiras', 'V1-D-554421'),
  (NULL::uuid, 'Loteamento Parque do Patriarco', 'loteamento-parque-do-patriarco', 'V1-D-508864'),
  (NULL::uuid, 'Loteamento Popular 1', 'loteamento-popular-1', 'V1-D-508865'),
  (NULL::uuid, 'Loteamento Residencial Cohiguaçu', 'loteamento-residencial-cohiguacu', 'V1-D-543259'),
  (NULL::uuid, 'Loteamento Residencial Jacqueline', 'loteamento-residencial-jacqueline', 'V1-D-543175'),
  (NULL::uuid, 'Loteamento Residencial Lagoa Dourada', 'loteamento-residencial-lagoa-dourada', 'V1-D-554855'),
  (NULL::uuid, 'Loteamento Residencial Lagoa Vermelha', 'loteamento-residencial-lagoa-vermelha', 'V1-D-508866'),
  (NULL::uuid, 'Loteamento Roth', 'loteamento-roth', 'V1-D-508867'),
  (NULL::uuid, 'Loteamento Santos Guglielme', 'loteamento-santos-guglielme', 'V1-D-508868'),
  (NULL::uuid, 'Loteamento Tres Lagoas', 'loteamento-tres-lagoas', 'V1-D-508869'),
  (NULL::uuid, 'Loteamento Universitário das Américas', 'loteamento-universitario-das-americas', 'V1-D-508870'),
  (NULL::uuid, 'Loteamento Universitário das Américas II', 'loteamento-universitario-das-americas-ii', 'V1-D-508871'),
  (NULL::uuid, 'Loteamento Witt', 'loteamento-witt', 'V1-D-508872'),
  (NULL::uuid, 'Maracanã', 'maracana', 'V1-D-508876'),
  (NULL::uuid, 'Mata Verde', 'mata-verde', 'V1-D-508877'),
  (NULL::uuid, 'Mutirão', 'mutirao', 'V1-D-508878'),
  (NULL::uuid, 'Novo Mundo', 'novo-mundo', 'V1-D-508879'),
  (NULL::uuid, 'Parque Imperatriz', 'parque-imperatriz', 'V1-D-508881'),
  (NULL::uuid, 'Parque Industrial e Comercial São Paulo', 'parque-industrial-e-comercial-sao-paulo', 'V1-D-508882'),
  (NULL::uuid, 'Parque Monjolo', 'parque-monjolo', 'V1-D-508745'),
  (NULL::uuid, 'Parque Nacional do Iguaçu', 'parque-nacional-do-iguacu', 'V1-D-550583'),
  (NULL::uuid, 'Parque Ouro Verde', 'parque-ouro-verde', 'V1-D-508889'),
  (NULL::uuid, 'Parque Presidente', 'parque-presidente', 'V1-D-508890'),
  (NULL::uuid, 'Parque Presidente I', 'parque-presidente-i', 'V1-D-508891'),
  (NULL::uuid, 'Parque Presidente II', 'parque-presidente-ii', 'V1-D-508892'),
  (NULL::uuid, 'Parque Residencial Itália', 'parque-residencial-italia', 'V1-D-508893'),
  (NULL::uuid, 'Parque Residencial Karla', 'parque-residencial-karla', 'V1-D-508797'),
  (NULL::uuid, 'Parque Residencial Lagoa Azul', 'parque-residencial-lagoa-azul', 'V1-D-543172'),
  (NULL::uuid, 'Parque Residencial Morumbi', 'parque-residencial-morumbi', 'V1-D-508884'),
  (NULL::uuid, 'Parque Residencial Morumbi II', 'parque-residencial-morumbi-ii', 'V1-D-508886'),
  (NULL::uuid, 'Parque Residencial Morumbi III', 'parque-residencial-morumbi-iii', 'V1-D-508887'),
  (NULL::uuid, 'Parque Residencial Morumbi IV', 'parque-residencial-morumbi-iv', 'V1-D-508888'),
  (NULL::uuid, 'Parque Residencial Santa Rita', 'parque-residencial-santa-rita', 'V1-D-508895'),
  (NULL::uuid, 'Parque Residencial Três Bandeiras', 'parque-residencial-tres-bandeiras', 'V1-D-508896'),
  (NULL::uuid, 'Parque Três Fronteiras', 'parque-tres-fronteiras', 'V1-D-508897'),
  (NULL::uuid, 'Parque dos Passaros', 'parque-dos-passaros', 'V1-D-508880'),
  (NULL::uuid, 'Pilar Parque Campestre', 'pilar-parque-campestre', 'V1-D-508898'),
  (NULL::uuid, 'Portal da Foz', 'portal-da-foz', 'V1-D-508899'),
  (NULL::uuid, 'Porto Belo', 'porto-belo', 'V1-D-508900'),
  (NULL::uuid, 'Profilurb', 'profilurb', 'V1-D-508901'),
  (NULL::uuid, 'Profilurb I', 'profilurb-i', 'V1-D-508902'),
  (NULL::uuid, 'Profilurb II', 'profilurb-ii', 'V1-D-508903'),
  (NULL::uuid, 'Remanso Grande', 'remanso-grande', 'V1-D-554198'),
  (NULL::uuid, 'Santa Terezinha', 'santa-terezinha', 'V1-D-508904'),
  (NULL::uuid, 'São José Operário', 'sao-jose-operario', 'V1-D-551634'),
  (NULL::uuid, 'Três Lagoas', 'tres-lagoas', 'V1-D-508905'),
  (NULL::uuid, 'Três Pinheiros', 'tres-pinheiros', 'V1-D-508906'),
  (NULL::uuid, 'Vila Adriana', 'vila-adriana', 'V1-D-508907'),
  (NULL::uuid, 'Vila Adriana II', 'vila-adriana-ii', 'V1-D-508908'),
  (NULL::uuid, 'Vila Anita Garibaldi', 'vila-anita-garibaldi', 'V1-D-549317'),
  (NULL::uuid, 'Vila B', 'vila-b', 'V1-D-508909'),
  (NULL::uuid, 'Vila Boa Esperança', 'vila-boa-esperanca', 'V1-D-508910'),
  (NULL::uuid, 'Vila Bom Jesus', 'vila-bom-jesus', 'V1-D-508911'),
  (NULL::uuid, 'Vila Borges', 'vila-borges', 'V1-D-508912'),
  (NULL::uuid, 'Vila Brasília', 'vila-brasilia', 'V1-D-508913'),
  (NULL::uuid, 'Vila Braz', 'vila-braz', 'V1-D-554194'),
  (NULL::uuid, 'Vila C', 'vila-c', 'V1-D-508708'),
  (NULL::uuid, 'Vila CB-1', 'vila-cb-1', 'V1-D-508915'),
  (NULL::uuid, 'Vila Carima', 'vila-carima', 'V1-D-508914'),
  (NULL::uuid, 'Vila Guarani', 'vila-guarani', 'V1-D-508916'),
  (NULL::uuid, 'Vila Itajubá', 'vila-itajuba', 'V1-D-508917'),
  (NULL::uuid, 'Vila Maracanã', 'vila-maracana', 'V1-D-508918'),
  (NULL::uuid, 'Vila Matilde', 'vila-matilde', 'V1-D-508919'),
  (NULL::uuid, 'Vila Militar', 'vila-militar', 'V1-D-508920'),
  (NULL::uuid, 'Vila Miranda', 'vila-miranda', 'V1-D-508921'),
  (NULL::uuid, 'Vila Paraguaia', 'vila-paraguaia', 'V1-D-508922'),
  (NULL::uuid, 'Vila Portes', 'vila-portes', 'V1-D-508924'),
  (NULL::uuid, 'Vila Pérola', 'vila-perola', 'V1-D-508923'),
  (NULL::uuid, 'Vila Remígio', 'vila-remigio', 'V1-D-508925'),
  (NULL::uuid, 'Vila Residencial A', 'vila-residencial-a', 'V1-D-508706'),
  (NULL::uuid, 'Vila Shalon', 'vila-shalon', 'V1-D-508929'),
  (NULL::uuid, 'Vila São João', 'vila-sao-joao', 'V1-D-508926'),
  (NULL::uuid, 'Vila São Marcos', 'vila-sao-marcos', 'V1-D-508927'),
  (NULL::uuid, 'Vila São Sebastião', 'vila-sao-sebastiao', 'V1-D-508928'),
  (NULL::uuid, 'Vila Yolanda', 'vila-yolanda', 'V1-D-508930')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Francisco Alves/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Francisco Alves', 'PR', 'francisco-alves', 'V1-C-106093', 4108320, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532555')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108320
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Francisco Beltrão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Francisco Beltrão', 'PR', 'francisco-beltrao', 'V1-C-106094', 4108403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-530733'),
  (NULL::uuid, 'Alvorada', 'alvorada', 'V1-D-508931'),
  (NULL::uuid, 'Antônio de Paiva Cantelmo', 'antonio-de-paiva-cantelmo', 'V1-D-508937'),
  (NULL::uuid, 'Cango', 'cango', 'V1-D-508932'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508933'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-508934'),
  (NULL::uuid, 'Guanabara', 'guanabara', 'V1-D-508935'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-508936'),
  (NULL::uuid, 'Jardim Floresta', 'jardim-floresta', 'V1-D-508938'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-552022'),
  (NULL::uuid, 'Júpiter', 'jupiter', 'V1-D-555117'),
  (NULL::uuid, 'Luther King', 'luther-king', 'V1-D-508942'),
  (NULL::uuid, 'Marrecas', 'marrecas', 'V1-D-508944'),
  (NULL::uuid, 'Miniguaçu', 'miniguacu', 'V1-D-508943'),
  (NULL::uuid, 'Nossa Senhora Aparecida', 'nossa-senhora-aparecida', 'V1-D-508946'),
  (NULL::uuid, 'Nova Petrópolis', 'nova-petropolis', 'V1-D-530360'),
  (NULL::uuid, 'Novo Mundo', 'novo-mundo', 'V1-D-508939'),
  (NULL::uuid, 'Padre Ulrico', 'padre-ulrico', 'V1-D-530362'),
  (NULL::uuid, 'Pinheirinho', 'pinheirinho', 'V1-D-508948'),
  (NULL::uuid, 'Pinheirão', 'pinheirao', 'V1-D-554004'),
  (NULL::uuid, 'Presidente Kennedy', 'presidente-kennedy', 'V1-D-508949'),
  (NULL::uuid, 'Sadia', 'sadia', 'V1-D-508950'),
  (NULL::uuid, 'Seminário', 'seminario', 'V1-D-508953'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-508951'),
  (NULL::uuid, 'São Miguel', 'sao-miguel', 'V1-D-508952'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-508955'),
  (NULL::uuid, 'Água Branca', 'agua-branca', 'V1-D-530361')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Foz do Jordão/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Foz do Jordão', 'PR', 'foz-do-jordao', 'V1-C-106092', 4108452, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533220'),
  (NULL::uuid, 'Vila Copel', 'vila-copel', 'V1-D-541654')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108452
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- General Carneiro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'General Carneiro', 'PR', 'general-carneiro', 'V1-C-106104', 4108502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532556')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Godoy Moreira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Godoy Moreira', 'PR', 'godoy-moreira', 'V1-C-106107', 4108551, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532557')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108551
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Goioerê/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Goioerê', 'PR', 'goioere', 'V1-C-106108', 4108601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531145')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Goioxim/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Goioxim', 'PR', 'goioxim', 'V1-C-106109', 4108650, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533221')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108650
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Grandes Rios/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Grandes Rios', 'PR', 'grandes-rios', 'V1-C-106113', 4108700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532558')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaíra/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaíra', 'PR', 'guaira', 'V1-C-106115', 4108809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bela Vista do Oeste', 'bela-vista-do-oeste', 'V1-D-550349'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532559'),
  (NULL::uuid, 'Vila Malvina', 'vila-malvina', 'V1-D-492770')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guairaçá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guairaçá', 'PR', 'guairaca', 'V1-C-106118', 4108908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497120')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guamiranga/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guamiranga', 'PR', 'guamiranga', 'V1-C-106120', 4108957, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533222')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4108957
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guapirama/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guapirama', 'PR', 'guapirama', 'V1-C-106122', 4109005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532560')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaporema/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaporema', 'PR', 'guaporema', 'V1-C-106124', 4109104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532561')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraci/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraci', 'PR', 'guaraci', 'V1-C-106126', 4109203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532562')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraniaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraniaçu', 'PR', 'guaraniacu', 'V1-C-106130', 4109302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532563')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guarapuava/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guarapuava', 'PR', 'guarapuava', 'V1-C-106131', 4109401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto Cascavel', 'alto-cascavel', 'V1-D-508956'),
  (NULL::uuid, 'Alto da XV', 'alto-da-xv', 'V1-D-508957'),
  (NULL::uuid, 'Batel', 'batel', 'V1-D-508958'),
  (NULL::uuid, 'Bonsucesso', 'bonsucesso', 'V1-D-508959'),
  (NULL::uuid, 'Boqueirão', 'boqueirao', 'V1-D-508960'),
  (NULL::uuid, 'Cascavel', 'cascavel', 'V1-D-508961'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508962'),
  (NULL::uuid, 'Conradinho', 'conradinho', 'V1-D-508963'),
  (NULL::uuid, 'Dos Estados', 'dos-estados', 'V1-D-508964'),
  (NULL::uuid, 'Imóvel Morro Alto', 'imovel-morro-alto', 'V1-D-530248'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-508965'),
  (NULL::uuid, 'Jardim das Américas', 'jardim-das-americas', 'V1-D-508966'),
  (NULL::uuid, 'Morro Alto', 'morro-alto', 'V1-D-508967'),
  (NULL::uuid, 'Primavera', 'primavera', 'V1-D-508968'),
  (NULL::uuid, 'Santa Cruz', 'santa-cruz', 'V1-D-508969'),
  (NULL::uuid, 'Santana', 'santana', 'V1-D-508970'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-508971'),
  (NULL::uuid, 'Trianon', 'trianon', 'V1-D-508972'),
  (NULL::uuid, 'Vila Bela', 'vila-bela', 'V1-D-508973'),
  (NULL::uuid, 'Vila Carli', 'vila-carli', 'V1-D-508974'),
  (NULL::uuid, 'Vila Jordão', 'vila-jordao', 'V1-D-530139')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaraqueçaba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaraqueçaba', 'PR', 'guaraquecaba', 'V1-C-106133', 4109500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532470'),
  (NULL::uuid, 'Tagaçaba', 'tagacaba', 'V1-D-495397'),
  (NULL::uuid, 'Tibicanga', 'tibicanga', 'V1-D-551381')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Guaratuba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Guaratuba', 'PR', 'guaratuba', 'V1-C-106135', 4109609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Balneário Eliane', 'balneario-eliane', 'V1-D-499061'),
  (NULL::uuid, 'Brejatuba', 'brejatuba', 'V1-D-499188'),
  (NULL::uuid, 'Canela', 'canela', 'V1-D-491194'),
  (NULL::uuid, 'Carvoeiro', 'carvoeiro', 'V1-D-491193'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532466'),
  (NULL::uuid, 'Cohapar', 'cohapar', 'V1-D-498746'),
  (NULL::uuid, 'Coroados', 'coroados', 'V1-D-498908'),
  (NULL::uuid, 'Cubatão', 'cubatao', 'V1-D-548808'),
  (NULL::uuid, 'Figueira', 'figueira', 'V1-D-498904'),
  (NULL::uuid, 'Jardim Estoril', 'jardim-estoril', 'V1-D-498909'),
  (NULL::uuid, 'Jardim Jurimar', 'jardim-jurimar', 'V1-D-493145'),
  (NULL::uuid, 'Mirim', 'mirim', 'V1-D-499648'),
  (NULL::uuid, 'Nereidas', 'nereidas', 'V1-D-550350'),
  (NULL::uuid, 'Piçarras', 'picarras', 'V1-D-499123'),
  (NULL::uuid, 'Praia Central', 'praia-central', 'V1-D-495002'),
  (NULL::uuid, 'Praia das Canoas', 'praia-das-canoas', 'V1-D-494332'),
  (NULL::uuid, 'Prainha', 'prainha', 'V1-D-491863'),
  (NULL::uuid, 'Santa Helena', 'santa-helena', 'V1-D-492927'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-556192')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Honório Serpa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Honório Serpa', 'PR', 'honorio-serpa', 'V1-C-106145', 4109658, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533223')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109658
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibaiti/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibaiti', 'PR', 'ibaiti', 'V1-C-106147', 4109708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532564')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibema/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibema', 'PR', 'ibema', 'V1-C-106148', 4109757, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532565')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109757
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ibiporã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ibiporã', 'PR', 'ibipora', 'V1-C-106150', 4109807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532092'),
  (NULL::uuid, 'Jardim San Rafael', 'jardim-san-rafael', 'V1-D-491888'),
  (NULL::uuid, 'Parque Industrial Vila', 'parque-industrial-vila', 'V1-D-491889'),
  (NULL::uuid, 'Vila Nelo', 'vila-nelo', 'V1-D-492769'),
  (NULL::uuid, 'Vila Romana II', 'vila-romana-ii', 'V1-D-490695')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Icaraíma/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Icaraíma', 'PR', 'icaraima', 'V1-C-106152', 4109906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532566')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4109906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iguaraçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iguaraçu', 'PR', 'iguaracu', 'V1-C-106155', 4110003, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alphaville', 'alphaville', 'V1-D-491875'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532567'),
  (NULL::uuid, 'Recanto Cuca Fresca', 'recanto-cuca-fresca', 'V1-D-492200')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110003
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iguatu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iguatu', 'PR', 'iguatu', 'V1-C-106157', 4110052, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533224')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110052
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Imbaú/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Imbaú', 'PR', 'imbau', 'V1-C-106161', 4110078, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533390')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110078
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Imbituva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Imbituva', 'PR', 'imbituva', 'V1-C-106163', 4110102, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532568'),
  (NULL::uuid, 'Vila Cabral', 'vila-cabral', 'V1-D-493147')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110102
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Inácio Martins/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Inácio Martins', 'PR', 'inacio-martins', 'V1-C-106164', 4110201, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532569')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110201
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Inajá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Inajá', 'PR', 'inaja', 'V1-C-106165', 4110300, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532570')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110300
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Indianópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Indianópolis', 'PR', 'indianopolis', 'V1-C-106167', 4110409, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532571')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110409
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ipiranga/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ipiranga', 'PR', 'ipiranga', 'V1-C-106172', 4110508, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536251')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110508
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iporã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iporã', 'PR', 'ipora', 'V1-C-106175', 4110607, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532572')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110607
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iracema do Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iracema do Oeste', 'PR', 'iracema-do-oeste', 'V1-C-106176', 4110656, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532573')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110656
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Irati/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Irati', 'PR', 'irati', 'V1-C-106178', 4110706, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531249')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110706
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Iretama/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Iretama', 'PR', 'iretama', 'V1-C-106180', 4110805, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532574')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110805
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaguajé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaguajé', 'PR', 'itaguaje', 'V1-C-106181', 4110904, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532575')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110904
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaipulândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaipulândia', 'PR', 'itaipulandia', 'V1-C-106183', 4110953, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-538900'),
  (NULL::uuid, 'São José do Itavó', 'sao-jose-do-itavo', 'V1-D-548801')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4110953
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itambaracá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itambaracá', 'PR', 'itambaraca', 'V1-C-106184', 4111001, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532576')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111001
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itambé/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itambé', 'PR', 'itambe', 'V1-C-106185', 4111100, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-536252')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111100
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itapejara d'Oeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itapejara d''Oeste', 'PR', 'itapejara-doeste', 'V1-C-106189', 4111209, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532578')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111209
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaperuçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaperuçu', 'PR', 'itaperucu', 'V1-C-106190', 4111258, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533225')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111258
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Itaúna do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Itaúna do Sul', 'PR', 'itauna-do-sul', 'V1-C-106192', 4111308, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532579')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111308
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ivaí', 'PR', 'ivai', 'V1-C-106194', 4111407, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532580')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111407
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ivaiporã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ivaiporã', 'PR', 'ivaipora', 'V1-C-106196', 4111506, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532581'),
  (NULL::uuid, 'Jacutinga', 'jacutinga', 'V1-D-548798')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111506
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ivaté/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ivaté', 'PR', 'ivate', 'V1-C-106198', 4111555, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532582')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111555
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ivatuba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ivatuba', 'PR', 'ivatuba', 'V1-C-106199', 4111605, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532583'),
  (NULL::uuid, 'IAP', 'iap', 'V1-D-541657')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111605
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaboti/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaboti', 'PR', 'jaboti', 'V1-C-106201', 4111704, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532584')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111704
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jacarezinho/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jacarezinho', 'PR', 'jacarezinho', 'V1-C-106205', 4111803, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532585')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111803
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaguapitã/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaguapitã', 'PR', 'jaguapita', 'V1-C-106211', 4111902, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532586')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4111902
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jaguariaíva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jaguariaíva', 'PR', 'jaguariaiva', 'V1-C-106212', 4112009, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532587'),
  (NULL::uuid, 'Jardim Central', 'jardim-central', 'V1-D-532857')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112009
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jandaia do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jandaia do Sul', 'PR', 'jandaia-do-sul', 'V1-C-106213', 4112108, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532588')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112108
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Janiópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Janiópolis', 'PR', 'janiopolis', 'V1-C-106216', 4112207, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532589')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112207
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Japira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Japira', 'PR', 'japira', 'V1-C-106217', 4112306, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532590')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112306
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Japurá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Japurá', 'PR', 'japura', 'V1-C-106218', 4112405, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532591')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112405
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jardim Alegre/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jardim Alegre', 'PR', 'jardim-alegre', 'V1-C-106221', 4112504, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barra Preta', 'barra-preta', 'V1-D-541935'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532592'),
  (NULL::uuid, 'Jardim Florestal', 'jardim-florestal', 'V1-D-541936')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112504
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jardim Olinda/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jardim Olinda', 'PR', 'jardim-olinda', 'V1-C-106222', 4112603, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532593')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112603
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jataizinho/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jataizinho', 'PR', 'jataizinho', 'V1-C-106226', 4112702, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532594')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112702
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jesuítas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jesuítas', 'PR', 'jesuitas', 'V1-C-106228', 4112751, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532595')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112751
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Joaquim Távora/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Joaquim Távora', 'PR', 'joaquim-tavora', 'V1-C-106230', 4112801, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532596'),
  (NULL::uuid, 'Joaquim Tavora', 'joaquim-tavora', 'V1-D-318095'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-318206')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112801
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jundiaí do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jundiaí do Sul', 'PR', 'jundiai-do-sul', 'V1-C-106234', 4112900, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532597')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112900
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Juranda/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Juranda', 'PR', 'juranda', 'V1-C-106235', 4112959, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532599')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4112959
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Jussara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Jussara', 'PR', 'jussara', 'V1-C-106236', 4113007, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532600')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113007
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Kaloré/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Kaloré', 'PR', 'kalore', 'V1-C-106238', 4113106, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532601')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113106
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lapa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lapa', 'PR', 'lapa', 'V1-C-106254', 4113205, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alves Cardosos', 'alves-cardosos', 'V1-D-541691'),
  (NULL::uuid, 'Barra dos Melos', 'barra-dos-melos', 'V1-D-541694'),
  (NULL::uuid, 'Bonito', 'bonito', 'V1-D-541705'),
  (NULL::uuid, 'Butiá', 'butia', 'V1-D-541692'),
  (NULL::uuid, 'Butiá da Lapa', 'butia-da-lapa', 'V1-D-541452'),
  (NULL::uuid, 'Campina', 'campina', 'V1-D-541682'),
  (NULL::uuid, 'Canoeiros', 'canoeiros', 'V1-D-541704'),
  (NULL::uuid, 'Capão Bonito', 'capao-bonito', 'V1-D-541683'),
  (NULL::uuid, 'Carqueja', 'carqueja', 'V1-D-541699'),
  (NULL::uuid, 'Cento e Doze', 'cento-e-doze', 'V1-D-541702'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531767'),
  (NULL::uuid, 'Colônia Johanesdorf', 'colonia-johanesdorf', 'V1-D-541685'),
  (NULL::uuid, 'Colônia Municipal', 'colonia-municipal', 'V1-D-541451'),
  (NULL::uuid, 'Colônia São Carlos', 'colonia-sao-carlos', 'V1-D-543369'),
  (NULL::uuid, 'Contestado', 'contestado', 'V1-D-541698'),
  (NULL::uuid, 'Faxinal dos Castilhos', 'faxinal-dos-castilhos', 'V1-D-541703'),
  (NULL::uuid, 'Faxinal dos Correias', 'faxinal-dos-correias', 'V1-D-541686'),
  (NULL::uuid, 'Feixo do Boteatuva', 'feixo-do-boteatuva', 'V1-D-541696'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-490683'),
  (NULL::uuid, 'Mariental', 'mariental', 'V1-D-495396'),
  (NULL::uuid, 'Mato Preto', 'mato-preto', 'V1-D-541700'),
  (NULL::uuid, 'Nosso Chão', 'nosso-chao', 'V1-D-541450'),
  (NULL::uuid, 'Núcleo Leiteiro', 'nucleo-leiteiro', 'V1-D-541688'),
  (NULL::uuid, 'Palmital de Baixo', 'palmital-de-baixo', 'V1-D-541926'),
  (NULL::uuid, 'Passa Dois', 'passa-dois', 'V1-D-541684'),
  (NULL::uuid, 'Pedra Lisa', 'pedra-lisa', 'V1-D-541689'),
  (NULL::uuid, 'Potreiro', 'potreiro', 'V1-D-494665'),
  (NULL::uuid, 'Restinga', 'restinga', 'V1-D-541697'),
  (NULL::uuid, 'Rio da Areia', 'rio-da-areia', 'V1-D-541701'),
  (NULL::uuid, 'Rio da Várzea', 'rio-da-varzea', 'V1-D-541687'),
  (NULL::uuid, 'Santo Amaro', 'santo-amaro', 'V1-D-541693'),
  (NULL::uuid, 'Stingler', 'stingler', 'V1-D-493544'),
  (NULL::uuid, 'São Bento', 'sao-bento', 'V1-D-541695'),
  (NULL::uuid, 'São João do Caiva', 'sao-joao-do-caiva', 'V1-D-541690'),
  (NULL::uuid, 'Veadeiros', 'veadeiros', 'V1-D-495395'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-494732'),
  (NULL::uuid, 'Wilson Montenegro', 'wilson-montenegro', 'V1-D-491284')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113205
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Laranjal/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Laranjal', 'PR', 'laranjal', 'V1-C-106256', 4113254, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533226')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113254
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Laranjeiras do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Laranjeiras do Sul', 'PR', 'laranjeiras-do-sul', 'V1-C-106257', 4113304, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-508976'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-508977'),
  (NULL::uuid, 'Getúlio Vargas', 'getulio-vargas', 'V1-D-508978'),
  (NULL::uuid, 'São Francisco', 'sao-francisco', 'V1-D-508980'),
  (NULL::uuid, 'Vila Albert', 'vila-albert', 'V1-D-554167'),
  (NULL::uuid, 'Vila Industrial', 'vila-industrial', 'V1-D-508981'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-508975')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113304
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Leópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Leópolis', 'PR', 'leopolis', 'V1-C-106261', 4113403, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532603')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113403
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lidianópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lidianópolis', 'PR', 'lidianopolis', 'V1-C-106263', 4113429, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533227')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113429
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lindoeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lindoeste', 'PR', 'lindoeste', 'V1-C-106264', 4113452, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532608')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113452
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Loanda/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Loanda', 'PR', 'loanda', 'V1-C-106266', 4113502, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532609')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113502
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lobato/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lobato', 'PR', 'lobato', 'V1-C-106267', 4113601, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532610')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113601
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Londrina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Londrina', 'PR', 'londrina', 'V1-C-106268', 4113700, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-508989'),
  (NULL::uuid, 'Alpes', 'alpes', 'V1-D-508999'),
  (NULL::uuid, 'Alto da Boa Vista', 'alto-da-boa-vista', 'V1-D-509003'),
  (NULL::uuid, 'Alto da Colina', 'alto-da-colina', 'V1-D-509004'),
  (NULL::uuid, 'Amaral', 'amaral', 'V1-D-509006'),
  (NULL::uuid, 'Amaro', 'amaro', 'V1-D-509007'),
  (NULL::uuid, 'Amália', 'amalia', 'V1-D-509005'),
  (NULL::uuid, 'Andes', 'andes', 'V1-D-509008'),
  (NULL::uuid, 'Andrade', 'andrade', 'V1-D-509009'),
  (NULL::uuid, 'Antares', 'antares', 'V1-D-509011'),
  (NULL::uuid, 'Antônio M Nogueira Cafezal 4', 'antonio-m-nogueira-cafezal-4', 'V1-D-509012'),
  (NULL::uuid, 'Aparecida', 'aparecida', 'V1-D-509013'),
  (NULL::uuid, 'Aquilles Sthengel', 'aquilles-sthengel', 'V1-D-509014'),
  (NULL::uuid, 'Aragarça', 'aragarca', 'V1-D-509015'),
  (NULL::uuid, 'Araxá', 'araxa', 'V1-D-509017'),
  (NULL::uuid, 'Arco Íris', 'arco-iris', 'V1-D-509018'),
  (NULL::uuid, 'Armindo Guazzi', 'armindo-guazzi', 'V1-D-509020'),
  (NULL::uuid, 'Arpoador', 'arpoador', 'V1-D-509021'),
  (NULL::uuid, 'Arrabal', 'arrabal', 'V1-D-509022'),
  (NULL::uuid, 'Aspen Park Residence', 'aspen-park-residence', 'V1-D-537830'),
  (NULL::uuid, 'Assis', 'assis', 'V1-D-509024'),
  (NULL::uuid, 'Aurora', 'aurora', 'V1-D-509026'),
  (NULL::uuid, 'Bancários', 'bancarios', 'V1-D-509029'),
  (NULL::uuid, 'Bandeirantes', 'bandeirantes', 'V1-D-509030'),
  (NULL::uuid, 'Barbeta', 'barbeta', 'V1-D-509031'),
  (NULL::uuid, 'Barra Grande', 'barra-grande', 'V1-D-509032'),
  (NULL::uuid, 'Barra Vento', 'barra-vento', 'V1-D-509033'),
  (NULL::uuid, 'Bela Suiça', 'bela-suica', 'V1-D-509034'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-509035'),
  (NULL::uuid, 'Boa Vista', 'boa-vista', 'V1-D-509036'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-509037'),
  (NULL::uuid, 'Brasília', 'brasilia', 'V1-D-509040'),
  (NULL::uuid, 'Cafezal', 'cafezal', 'V1-D-509042'),
  (NULL::uuid, 'Caiçaras', 'caicaras', 'V1-D-509044'),
  (NULL::uuid, 'Califórnia', 'california', 'V1-D-509045'),
  (NULL::uuid, 'Cambará', 'cambara', 'V1-D-509046'),
  (NULL::uuid, 'Cambesa', 'cambesa', 'V1-D-509047'),
  (NULL::uuid, 'Cambezinho', 'cambezinho', 'V1-D-509048'),
  (NULL::uuid, 'Campo Belo', 'campo-belo', 'V1-D-509049'),
  (NULL::uuid, 'Canadá', 'canada', 'V1-D-509052'),
  (NULL::uuid, 'Canaã', 'canaa', 'V1-D-509051'),
  (NULL::uuid, 'Caravelle', 'caravelle', 'V1-D-509054'),
  (NULL::uuid, 'Carlota', 'carlota', 'V1-D-509055'),
  (NULL::uuid, 'Carnascialli', 'carnascialli', 'V1-D-509056'),
  (NULL::uuid, 'Casa do Trabalhador', 'casa-do-trabalhador', 'V1-D-509057'),
  (NULL::uuid, 'Castelo', 'castelo', 'V1-D-509061'),
  (NULL::uuid, 'Catuai', 'catuai', 'V1-D-509062'),
  (NULL::uuid, 'Catuaí Parque Residence', 'catuai-parque-residence', 'V1-D-535857'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-509063'),
  (NULL::uuid, 'Champagnat', 'champagnat', 'V1-D-509065'),
  (NULL::uuid, 'Charrua', 'charrua', 'V1-D-509066'),
  (NULL::uuid, 'Chácara Bela Vista', 'chacara-bela-vista', 'V1-D-541368'),
  (NULL::uuid, 'Chácaras Mussahiro', 'chacaras-mussahiro', 'V1-D-535946'),
  (NULL::uuid, 'Chácaras Pietraróia', 'chacaras-pietraroia', 'V1-D-529916'),
  (NULL::uuid, 'Chácaras Ponte Seca', 'chacaras-ponte-seca', 'V1-D-509360'),
  (NULL::uuid, 'Chácaras São Miguel', 'chacaras-sao-miguel', 'V1-D-550455'),
  (NULL::uuid, 'Cidadela', 'cidadela', 'V1-D-509067'),
  (NULL::uuid, 'Cilo 2', 'cilo-2', 'V1-D-509069'),
  (NULL::uuid, 'Cilo 3', 'cilo-3', 'V1-D-509070'),
  (NULL::uuid, 'Cláudia', 'claudia', 'V1-D-509071'),
  (NULL::uuid, 'Coimbra', 'coimbra', 'V1-D-509073'),
  (NULL::uuid, 'Colina Verde', 'colina-verde', 'V1-D-509074'),
  (NULL::uuid, 'Colina Verde Leste', 'colina-verde-leste', 'V1-D-509075'),
  (NULL::uuid, 'Colinas', 'colinas', 'V1-D-509192'),
  (NULL::uuid, 'Coliseu', 'coliseu', 'V1-D-509076'),
  (NULL::uuid, 'Colonial', 'colonial', 'V1-D-509077'),
  (NULL::uuid, 'Colúmbia', 'columbia', 'V1-D-509078'),
  (NULL::uuid, 'Conceição', 'conceicao', 'V1-D-509079'),
  (NULL::uuid, 'Condomínio Residencial Colina de Pizza', 'condominio-residencial-colina-de-pizza', 'V1-D-549134'),
  (NULL::uuid, 'Condomínio Royal Golf Residence', 'condominio-royal-golf-residence', 'V1-D-530275'),
  (NULL::uuid, 'Condomínio Vale do Arvoredo', 'condominio-vale-do-arvoredo', 'V1-D-536494'),
  (NULL::uuid, 'Conjunto Cafezal 1', 'conjunto-cafezal-1', 'V1-D-509043'),
  (NULL::uuid, 'Conjunto Café', 'conjunto-cafe', 'V1-D-509081'),
  (NULL::uuid, 'Conjunto Ernani Moura Lima 1', 'conjunto-ernani-moura-lima-1', 'V1-D-509083'),
  (NULL::uuid, 'Conjunto Farid Libos', 'conjunto-farid-libos', 'V1-D-509085'),
  (NULL::uuid, 'Conjunto Guilherme Braga de Abreu Pires', 'conjunto-guilherme-braga-de-abreu-pires', 'V1-D-509086'),
  (NULL::uuid, 'Conjunto Habitacional Alexandre Urbanas', 'conjunto-habitacional-alexandre-urbanas', 'V1-D-509080'),
  (NULL::uuid, 'Conjunto Habitacional Almirante Nubar Bogossian', 'conjunto-habitacional-almirante-nubar-bogossian', 'V1-D-541369'),
  (NULL::uuid, 'Conjunto Habitacional Aníbal de Siqueira Cabral', 'conjunto-habitacional-anibal-de-siqueira-cabral', 'V1-D-509010'),
  (NULL::uuid, 'Conjunto Habitacional Bronzzetti', 'conjunto-habitacional-bronzzetti', 'V1-D-509088'),
  (NULL::uuid, 'Conjunto Habitacional Doutor Farid Libos', 'conjunto-habitacional-doutor-farid-libos', 'V1-D-530318'),
  (NULL::uuid, 'Conjunto Habitacional Flores', 'conjunto-habitacional-flores', 'V1-D-529933'),
  (NULL::uuid, 'Conjunto Habitacional Jamile Dequech', 'conjunto-habitacional-jamile-dequech', 'V1-D-509190'),
  (NULL::uuid, 'Conjunto Habitacional Jesualdo Garcia Pessoa', 'conjunto-habitacional-jesualdo-garcia-pessoa', 'V1-D-509091'),
  (NULL::uuid, 'Conjunto Habitacional José Bonifacio E Filho', 'conjunto-habitacional-jose-bonifacio-e-filho', 'V1-D-509095'),
  (NULL::uuid, 'Conjunto Habitacional José Garcia Molina', 'conjunto-habitacional-jose-garcia-molina', 'V1-D-509096'),
  (NULL::uuid, 'Conjunto Habitacional José Giordano', 'conjunto-habitacional-jose-giordano', 'V1-D-509097'),
  (NULL::uuid, 'Conjunto Habitacional João Paz', 'conjunto-habitacional-joao-paz', 'V1-D-509092'),
  (NULL::uuid, 'Conjunto Habitacional João Turquino', 'conjunto-habitacional-joao-turquino', 'V1-D-509093'),
  (NULL::uuid, 'Conjunto Habitacional Luiz de Sá', 'conjunto-habitacional-luiz-de-sa', 'V1-D-545341'),
  (NULL::uuid, 'Conjunto Habitacional Mangaba', 'conjunto-habitacional-mangaba', 'V1-D-509294'),
  (NULL::uuid, 'Conjunto Habitacional Maria Cecília Serrano de Oliveira', 'conjunto-habitacional-maria-cecilia-serrano-de-oliveira', 'V1-D-509098'),
  (NULL::uuid, 'Conjunto Habitacional Marumbi', 'conjunto-habitacional-marumbi', 'V1-D-509225'),
  (NULL::uuid, 'Conjunto Habitacional Milton Gavetti', 'conjunto-habitacional-milton-gavetti', 'V1-D-549057'),
  (NULL::uuid, 'Conjunto Habitacional Mister Thomas', 'conjunto-habitacional-mister-thomas', 'V1-D-509023'),
  (NULL::uuid, 'Conjunto Habitacional Nova Conquista', 'conjunto-habitacional-nova-conquista', 'V1-D-509321'),
  (NULL::uuid, 'Conjunto Habitacional Novo Amparo II', 'conjunto-habitacional-novo-amparo-ii', 'V1-D-509099'),
  (NULL::uuid, 'Conjunto Habitacional Pindorama', 'conjunto-habitacional-pindorama', 'V1-D-509358'),
  (NULL::uuid, 'Conjunto Habitacional Saltinho', 'conjunto-habitacional-saltinho', 'V1-D-509101'),
  (NULL::uuid, 'Conjunto Habitacional Santiago II', 'conjunto-habitacional-santiago-ii', 'V1-D-509239'),
  (NULL::uuid, 'Conjunto Habitacional Violim', 'conjunto-habitacional-violim', 'V1-D-509102'),
  (NULL::uuid, 'Conjunto Habitacional Órion', 'conjunto-habitacional-orion', 'V1-D-509100'),
  (NULL::uuid, 'Conjunto Novo Amparo', 'conjunto-novo-amparo', 'V1-D-509104'),
  (NULL::uuid, 'Conjunto Oscavo Gomes Santos', 'conjunto-oscavo-gomes-santos', 'V1-D-509106'),
  (NULL::uuid, 'Conjunto Parigot de Souza 1', 'conjunto-parigot-de-souza-1', 'V1-D-509341'),
  (NULL::uuid, 'Conjunto Parigot de Souza 3', 'conjunto-parigot-de-souza-3', 'V1-D-509149'),
  (NULL::uuid, 'Conjunto Professora Hilda Mandarino', 'conjunto-professora-hilda-mandarino', 'V1-D-509107'),
  (NULL::uuid, 'Conjunto Residencial Doutor Alberto João Zortea', 'conjunto-residencial-doutor-alberto-joao-zortea', 'V1-D-509109'),
  (NULL::uuid, 'Conjunto Residencial Ilha Bela', 'conjunto-residencial-ilha-bela', 'V1-D-552190'),
  (NULL::uuid, 'Conjunto Residencial Itamaraty', 'conjunto-residencial-itamaraty', 'V1-D-509111'),
  (NULL::uuid, 'Conjunto Residencial Marajoara', 'conjunto-residencial-marajoara', 'V1-D-509112'),
  (NULL::uuid, 'Conjunto Residencial Vivendas do Arvoredo', 'conjunto-residencial-vivendas-do-arvoredo', 'V1-D-509084'),
  (NULL::uuid, 'Conjunto Santa Rita 6', 'conjunto-santa-rita-6', 'V1-D-509115'),
  (NULL::uuid, 'Conjunto Santa Rita 7', 'conjunto-santa-rita-7', 'V1-D-509116'),
  (NULL::uuid, 'Conjunto Semiramis Barros Braga', 'conjunto-semiramis-barros-braga', 'V1-D-509427'),
  (NULL::uuid, 'Conjunto Três Marcos', 'conjunto-tres-marcos', 'V1-D-529932'),
  (NULL::uuid, 'Conjunto Vivi Xavier', 'conjunto-vivi-xavier', 'V1-D-509488'),
  (NULL::uuid, 'Coroados', 'coroados', 'V1-D-509117'),
  (NULL::uuid, 'Cristal', 'cristal', 'V1-D-509119'),
  (NULL::uuid, 'Cristo Rei', 'cristo-rei', 'V1-D-509120'),
  (NULL::uuid, 'Dom Bosco', 'dom-bosco', 'V1-D-509124'),
  (NULL::uuid, 'Dom Pedro', 'dom-pedro', 'V1-D-509125'),
  (NULL::uuid, 'Dom Pedro I', 'dom-pedro-i', 'V1-D-509126'),
  (NULL::uuid, 'Dom Pedro II', 'dom-pedro-ii', 'V1-D-509127'),
  (NULL::uuid, 'Dom Ático', 'dom-atico', 'V1-D-509123'),
  (NULL::uuid, 'Doutor Farid Libos', 'doutor-farid-libos', 'V1-D-509128'),
  (NULL::uuid, 'Eldorado', 'eldorado', 'V1-D-509129'),
  (NULL::uuid, 'Eliza', 'eliza', 'V1-D-509130'),
  (NULL::uuid, 'Ernani de Moura Lima', 'ernani-de-moura-lima', 'V1-D-509131'),
  (NULL::uuid, 'Erotildes', 'erotildes', 'V1-D-509132'),
  (NULL::uuid, 'Espanha', 'espanha', 'V1-D-509133'),
  (NULL::uuid, 'Esperança', 'esperanca', 'V1-D-509134'),
  (NULL::uuid, 'Estados', 'estados', 'V1-D-509136'),
  (NULL::uuid, 'Estância Dellaville', 'estancia-dellaville', 'V1-D-556608'),
  (NULL::uuid, 'Estância Ibirapuera', 'estancia-ibirapuera', 'V1-D-509168'),
  (NULL::uuid, 'Eucaliptos', 'eucaliptos', 'V1-D-509137'),
  (NULL::uuid, 'Franca', 'franca', 'V1-D-509143'),
  (NULL::uuid, 'Franciscato', 'franciscato', 'V1-D-509144'),
  (NULL::uuid, 'Fraternidade', 'fraternidade', 'V1-D-509148'),
  (NULL::uuid, 'Gaion', 'gaion', 'V1-D-509150'),
  (NULL::uuid, 'Garden Park Residence', 'garden-park-residence', 'V1-D-530286'),
  (NULL::uuid, 'Gayon', 'gayon', 'V1-D-509152'),
  (NULL::uuid, 'Giovani Lunardelli', 'giovani-lunardelli', 'V1-D-509153'),
  (NULL::uuid, 'Gleba Fazenda Palhano', 'gleba-fazenda-palhano', 'V1-D-509154'),
  (NULL::uuid, 'Gleba Jacutinga', 'gleba-jacutinga', 'V1-D-530280'),
  (NULL::uuid, 'Gleba Lindóia', 'gleba-lindoia', 'V1-D-509155'),
  (NULL::uuid, 'Gleba Ribeirão Jacutinga', 'gleba-ribeirao-jacutinga', 'V1-D-509157'),
  (NULL::uuid, 'Granville Parque Residencial', 'granville-parque-residencial', 'V1-D-509350'),
  (NULL::uuid, 'Guanabara', 'guanabara', 'V1-D-509159'),
  (NULL::uuid, 'Guanabara Parque Boulevard', 'guanabara-parque-boulevard', 'V1-D-535892'),
  (NULL::uuid, 'Gávea', 'gavea', 'V1-D-509151'),
  (NULL::uuid, 'Hedy', 'hedy', 'V1-D-509163'),
  (NULL::uuid, 'Heimtal', 'heimtal', 'V1-D-509164'),
  (NULL::uuid, 'Helena', 'helena', 'V1-D-509165'),
  (NULL::uuid, 'Ideal', 'ideal', 'V1-D-509169'),
  (NULL::uuid, 'Igapó', 'igapo', 'V1-D-509170'),
  (NULL::uuid, 'Iguaçu', 'iguacu', 'V1-D-509172'),
  (NULL::uuid, 'Industrial', 'industrial', 'V1-D-509177'),
  (NULL::uuid, 'Indusville', 'indusville', 'V1-D-509180'),
  (NULL::uuid, 'Indústrias', 'industrias', 'V1-D-509178'),
  (NULL::uuid, 'Indústrias Leves', 'industrias-leves', 'V1-D-509179'),
  (NULL::uuid, 'Interlagos', 'interlagos', 'V1-D-509181'),
  (NULL::uuid, 'Ipanema', 'ipanema', 'V1-D-509182'),
  (NULL::uuid, 'Itamarati', 'itamarati', 'V1-D-509184'),
  (NULL::uuid, 'Itaoca', 'itaoca', 'V1-D-509185'),
  (NULL::uuid, 'Itapoã', 'itapoa', 'V1-D-509186'),
  (NULL::uuid, 'Jacomo Violin', 'jacomo-violin', 'V1-D-509187'),
  (NULL::uuid, 'Jacutinga', 'jacutinga', 'V1-D-509188'),
  (NULL::uuid, 'Jardim Adriana I', 'jardim-adriana-i', 'V1-D-508987'),
  (NULL::uuid, 'Jardim Adriana II', 'jardim-adriana-ii', 'V1-D-508988'),
  (NULL::uuid, 'Jardim Agari', 'jardim-agari', 'V1-D-508990'),
  (NULL::uuid, 'Jardim Alah', 'jardim-alah', 'V1-D-508994'),
  (NULL::uuid, 'Jardim Albatroz', 'jardim-albatroz', 'V1-D-508995'),
  (NULL::uuid, 'Jardim Alemanha', 'jardim-alemanha', 'V1-D-509194'),
  (NULL::uuid, 'Jardim Aliança', 'jardim-alianca', 'V1-D-543716'),
  (NULL::uuid, 'Jardim Alto do Cafezal', 'jardim-alto-do-cafezal', 'V1-D-530274'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-509196'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-550415'),
  (NULL::uuid, 'Jardim Anaterra', 'jardim-anaterra', 'V1-D-549076'),
  (NULL::uuid, 'Jardim Arapongas', 'jardim-arapongas', 'V1-D-549135'),
  (NULL::uuid, 'Jardim Athenas', 'jardim-athenas', 'V1-D-530309'),
  (NULL::uuid, 'Jardim Atlanta', 'jardim-atlanta', 'V1-D-509199'),
  (NULL::uuid, 'Jardim Atlântico', 'jardim-atlantico', 'V1-D-530279'),
  (NULL::uuid, 'Jardim Bandeirantes', 'jardim-bandeirantes', 'V1-D-509200'),
  (NULL::uuid, 'Jardim Barcelona', 'jardim-barcelona', 'V1-D-530278'),
  (NULL::uuid, 'Jardim Bavária', 'jardim-bavaria', 'V1-D-530310'),
  (NULL::uuid, 'Jardim Belo Horizonte', 'jardim-belo-horizonte', 'V1-D-530169'),
  (NULL::uuid, 'Jardim Belém', 'jardim-belem', 'V1-D-540322'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-509202'),
  (NULL::uuid, 'Jardim Burle Marx', 'jardim-burle-marx', 'V1-D-530179'),
  (NULL::uuid, 'Jardim Campos Verdes', 'jardim-campos-verdes', 'V1-D-530316'),
  (NULL::uuid, 'Jardim Central Park', 'jardim-central-park', 'V1-D-548885'),
  (NULL::uuid, 'Jardim Colúmbia D', 'jardim-columbia-d', 'V1-D-548886'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-530301'),
  (NULL::uuid, 'Jardim Country Club', 'jardim-country-club', 'V1-D-554834'),
  (NULL::uuid, 'Jardim Delta', 'jardim-delta', 'V1-D-509206'),
  (NULL::uuid, 'Jardim Dom Vicente', 'jardim-dom-vicente', 'V1-D-541370'),
  (NULL::uuid, 'Jardim Esperança', 'jardim-esperanca', 'V1-D-509210'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-509138'),
  (NULL::uuid, 'Jardim Everest', 'jardim-everest', 'V1-D-549077'),
  (NULL::uuid, 'Jardim Flórida', 'jardim-florida', 'V1-D-549659'),
  (NULL::uuid, 'Jardim Fortaleza', 'jardim-fortaleza', 'V1-D-509142'),
  (NULL::uuid, 'Jardim Graziela', 'jardim-graziela', 'V1-D-509211'),
  (NULL::uuid, 'Jardim Guaporé', 'jardim-guapore', 'V1-D-509160'),
  (NULL::uuid, 'Jardim Guararapes', 'jardim-guararapes', 'V1-D-509212'),
  (NULL::uuid, 'Jardim Higienópolis', 'jardim-higienopolis', 'V1-D-509166'),
  (NULL::uuid, 'Jardim Hirata', 'jardim-hirata', 'V1-D-530289'),
  (NULL::uuid, 'Jardim Honda 2', 'jardim-honda-2', 'V1-D-530284'),
  (NULL::uuid, 'Jardim Ideal', 'jardim-ideal', 'V1-D-509214'),
  (NULL::uuid, 'Jardim Ilha do Mel', 'jardim-ilha-do-mel', 'V1-D-509215'),
  (NULL::uuid, 'Jardim Imagawa', 'jardim-imagawa', 'V1-D-509216'),
  (NULL::uuid, 'Jardim Império do Sol', 'jardim-imperio-do-sol', 'V1-D-509217'),
  (NULL::uuid, 'Jardim Indianápolis', 'jardim-indianapolis', 'V1-D-509176'),
  (NULL::uuid, 'Jardim Indusville', 'jardim-indusville', 'V1-D-530166'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-509219'),
  (NULL::uuid, 'Jardim Itaparica', 'jardim-itaparica', 'V1-D-509220'),
  (NULL::uuid, 'Jardim Itapoá', 'jardim-itapoa', 'V1-D-549370'),
  (NULL::uuid, 'Jardim Itatiaia 1', 'jardim-itatiaia-1', 'V1-D-509221'),
  (NULL::uuid, 'Jardim Itatiaia 2', 'jardim-itatiaia-2', 'V1-D-509222'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-550300'),
  (NULL::uuid, 'Jardim Jerônimo Nogueira de Figueiredo', 'jardim-jeronimo-nogueira-de-figueiredo', 'V1-D-548976'),
  (NULL::uuid, 'Jardim Jóquei Club', 'jardim-joquei-club', 'V1-D-509266'),
  (NULL::uuid, 'Jardim Kase', 'jardim-kase', 'V1-D-509223'),
  (NULL::uuid, 'Jardim Kennedy', 'jardim-kennedy', 'V1-D-509242'),
  (NULL::uuid, 'Jardim Kobayashi', 'jardim-kobayashi', 'V1-D-509224'),
  (NULL::uuid, 'Jardim Lago Norte', 'jardim-lago-norte', 'V1-D-530285'),
  (NULL::uuid, 'Jardim Laranjeiras', 'jardim-laranjeiras', 'V1-D-541373'),
  (NULL::uuid, 'Jardim Lilian', 'jardim-lilian', 'V1-D-509282'),
  (NULL::uuid, 'Jardim Lolata', 'jardim-lolata', 'V1-D-509286'),
  (NULL::uuid, 'Jardim Londrilar', 'jardim-londrilar', 'V1-D-509288'),
  (NULL::uuid, 'Jardim Mairá', 'jardim-maira', 'V1-D-509293'),
  (NULL::uuid, 'Jardim Maracanã', 'jardim-maracana', 'V1-D-535934'),
  (NULL::uuid, 'Jardim Maria Celina', 'jardim-maria-celina', 'V1-D-530306'),
  (NULL::uuid, 'Jardim Maria Luiza', 'jardim-maria-luiza', 'V1-D-536398'),
  (NULL::uuid, 'Jardim Maria do Carmo', 'jardim-maria-do-carmo', 'V1-D-549369'),
  (NULL::uuid, 'Jardim Marissol', 'jardim-marissol', 'V1-D-535820'),
  (NULL::uuid, 'Jardim Marízia I', 'jardim-marizia-i', 'V1-D-535386'),
  (NULL::uuid, 'Jardim Marízia II', 'jardim-marizia-ii', 'V1-D-535387'),
  (NULL::uuid, 'Jardim Mazzei 1', 'jardim-mazzei-1', 'V1-D-509302'),
  (NULL::uuid, 'Jardim Meton', 'jardim-meton', 'V1-D-509307'),
  (NULL::uuid, 'Jardim Moema', 'jardim-moema', 'V1-D-540313'),
  (NULL::uuid, 'Jardim Monte Cristo', 'jardim-monte-cristo', 'V1-D-551236'),
  (NULL::uuid, 'Jardim Monte Sinai', 'jardim-monte-sinai', 'V1-D-540318'),
  (NULL::uuid, 'Jardim Montecatini', 'jardim-montecatini', 'V1-D-548890'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-509227'),
  (NULL::uuid, 'Jardim Monções', 'jardim-moncoes', 'V1-D-509310'),
  (NULL::uuid, 'Jardim Morumbi', 'jardim-morumbi', 'V1-D-509314'),
  (NULL::uuid, 'Jardim Nações Unidas', 'jardim-nacoes-unidas', 'V1-D-540317'),
  (NULL::uuid, 'Jardim Neman Sahyun', 'jardim-neman-sahyun', 'V1-D-509228'),
  (NULL::uuid, 'Jardim Nova Esperança', 'jardim-nova-esperanca', 'V1-D-535889'),
  (NULL::uuid, 'Jardim Nova Londres', 'jardim-nova-londres', 'V1-D-509287'),
  (NULL::uuid, 'Jardim Nova Londrina', 'jardim-nova-londrina', 'V1-D-509289'),
  (NULL::uuid, 'Jardim Novo Perobal', 'jardim-novo-perobal', 'V1-D-536390'),
  (NULL::uuid, 'Jardim Novo Sabará', 'jardim-novo-sabara', 'V1-D-509229'),
  (NULL::uuid, 'Jardim Nápoles', 'jardim-napoles', 'V1-D-530276'),
  (NULL::uuid, 'Jardim Oguido', 'jardim-oguido', 'V1-D-509329'),
  (NULL::uuid, 'Jardim Ok', 'jardim-ok', 'V1-D-509330'),
  (NULL::uuid, 'Jardim Oriente', 'jardim-oriente', 'V1-D-530167'),
  (NULL::uuid, 'Jardim Oscavo Santos', 'jardim-oscavo-santos', 'V1-D-509333'),
  (NULL::uuid, 'Jardim Ouro Preto', 'jardim-ouro-preto', 'V1-D-530168'),
  (NULL::uuid, 'Jardim Palermo', 'jardim-palermo', 'V1-D-509336'),
  (NULL::uuid, 'Jardim Palmares', 'jardim-palmares', 'V1-D-509233'),
  (NULL::uuid, 'Jardim Palmas', 'jardim-palmas', 'V1-D-530302'),
  (NULL::uuid, 'Jardim Palmeiras', 'jardim-palmeiras', 'V1-D-509234'),
  (NULL::uuid, 'Jardim Pandovani', 'jardim-pandovani', 'V1-D-549078'),
  (NULL::uuid, 'Jardim Paracatu', 'jardim-paracatu', 'V1-D-530303'),
  (NULL::uuid, 'Jardim Paraná', 'jardim-parana', 'V1-D-509236'),
  (NULL::uuid, 'Jardim Paraty', 'jardim-paraty', 'V1-D-509147'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-530311'),
  (NULL::uuid, 'Jardim Pequena Londres', 'jardim-pequena-londres', 'V1-D-550325'),
  (NULL::uuid, 'Jardim Perobal', 'jardim-perobal', 'V1-D-509237'),
  (NULL::uuid, 'Jardim Piazentin', 'jardim-piazentin', 'V1-D-509238'),
  (NULL::uuid, 'Jardim Pioneiros', 'jardim-pioneiros', 'V1-D-535886'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-509195'),
  (NULL::uuid, 'Jardim Portal de Itamaracá', 'jardim-portal-de-itamaraca', 'V1-D-530287'),
  (NULL::uuid, 'Jardim Portal de Versalhes 1', 'jardim-portal-de-versalhes-1', 'V1-D-529934'),
  (NULL::uuid, 'Jardim Portal dos Pioneiros', 'jardim-portal-dos-pioneiros', 'V1-D-550683'),
  (NULL::uuid, 'Jardim Prefeito Milton Menezes', 'jardim-prefeito-milton-menezes', 'V1-D-551674'),
  (NULL::uuid, 'Jardim Presidente', 'jardim-presidente', 'V1-D-545960'),
  (NULL::uuid, 'Jardim Primavera', 'jardim-primavera', 'V1-D-530317'),
  (NULL::uuid, 'Jardim Pérola', 'jardim-perola', 'V1-D-509356'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-509370'),
  (NULL::uuid, 'Jardim Roma', 'jardim-roma', 'V1-D-536393'),
  (NULL::uuid, 'Jardim Rosicler', 'jardim-rosicler', 'V1-D-509243'),
  (NULL::uuid, 'Jardim Roveri', 'jardim-roveri', 'V1-D-509386'),
  (NULL::uuid, 'Jardim Sabará', 'jardim-sabara', 'V1-D-529935'),
  (NULL::uuid, 'Jardim San Diego', 'jardim-san-diego', 'V1-D-509244'),
  (NULL::uuid, 'Jardim Santa Alice', 'jardim-santa-alice', 'V1-D-548978'),
  (NULL::uuid, 'Jardim Santa Cruz', 'jardim-santa-cruz', 'V1-D-509245'),
  (NULL::uuid, 'Jardim Santa Fé', 'jardim-santa-fe', 'V1-D-509246'),
  (NULL::uuid, 'Jardim Santa Maria', 'jardim-santa-maria', 'V1-D-509403'),
  (NULL::uuid, 'Jardim Santana', 'jardim-santana', 'V1-D-509247'),
  (NULL::uuid, 'Jardim Santo André', 'jardim-santo-andre', 'V1-D-509248'),
  (NULL::uuid, 'Jardim Santo Antônio', 'jardim-santo-antonio', 'V1-D-509250'),
  (NULL::uuid, 'Jardim Shangri-la A', 'jardim-shangri-la-a', 'V1-D-530726'),
  (NULL::uuid, 'Jardim Shinzato', 'jardim-shinzato', 'V1-D-509256'),
  (NULL::uuid, 'Jardim Social', 'jardim-social', 'V1-D-550465'),
  (NULL::uuid, 'Jardim Strass', 'jardim-strass', 'V1-D-530315'),
  (NULL::uuid, 'Jardim Sumaré', 'jardim-sumare', 'V1-D-509432'),
  (NULL::uuid, 'Jardim São Francisco de Assis', 'jardim-sao-francisco-de-assis', 'V1-D-509251'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-535389'),
  (NULL::uuid, 'Jardim São João', 'jardim-sao-joao', 'V1-D-509252'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-549070'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-509253'),
  (NULL::uuid, 'Jardim São Rafael', 'jardim-sao-rafael', 'V1-D-509254'),
  (NULL::uuid, 'Jardim São Tomás', 'jardim-sao-tomas', 'V1-D-545916'),
  (NULL::uuid, 'Jardim São Vicente Palloti', 'jardim-sao-vicente-palloti', 'V1-D-548889'),
  (NULL::uuid, 'Jardim Sérgio Antônio', 'jardim-sergio-antonio', 'V1-D-554440'),
  (NULL::uuid, 'Jardim Tabapuã', 'jardim-tabapua', 'V1-D-509433'),
  (NULL::uuid, 'Jardim Tamandaré', 'jardim-tamandare', 'V1-D-509435'),
  (NULL::uuid, 'Jardim Tarobá I', 'jardim-taroba-i', 'V1-D-509257'),
  (NULL::uuid, 'Jardim Tarumã', 'jardim-taruma', 'V1-D-509258'),
  (NULL::uuid, 'Jardim Tatiani', 'jardim-tatiani', 'V1-D-509259'),
  (NULL::uuid, 'Jardim Tomy', 'jardim-tomy', 'V1-D-509442'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-535895'),
  (NULL::uuid, 'Jardim Tsukamoto', 'jardim-tsukamoto', 'V1-D-509445'),
  (NULL::uuid, 'Jardim Tókio', 'jardim-tokio', 'V1-D-509260'),
  (NULL::uuid, 'Jardim União da Vitória', 'jardim-uniao-da-vitoria', 'V1-D-509261'),
  (NULL::uuid, 'Jardim União da Vitória II', 'jardim-uniao-da-vitoria-ii', 'V1-D-540321'),
  (NULL::uuid, 'Jardim Vale Azul', 'jardim-vale-azul', 'V1-D-509304'),
  (NULL::uuid, 'Jardim Vale Verde', 'jardim-vale-verde', 'V1-D-509453'),
  (NULL::uuid, 'Jardim Vale do Cedro', 'jardim-vale-do-cedro', 'V1-D-540315'),
  (NULL::uuid, 'Jardim Viena', 'jardim-viena', 'V1-D-536376'),
  (NULL::uuid, 'Jardim Vilas Boas', 'jardim-vilas-boas', 'V1-D-509483'),
  (NULL::uuid, 'Jardim Yoshikawa', 'jardim-yoshikawa', 'V1-D-509262'),
  (NULL::uuid, 'Jardim da Luz', 'jardim-da-luz', 'V1-D-543497'),
  (NULL::uuid, 'Jardim da Urca', 'jardim-da-urca', 'V1-D-549132'),
  (NULL::uuid, 'Jardim das Américas', 'jardim-das-americas', 'V1-D-509204'),
  (NULL::uuid, 'Jardim das Palmeiras', 'jardim-das-palmeiras', 'V1-D-509205'),
  (NULL::uuid, 'Jardim do Lago', 'jardim-do-lago', 'V1-D-509207'),
  (NULL::uuid, 'Jardim do Leste', 'jardim-do-leste', 'V1-D-549133'),
  (NULL::uuid, 'Jardim do Norte', 'jardim-do-norte', 'V1-D-509208'),
  (NULL::uuid, 'Jardim dos Estados', 'jardim-dos-estados', 'V1-D-541371'),
  (NULL::uuid, 'Jardim ltaparica', 'jardim-ltaparica', 'V1-D-509089'),
  (NULL::uuid, 'Jatobá', 'jatoba', 'V1-D-509263'),
  (NULL::uuid, 'Jerumenha', 'jerumenha', 'V1-D-509264'),
  (NULL::uuid, 'João Paz', 'joao-paz', 'V1-D-509265'),
  (NULL::uuid, 'Judith', 'judith', 'V1-D-509267'),
  (NULL::uuid, 'Juquita', 'juquita', 'V1-D-509269'),
  (NULL::uuid, 'Kennedy', 'kennedy', 'V1-D-509271'),
  (NULL::uuid, 'Kovalski', 'kovalski', 'V1-D-509272'),
  (NULL::uuid, 'Lago Igapó', 'lago-igapo', 'V1-D-509273'),
  (NULL::uuid, 'Lago Juliana', 'lago-juliana', 'V1-D-509274'),
  (NULL::uuid, 'Lago Parque', 'lago-parque', 'V1-D-509275'),
  (NULL::uuid, 'Lagoa Dourada', 'lagoa-dourada', 'V1-D-509276'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-509277'),
  (NULL::uuid, 'Leonardo da Vinci', 'leonardo-da-vinci', 'V1-D-509279'),
  (NULL::uuid, 'Leonor', 'leonor', 'V1-D-509280'),
  (NULL::uuid, 'Leste Oeste', 'leste-oeste', 'V1-D-509281'),
  (NULL::uuid, 'Lima Azevedo', 'lima-azevedo', 'V1-D-509283'),
  (NULL::uuid, 'Limoeiro', 'limoeiro', 'V1-D-509284'),
  (NULL::uuid, 'Lindóia', 'lindoia', 'V1-D-509285'),
  (NULL::uuid, 'Los Angeles', 'los-angeles', 'V1-D-509290'),
  (NULL::uuid, 'Loteamento Chamonix', 'loteamento-chamonix', 'V1-D-540314'),
  (NULL::uuid, 'Luiz de Sá', 'luiz-de-sa', 'V1-D-509291'),
  (NULL::uuid, 'Lupércio Luppi', 'lupercio-luppi', 'V1-D-509292'),
  (NULL::uuid, 'Marabá', 'maraba', 'V1-D-509295'),
  (NULL::uuid, 'Maria Lúcia', 'maria-lucia', 'V1-D-509296'),
  (NULL::uuid, 'Maringá', 'maringa', 'V1-D-509297'),
  (NULL::uuid, 'Marumbi', 'marumbi', 'V1-D-509299'),
  (NULL::uuid, 'Matos', 'matos', 'V1-D-509301'),
  (NULL::uuid, 'Mediterrâneo', 'mediterraneo', 'V1-D-509303'),
  (NULL::uuid, 'Mendonça', 'mendonca', 'V1-D-509305'),
  (NULL::uuid, 'Messiânico', 'messianico', 'V1-D-509306'),
  (NULL::uuid, 'Milton Gavetti', 'milton-gavetti', 'V1-D-509308'),
  (NULL::uuid, 'Monte Belo', 'monte-belo', 'V1-D-509311'),
  (NULL::uuid, 'Monte Carlo', 'monte-carlo', 'V1-D-509312'),
  (NULL::uuid, 'Monterey', 'monterey', 'V1-D-509313'),
  (NULL::uuid, 'Moradias do Cabo Frio', 'moradias-do-cabo-frio', 'V1-D-530292'),
  (NULL::uuid, 'Newton Guimarães', 'newton-guimaraes', 'V1-D-509315'),
  (NULL::uuid, 'Nikko', 'nikko', 'V1-D-509316'),
  (NULL::uuid, 'Nossa Senhora de Lourdes', 'nossa-senhora-de-lourdes', 'V1-D-509318'),
  (NULL::uuid, 'Nossa Senhora do Desterro', 'nossa-senhora-do-desterro', 'V1-D-509319'),
  (NULL::uuid, 'Nova', 'nova', 'V1-D-509320'),
  (NULL::uuid, 'Nova Olinda', 'nova-olinda', 'V1-D-509323'),
  (NULL::uuid, 'Novo Aeroporto', 'novo-aeroporto', 'V1-D-509324'),
  (NULL::uuid, 'Novo Amparo', 'novo-amparo', 'V1-D-509325'),
  (NULL::uuid, 'Novo Antares', 'novo-antares', 'V1-D-509326'),
  (NULL::uuid, 'Olímpico', 'olimpico', 'V1-D-509231'),
  (NULL::uuid, 'Operária', 'operaria', 'V1-D-509331'),
  (NULL::uuid, 'Oriente', 'oriente', 'V1-D-509332'),
  (NULL::uuid, 'Ouro Branco', 'ouro-branco', 'V1-D-509334'),
  (NULL::uuid, 'Ouro Verde', 'ouro-verde', 'V1-D-509335'),
  (NULL::uuid, 'Pacaembu', 'pacaembu', 'V1-D-509232'),
  (NULL::uuid, 'Panorama', 'panorama', 'V1-D-509337'),
  (NULL::uuid, 'Paraíso', 'paraiso', 'V1-D-509339'),
  (NULL::uuid, 'Parigot de Souza 2', 'parigot-de-souza-2', 'V1-D-509342'),
  (NULL::uuid, 'Parque ABC 2', 'parque-abc-2', 'V1-D-508985'),
  (NULL::uuid, 'Parque Comercial Quati', 'parque-comercial-quati', 'V1-D-540323'),
  (NULL::uuid, 'Parque Industrial Alicante', 'parque-industrial-alicante', 'V1-D-530829'),
  (NULL::uuid, 'Parque Industrial Buena Vista', 'parque-industrial-buena-vista', 'V1-D-535852'),
  (NULL::uuid, 'Parque Industrial José Belinati', 'parque-industrial-jose-belinati', 'V1-D-509345'),
  (NULL::uuid, 'Parque Jamaica', 'parque-jamaica', 'V1-D-509189'),
  (NULL::uuid, 'Parque Leblon', 'parque-leblon', 'V1-D-536377'),
  (NULL::uuid, 'Parque Nacional', 'parque-nacional', 'V1-D-509347'),
  (NULL::uuid, 'Parque Presidente Vargas', 'parque-presidente-vargas', 'V1-D-509367'),
  (NULL::uuid, 'Parque Residencial Alcântara', 'parque-residencial-alcantara', 'V1-D-508997'),
  (NULL::uuid, 'Parque Residencial Aurora', 'parque-residencial-aurora', 'V1-D-509349'),
  (NULL::uuid, 'Parque Residencial Campos Elísios', 'parque-residencial-campos-elisios', 'V1-D-509050'),
  (NULL::uuid, 'Parque Residencial Elizabeth', 'parque-residencial-elizabeth', 'V1-D-535893'),
  (NULL::uuid, 'Parque Residencial João Piza', 'parque-residencial-joao-piza', 'V1-D-509351'),
  (NULL::uuid, 'Parque Residencial Liberdade', 'parque-residencial-liberdade', 'V1-D-509352'),
  (NULL::uuid, 'Parque Residencial Michael Licha', 'parque-residencial-michael-licha', 'V1-D-535385'),
  (NULL::uuid, 'Parque Residencial Porto Serguro 2', 'parque-residencial-porto-serguro-2', 'V1-D-530314'),
  (NULL::uuid, 'Parque São Gabriel', 'parque-sao-gabriel', 'V1-D-509416'),
  (NULL::uuid, 'Parque Universidade', 'parque-universidade', 'V1-D-509353'),
  (NULL::uuid, 'Parque das Colinas', 'parque-das-colinas', 'V1-D-509344'),
  (NULL::uuid, 'Parque das Indústrias', 'parque-das-industrias', 'V1-D-529930'),
  (NULL::uuid, 'Parque do Lago Juliana', 'parque-do-lago-juliana', 'V1-D-509268'),
  (NULL::uuid, 'Paulista', 'paulista', 'V1-D-509354'),
  (NULL::uuid, 'Perobinha', 'perobinha', 'V1-D-548977'),
  (NULL::uuid, 'Petrópolis', 'petropolis', 'V1-D-509357'),
  (NULL::uuid, 'Pinheiros', 'pinheiros', 'V1-D-509359'),
  (NULL::uuid, 'Portal Norte', 'portal-norte', 'V1-D-535388'),
  (NULL::uuid, 'Portal de Versalhes 1', 'portal-de-versalhes-1', 'V1-D-509362'),
  (NULL::uuid, 'Portal de Versalhes 2', 'portal-de-versalhes-2', 'V1-D-509363'),
  (NULL::uuid, 'Portal de Versalhes 3', 'portal-de-versalhes-3', 'V1-D-509364'),
  (NULL::uuid, 'Portuguesa', 'portuguesa', 'V1-D-509365'),
  (NULL::uuid, 'Progresso', 'progresso', 'V1-D-509368'),
  (NULL::uuid, 'Quebec', 'quebec', 'V1-D-509369'),
  (NULL::uuid, 'Recanto Edy', 'recanto-edy', 'V1-D-509372'),
  (NULL::uuid, 'Recanto Nobre', 'recanto-nobre', 'V1-D-509373'),
  (NULL::uuid, 'Recanto do Pitanguá', 'recanto-do-pitangua', 'V1-D-533124'),
  (NULL::uuid, 'Recanto do Salto', 'recanto-do-salto', 'V1-D-537831'),
  (NULL::uuid, 'Recreio', 'recreio', 'V1-D-509375'),
  (NULL::uuid, 'Residencial Abussafe', 'residencial-abussafe', 'V1-D-530170'),
  (NULL::uuid, 'Residencial Abussafe II', 'residencial-abussafe-ii', 'V1-D-543700'),
  (NULL::uuid, 'Residencial Café Cereja', 'residencial-cafe-cereja', 'V1-D-540319'),
  (NULL::uuid, 'Residencial Havana', 'residencial-havana', 'V1-D-548887'),
  (NULL::uuid, 'Residencial Horizonte', 'residencial-horizonte', 'V1-D-540316'),
  (NULL::uuid, 'Residencial José B Almeida', 'residencial-jose-b-almeida', 'V1-D-530177'),
  (NULL::uuid, 'Residencial José Lázaro Gouvea', 'residencial-jose-lazaro-gouvea', 'V1-D-535933'),
  (NULL::uuid, 'Residencial Loris Sahyun', 'residencial-loris-sahyun', 'V1-D-530175'),
  (NULL::uuid, 'Residencial Moradias Tibagi', 'residencial-moradias-tibagi', 'V1-D-530290'),
  (NULL::uuid, 'Residencial Portal de Piza', 'residencial-portal-de-piza', 'V1-D-509377'),
  (NULL::uuid, 'Residencial Portal do Sol', 'residencial-portal-do-sol', 'V1-D-530313'),
  (NULL::uuid, 'Residencial Professora Marieta', 'residencial-professora-marieta', 'V1-D-530312'),
  (NULL::uuid, 'Residencial Quadra Norte', 'residencial-quadra-norte', 'V1-D-509378'),
  (NULL::uuid, 'Residencial Santa Clara', 'residencial-santa-clara', 'V1-D-535930'),
  (NULL::uuid, 'Residencial Santa Rita V', 'residencial-santa-rita-v', 'V1-D-509114'),
  (NULL::uuid, 'Residencial Veneza', 'residencial-veneza', 'V1-D-509379'),
  (NULL::uuid, 'Residencial Verona', 'residencial-verona', 'V1-D-530173'),
  (NULL::uuid, 'Residencial Vila Romana', 'residencial-vila-romana', 'V1-D-534038'),
  (NULL::uuid, 'Residencial do Lago', 'residencial-do-lago', 'V1-D-531073'),
  (NULL::uuid, 'Ricardo', 'ricardo', 'V1-D-509381'),
  (NULL::uuid, 'Rodocentro', 'rodocentro', 'V1-D-509382'),
  (NULL::uuid, 'Roseira', 'roseira', 'V1-D-509384'),
  (NULL::uuid, 'Rui Barbosa', 'rui-barbosa', 'V1-D-509387'),
  (NULL::uuid, 'Sabará I', 'sabara-i', 'V1-D-509389'),
  (NULL::uuid, 'Sabará III', 'sabara-iii', 'V1-D-509391'),
  (NULL::uuid, 'San Conrado', 'san-conrado', 'V1-D-509392'),
  (NULL::uuid, 'San Fernando', 'san-fernando', 'V1-D-509393'),
  (NULL::uuid, 'San Remo', 'san-remo', 'V1-D-509396'),
  (NULL::uuid, 'Santa Inês', 'santa-ines', 'V1-D-509398'),
  (NULL::uuid, 'Santa Izabel', 'santa-izabel', 'V1-D-509399'),
  (NULL::uuid, 'Santa Joana', 'santa-joana', 'V1-D-509400'),
  (NULL::uuid, 'Santa Madalena', 'santa-madalena', 'V1-D-509402'),
  (NULL::uuid, 'Santa Mônica', 'santa-monica', 'V1-D-509404'),
  (NULL::uuid, 'Santa Rita 1', 'santa-rita-1', 'V1-D-509405'),
  (NULL::uuid, 'Santa Rita 2', 'santa-rita-2', 'V1-D-509406'),
  (NULL::uuid, 'Santa Rita 3', 'santa-rita-3', 'V1-D-509407'),
  (NULL::uuid, 'Santa Rita 4', 'santa-rita-4', 'V1-D-509408'),
  (NULL::uuid, 'Santa Rosa', 'santa-rosa', 'V1-D-509409'),
  (NULL::uuid, 'Santiago', 'santiago', 'V1-D-509412'),
  (NULL::uuid, 'Santos Dumont', 'santos-dumont', 'V1-D-509414'),
  (NULL::uuid, 'Sebastião de Melo César', 'sebastiao-de-melo-cesar', 'V1-D-509425'),
  (NULL::uuid, 'Shangri-lá', 'shangri-la', 'V1-D-509428'),
  (NULL::uuid, 'Sol', 'sol', 'V1-D-509430'),
  (NULL::uuid, 'São Cristóvão', 'sao-cristovao', 'V1-D-509415'),
  (NULL::uuid, 'São Lourenço', 'sao-lourenco', 'V1-D-509419'),
  (NULL::uuid, 'São Pedro', 'sao-pedro', 'V1-D-509422'),
  (NULL::uuid, 'São Vicente', 'sao-vicente', 'V1-D-509423'),
  (NULL::uuid, 'Taliana', 'taliana', 'V1-D-509434'),
  (NULL::uuid, 'Tarobá', 'taroba', 'V1-D-509436'),
  (NULL::uuid, 'Terra Bonita', 'terra-bonita', 'V1-D-509437'),
  (NULL::uuid, 'Terras de Santana I', 'terras-de-santana-i', 'V1-D-509439'),
  (NULL::uuid, 'Terras de Santana II', 'terras-de-santana-ii', 'V1-D-509440'),
  (NULL::uuid, 'Tietê', 'tiete', 'V1-D-509441'),
  (NULL::uuid, 'Três Marcos', 'tres-marcos', 'V1-D-509443'),
  (NULL::uuid, 'Tucano', 'tucano', 'V1-D-509446'),
  (NULL::uuid, 'Universitário', 'universitario', 'V1-D-509447'),
  (NULL::uuid, 'Vale das Araucárias', 'vale-das-araucarias', 'V1-D-509449'),
  (NULL::uuid, 'Vale de San Izidro', 'vale-de-san-izidro', 'V1-D-509394'),
  (NULL::uuid, 'Vale do Reno', 'vale-do-reno', 'V1-D-509450'),
  (NULL::uuid, 'Vale do Sol', 'vale-do-sol', 'V1-D-509451'),
  (NULL::uuid, 'Vale dos Tucanos', 'vale-dos-tucanos', 'V1-D-509452'),
  (NULL::uuid, 'Vera Cruz', 'vera-cruz', 'V1-D-509456'),
  (NULL::uuid, 'Veraliz', 'veraliz', 'V1-D-509457'),
  (NULL::uuid, 'Vila A B Vicentini', 'vila-a-b-vicentini', 'V1-D-509458'),
  (NULL::uuid, 'Vila Adolfo', 'vila-adolfo', 'V1-D-508986'),
  (NULL::uuid, 'Vila Balarotti', 'vila-balarotti', 'V1-D-509459'),
  (NULL::uuid, 'Vila Brasil', 'vila-brasil', 'V1-D-509039'),
  (NULL::uuid, 'Vila Casoni', 'vila-casoni', 'V1-D-509060'),
  (NULL::uuid, 'Vila Ernest', 'vila-ernest', 'V1-D-509041'),
  (NULL::uuid, 'Vila Filipin', 'vila-filipin', 'V1-D-509460'),
  (NULL::uuid, 'Vila Fujita', 'vila-fujita', 'V1-D-509322'),
  (NULL::uuid, 'Vila Galvão', 'vila-galvao', 'V1-D-509461'),
  (NULL::uuid, 'Vila Glória', 'vila-gloria', 'V1-D-509158'),
  (NULL::uuid, 'Vila Goes', 'vila-goes', 'V1-D-509463'),
  (NULL::uuid, 'Vila Guarujá', 'vila-guaruja', 'V1-D-509162'),
  (NULL::uuid, 'Vila Ipiranga', 'vila-ipiranga', 'V1-D-509183'),
  (NULL::uuid, 'Vila Larsen 1', 'vila-larsen-1', 'V1-D-509278'),
  (NULL::uuid, 'Vila Marízia', 'vila-marizia', 'V1-D-509298'),
  (NULL::uuid, 'Vila Matarazzo', 'vila-matarazzo', 'V1-D-509300'),
  (NULL::uuid, 'Vila Monteiro', 'vila-monteiro', 'V1-D-509467'),
  (NULL::uuid, 'Vila Nalin', 'vila-nalin', 'V1-D-509468'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-553277'),
  (NULL::uuid, 'Vila Penteriche', 'vila-penteriche', 'V1-D-509355'),
  (NULL::uuid, 'Vila Primavera', 'vila-primavera', 'V1-D-509472'),
  (NULL::uuid, 'Vila Rica', 'vila-rica', 'V1-D-509474'),
  (NULL::uuid, 'Vila Ricardo', 'vila-ricardo', 'V1-D-509475'),
  (NULL::uuid, 'Vila Rodrigues', 'vila-rodrigues', 'V1-D-509383'),
  (NULL::uuid, 'Vila Santa Terezinha', 'vila-santa-terezinha', 'V1-D-509410'),
  (NULL::uuid, 'Vila Shimabokuro', 'vila-shimabokuro', 'V1-D-509477'),
  (NULL::uuid, 'Vila Siam', 'vila-siam', 'V1-D-509429'),
  (NULL::uuid, 'Vila Simões', 'vila-simoes', 'V1-D-509478'),
  (NULL::uuid, 'Vila São Caetano', 'vila-sao-caetano', 'V1-D-509476'),
  (NULL::uuid, 'Vila Zanetti', 'vila-zanetti', 'V1-D-509480'),
  (NULL::uuid, 'Vila Zelina', 'vila-zelina', 'V1-D-509492'),
  (NULL::uuid, 'Vila Ziober', 'vila-ziober', 'V1-D-509481'),
  (NULL::uuid, 'Vitória', 'vitoria', 'V1-D-509486'),
  (NULL::uuid, 'Vitória Régia', 'vitoria-regia', 'V1-D-509487'),
  (NULL::uuid, 'Vivendas do Arvoredo', 'vivendas-do-arvoredo', 'V1-D-543699'),
  (NULL::uuid, 'Vânia', 'vania', 'V1-D-509454'),
  (NULL::uuid, 'Waldemar Hauer', 'waldemar-hauer', 'V1-D-509489'),
  (NULL::uuid, 'Yara', 'yara', 'V1-D-509491'),
  (NULL::uuid, 'Água Verde', 'agua-verde', 'V1-D-508991'),
  (NULL::uuid, 'Áurea', 'aurea', 'V1-D-509025')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113700
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Luiziana/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Luiziana', 'PR', 'luiziana', 'V1-C-106272', 4113734, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531781')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113734
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lunardelli/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lunardelli', 'PR', 'lunardelli', 'V1-C-106273', 4113759, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532611')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113759
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Lupionópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Lupionópolis', 'PR', 'lupionopolis', 'V1-C-106274', 4113809, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532612')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113809
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mallet/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mallet', 'PR', 'mallet', 'V1-C-106279', 4113908, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532613')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4113908
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mamborê/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mamborê', 'PR', 'mambore', 'V1-C-106281', 4114005, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532614')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114005
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mandaguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mandaguaçu', 'PR', 'mandaguacu', 'V1-C-106283', 4114104, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Alto da Glória', 'alto-da-gloria', 'V1-D-492171'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532615'),
  (NULL::uuid, 'Condomínio Guaçu Eco Park', 'condominio-guacu-eco-park', 'V1-D-492169'),
  (NULL::uuid, 'Conjunto Maurício Cardoso', 'conjunto-mauricio-cardoso', 'V1-D-490902'),
  (NULL::uuid, 'Hiro Vieira', 'hiro-vieira', 'V1-D-492170'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-492194'),
  (NULL::uuid, 'Jardim Atlântico', 'jardim-atlantico', 'V1-D-492193'),
  (NULL::uuid, 'Jardim Bela Vista II', 'jardim-bela-vista-ii', 'V1-D-491144'),
  (NULL::uuid, 'Jardim Catuaí', 'jardim-catuai', 'V1-D-492174'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-492173'),
  (NULL::uuid, 'Jardim Granada', 'jardim-granada', 'V1-D-492168'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-491722'),
  (NULL::uuid, 'Jardim Mercúrio', 'jardim-mercurio', 'V1-D-490903'),
  (NULL::uuid, 'Jardim Mônaco', 'jardim-monaco', 'V1-D-491246'),
  (NULL::uuid, 'Jardim Nova Aliança', 'jardim-nova-alianca', 'V1-D-492835'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-491186'),
  (NULL::uuid, 'Vila Guadiana', 'vila-guadiana', 'V1-D-492172')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114104
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mandaguari/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mandaguari', 'PR', 'mandaguari', 'V1-C-106284', 4114203, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-492229'),
  (NULL::uuid, 'Bela Vista', 'bela-vista', 'V1-D-492234'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532616'),
  (NULL::uuid, 'Jardim Boa Vista', 'jardim-boa-vista', 'V1-D-492243'),
  (NULL::uuid, 'Jardim Cristina I', 'jardim-cristina-i', 'V1-D-492245'),
  (NULL::uuid, 'Jardim Cristina II', 'jardim-cristina-ii', 'V1-D-492244'),
  (NULL::uuid, 'Jardim Esplanada', 'jardim-esplanada', 'V1-D-492233'),
  (NULL::uuid, 'Jardim Hawaii', 'jardim-hawaii', 'V1-D-492235'),
  (NULL::uuid, 'Jardim Madri', 'jardim-madri', 'V1-D-492232'),
  (NULL::uuid, 'Jardim Oasis', 'jardim-oasis', 'V1-D-492230'),
  (NULL::uuid, 'Jardim Progresso', 'jardim-progresso', 'V1-D-492231'),
  (NULL::uuid, 'Jardim São Marcos', 'jardim-sao-marcos', 'V1-D-492242'),
  (NULL::uuid, 'Novo Centro', 'novo-centro', 'V1-D-492236'),
  (NULL::uuid, 'Parque Industrial I', 'parque-industrial-i', 'V1-D-492240'),
  (NULL::uuid, 'Parque Industrial II', 'parque-industrial-ii', 'V1-D-492239'),
  (NULL::uuid, 'Parque Industrial III', 'parque-industrial-iii', 'V1-D-492238'),
  (NULL::uuid, 'Tancredo Neves', 'tancredo-neves', 'V1-D-492241'),
  (NULL::uuid, 'Vila Vitória', 'vila-vitoria', 'V1-D-492237')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114203
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mandirituba/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mandirituba', 'PR', 'mandirituba', 'V1-C-106286', 4114302, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Areia Branca dos Assis', 'areia-branca-dos-assis', 'V1-D-495394'),
  (NULL::uuid, 'Avencal', 'avencal', 'V1-D-495022'),
  (NULL::uuid, 'Campestre dos Paulas', 'campestre-dos-paulas', 'V1-D-550351'),
  (NULL::uuid, 'Campo do Pinheirinho', 'campo-do-pinheirinho', 'V1-D-493350'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532618'),
  (NULL::uuid, 'Chimboveiro', 'chimboveiro', 'V1-D-493684'),
  (NULL::uuid, 'Colônia Lima', 'colonia-lima', 'V1-D-495021'),
  (NULL::uuid, 'Colônia Matos', 'colonia-matos', 'V1-D-495000'),
  (NULL::uuid, 'Espigão das Antas', 'espigao-das-antas', 'V1-D-550352'),
  (NULL::uuid, 'Lagoinha', 'lagoinha', 'V1-D-498968'),
  (NULL::uuid, 'Quatro Pinheiros', 'quatro-pinheiros', 'V1-D-550353'),
  (NULL::uuid, 'Rio da Várzea', 'rio-da-varzea', 'V1-D-499747'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-495001')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114302
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Manfrinópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Manfrinópolis', 'PR', 'manfrinopolis', 'V1-C-106287', 4114351, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533228')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114351
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mangueirinha/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mangueirinha', 'PR', 'mangueirinha', 'V1-C-106288', 4114401, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532619')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114401
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Manoel Ribas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Manoel Ribas', 'PR', 'manoel-ribas', 'V1-C-106289', 4114500, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532620')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114500
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marechal Cândido Rondon/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marechal Cândido Rondon', 'PR', 'marechal-candido-rondon', 'V1-C-106297', 4114609, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531250'),
  (NULL::uuid, 'Curvado', 'curvado', 'V1-D-541469')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114609
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Maria Helena/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maria Helena', 'PR', 'maria-helena', 'V1-C-106299', 4114708, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532622')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114708
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marialva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marialva', 'PR', 'marialva', 'V1-C-106301', 4114807, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532623'),
  (NULL::uuid, 'Gleba Aquidaban', 'gleba-aquidaban', 'V1-D-492166'),
  (NULL::uuid, 'Jardim Alto Cafezal', 'jardim-alto-cafezal', 'V1-D-492167'),
  (NULL::uuid, 'Jardim Custódio', 'jardim-custodio', 'V1-D-492165'),
  (NULL::uuid, 'Jardim Hamada', 'jardim-hamada', 'V1-D-492164'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-492834'),
  (NULL::uuid, 'Jardim Itamarati', 'jardim-itamarati', 'V1-D-492163'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-492195'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-492162'),
  (NULL::uuid, 'Jardim Planalto', 'jardim-planalto', 'V1-D-492833'),
  (NULL::uuid, 'Jardim Santa Rita', 'jardim-santa-rita', 'V1-D-490851'),
  (NULL::uuid, 'Jardim São Pedro', 'jardim-sao-pedro', 'V1-D-492768'),
  (NULL::uuid, 'Jardim Upon The Hills', 'jardim-upon-the-hills', 'V1-D-556985'),
  (NULL::uuid, 'Vila Maria Zilda', 'vila-maria-zilda', 'V1-D-491299')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114807
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marilândia do Sul/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marilândia do Sul', 'PR', 'marilandia-do-sul', 'V1-C-106303', 4114906, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532624')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4114906
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marilena/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marilena', 'PR', 'marilena', 'V1-C-106304', 4115002, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532626')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115002
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mariluz/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mariluz', 'PR', 'mariluz', 'V1-C-106306', 4115101, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532627')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115101
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Maringá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maringá', 'PR', 'maringa', 'V1-C-106308', 4115200, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Aeroporto', 'aeroporto', 'V1-D-492767'),
  (NULL::uuid, 'Borba Gato', 'borba-gato', 'V1-D-492608'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-497065'),
  (NULL::uuid, 'Centro Cívico de Maringá', 'centro-civico-de-maringa', 'V1-D-554470'),
  (NULL::uuid, 'Chácara Paulista', 'chacara-paulista', 'V1-D-509496'),
  (NULL::uuid, 'Chácaras Aeroporto', 'chacaras-aeroporto', 'V1-D-509497'),
  (NULL::uuid, 'Cidade Alta', 'cidade-alta', 'V1-D-492607'),
  (NULL::uuid, 'Cidade Industrial', 'cidade-industrial', 'V1-D-541807'),
  (NULL::uuid, 'Cidade Jardim', 'cidade-jardim', 'V1-D-509500'),
  (NULL::uuid, 'Cidade Nova', 'cidade-nova', 'V1-D-492765'),
  (NULL::uuid, 'Cidade Universitária', 'cidade-universitaria', 'V1-D-491724'),
  (NULL::uuid, 'Condomínio Jardins de Monet', 'condominio-jardins-de-monet', 'V1-D-492831'),
  (NULL::uuid, 'Condomínio Mont Hermon', 'condominio-mont-hermon', 'V1-D-492189'),
  (NULL::uuid, 'Condomínio Nashville', 'condominio-nashville', 'V1-D-492832'),
  (NULL::uuid, 'Condomínio Residencial Monte Alto', 'condominio-residencial-monte-alto', 'V1-D-491212'),
  (NULL::uuid, 'Condomínio Saint Etienne', 'condominio-saint-etienne', 'V1-D-491840'),
  (NULL::uuid, 'Condomínio Solo Rico (Iguatemi)', 'condominio-solo-rico-iguatemi', 'V1-D-552904'),
  (NULL::uuid, 'Conjunto Guaiapó', 'conjunto-guaiapo', 'V1-D-492760'),
  (NULL::uuid, 'Conjunto Habitacional Albino Meneguetti (Iguatemi)', 'conjunto-habitacional-albino-meneguetti-iguatemi', 'V1-D-554967'),
  (NULL::uuid, 'Conjunto Habitacional Céu Azul', 'conjunto-habitacional-ceu-azul', 'V1-D-509501'),
  (NULL::uuid, 'Conjunto Habitacional Hermann Moraes Barros', 'conjunto-habitacional-hermann-moraes-barros', 'V1-D-509503'),
  (NULL::uuid, 'Conjunto Habitacional Iguatemi (Iguatemi)', 'conjunto-habitacional-iguatemi-iguatemi', 'V1-D-552903'),
  (NULL::uuid, 'Conjunto Habitacional Inocente Vila Nova Júnior', 'conjunto-habitacional-inocente-vila-nova-junior', 'V1-D-509504'),
  (NULL::uuid, 'Conjunto Habitacional Itatiaia', 'conjunto-habitacional-itatiaia', 'V1-D-509505'),
  (NULL::uuid, 'Conjunto Habitacional João de Barro Thaís', 'conjunto-habitacional-joao-de-barro-thais', 'V1-D-509506'),
  (NULL::uuid, 'Conjunto Habitacional Karina', 'conjunto-habitacional-karina', 'V1-D-509507'),
  (NULL::uuid, 'Conjunto Habitacional Lea Leal', 'conjunto-habitacional-lea-leal', 'V1-D-509508'),
  (NULL::uuid, 'Conjunto Habitacional Requião', 'conjunto-habitacional-requiao', 'V1-D-509509'),
  (NULL::uuid, 'Conjunto Habitacional Sanenge', 'conjunto-habitacional-sanenge', 'V1-D-509510'),
  (NULL::uuid, 'Conjunto Habitacional Sanenge III', 'conjunto-habitacional-sanenge-iii', 'V1-D-509511'),
  (NULL::uuid, 'Conjunto Habitacional Sol Nascente', 'conjunto-habitacional-sol-nascente', 'V1-D-509513'),
  (NULL::uuid, 'Conjunto João de Barro Champagnat', 'conjunto-joao-de-barro-champagnat', 'V1-D-509514'),
  (NULL::uuid, 'Conjunto João de Barro Cidade Canção', 'conjunto-joao-de-barro-cidade-cancao', 'V1-D-509515'),
  (NULL::uuid, 'Conjunto João de Barro I', 'conjunto-joao-de-barro-i', 'V1-D-509516'),
  (NULL::uuid, 'Conjunto João de Barro Itaparica', 'conjunto-joao-de-barro-itaparica', 'V1-D-509517'),
  (NULL::uuid, 'Conjunto João de Barro Porto Seguro II', 'conjunto-joao-de-barro-porto-seguro-ii', 'V1-D-509518'),
  (NULL::uuid, 'Conjunto Maurílio Correia Pinho', 'conjunto-maurilio-correia-pinho', 'V1-D-491245'),
  (NULL::uuid, 'Conjunto Planville', 'conjunto-planville', 'V1-D-492190'),
  (NULL::uuid, 'Conjunto Residencial Branca Vieira', 'conjunto-residencial-branca-vieira', 'V1-D-509521'),
  (NULL::uuid, 'Conjunto Residencial Cidade Alta', 'conjunto-residencial-cidade-alta', 'V1-D-509523'),
  (NULL::uuid, 'Conjunto Residencial Dona Angelina (Iguatemi)', 'conjunto-residencial-dona-angelina-iguatemi', 'V1-D-552906'),
  (NULL::uuid, 'Conjunto Residencial Itamaraty', 'conjunto-residencial-itamaraty', 'V1-D-509526'),
  (NULL::uuid, 'Conjunto Residencial João Paulo I (Iguatemi)', 'conjunto-residencial-joao-paulo-i-iguatemi', 'V1-D-552905'),
  (NULL::uuid, 'Conjunto Residencial Ney Braga', 'conjunto-residencial-ney-braga', 'V1-D-509529'),
  (NULL::uuid, 'Conjunto Residencial Parigot de Souza', 'conjunto-residencial-parigot-de-souza', 'V1-D-509530'),
  (NULL::uuid, 'Conjunto Residencial Paulino Carlos Filho', 'conjunto-residencial-paulino-carlos-filho', 'V1-D-509531'),
  (NULL::uuid, 'Conjunto Residencial Rodolpho Bernardi', 'conjunto-residencial-rodolpho-bernardi', 'V1-D-509534'),
  (NULL::uuid, 'Conjunto Residencial Santa Terezinha (Iguatemi)', 'conjunto-residencial-santa-terezinha-iguatemi', 'V1-D-552907'),
  (NULL::uuid, 'Conjunto Village Blue', 'conjunto-village-blue', 'V1-D-490852'),
  (NULL::uuid, 'Copacabana Residencial', 'copacabana-residencial', 'V1-D-509535'),
  (NULL::uuid, 'Distrito Industrial 2', 'distrito-industrial-2', 'V1-D-509536'),
  (NULL::uuid, 'Distrito de Floriano (Floriano)', 'distrito-de-floriano-floriano', 'V1-D-552908'),
  (NULL::uuid, 'Distrito de Iguatemi (Iguatemi)', 'distrito-de-iguatemi-iguatemi', 'V1-D-552901'),
  (NULL::uuid, 'Ebenezer', 'ebenezer', 'V1-D-509537'),
  (NULL::uuid, 'Gleba Patrimônio Maringá', 'gleba-patrimonio-maringa', 'V1-D-554565'),
  (NULL::uuid, 'Gleba Pinguim', 'gleba-pinguim', 'V1-D-492228'),
  (NULL::uuid, 'Jardim Aclimação', 'jardim-aclimacao', 'V1-D-509542'),
  (NULL::uuid, 'Jardim Alamar', 'jardim-alamar', 'V1-D-509543'),
  (NULL::uuid, 'Jardim Alvorada', 'jardim-alvorada', 'V1-D-509544'),
  (NULL::uuid, 'Jardim Alvorada II', 'jardim-alvorada-ii', 'V1-D-491874'),
  (NULL::uuid, 'Jardim Alvorada III', 'jardim-alvorada-iii', 'V1-D-491873'),
  (NULL::uuid, 'Jardim Alzira', 'jardim-alzira', 'V1-D-492764'),
  (NULL::uuid, 'Jardim América', 'jardim-america', 'V1-D-509546'),
  (NULL::uuid, 'Jardim Andrade', 'jardim-andrade', 'V1-D-509547'),
  (NULL::uuid, 'Jardim Arezzo', 'jardim-arezzo', 'V1-D-492192'),
  (NULL::uuid, 'Jardim Arpoador', 'jardim-arpoador', 'V1-D-492763'),
  (NULL::uuid, 'Jardim Atami', 'jardim-atami', 'V1-D-548975'),
  (NULL::uuid, 'Jardim Aurora', 'jardim-aurora', 'V1-D-530373'),
  (NULL::uuid, 'Jardim Batel', 'jardim-batel', 'V1-D-492609'),
  (NULL::uuid, 'Jardim Bela Vista', 'jardim-bela-vista', 'V1-D-554105'),
  (NULL::uuid, 'Jardim Belo Horizonte (Iguatemi)', 'jardim-belo-horizonte-iguatemi', 'V1-D-552900'),
  (NULL::uuid, 'Jardim Bertioga', 'jardim-bertioga', 'V1-D-509551'),
  (NULL::uuid, 'Jardim Botânico', 'jardim-botanico', 'V1-D-509554'),
  (NULL::uuid, 'Jardim Brasil', 'jardim-brasil', 'V1-D-509555'),
  (NULL::uuid, 'Jardim Brasília', 'jardim-brasilia', 'V1-D-492762'),
  (NULL::uuid, 'Jardim Califórnia', 'jardim-california', 'V1-D-554963'),
  (NULL::uuid, 'Jardim Campo Belo', 'jardim-campo-belo', 'V1-D-554962'),
  (NULL::uuid, 'Jardim Campos', 'jardim-campos', 'V1-D-1558153'),
  (NULL::uuid, 'Jardim Campos Elísios', 'jardim-campos-elisios', 'V1-D-509556'),
  (NULL::uuid, 'Jardim Canadá', 'jardim-canada', 'V1-D-509557'),
  (NULL::uuid, 'Jardim Canadá 2ª Parte', 'jardim-canada-2-parte', 'V1-D-555018'),
  (NULL::uuid, 'Jardim Catedral', 'jardim-catedral', 'V1-D-509540'),
  (NULL::uuid, 'Jardim Cerro Azul', 'jardim-cerro-azul', 'V1-D-509560'),
  (NULL::uuid, 'Jardim Cidade Monções', 'jardim-cidade-moncoes', 'V1-D-509561'),
  (NULL::uuid, 'Jardim Colina Verde', 'jardim-colina-verde', 'V1-D-550681'),
  (NULL::uuid, 'Jardim Colina Verde II', 'jardim-colina-verde-ii', 'V1-D-555853'),
  (NULL::uuid, 'Jardim Continental', 'jardim-continental', 'V1-D-492188'),
  (NULL::uuid, 'Jardim Copacabana', 'jardim-copacabana', 'V1-D-509563'),
  (NULL::uuid, 'Jardim Diamante', 'jardim-diamante', 'V1-D-541374'),
  (NULL::uuid, 'Jardim Dias I', 'jardim-dias-i', 'V1-D-543989'),
  (NULL::uuid, 'Jardim Dias II', 'jardim-dias-ii', 'V1-D-556859'),
  (NULL::uuid, 'Jardim Dourados', 'jardim-dourados', 'V1-D-509567'),
  (NULL::uuid, 'Jardim Espanha', 'jardim-espanha', 'V1-D-1558570'),
  (NULL::uuid, 'Jardim Europa', 'jardim-europa', 'V1-D-530231'),
  (NULL::uuid, 'Jardim Everest', 'jardim-everest', 'V1-D-548835'),
  (NULL::uuid, 'Jardim Fregadolli', 'jardim-fregadolli', 'V1-D-492761'),
  (NULL::uuid, 'Jardim Galeão', 'jardim-galeao', 'V1-D-492093'),
  (NULL::uuid, 'Jardim Guairacá', 'jardim-guairaca', 'V1-D-550682'),
  (NULL::uuid, 'Jardim Guaporé', 'jardim-guapore', 'V1-D-509568'),
  (NULL::uuid, 'Jardim Hanover', 'jardim-hanover', 'V1-D-509570'),
  (NULL::uuid, 'Jardim Higienópolis', 'jardim-higienopolis', 'V1-D-509571'),
  (NULL::uuid, 'Jardim Iguaçu', 'jardim-iguacu', 'V1-D-509572'),
  (NULL::uuid, 'Jardim Imperador', 'jardim-imperador', 'V1-D-1558152'),
  (NULL::uuid, 'Jardim Imperial', 'jardim-imperial', 'V1-D-509573'),
  (NULL::uuid, 'Jardim Imperial II', 'jardim-imperial-ii', 'V1-D-529858'),
  (NULL::uuid, 'Jardim Império do Sol', 'jardim-imperio-do-sol', 'V1-D-533095'),
  (NULL::uuid, 'Jardim Indaiá', 'jardim-indaia', 'V1-D-509574'),
  (NULL::uuid, 'Jardim Industrial', 'jardim-industrial', 'V1-D-509575'),
  (NULL::uuid, 'Jardim Internorte', 'jardim-internorte', 'V1-D-509576'),
  (NULL::uuid, 'Jardim Ipanema', 'jardim-ipanema', 'V1-D-509577'),
  (NULL::uuid, 'Jardim Ipiranga', 'jardim-ipiranga', 'V1-D-509578'),
  (NULL::uuid, 'Jardim Itaipu', 'jardim-itaipu', 'V1-D-509647'),
  (NULL::uuid, 'Jardim Itapuã', 'jardim-itapua', 'V1-D-492227'),
  (NULL::uuid, 'Jardim Itália', 'jardim-italia', 'V1-D-541375'),
  (NULL::uuid, 'Jardim Itália I', 'jardim-italia-i', 'V1-D-492830'),
  (NULL::uuid, 'Jardim Itália II', 'jardim-italia-ii', 'V1-D-548974'),
  (NULL::uuid, 'Jardim Ivemar', 'jardim-ivemar', 'V1-D-509581'),
  (NULL::uuid, 'Jardim Laodiceia', 'jardim-laodiceia', 'V1-D-509584'),
  (NULL::uuid, 'Jardim Leblon', 'jardim-leblon', 'V1-D-530229'),
  (NULL::uuid, 'Jardim Liberdade', 'jardim-liberdade', 'V1-D-509585'),
  (NULL::uuid, 'Jardim Licce', 'jardim-licce', 'V1-D-530193'),
  (NULL::uuid, 'Jardim Los Angeles', 'jardim-los-angeles', 'V1-D-509586'),
  (NULL::uuid, 'Jardim Lucianópolis', 'jardim-lucianopolis', 'V1-D-551626'),
  (NULL::uuid, 'Jardim Mandacaru', 'jardim-mandacaru', 'V1-D-509588'),
  (NULL::uuid, 'Jardim Marajoara (Iguatemi)', 'jardim-marajoara-iguatemi', 'V1-D-552902'),
  (NULL::uuid, 'Jardim Maravilha', 'jardim-maravilha', 'V1-D-509589'),
  (NULL::uuid, 'Jardim Monte Carlo', 'jardim-monte-carlo', 'V1-D-509591'),
  (NULL::uuid, 'Jardim Monte Rei', 'jardim-monte-rei', 'V1-D-548837'),
  (NULL::uuid, 'Jardim Monte Sinai', 'jardim-monte-sinai', 'V1-D-491143'),
  (NULL::uuid, 'Jardim Montreal', 'jardim-montreal', 'V1-D-509592'),
  (NULL::uuid, 'Jardim Munique', 'jardim-munique', 'V1-D-1558151'),
  (NULL::uuid, 'Jardim Nilza', 'jardim-nilza', 'V1-D-509593'),
  (NULL::uuid, 'Jardim Novo Alvorada', 'jardim-novo-alvorada', 'V1-D-530196'),
  (NULL::uuid, 'Jardim Novo Horizonte', 'jardim-novo-horizonte', 'V1-D-509594'),
  (NULL::uuid, 'Jardim Novo Horizonte II', 'jardim-novo-horizonte-ii', 'V1-D-492759'),
  (NULL::uuid, 'Jardim Novo Horizonte III', 'jardim-novo-horizonte-iii', 'V1-D-491872'),
  (NULL::uuid, 'Jardim Novo Horizonte IV', 'jardim-novo-horizonte-iv', 'V1-D-490912'),
  (NULL::uuid, 'Jardim Novo Oásis', 'jardim-novo-oasis', 'V1-D-509595'),
  (NULL::uuid, 'Jardim Olímpico', 'jardim-olimpico', 'V1-D-509597'),
  (NULL::uuid, 'Jardim Oriental', 'jardim-oriental', 'V1-D-555562'),
  (NULL::uuid, 'Jardim Ouro Cola', 'jardim-ouro-cola', 'V1-D-509598'),
  (NULL::uuid, 'Jardim Oásis', 'jardim-oasis', 'V1-D-509596'),
  (NULL::uuid, 'Jardim Paraíso', 'jardim-paraiso', 'V1-D-509599'),
  (NULL::uuid, 'Jardim Paris', 'jardim-paris', 'V1-D-530243'),
  (NULL::uuid, 'Jardim Paris II', 'jardim-paris-ii', 'V1-D-492094'),
  (NULL::uuid, 'Jardim Paris III', 'jardim-paris-iii', 'V1-D-530374'),
  (NULL::uuid, 'Jardim Paris IV', 'jardim-paris-iv', 'V1-D-492758'),
  (NULL::uuid, 'Jardim Paris VI', 'jardim-paris-vi', 'V1-D-554471'),
  (NULL::uuid, 'Jardim Paulista', 'jardim-paulista', 'V1-D-534320'),
  (NULL::uuid, 'Jardim Paulista III', 'jardim-paulista-iii', 'V1-D-548833'),
  (NULL::uuid, 'Jardim Petrópolis', 'jardim-petropolis', 'V1-D-554886'),
  (NULL::uuid, 'Jardim Piata', 'jardim-piata', 'V1-D-509601'),
  (NULL::uuid, 'Jardim Pilar', 'jardim-pilar', 'V1-D-491142'),
  (NULL::uuid, 'Jardim Pinheiros', 'jardim-pinheiros', 'V1-D-509602'),
  (NULL::uuid, 'Jardim Pinheiros II', 'jardim-pinheiros-ii', 'V1-D-509603'),
  (NULL::uuid, 'Jardim Pinheiros III', 'jardim-pinheiros-iii', 'V1-D-492829'),
  (NULL::uuid, 'Jardim Porto Seguro', 'jardim-porto-seguro', 'V1-D-529912'),
  (NULL::uuid, 'Jardim Quebec', 'jardim-quebec', 'V1-D-492191'),
  (NULL::uuid, 'Jardim Real', 'jardim-real', 'V1-D-509604'),
  (NULL::uuid, 'Jardim Rebouças', 'jardim-reboucas', 'V1-D-509605'),
  (NULL::uuid, 'Jardim Santa Alice', 'jardim-santa-alice', 'V1-D-509607'),
  (NULL::uuid, 'Jardim Santa Clara', 'jardim-santa-clara', 'V1-D-548832'),
  (NULL::uuid, 'Jardim Santa Helena', 'jardim-santa-helena', 'V1-D-509608'),
  (NULL::uuid, 'Jardim Santa Rosa', 'jardim-santa-rosa', 'V1-D-530237'),
  (NULL::uuid, 'Jardim Seminário', 'jardim-seminario', 'V1-D-509615'),
  (NULL::uuid, 'Jardim Social', 'jardim-social', 'V1-D-509616'),
  (NULL::uuid, 'Jardim Sol', 'jardim-sol', 'V1-D-509617'),
  (NULL::uuid, 'Jardim São Basílio', 'jardim-sao-basilio', 'V1-D-1558571'),
  (NULL::uuid, 'Jardim São Clemente', 'jardim-sao-clemente', 'V1-D-543990'),
  (NULL::uuid, 'Jardim São Domingos', 'jardim-sao-domingos', 'V1-D-509611'),
  (NULL::uuid, 'Jardim São Francisco', 'jardim-sao-francisco', 'V1-D-509612'),
  (NULL::uuid, 'Jardim São Jorge', 'jardim-sao-jorge', 'V1-D-509613'),
  (NULL::uuid, 'Jardim São Miguel', 'jardim-sao-miguel', 'V1-D-554563'),
  (NULL::uuid, 'Jardim São Paulo', 'jardim-sao-paulo', 'V1-D-554519'),
  (NULL::uuid, 'Jardim São Silvestre', 'jardim-sao-silvestre', 'V1-D-509614'),
  (NULL::uuid, 'Jardim Tabaete', 'jardim-tabaete', 'V1-D-509618'),
  (NULL::uuid, 'Jardim Tarumã', 'jardim-taruma', 'V1-D-492610'),
  (NULL::uuid, 'Jardim Tropical', 'jardim-tropical', 'V1-D-509619'),
  (NULL::uuid, 'Jardim Três Lagoas', 'jardim-tres-lagoas', 'V1-D-554571'),
  (NULL::uuid, 'Jardim Tupinambá', 'jardim-tupinamba', 'V1-D-509620'),
  (NULL::uuid, 'Jardim Tóquio', 'jardim-toquio', 'V1-D-548973'),
  (NULL::uuid, 'Jardim Universitário', 'jardim-universitario', 'V1-D-509621'),
  (NULL::uuid, 'Jardim Universo', 'jardim-universo', 'V1-D-509622'),
  (NULL::uuid, 'Jardim Veredas II', 'jardim-veredas-ii', 'V1-D-490901'),
  (NULL::uuid, 'Jardim Verônica', 'jardim-veronica', 'V1-D-492756'),
  (NULL::uuid, 'Jardim Vitória', 'jardim-vitoria', 'V1-D-509627'),
  (NULL::uuid, 'Jardim da Glória', 'jardim-da-gloria', 'V1-D-509564'),
  (NULL::uuid, 'Jardim das Nações', 'jardim-das-nacoes', 'V1-D-509565'),
  (NULL::uuid, 'Jardim do Carmo', 'jardim-do-carmo', 'V1-D-548834'),
  (NULL::uuid, 'Jardim dos Pássaros', 'jardim-dos-passaros', 'V1-D-509600'),
  (NULL::uuid, 'Km 120', 'km-120', 'V1-D-543661'),
  (NULL::uuid, 'Km 130', 'km-130', 'V1-D-536002'),
  (NULL::uuid, 'Laranjeiras', 'laranjeiras', 'V1-D-492772'),
  (NULL::uuid, 'Loteamento Alto da Boa Vista', 'loteamento-alto-da-boa-vista', 'V1-D-492766'),
  (NULL::uuid, 'Loteamento Batel', 'loteamento-batel', 'V1-D-509628'),
  (NULL::uuid, 'Loteamento Bela Vista', 'loteamento-bela-vista', 'V1-D-552890'),
  (NULL::uuid, 'Loteamento Grajaú', 'loteamento-grajau', 'V1-D-509629'),
  (NULL::uuid, 'Loteamento Madrid', 'loteamento-madrid', 'V1-D-509630'),
  (NULL::uuid, 'Loteamento Sumaré', 'loteamento-sumare', 'V1-D-550680'),
  (NULL::uuid, 'Maringá Velho', 'maringa-velho', 'V1-D-490911'),
  (NULL::uuid, 'Moradias Atenas', 'moradias-atenas', 'V1-D-535920'),
  (NULL::uuid, 'Novo Centro', 'novo-centro', 'V1-D-492828'),
  (NULL::uuid, 'Parque Avenida', 'parque-avenida', 'V1-D-509633'),
  (NULL::uuid, 'Parque Hortência', 'parque-hortencia', 'V1-D-509641'),
  (NULL::uuid, 'Parque Hortência II', 'parque-hortencia-ii', 'V1-D-492827'),
  (NULL::uuid, 'Parque Industrial', 'parque-industrial', 'V1-D-509645'),
  (NULL::uuid, 'Parque Industrial 200', 'parque-industrial-200', 'V1-D-530199'),
  (NULL::uuid, 'Parque Industrial Bandeirantes', 'parque-industrial-bandeirantes', 'V1-D-509642'),
  (NULL::uuid, 'Parque Industrial Mário Bulhões', 'parque-industrial-mario-bulhoes', 'V1-D-509646'),
  (NULL::uuid, 'Parque Lagoa Dourada', 'parque-lagoa-dourada', 'V1-D-509649'),
  (NULL::uuid, 'Parque Palmeiras', 'parque-palmeiras', 'V1-D-509650'),
  (NULL::uuid, 'Parque Residencial Aeroporto', 'parque-residencial-aeroporto', 'V1-D-509651'),
  (NULL::uuid, 'Parque Residencial Andréa', 'parque-residencial-andrea', 'V1-D-491397'),
  (NULL::uuid, 'Parque Residencial Cidade Nova', 'parque-residencial-cidade-nova', 'V1-D-509656'),
  (NULL::uuid, 'Parque Residencial Eldorado', 'parque-residencial-eldorado', 'V1-D-509657'),
  (NULL::uuid, 'Parque Residencial Patrícia', 'parque-residencial-patricia', 'V1-D-509658'),
  (NULL::uuid, 'Parque Residencial Quebec', 'parque-residencial-quebec', 'V1-D-509659'),
  (NULL::uuid, 'Parque Residencial Tuiuti', 'parque-residencial-tuiuti', 'V1-D-509661'),
  (NULL::uuid, 'Parque Tarumã', 'parque-taruma', 'V1-D-509662'),
  (NULL::uuid, 'Parque da Gávea', 'parque-da-gavea', 'V1-D-509634'),
  (NULL::uuid, 'Parque das Bandeiras', 'parque-das-bandeiras', 'V1-D-509635'),
  (NULL::uuid, 'Parque das Grevíleas', 'parque-das-grevileas', 'V1-D-509636'),
  (NULL::uuid, 'Parque das Grevíleas I', 'parque-das-grevileas-i', 'V1-D-491211'),
  (NULL::uuid, 'Parque das Grevíleas III', 'parque-das-grevileas-iii', 'V1-D-491723'),
  (NULL::uuid, 'Parque das Laranjeiras', 'parque-das-laranjeiras', 'V1-D-509639'),
  (NULL::uuid, 'Parque do Horto', 'parque-do-horto', 'V1-D-492757'),
  (NULL::uuid, 'Portal das Torres', 'portal-das-torres', 'V1-D-530194'),
  (NULL::uuid, 'Recanto Kakogawa', 'recanto-kakogawa', 'V1-D-492755'),
  (NULL::uuid, 'Recanto dos Magnatas', 'recanto-dos-magnatas', 'V1-D-509663'),
  (NULL::uuid, 'Residencial Bim', 'residencial-bim', 'V1-D-492826'),
  (NULL::uuid, 'Residencial Ibirapuera', 'residencial-ibirapuera', 'V1-D-530215'),
  (NULL::uuid, 'Residencial Moreschi', 'residencial-moreschi', 'V1-D-548836'),
  (NULL::uuid, 'Residencial Pioneiro Honorato Vecchi', 'residencial-pioneiro-honorato-vecchi', 'V1-D-554966'),
  (NULL::uuid, 'Residencial Pioneiro Odwaldo Bueno Netto', 'residencial-pioneiro-odwaldo-bueno-netto', 'V1-D-554961'),
  (NULL::uuid, 'Residencial Regente', 'residencial-regente', 'V1-D-530218'),
  (NULL::uuid, 'Residencial Ícaro', 'residencial-icaro', 'V1-D-554558'),
  (NULL::uuid, 'Vila Bosque', 'vila-bosque', 'V1-D-509665'),
  (NULL::uuid, 'Vila Cafelândia', 'vila-cafelandia', 'V1-D-509666'),
  (NULL::uuid, 'Vila Christino', 'vila-christino', 'V1-D-509667'),
  (NULL::uuid, 'Vila Cleópatra', 'vila-cleopatra', 'V1-D-509668'),
  (NULL::uuid, 'Vila Emília', 'vila-emilia', 'V1-D-509669'),
  (NULL::uuid, 'Vila Esperança', 'vila-esperanca', 'V1-D-509670'),
  (NULL::uuid, 'Vila Ipiranga', 'vila-ipiranga', 'V1-D-509671'),
  (NULL::uuid, 'Vila Marumby', 'vila-marumby', 'V1-D-509672'),
  (NULL::uuid, 'Vila Morangueira', 'vila-morangueira', 'V1-D-509673'),
  (NULL::uuid, 'Vila Nevada', 'vila-nevada', 'V1-D-509674'),
  (NULL::uuid, 'Vila Nova', 'vila-nova', 'V1-D-509675'),
  (NULL::uuid, 'Vila Operária', 'vila-operaria', 'V1-D-490777'),
  (NULL::uuid, 'Vila Progresso', 'vila-progresso', 'V1-D-509677'),
  (NULL::uuid, 'Vila Regina', 'vila-regina', 'V1-D-490910'),
  (NULL::uuid, 'Vila Santa Izabel', 'vila-santa-izabel', 'V1-D-509680'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-509682'),
  (NULL::uuid, 'Vila Vardelina', 'vila-vardelina', 'V1-D-509683'),
  (NULL::uuid, 'Zona 01', 'zona-01', 'V1-D-509686'),
  (NULL::uuid, 'Zona 02', 'zona-02', 'V1-D-509687'),
  (NULL::uuid, 'Zona 03', 'zona-03', 'V1-D-509688'),
  (NULL::uuid, 'Zona 04', 'zona-04', 'V1-D-509689'),
  (NULL::uuid, 'Zona 05', 'zona-05', 'V1-D-509690'),
  (NULL::uuid, 'Zona 06', 'zona-06', 'V1-D-509691'),
  (NULL::uuid, 'Zona 07', 'zona-07', 'V1-D-509692'),
  (NULL::uuid, 'Zona 08', 'zona-08', 'V1-D-509693'),
  (NULL::uuid, 'Zona 09', 'zona-09', 'V1-D-509694'),
  (NULL::uuid, 'Zona 10', 'zona-10', 'V1-D-509695'),
  (NULL::uuid, 'Zona 19', 'zona-19', 'V1-D-492226'),
  (NULL::uuid, 'Zona 20', 'zona-20', 'V1-D-509697'),
  (NULL::uuid, 'Zona 22', 'zona-22', 'V1-D-509698'),
  (NULL::uuid, 'Zona 28', 'zona-28', 'V1-D-530230'),
  (NULL::uuid, 'Zona 39', 'zona-39', 'V1-D-509702'),
  (NULL::uuid, 'Zona 47', 'zona-47', 'V1-D-509704'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-492225')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115200
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mariópolis/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mariópolis', 'PR', 'mariopolis', 'V1-C-106309', 4115309, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532628')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115309
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Maripá/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Maripá', 'PR', 'maripa', 'V1-C-106310', 4115358, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532629')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115358
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marmeleiro/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marmeleiro', 'PR', 'marmeleiro', 'V1-C-106314', 4115408, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532630')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115408
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marquinho/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marquinho', 'PR', 'marquinho', 'V1-C-106316', 4115457, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533229')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115457
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Marumbi/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Marumbi', 'PR', 'marumbi', 'V1-C-106319', 4115507, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532632')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115507
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Matelândia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Matelândia', 'PR', 'matelandia', 'V1-C-106320', 4115606, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532633'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-490878')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115606
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Matinhos/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Matinhos', 'PR', 'matinhos', 'V1-C-106321', 4115705, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Albatroz', 'albatroz', 'V1-D-498745'),
  (NULL::uuid, 'Balneário Arco Íris', 'balneario-arco-iris', 'V1-D-494662'),
  (NULL::uuid, 'Balneário Betaras', 'balneario-betaras', 'V1-D-491192'),
  (NULL::uuid, 'Balneário Boqueirão', 'balneario-boqueirao', 'V1-D-499122'),
  (NULL::uuid, 'Balneário Caravela I', 'balneario-caravela-i', 'V1-D-492754'),
  (NULL::uuid, 'Balneário Currais', 'balneario-currais', 'V1-D-499448'),
  (NULL::uuid, 'Balneário Flamingo', 'balneario-flamingo', 'V1-D-492753'),
  (NULL::uuid, 'Balneário Guaciara', 'balneario-guaciara', 'V1-D-492020'),
  (NULL::uuid, 'Balneário Ipacaraí', 'balneario-ipacarai', 'V1-D-498743'),
  (NULL::uuid, 'Balneário Iracema', 'balneario-iracema', 'V1-D-495384'),
  (NULL::uuid, 'Balneário Jamail Mar', 'balneario-jamail-mar', 'V1-D-491453'),
  (NULL::uuid, 'Balneário Jardim Inajá', 'balneario-jardim-inaja', 'V1-D-490773'),
  (NULL::uuid, 'Balneário Junara', 'balneario-junara', 'V1-D-498742'),
  (NULL::uuid, 'Bom Retiro', 'bom-retiro', 'V1-D-498744'),
  (NULL::uuid, 'Caioba', 'caioba', 'V1-D-499290'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533201'),
  (NULL::uuid, 'Cohapar', 'cohapar', 'V1-D-495480'),
  (NULL::uuid, 'Costa Azul', 'costa-azul', 'V1-D-499484'),
  (NULL::uuid, 'Flórida', 'florida', 'V1-D-498980'),
  (NULL::uuid, 'Gaivotas', 'gaivotas', 'V1-D-498977'),
  (NULL::uuid, 'Guarapari', 'guarapari', 'V1-D-495473'),
  (NULL::uuid, 'Jardim Jacarandá', 'jardim-jacaranda', 'V1-D-495474'),
  (NULL::uuid, 'Jardim Miramar', 'jardim-miramar', 'V1-D-495472'),
  (NULL::uuid, 'Jardim Monções', 'jardim-moncoes', 'V1-D-495225'),
  (NULL::uuid, 'Mangue Seco', 'mangue-seco', 'V1-D-491209'),
  (NULL::uuid, 'Marajó', 'marajo', 'V1-D-493682'),
  (NULL::uuid, 'Perequê', 'pereque', 'V1-D-495476'),
  (NULL::uuid, 'Praia Grande', 'praia-grande', 'V1-D-498741'),
  (NULL::uuid, 'Rio da Onça', 'rio-da-onca', 'V1-D-495477'),
  (NULL::uuid, 'Riviera', 'riviera', 'V1-D-498978'),
  (NULL::uuid, 'Riviera I', 'riviera-i', 'V1-D-494156'),
  (NULL::uuid, 'Riviera II', 'riviera-ii', 'V1-D-495479'),
  (NULL::uuid, 'Saint Etiene', 'saint-etiene', 'V1-D-495475'),
  (NULL::uuid, 'Sertãozinho', 'sertaozinho', 'V1-D-495478'),
  (NULL::uuid, 'Solymar', 'solymar', 'V1-D-498976'),
  (NULL::uuid, 'Tabuleiro', 'tabuleiro', 'V1-D-494971')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115705
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mato Rico/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mato Rico', 'PR', 'mato-rico', 'V1-C-106324', 4115739, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533230')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115739
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mauá da Serra/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mauá da Serra', 'PR', 'maua-da-serra', 'V1-C-106325', 4115754, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533231')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115754
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Medianeira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Medianeira', 'PR', 'medianeira', 'V1-C-106326', 4115804, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-531248'),
  (NULL::uuid, 'Maralúcia', 'maralucia', 'V1-D-550360')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115804
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mercedes/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mercedes', 'PR', 'mercedes', 'V1-C-106330', 4115853, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533232')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115853
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Mirador/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Mirador', 'PR', 'mirador', 'V1-C-106331', 4115903, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532634')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4115903
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Miraselva/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Miraselva', 'PR', 'miraselva', 'V1-C-106334', 4116000, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532635')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116000
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Missal/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Missal', 'PR', 'missal', 'V1-C-106335', 4116059, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532636')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116059
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Moreira Sales/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Moreira Sales', 'PR', 'moreira-sales', 'V1-C-106338', 4116109, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532637'),
  (NULL::uuid, 'Paraná d'' Oeste', 'parana-d-oeste', 'V1-D-548811')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116109
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Morretes/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Morretes', 'PR', 'morretes', 'V1-C-106339', 4116208, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Barro Branco', 'barro-branco', 'V1-D-493057'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532468'),
  (NULL::uuid, 'Morro Alto', 'morro-alto', 'V1-D-495393'),
  (NULL::uuid, 'Pôrto de Cima', 'porto-de-cima', 'V1-D-499742'),
  (NULL::uuid, 'Raia Velha', 'raia-velha', 'V1-D-1561637'),
  (NULL::uuid, 'Rio Sagrado', 'rio-sagrado', 'V1-D-498740'),
  (NULL::uuid, 'Sambaqui', 'sambaqui', 'V1-D-495264'),
  (NULL::uuid, 'São João da Graciosa', 'sao-joao-da-graciosa', 'V1-D-493148'),
  (NULL::uuid, 'Sítio do Campo', 'sitio-do-campo', 'V1-D-491285'),
  (NULL::uuid, 'Vila Santo Antônio', 'vila-santo-antonio', 'V1-D-1561639'),
  (NULL::uuid, 'Vila dos Ferroviários', 'vila-dos-ferroviarios', 'V1-D-1561635'),
  (NULL::uuid, 'Zoador', 'zoador', 'V1-D-495263'),
  (NULL::uuid, 'Zona Rural', 'zona-rural', 'V1-D-491985')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116208
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Munhoz de Melo/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Munhoz de Melo', 'PR', 'munhoz-de-melo', 'V1-C-106342', 4116307, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532638')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116307
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nossa Senhora das Graças/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nossa Senhora das Graças', 'PR', 'nossa-senhora-das-gracas', 'V1-C-106349', 4116406, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532639')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116406
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Aliança do Ivaí/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Aliança do Ivaí', 'PR', 'nova-alianca-do-ivai', 'V1-C-106352', 4116505, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532640')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116505
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova América da Colina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova América da Colina', 'PR', 'nova-america-da-colina', 'V1-C-106354', 4116604, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532641')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116604
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Aurora/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Aurora', 'PR', 'nova-aurora', 'V1-C-106356', 4116703, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532643')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116703
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Cantu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Cantu', 'PR', 'nova-cantu', 'V1-C-106361', 4116802, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532644')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116802
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Esperança/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Esperança', 'PR', 'nova-esperanca', 'V1-C-106364', 4116901, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532645')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116901
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Esperança do Sudoeste/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Esperança do Sudoeste', 'PR', 'nova-esperanca-do-sudoeste', 'V1-C-106365', 4116950, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533233')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4116950
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Fátima/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Fátima', 'PR', 'nova-fatima', 'V1-C-106366', 4117008, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532646')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117008
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Laranjeiras/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Laranjeiras', 'PR', 'nova-laranjeiras', 'V1-C-106367', 4117057, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-533234')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117057
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Londrina/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Londrina', 'PR', 'nova-londrina', 'V1-C-106368', 4117107, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532647')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117107
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Olímpia/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Olímpia', 'PR', 'nova-olimpia', 'V1-C-106370', 4117206, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532648')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117206
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Santa Bárbara/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Santa Bárbara', 'PR', 'nova-santa-barbara', 'V1-C-106373', 4117214, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532650')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117214
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Santa Rosa/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Santa Rosa', 'PR', 'nova-santa-rosa', 'V1-C-106374', 4117222, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532651'),
  (NULL::uuid, 'Vila Cristal', 'vila-cristal', 'V1-D-541930')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117222
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Prata do Iguaçu/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Prata do Iguaçu', 'PR', 'nova-prata-do-iguacu', 'V1-C-106371', 4117255, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532649')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117255
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Nova Tebas/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Nova Tebas', 'PR', 'nova-tebas', 'V1-C-106375', 4117271, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532652')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117271
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Novo Itacolomi/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Novo Itacolomi', 'PR', 'novo-itacolomi', 'V1-C-106380', 4117297, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532653')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117297
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

-- Ortigueira/PR
INSERT INTO cities (id, name, state, slug, imovelweb_location_id, ibge_code, in_catalog)
VALUES (gen_random_uuid(), 'Ortigueira', 'PR', 'ortigueira', 'V1-C-106390', 4117305, true)
ON CONFLICT (state, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  ibge_code = EXCLUDED.ibge_code, active = true, in_catalog = true;
INSERT INTO neighborhoods (id, city_id, name, slug, imovelweb_location_id, in_catalog)
SELECT coalesce(v.id, gen_random_uuid()), c.id, v.name, v.slug, v.location_id, true
FROM cities c, (VALUES
  (NULL::uuid, 'Bairro dos França', 'bairro-dos-franca', 'V1-D-541461'),
  (NULL::uuid, 'Centro', 'centro', 'V1-D-532654')
) AS v(id, name, slug, location_id)
WHERE c.ibge_code = 4117305
ON CONFLICT (city_id, slug) DO UPDATE SET name = EXCLUDED.name, imovelweb_location_id = EXCLUDED.imovelweb_location_id,
  active = true, in_catalog = true;

