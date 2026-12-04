import { createFileRoute, redirect } from "@tanstack/react-router";
import { z } from "zod";
import { enTetePage } from "@/lib/seo";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CITOYENNETE } from "@/lib/volets";

export const SOUS_TITRE_CITOYENNETE =
  "Comprendre ses droits, ses devoirs et l'engagement civique pour construire une nation forte, tolérante et solidaire.";

export const Route = createFileRoute("/_site/citoyennete")({
  // Ancienne adresse (?rubrique=…) : redirigée vers /citoyennete/<rubrique>.
  validateSearch: (search) => z.object({ rubrique: z.string().optional() }).parse(search),
  beforeLoad: ({ search }) => {
    if (search.rubrique)
      throw redirect({
        to: "/citoyennete/$rubrique",
        params: { rubrique: search.rubrique },
        replace: true,
      });
  },
  head: () =>
    enTetePage({
      titre: "Citoyenneté",
      description:
        "La Constitution, les droits et les devoirs, la lutte contre la corruption et le vivre-ensemble.",
      chemin: "/citoyennete",
    }),
  component: () => (
    <PageVolet
      titre="Citoyenneté"
      sousTitre={SOUS_TITRE_CITOYENNETE}
      categorie="citoyennete"
      rubriques={RUBRIQUES_CITOYENNETE}
    />
  ),
});
