-- Somente leitura. Imóveis que usam valores fora do catálogo dos portais.
-- Continuam no ar, mas a próxima edição vai exigir uma opção válida.
--
-- "cidade" merece atenção: enquanto ela não entrar no catálogo (etapa 2), o
-- imóvel não pode ser salvo pelo formulário.

SELECT p.internal_code, p.status, x.campo, x.valor
FROM properties p
CROSS JOIN LATERAL (
  SELECT 'tipo' AS campo, t.name AS valor FROM property_types t WHERE t.id = p.property_type_id AND NOT t.in_catalog
  UNION ALL
  SELECT 'cidade', c.name || '/' || c.state FROM cities c WHERE c.id = p.city_id AND NOT c.in_catalog
  UNION ALL
  SELECT 'bairro', n.name FROM neighborhoods n WHERE n.id = p.neighborhood_id AND NOT n.in_catalog
  UNION ALL
  SELECT 'característica', f.name || CASE WHEN f.in_catalog THEN ' (não se aplica ao tipo)' ELSE '' END
  FROM property_features pf
  JOIN features f ON f.id = pf.feature_id
  JOIN property_types t ON t.id = p.property_type_id
  WHERE pf.property_id = p.id AND (NOT f.in_catalog OR NOT t.slug = ANY (f.property_type_slugs))
) x
WHERE p.status <> 'trashed'
ORDER BY x.campo, p.internal_code;
