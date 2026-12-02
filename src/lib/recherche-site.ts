// Index de recherche du site public : classes, filières, concours, universités
// et rubriques des volets. Chaque entrée renvoie vers la page qui la détaille.
import { CONCOURS, TOUS_LES_PARCOURS } from "@/lib/education-structure";
import { UNIVERSITES } from "@/lib/mandal-sup";
import { RUBRIQUES_CITOYENNETE, RUBRIQUES_CULTURE } from "@/lib/volets";

export type ResultatRecherche = {
  libelle: string;
  categorie: string;
  /** Texte supplémentaire pris en compte par la recherche. */
  motsCles: string;
  lien:
    | { to: "/education"; search: { niveau?: string; rubrique?: string } }
    | { to: "/citoyennete" | "/culture"; search: { rubrique: string } };
};

export function sansAccents(t: string) {
  return t.normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase();
}

const INDEX: ResultatRecherche[] = [
  ...TOUS_LES_PARCOURS.map((p) => ({
    libelle: p.nom,
    categorie: p.type === "concours" ? "Préparation aux concours" : "Éducation",
    motsCles: `${p.sousTitre} ${(p.specialites ?? []).join(" ")} ${p.matieres.map((m) => m.matiere).join(" ")}`,
    lien: { to: "/education" as const, search: { niveau: p.id } },
  })),
  ...CONCOURS.map((c) => ({
    libelle: `Concours ${c.sigle}`,
    categorie: "Concours",
    motsCles: c.nom,
    lien: { to: "/education" as const, search: { rubrique: "concours" } },
  })),
  ...UNIVERSITES.map((u) => ({
    libelle: u.nom,
    categorie: "Supérieur",
    motsCles: `${u.region} ${u.ecoles.map((e) => `${e.sigle} ${e.nom}`).join(" ")}`,
    lien: { to: "/education" as const, search: { rubrique: "superieur" } },
  })),
  {
    libelle: "Bourses d'études à l'étranger",
    categorie: "Éducation",
    motsCles: "bourse etranger campus france",
    lien: { to: "/education", search: { rubrique: "bourses" } },
  },
  {
    libelle: "Anciens sujets d'examens",
    categorie: "Éducation",
    motsCles: "BEPC probatoire baccalaureat CAP annales epreuves",
    lien: { to: "/education", search: { rubrique: "examens" } },
  },
  ...RUBRIQUES_CITOYENNETE.map((r) => ({
    libelle: r.titre,
    categorie: "Citoyenneté",
    motsCles: `${r.resume} ${r.points.map((p) => p.titre).join(" ")}`,
    lien: { to: "/citoyennete" as const, search: { rubrique: r.id } },
  })),
  ...RUBRIQUES_CULTURE.map((r) => ({
    libelle: r.titre,
    categorie: "Culture",
    motsCles: `${r.resume} ${r.points.map((p) => p.titre).join(" ")}`,
    lien: { to: "/culture" as const, search: { rubrique: r.id } },
  })),
];

const INDEX_NORMALISE = INDEX.map((r) => ({
  r,
  titre: sansAccents(r.libelle),
  tout: sansAccents(`${r.libelle} ${r.categorie} ${r.motsCles}`),
}));

/** Entrées dont le texte contient tous les mots tapés ; titres d'abord. */
export function rechercherSite(requete: string, limite = 8): ResultatRecherche[] {
  const mots = sansAccents(requete).split(/\s+/).filter(Boolean);
  if (mots.length === 0) return [];
  return INDEX_NORMALISE.filter(({ tout }) => mots.every((m) => tout.includes(m)))
    .sort(
      (a, b) =>
        Number(mots.every((m) => b.titre.includes(m))) -
        Number(mots.every((m) => a.titre.includes(m))),
    )
    .slice(0, limite)
    .map(({ r }) => r);
}
