import {
  JeuTri,
  Parcours,
  Qcm,
  type Categorie,
  type Etape,
  type ItemTri,
  type Question,
} from "./philo-noyau";

/** Français 3ème, chapitre 27 : l'accord du participe passé des verbes pronominaux. */

/* ------------------------------------------------------------------ */
/* 1. Les quatre sortes de verbes pronominaux                          */
/* ------------------------------------------------------------------ */

const SORTES: ReadonlyArray<Categorie> = [
  {
    value: "reflechi",
    label: "Réfléchi",
    aide: "Le sujet agit sur lui même. On peut ajouter « soi même ».",
  },
  {
    value: "reciproque",
    label: "Réciproque",
    aide: "Plusieurs personnes agissent l'une sur l'autre. On peut ajouter « l'un l'autre ».",
  },
  {
    value: "essentiel",
    label: "Essentiellement pronominal",
    aide: "Le verbe n'existe pas sans son pronom. On ne dit pas « enfuir » tout seul.",
  },
  {
    value: "passif",
    label: "De sens passif",
    aide: "Le sujet subit l'action et ne la fait pas. La chose « se vend », elle ne vend rien.",
  },
];

const VERBES_PRONOMINAUX: ReadonlyArray<ItemTri> = [
  {
    id: "p1",
    texte: "Elle s'est lavé les mains avant le repas.",
    bonne: "reflechi",
    pourquoi: "Elle lave ses propres mains. Le sujet agit sur lui même, c'est un réfléchi.",
  },
  {
    id: "p2",
    texte: "Il s'est coupé en épluchant une mangue.",
    bonne: "reflechi",
    pourquoi: "Il s'est coupé lui même. Ajoute « soi même » pour vérifier, la phrase tient debout.",
  },
  {
    id: "p3",
    texte: "Les deux sœurs se sont soignées mutuellement.",
    bonne: "reciproque",
    pourquoi:
      "L'une soigne l'autre et réciproquement. Le mot « mutuellement » est déjà dans la phrase, c'est le signe le plus clair.",
  },
  {
    id: "p4",
    texte: "Les élèves se sont passé la bouteille d'eau.",
    bonne: "reciproque",
    pourquoi: "Ils se la passent l'un à l'autre. Plusieurs personnes, une action qui circule.",
  },
  {
    id: "p5",
    texte: "Le malade s'est évanoui dans la salle d'attente.",
    bonne: "essentiel",
    pourquoi: "« Évanouir » n'existe pas seul. On ne peut pas évanouir quelqu'un.",
  },
  {
    id: "p6",
    texte: "Le moustique s'est enfui par la fenêtre.",
    bonne: "essentiel",
    pourquoi: "« Enfuir » tout court n'existe pas non plus. Le pronom fait partie du verbe.",
  },
  {
    id: "p7",
    texte: "Elle s'est souvenue de son ordonnance.",
    bonne: "essentiel",
    pourquoi: "On ne souvient pas quelque chose. Ce verbe ne vit qu'avec son pronom.",
  },
  {
    id: "p8",
    texte: "Les moustiquaires se sont vendues en deux jours.",
    bonne: "passif",
    pourquoi:
      "Les moustiquaires ne vendent rien, elles sont vendues. Le sujet subit, c'est un sens passif.",
  },
  {
    id: "p9",
    texte: "Ce médicament se prend après le repas.",
    bonne: "passif",
    pourquoi:
      "Le médicament ne prend rien. Quelqu'un le prend. Tu peux retourner la phrase en « on le prend ».",
  },
];

