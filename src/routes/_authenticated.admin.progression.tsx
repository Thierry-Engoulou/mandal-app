import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useMemo, useState } from "react";
import { ChevronDown, ChevronUp, FileSpreadsheet, RefreshCw } from "lucide-react";
import {
  detailProgression,
  listerProgression,
  type LigneProgression,
} from "@/lib/progression.functions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Skeleton } from "@/components/ui/skeleton";

export const Route = createFileRoute("/_authenticated/admin/progression")({
  component: AdminProgressionPage,
  head: () => ({
    meta: [
      { title: "Progression des élèves, Administration MANDAL" },
      {
        name: "description",
        content: "Leçons terminées, notes des quiz et moyenne de chaque élève.",
      },
      { name: "robots", content: "noindex" },
    ],
  }),
});

const STATUTS: Record<string, string> = {
  eleve: "Élève",
  etudiant: "Étudiant",
  enseignant: "Enseignant",
  parent: "Parent",
};

const dateFr = (iso: string | null) =>
  iso
    ? new Date(iso).toLocaleString("fr-FR", {
        day: "2-digit",
        month: "2-digit",
        year: "numeric",
        hour: "2-digit",
        minute: "2-digit",
      })
    : "";
const note = (n: number | null) => (n === null ? "" : `${n.toLocaleString("fr-FR")}/20`);
const statutDe = (l: LigneProgression) =>
  l.statut ? (STATUTS[l.statut] ?? l.statut) : l.role === "teacher" ? "Enseignant" : "Élève";

const COLONNES: [string, (l: LigneProgression) => string][] = [
  ["Nom", (l) => l.nom_complet],
  ["Statut", statutDe],
  ["Classe", (l) => l.classe ?? ""],
  ["Établissement", (l) => l.etablissement ?? ""],
  ["Leçons terminées", (l) => String(l.lecons_terminees)],
  ["Quiz faits", (l) => String(l.quiz_faits)],
  ["Tentatives", (l) => String(l.tentatives)],
  ["Moyenne des quiz", (l) => note(l.moyenne_quiz)],
  ["Dernière activité", (l) => dateFr(l.derniere_activite)],
];

function exporterCsv(lignes: LigneProgression[]) {
  const echap = (v: string) => `"${v.replace(/"/g, '""')}"`;
  const csv = [
    COLONNES.map(([t]) => echap(t)).join(";"),
    ...lignes.map((l) => COLONNES.map(([, f]) => echap(f(l))).join(";")),
  ].join("\n");
  const url = URL.createObjectURL(new Blob(["\uFEFF" + csv], { type: "text/csv;charset=utf-8;" }));
  const a = document.createElement("a");
  a.href = url;
  a.download = `mandal_progression_${new Date().toISOString().slice(0, 10)}.csv`;
  a.click();
  URL.revokeObjectURL(url);
}

