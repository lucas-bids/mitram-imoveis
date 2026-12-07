"use client";

import { useMemo, useState } from "react";
import { X } from "lucide-react";
import { plainFieldClasses } from "@/components/ui/FormField";
import { normalizeText } from "@/features/admin/properties/components/normalize";
import {
  FeatureOption,
  FeatureScope,
  addPropertyFeature,
  featureIssue,
  removePropertyFeature,
} from "@/features/admin/properties/components/features/mutations";

interface FeatureSelectorProps {
  scope: FeatureScope;
  label: string;
  placeholder: string;
  propertyId?: string;
  /** Slug do tipo de imóvel escolhido; sem ele não há o que oferecer. */
  typeSlug?: string;
  allFeatures: FeatureOption[];
  selected: FeatureOption[];
  /** Forma funcional: as duas listas dividem o mesmo estado. */
  onSelectedChange: (update: (current: FeatureOption[]) => FeatureOption[]) => void;
}

const MIN_QUERY_LENGTH = 2;

const byId = (id: string) => (feature: FeatureOption) => feature.id === id;

export function FeatureSelector({ scope, label, placeholder, propertyId, typeSlug, allFeatures, selected, onSelectedChange }: FeatureSelectorProps) {
  const [query, setQuery] = useState("");
  const [open, setOpen] = useState(false);
  const [highlightedIndex, setHighlightedIndex] = useState(-1);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const fieldId = `feature-search-${scope}`;
  const normalizedQuery = normalizeText(query);
  const showResults = normalizedQuery.length >= MIN_QUERY_LENGTH;
  const dropdownVisible = open && normalizedQuery.length > 0;

  const matches = useMemo(() => {
    if (!showResults || !typeSlug) return [];
    return allFeatures.filter(
      (option) =>
        option.scope === scope &&
        !featureIssue(option, typeSlug) &&
        normalizeText(option.name).includes(normalizedQuery) &&
        !selected.some(byId(option.id)),
    );
  }, [allFeatures, normalizedQuery, showResults, scope, typeSlug, selected]);

  // Características antigas, sem escopo, aparecem só na primeira lista.
  const pills = selected.filter((feature) => (feature.scope ?? "unit") === scope);
  const invalid = pills.filter((feature) => featureIssue(feature, typeSlug));

  const closeDropdown = () => {
    setOpen(false);
    setHighlightedIndex(-1);
  };

  const add = (feature: FeatureOption) =>
    onSelectedChange((current) => (current.some(byId(feature.id)) ? current : [...current, feature]));
  const remove = (feature: FeatureOption) =>
    onSelectedChange((current) => current.filter((item) => item.id !== feature.id));

  const handleSelect = async (feature: FeatureOption) => {
    if (busy) return;
    setQuery("");
    closeDropdown();
    setError(null);
    add(feature);
    if (!propertyId) return;

    setBusy(true);
    try {
      await addPropertyFeature(propertyId, feature.id);
    } catch {
      remove(feature);
      setError(`Não foi possível adicionar "${feature.name}". Tente novamente.`);
    } finally {
      setBusy(false);
    }
  };

  const handleRemove = async (feature: FeatureOption) => {
    if (busy) return;
    setError(null);
    remove(feature);
    if (!propertyId) return;

    setBusy(true);
    try {
      await removePropertyFeature(propertyId, feature.id);
    } catch {
      add(feature);
      setError(`Não foi possível remover "${feature.name}". Tente novamente.`);
    } finally {
      setBusy(false);
    }
  };

  const handleKeyDown = (event: React.KeyboardEvent<HTMLInputElement>) => {
    if (event.key === "Escape") closeDropdown();
    else if (event.key === "Enter") {
      // Nunca envia o formulário a partir da busca.
      event.preventDefault();
      const option = matches[highlightedIndex] ?? (matches.length === 1 ? matches[0] : undefined);
      if (dropdownVisible && option) void handleSelect(option);
    } else if (event.key === "ArrowDown" && dropdownVisible) {
      event.preventDefault();
      setHighlightedIndex((i) => Math.min(i + 1, matches.length - 1));
    } else if (event.key === "ArrowUp" && dropdownVisible) {
      event.preventDefault();
      setHighlightedIndex((i) => Math.max(i - 1, 0));
    }
  };

  const active = dropdownVisible ? matches[highlightedIndex] : undefined;

  return (
    <div>
      <label htmlFor={fieldId} className="mb-2 block text-sm font-medium text-gray-700">
        {label}
      </label>
      <div className="relative">
        <input
          id={fieldId}
          type="text"
          role="combobox"
          aria-expanded={dropdownVisible}
          aria-controls={`${fieldId}-listbox`}
          aria-autocomplete="list"
          aria-activedescendant={active ? `${fieldId}-${active.id}` : undefined}
          placeholder={typeSlug ? placeholder : "Selecione o tipo de imóvel primeiro"}
          autoComplete="off"
          value={query}
          disabled={!typeSlug}
          onChange={(event) => {
            setQuery(event.target.value);
            setHighlightedIndex(-1);
            setOpen(true);
          }}
          onFocus={() => setOpen(true)}
          onBlur={closeDropdown}
          onKeyDown={handleKeyDown}
          className={plainFieldClasses(invalid.length > 0, "disabled:cursor-not-allowed disabled:bg-gray-50")}
        />

        {dropdownVisible && (
          <ul
            id={`${fieldId}-listbox`}
            role="listbox"
            aria-label={label}
            onMouseDown={(event) => event.preventDefault()}
            className="absolute z-20 mt-2 max-h-64 w-full overflow-auto rounded-xl border-2 border-gray-200 bg-white p-1 shadow-lg"
          >
            {matches.length === 0 && (
              <li className="px-3 py-2 text-sm text-gray-500">
                {showResults
                  ? "Nenhuma característica disponível para este tipo de imóvel."
                  : `Digite ao menos ${MIN_QUERY_LENGTH} caracteres para buscar.`}
              </li>
            )}
            {matches.map((option, index) => (
              <li
                key={option.id}
                id={`${fieldId}-${option.id}`}
                role="option"
                aria-selected={highlightedIndex === index}
                onClick={() => void handleSelect(option)}
                className={`cursor-pointer rounded-lg px-3 py-2 text-sm text-mitram-dark ${
                  highlightedIndex === index ? "bg-mitram-gold/10" : "hover:bg-gray-50"
                }`}
              >
                {option.name}
              </li>
            ))}
          </ul>
        )}
      </div>

      {error && <p role="alert" className="mt-2 text-xs text-red-600">{error}</p>}

      {pills.length > 0 && (
        <ul className="mt-3 flex flex-wrap gap-2">
          {pills.map((feature) => (
            <li
              key={feature.id}
              className={`flex items-center gap-1.5 rounded-full border px-3 py-1.5 text-xs font-bold ${
                featureIssue(feature, typeSlug)
                  ? "border-red-400 bg-red-50 text-red-700"
                  : "border-mitram-gold/30 bg-mitram-gold/10 text-mitram-goldText"
              }`}
            >
              {feature.name}
              <button
                type="button"
                onClick={() => void handleRemove(feature)}
                disabled={busy}
                aria-label={`Remover ${feature.name}`}
                className="rounded-full p-0.5 transition-colors hover:bg-black/10 disabled:opacity-50"
              >
                <X size={14} aria-hidden />
              </button>
            </li>
          ))}
        </ul>
      )}

      {invalid.length > 0 && (
        <ul className="mt-2 space-y-1 text-xs text-red-600">
          {invalid.map((feature) => (
            <li key={feature.id}>
              {`“${feature.name}” ${featureIssue(feature, typeSlug)}. Remova${feature.in_catalog ? "" : " ou substitua por uma opção da lista"}.`}
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
