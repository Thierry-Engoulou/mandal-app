import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { RUBRIQUES_EXAMENS, titreRubrique } from "@/lib/menus-site";
import { SommaireAcademie } from "@/components/site/pages-education";

// Une rubrique de « Examens & Concours » : /examens-concours/<rubrique>.
export const Route = createFileRoute("/_site/examens-concours_/$rubrique")({
  beforeLoad: ({ params }) => {
    if (!RUBRIQUES_EXAMENS.some((r) => r.rubrique === params.rubrique))
      throw redirect({ to: "/examens-concours", replace: true });
  },
  head: ({ params }) =>
    enTetePage({
      titre: `${titreRubrique("/examens-concours", params.rubrique) ?? "Examens & Concours"} : Examens & Concours`,
      chemin: `/examens-concours/${params.rubrique}`,
    }),
  component: Rubrique,
});

function Rubrique() {
  const { rubrique } = Route.useParams();
  return <SommaireAcademie groupe="examens" ouverte={rubrique} />;
}
