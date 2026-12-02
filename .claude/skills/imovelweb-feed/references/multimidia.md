# Multimídia (`<multimidia>`)

Fontes: "3. Estrutura para anúncios XML", "1. Primeiros passos XML", XSD
`OpenNaventAvisoBR.xsd`, `data/provedores-tour360.json`. Sincronizado em
2026-12-02.

## Ordem dos blocos (xs:sequence)

```xml
<multimidia>
  <plantas>…</plantas>     <!-- opcional -->
  <imagens>…</imagens>     <!-- obrigatório -->
  <videos>…</videos>       <!-- opcional -->
  <tours360>…</tours360>   <!-- opcional -->
</multimidia>
```

Cada bloco aparece no máximo uma vez, nessa ordem. Um container presente
precisa ter ao menos um item.

## Imagens

```xml
<imagens>
  <imagem>
    <urlImagem><![CDATA[https://…/01.jpg]]></urlImagem>
    <titulo><![CDATA[Sala]]></titulo>
  </imagem>
</imagens>
```

- **Mínimo 5, máximo 50** imagens (XSD). A prosa só cita "até 50". O mínimo
  de 5 vem do XSD, e menos que isso reprova o anúncio.
- `urlImagem` obrigatória: URL pública http(s).
- Formatos: **jpeg, jpg, png, webp, heic**.
- `titulo` opcional, 1–80 caracteres. Dentro de `<imagem>` a ordem é livre.
- A ordem das `<imagem>` define a ordem de exibição. A primeira é a capa
  (comportamento usual de portal, não explicitado na doc).
- Limites do arquivo: ≤ 6000 × 6000 px, ≤ 10 MB.
- Mesma URL = mesma imagem, e cache-breakers são ignorados. Para substituir
  uma imagem já processada, **mude a URL** (ver
  `conexao-e-hospedagem.md`). Com Supabase Storage, isso significa novo path
  de arquivo, não `?v=`.

## Plantas

```xml
<plantas>
  <planta>
    <urlImagem><![CDATA[https://…/planta.png]]></urlImagem>
    <titulo><![CDATA[Planta térreo]]></titulo>
  </planta>
</plantas>
```

Ordem fixa `urlImagem`, `titulo`. **`titulo` é obrigatório** (1–80). A doc
da API sugere incluir ao menos uma planta para evitar o warning `WARN-0207`.

## Vídeos

```xml
<videos>
  <video>
    <codigoVideo><![CDATA[dQw4w9WgXcQ]]></codigoVideo>
    <titulo><![CDATA[Tour pelo apartamento]]></titulo>
  </video>
</videos>
```

- **Só YouTube.** `codigoVideo` é o **ID do vídeo** (11 caracteres), não a
  URL. O repo já tem helper para extrair o ID: `src/lib/youtube.ts`.
- Ordem fixa `codigoVideo`, `titulo`. **`titulo` é obrigatório** (1–80).

## Tours 360

```xml
<tours360>
  <tour360>
    <codigoTour360><![CDATA[https://my.matterport.com/show/?m=XXXX]]></codigoTour360>
    <titulo><![CDATA[Tour 360]]></titulo>
  </tour360>
</tours360>
```

- `codigoTour360` é a URL do tour num **provedor do catálogo**
  (`data/provedores-tour360.json`: Matterport, Kuula, Cupix, Floorfy,
  3dVista etc.; cada um com o prefixo de URL esperado).
- Ordem fixa `codigoTour360`, `titulo`. **`titulo` é obrigatório**.
- A doc não diz se o protocolo (`https://`) entra no valor. Os exemplos
  oficiais trazem um com e outro sem. O validador aceita os dois.
