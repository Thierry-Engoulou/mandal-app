import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useMemo, useState } from "react";
import { Eye } from "lucide-react";
import { listerLiensParents } from "@/lib/parent.functions";
import { Input } from "@/components/ui/input";
import { Skeleton } from "@/components/ui/skeleton";

export const Route = createFileRoute("/_authenticated/admin/parents")({
  component: AdminParentsPage,
  head: () => ({
    meta: [
      { title: "Parents et enfants, Administration MANDAL" },
      { name: "description", content: "Comptes parents et enfants qu'ils suivent." },
      { name: "robots", content: "noindex" },
    ],
  }),
});

function AdminParentsPage() {
  const lister = useServerFn(listerLiensParents);
  const { data, isLoading, error } = useQuery({
    queryKey: ["admin-liens-parents"],
    queryFn: () => lister(),
  });
  const [recherche, setRecherche] = useState("");
  const liens = useMemo(() => {
    const q = recherche.trim().toLowerCase();
    if (!q) return data?.liens ?? [];
    return (data?.liens ?? []).filter((l) =>
      [l.parent_nom, l.parent_email, ...l.enfants.flatMap((e) => [e.nom, e.email])]
        .filter(Boolean)
        .some((t) => t!.toLowerCase().includes(q)),
    );
  }, [data, recherche]);

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Parents et enfants</h1>
        <p className="text-sm text-muted-foreground">
          Chaque parent relié à un enfant avec son code. « Voir son espace » montre exactement ce
          que voit le parent, en lecture seule. Tous les comptes parents, reliés ou non, sont dans{" "}
          <Link to="/admin/inscrits" className="font-semibold text-primary hover:underline">
            Inscrits
          </Link>{" "}
          (statut « Parent »).
        </p>
      </div>

      <Input
        value={recherche}
        onChange={(e) => setRecherche(e.target.value)}
        placeholder="Rechercher un parent ou un enfant…"
        className="max-w-md"
      />

      {isLoading ? (
        <Skeleton className="h-40 w-full rounded-2xl" />
      ) : error ? (
        <p className="rounded-xl border border-destructive/30 bg-destructive/10 p-4 text-sm text-destructive">
          {error instanceof Error ? error.message : "La liste n'a pas pu être chargée."}
        </p>
      ) : liens.length === 0 ? (
        <p className="rounded-2xl border border-dashed border-border p-8 text-center text-sm text-muted-foreground">
          {recherche
            ? "Aucun résultat."
            : "Aucun parent n'est encore relié à un enfant. Le lien se crée quand un parent saisit le code de son enfant."}
        </p>
      ) : (
        <div className="overflow-x-auto rounded-2xl border border-border bg-card">
          <table className="w-full text-sm">
            <thead className="bg-muted/50 text-left text-xs uppercase text-muted-foreground">
              <tr>
                <th className="px-4 py-3">Parent</th>
                <th className="px-4 py-3">Enfant(s) suivi(s)</th>
                <th className="px-4 py-3" />
              </tr>
            </thead>
            <tbody className="divide-y divide-border">
              {liens.map((l) => (
                <tr key={l.parent_id} className="align-top">
                  <td className="px-4 py-3">
                    <p className="font-medium text-foreground">{l.parent_nom}</p>
                    <p className="text-xs text-muted-foreground">{l.parent_email}</p>
                  </td>
                  <td className="px-4 py-3">
                    <ul className="space-y-1">
                      {l.enfants.map((e) => (
                        <li key={e.id}>
                          <span className="font-medium text-foreground">{e.nom}</span>{" "}
                          <span className="text-xs text-muted-foreground">{e.email}</span>
                        </li>
                      ))}
                    </ul>
                  </td>
                  <td className="px-4 py-3 text-right">
                    <Link
                      to="/etudiant/parent"
                      search={{ parent: l.parent_id }}
                      className="inline-flex items-center gap-1 whitespace-nowrap font-semibold text-primary hover:underline"
                    >
                      <Eye className="size-4" /> Voir son espace
                    </Link>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}
