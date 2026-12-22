import { useQuery } from "@tanstack/react-query";
import { useMemo, useState } from "react";
import { ChevronRight, FolderOpen, LoaderCircle } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import {
  ANNEES_BLOCS,
  EXAMENS,
  blocAnnee,
  examenDe,
  trierMatieres,
  type CleExamen,
} from "@/lib/banque-categories";
import type { EpreuveBanque } from "@/lib/banque";
import { CarteEpreuve } from "@/components/banque/banque-explorer";
import { cn } from "@/lib/utils";

type Bloc = number | "avant";

const libelleBloc = (b: Bloc) => (b === "avant" ? "2017 et avant" : String(b));

/**
 * Banque d'épreuves rangée par blocs : l'année, puis l'examen (BEPC, Probatoire,
 * Bac, concours…), puis la matière ; les épreuves correspondantes s'affichent
 * alors, prêtes à télécharger.
 */
export function BanqueParAnnee() {
  const { data, isLoading, error } = useQuery({
    queryKey: ["banque-par-annee"],
    queryFn: async () => {
      const { data, error } = await supabase
        .from("banque_epreuves")
        .select("*")
        .eq("statut", "publiee")
        .order("annee", { ascending: false })
        .limit(5000);
      if (error) throw new Error(error.message);
      return data ?? [];
    },
    staleTime: 5 * 60_000,
  });

  const [bloc, setBloc] = useState<Bloc | null>(null);
  const [examen, setExamen] = useState<CleExamen | null>(null);
  const [matiere, setMatiere] = useState<string | null>(null);

  const epreuves = useMemo(
    () => (data ?? []).map((e) => ({ e, bloc: blocAnnee(e.annee), examen: examenDe(e) })),
    [data],
  );
  const duBloc = epreuves.filter((x) => x.bloc === bloc);
  const deLExamen = duBloc.filter((x) => x.examen === examen);
  const matieres = trierMatieres(deLExamen.map((x) => x.e.matiere));
  const resultats: EpreuveBanque[] = deLExamen
    .filter((x) => x.e.matiere === matiere)
    .map((x) => x.e);

  const choisirBloc = (b: Bloc | null) => {
    setBloc(b);
    setExamen(null);
    setMatiere(null);
  };
  const choisirExamen = (c: CleExamen | null) => {
    setExamen(c);
    setMatiere(null);
  };

  if (isLoading) {
    return (
      <div className="flex justify-center py-10">
        <LoaderCircle className="size-6 animate-spin text-primary" />
      </div>
    );
  }
  if (error) {
    return (
      <p className="rounded-xl bg-destructive/10 px-4 py-3 text-sm text-destructive">
        La banque d'épreuves est momentanément indisponible.
      </p>
    );
  }

  const libelleExamen = EXAMENS.find((x) => x.cle === examen)?.libelle;

  return (
    <div className="space-y-5">
      {/* Fil : Toutes les années › 2026 › Bac › Mathématiques */}
      <nav
        aria-label="Étapes"
        className="flex flex-wrap items-center gap-1 text-sm text-muted-foreground"
      >
        <button
          type="button"
          onClick={() => choisirBloc(null)}
          className={cn("hover:text-primary", bloc === null && "font-semibold text-foreground")}
        >
          Toutes les années
        </button>
        {bloc !== null && (
          <>
            <ChevronRight className="size-4" />
            <button
              type="button"
              onClick={() => choisirExamen(null)}
              className={cn(
                "hover:text-primary",
                examen === null && "font-semibold text-foreground",
              )}
            >
              {libelleBloc(bloc)}
            </button>
          </>
        )}
        {examen && (
          <>
            <ChevronRight className="size-4" />
            <button
              type="button"
              onClick={() => setMatiere(null)}
              className={cn(
                "hover:text-primary",
                matiere === null && "font-semibold text-foreground",
              )}
            >
              {libelleExamen}
            </button>
          </>
        )}
        {matiere && (
          <>
            <ChevronRight className="size-4" />
            <span className="font-semibold text-foreground">{matiere}</span>
          </>
        )}
      </nav>

      {/* Étape 1 : l'année */}
      {bloc === null && (
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-5">
          {ANNEES_BLOCS.map((b) => {
            const n = epreuves.filter((x) => x.bloc === b).length;
            return (
              <Tuile
                key={String(b)}
                titre={libelleBloc(b)}
                detail={n ? `${n} épreuve${n > 1 ? "s" : ""}` : "Bientôt"}
                vide={!n}
                onClick={() => choisirBloc(b)}
              />
            );
          })}
        </div>
      )}

      {/* Étape 2 : l'examen */}
      {bloc !== null && examen === null && (
        <Etape titre={`Épreuves de ${libelleBloc(bloc)} : choisis l'examen`}>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
            {EXAMENS.map((x) => {
              const n = duBloc.filter((d) => d.examen === x.cle).length;
              if (!n && (x.cle === "concours" || x.cle === "autre" || x.cle === "gce")) {
                return null;
              }
              return (
                <Tuile
                  key={x.cle}
                  titre={x.libelle}
                  sousTitre={x.detail}
                  detail={n ? `${n} épreuve${n > 1 ? "s" : ""}` : "Bientôt"}
                  vide={!n}
                  onClick={() => choisirExamen(x.cle)}
                />
              );
            })}
          </div>
        </Etape>
      )}

      {/* Étape 3 : la matière */}
      {bloc !== null && examen !== null && matiere === null && (
        <Etape titre={`${libelleExamen} ${libelleBloc(bloc)} : choisis la matière`}>
          {matieres.length ? (
            <div className="flex flex-wrap gap-2">
              {matieres.map((m) => {
                const n = deLExamen.filter((x) => x.e.matiere === m).length;
                return (
                  <button
                    key={m}
                    type="button"
                    onClick={() => setMatiere(m)}
                    className="rounded-full border border-border bg-card px-4 py-2 text-sm font-semibold text-foreground shadow-sm transition hover:border-primary hover:text-primary"
                  >
                    {m} <span className="font-normal text-muted-foreground">({n})</span>
                  </button>
                );
              })}
            </div>
          ) : (
            <Vide />
          )}
        </Etape>
      )}

      {/* Résultat : les épreuves à télécharger */}
      {matiere !== null && (
        <Etape titre={`${matiere}, ${libelleExamen} ${libelleBloc(bloc ?? "avant")}`}>
          {resultats.length ? (
            <div className="grid gap-3 md:grid-cols-2">
              {resultats.map((e) => (
                <CarteEpreuve key={e.id} epreuve={e} />
              ))}
            </div>
          ) : (
            <Vide />
          )}
        </Etape>
      )}
    </div>
  );
}

