/**
 * Quels cours (programmes) montrer à un élève selon la classe choisie à l'inscription.
 * Le niveau et la série d'un programme sont lus dans son titre et dans le nom et le
 * niveau de sa classe en base (« Mathématiques, 1ère C », classe « Terminale D »…).
 * Testé dans tests/unit/correspondance-classe.test.ts.
 */

export type Niveau = "6" | "5" | "4" | "3" | "2" | "1" | "T";

function normaliser(texte: string): string {
  return texte
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

const NIVEAUX: [Niveau, RegExp][] = [
  ["6", /\b(6eme|6e|sixieme)\b/],
  ["5", /\b(5eme|5e|cinquieme)\b/],
  ["4", /\b(4eme|4e|quatrieme)\b/],
  ["3", /\b(3eme|3e|troisieme|bepc)\b/],
  ["2", /\b(2nde|2de|seconde)\b/],
  ["1", /\b(1ere|1re|premiere|probatoire)\b/],
  ["T", /\b(tle|terminale|baccalaureat|bac)\b/],
];

const SERIE = /\b(?:2nde|2de|seconde|1ere|1re|premiere|tle|terminale)\s+([a-e])\b/;

export function lireClasse(texte: string): { niveau: Niveau | null; serie: string | null } {
  const t = normaliser(texte);
  const niveau = NIVEAUX.find(([, re]) => re.test(t))?.[0] ?? null;
  const serie = SERIE.exec(t)?.[1]?.toUpperCase() ?? null;
  return { niveau, serie };
}

type Choix =
  | { type: "classe"; niveau: Niveau; serie: string | null }
  | { type: "concours"; motif: RegExp }
  | { type: "aucun" };

/** Traduit la valeur gardée dans le compte (« tle-d », « bac », « iut »…). */
export function lireChoix(valeur: string): Choix {
  const v = valeur.toLowerCase();
  const precis = /^(6e|5e|4e|3e|2nde|1ere|tle)(?:-([a-e]))?$/.exec(v);
  if (precis) {
    const niveau = (
      { "6e": "6", "5e": "5", "4e": "4", "3e": "3", "2nde": "2", "1ere": "1", tle: "T" } as const
    )[precis[1] as "6e"];
    return { type: "classe", niveau, serie: precis[2]?.toUpperCase() ?? null };
  }
  // Anciens choix, sans série.
  if (v === "bepc") return { type: "classe", niveau: "3", serie: null };
  if (v === "probatoire") return { type: "classe", niveau: "1", serie: null };
  if (v === "bac") return { type: "classe", niveau: "T", serie: null };
  if (v === "enspd") return { type: "concours", motif: /\b(enspd|polytechnique)\b/ };
  if (v === "iut") return { type: "concours", motif: /\biut\b/ };
  if (v === "medecine") return { type: "concours", motif: /\bmedecine\b/ };
  return { type: "aucun" };
}

export type ProgrammeAClasser = {
  titre: string;
  classeNom: string | null;
  classeNiveau: string | null;
};

/**
 * Le programme fait-il partie des cours de cette classe ?
 * - même niveau, et même série si le programme en précise une (« Français, Terminale »
 *   va à toutes les Terminales, « Physique, Terminale C » seulement aux Terminales C) ;
 * - un programme sans niveau ni classe (« Citoyenneté & Culture ») est pour tous.
 */
export function programmePourClasse(p: ProgrammeAClasser, valeur: string): boolean {
  const texte = [p.titre, p.classeNom, p.classeNiveau].filter(Boolean).join(" ");
  const prog = lireClasse(texte);
  const choix = lireChoix(valeur);
  if (!p.classeNom && prog.niveau === null) return true;
  if (choix.type === "concours") return choix.motif.test(normaliser(texte));
  if (choix.type === "aucun") return false;
  if (prog.niveau !== choix.niveau) return false;
  return prog.serie === null || choix.serie === null || prog.serie === choix.serie;
}
