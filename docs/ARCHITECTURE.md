# Architecture et plan de transformation (étape 2)

## Principes

- On garde la stack (TanStack Start + Supabase + Vercel) et on transforme progressivement.
- Rien n'est supprimé sans redirection ; aucune donnée n'est effacée.
- Chaque migration de base : sauvegarde préalable, script réversible (fichier `down`
  documenté), exécution manuelle dans l'éditeur SQL Supabase, vérification après coup.
- Une fonctionnalité n'est annoncée « opérationnelle » qu'après test réel.

## Organisation du code (cible)

```
src/
  routes/            pages (une route = une adresse) ; _site.* public, _authenticated.* privé
  components/site/   en-tête, pied de page, bannières, rubriques, partage (site public)
  components/<domaine>/  composants métier (banque, orientation, messagerie…)
  lib/<domaine>.ts         accès aux données côté navigateur (soumis à la RLS)
  lib/<domaine>.functions.ts  fonctions serveur (validation zod, droits vérifiés)
  lib/*.server.ts          code serveur uniquement (clés secrètes, IA)
supabase/migrations/  schéma versionné
docs/                 audit, architecture, services externes, procédures
```

## Navigation cible et correspondance des adresses

| Rubrique cible          | Adresse                                                                                            | Existant                                     |
| ----------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------- |
| Accueil                 | `/`                                                                                                | oui                                          |
| Académie Éducation      | `/education`, `/education/general`, `/education/technique`, `/education/classe/<classe>`           | oui                                          |
| Académie Citoyenneté    | `/citoyennete`, `/citoyennete/<rubrique>`                                                          | oui                                          |
| Académie Culture        | `/culture`, `/culture/<rubrique>`                                                                  | oui                                          |
| Examens & Concours      | `/examens-concours`, `/examens-concours/<rubrique>`, `/banque-epreuves`                            | oui (4 décembre)                             |
| Orientation & Bourses   | `/orientation-bourses`, `/orientation-bourses/<rubrique>` ; espace élève `/etudiant/orientation/*` | oui (4 décembre)                             |
| Parrainage              | `/parrainage`, `/demande-parrainage`                                                               | oui (parcours en ligne complet à construire) |
| Partenaires             | `/partenaires`                                                                                     | oui (4 décembre)                             |
| Questions fréquentes    | `/faq` (et extrait sur l'accueil)                                                                  | oui (4 décembre)                             |
| À propos                | `/a-propos` (« Qui sommes-nous »)                                                                  | oui                                          |
| Actualités / Ressources | `/actualites`, `/ressources`                                                                       | oui                                          |
| Connexion / Inscription | `/auth`, `/inscription`, `/mot-de-passe-oublie`                                                    | oui                                          |
| Mon espace              | `/etudiant`, `/enseignant`, `/etablissement`, `/admin`                                             | oui                                          |
| Mandal IA               | `/etudiant/mandal-ia`                                                                              | oui                                          |

Anciennes adresses déjà redirigées : `/mandal-sup`, `/demande-inscription`,
`/education?rubrique=…`, `/education?niveau=…`, `/citoyennete?rubrique=…`,
`/culture?rubrique=…`, `/education/banque`, `/education/examens` et `/education/concours`
(vers `/examens-concours/…`), `/education/superieur` et `/education/bourses` (vers
`/orientation-bourses/…`).

## Plan par étapes

| Étape                           | Contenu                                                                                                                                                                                                                                                                                                                                                      | État                  |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------- |
| 1. Audit                        | `docs/AUDIT.md`                                                                                                                                                                                                                                                                                                                                              | fait                  |
| 2. Architecture                 | ce document                                                                                                                                                                                                                                                                                                                                                  | fait                  |
| 3. Design et pages publiques    | Fait : couleurs du logo, fond blanc, en-tête unique avec menus déroulants, bannières, onglets « Examens & Concours », « Orientation & Bourses » et « Parrainage », pages Partenaires et FAQ, accueil (recherche, publics, académies, FAQ), lien d'évitement clavier. Reste : audit d'accessibilité complet ; mode sombre écarté (fond blanc demandé partout) | en grande partie fait |
| 4. Modules métier               | Parrainage complet (dossiers, statuts, pièces privées, parrains, rapports) ; concours et bourses en base avec source et date de vérification ; suppression des cours fictifs ; validation éditoriale                                                                                                                                                         | à faire, par priorité |
| 5. Sécurité, tests, performance | Fait : anti-spam des formulaires, classement avec consentement, 21 tests unitaires dans la CI, migration testée sur PostgreSQL local (`docs/TESTS.md`). Reste : tests de parcours navigateur, zod 4, mesures de performance                                                                                                                                  | en cours              |
| 6. Documentation et déploiement | Installation locale, déploiement, rôles, services externes, limites connues                                                                                                                                                                                                                                                                                  | commencé (`docs/`)    |

## Décisions à prendre par l'équipe M'ANDAL

1. **Parrainage** : critères d'éligibilité, qui évalue les dossiers, paiements en ligne ou
   non (et par quel opérateur : Orange Money, MTN MoMo…).
2. **Mandal IA** : garder Gemini (gratuit, réservé aux 18 ans et plus) ou passer à un
   fournisseur payant autorisant les mineurs.
3. **Concours et bourses** : qui vérifie et met à jour les dates (rôle éditeur).
4. **Textes juridiques** : relecture par un juriste (Cameroun) avant ouverture large.
