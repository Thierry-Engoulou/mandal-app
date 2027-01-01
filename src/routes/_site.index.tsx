import { PhotoCarte } from "@/components/site/photo-carte";
import { CARTES, PHOTOS_ACCUEIL } from "@/lib/bannieres";
import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { queryOptions, useQuery } from "@tanstack/react-query";
import { ArrowRight, Bot } from "lucide-react";
import { AnnouncementsCarousel } from "@/components/announcements-carousel";
import { MandalSponsorshipSection } from "@/components/mandal-sponsorship-section";
import { GalerieDefilante } from "@/components/galerie-defilante";
import { listOlympiads } from "@/lib/site-content.functions";
import { chargerArticles } from "@/lib/contenus-site";
import { RechercheSite } from "@/components/site/site-header";
import { ListeFaq } from "@/components/site/faq";
import { FAQ } from "@/lib/faq";
import { CarteArticle } from "./_site.actualites.index";
import { GUIDE_SITE, ouvrirGuide } from "@/lib/guide-site";

const olympiadsQuery = queryOptions({ queryKey: ["olympiads"], queryFn: () => listOlympiads() });

export const Route = createFileRoute("/_site/")({
  loader: async ({ context }) => {
    await Promise.all([context.queryClient.ensureQueryData(olympiadsQuery)]);
  },
  head: () => enTetePage({ chemin: "/" }),
  component: HomePage,
});

function Hero() {
  return (
    <section className="relative overflow-hidden bg-background">
      <img
        src="/images/accueil/salle-de-classe.webp"
        alt="Une enseignante accompagne des élèves en classe"
        width={1600}
        height={1104}
        className="absolute inset-0 h-full w-full object-cover object-center"
        loading="eager"
        fetchPriority="high"
      />
      {/* Voile clair : l'image reste lumineuse et le texte lisible. */}
      <div className="absolute inset-0 bg-gradient-to-t from-background via-background/75 to-background/30" />
      <div className="relative mx-auto flex min-h-[70vh] w-full max-w-5xl flex-col items-center justify-end px-5 pb-16 pt-28 text-center sm:min-h-[75vh] lg:pb-20">
        <h1 className="animate-fade-up font-display text-4xl font-extrabold leading-[1.1] text-navy sm:text-6xl lg:text-7xl">
          Apprendre avec sourire et rigueur.
        </h1>
        <p className="mt-6 max-w-3xl text-lg leading-relaxed text-foreground/85 sm:text-xl">
          La plateforme éducative gratuite des élèves du Cameroun : cours, épreuves corrigées,
          préparation aux examens et aux concours, orientation, citoyenneté et culture.
        </p>
        <RechercheSite className="mt-8 w-full max-w-xl text-left" />
        <div className="mt-6 flex flex-wrap items-center justify-center gap-3">
          <Link
            to="/inscription"
            className="rounded-full bg-primary px-6 py-3 text-base font-bold text-white transition-colors hover:bg-navy"
          >
            Créer mon compte gratuit
          </Link>
          <Link
            to="/banque-epreuves"
            className="rounded-full border-2 border-primary bg-white px-6 py-3 text-base font-bold text-primary transition-colors hover:bg-primary hover:text-white"
          >
            Voir les épreuves
          </Link>
        </div>
      </div>
    </section>
  );
}

const VOLETS = [
  {
    to: "/education",
    photo: CARTES.education,
    titre: "Académie Éducation",
    desc: "Enseignement général et technique : classes, filières, matières et chapitres, du premier cycle à la Terminale.",
  },
  {
    to: "/citoyennete",
    photo: CARTES.citoyennete,
    titre: "Académie Citoyenneté",
    desc: "La Constitution, les droits et les devoirs, la lutte contre la corruption et le vivre-ensemble.",
  },
  {
    to: "/culture",
    photo: CARTES.culture,
    titre: "Académie Culture",
    desc: "Histoire de l'Afrique, traditions orales, arts et grandes figures du Cameroun et du continent.",
  },
] as const;

const AUTRES_ESPACES = [
  {
    to: "/examens-concours",
    photo: PHOTOS_ACCUEIL.examens,
    titre: "Examens & Concours",
    desc: "Anciens sujets et corrigés, concours des grandes écoles, préparation et entraînement.",
  },
  {
    to: "/orientation-bourses",
    photo: PHOTOS_ACCUEIL.orientation,
    titre: "Orientation & Bourses",
    desc: "Universités et grandes écoles, concours nationaux, bourses d'études et fiches métiers.",
  },
] as const;

const PUBLICS = [
  {
    titre: "Élèves et étudiants",
    photo: PHOTOS_ACCUEIL.eleves,
    texte:
      "Réviser les cours de sa classe, s'entraîner sur les épreuves officielles, préparer un concours, choisir son orientation.",
  },
  {
    titre: "Parents",
    photo: PHOTOS_ACCUEIL.parents,
    texte:
      "Suivre les leçons et les notes de son enfant, et sa place dans la classe, sans que les autres élèves soient nommés.",
    lien: { to: "/etudiant/parent", libelle: "Suivre mon enfant" },
  },
  {
    titre: "Enseignants",
    photo: PHOTOS_ACCUEIL.enseignants,
    texte:
      "Publier des cours et des épreuves, suivre ses classes et ses élèves, après validation du compte par l'équipe.",
  },
  {
    titre: "Établissements",
    photo: PHOTOS_ACCUEIL.etablissements,
    texte:
      "Suivre les classes, valider les enseignants et recommander des élèves méritants au parrainage.",
  },
  {
    titre: "Parrains et partenaires",
    photo: PHOTOS_ACCUEIL.partenaires,
    texte:
      "Financer l'accès d'élèves brillants en difficulté, soutenir le programme ou contribuer aux contenus.",
  },
] as const;

