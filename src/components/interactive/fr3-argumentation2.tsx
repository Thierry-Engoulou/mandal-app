import {
  MettreEnOrdre,
  Qcm,
  type ElementOrdre,
  type Question,
} from "./philo-noyau";

/** Français 3ème, chapitre 31 : introduire, conclure, raconter pour argumenter. */

/* ------------------------------------------------------------------ */
/* 1. Monter une introduction                                          */
/* ------------------------------------------------------------------ */

const INTRODUCTION: ReadonlyArray<ElementOrdre> = [
  {
    id: "i1",
    texte:
      "La mairie a distribué le mois dernier plus de deux mille moustiquaires dans les quartiers de la ville.",
    rang: 1,
    pourquoi:
      "C'est le sujet amené. Un fait précis et vérifiable ouvre le devoir. Aucune formule creuse, aucun « depuis la nuit des temps ».",
  },
  {
    id: "i2",
    texte:
      "Une telle distribution suffit elle à protéger une population, ou faut il d'abord changer les habitudes ? Il me semble que le matériel ne vaut rien sans l'habitude qui l'accompagne.",
    rang: 2,
    pourquoi:
      "C'est le sujet posé. La question est reformulée avec tes mots, et ta thèse est annoncée dans la foulée. Le correcteur sait désormais où tu vas.",
  },
  {
    id: "i3",
    texte:
      "Nous verrons d'abord ce que la distribution apporte réellement, puis pourquoi elle échoue sans un travail d'explication.",
    rang: 3,
    pourquoi:
      "C'est le sujet divisé. Deux parties annoncées, dans l'ordre où elles viendront. Rien de plus, rien de moins.",
  },
];

