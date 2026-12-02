import { createFileRoute, Link } from "@tanstack/react-router";
import { z } from "zod";
import { BanqueExplorer } from "@/components/banque/banque-explorer";
import { Button } from "@/components/ui/button";

const searchSchema = z.object({
  q: z.string().max(200).optional(),
  matiere: z.string().max(80).optional(),
  classe: z.string().max(80).optional(),
  type: z.string().max(80).optional(),
  annee: z.coerce.number().int().min(1960).max(2100).optional(),
});

export const Route = createFileRoute("/_site/banque-epreuves")({
  validateSearch: (search) => searchSchema.parse(search),
  head: () => ({
    meta: [
      { title: "Banque d'épreuves : BEPC, Probatoire, Bac, GCE, M'ANDAL" },
      {
        name: "description",
        content:
          "Télécharge gratuitement des épreuves d'examens camerounais (BEPC, Probatoire, Baccalauréat, GCE O/A Level, concours) et des devoirs, avec leurs corrigés.",
      },
    ],
  }),
  component: BanqueEpreuvesPage,
});

function BanqueEpreuvesPage() {
  const search = Route.useSearch();
  const navigate = Route.useNavigate();

  return (
    <div className="bg-white text-foreground">
      <section className="py-10 sm:py-14">
        <div className="mx-auto max-w-4xl px-4 text-center">
          <p className="text-xs font-bold uppercase tracking-wider text-primary">
            Banque d'épreuves
          </p>
          <h1 className="mt-2 font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
            Les épreuves des examens, à télécharger gratuitement
          </h1>
          <p className="mt-3 text-muted-foreground">
            BEPC, CAP, Probatoire, Baccalauréat, GCE O Level et A Level, concours et devoirs de
            classe : cherche ton épreuve, consulte-la et télécharge-la en PDF, avec son corrigé
            quand il existe.
          </p>
        </div>
      </section>

      <main className="mx-auto max-w-6xl space-y-8 px-4 pb-16">
        <BanqueExplorer
          initial={search}
          onFiltresChange={(f) => void navigate({ search: f, replace: true })}
        />

        <section className="grid gap-4 rounded-2xl border border-border bg-white p-6 md:grid-cols-3">
          <Atout titre="Téléchargement libre">
            Toutes les épreuves publiées sont téléchargeables sans compte.
          </Atout>
          <Atout titre="Fais corriger ta copie">
            Avec un compte, photographie ta copie : Mandal IA la corrige et t'explique tes erreurs.
          </Atout>
          <Atout titre="Épreuves blanches">
            Mandal IA rédige de nouvelles épreuves sur le modèle de celles de la banque.
          </Atout>
          <div className="md:col-span-3">
            <Button asChild className="rounded-xl">
              <Link to="/inscription">Créer mon compte gratuit</Link>
            </Button>
          </div>
        </section>

        <p className="text-center text-xs text-muted-foreground">
          Les épreuves sont publiées à des fins pédagogiques, avec l'indication de leur source.
          Enseignant ? Connecte-toi pour proposer tes épreuves. Une erreur ou un fichier à retirer :
          voir les{" "}
          <Link to="/mentions-legales" className="underline">
            mentions légales
          </Link>
          .
        </p>
      </main>
    </div>
  );
}

function Atout({ titre, children }: { titre: string; children: React.ReactNode }) {
  return (
    <div className="space-y-1">
      <p className="font-semibold text-foreground">{titre}</p>
      <p className="text-sm text-muted-foreground">{children}</p>
    </div>
  );
}
