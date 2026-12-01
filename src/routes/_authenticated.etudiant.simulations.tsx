import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useMemo, useState } from "react";
import { ArrowRight, Compass, LineChart, MousePointerClick, Search } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { Input } from "@/components/ui/input";
import { cn } from "@/lib/utils";

export const Route = createFileRoute("/_authenticated/etudiant/simulations")({
  component: SimulationsPage,
  head: () => ({ meta: [{ title: "Simulations : M'ANDAL" }] }),
});

// Types de leçons manipulables : la liste se remplit toute seule dès qu'un
// enseignant ajoute une leçon de l'un de ces types dans un programme.
const TYPES = {
  simulation: { libelle: "Simulation", icone: Compass },
  interactif: { libelle: "Activité interactive", icone: MousePointerClick },
  graphique: { libelle: "Graphique", icone: LineChart },
} as const;
type TypeSimulation = keyof typeof TYPES;

type Simulation = {
  id: string;
  titre: string;
  type: TypeSimulation;
  chapitreId: string;
  chapitre: string;
  programmeId: string;
  programme: string;
  matiere: string;
  classe: string | null;
};

type Ligne = {
  id: string;
  titre: string;
  type_contenu: string;
  chapitres: {
    id: string;
    titre: string;
    programmes: {
      id: string;
      titre: string;
      matieres: { nom: string } | null;
      classes: { nom: string; niveau: string | null } | null;
    } | null;
  } | null;
};

async function chargerSimulations(): Promise<Simulation[]> {
  const lignes: Ligne[] = [];
  // Par paquets de 1 000 (limite du serveur).
  for (let debut = 0; ; debut += 1000) {
    const { data, error } = await supabase
      .from("concepts")
      .select(
        "id, titre, type_contenu, chapitres!inner(id, titre, programmes!inner(id, titre, matieres(nom), classes(nom, niveau)))",
      )
      .in("type_contenu", Object.keys(TYPES))
      .order("ordre")
      .range(debut, debut + 999);
    if (error) throw new Error(error.message);
    lignes.push(...((data ?? []) as unknown as Ligne[]));
    if ((data ?? []).length < 1000) break;
  }
  return lignes.flatMap((l) => {
    const p = l.chapitres?.programmes;
    if (!l.chapitres || !p) return [];
    return [
      {
        id: l.id,
        titre: l.titre.replace(/^Simulation\s*:\s*/i, ""),
        type: l.type_contenu as TypeSimulation,
        chapitreId: l.chapitres.id,
        chapitre: l.chapitres.titre,
        programmeId: p.id,
        programme: p.titre,
        matiere: p.matieres?.nom ?? "Autres",
        classe: p.classes ? [p.classes.nom, p.classes.niveau].filter(Boolean).join(" ") : null,
      },
    ];
  });
}

function sansAccents(t: string) {
  return t.normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase();
}

