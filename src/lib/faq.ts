// Questions fréquentes : réponses limitées à ce que la plateforme fait réellement.
export type QuestionFaq = {
  id: string;
  question: string;
  reponse: string;
  lien?: { libelle: string; to: string };
};

export const FAQ: QuestionFaq[] = [
  {
    id: "quoi",
    question: "Qu'est-ce que M'ANDAL ?",
    reponse:
      "M'ANDAL est un programme éducatif porté par l'association JVEPI, avec le soutien de The Okwelians. La plateforme réunit des cours, une banque d'épreuves avec corrigés, des outils de préparation aux examens et aux concours, des fiches d'orientation, et des contenus de citoyenneté et de culture.",
  },
  {
    id: "gratuit",
    question: "Est-ce gratuit ?",
    reponse:
      "Oui. La banque d'épreuves est gratuite : il suffit de créer un compte M'ANDAL, gratuit lui aussi, pour consulter et télécharger les épreuves.",
  },
  {
    id: "qui",
    question: "Qui peut s'inscrire ?",
    reponse:
      "Les élèves et étudiants, et les enseignants. Le compte d'un enseignant est validé par l'équipe M'ANDAL avant d'ouvrir son espace. À l'inscription, l'élève choisit sa classe ou le concours qu'il prépare.",
    lien: { libelle: "Créer un compte", to: "/inscription" },
  },
  {
    id: "ia",
    question: "Qu'est-ce que Mandal IA ?",
    reponse:
      "Un assistant qui explique les notions, corrige des copies et rédige des épreuves blanches. Il utilise le service Gemini de Google, réservé aux personnes de 18 ans ou plus. Comme toute intelligence artificielle, il peut se tromper : ses réponses ne remplacent pas un enseignant.",
  },
  {
    id: "parrainage",
    question: "Comment fonctionne le parrainage ?",
    reponse:
      "Un élève brillant en difficulté financière (ou sa famille, ou son établissement) dépose une demande. L'équipe M'ANDAL l'étudie et met l'élève en relation avec un parrain : entreprise, membre de la diaspora, fondation ou particulier.",
    lien: { libelle: "Le parrainage en détail", to: "/parrainage" },
  },
  {
    id: "donnees",
    question: "Que deviennent mes données ?",
    reponse:
      "Elles servent uniquement au fonctionnement de la plateforme et sont hébergées par Supabase en Europe de l'Ouest. Les informations des élèves parrainés ne sont jamais publiées.",
    lien: { libelle: "Politique de confidentialité", to: "/confidentialite" },
  },
  {
    id: "mot-de-passe",
    question: "J'ai oublié mon mot de passe.",
    reponse:
      "Sur la page de connexion, clique sur « Mot de passe oublié ? » : tu recevras un lien par e-mail pour en choisir un nouveau.",
    lien: { libelle: "Mot de passe oublié", to: "/mot-de-passe-oublie" },
  },
];
