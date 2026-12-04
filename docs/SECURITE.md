# Sécurité : mesures en place et limites connues

État au 4 décembre 2026.

## En place

| Domaine             | Mesure                                                                                                                                                                                       |
| ------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Accès aux données   | RLS activée sur toutes les tables ; écriture des contenus réservée aux rôles habilités ; champs sensibles du profil (rôle, statut, établissement, XP) protégés par un déclencheur            |
| Secrets             | Aucune clé secrète dans le dépôt ; clés serveur dans Vercel ; clé Gemini jamais envoyée au navigateur                                                                                        |
| Comptes             | Mots de passe gérés par Supabase Auth (hachage côté Supabase), 8 caractères minimum, réinitialisation par e-mail sans révéler si un compte existe, déconnexion des autres appareils          |
| En-têtes HTTP       | HSTS, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`, CSP `frame-ancestors`                                                                                               |
| Formulaires publics | Champ piège anti-robot, délai minimal, limites d'envoi en base (après migration `20261204090000`)                                                                                            |
| Mineurs             | Classement anonyme par défaut ; Mandal IA réservée aux 18 ans et plus (déclaratif) ; données des candidats au parrainage lisibles par les seuls administrateurs ; espaces privés non indexés |
| Dépendances         | Audit `npm audit` ; correctifs compatibles appliqués                                                                                                                                         |
| IA                  | Quotas d'utilisation par utilisateur ; clé et appels uniquement côté serveur                                                                                                                 |

## Limites connues

- **zod 3** : alerte de sécurité « élevée » (consommation mémoire sur des collections
  très grandes) ; correctif = passage à zod 4, à faire avec des tests de parcours.
- **Âge pour Mandal IA** : simple déclaration dans le navigateur.
- **Consentement parental** : une case à cocher à l'inscription, pas de vérification.
- **Formulaires** : pas de CAPTCHA ; la protection repose sur le champ piège, le délai
  et les limites en base.
- **Journal d'audit** : `journal_admin` enregistre une partie des actions
  d'administration, pas toutes.
- **Sauvegardes** : celles de Supabase selon l'offre souscrite ; pas de test de
  restauration documenté à ce jour.

## En cas d'incident

1. Clé exposée : la régénérer immédiatement (Supabase > Settings > API keys, ou
   Google AI Studio pour Gemini), puis la remplacer dans Vercel et redéployer.
2. Compte malveillant : lui retirer ses droits en changeant son rôle dans
   `/admin/utilisateurs`, et le bloquer dans Supabase > Authentication > Users.
3. Mauvaise mise en ligne : revenir au déploiement précédent dans Vercel.
4. Migration défaillante : exécuter le script d'annulation (`docs/MIGRATIONS.md`).
5. Données personnelles concernées : prévenir les personnes et suivre la politique
   de confidentialité (contact : l'adresse de la page Contact).
