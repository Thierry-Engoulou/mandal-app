# Rôles et fonctionnalités

Le rôle est stocké dans `profiles.role`. Il ne peut être changé que par un
administrateur (règle imposée en base par un déclencheur).

| Rôle                                                             | Comment on l'obtient                                                                                    | Espace           | Ce qu'il peut faire                                                                                                                                                                                                                          |
| ---------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- | ---------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Visiteur (non connecté)                                          |                                                                                                         | site public      | Lire les académies, la banque d'épreuves (télécharger), les actualités, les ressources ; écrire via le contact ; demander un parrainage ; s'abonner à la lettre                                                                              |
| Élève (`student`)                                                | Inscription en choisissant « Élève ou étudiant »                                                        | `/etudiant`      | Cours de sa classe, simulations, banque d'épreuves, épreuves à composer, examens, Mandal IA (18 ans et plus), correction de copie, épreuves blanches, orientation, messagerie, classement (nom affiché seulement s'il l'accepte), paramètres |
| Enseignant (`teacher`)                                           | Inscription « Enseignant », puis validation par l'équipe ou le chef d'établissement                     | `/enseignant`    | Programmes et chapitres, classes et élèves, épreuves et examens, banque d'épreuves (dépôts soumis à validation), médiathèque, messagerie                                                                                                     |
| Chef d'établissement (`chef_etablissement`)                      | Attribué par un administrateur                                                                          | `/etablissement` | Classes, utilisateurs de l'établissement, validation des enseignants et des contenus, statistiques, alertes                                                                                                                                  |
| Administrateur (`admin`) et super administrateur (`super_admin`) | Attribué par un administrateur ; seul un super administrateur peut modifier le rôle d'un administrateur | `/admin`         | Utilisateurs et rôles, demandes de parrainage, banque d'épreuves (import en masse), galerie, actualités, ressources, concours et bourses, messages et abonnés                                                                                |

## Données personnelles visibles par rôle

- Un élève ne voit que son propre profil, et les profils de son établissement
  quand les règles d'accès le permettent ; dans le classement, les autres élèves
  sont « Élève anonyme » sauf s'ils ont accepté d'afficher leur nom.
- Les demandes de parrainage, les messages de contact et la liste des abonnés ne
  sont lisibles que par les administrateurs.
- Aucune liste d'élèves n'est publique.
