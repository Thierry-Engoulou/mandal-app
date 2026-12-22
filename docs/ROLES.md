# Rôles et fonctionnalités

Le rôle est stocké dans `profiles.role`. Il ne peut être changé que par un
administrateur (règle imposée en base par un déclencheur).

| Rôle                                                             | Comment on l'obtient                                                                                    | Espace           | Ce qu'il peut faire                                                                                                                                                                                                                                                      |
| ---------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- | ---------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Visiteur (non connecté)                                          |                                                                                                         | site public      | Lire les académies, parcourir la banque d'épreuves (télécharger demande un compte), les actualités, les ressources ; écrire via le contact ; demander un parrainage ; s'abonner à la lettre                                                                              |
| Élève (`student`)                                                | Inscription en choisissant « Élève ou étudiant »                                                        | `/etudiant`      | Cours de sa classe, simulations, banque d'épreuves, épreuves à composer, examens, Mandal IA (18 ans et plus), correction de copie, épreuves blanches, orientation, messagerie, classement (nom affiché seulement s'il l'accepte), paramètres                             |
| Enseignant (`teacher`)                                           | Inscription « Enseignant », puis validation par l'équipe ou le chef d'établissement                     | `/enseignant`    | Programmes et chapitres, classes et élèves, épreuves et examens, banque d'épreuves (dépôts soumis à validation), médiathèque, messagerie                                                                                                                                 |
| Chef d'établissement (`chef_etablissement`)                      | Attribué par un administrateur                                                                          | `/etablissement` | Classes, utilisateurs de l'établissement, validation des enseignants et des contenus, statistiques, alertes                                                                                                                                                              |
| Administrateur (`admin`) et super administrateur (`super_admin`) | Attribué par un administrateur ; seul un super administrateur peut modifier le rôle d'un administrateur | `/admin`         | Utilisateurs et rôles, demandes de parrainage, banque d'épreuves (import en masse), galerie, actualités, ressources, concours et bourses, messages et abonnés, inscrits, progression des élèves ; accès à l'espace élève et à l'espace enseignant (chargement des cours) |

## Données personnelles visibles par rôle

- Un élève ne voit que son propre profil, et les profils de son établissement
  quand les règles d'accès le permettent ; dans le classement, les autres élèves
  sont « Élève anonyme » sauf s'ils ont accepté d'afficher leur nom.
- Les demandes de parrainage, les messages de contact et la liste des abonnés ne
  sont lisibles que par les administrateurs.
- Aucune liste d'élèves n'est publique.
- Tout compte élève ou enseignant doit avoir rempli sa fiche d'inscription
  (sexe, date de naissance, téléphone, localité, statut, établissement) avant
  d'accéder au contenu ; un compte créé avec Google la remplit à la première
  connexion.
- La progression (leçons terminées, notes des quiz) est visible par l'élève,
  l'administration, et l'équipe pédagogique de son établissement.
- Espace parent (`/etudiant/parent`, comptes au statut « Parent ») : un parent
  ne suit un enfant qu'avec le code que l'enfant lui donne (Paramètres, « Code
  pour mes parents »). Le lien est gardé dans les `app_metadata` des comptes,
  modifiables seulement par le serveur. L'enfant voit qui le suit et peut retirer
  l'accès ; un nouveau code invalide l'ancien. Le parent voit la progression de
  l'enfant et, pour sa classe, la moyenne et le rang, sans aucun nom, et
  seulement à partir de 3 élèves notés. L'administration voit tous les liens
  (`/admin/parents`) et peut ouvrir l'espace d'un parent en lecture seule.
