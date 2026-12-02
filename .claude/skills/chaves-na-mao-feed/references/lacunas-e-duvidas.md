<!-- Fonte: leitura completa de https://chavesnamao.github.io/xml-documentation/ (17 páginas) + listas areas_comuns/areas_privativas | Sincronizado em: 2026-11-30 -->

# Lacunas, contradições e defaults adotados

A doc do XML (v0.0.1, 18/11/2025) é curta e deixa pontos operacionais em
aberto. Para cada ponto abaixo há o **default seguro** a seguir até o
suporte confirmar. Ao obter resposta, atualize este arquivo e remova o item
da lista de perguntas.

## Operação do feed

| Ponto | O que a doc diz | Default seguro |
| --- | --- | --- |
| Como cadastrar a URL do XML no portal | Nada | Enviar a URL ao suporte/atendimento e pedir ativação. Não presumir autoatendimento. |
| Frequência de leitura | Só diz que o arquivo deve estar disponível "a qualquer momento" e recomenda geração dinâmica | Servir o XML dinamicamente, com cache curto (minutos). Nunca depender de horário fixo de leitura. |
| Imóvel que sai do arquivo | Nada | Presumir que **sai do portal**. Para despublicar, remova do XML. Nunca emita um XML vazio ou parcial por erro: em falha, responda 5xx, não um `<imoveis>` vazio. |
| Autenticação na URL | Nada | URL pública sem auth (a doc exige que as fotos sejam públicas; presumir o mesmo para o XML). |
| Tamanho máximo do arquivo e nº de imóveis | Nada (só "mínimo 1 imóvel") | Sem limite conhecido. Se o volume crescer muito, perguntar. |
| Relatório de erros e processamento | Nada: sem e-mail, painel, webhook ou códigos de erro | Usar `scripts/validar-feed.ts` antes de publicar e conferir os anúncios no portal após a primeira carga. |
| Validador oficial | Não existe | Usar este skill. |
| Edição manual × XML, duplicidade, cotas | Nada | Não presumir nada. Perguntar antes de misturar cadastro manual com XML. |

## Ambiguidades de campo

| Ponto | Detalhe | Default seguro |
| --- | --- | --- |
| "Todas as tags presentes" × "NÃO obrigatória" | `estrutura.html`/`imovel.html` pedem todas as tags, mesmo vazias; a tabela marca a maioria como opcional, e `aceita_troca` tem default "se omitida" | Emitir **todas** as 53 tags (vazias quando sem valor). No validador, tag ausente gera aviso. |
| Ordem das tags | A ordem do exemplo difere da ordem da tabela | Usar a ordem do exemplo (`estrutura-e-encoding.md`). |
| Tamanho de `quartos`/`suites`/`garagem`/`banheiro` | Tipos integer(3)/integer(2), mas o texto diz "2-3 caracteres" | Seguir o tipo da tabela. |
| Fotos: mínimo 5 | Texto diz "Mínimo recomendado" | Recomendação (aviso). Máximo 30 tratado como limite (erro). |
| `transacao=L` + `transacao2=V` | A doc só define `valor` = venda quando há duas transações | Sempre `transacao=V`, `transacao2=L`. |
| `valor_iptu` | Não diz se é anual ou mensal | Perguntar. Até lá, enviar o valor **anual**, que é o padrão de mercado no Brasil, e registrar a decisão no código. |
| `area_total`/`area_util` | Sem unidade | m². |
| `data_atualizacao` | Formato sem fuso | Horário de Brasília (America/Sao_Paulo), `AAAA-MM-DD HH:MM:SS`. |
| Latitude/longitude | Exemplos da doc trocados (lat "-49.1829", lng "-25.4026") | Enviar os valores reais; não copiar o exemplo. |
| `tour_360` | Descrição copiada de `video` ("acessar o vídeo") | Mesma regra do vídeo: link que abre no navegador, sem embed. |
| Tipos das listas de itens × enum `tipo` | Listas usam `Galpão / Depósito`, `Prédio`, `Terreno Padrão` | Equivaler `Barracão / Galpão` ↔ `Galpão / Depósito` e `Edifício` ↔ `Prédio`. Incompatibilidade item × tipo gera só aviso. |
| Exemplos de item na doc × lista oficial | A doc usa `Salão de Festas`, `Quadra de Esportes`, `Elevador`, `Armário Embutido`, `Piso Porcelanato`, `Box Blindex`, `Varanda Gourmet`; a lista tem `Salão de festas`, `Quadra de esporte`, `Elevador(es)`, `Armário(s) embutido(s)`, `Piso porcelanato`, `Banheiro com box blindex`, `Varanda gourmet` | **A lista oficial (`data/`) prevalece.** Não copie nomes dos exemplos da doc. |
| Links cruzados | A doc de leads aponta o XML para `tecnologiacnm.github.io/cnm-xml-documentation/` | Usar `chavesnamao.github.io/xml-documentation/` (a doc atual). |

## Decisões adotadas na implementação (Mitram)

Implementado em `src/features/feed/chavesnamao.ts` (rota
`/api/feed/chavesnamao.xml`). Até o suporte responder:

- `valor_iptu`: **anual** (IPTU mensal × 12).
- `destaque`: sempre `0` (destaque pode consumir cota paga).
- Endereço: `display_address` All → endereço completo; Street → rua sem
  `numero`/`complemento`; Neighborhood → `esconder_endereco_imovel=1`, sem
  rua nem coordenadas.
- Característica mapeada nas duas listas → `area_comum` em tipos de
  condomínio, `area_privativa` nos demais.

## Acesso às listas de itens

As páginas `chavesnamao.com.br/imoveis/integracao/areas_*` bloqueiam acesso
automatizado (HTTP 403 e verificação anti-bot). As cópias em `data/` foram
extraídas por um navegador comum em 2026-11-30. Para ressincronizar, abra
as páginas num navegador e reextraia a tabela "Nome / Tipos de Imóveis
Suportados".

## Perguntas para o suporte

Contato do Chaves na Mão:

- E-mail: atendimento@chavesnamao.com.br
- Telefone: (41) 3092-1001
- Horário: a doc dá dois horários (seg–sex 8h30–17h30 e seg–sex 9h–18h,
  horário de Brasília). Ligue entre 9h e 17h30 para cobrir os dois.

Perguntas:

1. Como cadastramos a URL do XML? Precisa de algum código de cliente ou de
   credencial?
2. Com que frequência o XML é lido? Existe um gatilho manual de
   reprocessamento?
3. Um imóvel que deixa de aparecer no XML é removido ou desativado no
   portal? Em quanto tempo?
4. Existe relatório de processamento ou de erros (e-mail, painel)? Como
   descobrimos que um imóvel foi rejeitado?
5. A regra "todas as tags presentes" é obrigatória? Um XML que omite tags
   opcionais é rejeitado?
6. O mínimo de 5 fotos é obrigatório ou só recomendado? O que acontece
   acima de 30?
7. `valor_iptu` é anual ou mensal?
8. `transacao=L` com `transacao2=V` é aceito? Nesse caso, o que vai em
   `valor`?
9. Os tipos `Galpão / Depósito` e `Prédio` das listas de itens equivalem a
   `Barracão / Galpão` e `Edifício` do campo `tipo`?
10. Item de área informado para um tipo que não o suporta é ignorado ou
    rejeita o imóvel?
11. Há limite de imóveis por arquivo ou de tamanho do arquivo?
12. Anúncios vindos do XML podem ser editados manualmente no painel? O que
    acontece com duplicidade entre XML e cadastro manual?
