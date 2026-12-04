import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CITOYENNETE } from "@/lib/volets";
import { SOUS_TITRE_CITOYENNETE } from "./_site.citoyennete";

// Une rubrique du volet Citoyenneté : /citoyennete/<rubrique>.
export const Route = createFileRoute("/_site/citoyennete_/$rubrique")({
  beforeLoad: ({ params }) => {
    if (!RUBRIQUES_CITOYENNETE.some((r) => r.id === params.rubrique))
      throw redirect({ to: "/citoyennete", replace: true });
  },
  head: ({ params }) => {
    const r = RUBRIQUES_CITOYENNETE.find((x) => x.id === params.rubrique);
    return enTetePage({
      titre: r ? `${r.titre} : Citoyenneté` : "Citoyenneté",
      description: r?.resume,
      chemin: `/citoyennete/${params.rubrique}`,
    });
  },
  component: Rubrique,
});

function Rubrique() {
  const { rubrique } = Route.useParams();
  return (
    <PageVolet
      titre="Citoyenneté"
      sousTitre={SOUS_TITRE_CITOYENNETE}
      categorie="citoyennete"
      rubriques={RUBRIQUES_CITOYENNETE}
      ouverte={rubrique}
    />
  );
}