function AdminProgressionPage() {
  const lister = useServerFn(listerProgression);
  const { data, isLoading, error, refetch, isFetching } = useQuery({
    queryKey: ["admin-progression"],
    queryFn: () => lister(),
  });
  const [recherche, setRecherche] = useState("");
  const [seulementActifs, setSeulementActifs] = useState(true);
  const [ouvert, setOuvert] = useState<string | null>(null);

  const lignes = useMemo(() => data?.lignes ?? [], [data]);
  const filtrees = useMemo(() => {
    const q = recherche.trim().toLowerCase();
    return lignes.filter((l) => {
      if (seulementActifs && !l.lecons_terminees && !l.tentatives) return false;
      return !q || COLONNES.some(([, f]) => f(l).toLowerCase().includes(q));
    });
  }, [lignes, recherche, seulementActifs]);

  const actifs = lignes.filter((l) => l.lecons_terminees || l.tentatives);
  const avecMoyenne = lignes.filter((l) => l.moyenne_quiz !== null);
  const moyenneGenerale = avecMoyenne.length
    ? Math.round(
        (avecMoyenne.reduce((s, l) => s + (l.moyenne_quiz ?? 0), 0) / avecMoyenne.length) * 100,
      ) / 100
    : null;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-foreground">
            Progression des élèves
          </h1>
          <p className="text-sm text-muted-foreground">
            Leçons marquées comme terminées, quiz notés automatiquement sur 20, et moyenne de chaque
            élève. Clique sur une ligne pour voir le détail.
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" onClick={() => void refetch()} disabled={isFetching}>
            <RefreshCw className={`mr-2 size-4 ${isFetching ? "animate-spin" : ""}`} />
            Actualiser
          </Button>
          <Button onClick={() => exporterCsv(filtrees)} disabled={!filtrees.length}>
            <FileSpreadsheet className="mr-2 size-4" /> Exporter (CSV)
          </Button>
        </div>
      </div>

      {data && !data.quizDisponible && (
        <p className="rounded-xl bg-warning/10 px-4 py-3 text-sm text-foreground">
          Les notes des quiz ne sont pas encore enregistrées : exécutez le script «
          20261222090000_resultats_quiz.sql » dans Supabase.
        </p>
      )}

      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Compteur titre="Élèves actifs" valeur={actifs.length} />
        <Compteur
          titre="Leçons terminées"
          valeur={lignes.reduce((s, l) => s + l.lecons_terminees, 0)}
        />
        <Compteur titre="Quiz notés" valeur={lignes.reduce((s, l) => s + l.tentatives, 0)} />
        <Compteur titre="Moyenne générale" valeur={note(moyenneGenerale) || "—"} />
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <Input
          placeholder="Rechercher un élève, une classe…"
          value={recherche}
          onChange={(e) => setRecherche(e.target.value)}
          className="max-w-xs rounded-xl"
        />
        <label className="flex items-center gap-2 text-sm text-foreground">
          <input
            type="checkbox"
            checked={seulementActifs}
            onChange={(e) => setSeulementActifs(e.target.checked)}
          />
          Seulement les élèves qui ont commencé
        </label>
        <span className="text-sm text-muted-foreground">{filtrees.length} élève(s)</span>
      </div>

      {error ? (
        <p className="rounded-xl bg-destructive/10 px-4 py-3 text-sm text-destructive">
          {error instanceof Error ? error.message : "Erreur de chargement."}
        </p>
      ) : isLoading ? (
        <Skeleton className="h-64 w-full rounded-2xl" />
      ) : (
        <div className="overflow-x-auto rounded-2xl border border-border bg-card">
          <table className="w-full min-w-[900px] text-left text-sm">
            <thead className="bg-secondary/60 text-xs uppercase text-muted-foreground">
              <tr>
                <th className="w-8" />
                {COLONNES.map(([t]) => (
                  <th key={t} className="whitespace-nowrap px-3 py-2 font-semibold">
                    {t}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {filtrees.map((l) => (
                <LigneEleve
                  key={l.id}
                  ligne={l}
                  ouvert={ouvert === l.id}
                  basculer={() => setOuvert(ouvert === l.id ? null : l.id)}
                />
              ))}
              {!filtrees.length && (
                <tr>
                  <td
                    colSpan={COLONNES.length + 1}
                    className="px-3 py-6 text-center text-muted-foreground"
                  >
                    Aucun élève ne correspond.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      )}
      <p className="text-xs text-muted-foreground">
        Moyenne des quiz : pour chaque quiz, c'est la dernière tentative de l'élève qui compte.
        Toutes les tentatives restent visibles dans le détail.
      </p>
    </div>
  );
}

function LigneEleve({
  ligne,
  ouvert,
  basculer,
}: {
  ligne: LigneProgression;
  ouvert: boolean;
  basculer: () => void;
}) {
  return (
    <>
      <tr
        className="cursor-pointer border-t border-border align-top hover:bg-secondary/40"
        onClick={basculer}
      >
        <td className="px-2 py-2 text-muted-foreground">
          {ouvert ? <ChevronUp className="size-4" /> : <ChevronDown className="size-4" />}
        </td>
        {COLONNES.map(([t, f]) => (
          <td key={t} className="px-3 py-2 text-foreground">
            {f(ligne) || <span className="text-muted-foreground">—</span>}
          </td>
        ))}
      </tr>
      {ouvert && (
        <tr className="border-t border-border bg-secondary/20">
          <td colSpan={COLONNES.length + 1} className="px-4 py-4">
            <DetailEleve eleveId={ligne.id} />
          </td>
        </tr>
      )}
    </>
  );
}

function DetailEleve({ eleveId }: { eleveId: string }) {
  const detail = useServerFn(detailProgression);
  const { data, isLoading } = useQuery({
    queryKey: ["admin-progression-detail", eleveId],
    queryFn: () => detail({ data: { eleveId } }),
  });
  if (isLoading || !data) return <Skeleton className="h-24 w-full rounded-xl" />;
  return (
    <div className="grid gap-6 lg:grid-cols-2">
      <div>
        <h3 className="mb-2 text-sm font-bold text-foreground">
          Leçons terminées ({data.lecons.length})
        </h3>
        {data.lecons.length ? (
          <ul className="space-y-1 text-sm">
            {data.lecons.map((l, i) => (
              <li key={i} className="flex justify-between gap-3">
                <span>
                  {l.titre}
                  <span className="text-muted-foreground">
                    {[l.chapitre, l.cours].filter(Boolean).length
                      ? ` · ${[l.chapitre, l.cours].filter(Boolean).join(" · ")}`
                      : ""}
                  </span>
                </span>
                <span className="shrink-0 text-xs text-muted-foreground">{dateFr(l.date)}</span>
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm text-muted-foreground">Aucune leçon terminée.</p>
        )}
      </div>
      <div>
        <h3 className="mb-2 text-sm font-bold text-foreground">
          Quiz ({data.quiz.length} tentative{data.quiz.length > 1 ? "s" : ""})
        </h3>
        {data.quiz.length ? (
          <ul className="space-y-1 text-sm">
            {data.quiz.map((q, i) => (
              <li key={i} className="flex justify-between gap-3">
                <span>
                  {q.titre}
                  <span className="text-muted-foreground">
                    {q.cours ? ` · ${q.cours}` : ""} · {q.bonnes}/{q.total} bonnes réponses
                  </span>
                </span>
                <span className="shrink-0 font-semibold">
                  {note(q.note)}{" "}
                  <span className="text-xs font-normal text-muted-foreground">
                    {dateFr(q.date)}
                  </span>
                </span>
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm text-muted-foreground">Aucun quiz fait.</p>
        )}
      </div>
    </div>
  );
}

function Compteur({ titre, valeur }: { titre: string; valeur: number | string }) {
  return (
    <div className="rounded-2xl border border-border bg-card p-4">
      <p className="text-xs font-semibold text-muted-foreground">{titre}</p>
      <p className="mt-1 font-display text-2xl font-bold text-foreground">{valeur}</p>
    </div>
  );
}
