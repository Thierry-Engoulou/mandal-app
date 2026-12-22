import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useState, type FormEvent, type ReactNode } from "react";
import { toast } from "sonner";
import { BookOpenCheck, ClipboardCheck, GraduationCap, Trash2, Users } from "lucide-react";
import { delierEnfant, lierEnfant, suiviEnfants, type SuiviEnfant } from "@/lib/parent.functions";
import { MIN_ELEVES_COMPARAISON } from "@/lib/suivi-parent";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Skeleton } from "@/components/ui/skeleton";

export const Route = createFileRoute("/_authenticated/etudiant/parent")({
  component: EspaceParentPage,
  validateSearch: (search: Record<string, unknown>): { parent?: string } =>
    typeof search["parent"] === "string" ? { parent: search["parent"] } : {},
  head: () => ({
    meta: [
      { title: "Suivi de mon enfant, M'ANDAL" },
      {
        name: "description",
        content: "Progression de votre enfant et comparaison anonyme avec sa classe.",
      },
      { name: "robots", content: "noindex" },
    ],
  }),
});

const dateFr = (iso: string | null) =>
  iso
    ? new Date(iso).toLocaleDateString("fr-FR", {
        day: "numeric",
        month: "long",
        year: "numeric",
      })
    : "Aucune activité pour le moment";

const note = (n: number | null) => (n === null ? "—" : `${n.toLocaleString("fr-FR")}/20`);

function EspaceParentPage() {
  const suivre = useServerFn(suiviEnfants);
  const { parent } = Route.useSearch();
  const { data, isLoading, error } = useQuery({
    queryKey: ["suivi-enfants", parent ?? null],
    queryFn: () => suivre({ data: parent ? { parentId: parent } : {} }),
  });

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Suivi de mon enfant</h1>
        <p className="text-sm text-muted-foreground">
          Les leçons terminées, les notes des quiz et la comparaison avec sa classe. Les autres
          élèves ne sont jamais nommés.
        </p>
      </div>

      {isLoading ? (
        <Skeleton className="h-64 w-full rounded-2xl" />
      ) : error ? (
        <p className="rounded-xl border border-destructive/30 bg-destructive/10 p-4 text-sm text-destructive">
          {error instanceof Error ? error.message : "Le suivi n'a pas pu être chargé."}
        </p>
      ) : (
        <>
          {parent ? (
            <p className="rounded-xl border border-primary/30 bg-primary/5 p-4 text-sm text-foreground">
              Vue administrateur : vous voyez ce que voit ce parent, en lecture seule.{" "}
              <Link to="/admin/parents" className="font-semibold text-primary hover:underline">
                Retour à la liste des parents
              </Link>
            </p>
          ) : null}
          {parent && !data?.enfants.length ? (
            <p className="text-sm text-muted-foreground">Ce parent ne suit aucun enfant.</p>
          ) : null}
          {data?.enfants.map((e) => (
            <CarteEnfant key={e.id} enfant={e} lectureSeule={!!parent} />
          ))}
          {parent ? null : <RelierEnfant premier={!data?.enfants.length} />}
        </>
      )}
    </div>
  );
}

