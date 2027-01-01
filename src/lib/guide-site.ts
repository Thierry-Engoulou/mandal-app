// Guide du site : réponses aux questions des visiteurs perdus (« comment accéder
// aux cours ? », « comment faire corriger mon sujet ? »…), avec les liens vers les
// bonnes pages. Utilisé par le guide de l'accueil (sans IA, réponse immédiate) et
// donné à Mandal IA pour qu'elle oriente les utilisateurs avec les mêmes liens.
// Chaque réponse décrit uniquement ce que la plateforme fait réellement.

export type EntreeGuide = {
  id: string;
  question: string;
  /** Texte affiché : **gras** et liens [texte](/page) autorisés. */
  reponse: string;
  /** Mots qui orientent vers cette réponse (sans accents, en minuscules). */
  motsCles: string[];
};

export const GUIDE_SITE: EntreeGuide[] = [
  {
    id: "cours",
    question: "Comment avoir accès aux cours ?",
    reponse:
      "Les cours sont gratuits, mais il faut un compte M'ANDAL.\n1. Crée ton compte sur [Inscription](/inscription) (ou avec Google) et choisis ta classe.\n2. Tu arrives dans **Mes cours** : ce sont les cours de ta classe. Tu peux y revenir à tout moment sur [Mes cours](/etudiant/cours).\n3. Pour voir les cours d'une autre classe, clique sur **« Voir tous les cours »**.\n\nTu as déjà un compte ? [Connecte-toi](/auth).",
    motsCles: [
      "cours",
      "lecon",
      "lecons",
      "chapitre",
      "acces",
      "acceder",
      "matiere",
      "apprendre",
      "classe",
    ],
  },
  {
    id: "inscription",
    question: "Comment créer un compte ?",
    reponse:
      "Va sur [Inscription](/inscription), choisis ton statut (élève, étudiant, enseignant ou parent), puis remplis ta fiche. Tu peux aussi t'inscrire avec ton compte Google. L'inscription est gratuite.\n\nLe compte d'un enseignant est validé par l'équipe M'ANDAL avant d'ouvrir son espace.",
    motsCles: ["inscrire", "inscription", "compte", "creer", "enregistrer", "google", "s'inscrire"],
  },
  {
    id: "connexion",
    question: "Comment me connecter ?",
    reponse:
      "Clique sur **Connexion** en haut de la page, ou va sur [Connexion](/auth). Entre ton e-mail et ton mot de passe, ou utilise **Continuer avec Google** si tu t'es inscrit avec Google.",
    motsCles: ["connecter", "connexion", "login", "identifier", "entrer"],
  },
  {
    id: "mot-de-passe",
    question: "J'ai oublié mon mot de passe.",
    reponse:
      "Va sur [Mot de passe oublié](/mot-de-passe-oublie) et entre ton adresse e-mail : tu recevras un lien pour choisir un nouveau mot de passe. Pense à regarder dans tes courriers indésirables (spams).",
    motsCles: ["mot de passe", "oublie", "oublier", "password", "reinitialiser"],
  },
  {
    id: "correction",
    question: "Comment faire corriger mon sujet traité ?",
    reponse:
      "Mandal IA corrige ta copie :\n1. [Connecte-toi](/auth) (compte gratuit).\n2. Ouvre [Corriger ma copie](/etudiant/correction).\n3. Ajoute la photo ou le PDF de ta copie (une photo par page, bien éclairée). Ajoute aussi la photo du sujet, ou écris l'énoncé, pour une correction plus précise.\n4. Mandal IA lit ta copie et te donne la correction (jusqu'à une minute).\n\nLes fonctions d'intelligence artificielle sont réservées aux personnes de 18 ans ou plus.",
    motsCles: [
      "corriger",
      "correction",
      "corrige",
      "copie",
      "sujet traite",
      "devoir",
      "noter",
      "traite",
    ],
  },
  {
    id: "banque",
    question: "Où trouver les anciennes épreuves (BEPC, Probatoire, Bac) ?",
    reponse:
      "Dans la [Banque d'épreuves](/banque-epreuves) : choisis l'année, l'examen, puis la matière. La consultation et le téléchargement sont gratuits, avec un compte M'ANDAL. Une fois connecté, elle est aussi dans ton espace : [Banque d'épreuves](/etudiant/banque).",
    motsCles: [
      "epreuve",
      "epreuves",
      "ancien",
      "anciens",
      "sujet",
      "sujets",
      "bepc",
      "probatoire",
      "bac",
      "gce",
      "telecharger",
      "banque",
      "annale",
      "annales",
    ],
  },
  {
    id: "entrainement",
    question: "Comment m'entraîner comme le jour de l'examen ?",
    reponse:
      "Une fois connecté, tu peux :\n- composer les épreuves mises en ligne dans [Épreuves à composer](/etudiant/epreuves) ;\n- demander à Mandal IA une épreuve blanche dans [Épreuves blanches IA](/etudiant/sujets).\n\nVoir aussi [S'entraîner en conditions d'examen](/examens-concours/entrainement).",
    motsCles: [
      "entrainer",
      "entrainement",
      "epreuve blanche",
      "examen blanc",
      "composer",
      "reviser",
      "revision",
      "preparer",
    ],
  },
  {
    id: "apc",
    question: "Comment sont faites et notées les épreuves (APC) ?",
    reponse:
      "Au Cameroun, les épreuves suivent l'**approche par les compétences (APC)** :\n- **Partie A, évaluation des ressources** : des exercices sur les savoirs et savoir-faire du programme ;\n- **Partie B, évaluation des compétences** : une situation de vie avec des tâches à réaliser.\n\nDans la partie B, chaque tâche est notée selon des critères : tu as compris la situation, tu utilises correctement les outils de la matière, ton raisonnement est cohérent. La présentation de la copie compte aussi. Entraîne-toi avec la [Banque d'épreuves](/banque-epreuves) et fais corriger ta copie dans [Corriger ma copie](/etudiant/correction).",
    motsCles: [
      "apc",
      "approche par competences",
      "competence",
      "competences",
      "situation de vie",
      "situation probleme",
      "partie a",
      "partie b",
      "ressources",
      "notee",
      "notees",
      "bareme",
      "criteres",
    ],
  },
  {
    id: "orientation",
    question: "Comment m'orienter après le Bac (filières, métiers) ?",
    reponse:
      "- Consulte [Orientation & Bourses](/orientation-bourses) : universités et grandes écoles, concours nationaux, bourses, fiches métiers et filières.\n- Une fois connecté, pose tes questions au [Conseiller d'orientation](/etudiant/orientation/conseiller), ou parcours les [Filières](/etudiant/orientation/filieres) et les [Métiers](/etudiant/orientation/metiers).",
    motsCles: [
      "orienter",
      "orientation",
      "filiere",
      "filieres",
      "metier",
      "metiers",
      "apres le bac",
      "serie",
      "etudes",
      "choisir",
      "debouche",
    ],
  },
  {
    id: "universites",
    question: "Quelles universités et grandes écoles au Cameroun ?",
    reponse:
      "La liste des universités d'État et de leurs grandes écoles est dans [Universités et grandes écoles](/orientation-bourses/superieur).",
    motsCles: [
      "universite",
      "universites",
      "ecole",
      "ecoles",
      "grande ecole",
      "faculte",
      "iut",
      "ens",
      "polytechnique",
      "enspd",
    ],
  },
  {
    id: "concours",
    question: "Quels concours sont ouverts en ce moment ?",
    reponse:
      "Les concours vérifiés, avec leurs dates de dépôt, leurs dates d'épreuves et le lien officiel, sont dans le [Calendrier des concours](/examens-concours/calendrier). Pour les concours des grandes écoles, voir [Concours des grandes écoles](/examens-concours/concours). Vérifie toujours la date sur le lien officiel avant de déposer ton dossier.",
    motsCles: [
      "concours",
      "ouvert",
      "ouverts",
      "date",
      "dossier",
      "depot",
      "calendrier",
      "enam",
      "capesa",
      "iford",
      "recrutement",
    ],
  },
  {
    id: "bourses",
    question: "Comment trouver une bourse d'études ?",
    reponse:
      "Les bourses vérifiées (pays, niveau, date limite, lien officiel) sont dans [Bourses d'études](/orientation-bourses/bourses). Candidate toujours sur le site officiel indiqué : M'ANDAL ne reçoit pas les candidatures.",
    motsCles: [
      "bourse",
      "bourses",
      "scholarship",
      "etudier a l'etranger",
      "etranger",
      "financement",
    ],
  },
  {
    id: "mandal-ia",
    question: "Qu'est-ce que Mandal IA et comment l'utiliser ?",
    reponse:
      "Mandal IA est le répétiteur numérique de M'ANDAL : il explique les leçons, aide pour les exercices et répond aux questions d'orientation. [Connecte-toi](/auth), puis ouvre [Mandal IA](/etudiant/mandal-ia). Il utilise le service Gemini de Google, réservé aux personnes de 18 ans ou plus. Comme toute IA, il peut se tromper.",
    motsCles: [
      "mandal ia",
      "ia",
      "intelligence artificielle",
      "assistant",
      "repetiteur",
      "chatbot",
      "question",
    ],
  },
  {
    id: "limite",
    question: "Combien de questions puis-je poser par jour ?",
    reponse:
      "Chaque jour, un élève peut poser **100 questions à Mandal IA**, **60 questions au conseiller d'orientation**, demander **20 corrections de copie** et **10 épreuves blanches**. La limite se réinitialise à minuit (heure du Cameroun).",
    motsCles: ["combien", "limite", "par jour", "quota", "nombre de questions"],
  },
  {
    id: "parent",
    question: "Je suis parent : comment suivre mon enfant ?",
    reponse:
      "1. Crée ton compte sur [Inscription](/inscription) en choisissant **Parent**.\n2. Ton enfant se connecte à son compte, ouvre **Paramètres**, rubrique **« Code pour mes parents »**, et te donne le code de 8 caractères.\n3. Saisis ce code dans [Suivi de mon enfant](/etudiant/parent) : tu vois ses leçons terminées, ses quiz, sa moyenne et son activité récente.",
    motsCles: ["parent", "parents", "enfant", "suivre", "suivi", "fils", "fille", "code"],
  },
  {
    id: "enseignant",
    question: "Je suis enseignant : comment utiliser M'ANDAL ?",
    reponse:
      "Inscris-toi sur [Inscription](/inscription) en choisissant **Enseignant**. L'équipe M'ANDAL valide ton compte, puis ton espace enseignant s'ouvre : classes, cours, épreuves et suivi des élèves.",
    motsCles: ["enseignant", "professeur", "prof", "enseigner", "formateur"],
  },
  {
    id: "parrainage",
    question: "Comment demander un parrainage ?",
    reponse:
      "Le parrainage aide un élève brillant en difficulté financière. Lis les conditions sur [Parrainage](/parrainage), puis remplis la [Demande de parrainage](/demande-parrainage). L'équipe M'ANDAL étudie la demande et met l'élève en relation avec un parrain.",
    motsCles: ["parrainage", "parrain", "aide financiere", "difficulte", "sponsor", "soutien"],
  },
  {
    id: "classe",
    question: "Comment changer ma classe ?",
    reponse:
      "Une fois connecté, ouvre [Paramètres](/etudiant/parametres) et modifie ta classe dans ton profil. Dans [Mes cours](/etudiant/cours), tu peux aussi choisir une autre classe pour voir ses cours.",
    motsCles: ["changer", "modifier", "classe", "niveau", "profil", "parametres"],
  },
  {
    id: "contact",
    question: "Comment contacter l'équipe M'ANDAL ?",
    reponse:
      "Écris-nous depuis la page [Contact](/contact). Tu trouveras aussi des réponses dans les [Questions fréquentes](/faq).",
    motsCles: [
      "contact",
      "contacter",
      "joindre",
      "equipe",
      "aide",
      "probleme",
      "signaler",
      "whatsapp",
    ],
  },
  {
    id: "gratuit",
    question: "Est-ce que M'ANDAL est gratuit ?",
    reponse:
      "Oui. Le compte, les cours et la banque d'épreuves sont gratuits. [Crée ton compte](/inscription) pour commencer.",
    motsCles: ["gratuit", "payer", "prix", "cout", "argent", "payant"],
  },
];

