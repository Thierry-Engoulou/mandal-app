import { JeuTri, Qcm, type Categorie, type ItemTri, type Question } from "./philo-noyau";

/** Français 3ème, chapitre 29 : la formation des mots. */

/* ------------------------------------------------------------------ */
/* 1. Les trois façons de fabriquer un mot                             */
/* ------------------------------------------------------------------ */

const PROCEDES: ReadonlyArray<Categorie> = [
  {
    value: "derivation",
    label: "Dérivation",
    aide: "Un radical, plus un préfixe ou un suffixe. Les morceaux ajoutés ne vivent pas seuls.",
  },
  {
    value: "composition",
    label: "Composition",
    aide: "Deux mots qui existent chacun de leur côté, soudés en un seul.",
  },
  {
    value: "emprunt",
    label: "Emprunt",
    aide: "Le mot vient d'une autre langue et garde souvent sa forme d'origine.",
  },
];

const MOTS: ReadonlyArray<ItemTri> = [
  {
    id: "m1",
    texte: "désinfecter",
    bonne: "derivation",
    pourquoi:
      "Radical « infect », préfixe « dés » qui dit le contraire, suffixe « er » de l'infinitif. Ni « dés » ni « er » n'existent seuls.",
  },
  {
    id: "m2",
    texte: "moustiquaire",
    bonne: "derivation",
    pourquoi:
      "Radical « moustique », suffixe « aire » qui désigne ce qui sert à. Un seul mot au départ, donc dérivation.",
  },
  {
    id: "m3",
    texte: "hypotension",
    bonne: "derivation",
    pourquoi: "Préfixe savant « hypo » qui veut dire sous, et le radical « tension ».",
  },
  {
    id: "m4",
    texte: "guérissable",
    bonne: "derivation",
    pourquoi: "Radical « guérir », suffixe « able » qui marque ce qui peut être fait.",
  },
  {
    id: "m5",
    texte: "garde-malade",
    bonne: "composition",
    pourquoi:
      "« Garde » et « malade » existent chacun. Le trait d'union est ici le signe visible de la composition.",
  },
  {
    id: "m6",
    texte: "chou-fleur",
    bonne: "composition",
    pourquoi: "Deux noms qui existent séparément, réunis pour en désigner un troisième.",
  },
  {
    id: "m7",
    texte: "portefeuille",
    bonne: "composition",
    pourquoi:
      "« Porte » et « feuille », soudés sans trait d'union. La composition ne se voit pas toujours à l'œil.",
  },
  {
    id: "m8",
    texte: "basket",
    bonne: "emprunt",
    pourquoi: "Mot venu de l'anglais, entré tel quel dans l'usage.",
  },
  {
    id: "m9",
    texte: "yaourt",
    bonne: "emprunt",
    pourquoi: "Emprunté au turc. Beaucoup de noms d'aliments sont des emprunts anciens.",
  },
];

