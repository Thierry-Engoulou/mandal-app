import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useMemo, useState } from "react";
import { FileSpreadsheet, RefreshCw } from "lucide-react";
import { listerQuestions, type QuestionJournal } from "@/lib/journal-questions.functions";
import { formeCommune } from "@/lib/journal-questions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Skeleton } from "@/components/ui/skeleton";

export const Route = createFileRoute("/_authenticated/admin/questions")({
  component: AdminQuestionsPage,
  head: () => ({
    meta: [
      { title: "Questions des utilisateurs, Administration M'ANDAL" },
      { name: "robots", content: "noindex" },
    ],
  }),
});

const SOURCES: Record<QuestionJournal["source"], string> = {
  guide: "Guide de l'accueil",
  mandal_ia: "Mandal IA",
  orientation: "Conseiller d'orientation",
};

type Filtre = "toutes" | "sans-reponse" | "hors-charte" | "guide" | "mandal_ia" | "orientation";

const FILTRES: [Filtre, string][] = [
  ["toutes", "Toutes"],
  ["sans-reponse", "Guide : sans réponse"],
  ["hors-charte", "Hors charte"],
  ["guide", "Guide"],
  ["mandal_ia", "Mandal IA"],
  ["orientation", "Orientation"],
];

const sansReponse = (q: QuestionJournal) => q.source === "guide" && !q.reponses_guide;

function garder(q: QuestionJournal, filtre: Filtre): boolean {
  if (filtre === "toutes") return true;
  if (filtre === "sans-reponse") return sansReponse(q);
  if (filtre === "hors-charte") return q.dans_charte === false;
  return q.source === filtre;
}

const dateFr = (iso: string) =>
  new Date(iso).toLocaleString("fr-FR", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
  });

function charte(q: QuestionJournal): string {
  if (q.dans_charte === false) return "Hors charte";
  if (sansReponse(q)) return "Sans réponse";
  return q.dans_charte ? "Dans la charte" : "";
}

function exporterCsv(lignes: QuestionJournal[]) {
  const echap = (v: string) => `"${v.replace(/"/g, '""')}"`;
  const entete = [
    "Date",
    "Outil",
    "Question",
    "Statut",
    "Nom",
    "E-mail",
    "Classe",
    "Page",
    "Réponse",
  ];
  const csv = [
    entete.map(echap).join(";"),
    ...lignes.map((q) =>
      [
        dateFr(q.created_at),
        SOURCES[q.source],
        q.question,
        charte(q),
        q.compte?.nom ?? "Visiteur non connecté",
        q.compte?.email ?? "",
        q.compte?.classe ?? "",
        q.page ?? "",
        q.reponse ?? "",
      ]
        .map(echap)
        .join(";"),
    ),
  ].join("\n");
  const a = document.createElement("a");
  a.href = URL.createObjectURL(new Blob(["\uFEFF" + csv], { type: "text/csv" }));
  a.download = `questions-mandal-${new Date().toISOString().slice(0, 10)}.csv`;
  a.click();
  URL.revokeObjectURL(a.href);
}

