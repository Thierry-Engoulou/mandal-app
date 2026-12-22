import { INDICATIFS } from "@/lib/indicatifs";
import { cn } from "@/lib/utils";

/** Téléphone : liste déroulante des indicatifs (+237 par défaut) et numéro. */
export function ChampTelephone({
  id,
  indicatif,
  numero,
  onIndicatif,
  onNumero,
  className,
}: {
  id?: string;
  indicatif: string;
  numero: string;
  onIndicatif: (v: string) => void;
  onNumero: (v: string) => void;
  className?: string;
}) {
  return (
    <div className={cn("flex w-full min-w-0 gap-2", className)}>
      <select
        aria-label="Indicatif du pays"
        value={indicatif}
        onChange={(e) => onIndicatif(e.target.value)}
        className="w-[7.5rem] shrink-0 rounded-xl border border-input bg-card px-2 text-sm shadow-sm"
      >
        {INDICATIFS.map((i) => (
          <option key={i.code + i.pays} value={i.code}>
            {i.drapeau} {i.code} {i.pays}
          </option>
        ))}
      </select>
      <input
        id={id}
        type="tel"
        inputMode="tel"
        autoComplete="tel-national"
        value={numero}
        onChange={(e) => onNumero(e.target.value)}
        placeholder={indicatif === "+237" ? "6XXXXXXXX" : "Numéro"}
        className="h-10 w-0 min-w-0 flex-1 rounded-xl border border-input bg-card px-3 text-sm shadow-sm"
      />
    </div>
  );
}
