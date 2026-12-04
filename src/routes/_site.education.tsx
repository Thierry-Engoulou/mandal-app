import { createFileRoute, redirect } from "@tanstack/react-router";
import { z } from "zod";
import { enTetePage } from "@/lib/seo";
import { SommaireEducation } from "@/components/site/pages-education";

export const Route = createFileRoute("/_site/education")({
  // Anciennes adresses (?niveau=… et ?rubrique=…) : redirigées vers les nouvelles.
  validateSearch: (search) =>
    z.object({ niveau: z.string().optional(), rubrique: z.string().optional() }).parse(search),
  beforeLoad: ({ search }) => {
    if (search.niveau)
      throw redirect({
        to: "/education/classe/$classe",
        params: { classe: search.niveau },
        replace: true,
      });
    if (search.rubrique)
      throw redirect({
        to: "/education/$rubrique",
        params: { rubrique: search.rubrique },
        replace: true,
      });
  },
  head: () =>
    enTetePage({
      titre: "Éducation",
      description:
        "Enseignement général et technique, banque d'épreuves, concours des grandes écoles, études supérieures et bourses.",
      chemin: "/education",
    }),
  component: () => <SommaireEducation />,
});
