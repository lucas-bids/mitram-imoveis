"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { APIProvider, useMapsLibrary } from "@vis.gl/react-google-maps";
import { CheckCircle2, Loader2, MapPin } from "lucide-react";
import { UseFormReturn, useWatch } from "react-hook-form";
import { AlertMessage } from "@/components/ui/AlertMessage";
import { buttonShapeClasses } from "@/components/ui/buttonStyles";
import { FormField, SELECT_ARROW_STYLE, SELECT_EXTRA, fieldClasses } from "@/components/ui/FormField";
import { PropertyFormValues } from "@/features/admin/properties/schema";
import { FormSection } from "@/features/admin/properties/components/form/FormSection";
import { BRAZILIAN_STATES } from "./states";
import { SearchSelect } from "./SearchSelect";
import { cepDigits, lookupCep } from "./cep";
import { loadCities, loadNeighborhoods } from "./locations";
import { normalizeText } from "@/features/admin/properties/components/normalize";
import { geocodePropertyAddress } from "./geocode";
import { CityOption, NeighborhoodOption } from "./types";
import { AddressMapPreview } from "./AddressMapPreview";

interface Props {
  form: UseFormReturn<PropertyFormValues>;
  /** UFs com cidades no catálogo. */
  states: string[];
  initialCity: CityOption | null;
  initialNeighborhood: NeighborhoodOption | null;
  onLocationChange: (city: CityOption | null, neighborhood: NeighborhoodOption | null) => void;
}

const MAPS_API_KEY = process.env.NEXT_PUBLIC_GOOGLE_MAPS_API_KEY;

export function AddressSection(props: Props) {
  return (
    <APIProvider apiKey={MAPS_API_KEY ?? ""} language="pt-BR" region="BR">
      <AddressFields {...props} />
    </APIProvider>
  );
}

/** Lista remota que depende de uma chave (UF ou cidade); vazia sem chave. */
function useRemoteOptions<T>(key: string | null | undefined, load: (key: string) => Promise<T[]>) {
  const [result, setResult] = useState<{ key: string; options: T[]; failed: boolean } | null>(null);
  useEffect(() => {
    if (!key) return;
    let cancelled = false;
    load(key).then(
      (options) => { if (!cancelled) setResult({ key, options, failed: false }); },
      () => { if (!cancelled) setResult({ key, options: [], failed: true }); },
    );
    return () => { cancelled = true; };
  }, [key, load]);

  const current = key && result?.key === key ? result : null;
  return {
    options: useMemo(() => current?.options ?? [], [current]),
    loading: !!key && !current,
    failed: current?.failed ?? false,
  };
}

