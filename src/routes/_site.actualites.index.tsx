import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { PageBanniere } from "@/components/site/page-banniere";
import { BANNIERES } from "@/lib/bannieres";
import {
  CATEGORIES_ARTICLES,
  chargerArticles,
  urlPublique,
  type Article,
} from "@/lib/contenus-site";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/_site/actualites/")({
  validateSearch: (s) => z.object({ categorie: z.string().optional() }).parse(s),
  head: () =>
    enTetePage({
      titre: "Actualités",
      description: "Concours, résultats, événements et vie du programme M'ANDAL.",
      chemin: "/actualites",
    }),
  component: ActualitesPage,
});

export function dateArticle(a: Article) {
  return new Date(a.publie_le ?? a.created_at).toLocaleDateString("fr-FR", {
    day: "numeric",
    month: "long",
    year: "numeric",
  });
}

export function CarteArticle({ article: a }: { article: Article }) {
  return (
    <Link
      to="/actualites/$slug"
      params={{ slug: a.slug }}
      className="group flex flex-col overflow-hidden rounded-2xl border border-border bg-white transition hover:border-primary hover:shadow-md"
    >
      {a.image_chemin ? (
        <img
          src={urlPublique("actualites", a.image_chemin)}
          alt=""
          loading="lazy"
          className="aspect-video w-full object-cover"
        />
      ) : null}
      <div className="flex flex-1 flex-col p-5">
        <p className="text-xs font-semibold uppercase tracking-wide text-primary">
          {CATEGORIES_ARTICLES[a.categorie as keyof typeof CATEGORIES_ARTICLES] ?? a.categorie}
          <span className="font-normal normal-case tracking-normal text-muted-foreground">
            {" "}
            · {dateArticle(a)}
          </span>
        </p>
        <h3 className="mt-2 font-display text-lg font-bold text-navy group-hover:text-primary">
          {a.titre}
        </h3>
        {a.resume ? (
          <p className="mt-2 line-clamp-3 text-sm text-muted-foreground">{a.resume}</p>
        ) : null}
      </div>
    </Link>
  );
}

function ActualitesPage() {
  const { categorie } = Route.useSearch();
  const {
    data = [],
    isLoading,
    error,
  } = useQuery({
    queryKey: ["articles", categorie],
    queryFn: () => chargerArticles({ categorie }),
    retry: false,
  });

  return (
    <>
      <PageBanniere
        banniere={BANNIERES.actualites}
        titre="Actualités"
        sousTitre="Concours, résultats, événements et vie du programme M'ANDAL."
        fil={[{ label: "Actualités" }]}
      />
      <main className="mx-auto max-w-7xl px-5 py-10 lg:px-8">
        <div className="flex flex-wrap gap-2">
          {[[undefined, "Toutes"] as const, ...Object.entries(CATEGORIES_ARTICLES)].map(
            ([cle, libelle]) => (
              <Link
                key={cle ?? "toutes"}
                to="/actualites"
                search={{ categorie: cle }}
                className={cn(
                  "rounded-full border px-4 py-1.5 text-sm font-semibold transition-colors",
                  categorie === cle
                    ? "border-primary bg-primary text-white"
                    : "border-border text-foreground hover:border-primary hover:text-primary",
                )}
              >
                {libelle}
              </Link>
            ),
          )}
        </div>

        <div className="mt-8">
          {isLoading ? (
            <p className="text-sm text-muted-foreground">Chargement…</p>
          ) : error || data.length === 0 ? (
            <p className="rounded-2xl border border-dashed border-border p-10 text-center text-sm text-muted-foreground">
              Aucun article publié pour le moment.
            </p>
          ) : (
            <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
              {data.map((a) => (
                <CarteArticle key={a.id} article={a} />
              ))}
            </div>
          )}
        </div>
      </main>
    </>
  );
}
