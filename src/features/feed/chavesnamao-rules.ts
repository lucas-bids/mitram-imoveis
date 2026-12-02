import { CNM_TIPOS, CNM_UFS } from "./chavesnamao-limits";
import { plainText, positiveInt } from "./rules";
import type { FeedProperty } from "./types";

/**
 * Regras que o Chaves na Mão impõe a cada imóvel: os 10 campos obrigatórios
 * da doc e as listas fechadas de `tipo` e UF.
 *
 * Diferente de `rules.ts`, estas regras valem **só no feed**: o painel não
 * bloqueia publicação por elas. Na prática as regras do OLX (que o painel já
 * exige) são mais rígidas, então o único buraco realista é um tipo de imóvel
 * sem `cnm_tipo`. Um imóvel que falha aqui é omitido do XML e logado.
 */

/** UF do imóvel: a da cidade cadastrada vence a coluna solta `state`. */
export function cnmUf(property: FeedProperty): string {
  return (property.neighborhoods?.cities?.state || property.state || "").trim().toUpperCase();
}

/** Motivo (pt-BR) pelo qual o imóvel fica fora do feed, ou null se ele entra. */
export function cnmExclusionReason(property: FeedProperty): string | null {
  if (!property.internal_code) return "Imóvel sem código";

  const tipo = property.property_types?.cnm_tipo;
  const finalidade = property.property_types?.cnm_finalidade;
  if (!tipo || !finalidade) {
    return `Tipo "${property.property_types?.name ?? "?"}" sem correspondência no Chaves na Mão`;
  }
  if (!CNM_TIPOS[finalidade]?.has(tipo)) {
    return `Mapeamento inválido: "${tipo}" não está na lista ${finalidade} do Chaves na Mão`;
  }

  if (positiveInt(property.price) === null) {
    return property.purpose === "sale" ? "Sem preço de venda" : "Sem valor do aluguel";
  }

  if (!CNM_UFS.has(cnmUf(property))) return "UF ausente ou inválida";
  if (!property.neighborhoods?.cities?.name) return "Sem cidade";
  if (!property.neighborhoods?.name) return "Sem bairro";

  if (!plainText(property.description ?? "")) return "Sem descrição";

  return null;
}
