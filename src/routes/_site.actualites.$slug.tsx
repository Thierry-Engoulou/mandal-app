import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { useQuery } from "@tanstack/react-query";
import { ArrowLeft } from "lucide-react";
import { MathText } from "@/components/math-text";
import { FilAriane } from "@/components/site/fil-ariane";
import { Partager } from "@/components/site/partager";
import { CATEGORIES_ARTICLES, chargerArticle, urlPublique } from "@/lib/contenus-site";
import { dateArticle } from "./_site.actualites.index";

export const Route = createFileRoute("/_site/actualites/$slug")({
  head: () => enTetePage({ titre: "Actualités", chemin: "/actualites" }),
  component: ArticlePage,
});

function ArticlePage() {
  const { slug } = Route.useParams();
  const { data: a, isLoading } = useQuery({
    queryKey: ["article", slug],
    queryFn: () => chargerArticle(slug),
    retry: false,
  });

  if (isLoading)
    return (
      <p className="mx-auto max-w-3xl px-5 py-16 text-sm text-muted-foreground">Chargement…</p>
    );
  if (!a)
    return (
      <main className="mx-auto max-w-3xl px-5 py-16">
        <p className="text-muted-foreground">Cet article n'existe pas ou n'est plus publié.</p>
        <Link
          to="/actualites"
          className="mt-4 inline-block font-semibold text-primary hover:underline"
        >
          Toutes les actualités
        </Link>
      </main>
    );

  return (
    <main className="mx-auto max-w-3xl px-5 py-10 lg:py-14">
      <title>{`${a.titre}, M'ANDAL`}</title>
      <FilAriane etapes={[{ label: "Actualités", to: "/actualites" }, { label: a.titre }]} />
      <p className="mt-6 text-xs font-semibold uppercase tracking-wide text-primary">
        {CATEGORIES_ARTICLES[a.categorie as keyof typeof CATEGORIES_ARTICLES] ?? a.categorie}
        <span className="font-normal normal-case tracking-normal text-muted-foreground">
          {" "}
          · {dateArticle(a)}
        </span>
      </p>
      <h1 className="mt-2 font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
        {a.titre}
      </h1>
      {a.resume ? <p className="mt-3 text-lg text-foreground/80">{a.resume}</p> : null}
      <Partager titre={a.titre} chemin={`/actualites/${a.slug}`} className="mt-5" />
      {a.image_chemin ? (
        <img
          src={urlPublique("actualites", a.image_chemin)}
          alt=""
          className="mt-8 w-full rounded-2xl object-cover"
        />
      ) : null}
      <div className="mt-8 text-[15px] leading-relaxed">
        <MathText text={a.contenu} />
      </div>
      <Link
        to="/actualites"
        className="mt-10 inline-flex items-center gap-1.5 text-sm font-semibold text-primary hover:underline"
      >
        <ArrowLeft className="size-4" /> Toutes les actualités
      </Link>
    </main>
  );
}
