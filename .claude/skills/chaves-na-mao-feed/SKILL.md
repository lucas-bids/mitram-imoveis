---
name: chaves-na-mao-feed
description: Use ao gerar, revisar ou validar o feed XML de imóveis para o portal Chaves na Mão — estrutura do XML (Document/imoveis/imovel), campos obrigatórios, listas fechadas de tipo/finalidade/UF, regras de fotos, itens de área comum/privativa e lacunas da documentação oficial.
---

# Integração de feed Chaves na Mão

Integração em lote via XML: a imobiliária publica um arquivo XML numa URL
pública própria e o Chaves na Mão baixa esse arquivo. A doc recomenda que o
XML seja **gerado dinamicamente** e esteja disponível "a qualquer momento".
**Não** documenta frequência de leitura, relatório de erros nem o que
acontece com imóveis que saem do arquivo. Esses pontos estão em
`references/lacunas-e-duvidas.md`.

O formato é **próprio do Chaves na Mão** (`<Document>` → `<imoveis>` →
`<imovel>`, tags em português e minúsculas). **Não é VrSync**: nada do
skill `olx-zap-feed` se aplica aqui, nem nomes de tag, nem enums, nem
regras.

Fonte: https://chavesnamao.github.io/xml-documentation/ (versão v0.0.1,
publicada em 18/11/2025), mais as listas de itens em
`chavesnamao.com.br/imoveis/integracao/areas_*`. Sincronizado em 2026-11-30.

Escopo: só o feed XML de imóveis. Integração de **leads** (webhook) não é
coberta por este skill.

## Referências (`references/`)

Carregue só o(s) arquivo(s) relevante(s) para a tarefa, não todos de uma vez:

- **`estrutura-e-encoding.md`**: declaração UTF-8 obrigatória, raiz
  `<Document>`, `<imoveis>`/`<imovel>`, tags case-sensitive, tags vazias e a
  regra "todas as tags presentes, mesmo vazias".
- **`campos-do-imovel.md`**: tabela completa das tags de `<imovel>` com tipo,
  obrigatoriedade e limites. Cobre códigos de `transacao`/`finalidade`,
  `valor` × `valor_locacao`, flags 0/1, `periodo_locacao` e formatos de
  número e data.
- **`tipos-e-estados.md`**: listas fechadas de `tipo` por `finalidade`
  (RE/CO), grafia exata, e as 27 UFs aceitas.
- **`fotos-video-tour.md`**: `<fotos_imovel>`/`<foto>`, formatos, quantidade,
  resolução, URLs proibidas, `video` e `tour_360`.
- **`descritivo.md`**: regras do `<descritivo>` (obrigatório, até 3000
  caracteres, CDATA, quebras de linha, o que evitar).
- **`areas-comum-e-privativa.md`**: estrutura `<area_comum>`/`<area_privativa>`,
  regras de nomes, regra da piscina e como consultar as listas completas em
  `data/`.
- **`lacunas-e-duvidas.md`**: o que a doc não diz ou contradiz, o default
  seguro adotado para cada ponto e as perguntas em aberto para o suporte.
- **`exemplos-xml.md`**: exemplos completos (venda, locação, venda+locação,
  vários imóveis) montados só com tags documentadas.

## Dados (`data/`)

- `areas-comuns.json` (389 itens) e `areas-privativas.json` (463 itens):
  listas oficiais de itens aceitos, cada um com os tipos de imóvel em que o
  portal o suporta. São grandes: consulte com `grep` ou `jq` em vez de
  carregar inteiras. Exemplo:
  `jq '.itens | keys[]' data/areas-comuns.json | grep -i piscina`.

## Script de validação

`scripts/validar-feed.ts` valida um arquivo XML contra as regras mecânicas
documentadas: estrutura, obrigatórios, enums, tamanhos, formatos, fotos e
itens de área. Viola regra explícita → **erro** (exit 1). Recomendação ou
regra ambígua → **aviso** (não falha). O Chaves na Mão não publica um
validador oficial, então este script é a única checagem estática disponível.

```bash
npx tsx .claude/skills/chaves-na-mao-feed/scripts/validar-feed.ts caminho/para/feed.xml
```
