import { Link, useNavigate } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import { ChevronDown, Menu, Search } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { homeForRole } from "@/lib/role-home";
import { rechercherSite, type ResultatRecherche } from "@/lib/recherche-site";
import { MandalLogo } from "@/components/mandal-logo";
import { ReseauxSociaux } from "@/components/site/reseaux-sociaux";
import { ONGLETS_SITE, type Onglet, type SousMenu } from "@/lib/menus-site";
import { Button } from "@/components/ui/button";
import { Sheet, SheetClose, SheetContent, SheetTitle, SheetTrigger } from "@/components/ui/sheet";
import { cn } from "@/lib/utils";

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
export function RechercheSite({
  className,
  onChoix,
}: {
  className?: string;
  onChoix?: () => void;
}) {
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
    void navigate({ to: r.lien });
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

const LIENS_HAUT = [
  { to: "/a-propos", label: "Qui sommes-nous" },
  { to: "/partenaires", label: "Partenaires" },
  { to: "/actualites", label: "Actualités" },
  { to: "/ressources", label: "Ressources" },
  { to: "/contact", label: "Contact" },
] as const;

/** Lien vers une rubrique (sous-menu) d'un onglet. */
function LienRubrique({
  onglet,
  sous,
  className,
  onClick,
}: {
  onglet: Onglet;
  sous: SousMenu;
  className: string;
  onClick?: (e: React.MouseEvent<HTMLAnchorElement>) => void;
}) {
  return (
    <Link
      to={`${onglet.to as "/education" | "/citoyennete" | "/culture" | "/examens-concours" | "/orientation-bourses"}/$rubrique`}
      params={{ rubrique: sous.rubrique }}
      className={className}
      onClick={onClick}
    >
      {sous.libelle}
    </Link>
  );
}

/** En-tête unique du site public : identique sur toutes les pages. Les onglets
 *  ouvrent une liste déroulante de leurs rubriques au survol. */
export function SiteHeader() {
  const espace = useEspacePersonnel();
  const [menuOuvert, setMenuOuvert] = useState(false);
  // Onglet qu'on vient de cliquer : sa liste se referme jusqu'à ce que la souris quitte l'onglet.
  const [replie, setReplie] = useState<string | null>(null);
  const replier = (to: string) => (e: React.MouseEvent<HTMLAnchorElement>) => {
    e.currentTarget.blur();
    setReplie(to);
  };

  const boutonsCompte = (mobile: boolean) =>
    espace ? (
      <Button asChild className="rounded-full px-4 font-semibold 2xl:px-5">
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
        <Button asChild className="rounded-full px-4 font-semibold 2xl:px-5">
          <Link to="/inscription">Inscription</Link>
        </Button>
      </>
    );

  const lienParrainage = (
    <Link
      to="/"
      hash="parrainage"
      className="text-sm font-bold text-primary transition-colors hover:text-navy"
    >
      Parrainer un élève
    </Link>
  );

  return (
    <header className="zone-barre sticky top-0 z-50 border-b border-border">
      <div className="mx-auto flex max-w-7xl items-center gap-4 px-4 lg:px-8">
        <Link to="/" aria-label="Accueil M'ANDAL" className="shrink-0 py-3">
          <MandalLogo className="2xl:[&_img]:h-14" />
        </Link>

        <div className="flex min-w-0 flex-1 flex-col">
          {/* Ligne du haut : réseaux sociaux, parrainage, recherche */}
          <div className="hidden items-center justify-end gap-4 border-b border-border/60 py-2 xl:flex">
            <nav aria-label="Liens utiles" className="flex items-center gap-4">
              {LIENS_HAUT.map((l) => (
                <Link
                  key={l.to}
                  to={l.to}
                  className="text-xs font-semibold uppercase tracking-wide text-foreground/70 transition-colors hover:text-primary"
                  activeProps={{ className: "text-primary" }}
                >
                  {l.label}
                </Link>
              ))}
            </nav>
            <ReseauxSociaux />
            {lienParrainage}
            <RechercheSite className="w-56 xl:w-64" />
          </div>

          {/* Ligne principale : onglets et compte */}
          <div className="flex h-16 items-center gap-2 xl:h-14">
            <nav className="hidden items-stretch xl:flex" aria-label="Navigation principale">
              {ONGLETS_SITE.map((onglet) => (
                <div
                  key={onglet.to}
                  className="group relative flex"
                  onMouseLeave={() => setReplie((r) => (r === onglet.to ? null : r))}
                >
                  <Link
                    to={onglet.to}
                    onClick={replier(onglet.to)}
                    className="flex items-center gap-0.5 whitespace-nowrap px-2 text-sm font-semibold 2xl:px-3 2xl:text-[15px] text-foreground/80 transition-colors hover:text-primary group-hover:text-primary"
                    activeProps={{ className: "text-primary" }}
                    activeOptions={{ exact: onglet.to === "/", includeSearch: false }}
                  >
                    {onglet.label}
                    {onglet.sousMenus.length ? (
                      <ChevronDown
                        className="size-4 transition-transform group-hover:rotate-180"
                        aria-hidden="true"
                      />
                    ) : null}
                  </Link>
                  {onglet.sousMenus.length ? (
                    <div
                      className={
                        replie === onglet.to
                          ? "invisible absolute left-0 top-full z-50 pt-1 opacity-0"
                          : "invisible absolute left-0 top-full z-50 pt-1 opacity-0 transition group-focus-within:visible group-focus-within:opacity-100 group-hover:visible group-hover:opacity-100"
                      }
                    >
                      <ul className="min-w-64 overflow-hidden rounded-xl border border-border bg-white py-2 shadow-lg">
                        {onglet.sousMenus.map((sous) => (
                          <li key={sous.rubrique}>
                            <LienRubrique
                              onglet={onglet}
                              sous={sous}
                              onClick={replier(onglet.to)}
                              className="block px-4 py-2 text-sm text-foreground transition-colors hover:bg-secondary hover:text-primary"
                            />
                          </li>
                        ))}
                      </ul>
                    </div>
                  ) : null}
                </div>
              ))}
            </nav>

            <div className="ml-auto flex items-center gap-2">
              <RechercheSite className="hidden w-48 md:block xl:hidden" />
              <div className="hidden items-center gap-2 sm:flex">{boutonsCompte(false)}</div>

              <Sheet open={menuOuvert} onOpenChange={setMenuOuvert}>
                <SheetTrigger asChild>
                  <Button
                    variant="ghost"
                    size="icon"
                    className="xl:hidden"
                    aria-label="Ouvrir le menu"
                  >
                    <Menu />
                  </Button>
                </SheetTrigger>
                <SheetContent className="flex flex-col overflow-y-auto bg-white" side="right">
                  <SheetTitle>
                    <MandalLogo />
                  </SheetTitle>
                  <RechercheSite className="mt-6 md:hidden" onChoix={() => setMenuOuvert(false)} />
                  <nav className="mt-4 flex flex-col gap-1">
                    {ONGLETS_SITE.map((onglet) => (
                      <div key={onglet.to}>
                        <SheetClose asChild>
                          <Link
                            to={onglet.to}
                            className="block rounded-xl px-4 py-2.5 text-lg font-semibold text-foreground hover:bg-secondary hover:text-primary"
                            activeProps={{ className: "text-primary" }}
                            activeOptions={{ exact: onglet.to === "/", includeSearch: false }}
                          >
                            {onglet.label}
                          </Link>
                        </SheetClose>
                        {onglet.sousMenus.length ? (
                          <ul className="mb-2 ml-4 border-l border-border pl-3">
                            {onglet.sousMenus.map((sous) => (
                              <li key={sous.rubrique}>
                                <SheetClose asChild>
                                  <LienRubrique
                                    onglet={onglet}
                                    sous={sous}
                                    className="block rounded-lg px-3 py-1.5 text-sm text-muted-foreground hover:bg-secondary hover:text-primary"
                                  />
                                </SheetClose>
                              </li>
                            ))}
                          </ul>
                        ) : null}
                      </div>
                    ))}
                  </nav>
                  <nav aria-label="Liens utiles" className="mt-2 grid grid-cols-2 gap-1 px-2">
                    {LIENS_HAUT.map((l) => (
                      <SheetClose asChild key={l.to}>
                        <Link
                          to={l.to}
                          className="rounded-lg px-2 py-1.5 text-sm font-semibold text-foreground/80 hover:bg-secondary hover:text-primary"
                        >
                          {l.label}
                        </Link>
                      </SheetClose>
                    ))}
                  </nav>
                  <div className="mt-4 flex flex-wrap items-center gap-4 px-4">
                    <SheetClose asChild>{lienParrainage}</SheetClose>
                    <ReseauxSociaux />
                  </div>
                  <div className="mt-auto grid gap-3 pt-6">{boutonsCompte(true)}</div>
                </SheetContent>
              </Sheet>
            </div>
          </div>
        </div>
      </div>
    </header>
  );
}
