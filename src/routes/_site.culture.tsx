import { createFileRoute } from "@tanstack/react-router";
import { z } from "zod";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CULTURE } from "@/lib/volets";

export const Route = createFileRoute("/_site/culture")({
  validateSearch: (search) => z.object({ rubrique: z.string().optional() }).parse(search),
  head: () => ({
    meta: [
      { title: "Culture, M'ANDAL" },
      {
        name: "description",
        content:
          "Histoire de l'Afrique, traditions orales, arts et grandes figures du Cameroun et du continent.",
      },
    ],
  }),
  component: CulturePage,
});

function CulturePage() {
  const { rubrique } = Route.useSearch();
  return (
    <PageVolet
      titre="Culture"
      sousTitre="Valoriser le patrimoine africain et camerounais, son histoire et ceux qui l'ont façonné."
      categorie="culture"
      rubriques={RUBRIQUES_CULTURE}
      ouverte={rubrique}
    />
  );
}
