<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/estrutura.html, encoding.html, document.html, imoveis.html, imovel.html | Sincronizado em: 2026-11-30 -->

# Estrutura do arquivo e encoding

## Encoding

A primeira linha do arquivo deve ser exatamente a declaração XML com UTF-8:

```xml
<?xml version="1.0" encoding="UTF-8"?>
```

A doc diz que o arquivo "deverá obrigatoriamente" usar UTF-8. Outro
encoding quebra acentos e pode fazer o portal atribuir bairro, cidade ou
tipo de imóvel errado. Nenhum encoding alternativo é aceito, ao contrário do
VrSync, que aceita ISO8859-1.

## Hierarquia

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Document>
  <imoveis>
    <imovel>
      <!-- tags do imóvel: ver campos-do-imovel.md -->
    </imovel>
    <imovel>...</imovel>
  </imoveis>
</Document>
```

- **`<Document>`**, com D maiúsculo, é a raiz. Deve ser a primeira tag após
  a declaração. Não pode haver nada fora dela.
- **`<imoveis>`** fica dentro de `<Document>` e contém um ou mais `<imovel>`.
  Não pode ter texto solto direto dentro dela. Obrigatória, com "pelo menos
  uma" ocorrência de `<imovel>`.
- **`<imovel>`** contém as tags de um imóvel.
- A doc não informa limite máximo de imóveis por arquivo nem tamanho máximo
  do arquivo (ver `lacunas-e-duvidas.md`).

## Regras gerais de sintaxe

- **Tags são case-sensitive.** `<Imovel>` ou `<TIPO>` não são reconhecidas.
  Só a raiz `<Document>` tem maiúscula; todas as outras tags são minúsculas.
- **Tag vazia** pode ser escrita como `<tag></tag>` ou `<tag/>`.
- **Todas as tags devem estar presentes, mesmo vazias.** As páginas
  `estrutura.html` e `imovel.html` afirmam isso. Na prática, isso significa
  emitir também as opcionais vazias. A tabela de campos, porém, marca a
  maioria das tags como "NÃO" obrigatória, e para `aceita_troca` diz que o
  default vale quando a tag é omitida. **Default adotado:** emitir sempre
  todas as tags (vazias quando não há valor). O validador trata tag
  opcional ausente como **aviso**, não erro.
- **Números:** sem separador de milhar. Decimal com ponto (`350000.00`), e
  só nos campos `float`. Contagens (`quartos` etc.) são inteiras.
- **Booleanos** são `0` ou `1`.
- **Texto longo** (`descritivo`) vai em `<![CDATA[ ... ]]>`.
- Caracteres especiais fora de CDATA devem ser escapados como em qualquer
  XML (`&amp;`, `&lt;`, `&gt;`).

## Ordem das tags

A doc não declara a ordem como obrigatória, e a ordem do exemplo
(`imovel.html`) difere da ordem da tabela (`especificacoes-tags.html`).
Como default seguro, use a ordem do exemplo oficial, que é a usada em
`exemplos-xml.md`:

```
referencia, codigo_cliente, link_cliente, titulo, transacao, transacao2,
finalidade, finalidade2, destaque, tipo, tipo2, valor, valor_locacao,
valor_iptu, valor_condominio, area_total, area_util, conservacao, quartos,
suites, garagem, banheiro, closet, salas, despensa, bar, cozinha,
quarto_empregada, escritorio, area_servico, lareira, varanda, lavanderia,
aceita_pet, estado, cidade, bairro, cep, endereco, numero, complemento,
esconder_endereco_imovel, descritivo, fotos_imovel, data_atualizacao,
latitude, longitude, video, tour_360, area_comum, area_privativa,
aceita_troca, periodo_locacao
```

São 53 tags no total.
