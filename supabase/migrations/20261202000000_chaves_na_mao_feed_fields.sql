-- Campos necessários para o feed XML do Chaves na Mão.
--
-- Mesmo modelo do OLX (20260922000000_olx_feed_fields.sql): a imobiliária
-- hospeda um XML numa URL pública (/api/feed/chavesnamao.xml) e o portal baixa
-- o arquivo. O formato é próprio do Chaves na Mão — não é VrSync — e também
-- exige listas fechadas que `property_types` e `features` (tabelas livres,
-- editáveis pelo admin) não conseguem expressar sozinhas. Daí as colunas de
-- mapeamento abaixo, uma família separada das colunas `olx_*`.

-- ---------------------------------------------------------------------------
-- 1. Tipo de imóvel -> `tipo` + `finalidade` do Chaves na Mão
-- ---------------------------------------------------------------------------
-- `cnm_tipo` precisa ser idêntico a um item da lista da `cnm_finalidade`
-- (grafia, acentos e espaços em volta de "/"). O feed confere de novo em
-- código e descarta o imóvel se não bater. Tipo sem mapeamento (NULL) não
-- entra no feed, em vez de gerar um anúncio inválido.

ALTER TABLE property_types
  ADD COLUMN IF NOT EXISTS cnm_tipo text,
  ADD COLUMN IF NOT EXISTS cnm_finalidade text;

ALTER TABLE property_types
  DROP CONSTRAINT IF EXISTS property_types_cnm_finalidade_check;
ALTER TABLE property_types
  ADD CONSTRAINT property_types_cnm_finalidade_check
  CHECK (cnm_finalidade IS NULL OR cnm_finalidade IN ('RE', 'CO'));

UPDATE property_types SET
  cnm_tipo = CASE slug
    WHEN 'casa'                THEN 'Casa / Sobrado'
    WHEN 'sobrado'             THEN 'Casa / Sobrado'
    WHEN 'apartamento'         THEN 'Apartamento'
    WHEN 'terreno'             THEN 'Terreno / Lote'
    WHEN 'chacara'             THEN 'Sítio / Chácara'
    WHEN 'casa-em-condominio'  THEN 'Casa / Sobrado em Condomínio'
  END,
  cnm_finalidade = 'RE'
WHERE slug IN ('casa', 'sobrado', 'apartamento', 'terreno', 'chacara', 'casa-em-condominio')
  AND cnm_tipo IS NULL;

-- ---------------------------------------------------------------------------
-- 2. Característica -> item de `area_comum` / `area_privativa`
-- ---------------------------------------------------------------------------
-- As duas listas oficiais grafam itens de forma diferente ("Churrasqueira
-- coletiva" na comum, "Churrasqueira" na privativa), então cada lista tem a
-- sua coluna. Característica com só uma coluna preenchida vai sempre para
-- aquela área; com as duas, o feed decide pelo tipo do imóvel (condomínio ->
-- comum, imóvel isolado -> privativa). Sem nenhuma, é apenas omitida.

ALTER TABLE features
  ADD COLUMN IF NOT EXISTS cnm_area_comum text,
  ADD COLUMN IF NOT EXISTS cnm_area_privativa text;

UPDATE features SET
  cnm_area_comum = CASE slug
    WHEN 'churrasqueira'  THEN 'Churrasqueira coletiva'
    WHEN 'piscina'        THEN 'Piscina'
    WHEN 'area-gourmet'   THEN 'Espaço gourmet'
    WHEN 'elevador'       THEN 'Elevador(es)'
    WHEN 'portaria-24h'   THEN 'Portaria 24h'
    WHEN 'parquinho'      THEN 'Playground'
    WHEN 'playground'     THEN 'Playground'
  END,
  cnm_area_privativa = CASE slug
    WHEN 'churrasqueira'    THEN 'Churrasqueira'
    WHEN 'piscina'          THEN 'Piscina'
    WHEN 'area-gourmet'     THEN 'Espaço gourmet'
    WHEN 'sacada'           THEN 'Sacada'
    WHEN 'area-de-servico'  THEN 'Área de serviço'
  END
WHERE slug IN (
  'churrasqueira', 'piscina', 'area-gourmet', 'elevador', 'portaria-24h',
  'parquinho', 'playground', 'sacada', 'area-de-servico'
)
  AND cnm_area_comum IS NULL
  AND cnm_area_privativa IS NULL;
