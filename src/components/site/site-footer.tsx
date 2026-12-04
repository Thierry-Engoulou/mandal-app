import { Link } from "@tanstack/react-router";
import { MandalLogo } from "@/components/mandal-logo";
import { LiensLegaux } from "@/components/legal/liens-legaux";
import { SITE_INFO } from "@/lib/site-info";
import { LettreInfo } from "@/components/site/lettre-info";
import { ReseauxSociaux } from "@/components/site/reseaux-sociaux";

// Partenaires : nom affiché sous le logo et lien vers leur site quand il est connu
// (laisser « site » vide tant qu'il n'est pas confirmé).
const PARTENAIRES: { src: string; nom: string; site: string }[] = [
  { src: "/images/partenaires/jvepi.webp", nom: "JVEPI", site: "https://jvepi.org" },
  { src: "/images/partenaires/jvepi-centre.webp", nom: "JVEPI Centre", site: "" },
  { src: "/images/partenaires/fondation-mackenzie.webp", nom: "Fondation Mackenzie", site: "" },
  {
    src: "/images/partenaires/the-okwelians.webp",
    nom: "The Okwelians",
    site: "https://www.theokwelians.com",
  },
];

/** Pied de page commun du site public. */
export function SiteFooter() {
  return (
    <footer className="border-t border-border bg-white px-5 lg:px-8">
      <div className="mx-auto grid max-w-7xl grid-cols-1 gap-8 py-12 md:grid-cols-2 lg:grid-cols-4">
        <div className="space-y-3">
          <MandalLogo />
          <p className="text-sm font-semibold text-primary">
            « Apprendre avec sourire et rigueur »
          </p>
          <p className="text-sm leading-relaxed text-muted-foreground">
            Démocratiser le soutien scolaire et l'excellence académique pour tous les élèves du
            Cameroun.
          </p>
        </div>

        <div className="space-y-3">
          <h3 className="font-display text-base font-bold text-foreground">Contact</h3>
          <ul className="space-y-2 text-sm text-muted-foreground">
            <li>Infoline : {SITE_INFO.telephone}</li>
            <li>
              <a href={`mailto:${SITE_INFO.email}`} className="hover:text-primary hover:underline">
                {SITE_INFO.email}
              </a>
            </li>
            <li>
              <Link to="/a-propos" className="hover:text-primary hover:underline">
                Qui sommes-nous
              </Link>
            </li>
            <li>
              <Link to="/contact" className="hover:text-primary hover:underline">
                Nous écrire
              </Link>
            </li>
          </ul>
          <ReseauxSociaux />
        </div>

        <LettreInfo />

        <div className="space-y-3">
          <h3 className="font-display text-base font-bold text-foreground">Partenaires</h3>
          <div className="grid grid-cols-3 gap-3">
            {PARTENAIRES.map((p) => {
              const contenu = (
                <>
                  <span className="flex h-14 w-full items-center justify-center rounded-lg border border-border bg-white p-2 transition-colors group-hover:border-primary">
                    <img
                      src={p.src}
                      alt=""
                      className="h-10 max-w-full object-contain"
                      loading="lazy"
                    />
                  </span>
                  <span className="mt-1 block text-center text-[11px] leading-tight text-muted-foreground group-hover:text-primary">
                    {p.nom}
                  </span>
                </>
              );
              return p.site ? (
                <a
                  key={p.src}
                  href={p.site}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="group block"
                  title={`Site de ${p.nom}`}
                >
                  {contenu}
                </a>
              ) : (
                <div key={p.src} className="group block">
                  {contenu}
                </div>
              );
            })}
          </div>
        </div>
      </div>

      <div className="mx-auto flex max-w-7xl flex-col gap-4 border-t border-border py-6 sm:flex-row sm:items-center sm:justify-between">
        <p className="text-xs text-muted-foreground">
          © 2026 Programme M'ANDAL, porté par JVEPI avec le soutien d'OKWELIANS.
        </p>
        <LiensLegaux />
      </div>
    </footer>
  );
}
