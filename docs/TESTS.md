# Tests

## Tests automatiques (à chaque modification, dans GitHub Actions)

| Commande            | Ce qu'elle vérifie                              |
| ------------------- | ----------------------------------------------- |
| `npm run typecheck` | Types TypeScript                                |
| `npm run lint`      | Règles de code et formatage                     |
| `npm test`          | Tests unitaires (Vitest, dossier `tests/unit/`) |
| `npm run build`     | Construction du site                            |

Tests unitaires actuels (24) : encodage des liens WhatsApp, titres et aperçus de liens,
menus et recherche du site, plan du site (pas d'espace privé exposé), lecture des noms de
fichiers de la banque d'épreuves, suppression des tirets longs dans les réponses de
Mandal IA, absence de tirets longs dans les textes des volets, dates des concours et bourses.

## Tests des migrations de base de données

Les migrations sont testées sur une base PostgreSQL 16 locale qui imite Supabase
(rôles `anon` / `authenticated`, fonction `auth.uid()`), avant d'être exécutées en
production. Résultats pour `20261204090000_anti_spam_classement.sql` (4 décembre 2026) :

- Classement : un élève sans consentement apparaît « Élève anonyme », un élève qui a
  accepté apparaît sous son nom, l'élève connecté se voit toujours sous son nom.
- Contact : le 4e message d'une même adresse en 10 minutes est refusé ; un autre
  expéditeur peut toujours écrire.
- Parrainage : la 4e demande d'une même adresse en 24 heures est refusée.
- Un visiteur non connecté ne peut pas appeler la fonction de classement.
- Le script d'annulation (`supabase/rollbacks/20261204090000_down.sql`) défait la
  migration, qui peut ensuite être réappliquée.

## À ajouter

- Tests de parcours dans un navigateur (Playwright) : inscription, connexion, espace
  élève, administration, sur un projet Supabase de test (pour ne pas toucher aux
  données réelles).
- Passage de zod 3 à zod 4 (alerte de sécurité), à faire avec ces tests en place.

Résultats pour `20261205090000_concours_bourses.sql` (4 décembre 2026) :

- Les 13 bourses déjà affichées sur le site sont reprises, sans date de vérification.
- Un lien officiel qui ne commence pas par https:// est refusé.
- Un visiteur lit les fiches publiées mais ne peut pas en ajouter.
- Réappliquer la migration ne crée pas de doublon ; le script d'annulation fonctionne.
