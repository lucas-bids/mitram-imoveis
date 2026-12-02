<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/dados-suportados/residencial.html, comercial.html, estados-suportados.html | Sincronizado em: 2026-11-30 -->

# Tipos de imóvel e estados suportados

## `tipo` / `tipo2`: listas fechadas

O valor deve ser **idêntico** a um item da lista da `finalidade`
correspondente, "respeitando acentuação e espaçamentos". Isso inclui os
espaços em volta de `/` e a capitalização exata: `Terreno comercial` usa c
minúsculo.

### Residencial (`finalidade` = `RE`)

```
Apartamento
Casa / Sobrado
Casa / Sobrado em Condomínio
Cobertura
Flat
Kitnet / Stúdio
Loft
Sítio / Chácara
Terreno / Lote
Terreno em Condomínio
```

### Comercial (`finalidade` = `CO`)

```
Barracão / Galpão
Casa / Sobrado Comercial
Conj. Comercial / Sala
Consultório
Edifício
Fazenda
Garagem
Loja / Comércio
Terreno comercial
```

Observações:

- `tipo` precisa estar na lista de `finalidade`, e `tipo2` na lista de
  `finalidade2`. Um tipo comercial com `finalidade=RE` é erro.
- `Fazenda` só existe em CO, e `Sítio / Chácara` só em RE.
- As listas de áreas comum e privativa (`data/*.json`) usam nomes de tipo
  ligeiramente diferentes: `Galpão / Depósito`, `Prédio` e `Terreno Padrão`
  não existem nesta lista. Ver `areas-comum-e-privativa.md` e
  `lacunas-e-duvidas.md`.

## `estado`: UFs suportadas

Sigla de 2 letras, maiúscula, sem acento:

```
AC AL AP AM BA CE DF ES GO MA MT MS MG PA PB PR PE PI RJ RN RS RO RR SC SP SE TO
```

A doc exige coerência entre os campos: `cidade` deve pertencer ao `estado`,
e o `cep` deve corresponder à cidade e à UF. O validador **não** checa essa
coerência, porque não há tabela de municípios aqui. Garanta isso na origem
dos dados.