function AddressFields({ form, states, initialCity, initialNeighborhood, onLocationChange }: Props) {
  const { control, register, setValue, getValues, trigger, formState: { errors } } = form;
  const values = useWatch({ control, name: ["state", "city_id", "neighborhood_id", "street", "number", "complement", "postal_code", "latitude", "longitude"] });
  const [state, cityId, neighborhoodId, street, number, , postalCode, latitude, longitude] = values;
  const [city, setCity] = useState(initialCity);
  const [neighborhood, setNeighborhood] = useState(initialNeighborhood);
  const [cepNotice, setCepNotice] = useState<string | null>(null);
  const latestCep = useRef("");
  const cityList = useRemoteOptions(state, loadCities);
  const neighborhoodList = useRemoteOptions(cityId, loadNeighborhoods);
  const [confirming, setConfirming] = useState(false);
  const [geocodeError, setGeocodeError] = useState<string | null>(null);
  const [formattedAddress, setFormattedAddress] = useState<string | null>(null);
  const [confirmedFingerprint, setConfirmedFingerprint] = useState(() => latitude && longitude ? JSON.stringify(values.slice(0, 7)) : "");
  const geocodingLibrary = useMapsLibrary("geocoding");
  const geocoder = useMemo(() => geocodingLibrary ? new geocodingLibrary.Geocoder() : null, [geocodingLibrary]);

  // Estado antigo, fora do catálogo, continua aparecendo no imóvel que o usa.
  const stateOptions = BRAZILIAN_STATES.filter(([uf]) => states.includes(uf) || uf === initialCity?.state || uf === state);
  const fingerprint = JSON.stringify(values.slice(0, 7));
  const confirmed = Boolean(latitude && longitude && confirmedFingerprint === fingerprint);

  const invalidateLocation = () => {
    setValue("latitude", null, { shouldValidate: true });
    setValue("longitude", null, { shouldValidate: true });
    setConfirmedFingerprint("");
    setFormattedAddress(null);
    setGeocodeError(null);
  };

  // O schema valida de forma síncrona em relação ao setValue, então o pai
  // precisa conhecer a opção antes de o valor mudar.
  const changeNeighborhood = (next: NeighborhoodOption | null, nextCity = city) => {
    setNeighborhood(next);
    onLocationChange(nextCity, next);
    setValue("neighborhood_id", next?.id ?? "", { shouldValidate: true, shouldDirty: true });
  };

  const changeCity = (next: CityOption | null, nextNeighborhood: NeighborhoodOption | null = null) => {
    setCity(next);
    onLocationChange(next, nextNeighborhood);
    setValue("city_id", next?.id ?? "", { shouldValidate: true, shouldDirty: true });
    changeNeighborhood(nextNeighborhood, next);
    invalidateLocation();
  };

  useEffect(() => {
    onLocationChange(initialCity, initialNeighborhood);
  }, [onLocationChange, initialCity, initialNeighborhood]);

  /** Preenche o endereço a partir do CEP digitado. Nunca roda ao abrir um imóvel. */
  const fillFromCep = async (value: string) => {
    const cep = cepDigits(value);
    latestCep.current = cep;
    setCepNotice(null);

    const result = await lookupCep(cep);
    // Outro CEP foi digitado enquanto este carregava.
    if (!result || latestCep.current !== cep) return;
    if (result.status !== "found") {
      setCepNotice(
        result.status === "not_found"
          ? "CEP não encontrado. Confira o número e preencha o endereço manualmente."
          : "Não foi possível consultar o CEP. Preencha o endereço manualmente.",
      );
      return;
    }

    try {
      const match = (await loadCities(result.state)).find((item) => item.ibge_code === result.ibge);
      const options = match ? await loadNeighborhoods(match.id) : [];
      if (latestCep.current !== cep) return;
      if (!match) {
        setCepNotice(`${result.city}/${result.state} ainda não está no catálogo dos portais.`);
        return;
      }

      const name = normalizeText(result.neighborhood);
      const found = name ? options.find((item) => normalizeText(item.name) === name) ?? null : null;
      setValue("state", result.state, { shouldValidate: true, shouldDirty: true });
      // Mesma cidade e bairro desconhecido: mantém o bairro já escolhido.
      const keep = getValues("city_id") === match.id && neighborhood?.in_catalog ? neighborhood : null;
      changeCity(match, found ?? keep);
      if (result.street) setValue("street", result.street, { shouldValidate: true, shouldDirty: true });
      if (name && !found) {
        setCepNotice(`O bairro “${result.neighborhood}” não está na lista dos portais. Escolha o oficial mais próximo.`);
      }
    } catch {
      setCepNotice("Não foi possível carregar as cidades e os bairros. Tente novamente.");
    }
  };

  const confirmAddress = async () => {
    const valid = await trigger(["state", "city_id", "neighborhood_id", "street", "number", "postal_code"]);
    if (!valid || !city || !neighborhood || !geocoder) return;
    setConfirming(true);
    setGeocodeError(null);
    try {
      const result = await geocodePropertyAddress(geocoder, {
        state: getValues("state"), city: city.name, neighborhood: neighborhood.name,
        street: getValues("street"), number: getValues("number"), postalCode: getValues("postal_code"),
      });
      setValue("latitude", result.latitude, { shouldValidate: true, shouldDirty: true });
      setValue("longitude", result.longitude, { shouldValidate: true, shouldDirty: true });
      setFormattedAddress(result.formattedAddress);
      setConfirmedFingerprint(fingerprint);
    } catch (error) {
      setGeocodeError(error instanceof Error ? error.message : "Não foi possível confirmar o endereço.");
    } finally {
      setConfirming(false);
    }
  };

  return (
    <FormSection id="endereco" title="Endereço" description="Confirme o endereço no mapa para definir a localização exata do imóvel.">
      <input type="hidden" {...register("city_id")} />
      <input type="hidden" {...register("neighborhood_id")} />
      <input type="hidden" {...register("latitude")} />
      <input type="hidden" {...register("longitude")} />
      <div className="grid grid-cols-1 gap-x-8 gap-y-6 md:grid-cols-3">
        <FormField label="CEP" error={errors.postal_code?.message} hint="Preenche o endereço automaticamente.">
          <input
            inputMode="numeric" placeholder=" " autoComplete="off"
            {...register("postal_code", { onChange: (event) => { invalidateLocation(); void fillFromCep(event.target.value); } })}
            className={fieldClasses(!!errors.postal_code)}
          />
        </FormField>
        <p role="status" className="self-center text-sm text-gray-600 md:col-span-2">{cepNotice}</p>
        <FormField label="Estado" error={errors.state?.message} alwaysFloat>
          <select
            {...register("state", { onChange: () => {
              latestCep.current = "";
              changeCity(null);
            } })}
            className={fieldClasses(!!errors.state, SELECT_EXTRA)} style={SELECT_ARROW_STYLE}
          >
            <option value="">Selecione...</option>
            {stateOptions.map(([uf, name]) => <option key={uf} value={uf}>{name} ({uf})</option>)}
          </select>
        </FormField>
        <FormField label="Cidade" error={errors.city_id?.message} className="md:col-span-2" alwaysFloat>
          <SearchSelect
            id="city-search" label="Cidade" value={cityId} selected={city ?? undefined} options={cityList.options}
            loading={cityList.loading} disabled={!state} hasError={!!errors.city_id}
            placeholder={state ? "Busque a cidade" : "Selecione o estado primeiro"}
            onChange={(option) => changeCity(option)}
          />
        </FormField>
        <FormField label="Bairro" error={errors.neighborhood_id?.message} className="md:col-span-3" alwaysFloat>
          <SearchSelect
            id="neighborhood-search" label="Bairro" value={neighborhoodId} selected={neighborhood ?? undefined} options={neighborhoodList.options}
            loading={neighborhoodList.loading} disabled={!cityId} hasError={!!errors.neighborhood_id}
            placeholder={cityId ? "Busque o bairro" : "Selecione a cidade primeiro"}
            onChange={(option) => { changeNeighborhood(option); invalidateLocation(); }}
          />
        </FormField>
        {(cityList.failed || neighborhoodList.failed) && (
          <p role="alert" className="text-sm text-mitram-error md:col-span-3">
            Não foi possível carregar as opções de endereço. Recarregue a página.
          </p>
        )}
        <FormField label="Rua" error={errors.street?.message} className="md:col-span-2">
          <input placeholder=" " {...register("street", { onChange: invalidateLocation })} className={fieldClasses(!!errors.street)} />
        </FormField>
        <FormField label="Número" error={errors.number?.message}>
          <input placeholder=" " {...register("number", { onChange: invalidateLocation })} className={fieldClasses(!!errors.number)} />
        </FormField>
        <FormField label="Complemento" error={errors.complement?.message} className="md:col-span-3">
          <input placeholder=" " {...register("complement", { onChange: invalidateLocation })} className={fieldClasses(!!errors.complement)} />
        </FormField>
        {/* Só afeta o anúncio nos portais (OLX/ZAP/VivaReal). O site continua
            exibindo o endereço como sempre. */}
        <FormField
          label="Endereço exibido nos portais"
          error={errors.display_address?.message}
          className="md:col-span-3"
          alwaysFloat
        >
          <select
            {...register("display_address")}
            className={fieldClasses(!!errors.display_address, SELECT_EXTRA)}
            style={SELECT_ARROW_STYLE}
          >
            <option value="Street">Rua, sem o número</option>
            <option value="All">Endereço completo, com número</option>
            <option value="Neighborhood">Apenas o bairro</option>
          </select>
        </FormField>
      </div>

      <div className="mt-6 space-y-4">
        {MAPS_API_KEY ? (
          <button type="button" disabled={confirming || !geocoder} onClick={() => void confirmAddress()} className={buttonShapeClasses("md", "bg-mitram-dark text-white hover:bg-black disabled:opacity-60")}>
            {confirming || !geocoder ? <Loader2 size={18} className="animate-spin" /> : <MapPin size={18} />}
            {!geocoder ? "Carregando mapa..." : confirming ? "Localizando..." : confirmed ? "Confirmar endereço novamente" : "Confirmar endereço"}
          </button>
        ) : (
          <AlertMessage tone="error">Google Maps não está configurado.</AlertMessage>
        )}
        {geocodeError && <p className="text-sm text-mitram-error">{geocodeError}</p>}
        {confirmed && latitude && longitude && (
          <div className="space-y-3">
            <p className="flex items-center gap-2 text-sm text-green-700"><CheckCircle2 size={17} /> Endereço confirmado{formattedAddress ? `: ${formattedAddress}` : "."}</p>
            <p className="text-xs text-gray-500">Arraste o marcador se precisar ajustar a posição exata.</p>
            <AddressMapPreview latitude={Number(latitude)} longitude={Number(longitude)} onPositionChange={(lat, lng) => {
              setValue("latitude", lat, { shouldValidate: true, shouldDirty: true });
              setValue("longitude", lng, { shouldValidate: true, shouldDirty: true });
            }} />
          </div>
        )}
        {(errors.latitude || errors.longitude) && <p className="text-sm text-red-600">Confirme o endereço no mapa antes de salvar.</p>}
      </div>
    </FormSection>
  );
}
