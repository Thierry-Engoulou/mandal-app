import { JeuTri, Qcm, type Categorie, type ItemTri, type Question } from "./philo-noyau";
import { Transformer, type Transformation } from "./fr3-noyau";

/** Français 3ème, chapitre 25 : les niveaux de langue. */

/* ------------------------------------------------------------------ */
/* 1. Trier les phrases par niveau                                     */
/* ------------------------------------------------------------------ */

const NIVEAUX: ReadonlyArray<Categorie> = [
  {
    value: "familier",
    label: "Familier",
    aide: "Entre amis, en famille. Mots raccourcis, négation qui saute, argot.",
  },
  {
    value: "courant",
    label: "Courant",
    aide: "Au marché, en classe, chez le médecin. Le français de tous les jours, correct et simple.",
  },
  {
    value: "soutenu",
    label: "Soutenu",
    aide: "À l'écrit, dans un discours, devant un jury. Vocabulaire précis, phrases construites.",
  },
];

const PHRASES_NIVEAU: ReadonlyArray<ItemTri> = [
  {
    id: "n1",
    texte: "J'ai chopé le palu, je suis mal.",
    bonne: "familier",
    pourquoi:
      "« chopé » et « palu » sont des mots d'amis, et « je suis mal » est une tournure raccourcie.",
  },
  {
    id: "n2",
    texte: "J'ai attrapé le paludisme, je ne me sens pas bien.",
    bonne: "courant",
    pourquoi: "Le mot juste, la phrase complète, rien de recherché. C'est le niveau courant.",
  },
  {
    id: "n3",
    texte: "J'ai contracté le paludisme et mon état s'est dégradé.",
    bonne: "soutenu",
    pourquoi:
      "« contracter » et « se dégrader » sont des verbes précis, réservés à l'écrit ou à un oral préparé.",
  },
  {
    id: "n4",
    texte: "Le toubib m'a filé des cachets.",
    bonne: "familier",
    pourquoi: "« toubib », « filer » et « cachets » appartiennent tous les trois au familier.",
  },
  {
    id: "n5",
    texte: "Le médecin m'a donné des comprimés.",
    bonne: "courant",
    pourquoi: "Les trois mots familiers sont remplacés par leurs équivalents de tous les jours.",
  },
  {
    id: "n6",
    texte: "Le praticien m'a prescrit un traitement.",
    bonne: "soutenu",
    pourquoi: "« praticien » et « prescrire » sont le vocabulaire exact du monde médical.",
  },
  {
    id: "n7",
    texte: "Ça va pas fort, j'ai la tête qui tourne.",
    bonne: "familier",
    pourquoi:
      "La négation a perdu son « ne », et « la tête qui tourne » est une image de la vie courante.",
  },
  {
    id: "n8",
    texte: "Je ne vais pas très bien, j'ai des vertiges.",
    bonne: "courant",
    pourquoi: "La négation est complète et « vertiges » est le mot ordinaire pour ce malaise.",
  },
  {
    id: "n9",
    texte: "Je ressens un malaise accompagné de vertiges.",
    bonne: "soutenu",
    pourquoi:
      "« ressentir » et « accompagné de » construisent une phrase écrite, celle d'un rapport ou d'un certificat.",
  },
];

