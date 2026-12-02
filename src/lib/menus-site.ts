// Onglets du site public et leurs sous-menus (listes déroulantes de l'en-tête).
import { RUBRIQUES_CITOYENNETE, RUBRIQUES_CULTURE } from "@/lib/volets";

export type SousMenu = { libelle: string; rubrique: string };
export type Onglet = {
  to: "/" | "/education" | "/citoyennete" | "/culture";
  label: string;
  sousMenus: SousMenu[];
};

export const RUBRIQUES_EDUCATION: SousMenu[] = [
  { libelle: "Enseignement général", rubrique: "general" },
  { libelle: "Enseignement technique", rubrique: "technique" },
  { libelle: "Anciens sujets d'examens", rubrique: "examens" },
  { libelle: "Concours des grandes écoles", rubrique: "concours" },
  { libelle: "Supérieur : M'Andal'Sup", rubrique: "superieur" },
  { libelle: "Bourses d'études", rubrique: "bourses" },
  { libelle: "Banque d'épreuves", rubrique: "banque" },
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
];