export function SortesPronominaux() {
  return (
    <JeuTri
      consigne="Range chaque phrase selon la sorte de verbe pronominal qu'elle emploie."
      categories={SORTES}
      items={VERBES_PRONOMINAUX}
      conclusion={
        <>
          Ce tri n'est pas un exercice de collection, il commande l'accord. Les essentiellement
          pronominaux et ceux de sens passif accordent toujours avec le sujet, sans se poser de
          question. Les réfléchis et les réciproques, eux, demandent le test du chapitre : le pronom
          est il complément d'objet direct ou indirect.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Le test qui décide : COD ou COI                                  */
/* ------------------------------------------------------------------ */

const TEST: ReadonlyArray<Etape> = [
  {
    titre: "La phrase à traiter",
    question:
      "« Elle s'est lavée. » Première question, toujours la même : le verbe est il essentiellement pronominal ou de sens passif ?",
    options: [
      {
        texte: "Non, « laver » existe très bien sans pronom",
        bonne: true,
        retour: "Exact. On lave une assiette, un enfant, une plaie. Le test doit donc continuer.",
      },
      {
        texte: "Oui, c'est un essentiellement pronominal",
        bonne: false,
        retour:
          "Non. Pour qu'il le soit, le verbe seul devrait être impossible. Or « laver » s'emploie partout sans pronom.",
      },
    ],
  },
  {
    titre: "Que remplace le pronom",
    question: "Remplace le pronom « se » par ce qu'il désigne. Elle a lavé qui ?",
    options: [
      {
        texte: "Elle a lavé elle même",
        bonne: true,
        retour: "Oui. Le pronom « se » désigne la personne qui lave, c'est à dire elle.",
      },
      {
        texte: "Elle a lavé quelque chose qui n'est pas dit",
        bonne: false,
        retour:
          "Rien d'autre n'est écrit dans la phrase. Quand aucun complément ne suit, le pronom est l'objet.",
      },
    ],
  },
  {
    titre: "La question du COD",
    question: "Pose la question « lavé qui ? » juste après le participe. Que réponds tu ?",
    options: [
      {
        texte: "Lavé qui ? Elle même. Le pronom répond, il est COD",
        bonne: true,
        retour:
          "Oui. Le pronom répond directement à « qui ? », sans préposition. C'est un complément d'objet direct.",
      },
      {
        texte: "Lavé à qui ? Il faudrait une préposition, donc COI",
        bonne: false,
        retour:
          "Essaie de la dire à voix haute : « elle a lavé à elle même » ne se dit pas. Aucune préposition n'est nécessaire, donc COD.",
      },
    ],
  },
  {
    titre: "La place du COD",
    question: "Ce COD est il placé avant ou après le participe passé ?",
    options: [
      {
        texte: "Avant, puisque le pronom « s' » précède « est lavée »",
        bonne: true,
        retour: "Oui. COD placé avant, donc le participe s'accorde avec lui.",
      },
      {
        texte: "Après, comme dans « elle a lavé les mains »",
        bonne: false,
        retour:
          "Regarde la phrase : il n'y a rien après « lavée ». Le pronom est bien en avant du participe.",
      },
    ],
  },
  {
    titre: "La même phrase, un mot de plus",
    question:
      "Passons à « Elle s'est lavé les mains. » Lavé quoi ? Qu'est ce qui répond maintenant ?",
    options: [
      {
        texte: "Les mains, et ce groupe est placé après le participe",
        bonne: true,
        retour:
          "Exactement. Le COD est « les mains », il suit le participe, donc pas d'accord. Et le pronom « s' » devient COI : elle a lavé les mains à elle même.",
      },
      {
        texte: "Toujours le pronom « s' »",
        bonne: false,
        retour:
          "Non, la place est prise. « Les mains » répond à « lavé quoi ? », donc le pronom recule au rang de COI.",
      },
    ],
  },
];

export function TestCodCoi() {
  return (
    <Parcours
      consigne="Suis le test en cinq étapes sur deux phrases qui ne diffèrent que par deux mots."
      etapes={TEST}
      fin={
        <>
          Deux phrases presque identiques, deux accords différents. « Elle s'est lavée » prend le e
          parce que le pronom est COD et qu'il est devant. « Elle s'est lavé les mains » n'en prend
          pas, parce que le COD est « les mains » et qu'il est derrière. Tout le chapitre tient dans
          cette comparaison, et c'est elle que les correcteurs mettent au sujet.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Accorder, dix fois de suite                                      */
/* ------------------------------------------------------------------ */

const ACCORDS: ReadonlyArray<Question> = [
  {
    id: "a1",
    enonce: "Elle s'est (blessé / blessée) au genou pendant le sport.",
    options: [
      {
        texte: "blessée",
        bonne: true,
        retour:
          "Oui. Blessé qui ? Elle même, et le pronom est devant. COD placé avant, donc accord au féminin.",
      },
      {
        texte: "blessé",
        bonne: false,
        retour:
          "« Au genou » est un complément de lieu, pas un COD. Le COD reste le pronom, placé avant, donc l'accord se fait.",
      },
    ],
  },
  {
    id: "a2",
    enonce: "Elle s'est (blessé / blessée) le genou en tombant.",
    options: [
      {
        texte: "blessé",
        bonne: true,
        retour:
          "Oui, et c'est la phrase sœur de la précédente. Ici « le genou » est le COD et il suit, donc pas d'accord.",
      },
      {
        texte: "blessée",
        bonne: false,
        retour:
          "Regarde ce qui suit le participe : « le genou ». Dès qu'un COD apparaît derrière, l'accord tombe.",
      },
    ],
  },
  {
    id: "a3",
    enonce: "Les deux infirmières se sont (parlé / parlées) longuement.",
    options: [
      {
        texte: "parlé",
        bonne: true,
        retour:
          "Oui. On parle à quelqu'un, donc le pronom est COI. Un COI ne commande jamais l'accord.",
      },
      {
        texte: "parlées",
        bonne: false,
        retour:
          "Le piège du sujet féminin pluriel. Mais le verbe est « parler à », donc le pronom est COI et le participe reste invariable.",
      },
    ],
  },
  {
    id: "a4",
    enonce: "Les deux infirmières se sont (rencontré / rencontrées) à l'hôpital.",
    options: [
      {
        texte: "rencontrées",
        bonne: true,
        retour:
          "Oui. On rencontre quelqu'un, sans préposition. Le pronom est COD, il est devant, l'accord se fait.",
      },
      {
        texte: "rencontré",
        bonne: false,
        retour:
          "Compare avec « se parler » juste avant : on parle à quelqu'un mais on rencontre quelqu'un. La préposition change tout.",
      },
    ],
  },
  {
    id: "a5",
    enonce: "Elle s'est (souvenu / souvenue) de prendre son traitement.",
    options: [
      {
        texte: "souvenue",
        bonne: true,
        retour:
          "Oui. « Se souvenir » est essentiellement pronominal, donc l'accord se fait avec le sujet, sans test.",
      },
      {
        texte: "souvenu",
        bonne: false,
        retour:
          "Pas de test à faire ici. Le verbe n'existe pas sans son pronom, donc accord avec le sujet, point final.",
      },
    ],
  },
  {
    id: "a6",
    enonce: "Les moustiquaires se sont (vendu / vendues) en deux jours.",
    options: [
      {
        texte: "vendues",
        bonne: true,
        retour:
          "Oui. Sens passif : les moustiquaires sont vendues. L'accord se fait avec le sujet.",
      },
      {
        texte: "vendu",
        bonne: false,
        retour:
          "Les moustiquaires ne vendent rien, elles subissent. Un pronominal de sens passif accorde avec son sujet.",
      },
    ],
  },
  {
    id: "a7",
    enonce: "Ils se sont (écrit / écrits) pendant toute la maladie.",
    options: [
      {
        texte: "écrit",
        bonne: true,
        retour: "Oui. On écrit à quelqu'un. Le pronom est COI, donc pas d'accord.",
      },
      {
        texte: "écrits",
        bonne: false,
        retour:
          "Même famille que « se parler » et « se téléphoner ». Tous ces verbes se construisent avec « à », donc COI, donc invariable.",
      },
    ],
  },
  {
    id: "a8",
    enonce: "La fillette s'est (évanoui / évanouie) dans la file d'attente.",
    options: [
      {
        texte: "évanouie",
        bonne: true,
        retour: "Oui. Essentiellement pronominal, donc accord avec le sujet.",
      },
      {
        texte: "évanoui",
        bonne: false,
        retour:
          "On ne peut pas évanouir quelqu'un. Le verbe n'existe que pronominal, donc il accorde avec son sujet.",
      },
    ],
  },
  {
    id: "a9",
    enonce: "Elles se sont (lavé / lavées) les mains avant de manger.",
    options: [
      {
        texte: "lavé",
        bonne: true,
        retour: "Oui. « Les mains » est le COD et il est placé après. Pas d'accord.",
      },
      {
        texte: "lavées",
        bonne: false,
        retour:
          "Le sujet féminin pluriel attire l'œil, mais ce n'est pas lui qui commande. Le COD « les mains » suit le participe, donc rien ne bouge.",
      },
    ],
  },
  {
    id: "a10",
    enonce: "Elles se sont (lavé / lavées) longuement avant la consultation.",
    options: [
      {
        texte: "lavées",
        bonne: true,
        retour:
          "Oui. Plus aucun complément d'objet derrière, le pronom redevient COD et il est devant. L'accord se fait.",
      },
      {
        texte: "lavé",
        bonne: false,
        retour:
          "« Longuement » est un adverbe, pas un COD. Sans COD derrière, le pronom reprend sa place et l'accord revient.",
      },
    ],
  },
];

export function AccorderPronominal() {
  return (
    <Qcm
      consigne="Choisis la bonne forme du participe passé. Les phrases vont par paires, compare les avant de répondre."
      questions={ACCORDS}
      conclusion={
        <>
          Tu as fait dix fois le même geste, et toujours dans le même ordre. D'abord : le verbe
          existe t il sans son pronom ? Si non, accord avec le sujet et c'est fini. Si oui, cherche
          le COD. S'il est devant, tu accordes avec lui. S'il est derrière, tu n'accordes pas. Et si
          le pronom répond à « à qui », c'est un COI et rien ne bouge. Garde en tête les trois
          verbes qui piègent tout le monde : se parler, s'écrire, se téléphoner. Ils sont tous les
          trois invariables.
        </>
      }
    />
  );
}
