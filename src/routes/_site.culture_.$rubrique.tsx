import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { PageVolet } from "@/components/site/page-volet";
import { RUBRIQUES_CULTURE } from "@/lib/volets";
import { SOUS_TITRE_CULTURE } from "./_site.culture";

// Une rubrique du volet Culture : /culture/<rubrique>.
export const Route = createFileRoute("/_site/culture_/$rubrique")({
  beforeLoad: ({ params }) => {
    if (!RUBRIQUES_CULTURE.some((r) => r.id === params.rubrique))
      throw redirect({ to: "/culture", replace: true });
  },
  head: ({ params }) => {
    const r = RUBRIQUES_CULTURE.find((x) => x.id === params.rubrique);
    return enTetePage({
      titre: r ? `${r.titre} : Culture` : "Culture",
      description: r?.resume,
      chemin: `/culture/${params.rubrique}`,
    });
  },
  component: Rubrique,
});

function Rubrique() {
  const { rubrique } = Route.useParams();
  return (
    <PageVolet
      titre="Culture"
      sousTitre={SOUS_TITRE_CULTURE}
      categorie="culture"
      rubriques={RUBRIQUES_CULTURE}
      ouverte={rubrique}
    />
  );
}