export function FabriquerMot() {
  return (
    <JeuTri
      consigne="Range chaque mot selon la façon dont il a été fabriqué."
      categories={PROCEDES}
      items={MOTS}
      conclusion={
        <>
          Un test unique sépare la dérivation de la composition : coupe le mot en deux et demande
          toi si chaque morceau existe tout seul. Dans « garde-malade », oui des deux côtés, donc
          composition. Dans « moustiquaire », « aire » ne veut rien dire seul, donc dérivation. Et
          méfie toi du trait d'union : « portefeuille » n'en a pas et reste un mot composé.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Les racines savantes de la santé                                 */
/* ------------------------------------------------------------------ */

const RACINES: ReadonlyArray<Question> = [
  {
    id: "r1",
    enonce: "Une gastrite est une inflammation de quel organe ?",
    precision: "Deux morceaux : « gastro » et le suffixe « ite ».",
    options: [
      {
        texte: "L'estomac",
        bonne: true,
        retour:
          "Oui. « Gastro » vient du grec et désigne l'estomac, « ite » marque l'inflammation. Tu retrouves les deux dans gastro-entérite.",
      },
      {
        texte: "Le foie",
        bonne: false,
        retour: "Le foie se dit « hépat », comme dans hépatite. « Gastro » est l'estomac.",
      },
      {
        texte: "Le cœur",
        bonne: false,
        retour: "Le cœur se dit « cardio », comme dans cardiologie.",
      },
    ],
  },
  {
    id: "r2",
    enonce: "Que signifie le suffixe « ite » dans gastrite, hépatite, méningite ?",
    options: [
      {
        texte: "Une inflammation",
        bonne: true,
        retour:
          "Oui, et c'est le suffixe le plus rentable de tout le vocabulaire médical. Il revient partout.",
      },
      {
        texte: "Une douleur",
        bonne: false,
        retour: "La douleur, c'est « algie », comme dans névralgie.",
      },
      {
        texte: "Un traitement",
        bonne: false,
        retour: "Le traitement, c'est « thérapie », comme dans kinésithérapie.",
      },
    ],
  },
  {
    id: "r3",
    enonce: "Une névralgie, c'est quoi exactement ?",
    options: [
      {
        texte: "Une douleur qui suit un nerf",
        bonne: true,
        retour:
          "Oui. « Névr » pour le nerf, « algie » pour la douleur. Le mot se lit comme une addition.",
      },
      {
        texte: "Une inflammation du nerf",
        bonne: false,
        retour:
          "Ce serait une névrite, avec le suffixe « ite ». « Algie » parle de douleur, pas d'inflammation.",
      },
      {
        texte: "Une maladie des os",
        bonne: false,
        retour: "Les os se disent « ostéo », comme dans ostéoporose.",
      },
    ],
  },
  {
    id: "r4",
    enonce: "Un néphrologue soigne quel organe ?",
    options: [
      {
        texte: "Les reins",
        bonne: true,
        retour: "Oui. « Néphro » désigne le rein, « logue » celui qui étudie.",
      },
      {
        texte: "Les poumons",
        bonne: false,
        retour: "Les poumons se disent « pneum », comme dans pneumologie.",
      },
      {
        texte: "La peau",
        bonne: false,
        retour: "La peau se dit « derm », comme dans dermatologie.",
      },
    ],
  },
  {
    id: "r5",
    enonce: "Dans « polyarthrite », que dit le préfixe « poly » ?",
    options: [
      {
        texte: "Plusieurs",
        bonne: true,
        retour:
          "Oui. Plusieurs articulations enflammées à la fois : poly, arthr, ite. Trois morceaux, trois informations.",
      },
      {
        texte: "Grave",
        bonne: false,
        retour: "« Poly » ne dit rien de la gravité, seulement du nombre.",
      },
      {
        texte: "Ancien",
        bonne: false,
        retour: "« Poly » veut dire plusieurs, en grec comme dans polygone.",
      },
    ],
  },
  {
    id: "r6",
    enonce: "Un mot inconnu tombe au BEPC : « cardiopathie ». Que réponds tu ?",
    precision: "Découpe le avant de répondre.",
    options: [
      {
        texte: "Une maladie du cœur",
        bonne: true,
        retour:
          "Oui, et tu viens de le faire sans dictionnaire. « Cardio » pour le cœur, « pathie » pour la maladie, comme dans neuropathie.",
      },
      {
        texte: "Un examen du cœur",
        bonne: false,
        retour:
          "L'examen se dit « graphie » ou « scopie », comme dans échographie. « Pathie » désigne bien la maladie.",
      },
      {
        texte: "Un médecin du cœur",
        bonne: false,
        retour:
          "Le médecin, c'est « logue » : cardiologue. Avec « pathie », il s'agit de la maladie elle même.",
      },
    ],
  },
];

export function RacinesSante() {
  return (
    <Qcm
      consigne="Six mots de santé à décoder. Tu n'as pas besoin de les connaître, seulement de les découper."
      questions={RACINES}
      conclusion={
        <>
          Retiens huit morceaux et tu liras des centaines de mots. Pour les organes : cardio le
          cœur, gastro l'estomac, hépat le foie, néphro le rein, pneum le poumon, derm la peau. Pour
          ce qui leur arrive : ite l'inflammation, algie la douleur, pathie la maladie. Pour qui
          s'en occupe : logue le spécialiste, thérapie le traitement. Le jour de l'examen, un mot
          savant inconnu n'est plus un problème, c'est une addition.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Vraies et fausses familles                                       */
/* ------------------------------------------------------------------ */

const FAMILLES: ReadonlyArray<Categorie> = [
  {
    value: "vraie",
    label: "Même famille",
    aide: "Même radical et même sens de départ. Les deux mots parlent de la même chose.",
  },
  {
    value: "fausse",
    label: "Fausse famille",
    aide: "La forme se ressemble, mais le sens n'a aucun rapport. Le piège classique.",
  },
];

const PAIRES: ReadonlyArray<ItemTri> = [
  {
    id: "fa1",
    texte: "dent, dentiste",
    bonne: "vraie",
    pourquoi: "Même radical, même sens. Le dentiste soigne les dents.",
  },
  {
    id: "fa2",
    texte: "soigner, soignant",
    bonne: "vraie",
    pourquoi: "Le radical « soign » est commun, et les deux mots parlent du soin.",
  },
  {
    id: "fa3",
    texte: "guérir, guérison",
    bonne: "vraie",
    pourquoi: "Le verbe et le nom de l'action, construits sur le même radical.",
  },
  {
    id: "fa4",
    texte: "dent, dentelle",
    bonne: "fausse",
    pourquoi:
      "Le mot ressemble à « dent », mais la dentelle est un tissu. Aucun rapport de sens, donc fausse famille.",
  },
  {
    id: "fa5",
    texte: "malade, maladroit",
    bonne: "fausse",
    pourquoi:
      "« Maladroit » vient de « mal » et « adroit ». La santé n'y est pour rien, c'est la coupure du mot qui trompe.",
  },
  {
    id: "fa6",
    texte: "rein, reine",
    bonne: "fausse",
    pourquoi:
      "Une lettre d'écart, deux mondes différents. L'un est un organe, l'autre une souveraine.",
  },
  {
    id: "fa7",
    texte: "sang, sanguin",
    bonne: "vraie",
    pourquoi: "Le radical change un peu de forme mais le sens est le même. C'est bien une famille.",
  },
  {
    id: "fa8",
    texte: "poison, poisson",
    bonne: "fausse",
    pourquoi:
      "Deux s et tout change. Le piège d'orthographe le plus connu de la langue, et ce ne sont pas des parents.",
  },
];

export function FamillesDeMots() {
  return (
    <JeuTri
      consigne="Chaque paire se ressemble. Dis si les deux mots sont vraiment de la même famille."
      categories={FAMILLES}
      items={PAIRES}
      conclusion={
        <>
          Le test tient en une phrase : si tu ne peux pas expliquer le second mot en te servant du
          premier, ce n'est pas une famille. Le dentiste s'explique par la dent, la dentelle ne
          s'explique pas. Et retiens que l'œil se trompe souvent : « maladroit » commence comme «
          malade » et n'a rien à voir avec la santé.
        </>
      }
    />
  );
}
