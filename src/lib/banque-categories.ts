// Classement des épreuves de la banque pour la navigation
// Année → examen → matière (sans dépendance : testable).

export const ANNEE_MAX = 2026;
export const ANNEE_MIN_DETAILLEE = 2018;

/** Années proposées en blocs (2026 à 2018), puis un bloc « 2017 et avant ». */
export const ANNEES_BLOCS: (number | "avant")[] = [
  ...Array.from({ length: ANNEE_MAX - ANNEE_MIN_DETAILLEE + 1 }, (_, i) => ANNEE_MAX - i),
  "avant",
];

export const EXAMENS = [
  { cle: "bepc", libelle: "BEPC", detail: "3e" },
  { cle: "probatoire", libelle: "Probatoire", detail: "1re" },
  { cle: "bac", libelle: "Bac", detail: "Terminale" },
  { cle: "ensp", libelle: "ENSP / Polytechnique", detail: "Concours" },
  { cle: "iut", libelle: "IUT", detail: "Concours" },
  { cle: "medecine", libelle: "Faculté de médecine", detail: "Concours" },
  { cle: "gce", libelle: "GCE", detail: "O / A Level" },
  { cle: "concours", libelle: "Autres concours", detail: "Concours" },
  { cle: "autre", libelle: "Autres épreuves", detail: "Devoirs, TD…" },
] as const;

export type CleExamen = (typeof EXAMENS)[number]["cle"];

type EpreuveClassable = {
  type_examen: string;
  classe: string;
  titre: string;
  source: string | null;
};

const sansAccents = (t: string) =>
  t
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

/** Examen auquel appartient une épreuve. */
export function examenDe(e: EpreuveClassable): CleExamen {
  const type = sansAccents(e.type_examen);
  const classe = sansAccents(e.classe);
  if (type === "concours" || classe.includes("concours")) {
    const texte = sansAccents(`${e.titre} ${e.source ?? ""}`);
    if (/\bensp|polytechnique/.test(texte)) return "ensp";
    if (/\biut\b/.test(texte)) return "iut";
    if (/medecine/.test(texte)) return "medecine";
    return "concours";
  }
  if (type.startsWith("bepc") || classe.startsWith("3")) return "bepc";
  if (type.startsWith("probatoire") || classe.startsWith("1")) return "probatoire";
  if (type.startsWith("baccalaureat") || classe.startsWith("terminale")) return "bac";
  if (type.startsWith("gce")) return "gce";
  return "autre";
}

/** Bloc d'année d'une épreuve (null si l'année n'est pas connue). */
export function blocAnnee(annee: number | null): number | "avant" | null {
  if (!annee) return null;
  return annee >= ANNEE_MIN_DETAILLEE ? annee : "avant";
}

const ORDRE_MATIERES = [
  "Mathématiques",
  "Physique",
  "Chimie",
  "PCT (Physique-Chimie-Technologie)",
  "SVT",
  "Français",
  "Anglais",
  "Histoire-Géographie",
  "Philosophie",
  "Culture générale",
];

/** Tri des matières : les principales d'abord, puis par ordre alphabétique. */
export function trierMatieres(matieres: string[]): string[] {
  return [...new Set(matieres)].sort((a, b) => {
    const ia = ORDRE_MATIERES.indexOf(a);
    const ib = ORDRE_MATIERES.indexOf(b);
    if (ia !== -1 || ib !== -1) return (ia === -1 ? 99 : ia) - (ib === -1 ? 99 : ib);
    return a.localeCompare(b, "fr");
  });
}
