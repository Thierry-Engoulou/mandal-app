// Onglets du site public et leurs sous-menus (listes déroulantes de l'en-tête).
import { RUBRIQUES_CITOYENNETE, RUBRIQUES_CULTURE } from "@/lib/volets";

export type SousMenu = { libelle: string; rubrique: string };
export type Onglet = {
  to:
    | "/"
    | "/education"
    | "/citoyennete"
    | "/culture"
    | "/examens-concours"
    | "/orientation-bourses"
    | "/parrainage";
  label: string;
  sousMenus: SousMenu[];
};

export const RUBRIQUES_EDUCATION: SousMenu[] = [
  { libelle: "Enseignement général", rubrique: "general" },
  { libelle: "Enseignement technique", rubrique: "technique" },
];

export const RUBRIQUES_EXAMENS: SousMenu[] = [
  { libelle: "Banque d'épreuves et anciens sujets", rubrique: "examens" },
  { libelle: "Concours des grandes écoles", rubrique: "concours" },
  { libelle: "Calendrier des concours", rubrique: "calendrier" },
  { libelle: "Préparation aux concours", rubrique: "preparation" },
  { libelle: "S'entraîner en conditions d'examen", rubrique: "entrainement" },
];

export const RUBRIQUES_ORIENTATION: SousMenu[] = [
  { libelle: "Universités et grandes écoles", rubrique: "superieur" },
  { libelle: "Concours nationaux", rubrique: "concours-nationaux" },
  { libelle: "Bourses d'études", rubrique: "bourses" },
  { libelle: "Fiches métiers et filières", rubrique: "orientation" },
];

export const ONGLETS_SITE: Onglet[] = [
  { to: "/", label: "Accueil", sousMenus: [] },
  { to: "/education", label: "Éducation", sousMenus: RUBRIQUES_EDUCATION },
  {
    to: "/citoyennete",
    label: "Citoyenneté",
    sousMenus: RUBRIQUES_CITOYENNETE.map((r) => ({ libelle: r.titre, rubrique: r.id })),
  },
  {
    to: "/culture",
    label: "Culture",
    sousMenus: RUBRIQUES_CULTURE.map((r) => ({ libelle: r.titre, rubrique: r.id })),
  },
  { to: "/examens-concours", label: "Examens & Concours", sousMenus: RUBRIQUES_EXAMENS },
  { to: "/orientation-bourses", label: "Orientation & Bourses", sousMenus: RUBRIQUES_ORIENTATION },
  { to: "/parrainage", label: "Parrainage", sousMenus: [] },
];

/** Titre d'une rubrique à partir de son identifiant (pour les titres de page). */
export function titreRubrique(onglet: Onglet["to"], rubrique: string) {
  return ONGLETS_SITE.find((o) => o.to === onglet)?.sousMenus.find((s) => s.rubrique === rubrique)
    ?.libelle;
}
