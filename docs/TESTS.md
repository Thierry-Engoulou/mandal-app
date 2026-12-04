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

## Tests de parcours (navigateur)

Ils parcourent le site public comme un visiteur, sur ordinateur (1280 px) et sur
téléphone (Pixel 7), sans rien écrire dans la base. Ils vérifient :

- l'accueil et le passage vers l'inscription ;
- les menus déroulants (ordinateur) et le menu repliable (téléphone) ;
- les redirections des anciennes adresses ;
- le fil d'Ariane, la recherche de l'en-tête, la page 404 ;
- l'absence de référence technique sur les images et la présence d'un texte
  alternatif sur chaque image ;
- le lien « Aller au contenu » au clavier ;
- le plan du site et `robots.txt`.

Résultat au 4 décembre 2026 : 16 tests réussis, 4 ignorés volontairement (propres à
l'ordinateur ou au téléphone).

Limite constatée : tant que la page n'a pas fini de se charger, le bouton du menu
sur téléphone ne réagit pas (sur une connexion très lente, il faut attendre
quelques secondes).

## À ajouter

- Tests des parcours connectés (élève, enseignant, administrateur) sur un projet
  Supabase de test, pour ne pas toucher aux données réelles.
- Passage de zod 3 à zod 4 (alerte de sécurité).
