/** Helpers de XML compartilhados pelos geradores de feed (VrSync e OpenNavent). */

export function escapeXml(value: string): string {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}

/**
 * Envolve em CDATA. `]]>` dentro do conteúdo encerraria a seção no meio — a
 * saída padrão é quebrar em duas seções, que é o jeito correto de escapar isso.
 */
export function cdata(value: string): string {
  return `<![CDATA[${value.replace(/]]>/g, "]]]]><![CDATA[>")}]]>`;
}

/** Elemento simples; valor nulo ou vazio não gera nada. O valor já vem escapado. */
export function tag(name: string, value: string | number | null, attrs = ""): string {
  if (value === null || value === "") return "";
  return `<${name}${attrs}>${value}</${name}>`;
}
