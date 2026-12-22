import {
  JeuTri,
  MettreEnOrdre,
  Qcm,
  type Categorie,
  type ElementOrdre,
  type ItemTri,
  type Question,
} from "./philo-noyau";

/** Français 3ème, chapitre 30 : lecture méthodique du texte explicatif et injonctif. */

/* ------------------------------------------------------------------ */
/* 1. Explicatif ou injonctif                                          */
/* ------------------------------------------------------------------ */

const TYPES: ReadonlyArray<Categorie> = [
  {
    value: "explicatif",
    label: "Explicatif",
    aide: "Il répond à « pourquoi » ou « comment ça marche ». Verbes au présent, troisième personne.",
  },
  {
    value: "injonctif",
    label: "Injonctif",
    aide: "Il dit quoi faire. Impératif, infinitif, ou « il faut ». Il s'adresse à toi.",
  },
];

const EXTRAITS: ReadonlyArray<ItemTri> = [
  {
    id: "t1",
    texte: "« Le paludisme est transmis par la piqûre d'un moustique femelle du genre anophèle. »",
    bonne: "explicatif",
    pourquoi:
      "Présent de vérité générale, troisième personne, et la phrase répond à « comment la maladie se transmet ». Rien n'est demandé au lecteur.",
  },
  {
    id: "t2",
    texte: "« Dormez chaque nuit sous une moustiquaire imprégnée. »",
    bonne: "injonctif",
    pourquoi: "Un impératif adressé au lecteur. On lui dit quoi faire, on ne lui explique rien.",
  },
  {
    id: "t3",
    texte:
      "« Le parasite se multiplie dans le foie, puis gagne les globules rouges, ce qui provoque la fièvre. »",
    bonne: "explicatif",
    pourquoi:
      "Une chaîne de causes et de conséquences, au présent. C'est le cœur du texte explicatif.",
  },
  {
    id: "t4",
    texte: "« Vider les récipients où l'eau stagne autour de la maison. »",
    bonne: "injonctif",
    pourquoi:
      "Un infinitif de consigne, comme sur les notices. Le mode change, la valeur reste injonctive.",
  },
  {
    id: "t5",
    texte: "« Il faut consulter dès les premiers frissons. »",
    bonne: "injonctif",
    pourquoi:
      "« Il faut » est la troisième façon de donner une consigne, à côté de l'impératif et de l'infinitif.",
  },
  {
    id: "t6",
    texte: "« Une moustiquaire imprégnée réduit de moitié le nombre de piqûres pendant la nuit. »",
    bonne: "explicatif",
    pourquoi:
      "Un chiffre apporté comme preuve, au présent. Le texte informe, il ne commande pas encore.",
  },
  {
    id: "t7",
    texte: "« N'achetez jamais de médicaments vendus à même le sol. »",
    bonne: "injonctif",
    pourquoi: "Impératif négatif. Une interdiction reste de l'injonctif.",
  },
  {
    id: "t8",
    texte:
      "« Ces médicaments, exposés au soleil, perdent leur efficacité et deviennent dangereux. »",
    bonne: "explicatif",
    pourquoi:
      "Voici le « parce que » de la consigne précédente. Dans une brochure, les deux types se suivent presque toujours ainsi.",
  },
];

