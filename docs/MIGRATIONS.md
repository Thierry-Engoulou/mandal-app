# Modifier la base de données

Les modifications du schéma sont des fichiers SQL dans `supabase/migrations/`,
appliqués **à la main** dans l'éditeur SQL de Supabase (le projet n'utilise pas
la CLI Supabase pour déployer).

## Procédure

1. **Sauvegarder** : Supabase > Database > Backups (sauvegarde quotidienne sur les
   offres payantes). Sur l'offre gratuite, exporter au minimum les tables concernées
   (Table Editor > Export to CSV) avant toute modification.
2. **Tester** la migration sur une base PostgreSQL locale (voir `docs/TESTS.md`).
3. **Exécuter** le fichier dans Supabase > SQL Editor > New query > Run.
4. **Vérifier** que l'écran affiche « Success » et que la page concernée du site
   fonctionne.
5. En cas de problème, exécuter le script d'annulation correspondant dans
   `supabase/rollbacks/` (il porte le même numéro).

Les migrations sont écrites pour pouvoir être relancées sans dommage
(`IF NOT EXISTS`, `ON CONFLICT DO NOTHING`, `DROP … IF EXISTS`).

## Migrations récentes

| Fichier                                            | Contenu                                                                                                                                      | Annulation                          | État en production (4 déc. 2026) |
| -------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------- | -------------------------------- |
| `20261202090000_actualites_ressources_contact.sql` | Actualités, ressources, lettre d'information, messages de contact                                                                            |                                     | exécutée                         |
| `20261204090000_anti_spam_classement.sql`          | Limites d'envoi des formulaires, classement avec consentement                                                                                | `rollbacks/20261204090000_down.sql` | **à exécuter**                   |
| `20261205090000_concours_bourses.sql`              | Concours et bourses (source, date de vérification)                                                                                           | `rollbacks/20261205090000_down.sql` | **à exécuter**                   |
| `20261221090000_fiche_inscrits_connexions.sql`     | Fiche privée des inscrits (sexe, naissance, téléphone, localité, statut, établissement), journal des connexions (ville, appareil, 180 jours) | `rollbacks/20261221090000_down.sql` | **à exécuter**                   |
| `20261222090000_resultats_quiz.sql`                | Notes des quiz des leçons (chaque tentative, sur 20) pour le suivi de progression                                                            | `rollbacks/20261222090000_down.sql` | **à exécuter**                   |

Le site est écrit pour fonctionner avant comme après l'exécution d'une migration :
tant qu'elle n'est pas passée, l'ancien comportement reste en place.