export function MonterIntroduction() {
  return (
    <MettreEnOrdre
      consigne="Voici les trois morceaux d'une introduction, mélangés. Remets les dans l'ordre."
      elements={INTRODUCTION}
      conclusion={
        <>
          Sujet amené, sujet posé, sujet divisé. Trois mouvements, trois ou quatre phrases en tout,
          et l'introduction est faite. Méfie toi surtout des quatre amorces qui coûtent des points
          chaque année : « depuis la nuit des temps », « de nos jours le monde évolue », « l'homme
          est un être social », « tout le monde sait que ». Remplace les par un fait, une
          observation, un chiffre. C'est plus court à écrire et cela rapporte davantage.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Monter une conclusion                                            */
/* ------------------------------------------------------------------ */

const CONCLUSION: ReadonlyArray<ElementOrdre> = [
  {
    id: "c1",
    texte:
      "La distribution met un outil entre les mains des familles, mais nous avons vu que beaucoup de moustiquaires restent pliées faute d'explication.",
    rang: 1,
    pourquoi:
      "C'est le bilan. Deux lignes qui rassemblent ce que les parties ont établi, sans réciter le plan ni annoncer « dans une première partie nous avons vu ».",
  },
  {
    id: "c2",
    texte:
      "Distribuer ne protège donc pas : c'est l'habitude prise chaque soir qui protège.",
    rang: 2,
    pourquoi:
      "C'est la réponse. Nette, en une phrase, à la question posée dans l'introduction. La boucle se ferme, et c'est ce que le correcteur cherche en priorité.",
  },
  {
    id: "c3",
    texte:
      "Reste à savoir qui doit porter cette explication au quotidien : les agents de santé, ou l'école elle même ?",
    rang: 3,
    pourquoi:
      "C'est l'ouverture. Une question voisine et précise, qui prolonge le sujet sans le quitter. Elle doit pouvoir être discutée, sinon elle n'est que décorative.",
  },
];

export function MonterConclusion() {
  return (
    <MettreEnOrdre
      consigne="Même travail pour la conclusion du même devoir. Remets les trois mouvements dans l'ordre."
      elements={CONCLUSION}
      conclusion={
        <>
          Bilan, réponse, ouverture. Deux fautes reviennent sans cesse. La première est de réciter
          le plan au lieu de dire ce qu'il a établi. La seconde est l'ouverture décorative, du
          genre « l'avenir nous le dira », qui ne demande rien à personne. Une bonne ouverture est
          une vraie question, et on doit pouvoir imaginer deux réponses possibles.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Le récit qui argumente                                           */
/* ------------------------------------------------------------------ */

const RECITS: ReadonlyArray<Question> = [
  {
    id: "r1",
    enonce:
      "Tu veux prouver qu'on repousse trop souvent la visite chez le médecin. Quel récit choisis tu ?",
    options: [
      {
        texte:
          "Mon oncle a gardé une douleur au ventre pendant trois semaines. Quand il s'est enfin décidé, l'opération a duré quatre heures au lieu d'une.",
        bonne: true,
        retour:
          "Oui. Le récit est court, il va droit au point, et la dernière phrase porte la preuve. Rien n'y est raconté pour le plaisir.",
      },
      {
        texte:
          "Mon oncle est un homme très gentil, il a trois enfants et il travaille au marché depuis vingt ans. Un jour il a eu mal au ventre.",
        bonne: false,
        retour:
          "Tout le début est du décor. Dans un récit qui argumente, chaque détail doit servir la thèse, sinon il la noie.",
      },
      {
        texte:
          "Beaucoup de gens attendent trop avant de consulter, c'est un fait bien connu de tous.",
        bonne: false,
        retour:
          "Ce n'est pas un récit, c'est une affirmation. Raconter pour argumenter demande une histoire précise, avec quelqu'un et un moment.",
      },
    ],
  },
  {
    id: "r2",
    enonce: "Où doit se placer la phrase qui dit ce que ton récit prouve ?",
    options: [
      {
        texte: "Juste après le récit, pour en tirer la leçon",
        bonne: true,
        retour:
          "Oui. Le récit seul ne prouve rien tant que tu n'as pas dit ce qu'il montre. Cette phrase s'appelle le retour à la thèse.",
      },
      {
        texte: "Nulle part, un bon récit se comprend tout seul",
        bonne: false,
        retour:
          "C'est l'erreur la plus fréquente. Le correcteur ne devine pas ce que tu as voulu prouver, il faut l'écrire.",
      },
      {
        texte: "Au tout début, avant de raconter",
        bonne: false,
        retour:
          "Tu peux annoncer, mais tu dois surtout conclure. Sans la phrase de retour, l'anecdote reste une anecdote.",
      },
    ],
  },
  {
    id: "r3",
    enonce: "Quel temps domine dans un récit inséré au milieu d'un devoir argumentatif ?",
    options: [
      {
        texte: "Le passé composé et l'imparfait",
        bonne: true,
        retour:
          "Oui. L'imparfait plante le décor, le passé composé fait avancer les actions. C'est le couple du récit parlé et écrit d'aujourd'hui.",
      },
      {
        texte: "Le présent de vérité générale",
        bonne: false,
        retour:
          "C'est le temps du reste du devoir, pas du récit. Le changement de temps signale justement au lecteur que tu racontes.",
      },
      {
        texte: "Le passé simple",
        bonne: false,
        retour:
          "Il n'est pas faux, mais il appartient au récit littéraire. Dans un devoir argumentatif il sonne artificiel.",
      },
    ],
  },
  {
    id: "r4",
    enonce: "Quelle longueur donner à ce récit dans un devoir de deux pages ?",
    options: [
      {
        texte: "Cinq à huit lignes, pas davantage",
        bonne: true,
        retour:
          "Oui. Le récit est un argument parmi d'autres, pas le devoir. Au delà, tu quittes l'argumentation pour la narration.",
      },
      {
        texte: "Une page entière, pour qu'il soit vivant",
        bonne: false,
        retour:
          "Tu perdrais le sujet. Les correcteurs signalent chaque année des copies qui racontent bien et n'argumentent plus.",
      },
      {
        texte: "Deux lignes suffisent",
        bonne: false,
        retour:
          "Trop court pour convaincre. Il faut au moins une situation, un fait, et ce qui en découle.",
      },
    ],
  },
];

export function RecitQuiArgumente() {
  return (
    <Qcm
      consigne="Quatre questions sur le récit qui sert une thèse."
      questions={RECITS}
      conclusion={
        <>
          Un récit qui argumente obéit à une règle unique : il doit avoir un point. Choisis une
          histoire précise, coupe tout ce qui ne sert pas la thèse, garde la entre cinq et huit
          lignes, et termine par la phrase qui dit ce qu'elle prouve. Sans cette dernière phrase,
          tu as raconté une histoire et tu n'as rien démontré.
        </>
      }
    />
  );
}