/** Enlève accents et majuscules pour comparer des mots. */
function normaliser(texte: string): string {
  return texte
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[’`]/g, "'");
}

/** Réponses du guide les plus proches de la question (aucune si rien ne correspond). */
export function chercherGuide(question: string, max = 3): EntreeGuide[] {
  // Les apostrophes deviennent des espaces : « l'APC » se lit « l apc ».
  const q = ` ${normaliser(question).replace(/[^a-z0-9 ]+/g, " ")} `;
  return GUIDE_SITE.map((entree) => {
    let score = 0;
    for (const brut of entree.motsCles) {
      const mot = brut.replace(/'/g, " ");
      if (q.includes(` ${mot} `)) score += mot.includes(" ") ? 3 : 2;
      else if (mot.length >= 5 && q.includes(mot)) score += 1;
    }
    return { entree, score };
  })
    .filter((r) => r.score > 0)
    .sort((a, b) => b.score - a.score)
    .slice(0, max)
    .map((r) => r.entree);
}

/** Guide du site au format texte, pour les consignes de Mandal IA. */
export function guidePourIA(): string {
  return [
    "GUIDE DU SITE M'ANDAL (pour orienter l'utilisateur)",
    "- Quand l'utilisateur demande comment faire quelque chose sur le site, ou semble perdu, réponds avec les étapes ci-dessous et donne les liens au format [Nom de la page](/chemin). N'invente aucune page ni aucun lien absent de cette liste.",
    ...GUIDE_SITE.map((e) => `Q : ${e.question}\nR : ${e.reponse}`),
  ].join("\n\n");
}

/** Événement qui ouvre le guide de l'accueil depuis n'importe quel bouton de la page. */
export const OUVRIR_GUIDE = "mandal:ouvrir-guide";

export function ouvrirGuide(question?: string) {
  window.dispatchEvent(new CustomEvent(OUVRIR_GUIDE, { detail: question }));
}