function RelierEnfant({ premier }: { premier: boolean }) {
  const lier = useServerFn(lierEnfant);
  const qc = useQueryClient();
  const [code, setCode] = useState("");
  const [envoi, setEnvoi] = useState(false);

  const valider = async (ev: FormEvent) => {
    ev.preventDefault();
    setEnvoi(true);
    try {
      const r = await lier({ data: { code } });
      toast.success(`${r.nom} est maintenant relié(e) à votre compte.`);
      setCode("");
      await qc.invalidateQueries({ queryKey: ["suivi-enfants"] });
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Le code n'a pas pu être vérifié.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <section className="rounded-2xl border border-border bg-card p-6">
      <h2 className="font-display text-lg font-bold text-foreground">
        {premier ? "Relier le compte de votre enfant" : "Ajouter un autre enfant"}
      </h2>
      <ol className="mt-3 list-decimal space-y-1 pl-5 text-sm text-muted-foreground">
        <li>Votre enfant se connecte à son propre compte M'ANDAL.</li>
        <li>
          Il ouvre <strong>Paramètres</strong>, rubrique <strong>« Code pour mes parents »</strong>.
        </li>
        <li>Il vous donne le code de 8 caractères, que vous saisissez ci-dessous.</li>
      </ol>
      <form onSubmit={valider} className="mt-4 flex flex-col gap-2 sm:flex-row sm:items-end">
        <div className="flex-1 space-y-1.5">
          <Label htmlFor="code-enfant">Code de votre enfant</Label>
          <Input
            id="code-enfant"
            value={code}
            onChange={(e) => setCode(e.target.value)}
            placeholder="Ex. : ABCD-EFGH"
            autoComplete="off"
            autoCapitalize="characters"
            className="uppercase tracking-widest"
          />
        </div>
        <Button type="submit" disabled={envoi || code.trim().length < 8}>
          {envoi ? "Vérification…" : "Relier"}
        </Button>
      </form>
      <p className="mt-3 text-xs text-muted-foreground">
        Votre enfant voit dans ses paramètres qui suit sa progression et peut retirer cet accès.
      </p>
    </section>
  );
}

function Tuile({
  icone,
  titre,
  valeur,
  detail,
}: {
  icone: ReactNode;
  titre: string;
  valeur: string;
  detail?: string | undefined;
}) {
  return (
    <div className="rounded-xl border border-border bg-background p-4">
      <div className="flex items-center gap-2 text-xs font-semibold text-muted-foreground">
        {icone}
        {titre}
      </div>
      <p className="mt-1 font-display text-2xl font-bold text-foreground">{valeur}</p>
      {detail ? <p className="mt-0.5 text-xs text-muted-foreground">{detail}</p> : null}
    </div>
  );
}

/** Deux barres sur 20 : l'enfant et la moyenne de la classe. */
function Comparaison({ enfant, classe }: { enfant: number; classe: number }) {
  const barre = (libelle: string, v: number, couleur: string) => (
    <div>
      <div className="flex justify-between text-xs">
        <span className="font-medium text-foreground">{libelle}</span>
        <span className="text-muted-foreground">{note(v)}</span>
      </div>
      <div className="mt-1 h-2.5 overflow-hidden rounded-full bg-muted">
        <div className={`h-full rounded-full ${couleur}`} style={{ width: `${(v / 20) * 100}%` }} />
      </div>
    </div>
  );
  return (
    <div className="space-y-3">
      {barre("Votre enfant", enfant, "bg-primary")}
      {barre("Moyenne de la classe", classe, "bg-slate-400")}
    </div>
  );
}

function CarteEnfant({ enfant: e, lectureSeule }: { enfant: SuiviEnfant; lectureSeule: boolean }) {
  const delier = useServerFn(delierEnfant);
  const qc = useQueryClient();
  const s = e.classe_stats;

  const retirer = async () => {
    if (!window.confirm(`Ne plus suivre ${e.nom} ?`)) return;
    try {
      await delier({ data: { eleveId: e.id } });
      await qc.invalidateQueries({ queryKey: ["suivi-enfants"] });
    } catch (err) {
      toast.error(err instanceof Error ? err.message : "Action impossible.");
    }
  };

  return (
    <section className="rounded-2xl border border-border bg-card p-6">
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div>
          <h2 className="font-display text-xl font-bold text-foreground">{e.nom}</h2>
          <p className="text-sm text-muted-foreground">
            {[e.classe ?? "Classe non renseignée", e.etablissement].filter(Boolean).join(" · ")}
          </p>
          <p className="text-xs text-muted-foreground">
            Dernière activité : {dateFr(e.derniere_activite)}
          </p>
        </div>
        {lectureSeule ? null : (
          <Button variant="ghost" size="sm" onClick={retirer} className="text-muted-foreground">
            <Trash2 className="mr-1 size-4" /> Ne plus suivre
          </Button>
        )}
      </div>

      <div className="mt-5 grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Tuile
          icone={<BookOpenCheck className="size-4" />}
          titre="Leçons terminées"
          valeur={String(e.lecons_terminees)}
          detail={
            s?.lecons_moyenne != null ? `Moyenne de la classe : ${s.lecons_moyenne}` : undefined
          }
        />
        <Tuile
          icone={<ClipboardCheck className="size-4" />}
          titre="Quiz faits"
          valeur={String(e.quiz_faits)}
        />
        <Tuile
          icone={<GraduationCap className="size-4" />}
          titre="Moyenne des quiz"
          valeur={note(e.moyenne)}
        />
        <Tuile
          icone={<Users className="size-4" />}
          titre="Rang dans la classe"
          valeur={s?.rang ? `${s.rang}${s.rang === 1 ? "er" : "e"}` : "—"}
          detail={s?.rang ? `sur ${s.eleves_notes} élèves notés` : undefined}
        />
      </div>

      <div className="mt-5 rounded-xl border border-border bg-background p-4">
        <h3 className="text-sm font-bold text-foreground">Comparaison avec la classe</h3>
        {!s ? (
          <p className="mt-2 text-sm text-muted-foreground">
            Votre enfant n'a pas encore indiqué sa classe. Il peut la choisir dans{" "}
            <strong>Paramètres → Profil</strong>.
          </p>
        ) : s.moyenne_classe === null ? (
          <p className="mt-2 text-sm text-muted-foreground">
            Pas encore assez d'élèves notés dans sa classe sur M'ANDAL ({s.eleves_notes} pour le
            moment, {MIN_ELEVES_COMPARAISON} au minimum) pour comparer sans dévoiler les notes de
            quelqu'un.
          </p>
        ) : e.moyenne === null ? (
          <p className="mt-2 text-sm text-muted-foreground">
            Moyenne de la classe : <strong>{note(s.moyenne_classe)}</strong> ({s.eleves_notes}{" "}
            élèves notés). Votre enfant n'a pas encore fait de quiz.
          </p>
        ) : (
          <div className="mt-3">
            <Comparaison enfant={e.moyenne} classe={s.moyenne_classe} />
          </div>
        )}
        {s ? (
          <p className="mt-3 text-xs text-muted-foreground">
            Classe sur M'ANDAL : {s.effectif} élève{s.effectif > 1 ? "s" : ""} inscrit
            {s.effectif > 1 ? "s" : ""}. Moyenne calculée sur la dernière tentative de chaque quiz.
          </p>
        ) : null}
      </div>

      <div className="mt-5">
        <h3 className="text-sm font-bold text-foreground">Activité récente</h3>
        {e.activites.length === 0 ? (
          <p className="mt-2 text-sm text-muted-foreground">
            Aucune leçon terminée ni aucun quiz pour le moment. Encouragez votre enfant à ouvrir{" "}
            <Link to="/etudiant/cours" className="font-semibold text-primary hover:underline">
              ses cours
            </Link>
            .
          </p>
        ) : (
          <ul className="mt-2 divide-y divide-border rounded-xl border border-border">
            {e.activites.map((a, i) => (
              <li key={i} className="flex items-center justify-between gap-3 px-4 py-2.5 text-sm">
                <div className="min-w-0">
                  <p className="truncate font-medium text-foreground">
                    {a.type === "quiz" ? "Quiz : " : "Leçon terminée : "}
                    {a.titre}
                  </p>
                  <p className="truncate text-xs text-muted-foreground">
                    {[a.cours, dateFr(a.date)].filter(Boolean).join(" · ")}
                  </p>
                </div>
                {a.note !== null ? (
                  <span className="shrink-0 rounded-full bg-primary/10 px-2.5 py-0.5 text-xs font-bold text-primary">
                    {note(a.note)}
                  </span>
                ) : null}
              </li>
            ))}
          </ul>
        )}
      </div>
    </section>
  );
}
