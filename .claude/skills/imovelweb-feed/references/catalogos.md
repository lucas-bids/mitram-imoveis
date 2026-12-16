# Catálogos (IDs exigidos pelo XML)

O XSD exige IDs que **só existem na API Open** (`idTipo`,
`caracteristica/id`, `idValor`, `idLocalidade`). A integração da Mitram é
via XML, mas os catálogos foram baixados uma vez da API e congelados em
`data/`. O suporte do Imovelweb confirmou por e-mail que **não fornece esses
dados em planilha**: "precisa acessar a API e coletar os dados por lá".

## Origem e validade do snapshot

- Ambiente: **sandbox** (`api-br-sandbox-open.navent.com`), em 2026-12-02.
  Cada arquivo traz `_ambiente` e `_geradoEm`.
- **Produção pode divergir.** A doc diz que os catálogos "são modificados
  continuamente", e o sandbox já diverge dos exemplos oficiais (subtipo `38`
  é "Garden" no sandbox e "Estandar" no exemplo). Antes de ir para
  produção, rebaixe os catálogos com credenciais de produção, se houver, ou
  confirme os IDs usados com o suporte.
- Credenciais do sandbox são **resetadas toda segunda-feira**. Peça novas a
  integracao@imovelweb.com.br.

## Arquivos em `data/`

| Arquivo | Endpoint | Conteúdo |
| --- | --- | --- |
| `tipos-propriedade.json` | `/v1/tipopropriedade` + `/{id}/subtipos` | tipos com seus subtipos |
| `caracteristicas.json` | `/v1/tipopropriedade/{id}/caracteristicas` | `porTipo[idTipo]` → lista com `id`, `nombre`, `categoria`, `alias`, `tipoDeCaracteristica{tipo, valoresAdmitidos}` |
| `operacoes.json` | `/v1/operaciones` | `VENTA`, `ALQUILER`, `ALQUILER_TEMPORAL`, `TRASPASO` |
| `moedas.json` | `/v1/monedas` | `BRL` |
| `planos-publicacao.json` | `/v1/publicacion/planes` | valores de `tipoPublicacao` |
| `mapa-visibilidade.json` | `/v1/mapa/visibilidad` | `NO`, `EXACTO`, `APROXIMADO` |
| `provedores-tour360.json` | `/v1/multimedia/proveedores` | provedores de tour 360 e prefixo de URL |
| `informacao-campos.json` | `/v1/informacion/aviso/{campo}` | limites/obrigatoriedade dos campos de 1º nível (nomes do modelo da API, em espanhol) |
| `localidades-pr.json`, `-sc.json`, `-sp.json` | `/v1/ubicaciones` + `/{id}` | `estados` (nível B), `cidades` da UF (nível C) e `bairrosPorCidade` (nível D) de todos os municípios do IBGE da UF (PR 399, SC 295, SP 645; 2026-12-16). Sem bairros no sandbox: Presidente Castello Branco/SC e Florínea/SP |

`caracteristicas.json` e `localidades-*.json` são grandes: consulte com
`jq`/`grep` em vez de ler inteiros.

## Tipos e subtipos (sandbox, 2026-12-02)

| idTipo | tipo | categoria | subtipos (`idSubTipo` nome) |
| --- | --- | --- | --- |
| `1` | Casa | Residencial | `6` Casa de Condomínio, `7` Casa de Vila, `5` Padrão, `37` Quarto, `33` Sobrado |
| `2` | Apartamento | Residencial | `26` Cobertura, `34` Duplex, `4` Flat, `38` Garden, `2` Kitchenette/Studio, `3` Loft, `1` Padrão, `36` Quarto, `35` Triplex |
| `1003` | Terreno | Residencial | `9` Loteamento/Condomínio, `8` Terreno Padrão |
| `1004` | Rurais | Residencial | `10` Chácara, `12` Fazenda, `13` Haras, `11` Sítio |
| `1005` | Comercial | Comercial | `30` Andar, `14` Box/Garagem, `17` Casa Comercial, `29` Clínica, `16` Conjunto Comercial/sala, `28` Consultório, `20` Galpão/Depósito/Barracão, `22` Hotel, `25` Indústria, `18` Loja de Shopping/Centro Comercial, `19` Loja/Salão, `23` Motel, `31` Ponto Comercial, `24` Pousada/Chalé, `15` Prédio Inteiro, `32` Área Comercial, `27` Área Industrial |

`tipo`/`subTipo` no XML = o nome exato desta tabela.

## Características

Quantidade por tipo: Casa 75, Apartamento 85, Terreno 21, Rurais 28,
Comercial 28. O catálogo é **por idTipo**: um `id` válido para Apartamento
pode não existir em Terreno.

`tipoDeCaracteristica.tipo` decide o formato no XML:

