import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { SommaireAcademie } from "@/components/site/pages-education";

export const Route = createFileRoute("/_site/orientation-bourses")({
  head: () =>
    enTetePage({
      titre: "Orientation & Bourses",
      description:
        "Universités et grandes écoles du Cameroun, concours nationaux, bourses d'études à l'étranger et fiches métiers.",
      chemin: "/orientation-bourses",
    }),
  component: () => <SommaireAcademie groupe="orientation" />,
});
