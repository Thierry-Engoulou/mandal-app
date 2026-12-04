import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { PageBanniere } from "@/components/site/page-banniere";
import { Button } from "@/components/ui/button";
import { SITE_INFO } from "@/lib/site-info";
import { lienWhatsApp } from "@/lib/whatsapp";

export const Route = createFileRoute("/_site/parrainage")({
  head: () =>
    enTetePage({
      titre: "Parrainage",
      description:
        "Financer l'accès aux cours et le suivi d'un élève brillant en situation de précarité : le programme de parrainage M'ANDAL.",
      chemin: "/parrainage",
    }),
  component: ParrainagePage,
});

const ETAPES = [
  {
    titre: "La demande",
    texte:
      "L'élève, sa famille ou son établissement remplit le formulaire de demande de parrainage.",
  },
  {
    titre: "L'étude du dossier",
    texte: "L'équipe M'ANDAL étudie la demande et prend contact pour compléter les informations.",
  },
  {
    titre: "La mise en relation",
    texte:
      "L'élève retenu est présenté à un parrain : entreprise, membre de la diaspora, fondation ou particulier.",
  },
  {
    titre: "L'accompagnement",
    texte:
      "Le parrainage finance l'accès aux cours, aux épreuves corrigées et le suivi pédagogique de l'élève.",
  },
];

function ParrainagePage() {
  return (
    <>
      <PageBanniere
        titre="Parrainage"
        sousTitre="Un élève brillant ne devrait jamais renoncer à un concours faute de moyens."
        fil={[{ label: "Parrainage" }]}
      />

      <main className="mx-auto max-w-5xl space-y-14 px-5 py-10 lg:px-8 lg:py-14">
        <section>
          <h2 className="font-display text-2xl font-bold text-navy">Comment ça marche</h2>
          <ol className="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {ETAPES.map((e, i) => (
              <li key={e.titre} className="rounded-2xl border border-border bg-white p-5">
                <p className="text-sm font-bold text-primary">Étape {i + 1}</p>
                <h3 className="mt-1 font-display text-lg font-bold text-navy">{e.titre}</h3>
                <p className="mt-2 text-sm leading-relaxed text-muted-foreground">{e.texte}</p>
              </li>
            ))}
          </ol>
          <p className="mt-4 text-sm text-muted-foreground">
            Le suivi des dossiers en ligne, l'espace parrain et les rapports de suivi sont en cours
            de construction. D'ici là, l'équipe M'ANDAL suit chaque dossier directement.
          </p>
        </section>

        <section className="grid gap-5 md:grid-cols-3">
          <div className="rounded-2xl border border-border bg-white p-6">
            <h3 className="font-display text-lg font-bold text-navy">Élève ou famille</h3>
            <p className="mt-2 text-sm text-muted-foreground">
              Tu es un élève motivé et tes moyens ne te permettent pas de préparer tes examens ou un
              concours ? Dépose une demande.
            </p>
            <Button asChild className="mt-4 rounded-xl font-semibold">
              <Link to="/demande-parrainage">Demander un parrainage</Link>
            </Button>
          </div>
          <div className="rounded-2xl border border-border bg-white p-6">
            <h3 className="font-display text-lg font-bold text-navy">Établissement</h3>
            <p className="mt-2 text-sm text-muted-foreground">
              Lycées, collèges et enseignants : recommandez les élèves méritants que vous
              connaissez, et servez de relais pour leur suivi.
            </p>
            <Button asChild variant="outline" className="mt-4 rounded-xl font-semibold">
              <Link to="/demande-parrainage">Recommander un élève</Link>
            </Button>
          </div>
          <div className="rounded-2xl border border-border bg-white p-6">
            <h3 className="font-display text-lg font-bold text-navy">Parrain</h3>
            <p className="mt-2 text-sm text-muted-foreground">
              Entreprise, fondation, diaspora ou particulier : financez l'accès d'un élève aux cours
              et à leur suivi.
            </p>
            <Button asChild variant="outline" className="mt-4 rounded-xl font-semibold">
              <a
                href={lienWhatsApp(
                  "Bonjour M'ANDAL, je souhaite devenir parrain ou partenaire.",
                  SITE_INFO.whatsappParrainage,
                )}
                target="_blank"
                rel="noopener noreferrer"
              >
                Devenir parrain
              </a>
            </Button>
          </div>
        </section>

        <section className="rounded-2xl bg-secondary/60 p-6">
          <h2 className="font-display text-xl font-bold text-navy">Confidentialité des élèves</h2>
          <p className="mt-2 text-sm leading-relaxed text-muted-foreground">
            Les informations des élèves (résultats, situation familiale et financière, coordonnées)
            ne sont jamais publiées. Elles ne sont consultées que par l'équipe M'ANDAL chargée des
            dossiers.
          </p>
        </section>
      </main>
    </>
  );
}
