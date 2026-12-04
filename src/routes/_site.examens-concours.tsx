import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { SommaireAcademie } from "@/components/site/pages-education";

export const Route = createFileRoute("/_site/examens-concours")({
  head: () =>
    enTetePage({
      titre: "Examens & Concours",
      description:
        "Anciens sujets et corrigés du BEPC, du Probatoire et du Baccalauréat, concours des grandes écoles du Cameroun, préparation et entraînement.",
      chemin: "/examens-concours",
    }),
  component: () => <SommaireAcademie groupe="examens" />,
});
