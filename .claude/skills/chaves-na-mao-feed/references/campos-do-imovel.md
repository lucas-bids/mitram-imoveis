<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/especificacoes/especificacoes-tags.html, imovel.html | Sincronizado em: 2026-11-30 -->

# Campos do `<imovel>`

Tabela completa das tags. "Obrig." reproduz a coluna da doc (SIM/NÃO).
Lembre que a doc também pede que **todas** as tags estejam presentes,
mesmo vazias (ver `estrutura-e-encoding.md`).

Os obrigatórios são estes 10: `referencia`, `transacao`, `finalidade`,
`destaque`, `tipo`, `valor`, `estado`, `cidade`, `bairro` e `descritivo`.

## Identificação

| Tag | Obrig. | Tipo | Regra |
| --- | --- | --- | --- |
| `referencia` | SIM | string | Referência interna do anunciante. É **a chave de integração** do imóvel no portal: deve ser única no arquivo e estável entre envios. |
| `codigo_cliente` | NÃO | string | Código interno do cliente. Pode ser igual a `referencia`. |
| `link_cliente` | NÃO | string | URL do imóvel no site do anunciante. |
| `titulo` | NÃO | string | Título do anúncio. A doc não informa limite de tamanho. |

## Negócio e tipo

| Tag | Obrig. | Tipo | Regra |
| --- | --- | --- | --- |
| `transacao` | SIM | char(1) | `V` (venda) ou `L` (locação). |
| `transacao2` | NÃO | char(1) | Segunda transação (`V`/`L`), para imóvel em venda **e** locação. Deve ser diferente de `transacao`. Vazia se houver só uma. |
| `finalidade` | SIM | char(2) | `RE` (residencial) ou `CO` (comercial). |
| `finalidade2` | NÃO | char(2) | Segunda finalidade (`RE`/`CO`). Vazia se houver só uma. |
| `destaque` | SIM | integer(1) | `0` = não, `1` = sim. Único controle de destaque documentado. |
| `tipo` | SIM | string | Tipo do imóvel. Deve pertencer à lista da `finalidade`, com grafia exata (ver `tipos-e-estados.md`). |
| `tipo2` | NÃO | string | Tipo para a `finalidade2`, da lista dela. Vazio se houver só uma finalidade. |
| `conservacao` | NÃO | char(1) | `N` (novo) ou `U` (usado). |

## Valores

Todos os valores são `float` com **ponto decimal** e sem separador de
milhar, por exemplo `450000.00`.

| Tag | Obrig. | Regra |
| --- | --- | --- |
| `valor` | SIM | Com uma transação, é o preço dela (venda ou aluguel). Com duas (`transacao2` preenchida), **é o valor de venda**. |
| `valor_locacao` | NÃO | Valor do aluguel. A doc manda usar "somente" quando o imóvel está em venda **e** locação. |
| `valor_iptu` | NÃO | IPTU. A doc não diz se é anual ou mensal (ver `lacunas-e-duvidas.md`). |
| `valor_condominio` | NÃO | Condomínio. |

Regra derivada para imóvel em venda + locação: `transacao=V`,
`transacao2=L`, `valor` = venda, `valor_locacao` = aluguel. A doc não diz o
que acontece com `transacao=L`, `transacao2=V`. Como default seguro, sempre
coloque `V` em `transacao` quando houver as duas.

`periodo_locacao` (integer(1), NÃO): `1` por mês, `2` por dia, `3` por ano,
`4` por semana. Envie **somente** quando houver locação (`L` em `transacao`
ou `transacao2`).

## Áreas e cômodos

| Tag | Obrig. | Tipo | Regra |
| --- | --- | --- | --- |
| `area_total` | NÃO | float | Área total. A doc não informa a unidade; assuma m². |
| `area_util` | NÃO | float | Área útil. |
| `quartos` | NÃO | integer(3) | Dormitórios. |
| `suites` | NÃO | integer(2) | Suítes. |
| `garagem` | NÃO | integer(3) | Vagas de garagem. |
| `banheiro` | NÃO | integer(3) | Banheiros. |
| `closet`, `salas`, `despensa`, `bar`, `cozinha`, `quarto_empregada`, `escritorio`, `area_servico`, `lareira`, `varanda`, `lavanderia` | NÃO | integer(2) | Quantidades de cada cômodo, com no máximo 2 dígitos. |

O texto da doc para `quartos`/`suites`/`garagem`/`banheiro` diz "pode
possuir 2-3 caracteres", em conflito com os tipos integer(2) e integer(3).
O validador usa o tipo da tabela: 3 dígitos para quartos, garagem e
banheiro; 2 para suites e os demais.

## Localização

| Tag | Obrig. | Tipo | Regra |
| --- | --- | --- | --- |
| `estado` | SIM | char(2) | Sigla da UF em maiúsculas (ver `tipos-e-estados.md`). |
| `cidade` | SIM | string | Nome da cidade, com acentos corretos. Deve pertencer à UF. |
| `bairro` | SIM | string | Nome do bairro. |
| `cep` | NÃO | string(9) | Só dígitos (`80000000`) ou formato Correios (`80000-000`). Máximo 9 caracteres. Deve casar com cidade/UF. |
| `endereco` | NÃO | string(200) | **Só o logradouro**, sem bairro, número ou complemento. |
| `numero` | NÃO | string(10) | Número. |
| `complemento` | NÃO | string(50) | Complemento. |
| `esconder_endereco_imovel` | NÃO | integer(1) | `1` esconde o endereço no portal; `0` mostra. |
| `latitude` | NÃO | string | Formato decimal do Google. |
| `longitude` | NÃO | string | Formato decimal do Google. |

Atenção: os exemplos da doc para latitude e longitude estão **trocados**
(latitude "-49.1829", longitude "-25.4026"; Curitiba fica em lat ≈ -25.4,
lng ≈ -49.2). Envie a latitude real em `latitude`. O validador avisa se a
latitude estiver fora de [-90, 90] ou se os valores parecerem invertidos
para o Brasil.

## Mídia, texto e extras

| Tag | Obrig. | Tipo | Regra |
| --- | --- | --- | --- |
| `descritivo` | SIM | text | Até 3000 caracteres, em CDATA (ver `descritivo.md`). |
| `fotos_imovel` | NÃO | TAG | Bloco de fotos (ver `fotos-video-tour.md`). |
| `video` | NÃO | string | Link do YouTube que abre no navegador, **não** código de embed. |
| `tour_360` | NÃO | string | Link do tour 360 que abre no navegador, não embed. |
| `area_comum` | NÃO | TAG | Itens `<item>` da lista oficial (ver `areas-comum-e-privativa.md`). |
| `area_privativa` | NÃO | TAG | Itens `<item>` da lista oficial. |
| `data_atualizacao` | NÃO | datetime | Data de cadastro ou última atualização, no formato `AAAA-MM-DD HH:MM:SS` (com espaço, sem `T`, sem fuso). A doc pede a data de última atualização quando o sistema a tiver. |
| `aceita_troca` | NÃO | integer(1) | `0`/`1`. Se omitida, vale "não aceita". |
| `aceita_pet` | NÃO | integer(1) | `0`/`1`. |
| `periodo_locacao` | NÃO | integer(1) | `1`–`4`, só com locação (ver "Valores"). |
