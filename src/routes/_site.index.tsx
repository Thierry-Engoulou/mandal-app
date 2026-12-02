import { createFileRoute, Link } from "@tanstack/react-router";
import { queryOptions, useQuery } from "@tanstack/react-query";
import { ArrowRight } from "lucide-react";
import classroomImage from "@/assets/mandal-classroom.jpg";
import { AnnouncementsCarousel } from "@/components/announcements-carousel";
import { MandalSponsorshipSection } from "@/components/mandal-sponsorship-section";
import { GalerieDefilante } from "@/components/galerie-defilante";
import { listOlympiads } from "@/lib/site-content.functions";
import { chargerArticles } from "@/lib/contenus-site";
import { CarteArticle } from "./_site.actualites.index";

const olympiadsQuery = queryOptions({ queryKey: ["olympiads"], queryFn: () => listOlympiads() });

export const Route = createFileRoute("/_site/")({
  loader: async ({ context }) => {
    await Promise.all([context.queryClient.ensureQueryData(olympiadsQuery)]);
  },
  head: () => ({
    meta: [
      { title: "M'ANDAL : éducation, citoyenneté et culture" },
      {
        name: "description",
        content:
          "M'ANDAL : Démocratiser le soutien scolaire et l'excellence académique pour tous au Cameroun.",
      },
      { property: "og:title", content: "M'ANDAL, Apprendre avec sourire et rigueur" },
      {
        property: "og:description",
        content:
          "Plateforme pédagogique complète : Éducation, Citoyenneté, Culture et Parrainage d'élèves méritants.",
      },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
    ],
  }),
  component: HomePage,
});

function Hero() {
  return (
    <section className="relative overflow-hidden bg-white">
      <img
        src={classroomImage}
        alt="Une enseignante accompagne des élèves en classe"
        width={1600}
        height={1104}
        className="absolute inset-0 h-full w-full object-cover object-center"
        loading="eager"
        fetchPriority="high"
      />
      {/* Voile clair : l'image reste lumineuse et le texte lisible. */}
      <div className="absolute inset-0 bg-gradient-to-t from-white via-white/75 to-white/30" />
      <div className="relative mx-auto flex min-h-[70vh] w-full max-w-5xl flex-col items-center justify-end px-5 pb-16 pt-28 text-center sm:min-h-[75vh] lg:pb-20">
        <h1 className="animate-fade-up font-display text-4xl font-extrabold leading-[1.1] text-navy sm:text-6xl lg:text-7xl">
          Apprendre avec sourire et rigueur.
        </h1>
        <p className="mt-6 max-w-3xl text-lg leading-relaxed text-foreground/85 sm:text-xl">
          Démocratiser le soutien scolaire et la réussite aux examens et grands concours nationaux
          face aux défis socio-économiques actuels.
        </p>
        <div className="animate-fade-up mt-8 flex flex-wrap items-center justify-center gap-3 [animation-delay:120ms]">
          {VOLETS.map((v) => (
            <Link
              key={v.to}
              to={v.to}
              className="rounded-full border-2 border-primary bg-white px-6 py-3 text-base font-bold text-primary transition-colors hover:bg-primary hover:text-white"
            >
              {v.titre}
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
}

const VOLETS = [
  {
    to: "/education",
    titre: "Éducation",
    desc: "Enseignement général et technique, du BEPC au Baccalauréat, préparation aux concours, études supérieures et bourses.",
  },
  {
    to: "/citoyennete",
    titre: "Citoyenneté",
    desc: "La Constitution, les droits et les devoirs, la lutte contre la corruption et le vivre-ensemble.",
  },
  {
    to: "/culture",
    titre: "Culture",
    desc: "Histoire de l'Afrique, traditions orales, arts et grandes figures du Cameroun et du continent.",
  },
] as const;

function VoletsSection() {
  return (
    <section className="border-t border-border bg-white py-16 sm:py-20">
      <div className="mx-auto max-w-7xl px-5 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <h2 className="font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
            Apprendre, comprendre ses droits, connaître son histoire
          </h2>
          <p className="mt-3 text-muted-foreground">
            Trois volets complémentaires pour accompagner chaque apprenant, en classe comme en
            dehors.
          </p>
        </div>
        <div className="mt-12 grid grid-cols-1 gap-6 md:grid-cols-3">
          {VOLETS.map((v) => (
            <Link
              key={v.to}
              to={v.to}
              className="group flex flex-col justify-between rounded-2xl border border-border bg-white p-7 shadow-sm transition hover:border-primary hover:shadow-md"
            >
              <div>
                <h3 className="font-display text-2xl font-bold text-navy transition-colors group-hover:text-primary">
                  {v.titre}
                </h3>
                <p className="mt-3 text-sm leading-relaxed text-muted-foreground">{v.desc}</p>
              </div>
              <span className="mt-6 inline-flex items-center gap-1.5 text-sm font-bold text-primary">
                Découvrir{" "}
                <ArrowRight className="size-4 transition-transform group-hover:translate-x-1" />
              </span>
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
}

/** Dernières actualités ; tant qu'aucun article n'est publié, les annonces restent. */
function ActualitesAccueil() {
  const { data = [], isLoading } = useQuery({
    queryKey: ["articles", "accueil"],
    queryFn: () => chargerArticles({ limite: 3 }),
    retry: false,
  });
  if (isLoading) return null;
  if (data.length === 0) return <AnnouncementsCarousel />;
  return (
    <section className="border-t border-border bg-white py-14">
      <div className="mx-auto max-w-7xl px-5 lg:px-8">
        <div className="flex flex-wrap items-end justify-between gap-3">
          <h2 className="font-display text-2xl font-bold text-navy sm:text-3xl">Actualités</h2>
          <Link to="/actualites" className="text-sm font-semibold text-primary hover:underline">
            Toutes les actualités
          </Link>
        </div>
        <div className="mt-6 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {data.map((a) => (
            <CarteArticle key={a.id} article={a} />
          ))}
        </div>
      </div>
    </section>
  );
}

function HomePage() {
  return (
    <>
      <Hero />
      <VoletsSection />
      <MandalSponsorshipSection />
      <ActualitesAccueil />
      <GalerieDefilante />
    </>
  );
}
