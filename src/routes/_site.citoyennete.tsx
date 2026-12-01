import { createFileRoute } from "@tanstack/react-router";
import { z } from "zod";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CITOYENNETE } from "@/lib/volets";

export const Route = createFileRoute("/_site/citoyennete")({
  validateSearch: (search) => z.object({ rubrique: z.string().optional() }).parse(search),
  head: () => ({
    meta: [
      { title: "Citoyenneté, M'ANDAL" },
      {
        name: "description",
        content:
          "La Constitution, les droits et les devoirs, la lutte contre la corruption et le vivre-ensemble.",
      },
    ],
  }),
  component: CitoyennetePage,
});

function CitoyennetePage() {
  const { rubrique } = Route.useSearch();
  return (
    <PageVolet
      titre="Citoyenneté"
      sousTitre="Comprendre ses droits, ses devoirs et l'engagement civique pour construire une nation forte, tolérante et solidaire."
      categorie="citoyennete"
      rubriques={RUBRIQUES_CITOYENNETE}
      ouverte={rubrique}
    />
  );
}
