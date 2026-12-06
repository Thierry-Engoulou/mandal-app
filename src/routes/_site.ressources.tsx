import { createFileRoute, Link } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { useQuery } from "@tanstack/react-query";
import { useMemo, useState } from "react";
import { z } from "zod";
import { Download, ExternalLink, Search } from "lucide-react";
import { Input } from "@/components/ui/input";
import { PageBanniere } from "@/components/site/page-banniere";
import { BANNIERES } from "@/lib/bannieres";
import {
  THEMES_RESSOURCES,
  TYPES_RESSOURCES,
  chargerRessources,
  urlPublique,
} from "@/lib/contenus-site";
import { sansAccents } from "@/lib/recherche-site";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/_site/ressources")({
  validateSearch: (s) =>
    z.object({ theme: z.string().optional(), type: z.string().optional() }).parse(s),
  head: () =>
    enTetePage({
      titre: "Ressources",
      description: "Guides, fiches d'orientation et textes officiels à consulter et télécharger.",
      chemin: "/ressources",
    }),
  component: RessourcesPage,
});

function Filtre({
  libelle,
  actif,
  onClick,
}: {
  libelle: string;
  actif: boolean;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={cn(
        "rounded-full border px-4 py-1.5 text-sm font-semibold transition-colors",
        actif
          ? "border-primary bg-primary text-white"
          : "border-border text-foreground hover:border-primary hover:text-primary",
      )}
    >
      {libelle}
    </button>
  );
}

function RessourcesPage() {
  const { theme, type } = Route.useSearch();
  const navigate = Route.useNavigate();
  const [q, setQ] = useState("");
  const {
    data = [],
    isLoading,
    error,
  } = useQuery({
    queryKey: ["ressources"],
    queryFn: () => chargerRessources(),
    retry: false,
  });

  const visibles = useMemo(() => {
    const mots = sansAccents(q).split(/\s+/).filter(Boolean);
    return data.filter(
      (r) =>
        (!theme || r.theme === theme) &&
        (!type || r.type_ressource === type) &&
        mots.every((m) => sansAccents(`${r.titre} ${r.description ?? ""}`).includes(m)),
    );
  }, [data, theme, type, q]);

  const filtrer = (f: { theme?: string | undefined; type?: string | undefined }) =>
    void navigate({ search: (s) => ({ ...s, ...f }), replace: true });

  return (
    <>
      <PageBanniere
        banniere={BANNIERES.ressources}
        titre="Ressources"
        sousTitre="Guides, fiches d'orientation et textes officiels, à consulter et à télécharger gratuitement."
        fil={[{ label: "Ressources" }]}
      />
      <main className="mx-auto max-w-7xl px-5 py-10 lg:px-8">
        <p className="mb-6 rounded-xl bg-secondary/60 px-4 py-3 text-sm text-foreground/80">
          Tu cherches une épreuve d'examen ou de concours ? Elles sont toutes dans la{" "}
          <Link to="/banque-epreuves" className="font-semibold text-primary hover:underline">
            banque d'épreuves
          </Link>
          .
        </p>
        <div className="relative max-w-md">
          <Search className="absolute left-3 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
          <Input
            value={q}
            onChange={(e) => setQ(e.target.value)}
            placeholder="Rechercher une ressource"
            className="rounded-xl pl-9"
          />
        </div>
        <div className="mt-5 space-y-3">
          <div className="flex flex-wrap items-center gap-2">
            <span className="w-16 text-xs font-semibold text-muted-foreground">Thème</span>
            <Filtre libelle="Tous" actif={!theme} onClick={() => filtrer({ theme: undefined })} />
            {Object.entries(THEMES_RESSOURCES).map(([cle, libelle]) => (
              <Filtre
                key={cle}
                libelle={libelle}
                actif={theme === cle}
                onClick={() => filtrer({ theme: cle })}
              />
            ))}
          </div>
          <div className="flex flex-wrap items-center gap-2">
            <span className="w-16 text-xs font-semibold text-muted-foreground">Type</span>
            <Filtre libelle="Tous" actif={!type} onClick={() => filtrer({ type: undefined })} />
            {Object.entries(TYPES_RESSOURCES).map(([cle, libelle]) => (
              <Filtre
                key={cle}
                libelle={libelle}
                actif={type === cle}
                onClick={() => filtrer({ type: cle })}
              />
            ))}
          </div>
        </div>

        <div className="mt-8">
          {isLoading ? (
            <p className="text-sm text-muted-foreground">Chargement…</p>
          ) : error || visibles.length === 0 ? (
            <p className="rounded-2xl border border-dashed border-border p-10 text-center text-sm text-muted-foreground">
              {data.length === 0
                ? "Les premières ressources arrivent bientôt."
                : "Aucune ressource ne correspond à ces filtres."}
            </p>
          ) : (
            <ul className="grid gap-4 md:grid-cols-2">
              {visibles.map((r) => {
                const lien = r.fichier_chemin
                  ? urlPublique("ressources", r.fichier_chemin)
                  : (r.lien_externe ?? "#");
                return (
                  <li
                    key={r.id}
                    className="flex flex-col justify-between rounded-2xl border border-border bg-white p-5"
                  >
                    <div>
                      <p className="text-xs font-semibold uppercase tracking-wide text-primary">
                        {THEMES_RESSOURCES[r.theme as keyof typeof THEMES_RESSOURCES] ?? r.theme}
                        <span className="font-normal normal-case tracking-normal text-muted-foreground">
                          {" "}
                          ·{" "}
                          {TYPES_RESSOURCES[r.type_ressource as keyof typeof TYPES_RESSOURCES] ??
                            r.type_ressource}
                        </span>
                      </p>
                      <h3 className="mt-1 font-display text-lg font-bold text-navy">{r.titre}</h3>
                      {r.description ? (
                        <p className="mt-1 text-sm text-muted-foreground">{r.description}</p>
                      ) : null}
                    </div>
                    <a
                      href={lien}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="mt-4 inline-flex items-center gap-1.5 text-sm font-semibold text-primary hover:underline"
                    >
                      {r.fichier_chemin ? (
                        <>
                          <Download className="size-4" /> Télécharger
                        </>
                      ) : (
                        <>
                          <ExternalLink className="size-4" /> Consulter
                        </>
                      )}
                    </a>
                  </li>
                );
              })}
            </ul>
          )}
        </div>
      </main>
    </>
  );
}
