// Photos des bannières (une par onglet) : photos réelles du Cameroun, sous
// licence libre (Wikimedia Commons). Le crédit est obligatoire et affiché.
export type Banniere = {
  src: string;
  alt: string;
  /** Position du cadrage (CSS object-position). */
  cadrage?: string;
  credit: { auteur: string; licence: string; source: string };
};

export type CleBanniere =
  | "education"
  | "citoyennete"
  | "culture"
  | "actualites"
  | "ressources"
  | "contact"
  | "apropos"
  | "banque"
  | "orientation";

const commons = (fichier: string) => `https://commons.wikimedia.org/wiki/File:${fichier}`;

export const BANNIERES: Partial<Record<CleBanniere, Banniere>> = {
  education: {
    src: "/images/bannieres/education.webp",
    alt: "Élèves d'une école publique de Joss, à Douala, en classe sur des tablettes",
    cadrage: "center 40%",
    credit: {
      auteur: "Geugeor",
      licence: "CC BY-SA 4.0",
      source: commons("Ecoles_Publiques_Joss_Fr_et_An_07.jpg"),
    },
  },
  citoyennete: {
    src: "/images/bannieres/citoyennete.webp",
    alt: "Le palais de l'Unité, siège de la présidence de la République, à Yaoundé",
    cadrage: "center 35%",
    credit: {
      auteur: "Fotsingboris",
      licence: "CC BY-SA 4.0",
      source: commons("Palais_présidentiel_du_Cameroun.jpg"),
    },
  },
  culture: {
    src: "/images/bannieres/culture.webp",
    alt: "Prestation de danse traditionnelle du Nord-Ouest, avec masque de lion et tambours",
    cadrage: "center 45%",
    credit: {
      auteur: "Happiraphael",
      licence: "CC BY-SA 4.0",
      source: commons("PrestationNordOuest2.jpg"),
    },
  },
  banque: {
    src: "/images/bannieres/banque.webp",
    alt: "Élèves d'une école publique de Joss, à Douala, travaillant sur des tablettes",
    cadrage: "center 45%",
    credit: {
      auteur: "Geugeor",
      licence: "CC BY-SA 4.0",
      source: commons("Ecoles_Publiques_Joss_Fr_et_An_01.jpg"),
    },
  },
  orientation: {
    src: "/images/bannieres/qui-sommes-nous.webp",
    alt: "Élève de l'école publique de Simbock, à Yaoundé, sur une tablette",
    cadrage: "center 40%",
    credit: {
      auteur: "Georges Upar Ebongue",
      licence: "CC BY-SA 4.0",
      source: commons("WC_Cameroun_2019_Elève_de_l'école_publique_de_Simbock.jpg"),
    },
  },
  apropos: {
    src: "/images/bannieres/qui-sommes-nous.webp",
    alt: "Élève de l'école publique de Simbock, à Yaoundé, sur une tablette",
    cadrage: "center 40%",
    credit: {
      auteur: "Georges Upar Ebongue",
      licence: "CC BY-SA 4.0",
      source: commons("WC_Cameroun_2019_Elève_de_l'école_publique_de_Simbock.jpg"),
    },
  },
  ressources: {
    src: "/images/bannieres/ressources.webp",
    alt: "Entrée du palais royal de Foumban",
    cadrage: "center 30%",
    credit: {
      auteur: "WILLAV-FR",
      licence: "CC BY-SA 4.0",
      source: commons("CAM-Foumban-Entrée_du_Palais_royal.jpg"),
    },
  },
  actualites: {
    src: "/images/bannieres/actualites.webp",
    alt: "Défilé et danse lors d'un événement culturel au Cameroun",
    cadrage: "center 55%",
    credit: {
      auteur: "Sidoine Mbogni",
      licence: "CC BY-SA 4.0",
      source: commons("Traditional_Art_Performer.jpg"),
    },
  },
};
