/** Comparação sem acento e sem caixa: "sao jose" encontra "São José". */
export const normalizeText = (value: string) =>
  value.normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase().trim();
