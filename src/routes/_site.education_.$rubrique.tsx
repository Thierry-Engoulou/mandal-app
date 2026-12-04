import { createFileRoute, redirect } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import {
  RUBRIQUES_EDUCATION,
  RUBRIQUES_EXAMENS,
  RUBRIQUES_ORIENTATION,
  titreRubrique,
} from "@/lib/menus-site";
import { SommaireAcademie } from "@/components/site/pages-education";

// Une rubrique de l'Académie Éducation : /education/general, /education/technique.
// Les rubriques déplacées vers « Examens & Concours » et « Orientation & Bourses »
// sont redirigées vers leur nouvelle adresse.
export const Route = createFileRoute("/_site/education_/$rubrique")({
  beforeLoad: ({ params }) => {
    const r = params.rubrique === "banque" ? "examens" : params.rubrique;
    if (RUBRIQUES_EXAMENS.some((x) => x.rubrique === r))
      throw redirect({ to: "/examens-concours/$rubrique", params: { rubrique: r }, replace: true });
    if (RUBRIQUES_ORIENTATION.some((x) => x.rubrique === r))
      throw redirect({
        to: "/orientation-bourses/$rubrique",
        params: { rubrique: r },
        replace: true,
      });
    if (!RUBRIQUES_EDUCATION.some((x) => x.rubrique === r))
      throw redirect({ to: "/education", replace: true });
  },
  head: ({ params }) =>
    enTetePage({
      titre: `${titreRubrique("/education", params.rubrique) ?? "Éducation"} : Académie Éducation`,
      chemin: `/education/${params.rubrique}`,
    }),
  component: RubriqueEducation,
});

function RubriqueEducation() {
  const { rubrique } = Route.useParams();
  return <SommaireAcademie groupe="education" ouverte={rubrique} />;
}
