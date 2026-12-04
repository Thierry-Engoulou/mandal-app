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

export type CleCarte =
  "education" | "citoyennete" | "culture" | "constat" | "mecanisme" | "etablissements";

/** Photos des cartes de l'accueil (académies et parrainage), mêmes règles que les bannières. */
export const CARTES: Record<CleCarte, Banniere> = {
  education: {
    src: "/images/cartes/education.webp",
    alt: "Élèves en uniforme à leurs pupitres avec leur enseignant, dans une salle de classe de Yaoundé",
    credit: { auteur: "Jamalabeng", licence: "CC BY-SA 4.0", source: commons("SalleClasse.jpg") },
  },
  citoyennete: {
    src: "/images/cartes/citoyennete.webp",
    alt: "Élèves du lycée technique de Nkoteng, la main sur le cœur, pendant la levée des couleurs",
    cadrage: "center 30%",
    credit: {
      auteur: "Simbanematick",
      licence: "CC BY 4.0",
      source: commons("Levée_des_couleurs_par_jeunes_élèves_du_lycée_technique_de_Nkoteng.jpg"),
    },
  },
  culture: {
    src: "/images/cartes/culture.webp",
    alt: "Façade du palais des sultans bamoun à Foumban, dans l'Ouest du Cameroun",
    cadrage: "center 40%",
    credit: {
      auteur: "Njiderma",
      licence: "CC BY-SA 3.0",
      source: commons("Sultanat_de_Foumban.JPG"),
    },
  },
  constat: {
    src: "/images/cartes/constat.webp",
    alt: "Élèves concentrés sur leurs cahiers dans une salle de classe modeste et bondée de Douala",
    credit: {
      auteur: "Minette Lontsie",
      licence: "CC BY-SA 4.0",
      source: commons("Primary_School_Teacher.jpg"),
    },
  },
  mecanisme: {
    src: "/images/cartes/mecanisme.webp",
    alt: "Un adulte accompagne des élèves de l'école publique de Cifan Nord pendant une séance de travail sur tablettes",
    credit: {
      auteur: "Bile rene",
      licence: "CC BY-SA 4.0",
      source: commons(
        "Séance_de_travail_avec_les_enseignants_et_élèves_de_l'école_publique_de_Cifan_Nord.jpg",
      ),
    },
  },
  etablissements: {
    src: "/images/cartes/etablissements.webp",
    alt: "Portail d'entrée du Lycée classique de Dschang",
    cadrage: "center 45%",
    credit: {
      auteur: "Serieminou",
      licence: "CC BY-SA 4.0",
      source: commons("Lycée_Classique_de_Dschang.jpg"),
    },
  },
};
