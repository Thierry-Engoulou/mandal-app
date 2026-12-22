import {
  JeuTri,
  MettreEnOrdre,
  Qcm,
  type Categorie,
  type ElementOrdre,
  type ItemTri,
  type Question,
} from "./philo-noyau";

/** Français 3ème, chapitre 32 : commenter une image, introduire une citation, tenir une minute à l'oral. */

/* ------------------------------------------------------------------ */
/* 1. Les quatre étapes du commentaire d'image                         */
/* ------------------------------------------------------------------ */

const ETAPES_IMAGE: ReadonlyArray<Categorie> = [
  {
    value: "identifier",
    label: "1. Identifier",
    aide: "Quelle sorte d'image, faite par qui, pour qui.",
  },
  {
    value: "decrire",
    label: "2. Décrire",
    aide: "Ce que l'œil voit, du premier plan vers le fond. Sans interpréter.",
  },
  {
    value: "analyser",
    label: "3. Analyser",
    aide: "Les choix du créateur : place, taille, oppositions.",
  },
  {
    value: "interpreter",
    label: "4. Interpréter",
    aide: "Ce que l'image veut me faire penser, ressentir ou faire.",
  },
];

const PHRASES_IMAGE: ReadonlyArray<ItemTri> = [
  {
    id: "im1",
    texte:
      "« Il s'agit d'une affiche de prévention éditée par le ministère de la Santé publique. »",
    bonne: "identifier",
    pourquoi: "La nature de l'image et son auteur. Une phrase, et on passe à la suite.",
  },
  {
    id: "im2",
    texte: "« Au premier plan, une mère borde un enfant sous une moustiquaire bleue. »",
    bonne: "decrire",
    pourquoi:
      "On dit ce qu'on voit, en commençant par le premier plan. Aucun jugement, aucune intention prêtée.",
  },
  {
    id: "im3",
    texte: "« À l'arrière plan, la pièce est sombre et l'on devine une fenêtre ouverte. »",
    bonne: "decrire",
    pourquoi:
      "Toujours de la description, et elle suit le bon trajet : du premier plan vers l'arrière plan.",
  },
  {
    id: "im4",
    texte: "« Le regard est attiré d'abord par la moustiquaire, seule tache claire de l'image. »",
    bonne: "analyser",
    pourquoi: "On explique où va l'œil et pourquoi. C'est un choix du créateur, donc de l'analyse.",
  },
  {
    id: "im5",
    texte:
      "« L'opposition entre la pièce sombre et le tissu clair structure toute la composition. »",
    bonne: "analyser",
    pourquoi: "Une opposition clair et sombre relevée comme procédé. Analyse, pas description.",
  },
  {
    id: "im6",
    texte: "« L'enfant occupe le centre exact de l'affiche, et il est le plus grand élément. »",
    bonne: "analyser",
    pourquoi:
      "La place et la taille sont des décisions, pas des hasards. Les nommer, c'est analyser.",
  },
  {
    id: "im7",
    texte:
      "« L'affiche veut convaincre les parents que protéger un enfant est un geste de tendresse. »",
    bonne: "interpreter",
    pourquoi: "On dit enfin ce que l'image cherche à produire. C'est le but de tout le parcours.",
  },
  {
    id: "im8",
    texte: "« La fenêtre ouverte rappelle au spectateur que le danger entre par là. »",
    bonne: "interpreter",
    pourquoi:
      "Une interprétation, et elle est solide parce qu'elle s'appuie sur un détail relevé à l'étape de description.",
  },
];

