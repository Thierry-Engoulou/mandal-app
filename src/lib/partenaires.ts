// Partenaires du programme M'ANDAL (logos fournis par l'équipe). Le lien n'est
// renseigné que lorsqu'il a été confirmé ; le rôle reprend ce qui est établi.
export type Partenaire = { src: string; nom: string; site: string; role: string };

export const PARTENAIRES: Partenaire[] = [
  {
    src: "/images/partenaires/jvepi.webp",
    nom: "JVEPI",
    site: "https://jvepi.org",
    role: "Association Jeunesse Volontaire et Engagée pour la Promotion de l'Intellect, qui porte le programme M'ANDAL.",
  },
  {
    src: "/images/partenaires/the-okwelians.webp",
    nom: "The Okwelians",
    site: "https://www.theokwelians.com",
    role: "Think-do tank camerounais, qui soutient le programme M'ANDAL.",
  },
  {
    src: "/images/partenaires/jvepi-centre.webp",
    nom: "JVEPI Centre",
    site: "",
    role: "Partenaire du programme M'ANDAL.",
  },
  {
    src: "/images/partenaires/fondation-mackenzie.webp",
    nom: "Fondation Mackenzie",
    site: "",
    role: "Partenaire du programme M'ANDAL.",
  },
];
