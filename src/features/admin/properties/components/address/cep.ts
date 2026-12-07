/**
 * Consulta de CEP no ViaCEP. Só o CEP sai daqui.
 *
 * `unavailable` (fora do ar, lento) nunca impede o salvamento. `not_found`
 * também não: CEPs novos demoram a entrar na base.
 */
export type CepResult =
  | { status: "found"; ibge: number; city: string; state: string; neighborhood: string; street: string }
  | { status: "not_found" }
  | { status: "unavailable" };

const TIMEOUT_MS = 4000;
/** Depois de uma falha, espera antes de consultar o mesmo CEP de novo. */
const RETRY_AFTER_MS = 30_000;

const cache = new Map<string, Promise<CepResult>>();

export const cepDigits = (value: string | null | undefined) => (value ?? "").replace(/\D/g, "");

async function fetchCep(cep: string): Promise<CepResult> {
  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), TIMEOUT_MS);
  try {
    const response = await fetch(`https://viacep.com.br/ws/${cep}/json/`, {
      signal: controller.signal,
      referrerPolicy: "no-referrer",
      credentials: "omit",
    });
    if (!response.ok) return { status: "unavailable" };
    const data = await response.json();
    if (data.erro) return { status: "not_found" };
    const ibge = Number(data.ibge);
    if (!ibge) return { status: "unavailable" };
    return {
      status: "found",
      ibge,
      city: String(data.localidade ?? ""),
      state: String(data.uf ?? ""),
      neighborhood: String(data.bairro ?? ""),
      street: String(data.logradouro ?? ""),
    };
  } catch {
    return { status: "unavailable" };
  } finally {
    clearTimeout(timeout);
  }
}

/** Resultado em cache por CEP; `null` enquanto o CEP não tem 8 dígitos. */
export async function lookupCep(value: string | null | undefined): Promise<CepResult | null> {
  const cep = cepDigits(value);
  if (cep.length !== 8) return null;

  let pending = cache.get(cep);
  if (!pending) {
    pending = fetchCep(cep);
    cache.set(cep, pending);
    void pending.then((result) => {
      if (result.status === "unavailable") setTimeout(() => cache.delete(cep), RETRY_AFTER_MS);
    });
  }
  return pending;
}