export function LireImage() {
  return (
    <JeuTri
      consigne="Huit phrases d'un même commentaire d'affiche. Range chacune dans l'étape à laquelle elle appartient."
      categories={ETAPES_IMAGE}
      items={PHRASES_IMAGE}
      conclusion={
        <>
          Identifier, décrire, analyser, interpréter, et toujours dans cet ordre. L'erreur qui coûte
          le plus de points est d'interpréter dès la première phrase, avant d'avoir décrit. Un jury
          entend alors des affirmations sans preuve. Chaque chose que tu avances à l'étape quatre
          doit s'appuyer sur un détail que tu as relevé à l'étape deux.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Introduire une citation                                          */
/* ------------------------------------------------------------------ */

const CITATIONS: ReadonlyArray<Question> = [
  {
    id: "ci1",
    enonce: "Laquelle de ces introductions de citation est correcte ?",
    options: [
      {
        texte:
          "L'auteur insiste sur la responsabilité collective : « chacun protège d'abord ses voisins » (ligne 14).",
        bonne: true,
        retour:
          "Oui. Une phrase à toi, deux points, la citation entre guillemets, la ligne. Les quatre éléments sont là.",
      },
      {
        texte: "« Chacun protège d'abord ses voisins » (ligne 14).",
        bonne: false,
        retour:
          "La citation est posée toute seule, sans rien qui l'amène. Le lecteur ne sait pas pourquoi elle arrive.",
      },
      {
        texte: "L'auteur dit que « chacun protège d'abord ses voisins » ce qui est vrai.",
        bonne: false,
        retour:
          "Il manque la référence à la ligne, et « ce qui est vrai » n'explique rien. Après la citation, il faut dire ce qu'elle prouve.",
      },
    ],
  },
  {
    id: "ci2",
    enonce: "Tu dois couper le milieu d'une citation trop longue. Comment le signales tu ?",
    options: [
      {
        texte: "Par trois points entre crochets",
        bonne: true,
        retour:
          "Oui, et c'est obligatoire. Couper sans le dire revient à faire dire au texte ce qu'il n'a pas dit.",
      },
      {
        texte: "Par trois points simples, sans crochets",
        bonne: false,
        retour:
          "Le lecteur croirait alors que les points appartiennent au texte d'origine. Les crochets montrent que la coupe vient de toi.",
      },
      {
        texte: "On ne coupe jamais une citation",
        bonne: false,
        retour:
          "On le fait souvent, et c'est permis. Ce qui est interdit, c'est de couper sans le signaler.",
      },
    ],
  },
  {
    id: "ci3",
    enonce: "À l'oral, comment fait on entendre les guillemets ?",
    options: [
      {
        texte: "Par une courte pause avant et après, et en annonçant l'auteur",
        bonne: true,
        retour:
          "Oui. « Comme l'écrit l'auteur, et je cite », puis la pause. Le jury entend alors où commence et où finit la citation.",
      },
      {
        texte: "En dessinant les guillemets avec les doigts",
        bonne: false,
        retour: "Ce geste passe mal devant un jury. La voix suffit, et elle fait plus sérieux.",
      },
      {
        texte: "En lisant plus vite pour montrer que ce n'est pas de toi",
        bonne: false,
        retour:
          "Accélérer rend la citation incompréhensible. C'est au contraire le moment de ralentir.",
      },
    ],
  },
  {
    id: "ci4",
    enonce: "Que doit on faire immédiatement après avoir cité ?",
    options: [
      {
        texte: "Expliquer ce que la citation prouve",
        bonne: true,
        retour:
          "Oui. Une citation ne parle jamais toute seule. Celui qui cite sans commenter n'a fait que recopier.",
      },
      {
        texte: "Enchaîner sur la citation suivante",
        bonne: false,
        retour:
          "Deux citations collées ne valent pas mieux qu'une seule. C'est ton explication qui rapporte les points.",
      },
      {
        texte: "Changer de paragraphe",
        bonne: false,
        retour:
          "Tu laisserais la preuve sans démonstration. Reste dans le paragraphe et dis ce que tu voulais montrer.",
      },
    ],
  },
];

export function IntroduireCitation() {
  return (
    <Qcm
      consigne="Quatre questions sur l'art de citer, à l'écrit comme à l'oral."
      questions={CITATIONS}
      conclusion={
        <>
          Une citation bien employée tient en quatre temps : une phrase à toi qui l'annonce, les
          guillemets, la référence à la ligne, et surtout l'explication qui suit. Ce quatrième temps
          est celui que l'on oublie, et c'est celui qui rapporte. Retiens la formule : je cite, puis
          je dis ce que ma citation prouve.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Tenir une minute devant un jury                                  */
/* ------------------------------------------------------------------ */

const MINUTE: ReadonlyArray<ElementOrdre> = [
  {
    id: "mi1",
    texte:
      "Je salue, je me présente et j'annonce en une phrase ce dont je vais parler. (dix secondes)",
    rang: 1,
    pourquoi:
      "Le jury se fait une idée dans les premières secondes. Une entrée nette vaut mieux qu'un long préambule.",
  },
  {
    id: "mi2",
    texte: "J'annonce les deux points que je vais développer. (dix secondes)",
    rang: 2,
    pourquoi:
      "Annoncer son plan rassure le jury et te rassure aussi. Tu sais où tu vas, et il le sait avec toi.",
  },
  {
    id: "mi3",
    texte: "Je développe mon premier point, avec un exemple précis. (vingt secondes)",
    rang: 3,
    pourquoi:
      "Un point sans exemple reste une affirmation. L'exemple est ce que le jury retiendra de toi.",
  },
  {
    id: "mi4",
    texte: "Je développe mon second point, avec une citation que j'ai préparée. (quinze secondes)",
    rang: 4,
    pourquoi:
      "La citation préparée montre que tu as travaillé le texte. Annonce la, puis explique la, comme à l'écrit.",
  },
  {
    id: "mi5",
    texte: "Je conclus en répondant à la question posée au départ. (cinq secondes)",
    rang: 5,
    pourquoi:
      "La boucle se ferme, exactement comme dans une conclusion écrite. Une phrase suffit, et elle doit être nette.",
  },
];

export function MinuteDevantJury() {
  return (
    <MettreEnOrdre
      consigne="Remets dans l'ordre les cinq moments d'une intervention d'une minute, et note le temps donné à chacun."
      elements={MINUTE}
      conclusion={
        <>
          Soixante secondes, cinq moments, et presque tout le temps donné au développement. Ce qui
          se joue avant et après tient en vingt secondes au total, alors inutile de soigner une
          longue entrée en matière. Entraîne toi une fois montre en main : la plupart des élèves
          découvrent qu'une minute est bien plus longue qu'ils ne le croyaient, et qu'ils ont le
          temps de respirer.
        </>
      }
    />
  );
}
