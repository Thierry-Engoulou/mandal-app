import {
  JeuTri,
  MettreEnOrdre,
  Qcm,
  type Categorie,
  type ElementOrdre,
  type ItemTri,
  type Question,
} from "./philo-noyau";

/** Français 3ème, chapitre 26 : les figures de style. */

/* ------------------------------------------------------------------ */
/* 1. Ranger chaque figure dans sa famille                             */
/* ------------------------------------------------------------------ */

const FAMILLES: ReadonlyArray<Categorie> = [
  { value: "analogie", label: "Analogie", aide: "On rapproche deux réalités." },
  { value: "insistance", label: "Insistance", aide: "On amplifie, on répète." },
  { value: "attenuation", label: "Atténuation", aide: "On adoucit, on dit moins." },
  { value: "opposition", label: "Opposition", aide: "On rapproche deux contraires." },
];

const FIGURES: ReadonlyArray<ItemTri> = [
  {
    id: "f1",
    texte: "La comparaison",
    bonne: "analogie",
    pourquoi: "Elle rapproche deux réalités, et elle le dit avec un outil : comme, tel, pareil à.",
  },
  {
    id: "f2",
    texte: "La métaphore",
    bonne: "analogie",
    pourquoi: "Même rapprochement que la comparaison, mais l'outil a disparu.",
  },
  {
    id: "f3",
    texte: "La personnification",
    bonne: "analogie",
    pourquoi: "Elle rapproche une chose et un être vivant, en prêtant à la chose nos gestes.",
  },
  {
    id: "f4",
    texte: "L'hyperbole",
    bonne: "insistance",
    pourquoi: "Elle grossit volontairement, comme dans « je meurs de faim ».",
  },
  {
    id: "f5",
    texte: "L'anaphore",
    bonne: "insistance",
    pourquoi: "Elle répète le même mot en début de phrase ou de vers, pour marteler.",
  },
  {
    id: "f6",
    texte: "La gradation",
    bonne: "insistance",
    pourquoi: "Elle monte d'un cran à chaque mot : il court, il vole, il disparaît.",
  },
  {
    id: "f7",
    texte: "L'accumulation",
    bonne: "insistance",
    pourquoi: "Elle entasse les termes pour donner une impression de masse.",
  },
  {
    id: "f8",
    texte: "L'euphémisme",
    bonne: "attenuation",
    pourquoi: "Il remplace un mot dur par un mot doux : « il nous a quittés ».",
  },
  {
    id: "f9",
    texte: "La litote",
    bonne: "attenuation",
    pourquoi:
      "Elle dit moins pour faire entendre plus : « ce n'est pas mauvais » veut dire que c'est très bon.",
  },
  {
    id: "f10",
    texte: "L'antithèse",
    bonne: "opposition",
    pourquoi: "Elle place deux idées contraires l'une en face de l'autre dans la phrase.",
  },
  {
    id: "f11",
    texte: "L'oxymore",
    bonne: "opposition",
    pourquoi: "Il colle les deux contraires l'un contre l'autre : « une obscure clarté ».",
  },
  {
    id: "f12",
    texte: "L'ironie",
    bonne: "opposition",
    pourquoi:
      "Elle oppose ce qui est dit à ce qui est pensé. Le contraire est caché sous les mots.",
  },
];

