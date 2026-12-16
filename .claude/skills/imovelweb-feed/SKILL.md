---
name: imovelweb-feed
description: Use ao gerar, revisar ou validar o feed XML de imóveis para o Imovelweb (Grupo QuintoAndar / plataforma Open, formato OpenNavent — o mesmo do Wimoveis): estrutura do XML, campos obrigatórios do XSD oficial, catálogos de IDs (tipos, subtipos, características, localidades), regras de imagens, hospedagem/IPs, XML de resultado e conflitos da documentação oficial.
---

# Integração de feed Imovelweb (OpenNavent)

Integração em lote via XML: a imobiliária hospeda um arquivo XML (HTTP ou
FTP, opcionalmente ZIP/GZIP) e o Imovelweb o baixa. O arquivo é um
**snapshot completo**: anúncios novos são criados, existentes são
atualizados e **todo anúncio ausente do XML sai do ar**. Não há
autenticação no fluxo XML. A frequência de leitura não é documentada.

O formato é **OpenNavent** (`<OpenNavent>` → `<Imoveis>` → `<Imovel>`, tags
em português, valores de catálogo em espanhol: `VENTA`, `ALQUILER`).
**Não é VrSync**: nada do skill `olx-zap-feed` se aplica aqui, nem tags, nem
enums, nem regras.

O XSD exige **IDs de catálogo** (`idTipo`, `caracteristica/id`, `idValor`,
`idLocalidade`) que só existem na API Open. Eles foram baixados do
**sandbox** e congelados em `data/`. Ver `references/catalogos.md` antes de
usar em produção.

Fontes: https://open-classifieds.notion.site/bra ("Documentação Open BR" →
XML), o XSD oficial `OpenNaventAvisoBR.xsd` (v1.1) anexado à página
"3. Estrutura para anúncios XML", os exemplos BR oficiais e a API sandbox
(`api-br-sandbox-open.navent.com`). Sincronizado em 2026-12-02.

Escopo: só o feed XML de **anúncios avulsos** (`<Imoveis>`). Fora do
escopo: publicação via API REST, callbacks/leads e lançamentos
(`<Lancamentos>`/`<unidades>`).

## Referências (`references/`)

Carregue só o(s) arquivo(s) relevante(s) para a tarefa, não todos de uma vez:

- **`conexao-e-hospedagem.md`**: snapshot (ausente = offline), HTTP/FTP,
  HEAD + `Content-Type`, TLS, 13 IPs de whitelist, regras de mídia (6000 px,
  10 MB, E-Tag, "mesma URL = mesma imagem") e o e-mail de passagem para
  produção.
- **`estrutura-xml.md`**: declaração UTF-8, raiz, `dataModificacao` (Unix
  **ms**, trava contra edições do painel), onde a ordem dos elementos
  importa (`xs:sequence`) e o esquema geral na ordem recomendada.
- **`campos-do-anuncio.md`**: tabela de todos os campos de `<Imovel>` com
  obrigatoriedade, limites (regra mais restritiva entre XSD e prosa),
  `tipoPropriedade`, `caracteristicas` (`valor` × `idValor`), `precos`,
  `localizacao`, `publicacao` e `publicador`.
- **`multimidia.md`**: imagens (5–50, formatos), plantas, vídeos (só ID do
  YouTube) e tours 360 (provedores do catálogo), com a ordem exigida.
- **`catalogos.md`**: o que há em `data/`, tabela de tipos/subtipos,
  características principais (incl. condomínio/IPTU como características),
  localidades, consultas `jq` e como rebaixar os catálogos.
- **`erros-e-resultado.md`**: erros comuns, como ler o XML de resultado
  (OK/ERROR/WARNING/INFO) e como pedir a URL do resultado ao suporte.
- **`lacunas-e-conflitos.md`**: cada divergência entre XSD, prosa,
  exemplos e catálogo, o default adotado e as perguntas em aberto para o
  suporte. Leia antes de decidir algo que a doc não deixa claro.
- **`exemplos-xml.md`**: feed completo válido (venda, aluguel,
  venda+aluguel) e o que os exemplos oficiais erram.

## Dados (`data/`)

Snapshots JSON da API sandbox (cada um com `_ambiente` e `_geradoEm`):
`tipos-propriedade.json`, `caracteristicas.json` (por `idTipo`),
`operacoes.json`, `moedas.json`, `planos-publicacao.json`,
`mapa-visibilidade.json`, `provedores-tour360.json`,
`informacao-campos.json` e `localidades-pr.json`, `-sc.json`, `-sp.json`
(cidades e bairros de todos os municípios da UF). Os grandes (`caracteristicas`,
`localidades-*`) devem ser
consultados com `jq`/`grep`, sem carregar inteiros.

## Scripts

`scripts/validar-feed.ts` valida um XML contra as regras do XSD (inclusive
ordem de `xs:sequence` e o `assert` de característica), as da prosa e os
catálogos em `data/`. Violação → **ERRO** (exit 1). Recomendação de
qualidade ou ponto ambíguo → **AVISO**. O XSD oficial é 1.1 e não roda em
`xmllint`, então este script é a checagem estática disponível. Não verifica
se as URLs de imagem respondem.

```bash
npx tsx .claude/skills/imovelweb-feed/scripts/validar-feed.ts caminho/para/feed.xml
```

`scripts/baixar-catalogos.ts` atualiza `data/` a partir da API (só login +
GETs). As credenciais vêm de `IMOVELWEB_CLIENT_ID`/`IMOVELWEB_CLIENT_SECRET`
e nunca são gravadas. Detalhes em `references/catalogos.md`.
