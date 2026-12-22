import { JeuTri, Qcm, type Categorie, type ItemTri, type Question } from "./philo-noyau";
import { Transformer, type Transformation } from "./fr3-noyau";

/** Français 3ème, chapitre 28 : le mode impératif. */

/* ------------------------------------------------------------------ */
/* 1. Fabriquer la forme                                               */
/* ------------------------------------------------------------------ */

const FORMES: ReadonlyArray<Transformation> = [
  {
    id: "i1",
    consigne: "Mets « tu manges » à l'impératif, deuxième personne du singulier.",
    depart: "Tu manges des fruits.",
    attendues: ["mange", "mange des fruits"],
    explication:
      "Le pronom disparaît, et le verbe en er perd son s à la deuxième personne. On écrit « mange », jamais « manges ».",
    indices: [
      {
        quand: /manges\b/i,
        message: "Tu as gardé le s. Les verbes en er le perdent à l'impératif singulier.",
      },
      { quand: /\btu\b/i, message: "L'impératif n'a pas de pronom sujet. Enlève le « tu »." },
    ],
    aide: "Enlève le pronom, puis enlève le s.",
  },
  {
    id: "i2",
    consigne: "Mets « tu finis » à l'impératif, deuxième personne du singulier.",
    depart: "Tu finis ton traitement.",
    attendues: ["finis", "finis ton traitement"],
    explication:
      "« Finir » est du deuxième groupe, il garde son s. La règle de la perte du s ne concerne que les verbes en er.",
    indices: [
      {
        quand: /^fini$|^fini /i,
        message: "Tu as enlevé le s de trop. « Finir » n'est pas un verbe en er, il garde son s.",
      },
    ],
    aide: "Ce verbe n'est pas du premier groupe, donc rien ne tombe.",
  },
  {
    id: "i3",
    consigne: "Mets « tu vas » à l'impératif, deuxième personne du singulier.",
    depart: "Tu vas à l'hôpital.",
    attendues: ["va", "va à l'hôpital", "va a l'hôpital"],
    explication:
      "« Aller » se comporte comme un verbe en er à l'impératif : « va », sans s. C'est l'irrégulier que tout le monde écrit mal.",
    indices: [
      {
        quand: /^vas\b/i,
        message: "Pas de s ici. Tu ne l'ajouteras que devant « y », dans « vas-y ».",
      },
    ],
    aide: "Deux lettres seulement.",
  },
  {
    id: "i4",
    consigne: "Mets « tu y vas » à l'impératif. Attention à ce que « y » provoque.",
    depart: "Tu y vas maintenant.",
    attendues: ["vas-y", "vas y", "vas-y maintenant"],
    explication:
      "Devant « y » et devant « en », le s revient pour que la liaison se prononce. On écrit « vas-y », « manges-en », « parles-en ».",
    indices: [
      {
        quand: /^va-y|^va y/i,
        message: "Sans le s, la liaison ne se prononce pas. Devant « y », le s revient.",
      },
    ],
    aide: "Le s revient, et un trait d'union relie le verbe au pronom.",
  },
  {
    id: "i5",
    consigne: "Mets « tu es prudent » à l'impératif, deuxième personne du singulier.",
    depart: "Tu es prudent avec ce médicament.",
    attendues: ["sois", "sois prudent", "sois prudent avec ce médicament"],
    explication:
      "« Être » prend ses formes du subjonctif : sois, soyons, soyez. Aucune ne ressemble à l'indicatif.",
    indices: [
      {
        quand: /^es\b|^est\b/i,
        message:
          "Ce sont les formes de l'indicatif. L'impératif d'être se construit sur le subjonctif.",
      },
    ],
    aide: "Quatre lettres, et cela commence par un s.",
  },
  {
    id: "i6",
    consigne: "Mets « tu as du courage » à l'impératif, deuxième personne du singulier.",
    depart: "Tu as du courage.",
    attendues: ["aie", "aie du courage"],
    explication:
      "« Avoir » suit la même logique qu'« être » : aie, ayons, ayez. Sans s, et pris au subjonctif.",
    indices: [
      { quand: /^ai\b/i, message: "Il manque le e final. On écrit « aie »." },
      { quand: /^as\b/i, message: "C'est l'indicatif. L'impératif d'avoir est « aie »." },
    ],
    aide: "Trois lettres, et le s n'y est pas.",
  },
  {
    id: "i7",
    consigne: "Mets « nous prenons » à l'impératif, première personne du pluriel.",
    depart: "Nous prenons rendez vous.",
    attendues: ["prenons", "prenons rendez vous", "prenons rendez-vous"],
    explication:
      "L'impératif n'a que trois personnes : tu, nous, vous. Au nous, la forme est celle de l'indicatif, moins le pronom.",
    aide: "Garde le verbe tel quel et retire le pronom.",
  },
  {
    id: "i8",
    consigne: "Mets « vous savez » à l'impératif, deuxième personne du pluriel.",
    depart: "Vous savez attendre.",
    attendues: ["sachez", "sachez attendre"],
    explication:
      "« Savoir » est le quatrième irrégulier : sache, sachons, sachez. Avec « être », « avoir » et « vouloir », ils sont quatre, et c'est tout.",
    indices: [
      {
        quand: /^savez\b/i,
        message: "C'est l'indicatif. L'impératif de savoir se forme sur « sach ».",
      },
    ],
    aide: "Le verbe change de radical et devient « sach ».",
  },
];

