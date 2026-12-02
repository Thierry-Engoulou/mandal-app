import {
  siFacebook,
  siInstagram,
  siTiktok,
  siWhatsapp,
  siX,
  siYoutube,
  type SimpleIcon,
} from "simple-icons";
import { SITE_INFO } from "@/lib/site-info";
import { cn } from "@/lib/utils";

const ICONES: Record<keyof typeof SITE_INFO.reseaux, { icone: SimpleIcon; nom: string }> = {
  whatsapp: { icone: siWhatsapp, nom: "WhatsApp" },
  facebook: { icone: siFacebook, nom: "Facebook" },
  youtube: { icone: siYoutube, nom: "YouTube" },
  tiktok: { icone: siTiktok, nom: "TikTok" },
  instagram: { icone: siInstagram, nom: "Instagram" },
  x: { icone: siX, nom: "X" },
};

/** Liens vers les réseaux sociaux de M'ANDAL (seuls ceux renseignés s'affichent). */
export function ReseauxSociaux({ className }: { className?: string }) {
  const liens = (Object.keys(ICONES) as (keyof typeof ICONES)[]).filter(
    (cle) => SITE_INFO.reseaux[cle],
  );
  if (liens.length === 0) return null;
  return (
    <ul className={cn("flex items-center gap-2", className)}>
      {liens.map((cle) => {
        const { icone, nom } = ICONES[cle];
        return (
          <li key={cle}>
            <a
              href={SITE_INFO.reseaux[cle]}
              target="_blank"
              rel="noopener noreferrer"
              aria-label={`M'ANDAL sur ${nom}`}
              title={nom}
              className="flex size-8 items-center justify-center rounded-full bg-secondary text-muted-foreground transition-colors hover:bg-primary hover:text-white"
            >
              <svg viewBox="0 0 24 24" className="size-4" fill="currentColor" aria-hidden="true">
                <path d={icone.path} />
              </svg>
            </a>
          </li>
        );
      })}
    </ul>
  );
}
