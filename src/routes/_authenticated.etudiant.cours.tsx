import { createFileRoute, Link, Outlet } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { GROUPES_CLASSES, classeImprecise, libelleClasse } from "@/lib/classes-inscription";
import { ChevronRight, Search } from "lucide-react";
import { useMemo, useState } from "react";
import { supabase } from "@/integrations/supabase/client";
import { useStudentProgrammes } from "@/lib/use-student-programmes";
import { Input } from "@/components/ui/input";
import { Progress } from "@/components/ui/progress";
import { Button } from "@/components/ui/button";

export const Route = createFileRoute("/_authenticated/etudiant/cours")({
  component: () => <Outlet />,
});

/** Classe ou concours choisi à l'inscription (gardé dans le compte). */
function useClasseInscription() {
  return useQuery({
    queryKey: ["classe-inscription"],
    queryFn: async () => {
      const { data } = await supabase.auth.getUser();
      const meta = data.user?.user_metadata as { classe_id?: string } | undefined;
      return meta?.classe_id ?? "all";
    },
    staleTime: Infinity,
  });
}

/** Classe de l'élève, modifiable ici : c'est elle qui choisit les cours affichés. */
function ChoixClasse({ classe }: { classe: string }) {
  const qc = useQueryClient();
  const [envoi, setEnvoi] = useState(false);
  const aucune = classe === "all";
  const imprecise = classeImprecise(aucune ? null : classe);

  const changer = async (valeur: string) => {
    if (!valeur) return;
    setEnvoi(true);
    try {
      const { error } = await supabase.auth.updateUser({ data: { classe_id: valeur } });
      if (error) throw new Error(error.message);
      await Promise.all([
        qc.invalidateQueries({ queryKey: ["classe-inscription"] }),
        qc.invalidateQueries({ queryKey: ["mon-compte"] }),
      ]);
      toast.success(`Classe enregistrée : ${libelleClasse(valeur)}.`);
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <div
      className={
        imprecise
          ? "rounded-2xl border-2 border-amber-300 bg-amber-50 p-4"
          : "rounded-2xl border border-border bg-card p-4"
      }
    >
      <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <p className="text-sm font-bold text-foreground">
            {aucune ? "Choisis ta classe" : `Ta classe : ${libelleClasse(classe)}`}
          </p>
          {imprecise ? (
            <p className="text-xs text-muted-foreground">
              {aucune
                ? "Indique ta classe pour ne voir que ses cours."
                : "Précise ta classe et ta série (ex. Terminale D) pour ne voir que tes cours."}
            </p>
          ) : null}
        </div>
        <select
          aria-label="Ma classe"
          value={aucune ? "" : classe}
          disabled={envoi}
          onChange={(e) => void changer(e.target.value)}
          className="h-10 rounded-xl border border-input bg-card px-3 text-sm shadow-sm sm:w-72"
        >
          <option value="" disabled>
            Choisir ma classe…
          </option>
          {GROUPES_CLASSES.map((g) => (
            <optgroup key={g.groupe} label={g.groupe}>
              {g.options.map((o) => (
                <option key={o.valeur} value={o.valeur}>
                  {o.libelle}
                </option>
              ))}
            </optgroup>
          ))}
          {!aucune && libelleClasse(classe) && classeImprecise(classe) ? (
            <option value={classe} disabled>
              {libelleClasse(classe)}
            </option>
          ) : null}
        </select>
      </div>
    </div>
  );
}

export function StudentCoursesIndexPage() {
  // La classe choisie à l'inscription (modifiable juste en dessous de l'en-tête).
  const { data: selectedClassId = "all" } = useClasseInscription();
  const [toutVoir, setToutVoir] = useState(false);
  const {
    data: rawProgrammes = [],
    isLoading,
    isError,
  } = useStudentProgrammes(toutVoir ? "tout" : selectedClassId === "all" ? null : selectedClassId);
  const [search, setSearch] = useState("");

  // Uniquement les programmes réellement publiés : aucun cours fictif.
  const programmes = rawProgrammes;

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return programmes;
    return programmes.filter(
      (p) =>
        p.titre.toLowerCase().includes(q) ||
        (p.matiereNom ?? "").toLowerCase().includes(q) ||
        (p.classeNom ?? "").toLowerCase().includes(q) ||
        (p.description ?? "").toLowerCase().includes(q),
    );
  }, [programmes, search]);

  return (
    <div className="space-y-6">
      {/* Header avec sélecteur de classe */}
      <header className="rounded-2xl bg-primary p-6 text-primary-foreground shadow-sm md:p-8">
        <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
          <div>
            <p className="text-xs font-bold uppercase tracking-wide opacity-80">
              Espace pédagogique M'ANDAL
            </p>
            <h1 className="mt-1 font-display text-2xl font-bold md:text-3xl">Mes cours</h1>
            <p className="mt-2 max-w-2xl text-sm opacity-90">
              Les cours, fiches de synthèse, exercices et simulations de ta classe.
            </p>
          </div>
        </div>
      </header>

      <ChoixClasse classe={selectedClassId} />

      {toutVoir ? (
        <p className="text-sm text-muted-foreground">
          Tu vois tous les cours de M'ANDAL.{" "}
          <button
            type="button"
            onClick={() => setToutVoir(false)}
            className="font-semibold text-primary hover:underline"
          >
            Revenir aux cours de ma classe
          </button>
        </p>
      ) : null}

      {/* Barre d'outils et recherche */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="relative flex-1 max-w-md">
          <Search className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
          <Input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Rechercher un cours, une matière (Maths, Physique...)"
            className="rounded-xl pl-9 bg-card"
            aria-label="Rechercher un programme"
          />
        </div>
      </div>

      {/* Raccourcis pédagogiques : filtrent la liste ou ouvrent la page dédiée */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
        <button
          type="button"
          onClick={() => setSearch("Mathématiques")}
          className="flex items-center gap-3 rounded-xl border border-border bg-card p-3 text-left transition hover:border-primary"
        >
          <div>
            <p className="text-xs font-bold text-foreground">Mathématiques</p>
            <p className="text-[11px] text-muted-foreground">Analyse &amp; Algèbre</p>
          </div>
        </button>

        <button
          type="button"
          onClick={() => setSearch("Physique")}
          className="flex items-center gap-3 rounded-xl border border-border bg-card p-3 text-left transition hover:border-primary"
        >
          <div>
            <p className="text-xs font-bold text-foreground">Physique-Chimie</p>
            <p className="text-[11px] text-muted-foreground">Mécanique &amp; RLC</p>
          </div>
        </button>

        <Link
          to="/etudiant/simulations"
          className="flex items-center gap-3 rounded-xl border border-border bg-card p-3 text-left transition hover:border-primary"
        >
          <div>
            <p className="text-xs font-bold text-foreground">Simulations</p>
            <p className="text-[11px] text-muted-foreground">Toutes les simulations</p>
          </div>
        </Link>

        <Link
          to="/etudiant/banque"
          className="flex items-center gap-3 rounded-xl border border-border bg-card p-3 text-left transition hover:border-primary"
        >
          <div>
            <p className="text-xs font-bold text-foreground">Épreuves &amp; Quiz</p>
            <p className="text-[11px] text-muted-foreground">Banque d&apos;épreuves</p>
          </div>
        </Link>
      </div>

      {/* Liste des cours & programmes */}
      {isLoading ? (
        <div className="space-y-3">
          {[0, 1, 2, 3].map((i) => (
            <div key={i} className="h-28 animate-pulse rounded-2xl bg-card shadow-sm" />
          ))}
        </div>
      ) : isError ? (
        <div className="rounded-2xl border border-destructive/30 bg-card p-8 text-center">
          <p className="text-sm text-muted-foreground">
            Impossible de charger les programmes. Réessaie dans un instant.
          </p>
        </div>
      ) : filtered.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-border p-10 text-center">
          <p className="font-display text-lg font-bold">
            {search.trim() ? "Aucun cours trouvé" : "Pas encore de cours pour ta classe"}
          </p>
          <p className="mt-2 text-sm text-muted-foreground">
            {search.trim()
              ? "Aucun programme ne correspond à ta recherche."
              : "Les cours de ta classe sont en préparation. En attendant, entraîne-toi avec la banque d'épreuves et les simulations."}
          </p>
          {!search.trim() && !toutVoir ? (
            <Button variant="outline" className="mt-4" onClick={() => setToutVoir(true)}>
              Voir tous les cours
            </Button>
          ) : null}
        </div>
      ) : (
        <div className="space-y-3">
          <div className="flex items-center justify-between text-xs text-muted-foreground px-1">
            <span>
              <strong>{filtered.length} cours</strong> disponibles
            </span>
          </div>

          <ul className="space-y-3">
            {filtered.map((p) => {
              const pct =
                p.totalConcepts > 0 ? Math.round((p.conceptsTermines / p.totalConcepts) * 100) : 0;

              return (
                <li key={p.id}>
                  <Link
                    to="/etudiant/cours/$programmeId"
                    params={{ programmeId: p.id }}
                    className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 rounded-2xl bg-card p-5 sm:p-6 shadow-sm border border-border/80 transition-all hover:border-primary/50 hover:shadow-md hover:bg-secondary/40 cursor-pointer"
                  >
                    <div className="flex items-start gap-4 min-w-0 flex-1">
                      <div className="min-w-0 flex-1">
                        <div className="flex flex-wrap items-center gap-2">
                          <p className="font-display text-base sm:text-lg font-bold text-foreground">
                            {p.titre}
                          </p>
                        </div>
                        {p.description && (
                          <p className="mt-1 text-xs sm:text-sm text-muted-foreground line-clamp-2 leading-relaxed">
                            {p.description}
                          </p>
                        )}
                        <div className="mt-2.5 flex flex-wrap items-center gap-2">
                          {p.matiereNom ? (
                            <span className="rounded-full bg-primary/10 px-2.5 py-0.5 text-xs font-bold text-primary">
                              {p.matiereNom}
                            </span>
                          ) : null}
                          {p.classeNom ? (
                            <span className="rounded-full bg-secondary px-2.5 py-0.5 text-xs font-semibold text-muted-foreground">
                              {p.classeNom}
                            </span>
                          ) : null}
                          <span className="rounded-full bg-secondary px-2.5 py-0.5 text-xs font-medium text-muted-foreground">
                            {p.totalChapitres !== undefined
                              ? `${p.totalChapitres} chapitres · ${p.totalConcepts} leçons`
                              : `${p.totalConcepts} leçons`}
                          </span>
                        </div>
                      </div>
                    </div>

                    <div className="flex items-center justify-between sm:justify-end gap-4 shrink-0 sm:border-l sm:border-border sm:pl-5">
                      <div className="text-left sm:text-right">
                        <span className="text-xs font-semibold text-muted-foreground block">
                          Progression
                        </span>
                        <div className="mt-1 flex items-center gap-2">
                          <Progress value={pct} className="h-2 w-24" />
                          <span className="text-xs font-bold text-foreground">{pct}%</span>
                        </div>
                      </div>

                      <Button size="sm" className="rounded-xl gap-1.5 font-bold shrink-0">
                        <span>{p.conceptsTermines > 0 ? "Continuer" : "Accéder au cours"}</span>
                        <ChevronRight className="size-4" />
                      </Button>
                    </div>
                  </Link>
                </li>
              );
            })}
          </ul>
        </div>
      )}
    </div>
  );
}
