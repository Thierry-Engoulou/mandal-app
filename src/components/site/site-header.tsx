import { Link, useNavigate } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import { Menu, Search } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { homeForRole } from "@/lib/role-home";
import { rechercherSite, type ResultatRecherche } from "@/lib/recherche-site";
import { MandalLogo } from "@/components/mandal-logo";
import { Button } from "@/components/ui/button";
import { Sheet, SheetClose, SheetContent, SheetTitle, SheetTrigger } from "@/components/ui/sheet";
import { cn } from "@/lib/utils";

export const NAV_SITE = [
  { to: "/", label: "Accueil" },
  { to: "/education", label: "Éducation" },
  { to: "/citoyennete", label: "Citoyenneté" },
  { to: "/culture", label: "Culture" },
] as const;

/** Espace personnel de l'utilisateur connecté (null s'il n'est pas connecté). */
function useEspacePersonnel() {
  const [espace, setEspace] = useState<string | null>(null);
  useEffect(() => {
    let actif = true;
    const charger = async (userId: string | undefined) => {
      if (!userId) return actif && setEspace(null);
      const { data } = await supabase
        .from("profiles")
        .select("role")
        .eq("id", userId)
        .maybeSingle();
      if (actif) setEspace(homeForRole(data?.role));
    };
    void supabase.auth.getSession().then(({ data }) => charger(data.session?.user.id));
    const { data } = supabase.auth.onAuthStateChange((_e, session) => {
      void charger(session?.user.id);
    });
    return () => {
      actif = false;
      data.subscription.unsubscribe();
    };
  }, []);
  return espace;
}

/** Barre de recherche du site : classes, concours, universités, rubriques des volets,
 *  et à défaut la banque d'épreuves. */
function RechercheSite({ className, onChoix }: { className?: string; onChoix?: () => void }) {
  const navigate = useNavigate();
  const [requete, setRequete] = useState("");
  const [ouvert, setOuvert] = useState(false);
  const zone = useRef<HTMLDivElement>(null);
  const resultats = rechercherSite(requete);

  useEffect(() => {
    const fermer = (e: MouseEvent) => {
      if (zone.current && !zone.current.contains(e.target as Node)) setOuvert(false);
    };
    document.addEventListener("mousedown", fermer);
    return () => document.removeEventListener("mousedown", fermer);
  }, []);

  const aller = (r: ResultatRecherche) => {
    setOuvert(false);
    setRequete("");
    onChoix?.();
    void navigate(r.lien);
  };
  const chercherEpreuves = () => {
    const q = requete.trim();
    setOuvert(false);
    setRequete("");
    onChoix?.();
    void navigate({ to: "/banque-epreuves", search: q ? { q } : {} });
  };

  return (
    <div ref={zone} className={cn("relative", className)}>
      <form
        role="search"
        onSubmit={(e) => {
          e.preventDefault();
          if (resultats[0]) aller(resultats[0]);
          else chercherEpreuves();
        }}
      >
        <Search className="pointer-events-none absolute left-3 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
        <input
          type="search"
          value={requete}
          onChange={(e) => {
            setRequete(e.target.value);
            setOuvert(true);
          }}
          onFocus={() => setOuvert(true)}
          onKeyDown={(e) => e.key === "Escape" && setOuvert(false)}
          placeholder="Rechercher"
          aria-label="Rechercher sur M'ANDAL"
          className="h-10 w-full rounded-full border border-border bg-white pl-9 pr-3 text-sm text-foreground outline-none transition placeholder:text-muted-foreground focus:border-primary focus:ring-2 focus:ring-primary/20"
        />
      </form>
      {ouvert && requete.trim() ? (
        <div className="absolute right-0 z-50 mt-2 w-full min-w-72 overflow-hidden rounded-xl border border-border bg-white shadow-lg">
          <ul className="max-h-80 overflow-y-auto py-1">
            {resultats.map((r) => (
              <li key={`${r.categorie}-${r.libelle}`}>
                <button
                  type="button"
                  onClick={() => aller(r)}
                  className="flex w-full flex-col px-4 py-2 text-left hover:bg-secondary"
                >
                  <span className="text-sm font-semibold text-foreground">{r.libelle}</span>
                  <span className="text-xs text-muted-foreground">{r.categorie}</span>
                </button>
              </li>
            ))}
            <li>
              <button
                type="button"
                onClick={chercherEpreuves}
                className="w-full border-t border-border px-4 py-2 text-left text-sm font-semibold text-primary hover:bg-secondary"
              >
                Chercher « {requete.trim()} » dans la banque d'épreuves
              </button>
            </li>
          </ul>
        </div>
      ) : null}
    </div>
  );
}