export function ExplicatifOuInjonctif() {
  return (
    <JeuTri
      consigne="Ces huit extraits viennent d'une même brochure de santé. Dis à quel type appartient chacun."
      categories={TYPES}
      items={EXTRAITS}
      conclusion={
        <>
          Regarde l'ordre dans lequel tu les as classés : l'explicatif donne la raison, l'injonctif
          donne la consigne. Une brochure bien faite alterne les deux, et c'est exactement ce que le
          sujet d'examen te demandera de montrer. Pour trancher vite, cherche à qui le texte parle.
          S'il s'adresse à toi et te dit quoi faire, c'est injonctif. S'il parle d'un sujet à la
          troisième personne, c'est explicatif.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 2. Nommer les procédés d'explication                                */
/* ------------------------------------------------------------------ */

const PROCEDES: ReadonlyArray<Question> = [
  {
    id: "p1",
    enonce:
      "« L'anophèle, c'est à dire le moustique qui transmet le paludisme, pique surtout la nuit. »",
    options: [
      {
        texte: "Une définition",
        bonne: true,
        retour:
          "Oui, et elle est signalée par « c'est à dire ». Guette aussi les deux points, les parenthèses et le verbe « désigner ».",
      },
      {
        texte: "Un exemple",
        bonne: false,
        retour:
          "Un exemple donnerait un cas particulier. Ici on explique le sens d'un mot, c'est une définition.",
      },
      {
        texte: "Une comparaison",
        bonne: false,
        retour: "Rien n'est rapproché de rien. Un mot savant est simplement traduit.",
      },
    ],
  },
  {
    id: "p2",
    enonce:
      "« Certaines maladies se transmettent par l'eau : le choléra, la typhoïde, l'hépatite A. »",
    options: [
      {
        texte: "Une énumération d'exemples",
        bonne: true,
        retour:
          "Oui. Les deux points annoncent la liste, et les trois maladies illustrent l'affirmation générale.",
      },
      {
        texte: "Une définition",
        bonne: false,
        retour:
          "Aucun mot n'est expliqué. On donne des cas particuliers pour appuyer une idée générale.",
      },
      {
        texte: "Une cause",
        bonne: false,
        retour:
          "La cause répondrait à « pourquoi ». Ici on répond à « lesquelles », donc ce sont des exemples.",
      },
    ],
  },
  {
    id: "p3",
    enonce: "« Comme une éponge, le foie retient d'abord le parasite avant de le relâcher. »",
    options: [
      {
        texte: "Une comparaison",
        bonne: true,
        retour:
          "Oui, et elle sert à expliquer. Dans un texte explicatif, la comparaison rend visible ce qu'on ne peut pas voir.",
      },
      {
        texte: "Une définition",
        bonne: false,
        retour: "Le mot « foie » n'est pas défini, il est rapproché d'un objet connu.",
      },
      {
        texte: "Une conséquence",
        bonne: false,
        retour: "Rien ne découle de rien ici. On éclaire par une image.",
      },
    ],
  },
  {
    id: "p4",
    enonce:
      "« L'eau stagne dans les récipients abandonnés, c'est pourquoi les moustiques s'y reproduisent si vite. »",
    options: [
      {
        texte: "Une relation de cause à conséquence",
        bonne: true,
        retour:
          "Oui, et le connecteur « c'est pourquoi » le signale. Dans ta réponse, nomme le connecteur et cite le.",
      },
      {
        texte: "Un exemple",
        bonne: false,
        retour: "Aucun cas particulier n'est donné. Deux faits sont reliés par un lien logique.",
      },
      {
        texte: "Une définition",
        bonne: false,
        retour: "Rien n'est défini. On explique une conséquence.",
      },
    ],
  },
  {
    id: "p5",
    enonce:
      "« Autrement dit, un seul récipient oublié peut suffire à infester toute une concession. »",
    options: [
      {
        texte: "Une reformulation",
        bonne: true,
        retour:
          "Oui. « Autrement dit » annonce qu'on redit la même chose plus simplement. C'est un procédé explicatif à part entière.",
      },
      {
        texte: "Une conséquence",
        bonne: false,
        retour:
          "Attention au piège : la phrase contient bien une idée de conséquence, mais le connecteur de tête annonce une reprise, pas un enchaînement nouveau.",
      },
      {
        texte: "Une définition",
        bonne: false,
        retour: "Aucun terme n'est expliqué, c'est l'idée entière qui est redite.",
      },
    ],
  },
  {
    id: "p6",
    enonce:
      "« Près de neuf cas sur dix sont évités lorsque la moustiquaire est utilisée chaque nuit. »",
    options: [
      {
        texte: "Un recours aux chiffres",
        bonne: true,
        retour:
          "Oui. Le chiffre sert de preuve et rend l'explication difficile à contester. Dans ta copie, dis bien ce qu'il prouve.",
      },
      {
        texte: "Une comparaison",
        bonne: false,
        retour:
          "Il y a bien une proportion, mais aucun objet n'est rapproché d'un autre. C'est un argument chiffré.",
      },
      {
        texte: "Une énumération",
        bonne: false,
        retour: "Une énumération demanderait une liste. Il n'y a qu'une donnée.",
      },
    ],
  },
];

export function ProcedesExplicatifs() {
  return (
    <Qcm
      consigne="Nomme le procédé d'explication employé dans chaque phrase."
      questions={PROCEDES}
      conclusion={
        <>
          Six procédés, et chacun a son signal. La définition s'annonce par « c'est à dire », les
          deux points ou une parenthèse. L'exemple par « par exemple », « ainsi » ou une liste. La
          comparaison par « comme » ou « tel ». La cause par « parce que » et « car », la
          conséquence par « donc » et « c'est pourquoi ». La reformulation par « autrement dit ». Et
          le chiffre se repère tout seul. Au BEPC, repère le connecteur avant de nommer le procédé :
          c'est lui qui donne la réponse.
        </>
      }
    />
  );
}

/* ------------------------------------------------------------------ */
/* 3. La méthode, dans l'ordre                                         */
/* ------------------------------------------------------------------ */

const ETAPES: ReadonlyArray<ElementOrdre> = [
  {
    id: "e1",
    texte: "Je lis le paratexte : titre, source, date, auteur.",
    rang: 1,
    pourquoi:
      "Avant le texte lui même. La source t'apprend souvent à qui il s'adresse et pourquoi il a été écrit, et cela se demande presque toujours en première question.",
  },
  {
    id: "e2",
    texte: "Je lis le texte en entier, une fois, sans rien souligner.",
    rang: 2,
    pourquoi:
      "Une première lecture pour comprendre de quoi il s'agit. Souligner tout de suite, c'est souligner au hasard.",
  },
  {
    id: "e3",
    texte: "Je lis toutes les questions avant de répondre à la première.",
    rang: 3,
    pourquoi:
      "Elles t'indiquent ce qu'il fallait repérer, et elles s'éclairent entre elles. La dernière question explique souvent la première.",
  },
  {
    id: "e4",
    texte: "Je relis en soulignant ce que les questions réclament, avec les numéros de lignes.",
    rang: 4,
    pourquoi:
      "La deuxième lecture est ciblée. Note les numéros de lignes dès maintenant : tu en auras besoin dans chaque réponse.",
  },
  {
    id: "e5",
    texte: "Je réponds dans l'ordre, en citant le texte entre guillemets à chaque fois.",
    rang: 5,
    pourquoi:
      "Une réponse sans citation vaut la moitié des points, même quand elle est juste. La citation est la preuve.",
  },
  {
    id: "e6",
    texte: "Je relis mes réponses en vérifiant la langue et les accords.",
    rang: 6,
    pourquoi:
      "Les points de langue se perdent à la fin, par fatigue. Cinq minutes de relecture en sauvent plusieurs.",
  },
];

export function MethodeEtudeTexte() {
  return (
    <MettreEnOrdre
      consigne="Remets dans l'ordre les six gestes de la lecture méthodique, tels qu'ils se font le jour de l'examen."
      elements={ETAPES}
      conclusion={
        <>
          L'ordre compte autant que les gestes. Deux erreurs coûtent cher chaque année : commencer à
          répondre avant d'avoir lu toutes les questions, et souligner dès la première lecture.
          Prends tes dix premières minutes pour les étapes une à quatre. Elles ne produisent aucune
          ligne sur la copie, et ce sont elles qui font la différence.
        </>
      }
    />
  );
}