function SimulationsPage() {
  const {
    data = [],
    isLoading,
    isError,
  } = useQuery({
    queryKey: ["etudiant-simulations"],
    queryFn: chargerSimulations,
    staleTime: 10 * 60 * 1000,
  });
  const [recherche, setRecherche] = useState("");
  const [matiere, setMatiere] = useState<string | null>(null);

  const matieres = useMemo(
    () => Array.from(new Set(data.map((s) => s.matiere))).sort((a, b) => a.localeCompare(b, "fr")),
    [data],
  );

  const programmes = useMemo(() => {
    const q = sansAccents(recherche.trim());
    const visibles = data.filter(
      (s) =>
        (!matiere || s.matiere === matiere) &&
        (!q || sansAccents(`${s.titre} ${s.chapitre} ${s.programme} ${s.matiere}`).includes(q)),
    );
    const parProgramme = new Map<string, Simulation[]>();
    for (const s of visibles)
      parProgramme.set(s.programmeId, [...(parProgramme.get(s.programmeId) ?? []), s]);
    return Array.from(parProgramme.values()).sort((a, b) =>
      a[0]!.programme.localeCompare(b[0]!.programme, "fr"),
    );
  }, [data, recherche, matiere]);

  const total = programmes.reduce((n, p) => n + p.length, 0);

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Simulations</h1>
        <p className="text-sm text-muted-foreground">
          Toutes les simulations, activités interactives et graphiques de tes cours, au même
          endroit. Clique sur l'une d'elles pour l'ouvrir dans sa leçon.
        </p>
      </div>

      <div className="relative">
        <Search className="absolute left-3 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
        <Input
          value={recherche}
          onChange={(e) => setRecherche(e.target.value)}
          placeholder="Rechercher : pendule, circuit, fonction, molécule…"
          className="rounded-xl pl-9"
        />
      </div>

      {matieres.length > 1 ? (
        <div className="flex flex-wrap gap-2">
          {[null, ...matieres].map((m) => (
            <button
              key={m ?? "toutes"}
              type="button"
              onClick={() => setMatiere(m)}
              className={cn(
                "rounded-full border px-3 py-1 text-xs font-semibold transition",
                matiere === m
                  ? "border-primary bg-primary text-primary-foreground"
                  : "border-border bg-card text-foreground hover:border-primary",
              )}
            >
              {m ?? "Toutes les matières"}
            </button>
          ))}
        </div>
      ) : null}

      {isLoading ? (
        <p className="text-sm text-muted-foreground">Chargement des simulations…</p>
      ) : isError ? (
        <p className="rounded-2xl bg-card p-6 text-sm text-destructive shadow-sm">
          Les simulations n'ont pas pu être chargées. Réessaie dans un instant.
        </p>
      ) : total === 0 ? (
        <p className="rounded-2xl bg-card p-6 text-sm text-muted-foreground shadow-sm">
          Aucune simulation ne correspond à ta recherche.
        </p>
      ) : (
        <>
          <p className="text-xs text-muted-foreground">
            <span className="font-semibold text-foreground">{total}</span> simulation
            {total > 1 ? "s" : ""} dans {programmes.length} programme
            {programmes.length > 1 ? "s" : ""}
          </p>
          <div className="space-y-4">
            {programmes.map((liste) => {
              const p = liste[0]!;
              return (
                <section key={p.programmeId} className="rounded-2xl bg-card p-5 shadow-sm">
                  <h2 className="font-display text-base font-bold text-foreground">
                    {p.programme}
                  </h2>
                  <p className="text-xs text-muted-foreground">
                    {[p.matiere, p.classe].filter(Boolean).join(" · ")}
                  </p>
                  <ul className="mt-3 grid gap-2 sm:grid-cols-2">
                    {liste.map((s) => {
                      const { libelle, icone: Icone } = TYPES[s.type];
                      return (
                        <li key={s.id}>
                          <Link
                            to="/etudiant/cours/$programmeId"
                            params={{ programmeId: s.programmeId }}
                            search={{ chapitre: s.chapitreId, concept: s.id }}
                            className="group flex h-full items-start gap-3 rounded-xl border border-border p-3 transition hover:border-primary hover:bg-primary/5"
                          >
                            <span className="flex size-8 shrink-0 items-center justify-center rounded-lg bg-blue-500/10 text-blue-600 dark:text-blue-400">
                              <Icone className="size-4" aria-hidden="true" />
                            </span>
                            <span className="min-w-0 flex-1">
                              <span className="block text-sm font-semibold text-foreground">
                                {s.titre}
                              </span>
                              <span className="block truncate text-[11px] text-muted-foreground">
                                {libelle} · {s.chapitre}
                              </span>
                            </span>
                            <ArrowRight className="mt-1 size-4 shrink-0 text-muted-foreground transition group-hover:translate-x-0.5 group-hover:text-primary" />
                          </Link>
                        </li>
                      );
                    })}
                  </ul>
                </section>
              );
            })}
          </div>
        </>
      )}
    </div>
  );
}