/** En-tête unique du site public : identique sur toutes les pages. */
export function SiteHeader() {
  const espace = useEspacePersonnel();
  const [menuOuvert, setMenuOuvert] = useState(false);
  const lienActif = "text-primary";
  const lien = "text-[15px] font-semibold text-foreground/80 transition-colors hover:text-primary";

  const boutonsCompte = (mobile: boolean) =>
    espace ? (
      <Button asChild className="rounded-full px-5 font-semibold">
        {/* L'espace personnel s'ouvre dans un nouvel onglet : le site reste ouvert ici. */}
        <a href={espace} target="_blank" rel="noopener">
          Mon espace
        </a>
      </Button>
    ) : (
      <>
        <Button asChild variant={mobile ? "outline" : "ghost"} className="font-semibold">
          <Link to="/auth">Connexion</Link>
        </Button>
        <Button asChild className="rounded-full px-5 font-semibold">
          <Link to="/inscription">Inscription</Link>
        </Button>
      </>
    );

  return (
    <header className="sticky top-0 z-50 border-b border-border bg-white">
      <div className="mx-auto flex h-16 max-w-7xl items-center gap-4 px-4 lg:px-8">
        <Link to="/" aria-label="Accueil M'ANDAL" className="shrink-0">
          <MandalLogo />
        </Link>

        <nav className="ml-4 hidden items-center gap-7 lg:flex" aria-label="Navigation principale">
          {NAV_SITE.map((item) => (
            <Link
              key={item.to}
              to={item.to}
              className={lien}
              activeProps={{ className: lienActif }}
              activeOptions={{ exact: item.to === "/", includeSearch: false }}
            >
              {item.label}
            </Link>
          ))}
        </nav>

        <div className="ml-auto flex items-center gap-2">
          <RechercheSite className="hidden w-44 md:block xl:w-60" />
          <div className="hidden items-center gap-2 sm:flex">{boutonsCompte(false)}</div>

          <Sheet open={menuOuvert} onOpenChange={setMenuOuvert}>
            <SheetTrigger asChild>
              <Button variant="ghost" size="icon" className="lg:hidden" aria-label="Ouvrir le menu">
                <Menu />
              </Button>
            </SheetTrigger>
            <SheetContent className="flex flex-col bg-white" side="right">
              <SheetTitle>
                <MandalLogo />
              </SheetTitle>
              <RechercheSite className="mt-6 md:hidden" onChoix={() => setMenuOuvert(false)} />
              <nav className="mt-4 flex flex-col gap-1">
                {NAV_SITE.map((item) => (
                  <SheetClose asChild key={item.to}>
                    <Link
                      to={item.to}
                      className="rounded-xl px-4 py-3 text-lg font-semibold text-foreground hover:bg-secondary hover:text-primary"
                      activeProps={{ className: "text-primary" }}
                      activeOptions={{ exact: item.to === "/", includeSearch: false }}
                    >
                      {item.label}
                    </Link>
                  </SheetClose>
                ))}
              </nav>
              <div className="mt-auto grid gap-3">{boutonsCompte(true)}</div>
            </SheetContent>
          </Sheet>
        </div>
      </div>
    </header>
  );
}