function PublicsSection() {
  return (
    <section className="border-t border-border bg-background py-16 sm:py-20">
      <div className="mx-auto max-w-7xl px-5 lg:px-8">
        <h2 className="text-center font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
          Pour qui ?
        </h2>
        <div className="mt-10 grid gap-5 sm:grid-cols-2 lg:grid-cols-5">
          {PUBLICS.map((p) => (
            <div
              key={p.titre}
              className="flex flex-col overflow-hidden rounded-2xl border border-border bg-white"
            >
              <PhotoCarte photo={p.photo} />
              <div className="flex flex-1 flex-col p-5">
                <h3 className="font-display text-lg font-bold text-navy">{p.titre}</h3>
                <p className="mt-2 text-sm leading-relaxed text-muted-foreground">{p.texte}</p>
                {"lien" in p ? (
                  <Link
                    to={p.lien.to}
                    className="mt-auto pt-4 text-sm font-semibold text-primary hover:underline"
                  >
                    {p.lien.libelle} →
                  </Link>
                ) : null}
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}

/** Accueil : Mandal IA oriente le visiteur qui vient d'arriver sur le site. */
function GuideSection() {
  return (
    <section className="border-t border-border bg-background py-14 sm:py-16">
      <div className="mx-auto max-w-4xl px-5 text-center">
        <span className="mx-auto grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
          <Bot className="size-6" aria-hidden="true" />
        </span>
        <h2 className="mt-4 font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
          Perdu ? Mandal IA te guide
        </h2>
        <p className="mx-auto mt-3 max-w-2xl text-muted-foreground">
          Clique sur une question : Mandal IA t'explique quoi faire et t'envoie vers la bonne page.
        </p>
        <div className="mt-6 flex flex-wrap justify-center gap-2">
          {GUIDE_SITE.slice(0, 8).map((e) => (
            <button
              key={e.id}
              type="button"
              onClick={() => ouvrirGuide(e.question)}
              className="rounded-full border border-primary/40 px-4 py-2 text-sm font-medium text-primary hover:bg-primary/10"
            >
              {e.question}
            </button>
          ))}
        </div>
      </div>
    </section>
  );
}

function FaqSection() {
  return (
    <section className="border-t border-border bg-background py-16 sm:py-20">
      <div className="mx-auto max-w-3xl px-5">
        <h2 className="text-center font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
          Questions fréquentes
        </h2>
        <div className="mt-8">
          <ListeFaq questions={FAQ.slice(0, 5)} />
        </div>
        <p className="mt-6 text-center">
          <Link to="/faq" className="font-semibold text-primary hover:underline">
            Toutes les questions
          </Link>
        </p>
      </div>
    </section>
  );
}

function VoletsSection() {
  return (
    <section className="border-t border-border bg-background py-16 sm:py-20">
      <div className="mx-auto max-w-7xl px-5 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <h2 className="font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
            Trois académies pour apprendre, comprendre et grandir
          </h2>
          <p className="mt-3 text-muted-foreground">
            Éducation, citoyenneté et culture, plus deux espaces pour réussir ses examens et
            préparer la suite.
          </p>
        </div>
        <div className="mt-12 grid grid-cols-1 gap-6 md:grid-cols-3">
          {VOLETS.map((v) => (
            <Link
              key={v.to}
              to={v.to}
              className="group flex flex-col overflow-hidden rounded-2xl border border-border bg-card shadow-sm transition hover:border-primary hover:shadow-md"
            >
              <PhotoCarte photo={v.photo} />
              <div className="px-7 pt-6">
                <h3 className="font-display text-2xl font-bold text-navy transition-colors group-hover:text-primary">
                  {v.titre}
                </h3>
                <p className="mt-3 text-sm leading-relaxed text-muted-foreground">{v.desc}</p>
              </div>
              <span className="mt-auto inline-flex items-center gap-1.5 px-7 pb-7 pt-6 text-sm font-bold text-primary">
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
    <section className="border-t border-border bg-background py-14">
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
        <div className="mt-6 grid grid-cols-1 gap-6 md:grid-cols-2">
          {AUTRES_ESPACES.map((v) => (
            <Link
              key={v.to}
              to={v.to}
              className="group overflow-hidden rounded-2xl border border-border bg-white transition hover:border-primary"
            >
              <PhotoCarte photo={v.photo} />
              <div className="p-6">
                <h3 className="font-display text-xl font-bold text-navy group-hover:text-primary">
                  {v.titre}
                </h3>
                <p className="mt-2 text-sm text-muted-foreground">{v.desc}</p>
              </div>
            </Link>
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
      <GuideSection />
      <PublicsSection />
      <VoletsSection />
      <MandalSponsorshipSection />
      <FaqSection />
      <ActualitesAccueil />
      <GalerieDefilante />
    </>
  );
}
