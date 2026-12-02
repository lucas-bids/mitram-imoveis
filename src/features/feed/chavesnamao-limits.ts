/**
 * Listas fechadas e limites do feed XML do Chaves na Mão.
 *
 * Fonte: https://chavesnamao.github.io/xml-documentation/ (v0.0.1), espelhada
 * na skill `chaves-na-mao-feed`. Nada daqui vale para o VrSync (`limits.ts`).
 */

export type CnmFinalidade = "RE" | "CO";

/**
 * `tipo` aceito por `finalidade`. A grafia precisa ser idêntica, inclusive os
 * espaços em volta de "/" e o "c" minúsculo de "Terreno comercial".
 */
export const CNM_TIPOS: Readonly<Record<CnmFinalidade, ReadonlySet<string>>> = {
  RE: new Set([
    "Apartamento",
    "Casa / Sobrado",
    "Casa / Sobrado em Condomínio",
    "Cobertura",
    "Flat",
    "Kitnet / Stúdio",
    "Loft",
    "Sítio / Chácara",
    "Terreno / Lote",
    "Terreno em Condomínio",
  ]),
  CO: new Set([
    "Barracão / Galpão",
    "Casa / Sobrado Comercial",
    "Conj. Comercial / Sala",
    "Consultório",
    "Edifício",
    "Fazenda",
    "Garagem",
    "Loja / Comércio",
    "Terreno comercial",
  ]),
};

/** As 27 UFs que o portal aceita em `<estado>`. */
export const CNM_UFS: ReadonlySet<string> = new Set([
  "AC", "AL", "AP", "AM", "BA", "CE", "DF", "ES", "GO", "MA", "MT", "MS", "MG", "PA",
  "PB", "PR", "PE", "PI", "RJ", "RN", "RS", "RO", "RR", "SC", "SP", "SE", "TO",
]);

/**
 * Tipos em que uma característica que existe nas duas listas (piscina,
 * churrasqueira, espaço gourmet) é do condomínio, e não da unidade. Nos demais
 * tipos (casa isolada, sítio, terreno) ela vai para `<area_privativa>`.
 */
export const CNM_CONDO_TIPOS: ReadonlySet<string> = new Set([
  "Apartamento",
  "Casa / Sobrado em Condomínio",
  "Cobertura",
  "Flat",
  "Kitnet / Stúdio",
  "Loft",
  "Terreno em Condomínio",
  "Conj. Comercial / Sala",
  "Edifício",
]);

export const CNM_LIMITS = {
  /** Acima de 30 o portal recusa; o feed corta nas 30 primeiras. */
  MAX_PHOTOS: 30,
  MAX_DESCRIPTIVO: 3000,
  MAX_ENDERECO: 200,
  MAX_NUMERO: 10,
  MAX_COMPLEMENTO: 50,
} as const;

/** Formatos de foto aceitos, pela extensão da URL. */
export const CNM_IMAGE_EXTENSIONS: ReadonlySet<string> = new Set(["jpg", "jpeg", "png", "webp"]);
