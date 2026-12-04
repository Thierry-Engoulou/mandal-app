import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { PageBanniere } from "@/components/site/page-banniere";
import { ListeFaq } from "@/components/site/faq";

export const Route = createFileRoute("/_site/faq")({
  head: () =>
    enTetePage({
      titre: "Questions fréquentes",
      description: "Les réponses aux questions les plus fréquentes sur M'ANDAL.",
      chemin: "/faq",
    }),
  component: () => (
    <>
      <PageBanniere titre="Questions fréquentes" fil={[{ label: "Questions fréquentes" }]} />
      <main className="mx-auto max-w-3xl px-5 py-10 lg:py-14">
        <ListeFaq />
      </main>
    </>
  ),
});
