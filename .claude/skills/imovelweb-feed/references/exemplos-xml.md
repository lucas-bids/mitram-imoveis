# Exemplos de XML

Feed completo com três imóveis, montado só com IDs presentes em `data/`
(catálogo sandbox de 2026-12-02). Passa em `scripts/validar-feed.ts` com 0
erros. O único aviso é a característica sugerida `CFT4` ausente na sala
comercial. URLs, endereços e `codigoImobiliaria` são fictícios.

Cobre:

1. **Venda**: apartamento padrão (`idTipo 2` / `idSubTipo 1`), bairro por
   `idLocalidade` nível D, condomínio e IPTU como características, vídeo
   do YouTube.
2. **Aluguel**: sobrado (`1` / `33`), planta (antes de `imagens`), tour 360
   Matterport, `mostrarMapa` EXACTO, plano `ALQUILER_SIMPLE`, publicador só
   com o código (usa os contatos do painel).
3. **Venda + aluguel**: sala comercial (`1005` / `16`), dois `<preco>`,
   localidade como texto (`<localidade>`), `mostrarMapa` NO.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<OpenNavent>
  <dataModificacao><![CDATA[1764684000000]]></dataModificacao>
  <Imoveis>
    <!-- 1. Venda: apartamento padrão -->
    <Imovel>
      <codigoAnuncio><![CDATA[MIT-0002]]></codigoAnuncio>
      <codigoReferencia><![CDATA[MIT-0002]]></codigoReferencia>
      <titulo><![CDATA[Apartamento 3 quartos à venda no Bigorrilho]]></titulo>
      <descricao><![CDATA[Apartamento de 3 quartos sendo 1 suíte, sala para dois ambientes com sacada,
cozinha com área de serviço e 1 vaga de garagem. Prédio com portaria 24 horas e elevador.]]></descricao>
      <tipoPropriedade>
        <idTipo><![CDATA[2]]></idTipo>
        <tipo><![CDATA[Apartamento]]></tipo>
        <idSubTipo><![CDATA[1]]></idSubTipo>
        <subTipo><![CDATA[Padrão]]></subTipo>
      </tipoPropriedade>
      <caracteristicas>
        <caracteristica><id><![CDATA[CFT2]]></id><valor><![CDATA[3]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT3]]></id><valor><![CDATA[2]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT4]]></id><valor><![CDATA[1]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT7]]></id><valor><![CDATA[1]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT100]]></id><valor><![CDATA[110]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT101]]></id><valor><![CDATA[90]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CON1]]></id><idValor><![CDATA[M2]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[CFT6]]></id><valor><![CDATA[850]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT400]]></id><valor><![CDATA[1900]]></valor></caracteristica>
        <caracteristica><id><![CDATA[20017]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[10158]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[10071]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
      </caracteristicas>
      <precos>
        <preco>
          <quantidade><![CDATA[599000]]></quantidade>
          <moeda><![CDATA[BRL]]></moeda>
          <operacao><![CDATA[VENTA]]></operacao>
        </preco>
      </precos>
      <multimidia>
        <imagens>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0002/01.jpg]]></urlImagem><titulo><![CDATA[Sala]]></titulo></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0002/02.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0002/03.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0002/04.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0002/05.webp]]></urlImagem></imagem>
        </imagens>
        <videos>
          <video>
            <codigoVideo><![CDATA[dQw4w9WgXcQ]]></codigoVideo>
            <titulo><![CDATA[Tour pelo apartamento]]></titulo>
          </video>
        </videos>
      </multimidia>
      <localizacao>
        <endereco><![CDATA[Rua Exemplo, 100]]></endereco>
        <idLocalidade><![CDATA[V1-D-508629]]></idLocalidade>
        <codigoPostal><![CDATA[80730-000]]></codigoPostal>
        <mostrarMapa><![CDATA[APROXIMADO]]></mostrarMapa>
        <latitude><![CDATA[-25.4380]]></latitude>
        <longitude><![CDATA[-49.2950]]></longitude>
      </localizacao>
      <publicacao>
        <tipoPublicacao><![CDATA[SIMPLE]]></tipoPublicacao>
      </publicacao>
      <publicador>
        <codigoImobiliaria><![CDATA[CODIGO_FORNECIDO_PELO_IMOVELWEB]]></codigoImobiliaria>
        <emailContato><![CDATA[contato@exemplo.com.br]]></emailContato>
        <nomeContato><![CDATA[Imobiliária Exemplo]]></nomeContato>
        <telefoneContato><![CDATA[41 3333-0000]]></telefoneContato>
      </publicador>
    </Imovel>
    <!-- 2. Aluguel: sobrado -->
    <Imovel>
      <codigoAnuncio><![CDATA[MIT-0003]]></codigoAnuncio>
      <codigoReferencia><![CDATA[MIT-0003]]></codigoReferencia>
      <titulo><![CDATA[Sobrado 3 quartos para alugar no Hauer]]></titulo>
      <descricao><![CDATA[Sobrado com 3 quartos, quintal, churrasqueira e 2 vagas. Aceita animais de estimação.]]></descricao>
      <tipoPropriedade>
        <idTipo><![CDATA[1]]></idTipo>
        <tipo><![CDATA[Casa]]></tipo>
        <idSubTipo><![CDATA[33]]></idSubTipo>
        <subTipo><![CDATA[Sobrado]]></subTipo>
      </tipoPropriedade>
      <caracteristicas>
        <caracteristica><id><![CDATA[CFT2]]></id><valor><![CDATA[3]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT3]]></id><valor><![CDATA[2]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT4]]></id><valor><![CDATA[0]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT7]]></id><valor><![CDATA[2]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT100]]></id><valor><![CDATA[180]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CON1]]></id><idValor><![CDATA[M2]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[20166]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[20048]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
        <caracteristica><id><![CDATA[20135]]></id><idValor><![CDATA[1]]></idValor></caracteristica>
      </caracteristicas>
      <precos>
        <preco>
          <quantidade><![CDATA[3200]]></quantidade>
          <moeda><![CDATA[BRL]]></moeda>
          <operacao><![CDATA[ALQUILER]]></operacao>
        </preco>
      </precos>
      <multimidia>
        <plantas>
          <planta>
            <urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/planta.png]]></urlImagem>
            <titulo><![CDATA[Planta térreo]]></titulo>
          </planta>
        </plantas>
        <imagens>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/01.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/02.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/03.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/04.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/05.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0003/06.jpg]]></urlImagem></imagem>
        </imagens>
        <tours360>
          <tour360>
            <codigoTour360><![CDATA[https://my.matterport.com/show/?m=EXEMPLO123]]></codigoTour360>
            <titulo><![CDATA[Tour 360]]></titulo>
          </tour360>
        </tours360>
      </multimidia>
      <localizacao>
        <endereco><![CDATA[Rua Exemplo, 200]]></endereco>
        <idLocalidade><![CDATA[V1-D-508654]]></idLocalidade>
        <mostrarMapa><![CDATA[EXACTO]]></mostrarMapa>
        <latitude><![CDATA[-25.4800]]></latitude>
        <longitude><![CDATA[-49.2580]]></longitude>
      </localizacao>
      <publicacao>
        <tipoPublicacao><![CDATA[ALQUILER_SIMPLE]]></tipoPublicacao>
      </publicacao>
      <publicador>
        <codigoImobiliaria><![CDATA[CODIGO_FORNECIDO_PELO_IMOVELWEB]]></codigoImobiliaria>
      </publicador>
    </Imovel>
    <!-- 3. Venda + aluguel: sala comercial, localidade como texto -->
    <Imovel>
      <codigoAnuncio><![CDATA[MIT-0004]]></codigoAnuncio>
      <codigoReferencia><![CDATA[MIT-0004]]></codigoReferencia>
      <titulo><![CDATA[Sala comercial para venda ou locação no Batel]]></titulo>
      <descricao><![CDATA[Conjunto comercial de 45 m² com 1 banheiro e 1 vaga, em edifício com portaria e elevadores.]]></descricao>
      <tipoPropriedade>
        <idTipo><![CDATA[1005]]></idTipo>
        <tipo><![CDATA[Comercial]]></tipo>
        <idSubTipo><![CDATA[16]]></idSubTipo>
        <subTipo><![CDATA[Conjunto Comercial/sala]]></subTipo>
      </tipoPropriedade>
      <caracteristicas>
        <caracteristica><id><![CDATA[CFT3]]></id><valor><![CDATA[1]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT7]]></id><valor><![CDATA[1]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CFT100]]></id><valor><![CDATA[45]]></valor></caracteristica>
        <caracteristica><id><![CDATA[CON1]]></id><idValor><![CDATA[M2]]></idValor></caracteristica>
      </caracteristicas>
      <precos>
        <preco>
          <quantidade><![CDATA[420000]]></quantidade>
          <moeda><![CDATA[BRL]]></moeda>
          <operacao><![CDATA[VENTA]]></operacao>
        </preco>
        <preco>
          <quantidade><![CDATA[2500]]></quantidade>
          <moeda><![CDATA[BRL]]></moeda>
          <operacao><![CDATA[ALQUILER]]></operacao>
        </preco>
      </precos>
      <multimidia>
        <imagens>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0004/01.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0004/02.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0004/03.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0004/04.jpg]]></urlImagem></imagem>
          <imagem><urlImagem><![CDATA[https://exemplo.com.br/fotos/mit-0004/05.jpg]]></urlImagem></imagem>
        </imagens>
      </multimidia>
      <localizacao>
        <endereco><![CDATA[Avenida Exemplo, 300, sala 501]]></endereco>
        <localidade><![CDATA[Batel,Curitiba,Paraná,Brasil]]></localidade>
        <mostrarMapa><![CDATA[NO]]></mostrarMapa>
        <latitude><![CDATA[-25.4410]]></latitude>
        <longitude><![CDATA[-49.2860]]></longitude>
      </localizacao>
      <publicacao>
        <tipoPublicacao><![CDATA[SIMPLE]]></tipoPublicacao>
      </publicacao>
      <publicador>
        <codigoImobiliaria><![CDATA[CODIGO_FORNECIDO_PELO_IMOVELWEB]]></codigoImobiliaria>
      </publicador>
    </Imovel>
  </Imoveis>
</OpenNavent>
```

## O que os exemplos oficiais erram

Os arquivos oficiais (`storage.googleapis.com/xml.open.re.navent.biz/ejemplos/br/*.xml`)
**não passam no XSD oficial**. Não copie deles:

- `dataModificacao` em segundos (`1481656991`) em vez de ms.
- `<preco>` com `operacao` primeiro (o XSD exige `quantidade`, `moeda`,
  `operacao`).
- `moeda` `USD`/`ARS` (o catálogo BR só tem `BRL`).
- Apenas 2 imagens (mínimo 5) e `descricao` de 20 caracteres (mínimo 50).
- `<plantas>` duas vezes e fora de ordem dentro de `<multimidia>`. `<planta>`
  com `titulo` antes de `urlImagem`.
- `tipoPropriedade` só com `idTipo` (falta `tipo`), ou com duas tags `<tipo>`
  (a segunda deveria ser `<subTipo>`).
- IDs de características inexistentes no catálogo atual (`20006`, `20115`,
  `CFT202`) e `codigoVideo` com 12 caracteres.
- Longitude positiva (`58.44`) num exemplo de localização.
