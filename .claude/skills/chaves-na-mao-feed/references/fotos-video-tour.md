<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/especificacoes/especificacoes-fotos.html, especificacoes-tags.html | Sincronizado em: 2026-11-30 -->

# Fotos, vídeo e tour 360

## Estrutura

```xml
<fotos_imovel>
  <foto>
    <url>https://exemplo.com.br/fotos/imovel-123-01.jpg</url>
    <data_atualizacao>2026-11-30 10:00:00</data_atualizacao>
  </foto>
  <foto>
    <url>https://exemplo.com.br/fotos/imovel-123-02.jpg</url>
    <data_atualizacao/>
  </foto>
</fotos_imovel>
```

- `<url>` e `<data_atualizacao>` são **elementos filhos** de `<foto>`, não
  atributos.
- `<url>` é obrigatório em cada `<foto>`.
- `<data_atualizacao>` é opcional, no formato `AAAA-MM-DD HH:MM:SS`.
- `<fotos_imovel>` é opcional. Imóvel sem fotos pode enviar
  `<fotos_imovel/>`.
- As fotos são exibidas **na ordem do XML**: a primeira é a capa.

## Requisitos das imagens

| Regra | Valor | Como o validador trata |
| --- | --- | --- |
| Formatos | JPEG, JPG, PNG, WEBP | Erro se a extensão da URL for outra. Sem extensão: aviso. |
| Quantidade | Mínimo recomendado 5, máximo 30 | Menos de 5 gera aviso; mais de 30 gera **erro**. |
| Resolução | Mínimo 800x600, recomendado 1920x1080 | Não é checado, pois exigiria baixar as imagens. |
| Tamanho | Até 5 MB por foto | Não é checado. |
| Protocolo | HTTPS preferencial | `http://` gera aviso. |

## URLs não aceitas

A URL deve ser pública e responder **a própria imagem**, não uma página
HTML. A doc rejeita:

- URLs que retornam 404 ou erro;
- URLs protegidas por login ou autenticação;
- links temporários ou de compartilhamento (Drive, Dropbox e similares);
- `localhost` e IPs privados.

O validador checa `localhost` e IPs privados (erro). As demais condições
só podem ser verificadas fazendo requisição HTTP e ficam fora do script.

## `video`

Link do YouTube que abre direto no navegador, como
`https://www.youtube.com/watch?v=XXXXXXXXXXX` ou `https://youtu.be/XXXXXXXXXXX`.
**Código de embed (`<iframe>`) não é aceito.** O validador avisa se receber
URL `/embed/` e dá erro se receber `<iframe>`.

## `tour_360`

Link do tour virtual que abre no navegador, também sem embed. A descrição
desta tag na doc tem um erro de copia-e-cola ("acessar o vídeo"). A intenção
é a mesma regra do `video`.
