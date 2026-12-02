# Lacunas e conflitos da documentação

As fontes do Imovelweb se contradizem: prosa (Notion), XSD oficial,
exemplos XML oficiais, a página "3.1 Campos obrigatórios" e o catálogo da
API. Regra deste skill: **vale a mais restritiva**. Abaixo, cada
divergência, o default adotado e o que perguntar ao suporte
(integracao@imovelweb.com.br). Levantado em 2026-12-02.

Confiabilidade das fontes, da maior para a menor:

1. **XSD** `OpenNaventAvisoBR.xsd` (v1.1, atualizado recentemente) e
   **catálogos da API**.
2. Página "3. Estrutura para anúncios XML".
3. Exemplos XML oficiais (`xml_*_br.xml`): antigos (`dataModificacao` de
   2016), com USD/ARS e textos argentinos. Violam o próprio XSD.
4. Página "3.1 Campos obrigatórios": usa tags que **não existem**
   (`<Codigo>`, `<Tipo>`, `<Preco>`, `<Moeda>`, `<Quartos>`, `<Latitud>`…).
   Parece texto genérico. **Ignore.**

## Conflitos e default adotado

| # | Ponto | Fontes divergentes | Default adotado |
| --- | --- | --- | --- |
| 1 | Tamanho de `titulo` | prosa 10–100; XSD e API 1–80 | **10–80** |
| 2 | `codigoReferencia` | prosa: opcional; XSD: obrigatório 1–99 | **sempre enviar** (pode repetir o `codigoAnuncio`) |
| 3 | `descricao` | prosa sem limite; XSD/API 50–10000 | **50–10000** |
| 4 | Nº de imagens | prosa "até 50"; XSD 5–50 | **5–50**. Imóvel com < 5 fotos fica fora do feed. |
| 5 | `idTipo` × `tipo` | prosa: alternativos; XSD: ambos obrigatórios | **enviar os dois**, coerentes com o catálogo |
| 6 | `caracteristicas` | prosa: sem obrigatoriedade; XSD: ≥ 1 | **≥ 1** (na prática, quartos/banheiros/área) |
| 7 | `tipoPublicacao` | prosa: default SIMPLE se omitido; XSD: obrigatório | **sempre enviar** |
| 8 | `publicacao`, `publicador`, `mostrarMapa` | prosa trata como opcionais; XSD exige | **sempre enviar** |
| 9 | Ordem em `preco`, `multimidia`, `planta`, `video`, `tour360` | exemplos usam outra ordem; XSD usa xs:sequence | **ordem do XSD** (ver `estrutura-xml.md`) |
| 10 | `dataModificacao` | prosa: Unix **ms**; exemplos: 10 dígitos (segundos) | **ms, 13 dígitos** |
| 11 | Nome da tag de data | página de erros cita `<fechaDeModificacion>` | **`dataModificacao`** (XSD BR) |
| 12 | Valores de `operacao` | prosa: "Venta, Alquiler, Traspaso, Alquiler temporal"; 3.1: "Venda, Aluguel, Temporada"; catálogo: `VENTA`… | **catálogo, maiúsculas, espanhol** |
| 13 | Subtipo `38` | exemplo: "Estandar"; sandbox: "Garden" | **catálogo** (e reconfirmar em produção) |
| 14 | `idTipo 34` "Lançamento vertical" | exemplo de lançamento; não existe no catálogo de tipos do sandbox | fora do escopo (lançamentos) |
| 15 | Características dos exemplos (`20006`, `20115`, `CFT202`) | não existem no catálogo do sandbox | **só IDs presentes em `data/caracteristicas.json`** |
| 16 | Sinal da longitude | exemplo oficial: `58.44` (positivo, errado) | longitude **negativa** no Brasil |
| 17 | `publicador` × painel | página 3: campos enviados substituem o painel; 3.1: "costumam ser ignorados" | tratar como **substitui**. Envie só o que deve aparecer. |
| 18 | E-mail de suporte | XML/produção: integracao@imovelweb.com.br; resultado: integracion@ar.quintoandar.com; auth API: integracao@quintoandar.com.br | começar por **integracao@imovelweb.com.br** |
| 19 | Content-Type | doc: "texto/xml", "aplicação/xml" (tradução) | `text/xml` ou `application/xml` |
| 20 | Host da API | e-mail do suporte: `http://api-br.sandbox.open.navent.com`; doc: `https://api-br-sandbox-open.navent.com` | os dois responderam em 2026-12-02; o script usa o da doc (**HTTPS**). O do e-mail é HTTP puro, e o login manda as credenciais na query string: não use. |

## Lacunas (a doc não diz)

- **Frequência de leitura** do XML (no OLX são 12h). Desconhecida.
- **Formato exato do XML de resultado** (nomes de elemento/atributo). A
  página traduzida está corrompida. Ver `erros-e-resultado.md`.
- **Lista de códigos `WARN-xxxx`/erro.** Só `WARN-0207` (sem planta) é
  citado.
- **Limite de anúncios ou tamanho do arquivo.** Não informado.
- **Categoria "Agrupada"** de características (`300xx`, ex.: `30027`
  PISCINA, `30025` PISCINA_COMUN, `30026` PISCINA_PRIVADA): coexiste com
  `20140` (Área Privativa) e `10140` (Áreas Comuns) sem explicação. Default:
  usar Área Privativa/Áreas Comuns.
- **Alias de `CFT4`**: `nombre` PRINCIPALES|SUITE, mas aliases
  `MEDIOS_BANOS`/`SUITE`. A doc da API sugere "MEDIO_BANO" para evitar
  warning. Em português o campo é suítes. Default: enviar **nº de suítes**
  em `CFT4`.
- **`callbackTokenClient`** em `publicador`: existe no XSD, sem
  documentação.
- **Protocolo em `codigoTour360`**: com ou sem `https://`. Os exemplos
  mostram os dois.
- **`codigoImobiliaria`**: vem do Imovelweb no onboarding. Não há como
  descobrir sozinho.
- **Catálogo de produção × sandbox**: não há garantia de igualdade.

## Perguntas para o suporte

1. Com que frequência o XML é lido? Há janela de horário?
2. Os catálogos de produção (tipos, subtipos, características, localidades)
   são iguais aos do sandbox? Os IDs são estáveis?
3. Qual o `codigoImobiliaria` da Mitram e quais planos (`tipoPublicacao`)
   estão contratados?
4. Qual o formato exato do XML de resultado, e há URL fixa para consultá-lo?
5. O mínimo de 5 imagens do XSD vale em produção (rejeita o anúncio) ou é
   só recomendação?
6. Diferença entre as características "Agrupada" (`300xx`) e as de Área
   Privativa/Áreas Comuns.
7. `CFT4` é número de suítes ou de lavabos ("medios baños")?
8. Os dados de contato em `<publicador>` substituem os do painel ou são
   ignorados?
