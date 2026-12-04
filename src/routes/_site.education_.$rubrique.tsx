import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { RUBRIQUES_EDUCATION, titreRubrique } from "@/lib/menus-site";
import { SommaireEducation } from "@/components/site/pages-education";

// Une rubrique du volet Éducation : /education/general, /education/concours…
export const Route = createFileRoute("/_site/education_/$rubrique")({
  beforeLoad: ({ params }) => {
    // L'ancienne rubrique « banque » est fusionnée avec « examens ».
    if (params.rubrique === "banque")
      throw redirect({
        to: "/education/$rubrique",
        params: { rubrique: "examens" },
        replace: true,
      });
    if (!RUBRIQUES_EDUCATION.some((r) => r.rubrique === params.rubrique))
      throw redirect({ to: "/education", replace: true });
  },
  head: ({ params }) =>
    enTetePage({
      titre: `${titreRubrique("/education", params.rubrique) ?? "Éducation"} : Éducation`,
      chemin: `/education/${params.rubrique}`,
    }),
  component: RubriqueEducation,
});

function RubriqueEducation() {
  const { rubrique } = Route.useParams();
  return <SommaireEducation ouverte={rubrique} />;
}
