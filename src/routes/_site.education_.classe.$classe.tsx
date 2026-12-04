import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { TOUS_LES_PARCOURS } from "@/lib/education-structure";
import { PageParcours } from "@/components/site/pages-education";

// Page d'une classe, d'une filière ou d'une préparation : /education/classe/tle-c…
export const Route = createFileRoute("/_site/education_/classe/$classe")({
  beforeLoad: ({ params }) => {
    if (!TOUS_LES_PARCOURS.some((p) => p.id === params.classe))
      throw redirect({ to: "/education", replace: true });
  },
  head: ({ params }) => {
    const p = TOUS_LES_PARCOURS.find((x) => x.id === params.classe);
    return enTetePage({
      titre: p ? `${p.nom} : matières et chapitres` : "Éducation",
      description: p
        ? `${p.sousTitre} : les matières, les chapitres et les cours M'ANDAL.`
        : undefined,
      chemin: `/education/classe/${params.classe}`,
    });
  },
  component: ClasseEducation,
});

function ClasseEducation() {
  const { classe } = Route.useParams();
  const parcours = TOUS_LES_PARCOURS.find((p) => p.id === classe)!;
  return <PageParcours parcours={parcours} />;
}
