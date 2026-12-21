import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useMemo, useState } from "react";
import { FileSpreadsheet, RefreshCw, Users, Wifi } from "lucide-react";
import { listerInscrits, type Inscrit } from "@/lib/inscrits.functions";
import { ageDepuis } from "@/lib/appareil";
import { usePersonnesEnLigne } from "@/lib/presence";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Skeleton } from "@/components/ui/skeleton";

export const Route = createFileRoute("/_authenticated/admin/inscrits")({
  component: AdminInscritsPage,
  head: () => ({
    meta: [
      { title: "Inscrits, Administration MANDAL" },
      {
        name: "description",
        content: "Fiche des inscrits, ville et appareil de connexion, personnes en ligne.",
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
const ROLES: Record<string, string> = {
  student: "Élève",
  teacher: "Enseignant",
  chef_etablissement: "Chef d'établissement",
  admin: "Administrateur",
  super_admin: "Super admin",
};

const statutDe = (i: Inscrit) =>
  i.statut ? (STATUTS[i.statut] ?? i.statut) : `${ROLES[i.role] ?? i.role} (non précisé)`;
const sexeDe = (s: string | null) => (s === "F" ? "F" : s === "M" ? "M" : "");
const dateFr = (iso: string | null, heure = false) =>
  iso
    ? new Date(iso).toLocaleString("fr-FR", {
        day: "2-digit",
        month: "2-digit",
        year: "numeric",
        ...(heure ? { hour: "2-digit", minute: "2-digit" } : {}),
      })
    : "";

const COLONNES: [string, (i: Inscrit) => string][] = [
  ["Nom", (i) => i.nom ?? ""],
  ["Prénom", (i) => i.prenom ?? ""],
  ["Sexe", (i) => sexeDe(i.sexe)],
  ["Âge", (i) => String(ageDepuis(i.date_naissance) ?? "")],
  ["E-mail", (i) => i.email ?? ""],
  ["Téléphone", (i) => i.telephone ?? ""],
  ["Localisation", (i) => i.localite ?? ""],
  ["Statut", statutDe],
  ["Établissement", (i) => i.etablissement ?? ""],
  ["Classe", (i) => i.classe ?? ""],
  ["Ville de connexion", (i) => [i.ville_connexion, i.pays_connexion].filter(Boolean).join(", ")],
  ["Appareil", (i) => i.appareil ?? ""],
  ["Dernière connexion", (i) => dateFr(i.derniere_connexion, true)],
  ["Connexions (30 j)", (i) => String(i.connexions_30j)],
  ["Inscrit le", (i) => dateFr(i.inscrit_le)],
];

function exporterCsv(lignes: Inscrit[]) {
  const echap = (v: string) => `"${v.replace(/"/g, '""')}"`;
  const csv = [
    COLONNES.map(([t]) => echap(t)).join(";"),
    ...lignes.map((i) => COLONNES.map(([, f]) => echap(f(i))).join(";")),
  ].join("\n");
  const url = URL.createObjectURL(new Blob(["\uFEFF" + csv], { type: "text/csv;charset=utf-8;" }));
  const a = document.createElement("a");
  a.href = url;
  a.download = `mandal_inscrits_${new Date().toISOString().slice(0, 10)}.csv`;
  a.click();
  URL.revokeObjectURL(url);
}

function AdminInscritsPage() {
  const lister = useServerFn(listerInscrits);
  const enLigne = usePersonnesEnLigne();
  const { data, isLoading, error, refetch, isFetching } = useQuery({
    queryKey: ["admin-inscrits"],
    queryFn: () => lister(),
  });
  const [recherche, setRecherche] = useState("");
  const [filtreStatut, setFiltreStatut] = useState("");
  const [filtreSexe, setFiltreSexe] = useState("");

  const inscrits = useMemo(() => data ?? [], [data]);
  const filtres = useMemo(() => {
    const q = recherche.trim().toLowerCase();
    return inscrits.filter((i) => {
      if (filtreStatut && (i.statut ?? "") !== filtreStatut) return false;
      if (filtreSexe && (i.sexe ?? "") !== filtreSexe) return false;
      if (!q) return true;
      return COLONNES.some(([, f]) => f(i).toLowerCase().includes(q));
    });
  }, [inscrits, recherche, filtreStatut, filtreSexe]);

  const compte = (f: (i: Inscrit) => boolean) => inscrits.filter(f).length;
  const sansFiche = compte((i) => !i.statut && !i.sexe && !i.localite);

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-foreground">Inscrits</h1>
          <p className="text-sm text-muted-foreground">
            Informations des comptes, ville et appareil de la dernière connexion.
          </p>
        </div>
        <div className="flex gap-2">
          <Button variant="outline" onClick={() => void refetch()} disabled={isFetching}>
            <RefreshCw className={`mr-2 size-4 ${isFetching ? "animate-spin" : ""}`} />
            Actualiser
          </Button>
          <Button onClick={() => exporterCsv(filtres)} disabled={!filtres.length}>
            <FileSpreadsheet className="mr-2 size-4" /> Exporter (CSV)
          </Button>
        </div>
      </div>

      <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-6">
        <Compteur
          icone={<Wifi className="size-4 text-success" />}
          titre="En ligne maintenant"
          valeur={enLigne.total}
          detail={`${enLigne.connectes} connecté(s), ${enLigne.visiteurs} visiteur(s)`}
        />
        <Compteur icone={<Users className="size-4" />} titre="Inscrits" valeur={inscrits.length} />
        <Compteur
          titre="Élèves / étudiants"
          valeur={compte((i) => i.statut === "eleve" || i.statut === "etudiant")}
        />
        <Compteur titre="Enseignants" valeur={compte((i) => i.statut === "enseignant")} />
        <Compteur titre="Parents" valeur={compte((i) => i.statut === "parent")} />
        <Compteur
          titre="Filles / garçons"
          valeur={`${compte((i) => i.sexe === "F")} / ${compte((i) => i.sexe === "M")}`}
        />
      </div>

      {sansFiche > 0 && (
        <p className="rounded-xl bg-warning/10 px-4 py-3 text-sm text-foreground">
          {sansFiche} compte(s) créé(s) avant la nouvelle fiche n'ont pas encore rempli leurs
          informations. Elles apparaîtront quand ces personnes les complèteront dans leurs
          Paramètres (« Mes informations »).
        </p>
      )}

      <div className="flex flex-wrap gap-2">
        <Input
          placeholder="Rechercher (nom, ville, établissement…)"
          value={recherche}
          onChange={(e) => setRecherche(e.target.value)}
          className="max-w-xs rounded-xl"
        />
        <select
          value={filtreStatut}
          onChange={(e) => setFiltreStatut(e.target.value)}
          className="rounded-xl border border-input bg-background px-3 text-sm"
          aria-label="Filtrer par statut"
        >
          <option value="">Tous les statuts</option>
          {Object.entries(STATUTS).map(([v, l]) => (
            <option key={v} value={v}>
              {l}
            </option>
          ))}
        </select>
        <select
          value={filtreSexe}
          onChange={(e) => setFiltreSexe(e.target.value)}
          className="rounded-xl border border-input bg-background px-3 text-sm"
          aria-label="Filtrer par sexe"
        >
          <option value="">Tous</option>
          <option value="F">Féminin</option>
          <option value="M">Masculin</option>
        </select>
        <span className="self-center text-sm text-muted-foreground">
          {filtres.length} résultat(s)
        </span>
      </div>

      {error ? (
        <p className="rounded-xl bg-destructive/10 px-4 py-3 text-sm text-destructive">
          {error instanceof Error ? error.message : "Erreur de chargement."}
        </p>
      ) : isLoading ? (
        <Skeleton className="h-64 w-full rounded-2xl" />
      ) : (
        <div className="overflow-x-auto rounded-2xl border border-border bg-card">
          <table className="w-full min-w-[1200px] text-left text-sm">
            <thead className="bg-secondary/60 text-xs uppercase text-muted-foreground">
              <tr>
                {COLONNES.map(([t]) => (
                  <th key={t} className="whitespace-nowrap px-3 py-2 font-semibold">
                    {t}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {filtres.map((i) => (
                <tr key={i.id} className="border-t border-border align-top">
                  {COLONNES.map(([t, f]) => (
                    <td key={t} className="px-3 py-2 text-foreground">
                      {f(i) || <span className="text-muted-foreground">—</span>}
                    </td>
                  ))}
                </tr>
              ))}
              {!filtres.length && (
                <tr>
                  <td
                    colSpan={COLONNES.length}
                    className="px-3 py-6 text-center text-muted-foreground"
                  >
                    Aucun inscrit ne correspond.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      )}
      <p className="text-xs text-muted-foreground">
        La ville de connexion est déduite approximativement de l'adresse internet (l'adresse
        elle-même n'est pas conservée). Historique des connexions gardé 180 jours.
      </p>
    </div>
  );
}

function Compteur({
  titre,
  valeur,
  detail,
  icone,
}: {
  titre: string;
  valeur: number | string;
  detail?: string;
  icone?: React.ReactNode;
}) {
  return (
    <div className="rounded-2xl border border-border bg-card p-4">
      <p className="flex items-center gap-1.5 text-xs font-semibold text-muted-foreground">
        {icone}
        {titre}
      </p>
      <p className="mt-1 font-display text-2xl font-bold text-foreground">{valeur}</p>
      {detail && <p className="text-xs text-muted-foreground">{detail}</p>}
    </div>
  );
}
