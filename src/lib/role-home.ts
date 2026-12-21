/** Page d'accueil de chaque rôle après la connexion. */
export function homeForRole(role: string | null | undefined) {
  switch (role) {
    case "admin":
    case "super_admin":
      return "/admin" as const;
    case "chef_etablissement":
      return "/etablissement" as const;
    case "teacher":
      return "/enseignant" as const;
    default:
      return "/etudiant" as const;
  }
}

/** Rôle choisi sur la page d'inscription avant de partir chez Google : on le
 *  garde le temps de l'aller-retour OAuth (Google ne transmet pas de rôle). */
export const GOOGLE_SIGNUP_ROLE_KEY = "mandal.inscription.role";

/** Classe ou concours choisi sur la page d'inscription avant de partir chez Google. */
export const GOOGLE_SIGNUP_CLASSE_KEY = "mandal.inscription.classe";

/** Fiche (sexe, date de naissance, téléphone, localité, statut…) saisie avant
 *  de partir chez Google : enregistrée au retour dans profils_prives. */
export const GOOGLE_SIGNUP_FICHE_KEY = "mandal.inscription.fiche";