function Etape({ titre, children }: { titre: string; children: React.ReactNode }) {
  return (
    <section className="space-y-3">
      <h3 className="font-display text-lg font-bold text-foreground">{titre}</h3>
      {children}
    </section>
  );
}

function Tuile({
  titre,
  sousTitre,
  detail,
  vide,
  onClick,
}: {
  titre: string;
  sousTitre?: string;
  detail: string;
  vide: boolean;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={cn(
        "flex flex-col items-start gap-1 rounded-2xl border bg-card p-4 text-left shadow-sm transition",
        vide
          ? "border-dashed border-border opacity-70 hover:opacity-100"
          : "border-border hover:-translate-y-0.5 hover:border-primary",
      )}
    >
      <FolderOpen className={cn("size-5", vide ? "text-muted-foreground" : "text-primary")} />
      <span className="font-display text-xl font-bold text-foreground">{titre}</span>
      {sousTitre && <span className="text-xs text-muted-foreground">{sousTitre}</span>}
      <span
        className={cn("text-xs font-semibold", vide ? "text-muted-foreground" : "text-primary")}
      >
        {detail}
      </span>
    </button>
  );
}

function Vide() {
  return (
    <p className="rounded-xl border border-dashed border-border px-4 py-6 text-center text-sm text-muted-foreground">
      Aucune épreuve pour le moment dans ce dossier. Elles seront ajoutées au fur et à mesure.
    </p>
  );
}

/** Deux façons de trouver une épreuve : par blocs d'années, ou par recherche. */
export function BanqueAvecOnglets({
  recherche,
  rechercheParDefaut = false,
}: {
  recherche: React.ReactNode;
  rechercheParDefaut?: boolean;
}) {
  const [onglet, setOnglet] = useState<"annee" | "recherche">(
    rechercheParDefaut ? "recherche" : "annee",
  );
  return (
    <div className="space-y-5">
      <div className="inline-flex rounded-xl border border-border bg-card p-1" role="tablist">
        {(
          [
            ["annee", "Par année et par examen"],
            ["recherche", "Rechercher une épreuve"],
          ] as const
        ).map(([cle, libelle]) => (
          <button
            key={cle}
            type="button"
            role="tab"
            aria-selected={onglet === cle}
            onClick={() => setOnglet(cle)}
            className={cn(
              "rounded-lg px-4 py-2 text-sm font-semibold transition",
              onglet === cle
                ? "bg-primary text-primary-foreground"
                : "text-muted-foreground hover:text-foreground",
            )}
          >
            {libelle}
          </button>
        ))}
      </div>
      {onglet === "annee" ? <BanqueParAnnee /> : recherche}
    </div>
  );
}