function AdminQuestionsPage() {
  const lister = useServerFn(listerQuestions);
  const [filtre, setFiltre] = useState<Filtre>("toutes");
  const [recherche, setRecherche] = useState("");
  const {
    data = [],
    isLoading,
    error,
    refetch,
    isFetching,
  } = useQuery({ queryKey: ["admin-questions"], queryFn: () => lister() });

  const lignes = useMemo(() => {
    const r = formeCommune(recherche);
    return data.filter(
      (q) =>
        garder(q, filtre) &&
        (!r ||
          formeCommune(
            `${q.question} ${q.compte?.nom ?? ""} ${q.compte?.email ?? ""} ${q.compte?.classe ?? ""}`,
          ).includes(r)),
    );
  }, [data, filtre, recherche]);

  // Questions du guide restées sans réponse, regroupées : ce qu'il faut ajouter en priorité.
  const aAjouter = useMemo(() => {
    const groupes = new Map<string, { texte: string; nb: number }>();
    for (const q of data) {
      if (!sansReponse(q)) continue;
      const cle = formeCommune(q.question);
      const g = groupes.get(cle);
      if (g) g.nb += 1;
      else groupes.set(cle, { texte: q.question, nb: 1 });
    }
    return [...groupes.values()].sort((a, b) => b.nb - a.nb).slice(0, 15);
  }, [data]);

  const stats = [
    ["Questions enregistrées", data.length],
    ["Guide : sans réponse", data.filter(sansReponse).length],
    ["Hors charte", data.filter((q) => q.dans_charte === false).length],
    ["Visiteurs non connectés", data.filter((q) => !q.compte).length],
  ] as const;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-foreground">
            Questions des utilisateurs
          </h1>
          <p className="mt-1 max-w-3xl text-sm text-muted-foreground">
            Toutes les questions posées au guide de l'accueil, à Mandal IA et au conseiller
            d'orientation, avec le compte de l'auteur. Les questions « sans réponse » du guide
            montrent ce qu'il faut ajouter en priorité.
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" onClick={() => refetch()} disabled={isFetching}>
            <RefreshCw className="size-4" /> Actualiser
          </Button>
          <Button onClick={() => exporterCsv(lignes)} disabled={!lignes.length}>
            <FileSpreadsheet className="size-4" /> Exporter (Excel)
          </Button>
        </div>
      </div>

      {error ? (
        <p className="rounded-xl bg-destructive/10 p-4 text-sm text-destructive">
          {error.message.includes("journal_questions")
            ? "La table du journal n'existe pas encore : exécutez la migration 20270101110000_journal_questions.sql dans Supabase."
            : error.message}
        </p>
      ) : null}

      <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
        {stats.map(([titre, valeur]) => (
          <div key={titre} className="rounded-2xl bg-card p-4 shadow-sm">
            <p className="text-xs font-semibold uppercase text-muted-foreground">{titre}</p>
            <p className="mt-1 font-display text-2xl font-bold text-foreground">{valeur}</p>
          </div>
        ))}
      </div>

      {aAjouter.length ? (
        <section className="rounded-2xl bg-card p-4 shadow-sm">
          <h2 className="font-semibold text-foreground">
            À ajouter au guide (questions sans réponse les plus fréquentes)
          </h2>
          <ol className="mt-2 list-decimal space-y-1 pl-5 text-sm">
            {aAjouter.map((g) => (
              <li key={g.texte}>
                {g.texte} <span className="text-muted-foreground">({g.nb} fois)</span>
              </li>
            ))}
          </ol>
        </section>
      ) : null}

      <div className="flex flex-wrap items-center gap-2">
        {FILTRES.map(([f, libelle]) => (
          <Button
            key={f}
            size="sm"
            variant={filtre === f ? "default" : "outline"}
            onClick={() => setFiltre(f)}
          >
            {libelle}
          </Button>
        ))}
        <Input
          value={recherche}
          onChange={(e) => setRecherche(e.target.value)}
          placeholder="Rechercher (mot, nom, e-mail, classe)"
          className="ml-auto w-full sm:w-72"
        />
      </div>

      {isLoading ? (
        <Skeleton className="h-40 w-full" />
      ) : lignes.length === 0 ? (
        <p className="text-sm text-muted-foreground">Aucune question pour le moment.</p>
      ) : (
        <ul className="space-y-2">
          {lignes.slice(0, 500).map((q) => (
            <li key={q.id} className="rounded-2xl bg-card p-4 shadow-sm">
              <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-muted-foreground">
                <span>{dateFr(q.created_at)}</span>
                <span className="font-semibold text-primary">{SOURCES[q.source]}</span>
                {charte(q) ? (
                  <span
                    className={
                      q.dans_charte === false || sansReponse(q)
                        ? "font-semibold text-destructive"
                        : "text-emerald-700"
                    }
                  >
                    {charte(q)}
                  </span>
                ) : null}
                <span>
                  {q.compte
                    ? [q.compte.nom, q.compte.email, q.compte.classe].filter(Boolean).join(" · ")
                    : "Visiteur non connecté"}
                </span>
                {q.page ? <span>Page : {q.page}</span> : null}
              </div>
              <p className="mt-2 whitespace-pre-wrap text-sm font-medium text-foreground">
                {q.question}
              </p>
              {q.reponse ? (
                <details className="mt-2 text-sm">
                  <summary className="cursor-pointer text-primary">Voir la réponse</summary>
                  <p className="mt-2 whitespace-pre-wrap text-muted-foreground">{q.reponse}</p>
                </details>
              ) : null}
            </li>
          ))}
        </ul>
      )}
      {lignes.length > 500 ? (
        <p className="text-xs text-muted-foreground">
          Seules les 500 premières sont affichées : utilisez l'export Excel pour tout voir.
        </p>
      ) : null}
    </div>
  );
}
