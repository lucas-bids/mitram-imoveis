# Conexão e hospedagem do XML

Fonte: "1. Primeiros passos XML" e "7. Passar para produção XML"
(open-classifieds.notion.site, Documentação Open BR → XML). Sincronizado em
2026-12-02.

## Modelo de sincronização

- O XML é um **snapshot completo**: o sistema cria anúncios novos, atualiza
  os existentes e **tira do ar (offline) todo anúncio que não estiver no
  arquivo**. Remover um imóvel = deixar de enviá-lo. Não existe tag de baixa.
- Um XML vazio, truncado ou gerado com erro silencioso derruba a carteira
  inteira. Em caso de falha, o endpoint deve responder erro HTTP, nunca um
  `<Imoveis/>` vazio (mesmo padrão do feed OLX, ver `agent_docs/feed.md`).
- **Não há autenticação** no fluxo XML. Basta informar ao Imovelweb onde
  buscar o arquivo.
- A doc **não informa a frequência de leitura** (ver
  `lacunas-e-conflitos.md`).

## Protocolos aceitos

| Protocolo | O que informar ao suporte |
| --- | --- |
| HTTP | A URL de onde baixar o XML |
| FTP | Host, usuário, senha, path, nome do arquivo e se o arquivo deve ser apagado após o download (flag) |

Nos dois casos, informe também se o XML vai **comprimido (ZIP ou GZIP)** e se
tem **senha**.

## Requisitos do download (HTTP)

- Antes de baixar, o sistema faz um request **HEAD** e confere o header
  `Content-Type`. O servidor precisa aceitar HEAD e responder
  `Content-Type: text/xml` ou `application/xml`. A doc em português escreve
  "texto/xml" e "aplicação/xml", mas é tradução literal: os valores reais são
  os MIME types em inglês.
- TLS aceito: 1.0, 1.1, 1.2, 1.3.
- O servidor deve liberar (whitelist) os IPs abaixo, tanto para o XML quanto
  para as imagens:

```
34.23.222.147   34.73.43.58     34.73.87.198    34.73.131.228
34.73.133.84    34.73.202.247   34.138.208.157  35.227.93.231
35.229.112.167  35.231.133.203  35.231.137.0    35.231.202.239
35.237.53.28
```

Na Netlify não há firewall de IP por padrão. A whitelist só importa se houver
WAF, rate limit ou proteção anti-bot na frente do endpoint.

## Requisitos das mídias (imagens/plantas)

- Resolução máxima **6000 × 6000 px**. Tamanho máximo **10 MB**.
- Recomendado que as URLs aceitem **HEAD**, para leitura do **E-Tag**.
- O E-Tag deve ser **único por mídia**. Mídias diferentes com o mesmo E-Tag
  são tratadas como a mesma.
- **Mesma URL = mesma mídia.** Se a imagem mudar mas a URL continuar igual,
  ela **não** é baixada de novo. Para trocar uma imagem já processada,
  **mude a URL**.
- Cache-breakers na URL (ex.: `?v=2`) são **ignorados**. Não servem para
  forçar re-download. A URL do arquivo em si precisa mudar.
- Formatos: jpeg, jpg, png, webp, heic (ver `multimidia.md`).

## Passar para produção

Depois dos testes, envie e-mail para **integracao@imovelweb.com.br** pedindo a
passagem para produção, com:

- país das imobiliárias da integração;
- nome do integrador;
- protocolo (FTP ou HTTP);
- local (URL ou dados FTP) do XML;
- se o XML vai comprimido (ZIP/GZIP) e se tem senha.

A doc recomenda manter os catálogos atualizados, porque "são modificados
continuamente" (ver `catalogos.md`). O suporte pediu, no e-mail que forneceu
o acesso ao sandbox, que o contato seja retomado **para testes** assim que a
integração estiver desenvolvida.
