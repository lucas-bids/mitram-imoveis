"use client";

import { useEffect, useMemo, useState } from "react";
import { Check } from "lucide-react";
import { fieldClasses } from "@/components/ui/FormField";
import { normalizeText } from "@/features/admin/properties/components/normalize";

type Option = { id: string; name: string };

interface Props<T extends Option> {
  id: string;
  /** Nome acessível do campo e da lista. */
  label: string;
  value?: string | null;
  selected?: T;
  options: T[];
  loading?: boolean;
  disabled?: boolean;
  hasError?: boolean;
  placeholder: string;
  onChange: (option: T) => void;
}

/** Campo de busca sobre uma lista fechada: só dá para escolher o que existe nela. */
export function SearchSelect<T extends Option>({
  id, label, value, selected, options, loading, disabled, hasError, placeholder, onChange,
}: Props<T>) {
  const [query, setQuery] = useState("");
  const [open, setOpen] = useState(false);
  const [highlighted, setHighlighted] = useState(-1);
  const normalized = normalizeText(query);
  const matches = useMemo(
    () => options.filter((option) => normalizeText(option.name).includes(normalized)),
    [options, normalized],
  );
  const visible = open && !disabled;
  const active = visible ? matches[highlighted] : undefined;
  const activeId = active?.id;

  useEffect(() => {
    if (activeId) document.getElementById(`${id}-${activeId}`)?.scrollIntoView({ block: "nearest" });
  }, [id, activeId]);

  const show = () => {
    setOpen(true);
    setHighlighted(-1);
  };

  const select = (option: T) => {
    onChange(option);
    setQuery("");
    setOpen(false);
  };

  const handleKeyDown = (event: React.KeyboardEvent<HTMLInputElement>) => {
    if (event.key === "ArrowDown") {
      event.preventDefault();
      if (!open) show();
      else setHighlighted((index) => Math.min(index + 1, matches.length - 1));
    } else if (event.key === "ArrowUp") {
      event.preventDefault();
      setHighlighted((index) => Math.max(index - 1, 0));
    } else if (event.key === "Enter") {
      // Nunca envia o formulário a partir da busca.
      event.preventDefault();
      const option = active ?? (matches.length === 1 ? matches[0] : undefined);
      if (visible && option) select(option);
    } else if (event.key === "Escape") {
      setOpen(false);
    }
  };

  return (
    <div className="relative">
      <input
        id={id}
        role="combobox"
        aria-label={label}
        aria-expanded={visible}
        aria-controls={`${id}-options`}
        aria-autocomplete="list"
        aria-activedescendant={activeId ? `${id}-${activeId}` : undefined}
        aria-invalid={hasError || undefined}
        autoComplete="off"
        disabled={disabled}
        value={visible ? query : selected?.name ?? ""}
        placeholder={placeholder}
        onFocus={() => { setQuery(""); show(); }}
        onClick={() => { if (!open) { setQuery(""); show(); } }}
        onBlur={() => setOpen(false)}
        onKeyDown={handleKeyDown}
        onChange={(event) => { setQuery(event.target.value); show(); }}
        className={fieldClasses(hasError, "disabled:cursor-not-allowed disabled:bg-gray-50")}
      />
      {visible && (
        <ul
          id={`${id}-options`}
          role="listbox"
          aria-label={label}
          // Mantém o foco no campo: sem isto o blur fecharia a lista antes do clique.
          onMouseDown={(event) => event.preventDefault()}
          className="absolute z-30 mt-2 max-h-60 w-full overflow-auto rounded-xl border-2 border-gray-200 bg-white p-1 shadow-lg"
        >
          {matches.map((option, index) => (
            <li
              key={option.id}
              id={`${id}-${option.id}`}
              role="option"
              aria-selected={option.id === value}
              // O campo vive dentro de um <label>; sem o preventDefault o clique o reabriria.
              onClick={(event) => { event.preventDefault(); select(option); }}
              className={`flex cursor-pointer items-center justify-between rounded-lg px-3 py-2 text-left text-sm ${
                index === highlighted ? "bg-mitram-gold/10" : "hover:bg-gray-50"
              }`}
            >
              {option.name}
              {option.id === value && <Check size={14} aria-hidden />}
            </li>
          ))}
          {matches.length === 0 && (
            <li className="px-3 py-2 text-sm text-gray-500">
              {loading ? "Carregando..." : "Nenhum resultado. Escolha a opção oficial mais próxima."}
            </li>
          )}
        </ul>
      )}
    </div>
  );
}