export function TrierNiveaux() {
  return (
    <JeuTri
      consigne="Neuf phrases disent trois choses, chacune de trois façons. Range chaque phrase dans son niveau de langue."
      categories={NIVEAUX}
      items={PHRASES_NIVEAU}
      conclusion={
        <>
          Tu viens de le voir trois fois de suite : la même idée se dit dans les trois niveaux. Ce
          n'est donc pas le sujet qui décide du niveau, c'est le vocabulaire et la construction de
          la phrase. Retiens surtout les trios : chopé, attrapé, contracté. Toubib, médecin,
          praticien. Cachets, comprimés, traitement.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Choisir le niveau que la situation demande                       */
/* ------------------------------------------------------------------ */

const SITUATIONS: ReadonlyArray<Question> = [
  {
    id: "s1",
    enonce:
      "Tu écris au proviseur pour demander une autorisation d'absence après une consultation à l'hôpital.",
    options: [
      {
        texte: "Soutenu",
        bonne: true,
        retour:
          "Oui. Une lettre adressée à une autorité se rédige au niveau soutenu, du premier mot à la signature.",
      },
      {
        texte: "Courant",
        bonne: false,
        retour:
          "Le courant passerait à l'oral dans son bureau, mais une lettre officielle demande un cran au dessus.",
      },
      {
        texte: "Familier",
        bonne: false,
        retour: "Jamais dans une lettre administrative. C'est la faute qui se voit en premier.",
      },
    ],
  },
  {
    id: "s2",
    enonce: "Tu racontes à ton petit frère pourquoi il doit dormir sous une moustiquaire.",
    options: [
      {
        texte: "Courant",
        bonne: true,
        retour:
          "Oui. Il doit comprendre tout de suite, donc des mots simples et des phrases courtes.",
      },
      {
        texte: "Soutenu",
        bonne: false,
        retour:
          "Trop recherché pour un enfant. Le soutenu impressionne, mais il n'explique pas mieux.",
      },
      {
        texte: "Familier",
        bonne: false,
        retour:
          "Possible entre vous, mais sur un conseil de santé le courant reste plus clair et plus sérieux.",
      },
    ],
  },
  {
    id: "s3",
    enonce: "Tu expliques au médecin, en consultation, ce que tu ressens depuis trois jours.",
    options: [
      {
        texte: "Courant",
        bonne: true,
        retour:
          "Oui. Le médecin a besoin de mots exacts, pas de belles phrases. Le courant suffit et vaut mieux.",
      },
      {
        texte: "Soutenu",
        bonne: false,
        retour:
          "Tu risques de chercher tes mots et de mal décrire ton mal. La précision prime sur l'élégance.",
      },
      {
        texte: "Familier",
        bonne: false,
        retour:
          "« J'ai chopé un truc » ne dit rien au médecin. Il lui faut le nom de ce que tu sens.",
      },
    ],
  },
  {
    id: "s4",
    enonce: "Tu rédiges l'introduction de ton sujet de type BEPC sur la santé à l'école.",
    options: [
      {
        texte: "Soutenu",
        bonne: true,
        retour:
          "Oui. Une copie d'examen se corrige aussi sur la langue. Le soutenu y est attendu partout.",
      },
      {
        texte: "Courant",
        bonne: false,
        retour:
          "Le courant ne te fera pas perdre le sujet, mais il te coûte des points de langue à chaque paragraphe.",
      },
      {
        texte: "Familier",
        bonne: false,
        retour: "Un seul mot familier dans une copie, et le correcteur le souligne.",
      },
    ],
  },
  {
    id: "s5",
    enonce: "Tu envoies un message à ton camarade pour lui dire que tu seras absent du cours.",
    options: [
      {
        texte: "Familier",
        bonne: true,
        retour:
          "Oui, et c'est le seul cas de la série. Entre camarades, le familier est le niveau naturel.",
      },
      {
        texte: "Courant",
        bonne: false,
        retour:
          "Ce ne serait pas une faute, mais tu passerais pour distant. Le niveau se règle aussi sur la relation.",
      },
      {
        texte: "Soutenu",
        bonne: false,
        retour:
          "Écrire « je me vois contraint de m'absenter » à un ami fera rire. Trop haut est aussi mal réglé que trop bas.",
      },
    ],
  },
];

export function NiveauSituation() {
  return (
    <Qcm
      consigne="Pour chaque situation, choisis le niveau de langue qui convient."
      questions={SITUATIONS}
      conclusion={
        <>
          Le bon niveau ne se choisit pas au hasard, et le plus élevé n'est pas toujours le
          meilleur. Trois questions décident à ta place : à qui je parle, par écrit ou à l'oral,
          dans quelle situation. Un seul des cinq cas appelait le familier, et c'était un message à
          un camarade. Tout le reste de ta vie scolaire se joue en courant ou en soutenu.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Faire monter ou descendre un mot                                 */
/* ------------------------------------------------------------------ */

const TRANSPOSITIONS: ReadonlyArray<Transformation> = [
  {
    id: "t1",
    consigne: "Dans cette phrase, remplace « toubib » par le mot courant.",
    depart: "Le toubib m'a reçu à huit heures.",
    attendues: ["médecin", "le médecin", "docteur", "le docteur"],
    explication:
      "« Toubib » est familier, « médecin » est son équivalent courant. « Docteur » passe aussi, c'est le mot qu'on emploie en s'adressant à lui.",
    aide: "Cherche le mot que tu emploierais devant un adulte que tu ne connais pas.",
  },
  {
    id: "t2",
    consigne: "Remplace « bouffer » par le verbe courant.",
    depart: "Il faut bouffer des fruits tous les jours.",
    attendues: ["manger"],
    explication: "« Bouffer » est franchement familier. Le verbe neutre est « manger ».",
    indices: [
      {
        quand: /se nourrir|s'alimenter/i,
        message: "C'est juste, mais tu es monté au soutenu. Le mot courant est plus simple encore.",
      },
    ],
    aide: "Un verbe de deux syllabes, le premier que tu as appris pour dire cela.",
  },
  {
    id: "t3",
    consigne: "Remplace « fatigué » par un adjectif soutenu.",
    depart: "Après cette marche, je me sens fatigué.",
    attendues: ["épuisé", "exténué", "harassé", "éreinté"],
    explication:
      "« Épuisé », « exténué », « harassé » et « éreinté » disent tous une fatigue forte, dans une langue écrite.",
    indices: [
      {
        quand: /crev|naz|mort/i,
        message:
          "Tu es descendu au familier au lieu de monter. On te demandait le niveau au dessus.",
      },
    ],
    aide: "Pense à un adjectif que tu lirais dans un roman, pas dans une conversation.",
  },
  {
    id: "t4",
    consigne: "Remplace « a attrapé » par un verbe soutenu.",
    depart: "Mon voisin a attrapé une forte fièvre.",
    attendues: ["a contracté", "contracté"],
    explication:
      "« Contracter une maladie » est la tournure exacte de la langue écrite et du vocabulaire médical.",
    aide: "Le verbe commence par « contr » et s'emploie pour une maladie.",
  },
  {
    id: "t5",
    consigne: "Remplace « des cachets » par le mot courant.",
    depart: "Le pharmacien m'a vendu des cachets.",
    attendues: ["des comprimés", "comprimés"],
    explication:
      "« Cachets » est familier, « comprimés » est le mot courant, et c'est aussi celui qui est écrit sur la boîte.",
    aide: "Regarde ce qui est imprimé sur une plaquette de médicaments.",
  },
  {
    id: "t6",
    consigne: "Remplace « ça va pas » par la tournure courante, négation complète.",
    depart: "Ça va pas depuis ce matin.",
    attendues: ["ça ne va pas", "cela ne va pas"],
    explication:
      "Le passage du familier au courant tient ici à un seul mot : le « ne » qui revient. C'est la correction la plus rentable de toutes.",
    indices: [
      {
        quand: /^ça va pas|^ca va pas/i,
        message:
          "Il manque encore le « ne ». C'est exactement lui qui fait la différence de niveau.",
      },
    ],
    aide: "Une négation complète s'écrit en deux morceaux autour du verbe.",
  },
];

export function TraduireNiveau() {
  return (
    <Transformer
      consigne="Fais monter ou descendre chaque phrase d'un niveau. Tu n'écris que le mot ou le groupe demandé."
      items={TRANSPOSITIONS}
      conclusion={
        <>
          Tu as changé de niveau six fois sans jamais changer le sens. C'est tout le travail demandé
          à l'examen : garder ton idée, régler ta langue. Et retiens la plus simple des six
          corrections, celle du « ne » qui revient. Elle ne coûte rien et elle fait passer une
          phrase entière du familier au courant.
        </>
      }
    />
  );
}
