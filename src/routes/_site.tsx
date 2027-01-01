import { createFileRoute, Outlet } from "@tanstack/react-router";
import { SiteHeader } from "@/components/site/site-header";
import { SiteFooter } from "@/components/site/site-footer";
import { GuideAccueil } from "@/components/site/guide-accueil";

// Mise en page du site public : l'en-tête et le pied de page restent en place
// quand on passe d'un onglet à l'autre (seul le contenu change).
export const Route = createFileRoute("/_site")({
  component: SiteLayout,
});

function SiteLayout() {
  return (
    <div className="flex min-h-screen flex-col bg-background text-foreground">
      {/* Lien d'évitement : au clavier, aller directement au contenu de la page. */}
      <a
        href="#contenu"
        className="sr-only z-[60] rounded-lg bg-primary px-4 py-2 font-semibold text-white focus:not-sr-only focus:fixed focus:left-4 focus:top-4"
      >
        Aller au contenu
      </a>
      <SiteHeader />
      <div id="contenu" tabIndex={-1} className="flex-1 outline-none">
        <Outlet />
      </div>
      <SiteFooter />
      <GuideAccueil />
    </div>
  );
}
