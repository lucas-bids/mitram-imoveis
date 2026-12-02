# Campos do anúncio (`<Imovel>`)

Fontes: "3. Estrutura para anúncios XML", XSD `OpenNaventAvisoBR.xsd`,
metadados da API (`GET /v1/informacion/aviso/{campo}`, salvos em
`data/informacao-campos.json`) e catálogos em `data/`. Sincronizado em
2026-12-02.

Regra deste skill: onde as fontes divergem, vale a **mais restritiva**. A
coluna "Conflito" aponta a divergência, detalhada em
`lacunas-e-conflitos.md`. Os 11 filhos de `<Imovel>` são **todos
obrigatórios** pelo XSD.

## Identificação e texto

| Tag | Obrig. | Regra | Conflito |
| --- | --- | --- | --- |
| `codigoAnuncio` | sim | 1–100 caracteres, **único no arquivo** e em toda a integração. Sem acentos/diacríticos (a API: "No se aceptan diacríticos"). É a chave do anúncio no portal: **nunca mude** o código de um imóvel já publicado, senão vira outro anúncio. | — |
| `codigoReferencia` | sim | 1–99 caracteres. Referência interna da imobiliária, não precisa ser única. | prosa diz opcional; XSD exige |
| `titulo` | sim | **10–80** caracteres. | prosa 10–100; XSD/API 1–80 |
| `descricao` | sim | **50–10000** caracteres, texto livre. Use CDATA (quebras de linha são preservadas). | prosa não cita limites |

Se o título não for enviado, a prosa diz que o portal monta "`<tipo>` em
`<operacao>` em `<localidade>`". Mas o XSD o exige, então envie sempre.

## `tipoPropriedade`

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `idTipo` | sim | ID do catálogo (`data/tipos-propriedade.json`) |
| `tipo` | sim | `nombre` **exato** do mesmo tipo (ex.: `2` ↔ `Apartamento`) |
| `idSubTipo` | não | ID de subtipo **do mesmo tipo** |
| `subTipo` | não | `nombre` exato do subtipo |

Tipos no catálogo BR (sandbox): `1` Casa, `2` Apartamento, `1003` Terreno,
`1004` Rurais, `1005` Comercial. Subtipos: ver `catalogos.md`. A prosa trata
idTipo e tipo como alternativos, mas o XSD exige os dois. Envie ID e nome
coerentes. A doc recomenda o formato "com IDs" para evitar erro de grafia.

## `caracteristicas`

Container obrigatório com **≥ 1** `<caracteristica>`. Cada uma:

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `id` | sim | ID do catálogo de características **do idTipo** do imóvel |
| `valor` | condicional | só para `tipoDeCaracteristica.tipo` = "Campo numerico abierto" ou "Campo abierto" |
| `idValor` | condicional | só para "Checkbox" e "Select": um `idValor` de `valoresAdmitidos` |
| `nome` | não | descontinuado ("no se debería usar más" no XSD). Pode omitir. |

- XSD 1.1: `assert test="valor or idValor"`. Pelo menos um dos dois.
- Campo aberto/numérico → **não** enviar `idValor` (comentário do XSD).
- Checkbox: `idValor` `1` = True, `0` = False. Para "não tem", basta omitir a
  característica.
- Numérico: número puro, sem separador de milhar, ponto como decimal.

**Preço de condomínio e IPTU são características, não preços:** `CFT6`
(PRINCIPALES|CONDOMINIO) e `CFT400` (PRINCIPALES|IPTU), valores em BRL.
Áreas: `CFT100` área total e `CFT101` área útil, mais `CON1` = `M2`
(unidade).

Sugeridas pela doc da API para evitar warnings de qualidade:
SUPERFICIE_TOTAL (`CFT100`), MEDIO_BANO (`CFT4`) e GARAGE (`CFT7`). Ver o
alias confuso de `CFT4` em `lacunas-e-conflitos.md`.

## `precos`

Container obrigatório com **≥ 1** `<preco>`, um por operação. Filhos em
**ordem fixa** (xs:sequence):

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `quantidade` | sim | **Inteiro > 0**, sem separador de milhar nem decimais. No Brasil preço 0 **não** é aceito. `185.000` vira 185 e `185,000` dá erro. |
| `moeda` | sim | `BRL` (único valor do catálogo BR) |
| `operacao` | sim | `VENTA`, `ALQUILER`, `ALQUILER_TEMPORAL`, `TRASPASO` (catálogo) |

