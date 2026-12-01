import { createFileRoute, Link } from "@tanstack/react-router";
import {
  GraduationCap,
  Sparkles,
  Target,
  Users,
  Compass,
  Award,
  Heart,
  BookOpen,
  ArrowRight,
  ShieldCheck,
  CheckCircle2,
  Scale,
  Globe2,
} from "lucide-react";
import { MandalLogo } from "@/components/mandal-logo";
import { Button } from "@/components/ui/button";
import { LiensLegaux } from "@/components/legal/liens-legaux";

export const Route = createFileRoute("/_site/a-propos")({
  head: () => ({
    meta: [
      { title: "À propos de M'ANDAL, L'Éducation & l'Excellence pour Tous" },
      {
        name: "description",
        content:
          "Découvrez l'histoire, la vision et les valeurs de M'ANDAL : démocratiser le savoir et l'accès aux grandes opportunités académiques en Afrique.",
      },
    ],
  }),
  component: AboutPage,
});

function AboutPage() {
  return (
    <div className="bg-white text-foreground">
      {/* Hero Section */}
      <section className="relative overflow-hidden py-16 sm:py-24">
        <div className="mx-auto max-w-4xl px-4 text-center">
          <div className="text-xs font-bold uppercase tracking-wider text-primary">
            L'Esprit & La Vision M'ANDAL
          </div>
          <h1 className="mt-6 font-display text-3xl sm:text-5xl font-black tracking-tight text-foreground leading-tight">
            « Mahol Andal » : Bâtir l'Avenir par le Savoir et la Sagesse
          </h1>
          <p className="mt-6 text-base sm:text-xl text-muted-foreground leading-relaxed">
            M'ANDAL est une plateforme éducative d'excellence conçue pour accompagner chaque élève
            et étudiant africain, du collège aux plus grands concours d'ingénieurs et d'enseignement
            supérieur.
          </p>
        </div>
      </section>

      {/* Origine & Signification */}
      <section className="py-12 border-y border-border/60 bg-secondary/40">
        <div className="mx-auto max-w-5xl px-4 grid gap-8 md:grid-cols-2 items-center">
          <div>
            <span className="text-xs font-bold uppercase tracking-wider text-primary">
              Notre Nom
            </span>
            <h2 className="mt-2 font-display text-2xl sm:text-3xl font-bold text-foreground">
              D'où vient le nom M'ANDAL ?
            </h2>
            <p className="mt-4 text-sm sm:text-base text-muted-foreground leading-relaxed">
              Le nom <strong>M'ANDAL</strong> prend sa source dans l'expression peule et
              camerounaise <em>« Mahol Andal »</em>, signifiant littéralement{" "}
              <strong>« Construire le Savoir »</strong> ou{" "}
              <strong>« L'Édifice de la Connaissance »</strong>.
            </p>
            <p className="mt-3 text-sm sm:text-base text-muted-foreground leading-relaxed">
              Pour nous, le savoir n'est pas un privilège réservé à une élite, mais un droit
              fondamental, une force d'émancipation et le levier numéro un de développement pour
              l'Afrique contemporaine.
            </p>
          </div>
          <div className="rounded-3xl border border-border bg-card p-8 shadow-sm space-y-4">
            <div className="flex items-start gap-4">
              <div>
                <h3 className="font-bold text-foreground">Rigueur & Programmes Officiels</h3>
                <p className="text-xs text-muted-foreground mt-1">
                  Conformité intégrale avec les programmes du BEPC, Probatoire, Baccalauréat et
                  prépas concours d'Afrique centrale.
                </p>
              </div>
            </div>
            <div className="flex items-start gap-4">
              <div>
                <h3 className="font-bold text-foreground">Intelligence Artificielle Éducative</h3>
                <p className="text-xs text-muted-foreground mt-1">
                  Mandal IA assiste l'élève dans la compréhension, structure des épreuves
                  d'entraînement et corrige ses copies manuscrites.
                </p>
              </div>
            </div>
            <div className="flex items-start gap-4">
              <div>
                <h3 className="font-bold text-foreground">Solidarité & Parrainage</h3>
                <p className="text-xs text-muted-foreground mt-1">
                  Permettre aux élèves brillants mais défavorisés de bénéficier du soutien des
                  anciens élèves et partenaires.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Nos Piliers */}
      <section className="py-16">
        <div className="mx-auto max-w-6xl px-4">
          <div className="text-center max-w-2xl mx-auto">
            <span className="text-xs font-bold uppercase tracking-wider text-primary">
              Les 4 Piliers Fondateurs
            </span>
            <h2 className="mt-2 font-display text-2xl sm:text-3xl font-bold">
              Un écosystème pédagogique complet
            </h2>
          </div>

          <div className="mt-12 grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
            <div className="rounded-2xl border border-border bg-card p-6 shadow-sm hover:border-primary transition">
              <h3 className="font-display text-lg font-bold text-navy">1. Éducation</h3>
              <p className="mt-2 text-xs sm:text-sm text-muted-foreground leading-relaxed">
                Cours interactifs, simulations physiques GeoGebra, annales corrigées et fiches
                synthétiques.
              </p>
            </div>
            <div className="rounded-2xl border border-border bg-card p-6 shadow-sm hover:border-primary transition">
              <h3 className="font-display text-lg font-bold text-navy">2. Citoyenneté</h3>
              <p className="mt-2 text-xs sm:text-sm text-muted-foreground leading-relaxed">
                Formation civique, respect du bien public, intégrité et valeurs républicaines pour
                les futurs cadres du pays.
              </p>
            </div>
            <div className="rounded-2xl border border-border bg-card p-6 shadow-sm hover:border-primary transition">
              <h3 className="font-display text-lg font-bold text-navy">3. Culture</h3>
              <p className="mt-2 text-xs sm:text-sm text-muted-foreground leading-relaxed">
                Valorisation du patrimoine, des langues nationales et de l'histoire africaine pour
                forger des citoyens éclairés.
              </p>
            </div>
            <div className="rounded-2xl border border-border bg-card p-6 shadow-sm hover:border-primary transition">
              <h3 className="font-display text-lg font-bold text-navy">4. Parrainage</h3>
              <p className="mt-2 text-xs sm:text-sm text-muted-foreground leading-relaxed">
                Mise en relation d'élèves méritants avec des mentors professionnels et bourses
                d'études.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Appel à l'action */}
      <section className="py-16 bg-white border-t border-border text-center">
        <div className="mx-auto max-w-3xl px-4">
          <h2 className="font-display text-2xl sm:text-3xl font-bold">
            Prêt à transformer votre parcours scolaire ?
          </h2>
          <p className="mt-3 text-sm sm:text-base text-muted-foreground">
            Rejoignez dès maintenant des milliers d'élèves et préparez vos examens avec l'appui de
            Mandal IA.
          </p>
          <div className="mt-8 flex flex-wrap items-center justify-center gap-4">
            <Button asChild size="lg" className="rounded-full px-8 font-bold">
              <Link to="/inscription">Créer un compte élève</Link>
            </Button>
            <Button asChild variant="outline" size="lg" className="rounded-full">
              <Link to="/education">Explorer les matières</Link>
            </Button>
          </div>
        </div>
      </section>
    </div>
  );
}
