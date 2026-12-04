// Balises d'en-tête d'une page publique : le même titre et la même description
// pour l'onglet du navigateur, Google et les aperçus de liens partagés
// (WhatsApp, Facebook…), avec une image d'aperçu.
import { SITE_INFO } from "@/lib/site-info";

export const TITRE_SITE = "M'ANDAL : éducation, citoyenneté et culture";
export const DESCRIPTION_SITE =
  "Cours, épreuves corrigées, préparation aux examens et aux concours, citoyenneté et culture : la plateforme éducative M'ANDAL pour les élèves du Cameroun.";
const IMAGE_PARTAGE = "/images/partage/mandal.jpg";

export function enTetePage({
  titre,
  description = DESCRIPTION_SITE,
  chemin = "/",
  image = IMAGE_PARTAGE,
  indexer = true,
}: {
  /** Titre de la page ; « , M'ANDAL » est ajouté sauf pour l'accueil. */
  titre?: string;
  description?: string | undefined;
  chemin?: string;
  image?: string;
  indexer?: boolean;
}) {
  const titreComplet = titre ? `${titre}, M'ANDAL` : TITRE_SITE;
  const url = `${SITE_INFO.url}${chemin}`;
  const imageUrl = image.startsWith("http") ? image : `${SITE_INFO.url}${image}`;
  return {
    meta: [
      { title: titreComplet },
      { name: "description", content: description },
      { property: "og:title", content: titreComplet },
      { property: "og:description", content: description },
      { property: "og:type", content: "website" },
      { property: "og:url", content: url },
      { property: "og:site_name", content: "M'ANDAL" },
      { property: "og:locale", content: "fr_FR" },
      { property: "og:image", content: imageUrl },
      { name: "twitter:card", content: "summary_large_image" },
      { name: "twitter:title", content: titreComplet },
      { name: "twitter:description", content: description },
      { name: "twitter:image", content: imageUrl },
      ...(indexer ? [] : [{ name: "robots", content: "noindex" }]),
    ],
    links: [{ rel: "canonical", href: url }],
  };
}
