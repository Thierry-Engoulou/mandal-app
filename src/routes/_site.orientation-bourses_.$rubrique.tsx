import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { RUBRIQUES_ORIENTATION, titreRubrique } from "@/lib/menus-site";
import { SommaireAcademie } from "@/components/site/pages-education";

// Une rubrique de « Orientation & Bourses » : /orientation-bourses/<rubrique>.
export const Route = createFileRoute("/_site/orientation-bourses_/$rubrique")({
  beforeLoad: ({ params }) => {
    if (!RUBRIQUES_ORIENTATION.some((r) => r.rubrique === params.rubrique))
      throw redirect({ to: "/orientation-bourses", replace: true });
  },
  head: ({ params }) =>
    enTetePage({
      titre: `${titreRubrique("/orientation-bourses", params.rubrique) ?? "Orientation & Bourses"} : Orientation & Bourses`,
      chemin: `/orientation-bourses/${params.rubrique}`,
    }),
  component: Rubrique,
});

function Rubrique() {
  const { rubrique } = Route.useParams();
  return <SommaireAcademie groupe="orientation" ouverte={rubrique} />;
}
