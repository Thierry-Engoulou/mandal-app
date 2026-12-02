import { useState } from "react";
import { siFacebook, siWhatsapp } from "simple-icons";
import { Link2 } from "lucide-react";
import { SITE_INFO } from "@/lib/site-info";
import { cn } from "@/lib/utils";

/** Boutons de partage d'une page (WhatsApp, Facebook, copie du lien). */
export function Partager({
  titre,
  chemin,
  className,
  compact = false,
}: {
  titre: string;
  /** Chemin de la page, ex. « /education?rubrique=concours ». Par défaut, la page en cours. */
  chemin?: string;
  className?: string;
  /** Icônes seules (WhatsApp, Facebook), pour les listes. */
  compact?: boolean;
}) {
  const [copie, setCopie] = useState(false);
  const url = () =>
    chemin
      ? `${SITE_INFO.url}${chemin}`
      : typeof window !== "undefined"
        ? window.location.href
        : SITE_INFO.url;
  const ouvrir = (lien: string) => window.open(lien, "_blank", "noopener,noreferrer");
  const bouton =
    "inline-flex items-center gap-1.5 rounded-full border border-border bg-white px-3 py-1.5 text-xs font-semibold text-foreground transition-colors hover:border-primary hover:text-primary";

  if (compact) {
    const icone =
      "flex size-8 items-center justify-center rounded-full border border-border text-muted-foreground transition-colors hover:border-primary hover:text-primary";
    return (
      <div className={cn("flex items-center gap-1", className)}>
        <button
          type="button"
          aria-label="Partager sur WhatsApp"
          title="Partager sur WhatsApp"
          className={icone}
          onClick={() => ouvrir(`https://wa.me/?text=${encodeURIComponent(`${titre} ${url()}`)}`)}
        >
          <svg viewBox="0 0 24 24" className="size-3.5" fill="currentColor" aria-hidden="true">
            <path d={siWhatsapp.path} />
          </svg>
        </button>
        <button
          type="button"
          aria-label="Partager sur Facebook"
          title="Partager sur Facebook"
          className={icone}
          onClick={() =>
            ouvrir(`https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(url())}`)
          }
        >
          <svg viewBox="0 0 24 24" className="size-3.5" fill="currentColor" aria-hidden="true">
            <path d={siFacebook.path} />
          </svg>
        </button>
      </div>
    );
  }

  return (
    <div className={cn("flex flex-wrap items-center gap-2", className)}>
      <span className="text-xs font-semibold text-muted-foreground">Partager :</span>
      <button
        type="button"
        className={bouton}
        onClick={() => ouvrir(`https://wa.me/?text=${encodeURIComponent(`${titre} ${url()}`)}`)}
      >
        <svg viewBox="0 0 24 24" className="size-3.5" fill="currentColor" aria-hidden="true">
          <path d={siWhatsapp.path} />
        </svg>
        WhatsApp
      </button>
      <button
        type="button"
        className={bouton}
        onClick={() =>
          ouvrir(`https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(url())}`)
        }
      >
        <svg viewBox="0 0 24 24" className="size-3.5" fill="currentColor" aria-hidden="true">
          <path d={siFacebook.path} />
        </svg>
        Facebook
      </button>
      <button
        type="button"
        className={bouton}
        onClick={() => {
          void navigator.clipboard?.writeText(url()).then(() => {
            setCopie(true);
            setTimeout(() => setCopie(false), 2000);
          });
        }}
      >
        <Link2 className="size-3.5" aria-hidden="true" />
        {copie ? "Lien copié" : "Copier le lien"}
      </button>
    </div>
  );
}
