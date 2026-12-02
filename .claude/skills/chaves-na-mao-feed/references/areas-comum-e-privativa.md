<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/especificacoes/especificacoes-area-comum.html, especificacoes-area-privativa.html; listas: https://www.chavesnamao.com.br/imoveis/integracao/areas_comuns/ e /areas_privativas/ | Sincronizado em: 2026-11-30 -->

# Área comum e área privativa

## Estrutura

```xml
<area_comum>
  <item>Piscina</item>
  <item>Salão de festas</item>
  <item>Portaria 24h</item>
</area_comum>
<area_privativa>
  <item>Churrasqueira</item>
  <item>Ar Condicionado</item>
</area_privativa>
```

- Ambas são opcionais. Sem itens, use a forma vazia: `<area_comum/>`,
  `<area_privativa/>`.
- Se a tag tiver conteúdo, deve ter **pelo menos um** `<item>`.
- **`area_comum`** reúne as áreas do condomínio ou prédio, compartilhadas.
  **`area_privativa`** reúne as características da própria unidade.

## Regras de nome

- Use **exatamente** o nome da lista oficial: mesma grafia, acentos e
  capitalização. A doc pede "primeira letra maiúscula", e a lista é a
  autoridade (por exemplo, `Ar condicionado` em área comum e
  `Ar Condicionado` em área privativa).
- **Sem abreviações**: a doc cita "Quad." e "AC" como exemplos de erro.
- As listas comum e privativa são **diferentes**. Um nome válido numa pode
  não existir na outra (`Churrasqueira` só existe em privativa; na comum é
  `Churrasqueira coletiva`). 83 nomes aparecem nas duas.

## Regra da piscina

A piscina pode ir em `<area_comum>` (piscina do condomínio) **ou** em
`<area_privativa>` (piscina da casa), "mas não em ambos ao mesmo tempo".
O validador dá erro se algum item com "piscina" no nome aparecer nas duas
áreas do mesmo imóvel.

## Listas completas (`data/`)

As listas oficiais estão em `data/areas-comuns.json` (389 itens) e
`data/areas-privativas.json` (463 itens), copiadas das páginas do portal em
2026-11-30 e conferidas byte a byte. Formato:

```json
{
  "tipos_suportados": ["Apartamento", "Casa / Sobrado", "..."],
  "itens": { "Academia": [0, 3, 4, 5, 8, 11, 12, 14, 15, 19], "...": [] }
}
```

Cada item aponta para os índices de `tipos_suportados`, que são os tipos de
imóvel em que o portal aceita o item. **Os índices são diferentes entre os
dois arquivos**: resolva sempre pelo `tipos_suportados` do próprio arquivo.

Consultas úteis:

```bash
# todos os nomes de uma lista
jq -r '.itens | keys[]' .claude/skills/chaves-na-mao-feed/data/areas-comuns.json
# itens aceitos para um tipo
jq -r '(.tipos_suportados | index("Apartamento")) as $i | .itens | to_entries[] | select(.value | index($i)) | .key' \
  .claude/skills/chaves-na-mao-feed/data/areas-privativas.json
```

## Tipos das listas × `tipo` do XML

As listas de itens usam nomes de tipo que **não batem 100%** com o enum de
`tipo` (`tipos-e-estados.md`):

| Lista de itens | `tipo` do XML | Status |
| --- | --- | --- |
| `Galpão / Depósito` | `Barracão / Galpão` | Equivalência provável, não confirmada |
| `Prédio` | `Edifício` | Equivalência provável, não confirmada |
| `Terreno Padrão` (só em área comum, nos itens `Piscina` e `Playground`) | — | Não existe no enum de `tipo`; provável resquício |

Como a compatibilidade entre item e tipo não é regra explícita da doc do
XML, o validador trata "item não suportado para este tipo" como **aviso**,
usando as equivalências acima. Item fora da lista é **erro**.