- Venda + locação = dois `<preco>` no mesmo `<precos>`. Não repita a mesma
  operação.
- Os valores de `operacao` são em **espanhol e maiúsculas**, mesmo no
  Brasil. A prosa cita "Venta, Alquiler, Traspaso, Alquiler temporal" e o
  arquivo 3.1 cita "Venda/Aluguel/Temporada". Use **exatamente** os valores
  do catálogo.
- Mapeamento natural: venda → `VENTA`, locação → `ALQUILER`, temporada →
  `ALQUILER_TEMPORAL`. `TRASPASO` (passe de ponto) não se aplica a imóvel
  residencial.

## `multimidia`

Obrigatório, com `<imagens>` obrigatório (**5–50** imagens). Detalhes,
ordem e plantas/vídeos/tours em `multimidia.md`.

## `localizacao`

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `endereco` | sim | 1–200 caracteres. Só é exibido se o mapa for exibido. |
| `mostrarMapa` | sim | `NO`, `EXACTO` ou `APROXIMADO` (ver abaixo) |
| `idLocalidade` | um dos dois | ID **nível C (cidade) ou inferior** (`V1-C-…`, `V1-D-…`, `V1-E-…`). Nível B (estado) é rejeitado. |
| `localidade` | um dos dois | Texto `Bairro,Cidade,Estado,País` separado por vírgulas (ex.: `Batel,Curitiba,Paraná,Brasil`) |
| `codigoPostal` | não | até 100 caracteres |
| `latitude` | não* | decimal, −90..90 |
| `longitude` | não* | decimal, −180..180 |

- Se `idLocalidade` e `localidade` vierem juntos, o portal **prioriza
  `idLocalidade`**. Prefira `idLocalidade` no nível de **bairro (D)** quando
  existir (`data/localidades-pr.json`).
- `mostrarMapa`: `EXACTO` mostra o mapa no endereço exato; `APROXIMADO`
  mostra a área sem revelar o endereço; `NO` não mostra mapa **nem
  endereço**.
- \*Latitude/longitude são opcionais no XSD, mas **recomendadas**,
  sobretudo com `EXACTO`. Sem elas, o portal geocodifica o endereço por um
  serviço externo com cota, que pode falhar e prejudicar a qualidade e o
  posicionamento do anúncio. Envie as duas juntas.
- Curitiba fica em latitude ≈ −25,4 e longitude ≈ −49,3: **as duas são
  negativas**. O exemplo oficial usa longitude `58.44` positiva, um erro de
  sinal que não deve ser copiado.

## `publicacao`

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `tipoPublicacao` | sim | Plano do catálogo: `HOME`, `DESTACADO`, `SIMPLE`, `GRATIS`, `ALQUILER_SIMPLE`, `EXCLUSIVE`, `EXCLUSIVE_II` (+ `DESARROLLOS_*`, só lançamentos) |

- A prosa diz que, sem a tag, o default é `SIMPLE`, mas o XSD a exige.
  Envie sempre.
- No fluxo RELA, se o plano pedido não tiver crédito, o sistema tenta os
  planos com crédito do maior para o menor destaque. Quais planos a Mitram
  tem contratados é dado comercial: confirme com o Imovelweb.

## `publicador`

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `codigoImobiliaria` | sim | Código da imobiliária **no Imovelweb** (fornecido por eles; não é o CRECI) |
| `emailUsuario` | não | 1–200, e-mail do usuário no painel |
| `emailContato` | não | 1–255, e-mail exibido para contato |
| `nomeContato` | não | 1–255 |
| `telefoneContato` | não | 1–255 |
| `callbackTokenClient` | não | só no XSD, sem descrição na doc |

Todo campo enviado em `publicador` **substitui** o dado cadastrado no painel
(nome, e-mail, telefone). Para usar o cadastro do painel, envie só
`codigoImobiliaria`. O arquivo 3.1 diz que os dados de contato "costumam ser
ignorados", o que contradiz a página principal: trate como incerto.
