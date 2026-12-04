import { createFileRoute, redirect } from "@tanstack/react-router";

// M'Andal'Sup est désormais une rubrique de « Orientation & Bourses ».
export const Route = createFileRoute("/_site/mandal-sup")({
  beforeLoad: () => {
    throw redirect({
      to: "/orientation-bourses/$rubrique",
      params: { rubrique: "superieur" },
      replace: true,
    });
  },
});
