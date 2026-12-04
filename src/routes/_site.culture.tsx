import { createFileRoute, redirect } from "@tanstack/react-router";
import { z } from "zod";
import { enTetePage } from "@/lib/seo";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CULTURE } from "@/lib/volets";

export const SOUS_TITRE_CULTURE =
  "Valoriser le patrimoine africain et camerounais, son histoire et ceux qui l'ont façonné.";

export const Route = createFileRoute("/_site/culture")({
  // Ancienne adresse (?rubrique=…) : redirigée vers /culture/<rubrique>.
  validateSearch: (search) => z.object({ rubrique: z.string().optional() }).parse(search),
  beforeLoad: ({ search }) => {
    if (search.rubrique)
      throw redirect({
        to: "/culture/$rubrique",
        params: { rubrique: search.rubrique },
        replace: true,
      });
  },
  head: () =>
    enTetePage({
      titre: "Culture",
      description:
        "Histoire de l'Afrique, traditions orales, arts et grandes figures du Cameroun et du continent.",
      chemin: "/culture",
    }),
  component: () => (
    <PageVolet
      titre="Culture"
      sousTitre={SOUS_TITRE_CULTURE}
      categorie="culture"
      rubriques={RUBRIQUES_CULTURE}
    />
  ),
});
