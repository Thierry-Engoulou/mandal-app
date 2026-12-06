import { createFileRoute, Link } from "@tanstack/react-router";
import { ExternalLink } from "lucide-react";
import { enTetePage } from "@/lib/seo";
import { PageBanniere } from "@/components/site/page-banniere";
import { Button } from "@/components/ui/button";
import { PARTENAIRES } from "@/lib/partenaires";
import { lienWhatsApp } from "@/lib/whatsapp";
import { SITE_INFO } from "@/lib/site-info";

export const Route = createFileRoute("/_site/partenaires")({
  head: () =>
    enTetePage({
      titre: "Partenaires",
      description: "Les organisations qui portent et soutiennent le programme M'ANDAL.",
      chemin: "/partenaires",
    }),
  component: PartenairesPage,
});

function PartenairesPage() {
  return (
    <>
      <PageBanniere
        titre="Partenaires"
        sousTitre="Les organisations qui portent et soutiennent le programme M'ANDAL."
        fil={[{ label: "Partenaires" }]}
      />
      <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
        <ul className="grid gap-5 sm:grid-cols-2">
          {PARTENAIRES.map((p) => (
            <li key={p.nom} className="flex gap-4 rounded-2xl border border-border bg-white p-5">
              <span className="flex size-20 shrink-0 items-center justify-center rounded-xl border border-border bg-white p-2">
                <img
                  src={p.src}
                  alt={`Logo ${p.nom}`}
                  className="max-h-full max-w-full object-contain"
                />
              </span>
              <div>
                <h2 className="font-display text-lg font-bold text-navy">{p.nom}</h2>
                <p className="mt-1 text-sm text-muted-foreground">{p.role}</p>
                {p.site ? (
                  <a
                    href={p.site}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="mt-2 inline-flex items-center gap-1.5 text-sm font-semibold text-primary hover:underline"
                  >
                    <ExternalLink className="size-3.5" /> Site officiel
                  </a>
                ) : null}
              </div>
            </li>
          ))}
        </ul>

        <section className="mt-12 rounded-2xl border border-border bg-secondary/60 p-7">
          <h2 className="font-display text-xl font-bold text-navy">Devenir partenaire</h2>
          <p className="mt-2 max-w-2xl text-sm text-muted-foreground">
            Entreprises, fondations, établissements, associations : vous pouvez soutenir le
            programme, parrainer des élèves ou contribuer aux contenus. Écrivez-nous pour en parler.
          </p>
          <div className="mt-4 flex flex-wrap gap-3">
            <Button asChild className="rounded-full font-semibold">
              <Link to="/contact">Nous écrire</Link>
            </Button>
            <Button asChild variant="outline" className="rounded-full font-semibold">
              <a
                href={lienWhatsApp(
                  "Bonjour M'ANDAL, nous souhaitons devenir partenaires.",
                  SITE_INFO.whatsappParrainage,
                )}
                target="_blank"
                rel="noopener noreferrer"
              >
                WhatsApp
              </a>
            </Button>
          </div>
        </section>
      </main>
    </>
  );
}
