import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { z } from "zod";
import { PageBanniere } from "@/components/site/page-banniere";
import { BANNIERES } from "@/lib/bannieres";
import { BanqueExplorer } from "@/components/banque/banque-explorer";
import { BanqueAvecOnglets } from "@/components/banque/banque-par-annee";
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
  head: () =>
    enTetePage({
      titre: "Banque d'épreuves : BEPC, Probatoire, Bac, GCE",
      description:
        "Télécharge gratuitement des épreuves d'examens camerounais (BEPC, Probatoire, Baccalauréat, GCE O/A Level, concours) et des devoirs, avec leurs corrigés.",
      chemin: "/banque-epreuves",
    }),
  component: BanqueEpreuvesPage,
});

function BanqueEpreuvesPage() {
  const search = Route.useSearch();
  const navigate = Route.useNavigate();

  return (
    <div className="bg-white text-foreground">
      <PageBanniere
        banniere={BANNIERES.banque}
        titre="Banque d'épreuves"
        sousTitre="BEPC, CAP, Probatoire, Baccalauréat, GCE et concours : cherche ton épreuve, consulte-la et télécharge-la en PDF, avec son corrigé quand il existe."
        fil={[{ label: "Éducation", to: "/education" }, { label: "Banque d'épreuves" }]}
      />

      <main className="mx-auto max-w-6xl space-y-8 px-4 py-10">
        <BanqueAvecOnglets
          rechercheParDefaut={
            !!(search.q || search.matiere || search.classe || search.type || search.annee)
          }
          recherche={
            <BanqueExplorer
              initial={search}
              onFiltresChange={(f) => void navigate({ search: f, replace: true })}
            />
          }
        />

        <section className="grid gap-4 rounded-2xl border border-border bg-white p-6 md:grid-cols-3">
          <Atout titre="Téléchargement gratuit">
            Toutes les épreuves publiées sont téléchargeables gratuitement avec un compte M'ANDAL.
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
