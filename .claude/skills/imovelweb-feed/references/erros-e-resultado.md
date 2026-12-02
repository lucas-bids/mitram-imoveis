# Erros comuns e XML de resultado

Fontes: "5. Erros comuns no OpenNavent XML" e "6. Como ler o XML do
resultado?". Sincronizado em 2026-12-02. As duas páginas são tradução
automática ruim do espanhol, e algumas tags citadas ali estão erradas (ver
notas).

## Erros comuns

**Estrutura**
- Raiz diferente de `<OpenNavent>` (ex.: `<Carga>`) → erro de estrutura.
- Falta de `dataModificacao` ou `<Imoveis>` → erro. A página cita
  `<fechaDeModificacion>`, mas é o nome em espanhol. No BR a tag é
  `dataModificacao` (XSD).
- `<Imoveis/>` sem anúncios → arquivo considerado vazio. Pela regra de
  snapshot, isso **tira do ar todos os anúncios**.
- Anúncios fora de `<Imoveis>` ou aninhados errado.

**Formato e conteúdo**
- Caracteres fora do UTF-8 → falha de processamento.
- Campos obrigatórios vazios (código, tipo, operação, preço…) → anúncio
  rejeitado, com erro reportado no XML de resultado.
- Arquivo vazio ou só com a declaração XML → inválido.

**Dados**
- Fora de faixa ou inválidos: preço negativo, data malformada, valor fora
  do catálogo.
- URL de imagem inacessível ou malformada → aviso ou erro no anúncio.

**Operacional**
- XML malformado (tag não fechada) → o lote inteiro falha com erro de
  parsing.

## XML de resultado

Cada execução do lote gera um XML de resultado com **um nó por anúncio
processado**, com o código do anúncio, o resultado e as mensagens. O
exemplo da doc está corrompido pela tradução. A forma original é
aproximadamente:

```xml
<aviso codigo="12345" resultado="ERROR">
  <Message type="ERROR">El campo 'precio' es obligatorio.</Message>
  <Message type="WARNING">La descripción es muy corta.</Message>
</aviso>
<aviso codigo="67890" resultado="OK"/>
```

Os nomes exatos de elemento/atributo **não estão confirmados** (ver
`lacunas-e-conflitos.md`). Interprete pelo conteúdo:

| Resultado / tipo | Significado |
| --- | --- |
| `resultado="OK"` | anúncio processado corretamente |
| `resultado="ERROR"` | anúncio **rejeitado**. Ver as mensagens. |
| `Message type="ERROR"` | motivo da rejeição (ex.: "o campo 'tipo' é obrigatório") |
| `Message type="WARNING"` | publicado, mas há algo a melhorar (ex.: imagem fora do tamanho recomendado) |
| `Message type="INFO"` | informativo, não afeta a publicação |

Códigos `WARN-xxxx` aparecem nas mensagens de qualidade. O único citado na
doc é `WARN-0207` (falta de planta). Não há lista pública de códigos.

## Como obter o XML de resultado

Não há URL pública fixa. Peça ao suporte por e-mail. A página indica
**integracion@ar.quintoandar.com**; as páginas BR de onboarding/produção usam
**integracao@imovelweb.com.br**. Comece por este último.

Modelo (adaptado do texto da doc):

> Olá, equipe de integração,
> Poderiam me enviar a URL do arquivo de resultado XML da última execução do
> lote da imobiliária [NOME/ID_DA_EMPRESA], interface [ID_INTERFACE]?
> Preciso analisar o detalhe dos anúncios processados e os possíveis erros
> de publicação. Obrigado.

- Sem ID de empresa/interface? Peça no mesmo e-mail.
- Para uma execução específica, informe data e hora.
- A URL devolvida segue o padrão
  `https://storage.googleapis.com/xml.open.re.navent.biz/prd/<vertical>/<idInterface>-<nomeInterface>-<idEmpresa>.xml`.
  Depois de recebida, dá para consultá-la a cada execução.

## Checagem local antes de enviar

```bash
curl -s https://<site>/api/feed/imovelweb.xml -o /tmp/feed.xml   # rota futura, nome ilustrativo
npx tsx .claude/skills/imovelweb-feed/scripts/validar-feed.ts /tmp/feed.xml
```
