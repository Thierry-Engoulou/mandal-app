import { createFileRoute, redirect } from "@tanstack/react-router";

// M'Andal'Sup est désormais une rubrique de la page Éducation.
export const Route = createFileRoute("/_site/mandal-sup")({
  beforeLoad: () => {
    throw redirect({
      to: "/education/$rubrique",
      params: { rubrique: "superieur" },
      replace: true,
    });
  },
});