| tipo | XML | valoresAdmitidos |
| --- | --- | --- |
| Campo numerico abierto | `<valor>` número | null |
| Campo abierto | `<valor>` texto | null |
| Checkbox | `<idValor>` | `1` True / `0` False |
| Select | `<idValor>` | lista fechada (ex.: `CON1` → `M2`/`HA`) |

Principais (presentes nos 5 tipos, salvo indicação):

| id | nombre | formato |
| --- | --- | --- |
| `CFT2` | PRINCIPALES\|QUARTO | numérico |
| `CFT3` | PRINCIPALES\|BANHEIRO | numérico |
| `CFT4` | PRINCIPALES\|SUITE (alias MEDIOS_BANOS) | numérico |
| `CFT7` | PRINCIPALES\|VAGA (alias GARAGE) | numérico |
| `CFT5` | PRINCIPALES\|IDADE_DO_IMOVEL | numérico |
| `CFT6` | PRINCIPALES\|CONDOMINIO (valor do condomínio) | numérico |
| `CFT400` | PRINCIPALES\|IPTU | numérico |
| `CFT100` | MEDIDAS\|AREA_TOTAL | numérico |
| `CFT101` | MEDIDAS\|AREA_UTIL | numérico |
| `CON1` | MEDIDAS\|UNIDAD_DE_MEDIDA | select `M2` / `HA` |
| `30001` | OTROS\|ANDARES | numérico |
| `30004` | OTROS\|POSIÇÃO_DO_APTO (só Apartamento) | select `300041` Frente, `300042` Fundos, `300043` Lateral, `300044` Meio |
| `2000199` | GENERALES\|COMPLEMENTO | texto |
| `10088` | GENERALES\|ACEITA_PERMUTA | checkbox |

Comodidades são checkboxes em duas categorias: **Área Privativa** (`200xx`,
ex.: `20012` ar-condicionado, `20017` área de serviço, `20048`
churrasqueira, `20135` permite animais, `20140` piscina, `20199` varanda) e
**Áreas Comuns** (`100xx`, ex.: `10048` churrasqueira, `10071` elevador,
`10140` piscina, `10158` portaria 24h). Existe ainda a categoria
**Agrupada** (`300xx`, ex.: `30027` PISCINA), cuja semântica a doc não
explica. Prefira Área Privativa/Áreas Comuns (ver
`lacunas-e-conflitos.md`).

Consultas úteis:

```bash
D=.claude/skills/imovelweb-feed/data
# características de Apartamento (idTipo 2), uma por linha
jq -r '.porTipo["2"][] | [.id, .nombre, .tipoDeCaracteristica.tipo] | @tsv' $D/caracteristicas.json
# achar por nome/alias
jq -r '.porTipo["1"][] | select((.nombre + (.alias|join(" "))) | test("PISCINA"; "i")) | [.id,.nombre,.categoria] | @tsv' $D/caracteristicas.json
```

## Localidades

Árvore: B (estado) → C (cidade) → D (bairro) → E (se existir). Publicar
exige **nível C ou inferior**. Paraná = `V1-B-256`; Curitiba =
`V1-C-106015` (104 bairros).

```bash
# bairro de Curitiba pelo nome
jq -r '.bairrosPorCidade["V1-C-106015"][] | select(.nombre=="Bigorrilho") | .id' $D/localidades-pr.json
# cidade do PR pelo nome
jq -r '.cidades[] | select(.nombre=="Pinhais") | .id' $D/localidades-pr.json
```

Os nomes de bairro do catálogo nem sempre batem 1:1 com os cadastrados no
banco da Mitram (acentos, grafias alternativas). Normalize antes de casar e
caia para o nível C (cidade) quando o bairro não for encontrado.

## Atualizar os catálogos

```bash
IMOVELWEB_CLIENT_ID=... IMOVELWEB_CLIENT_SECRET=... \
  npx tsx .claude/skills/imovelweb-feed/scripts/baixar-catalogos.ts [--cidades "Curitiba,Pinhais"]
```

- `IMOVELWEB_API_BASE` troca o ambiente (default: sandbox).
- O script só faz login + GETs de catálogo. Nunca grava nem imprime as
  credenciais, e elas **não** vão para arquivo versionado nem para
  `.env.local`.
- `--cidades` define de quais cidades do PR baixar bairros. O default é
  Curitiba e o núcleo da RMC.
- `--ufs PR,SC,SP` baixa os bairros de todos os municípios dessas UFs para
  `localidades-<uf>.json` (só localidades; retomável). Depois rode
  `npx tsx scripts/build-portal-catalog.ts --locations` e aplique os
  `supabase/catalog/locations-*.sql` gerados.
- Após atualizar, rode o validador contra um feed real e revise o diff de
  `data/` (IDs que sumiram quebram o mapeamento).