export function FamillesFigures() {
  return (
    <JeuTri
      consigne="Range chacune de ces douze figures dans sa famille. Si tu hésites, lis l'aide de la famille avant de choisir."
      categories={FAMILLES}
      items={FIGURES}
      conclusion={
        <>
          Douze figures, quatre familles, et une seule question pour trancher : qu'est ce que
          l'auteur fait là ? Il rapproche deux réalités, il en rajoute, il adoucit, ou il met deux
          contraires face à face. Le jour de l'examen tu ne retrouveras peut être pas le nom exact
          de la figure, mais tu retrouveras toujours sa famille, et c'est déjà la moitié des points.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Nommer la figure dans une phrase                                 */
/* ------------------------------------------------------------------ */

const A_NOMMER: ReadonlyArray<Question> = [
  {
    id: "q1",
    enonce: "« Le paludisme est un voleur qui entre la nuit. »",
    options: [
      {
        texte: "Métaphore",
        bonne: true,
        retour:
          "Oui. La maladie est appelée voleur sans aucun outil de comparaison. Retire le mot « comme » du test : il n'y en a pas, donc métaphore.",
      },
      {
        texte: "Comparaison",
        bonne: false,
        retour:
          "Il manque l'outil. Pour une comparaison il faudrait lire « comme un voleur ». Ici le rapprochement est direct.",
      },
      {
        texte: "Personnification",
        bonne: false,
        retour:
          "Elle est bien là en arrière plan, puisque la maladie entre comme un être vivant. Mais la figure principale est le rapprochement maladie et voleur, sans outil.",
      },
    ],
  },
  {
    id: "q2",
    enonce: "« La fièvre montait comme une marée. »",
    options: [
      {
        texte: "Comparaison",
        bonne: true,
        retour:
          "Oui, et l'outil est visible : « comme ». C'est le seul détail qui la sépare de la métaphore.",
      },
      {
        texte: "Métaphore",
        bonne: false,
        retour:
          "Le mot « comme » est écrit noir sur blanc. Dès qu'un outil apparaît, ce n'est plus une métaphore.",
      },
      {
        texte: "Hyperbole",
        bonne: false,
        retour:
          "Rien n'est exagéré ici, on rapproche seulement deux mouvements qui montent. Famille analogie.",
      },
    ],
  },
  {
    id: "q3",
    enonce: "« Je suis mort de fatigue, je n'en peux plus, je vais m'effondrer. »",
    options: [
      {
        texte: "Hyperbole",
        bonne: true,
        retour:
          "Oui. Personne ne meurt ni ne s'effondre vraiment. On grossit pour se faire entendre.",
      },
      {
        texte: "Litote",
        bonne: false,
        retour: "C'est l'inverse exact. La litote dit moins, l'hyperbole en rajoute.",
      },
      {
        texte: "Euphémisme",
        bonne: false,
        retour: "L'euphémisme adoucit. Ici rien n'est adouci, tout est amplifié.",
      },
    ],
  },
  {
    id: "q4",
    enonce: "« Il nous a quittés mardi dernier. »",
    options: [
      {
        texte: "Euphémisme",
        bonne: true,
        retour:
          "Oui. Le mot « mourir » est remplacé par un mot doux. C'est la figure de la politesse et du deuil.",
      },
      {
        texte: "Litote",
        bonne: false,
        retour:
          "Elles sont voisines, mais la litote garde le mot et le nie : « ce n'est pas bon ». Ici le mot dur est remplacé.",
      },
      {
        texte: "Métaphore",
        bonne: false,
        retour: "Rien n'est rapproché de rien. On adoucit, donc famille atténuation.",
      },
    ],
  },
  {
    id: "q5",
    enonce: "« Cette eau n'est pas très propre. »",
    options: [
      {
        texte: "Litote",
        bonne: true,
        retour:
          "Oui. On dit moins pour faire entendre plus : l'eau est sale, et tout le monde le comprend.",
      },
      {
        texte: "Euphémisme",
        bonne: false,
        retour:
          "Proche, mais l'euphémisme change le mot. Ici le mot « propre » reste, c'est la négation qui travaille.",
      },
      {
        texte: "Antithèse",
        bonne: false,
        retour: "Il faudrait deux idées contraires côte à côte. Il n'y en a qu'une, atténuée.",
      },
    ],
  },
  {
    id: "q6",
    enonce: "« Soigner coûte cher, ne pas se soigner coûte plus cher encore. »",
    options: [
      {
        texte: "Antithèse",
        bonne: true,
        retour:
          "Oui. Soigner et ne pas se soigner sont placés face à face dans la même phrase. C'est l'opposition même.",
      },
      {
        texte: "Oxymore",
        bonne: false,
        retour:
          "L'oxymore colle les contraires en deux mots voisins, comme « obscure clarté ». Ici ils occupent chacun leur moitié de phrase.",
      },
      {
        texte: "Gradation",
        bonne: false,
        retour:
          "Il y a bien une montée avec « plus cher encore », mais la figure qui structure la phrase est l'opposition.",
      },
    ],
  },
  {
    id: "q7",
    enonce: "« Une douleur douce, presque amicale, s'installa dans son bras. »",
    options: [
      {
        texte: "Oxymore",
        bonne: true,
        retour:
          "Oui. « Douleur » et « douce » se contredisent et sont collés l'un à l'autre. Deux mots, deux contraires.",
      },
      {
        texte: "Antithèse",
        bonne: false,
        retour:
          "L'antithèse étale l'opposition sur la phrase. Ici tout tient dans le groupe « douleur douce ».",
      },
      {
        texte: "Personnification",
        bonne: false,
        retour:
          "« Amicale » et « s'installa » la font exister, c'est vrai. Mais la figure que le correcteur attend est le choc des deux premiers mots.",
      },
    ],
  },
  {
    id: "q8",
    enonce:
      "« Il faut se laver les mains. Se laver les mains avant de manger. Se laver les mains en rentrant. »",
    options: [
      {
        texte: "Anaphore",
        bonne: true,
        retour:
          "Oui. Le même groupe ouvre les trois phrases. C'est la figure du slogan et du discours.",
      },
      {
        texte: "Accumulation",
        bonne: false,
        retour:
          "L'accumulation entasse des termes différents. Ici c'est le même groupe qui revient, en tête à chaque fois.",
      },
      {
        texte: "Gradation",
        bonne: false,
        retour:
          "La gradation monte d'un cran à chaque terme. Ici rien ne monte, tout se répète à l'identique.",
      },
    ],
  },
];

export function NommerFigure() {
  return (
    <Qcm
      consigne="Nomme la figure de style employée dans chaque phrase."
      questions={A_NOMMER}
      conclusion={
        <>
          Deux pièges reviennent sans cesse, et les voici réglés. Comparaison et métaphore se
          séparent sur un seul détail : l'outil est il écrit, oui ou non. Litote et euphémisme se
          séparent de même : le mot dur est il gardé puis nié, ou remplacé par un mot doux. Avec ces
          deux tests tu tombes juste dans la grande majorité des cas.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. Le moule de réponse en quatre mouvements                         */
/* ------------------------------------------------------------------ */

const MOUVEMENTS: ReadonlyArray<ElementOrdre> = [
  {
    id: "m1",
    texte: "L'auteur emploie une métaphore.",
    rang: 1,
    pourquoi:
      "On nomme d'abord. Le correcteur doit voir tout de suite que tu reconnais la figure, c'est le premier point de la question.",
  },
  {
    id: "m2",
    texte: "« Le paludisme est un voleur qui entre la nuit » (ligne 12).",
    rang: 2,
    pourquoi:
      "On cite ensuite, entre guillemets, avec la ligne. Une réponse sans citation perd la moitié de ses points, même quand la figure est bien nommée.",
  },
  {
    id: "m3",
    texte:
      "La maladie est rapprochée d'un voleur, sans aucun outil de comparaison : le rapprochement est direct.",
    rang: 3,
    pourquoi:
      "On explique comment la figure fonctionne. C'est ce mouvement qui prouve que tu as compris, et non seulement appris un nom.",
  },
  {
    id: "m4",
    texte:
      "Le lecteur ressent alors la maladie comme une menace qui s'introduit en cachette, et il comprend qu'il faut s'en protéger avant qu'elle n'entre.",
    rang: 4,
    pourquoi:
      "On termine par l'effet produit sur le lecteur. C'est le mouvement que les élèves oublient, et c'est celui qui rapporte le plus.",
  },
];

export function EffetFigure() {
  return (
    <MettreEnOrdre
      consigne="Remets dans l'ordre les quatre mouvements d'une bonne réponse sur une figure de style."
      elements={MOUVEMENTS}
      conclusion={
        <>
          Je nomme, je cite, j'explique comment, je dis l'effet. Ce moule tient en quatre lignes et
          il sert pour toutes les figures, dans tous les textes, à tous les examens. La question
          tombe presque toujours sous la même forme : relevez une figure de style et expliquez son
          effet. Le mot « effet » est dans la consigne, donc le quatrième mouvement est obligatoire.
        </>
      }
    />
  );
}
