# Audit du dépôt M'ANDAL (étape 1)

Date : 4 décembre 2026. Constats vérifiés dans le code et dans la base Supabase de
production (comptages réels), pas supposés.

## 1. Stack réellement utilisée

| Couche                     | Technologie                                                                                                                      | Verdict                                    |
| -------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------ |
| Interface                  | React 19, TanStack Router + TanStack Start (rendu serveur), Tailwind CSS 4, composants Radix/shadcn                              | Saine, moderne : à conserver               |
| Serveur                    | Fonctions serveur TanStack Start (`*.functions.ts`, `*.server.ts`), point d'entrée `src/server.ts` (en-têtes de sécurité, cache) | À conserver                                |
| Données, comptes, fichiers | Supabase (Postgres + RLS, Auth e-mail/mot de passe et Google, Storage), région Europe de l'Ouest                                 | À conserver                                |
| IA                         | Google Gemini côté serveur (`src/lib/gemini.server.ts`), quotas par utilisateur (`quota-ia.server.ts`)                           | À conserver, à renforcer (sources)         |
| Hébergement                | Vercel (déploiement à chaque fusion sur `main`) ; projet relié à Lovable                                                         | À conserver                                |
| Mobile                     | Application Android Capacitor (dossier `mobile/`) qui affiche le site                                                            | À conserver                                |
| Qualité                    | CI GitHub : typecheck, lint, build ; test Android sur émulateur                                                                  | Pas de tests automatisés du code (à créer) |

Aucune raison technique de changer de stack : la refonte se fait dans l'existant.

## 2. Inventaire des fonctionnalités

Comptages issus de la base de production le 4 décembre 2026.

### Opérationnelles

- **Site public** : accueil, volets Éducation / Citoyenneté / Culture avec rubriques et
  adresses dédiées, banque d'épreuves publique (147 épreuves), galerie (5 photos),
  parrainage (présentation + WhatsApp), actualités, ressources, contact, lettre
  d'information, pages légales, recherche dans l'en-tête, plan du site (sitemap).
- **Comptes** : inscription (profil et classe obligatoires), connexion e-mail/mot de
  passe et Google, rôles (élève, enseignant, chef d'établissement, admin, super admin).
- **Espace élève** : cours (31 programmes, 411 chapitres, 3 030 leçons), simulations,
  banque d'épreuves, Mandal IA (Gemini, réservé aux 18 ans et plus), correction de copie
  par IA, épreuves blanches IA, orientation (275 fiches), paramètres.
- **Administration** : utilisateurs, demandes de parrainage, banque d'épreuves (import en
  masse sans doublons), galerie, actualités, ressources, messages et abonnés.
- **Sécurité de base** : RLS activée sur les 45 tables (vérifié dans les migrations),
  en-têtes HTTP de sécurité, seules des clés publiques dans le dépôt.

### Partiellement opérationnelles (code présent, peu ou pas de contenu)

| Module                          | Constat                                                                         |
| ------------------------------- | ------------------------------------------------------------------------------- |
| Examens en ligne                | Tables `examens` et `questions` vides : rien à passer pour l'instant            |
| Épreuves à composer             | Table `epreuves` vide                                                           |
| Messagerie, notifications       | Tables vides ; fonctionnement non testé de bout en bout                         |
| Défis, classement, badges       | 4 badges définis, aucun attribué, aucun XP enregistré                           |
| Médiathèque                     | Table vide                                                                      |
| Espace établissement            | 1 établissement enregistré                                                      |
| Actualités, ressources, contact | Activés le 2 décembre ; encore aucun contenu                                    |
| Lettre d'information            | Inscriptions enregistrées, aucun envoi automatique                              |
| Paramètres élève                | Préférences de notifications et « profil visible » enregistrées mais sans effet |
| Mot de passe oublié             | Ajouté le 4 décembre ; à tester avec un vrai e-mail (voir services externes)    |

### Fictives ou démonstratives (à corriger)

- **Cours « catalogue » (retirés le 4 décembre)** (`DEFAULT_COURSES_BY_LEVEL`, `src/routes/_authenticated.etudiant.cours.tsx`) :
  si l'élève n'a aucun programme, la page affiche des cours inventés (« 24 leçons »…) qui
  n'existent pas en base.
- **Pages `/courses`** : ancien catalogue lu dans la table `courses`, vide.
- **Olympiades** : chargées à l'accueil mais jamais affichées.
- **Photo d'accueil** : illustration, pas une photo réelle (les bannières des onglets,
  elles, sont de vraies photos du Cameroun sous licence libre).

### Absentes

- Parcours de parrainage complet : statuts de dossier, pièces justificatives privées,
  évaluation, décision, espaces parrain / établissement relais, contributions, rapports.
- Concours et bourses structurés avec dates de vérification et sources officielles (les
  données actuelles sont des listes fixes dans le code).
- Mandal IA ancré sur la bibliothèque validée (RAG) avec affichage des sources.
- Circuit de validation éditoriale complet avec historique des modifications.
- Tests automatisés (unitaires, intégration, parcours).
- Mode sombre, consentement parental pour les moins de 15 ans (seulement une phrase
  à cocher), limitation anti-spam des formulaires publics.

## 3. Sécurité et confidentialité

| Point                                             | État                                                                                                                                             |
| ------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| RLS sur toutes les tables                         | Oui                                                                                                                                              |
| Clés secrètes hors du dépôt                       | Oui (`.env` ne contient que des clés publiques « anon »)                                                                                         |
| En-têtes HTTP (HSTS, nosniff, frame-ancestors…)   | Oui                                                                                                                                              |
| Espaces privés non indexés                        | Corrigé le 4 décembre (balise noindex + robots.txt)                                                                                              |
| Dépendances                                       | 2 alertes corrigées le 4 décembre (seroval, source-map-js) ; reste zod 3 (alerte « élevée », correctif = passage à zod 4, à planifier et tester) |
| Formulaires publics (contact, lettre, parrainage) | Champ piège anti-robot et délai minimal (4 décembre) ; limites d'envoi en base avec la migration `20261204090000`                                |
| Classement                                        | Nom affiché seulement avec l'accord de l'élève (Paramètres), sinon « Élève anonyme » : migration `20261204090000`                                |
| Âge pour Mandal IA                                | Déclaratif côté navigateur                                                                                                                       |

## 4. Corrections déjà faites pendant l'audit

- Page 404 et page d'erreur en français.
- Parcours « Mot de passe oublié » réel (il renvoyait à l'accueil).
- `robots.txt` (exclut les espaces privés) et `sitemap.xml` généré automatiquement.
- Balise noindex sur tous les espaces connectés.
- `.env.example` documenté.
- Correctifs de sécurité des dépendances compatibles.
- Cours fictifs retirés de l’espace élève (message honnête quand une classe n’a pas encore de cours).
