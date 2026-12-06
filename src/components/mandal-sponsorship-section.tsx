import { PhotoCarte } from "@/components/site/photo-carte";
import { CARTES } from "@/lib/bannieres";
import { Link } from "@tanstack/react-router";
import { Button } from "@/components/ui/button";
import { SITE_INFO } from "@/lib/site-info";
import { lienWhatsApp } from "@/lib/whatsapp";

const ETAPES = [
  {
    numero: "01",
    etiquette: "La réalité",
    photo: CARTES.constat,
    titre: "Le constat",
    texte:
      "De nombreux élèves brillants ne peuvent pas financer une préparation de qualité aux grands concours d'entrée (ENSPD, IUT, ENS, médecine) ni acquérir les annales nécessaires, face au coût élevé de la vie.",
    note: "Risque : le décrochage et la perte de talents pour le pays.",
  },
  {
    numero: "02",
    etiquette: "La solution",
    photo: CARTES.mecanisme,
    titre: "Le mécanisme",
    texte:
      "Un parrain (entreprise citoyenne, membre de la diaspora, ancien élève ou particulier) finance l'accès complet et le suivi pédagogique d'un élève brillant en situation de précarité financière.",
    note: "Impact : un accès permanent aux cours, aux simulations et aux épreuves corrigées.",
  },
  {
    numero: "03",
    etiquette: "Le relais local",
    photo: CARTES.etablissements,
    titre: "Le rôle des établissements",
    texte:
      "Les lycées, collèges et enseignants partenaires identifient et recommandent ces élèves méritants sur la plateforme, en lien avec l'équipe M'ANDAL pour un suivi rigoureux et transparent.",
    note: "Garantie : transparence, méritocratie et transmission directe du savoir.",
  },
];

export function MandalSponsorshipSection() {
  return (
    <section id="parrainage" className="border-t border-border bg-background py-16 sm:py-20">
      <div className="mx-auto max-w-7xl px-5 lg:px-8">
        <div className="mx-auto max-w-3xl text-center">
          <p className="text-sm font-bold uppercase tracking-wider text-primary">
            Programme d'inclusion et de solidarité
          </p>
          <h2 className="mt-2 font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
            Le parrainage M'ANDAL
          </h2>
          <p className="mt-5 font-display text-xl font-semibold italic leading-relaxed text-foreground/85">
            « Un élève brillant ne devrait jamais renoncer à un concours faute de moyens »
          </p>
        </div>

        <div className="mt-12 grid grid-cols-1 gap-6 md:grid-cols-3">
          {ETAPES.map((e) => (
            <div
              key={e.numero}
              className="flex flex-col overflow-hidden rounded-2xl border border-border bg-card shadow-sm transition hover:border-primary"
            >
              <PhotoCarte photo={e.photo} />
              <div className="px-7 pb-6 pt-6">
                <p className="text-xs font-bold uppercase tracking-wider text-primary">
                  {e.numero}. {e.etiquette}
                </p>
                <h3 className="mt-1 font-display text-xl font-bold text-navy">{e.titre}</h3>
                <p className="mt-3 text-sm leading-relaxed text-muted-foreground">{e.texte}</p>
              </div>
              <p className="mx-7 mb-7 mt-auto border-t border-border pt-4 text-xs font-medium text-foreground/80">
                {e.note}
              </p>
            </div>
          ))}
        </div>

        <div className="mt-10 flex flex-col items-center justify-between gap-6 rounded-2xl border border-border bg-secondary/60 p-7 sm:p-9 lg:flex-row">
          <div className="space-y-2 text-center lg:text-left">
            <h3 className="font-display text-xl font-bold text-navy sm:text-2xl">
              Vous souhaitez parrainer un futur bachelier ou ingénieur ?
            </h3>
            <p className="max-w-xl text-sm text-muted-foreground">
              Entreprises, fondations ou particuliers : contribuez directement à l'émergence des
              talents de notre jeunesse.
            </p>
            <p className="text-sm text-foreground/80">
              WhatsApp parrainage :{" "}
              <a
                href={`https://wa.me/${SITE_INFO.whatsappParrainage}`}
                target="_blank"
                rel="noopener noreferrer"
                className="font-semibold text-primary underline-offset-2 hover:underline"
              >
                {SITE_INFO.whatsappParrainageAffiche}
              </a>
            </p>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-3">
            <Button asChild size="lg" className="rounded-full font-bold">
              <a
                href={lienWhatsApp(
                  "Bonjour M'ANDAL, je souhaite devenir parrain ou partenaire.",
                  SITE_INFO.whatsappParrainage,
                )}
                target="_blank"
                rel="noopener noreferrer"
              >
                Devenir parrain ou partenaire
              </a>
            </Button>
            <Button
              asChild
              variant="outline"
              size="lg"
              className="rounded-full border-primary text-primary"
            >
              <Link to="/demande-parrainage">Recommander un élève</Link>
            </Button>
            <Link to="/parrainage" className="text-sm font-semibold text-primary hover:underline">
              Comment ça marche
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
