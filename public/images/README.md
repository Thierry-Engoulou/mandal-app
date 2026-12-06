# Images du site

Toutes les images du site sont ici, au format WebP (plus léger), rangées par usage :

| Dossier                        | Contenu                                                                                                           |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------- |
| `accueil/`                     | Photo de la page d'accueil                                                                                        |
| `bannieres/`                   | Bannières des onglets (photos du Cameroun, Wikimedia Commons, CC BY-SA 4.0 : crédits dans `src/lib/bannieres.ts`) |
| `galerie/`                     | Photos des Awards livrées avec le site (la galerie gérée dans /admin/galerie est dans Supabase)                   |
| `annonces/`                    | Visuels des annonces de l'accueil                                                                                 |
| `partenaires/`                 | Logos des partenaires                                                                                             |
| `partage/`                     | Image d'aperçu des liens partagés (JPEG 1200 × 630, lu par toutes les applications)                               |
| `logo-mandal.webp`             | Logo M'ANDAL                                                                                                      |
| `logo-mandal-transparent.webp` | Logo M'ANDAL à fond transparent (utilisé sur le site, barre bleu pâle)                                            |

Les icônes de l'application (`favicon.png`, `icon-192.png`, `icon-512.png`, `apple-touch-icon.png`)
restent à la racine de `public/`, au format PNG exigé par les navigateurs et les téléphones.

## cartes/

Photos des 6 cartes de l'accueil (académies et parrainage), Wikimedia Commons, licences CC BY / CC BY-SA. Auteurs et licences : `CARTES` dans `src/lib/bannieres.ts`, affichés sur la page Crédits photos.
