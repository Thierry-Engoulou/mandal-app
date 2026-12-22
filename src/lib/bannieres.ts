// Photos des bannières (une par onglet) : photos réelles du Cameroun, sous
// licence libre (Wikimedia Commons). Le crédit est obligatoire et affiché.
export type Banniere = {
  src: string;
  alt: string;
  /** Position du cadrage (CSS object-position). */
  cadrage?: string;
  /** Absent pour les photos de M'ANDAL (vidéos et événements), qui ne demandent pas de crédit. */
  credit?: { auteur: string; licence: string; source: string };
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
  // Image tirée de la vidéo M'ANDAL « Cité des 300 personnes ».
  culture: {
    src: "/images/cartes/culture.webp",
    alt: "Monument sculpté entouré de palmiers, filmé lors d'une visite M'ANDAL",
  },
  // Image tirée de la vidéo M'ANDAL des Olympiades FER : le plafond abîmé d'une salle d'examen.
  constat: {
    src: "/images/cartes/constat.webp",
    alt: "Élèves en train de composer dans une salle de classe au plafond abîmé, pendant les Olympiades FER",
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

/** Photos des blocs « Pour qui ? » et des espaces Examens / Orientation de l'accueil. */
export const PHOTOS_ACCUEIL = {
  eleves: {
    src: "/images/cartes/eleves.webp",
    alt: "Élèves d'une école camerounaise travaillant sur tablettes à leurs pupitres",
    credit: {
      auteur: "Minette Lontsie",
      licence: "CC BY-SA 4.0",
      source: commons("WikiChallenge_African_Schools_2021_Cameroon_05.jpg"),
    },
  },
  parents: {
    src: "/images/galerie/awards-2026-3.webp",
    alt: "Awards M'ANDAL 2026",
  },
  // Image tirée de la vidéo M'ANDAL des Olympiades FER.
  enseignants: {
    src: "/images/cartes/enseignants.webp",
    alt: "Un enseignant distribue les sujets aux élèves pendant les Olympiades FER",
  },
  etablissements: {
    src: "/images/cartes/etablissements-lycee.webp",
    alt: "Cour et bâtiment du Lycée bilingue de Mora, avec le mât du drapeau national",
    credit: {
      auteur: "Minette Lontsie",
      licence: "CC BY-SA 4.0",
      source: commons("Lycée_Bilingue_de_Mora,_Cameroun.jpg"),
    },
  },
  partenaires: {
    src: "/images/galerie/awards-2026-2.webp",
    alt: "Remise des prix spéciaux aux lauréats des Awards M'ANDAL 2026",
  },
  // Image tirée de la vidéo M'ANDAL des Olympiades FER.
  examens: {
    src: "/images/cartes/examens.webp",
    alt: "Élèves en train de composer pendant les Olympiades FER, devant la bannière M'ANDAL",
  },
  orientation: BANNIERES.orientation!,
} satisfies Record<string, Banniere>;
