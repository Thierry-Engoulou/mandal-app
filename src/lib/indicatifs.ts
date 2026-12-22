/** Indicatifs téléphoniques proposés dans les formulaires (Cameroun en premier). */
export const INDICATIFS = [
  { code: "+237", pays: "Cameroun", drapeau: "🇨🇲" },
  { code: "+241", pays: "Gabon", drapeau: "🇬🇦" },
  { code: "+235", pays: "Tchad", drapeau: "🇹🇩" },
  { code: "+236", pays: "Centrafrique", drapeau: "🇨🇫" },
  { code: "+242", pays: "Congo-Brazzaville", drapeau: "🇨🇬" },
  { code: "+243", pays: "RD Congo", drapeau: "🇨🇩" },
  { code: "+240", pays: "Guinée équatoriale", drapeau: "🇬🇶" },
  { code: "+234", pays: "Nigeria", drapeau: "🇳🇬" },
  { code: "+225", pays: "Côte d'Ivoire", drapeau: "🇨🇮" },
  { code: "+221", pays: "Sénégal", drapeau: "🇸🇳" },
  { code: "+229", pays: "Bénin", drapeau: "🇧🇯" },
  { code: "+228", pays: "Togo", drapeau: "🇹🇬" },
  { code: "+226", pays: "Burkina Faso", drapeau: "🇧🇫" },
  { code: "+223", pays: "Mali", drapeau: "🇲🇱" },
  { code: "+227", pays: "Niger", drapeau: "🇳🇪" },
  { code: "+224", pays: "Guinée", drapeau: "🇬🇳" },
  { code: "+233", pays: "Ghana", drapeau: "🇬🇭" },
  { code: "+250", pays: "Rwanda", drapeau: "🇷🇼" },
  { code: "+254", pays: "Kenya", drapeau: "🇰🇪" },
  { code: "+27", pays: "Afrique du Sud", drapeau: "🇿🇦" },
  { code: "+212", pays: "Maroc", drapeau: "🇲🇦" },
  { code: "+213", pays: "Algérie", drapeau: "🇩🇿" },
  { code: "+216", pays: "Tunisie", drapeau: "🇹🇳" },
  { code: "+33", pays: "France", drapeau: "🇫🇷" },
  { code: "+32", pays: "Belgique", drapeau: "🇧🇪" },
  { code: "+41", pays: "Suisse", drapeau: "🇨🇭" },
  { code: "+49", pays: "Allemagne", drapeau: "🇩🇪" },
  { code: "+39", pays: "Italie", drapeau: "🇮🇹" },
  { code: "+34", pays: "Espagne", drapeau: "🇪🇸" },
  { code: "+44", pays: "Royaume-Uni", drapeau: "🇬🇧" },
  { code: "+1", pays: "Canada / États-Unis", drapeau: "🇨🇦" },
  { code: "+86", pays: "Chine", drapeau: "🇨🇳" },
] as const;

export const INDICATIF_DEFAUT = "+237";

/** Sépare « +237 699 00 00 00 » en indicatif connu et numéro national. */
export function separerTelephone(valeur: string | null | undefined): {
  indicatif: string;
  numero: string;
} {
  const brut = (valeur ?? "").trim();
  if (brut.startsWith("+")) {
    // Le plus long indicatif connu d'abord (+237 avant +2…).
    const connus = [...INDICATIFS].sort((a, b) => b.code.length - a.code.length);
    const compact = brut.replace(/\s/g, "");
    const trouve = connus.find((i) => compact.startsWith(i.code));
    if (trouve) return { indicatif: trouve.code, numero: compact.slice(trouve.code.length) };
  }
  return { indicatif: INDICATIF_DEFAUT, numero: brut.replace(/\s/g, "") };
}

/** Numéro national valide pour l'indicatif choisi (9 chiffres au Cameroun). */
export function numeroValide(indicatif: string, numero: string): boolean {
  const chiffres = numero.replace(/[\s.-]/g, "");
  if (!/^\d+$/.test(chiffres)) return false;
  if (indicatif === "+237") return /^[26]\d{8}$/.test(chiffres);
  return chiffres.length >= 6 && chiffres.length <= 14;
}

/** Valeur enregistrée : « +237 699000000 ». */
export function joindreTelephone(indicatif: string, numero: string): string {
  return `${indicatif} ${numero.replace(/[\s.-]/g, "")}`;
}
