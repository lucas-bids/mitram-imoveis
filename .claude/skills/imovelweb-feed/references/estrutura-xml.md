# Estrutura do XML (OpenNavent)

Fonte: "3. Estrutura para anúncios XML" e o XSD oficial
`OpenNaventAvisoBR.xsd` (XSD 1.1, anexo da mesma página). Sincronizado em
2026-12-02.

## Esqueleto

```xml
<?xml version="1.0" encoding="UTF-8"?>
<OpenNavent>
  <dataModificacao><![CDATA[1764684000000]]></dataModificacao>
  <Imoveis>
    <Imovel>
      ...
    </Imovel>
  </Imoveis>
</OpenNavent>
```

- Declaração XML obrigatória, com **`encoding="UTF-8"`**. Caracteres fora do
  UTF-8 causam falha de processamento.
- Raiz **`<OpenNavent>`**. Outra raiz gera erro de estrutura.
- Filhos da raiz, **nesta ordem** (xs:sequence): `dataModificacao`,
  `Lancamentos` (opcional, fora do escopo deste skill), `Imoveis`.
- `<Imoveis>` exige **pelo menos um** `<Imovel>`. Ver o risco de feed vazio
  em `conexao-e-hospedagem.md`.
- A raiz aceita atributos extras (`xmlns:xsi` etc.): o XSD tem
  `anyAttribute processContents="skip"`.
- Nomes de tag são **case-sensitive** e em português (`Imoveis`, `Imovel`
  com maiúscula; o resto em camelCase minúsculo).
- Use **CDATA** em campos de texto livre (`titulo`, `descricao`, URLs,
  endereço). Os exemplos oficiais usam CDATA em quase tudo.

## `dataModificacao`

- Data de **geração do arquivo**, em **Unix timestamp em milissegundos**
  (13 dígitos, ex.: `1764684000000`).
- Funciona como trava global: um anúncio alterado via API ou painel **depois**
  dessa data **não** é sobrescrito pelo XML. Ex.: XML gerado às 10:30 e
  anúncio editado no painel às 10:40 → o XML não altera aquele anúncio.
- Vale para o arquivo inteiro, não por anúncio.
- **Não** use segundos (os exemplos oficiais usam `1481656991`, que é
  segundos). Lido como ms, isso cai em 1970 e qualquer edição de painel
  ganharia do XML para sempre. O validador exige 13 dígitos.
- Não use data futura: aí o XML passaria por cima de edições legítimas do
  painel.
- Em feed gerado dinamicamente, use o instante da geração (`Date.now()`).

## Ordem dos elementos: `xs:all` × `xs:sequence`

O XSD mistura os dois modelos. Onde é `xs:all`, a ordem é livre. Onde é
`xs:sequence`, a **ordem é obrigatória**, e os exemplos oficiais a violam
(ver `lacunas-e-conflitos.md`).

| Elemento | Modelo | Ordem exigida |
| --- | --- | --- |
| `OpenNavent` | sequence | `dataModificacao`, `Lancamentos`?, `Imoveis` |
| `Imovel` | all | livre |
| `tipoPropriedade` | all | livre |
| `caracteristica` | all | livre |
| `preco` | **sequence** | `quantidade`, `moeda`, `operacao` |
| `multimidia` | **sequence** | `plantas`?, `imagens`, `videos`?, `tours360`? |
| `imagem` | all | livre |
| `planta` | **sequence** | `urlImagem`, `titulo` |
| `video` | **sequence** | `codigoVideo`, `titulo` |
| `tour360` | **sequence** | `codigoTour360`, `titulo` |
| `localizacao` | all | livre |
| `publicacao` | sequence | `tipoPublicacao` |
| `publicador` | all | livre |

Gerar sempre na ordem do "Esquema geral" abaixo (já compatível com todas as
sequences) evita o problema.

Em `xs:all`, cada filho pode aparecer **no máximo uma vez**. Tags fora do
XSD não são aceitas: o XSD não tem `xs:any` dentro de `Imovel`.

## Esquema geral (ordem recomendada)

```xml
<OpenNavent>
  <dataModificacao/>
  <Imoveis>
    <Imovel>
      <codigoAnuncio/>
      <codigoReferencia/>
      <titulo/>
      <descricao/>
      <tipoPropriedade>
        <idTipo/> <tipo/> <idSubTipo/> <subTipo/>
      </tipoPropriedade>
      <caracteristicas>
        <caracteristica> <id/> <valor/> | <idValor/> </caracteristica>
      </caracteristicas>
      <precos>
        <preco> <quantidade/> <moeda/> <operacao/> </preco>
      </precos>
      <multimidia>
        <plantas> <planta> <urlImagem/> <titulo/> </planta> </plantas>
        <imagens> <imagem> <urlImagem/> <titulo/> </imagem> </imagens>
        <videos> <video> <codigoVideo/> <titulo/> </video> </videos>
        <tours360> <tour360> <codigoTour360/> <titulo/> </tour360> </tours360>
      </multimidia>
      <localizacao>
        <endereco/> <idLocalidade/> <localidade/> <codigoPostal/>
        <mostrarMapa/> <latitude/> <longitude/>
      </localizacao>
      <publicacao> <tipoPublicacao/> </publicacao>
      <publicador>
        <codigoImobiliaria/> <emailUsuario/> <emailContato/>
        <nomeContato/> <telefoneContato/>
      </publicador>
    </Imovel>
  </Imoveis>
</OpenNavent>
```

Obrigatoriedade e limites de cada campo: `campos-do-anuncio.md`.

## Validação formal (XSD 1.1)

O XSD oficial usa **XSD 1.1** (`xs:assert` em `caracteristica`). `xmllint`
e a maioria dos validadores de Node só suportam XSD 1.0, então ele não é
utilizável direto aqui. `scripts/validar-feed.ts` reimplementa as regras do
XSD, mais as da prosa e as dos catálogos.