export function FormerImperatif() {
  return (
    <Transformer
      consigne="Mets chaque phrase à l'impératif. Tu écris le verbe, et le complément si tu veux."
      items={FORMES}
      conclusion={
        <>
          Trois personnes seulement, aucun pronom sujet, et deux règles à retenir. Les verbes en er
          perdent leur s au singulier, sauf devant « y » et « en » où il revient. Et quatre verbes
          se construisent à part : être, avoir, savoir, vouloir. Tout le reste se contente de
          l'indicatif présent moins le pronom.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Où se placent les pronoms                                        */
/* ------------------------------------------------------------------ */

const PRONOMS: ReadonlyArray<Question> = [
  {
    id: "pr1",
    enonce: "À l'impératif affirmatif, où se place le pronom complément ?",
    options: [
      {
        texte: "Après le verbe, relié par un trait d'union",
        bonne: true,
        retour:
          "Oui. « Prends-le », « donne-moi », « lave-toi ». Le trait d'union est obligatoire.",
      },
      {
        texte: "Avant le verbe, comme dans une phrase ordinaire",
        bonne: false,
        retour:
          "C'est justement la différence. « Tu le prends » devient « prends-le » : le pronom passe derrière.",
      },
    ],
  },
  {
    id: "pr2",
    enonce: "« Tu te reposes. » Mets cette phrase à l'impératif affirmatif.",
    options: [
      {
        texte: "Repose-toi",
        bonne: true,
        retour:
          "Oui, et note le changement : « te » devient « toi » quand il passe derrière le verbe.",
      },
      {
        texte: "Repose-te",
        bonne: false,
        retour:
          "Derrière le verbe, « me » devient « moi » et « te » devient « toi ». C'est la forme tonique.",
      },
      {
        texte: "Te repose",
        bonne: false,
        retour: "Le pronom doit passer derrière, avec un trait d'union.",
      },
    ],
  },
  {
    id: "pr3",
    enonce: "« Tu me donnes l'ordonnance. » À l'impératif affirmatif ?",
    options: [
      {
        texte: "Donne-moi l'ordonnance",
        bonne: true,
        retour: "Oui. Derrière le verbe, « me » devient « moi ».",
      },
      {
        texte: "Donne-me l'ordonnance",
        bonne: false,
        retour: "« Me » n'existe pas derrière le verbe. Il devient « moi ».",
      },
    ],
  },
  {
    id: "pr4",
    enonce: "Maintenant à la forme négative : « ne te repose pas » ou « ne repose-toi pas » ?",
    options: [
      {
        texte: "Ne te repose pas",
        bonne: true,
        retour:
          "Oui. La négation renvoie le pronom devant le verbe, et il reprend sa forme ordinaire : « te », pas « toi ».",
      },
      {
        texte: "Ne repose-toi pas",
        bonne: false,
        retour:
          "C'est l'erreur la plus fréquente du chapitre. Dès que « ne » apparaît, le pronom repasse devant et le trait d'union disparaît.",
      },
    ],
  },
  {
    id: "pr5",
    enonce: "« Donne-moi l'ordonnance » à la forme négative ?",
    options: [
      {
        texte: "Ne me donne pas l'ordonnance",
        bonne: true,
        retour:
          "Oui, et trois choses ont bougé d'un coup : le pronom repasse devant, il redevient « me », et le trait d'union tombe.",
      },
      {
        texte: "Ne donne-moi pas l'ordonnance",
        bonne: false,
        retour:
          "Le pronom est resté derrière. À la forme négative il revient toujours devant le verbe.",
      },
      {
        texte: "Ne moi donne pas l'ordonnance",
        bonne: false,
        retour:
          "La place est bonne mais la forme ne l'est pas. Devant le verbe on écrit « me », la forme tonique « moi » ne sert que derrière.",
      },
    ],
  },
  {
    id: "pr6",
    enonce: "Dans « ne les laisse pas traîner », combien de traits d'union faut il ?",
    options: [
      {
        texte: "Aucun",
        bonne: true,
        retour:
          "Oui. Phrase négative, donc pronom devant, donc pas de trait d'union. Il n'apparaît qu'à l'affirmatif.",
      },
      {
        texte: "Un, entre « ne » et « les »",
        bonne: false,
        retour:
          "Le trait d'union ne relie jamais la négation au pronom. Il ne sert qu'à accrocher un pronom derrière le verbe.",
      },
    ],
  },
];

export function PronomsImperatif() {
  return (
    <Qcm
      consigne="Six questions sur la place des pronoms. Tout se joue entre l'affirmatif et le négatif."
      questions={PRONOMS}
      conclusion={
        <>
          Une seule chose à retenir, et elle vaut pour tous les pronoms. À l'affirmatif, le pronom
          passe derrière le verbe, avec un trait d'union, et « me » et « te » deviennent « moi » et
          « toi ». À la négative, il repasse devant, il reprend sa forme ordinaire, et le trait
          d'union disparaît. Les copies perdent des points sur « ne repose-toi pas » plus que sur
          toute autre forme du chapitre.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Passer de l'affirmatif au négatif                                */
/* ------------------------------------------------------------------ */

const NEGATIONS: ReadonlyArray<Transformation> = [
  {
    id: "n1",
    consigne: "Mets à la forme négative.",
    depart: "Bois cette eau.",
    attendues: ["ne bois pas cette eau", "ne bois pas cette eau."],
    explication:
      "Rien de compliqué ici : aucun pronom, donc la négation vient simplement entourer le verbe.",
    indices: [
      {
        quand: /^bois pas/i,
        message: "Il manque le « ne ». Une négation s'écrit toujours en deux morceaux.",
      },
    ],
    aide: "Deux mots à placer autour du verbe.",
  },
  {
    id: "n2",
    consigne: "Mets à la forme négative. Attention au pronom.",
    depart: "Lave-toi les mains.",
    attendues: ["ne te lave pas les mains", "ne te lave pas les mains."],
    explication:
      "Trois changements d'un coup : le pronom passe devant, « toi » redevient « te », et le trait d'union disparaît.",
    indices: [
      {
        quand: /lave-toi|lave toi/i,
        message: "Le pronom est resté derrière. À la négative il revient devant le verbe.",
      },
      {
        quand: /ne toi lave/i,
        message: "La place est bonne, mais devant le verbe on écrit « te ».",
      },
    ],
    aide: "Commence par « ne te ».",
  },
  {
    id: "n3",
    consigne: "Mets à la forme négative.",
    depart: "Donne-moi ce comprimé.",
    attendues: ["ne me donne pas ce comprimé", "ne me donne pas ce comprimé."],
    explication:
      "Même mouvement : « moi » redevient « me », il repasse devant, le trait d'union tombe.",
    indices: [
      {
        quand: /moi/i,
        message: "« Moi » ne s'emploie que derrière le verbe. Devant, c'est « me ».",
      },
    ],
    aide: "Commence par « ne me ».",
  },
  {
    id: "n4",
    consigne: "Mets à la forme négative.",
    depart: "Prends-en deux par jour.",
    attendues: ["n'en prends pas deux par jour", "n'en prends pas deux par jour."],
    explication:
      "« En » repasse devant lui aussi, et « ne » s'élide en « n' » devant la voyelle. Deux règles dans la même phrase.",
    indices: [
      { quand: /ne en/i, message: "« Ne » s'élide devant une voyelle. On écrit « n'en »." },
      { quand: /prends-en|prends en/i, message: "Le pronom « en » doit repasser devant le verbe." },
    ],
    aide: "Commence par « n'en ».",
  },
  {
    id: "n5",
    consigne: "Mets à la forme négative.",
    depart: "Vas-y maintenant.",
    attendues: ["n'y va pas maintenant", "n'y va pas maintenant."],
    explication:
      "Le plus complet de la série. « Y » repasse devant, « ne » s'élide, et le s de « vas » disparaît puisqu'il n'était là que pour la liaison avec « y ».",
    indices: [
      {
        quand: /n'y vas pas|ny vas pas/i,
        message:
          "Le s n'avait de raison d'être que collé à « y ». Devant, le verbe redevient « va ».",
      },
    ],
    aide: "Trois choses changent, dont le s du verbe.",
  },
];

export function ImperatifNegatif() {
  return (
    <Transformer
      consigne="Passe chaque ordre à la forme négative. Écris la phrase entière."
      items={NEGATIONS}
      conclusion={
        <>
          La dernière phrase résume tout le chapitre. « Vas-y » devient « n'y va pas » : le pronom
          change de côté, le trait d'union s'efface, « ne » s'élide, et le s s'en va avec la liaison
          qu'il servait. Quand tu écris une consigne de santé à la forme négative, relis toujours la
          place du pronom. C'est là que les copies se trahissent.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 4. Ce que l'impératif veut dire                                     */
/* ------------------------------------------------------------------ */

const VALEURS: ReadonlyArray<Categorie> = [
  { value: "ordre", label: "Ordre", aide: "Celui qui parle a autorité. On n'a pas le choix." },
  {
    value: "conseil",
    label: "Conseil",
    aide: "On peut suivre ou non. Celui qui parle veut ton bien.",
  },
  {
    value: "interdiction",
    label: "Interdiction",
    aide: "Un ordre à la forme négative. Ne fais pas.",
  },
  {
    value: "priere",
    label: "Prière",
    aide: "Celui qui parle demande une faveur, souvent avec « s'il te plaît ».",
  },
];

const EMPLOIS: ReadonlyArray<ItemTri> = [
  {
    id: "v1",
    texte: "« Sortez immédiatement de cette salle. » (un surveillant à un élève)",
    bonne: "ordre",
    pourquoi: "Autorité, et aucun choix laissé. « Immédiatement » achève de le prouver.",
  },
  {
    id: "v2",
    texte: "« Prenez un comprimé matin et soir. » (sur une ordonnance)",
    bonne: "ordre",
    pourquoi:
      "Une posologie n'est pas un conseil. Le médecin prescrit, et s'écarter du dosage est dangereux.",
  },
  {
    id: "v3",
    texte: "« Repose toi un peu, tu travailles trop. » (un ami)",
    bonne: "conseil",
    pourquoi: "Aucune autorité, et tu restes libre. C'est l'intérêt de l'autre qui parle.",
  },
  {
    id: "v4",
    texte: "« Bois beaucoup d'eau pendant la saison sèche. » (une affiche de prévention)",
    bonne: "conseil",
    pourquoi:
      "La prévention conseille, elle ne commande pas. Personne ne sera sanctionné s'il boit peu.",
  },
  {
    id: "v5",
    texte: "« Ne laisse pas d'eau stagnante derrière la maison. »",
    bonne: "interdiction",
    pourquoi:
      "Un impératif à la forme négative. C'est la forme que prennent toutes les interdictions.",
  },
  {
    id: "v6",
    texte: "« N'automédiquez jamais un enfant. »",
    bonne: "interdiction",
    pourquoi: "Négation plus « jamais ». L'interdiction est aussi nette qu'on puisse l'écrire.",
  },
  {
    id: "v7",
    texte: "« Aide moi à porter ce seau, s'il te plaît. »",
    bonne: "priere",
    pourquoi:
      "« S'il te plaît » change tout. Celui qui parle n'a aucune autorité, il demande un service.",
  },
  {
    id: "v8",
    texte: "« Pardonne moi, je ne savais pas que tu étais malade. »",
    bonne: "priere",
    pourquoi:
      "On demande quelque chose qu'on ne peut pas exiger. L'impératif sert ici à solliciter, pas à commander.",
  },
];

export function ValeursImperatif() {
  return (
    <JeuTri
      consigne="Même mode, quatre valeurs très différentes. Range chaque phrase selon ce qu'elle fait vraiment."
      categories={VALEURS}
      items={EMPLOIS}
      conclusion={
        <>
          Au BEPC, la question ne s'arrête jamais au mode. Après « à quel mode est ce verbe », la
          suite tombe presque toujours : quelle est sa valeur. Pour y répondre, pose toi deux
          questions. Celui qui parle a t il autorité sur l'autre, et l'autre a t il le choix. Si
          autorité et aucun choix, c'est un ordre. Si aucune autorité et choix entier, c'est un
          conseil ou une prière. Et dès que la phrase est à la forme négative, le mot à écrire est
          interdiction.
        </>
      }
    />
  );
}
