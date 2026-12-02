import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { ErreurChargement } from "@/components/site/erreur-activation";
import {
  chargerAbonnes,
  chargerMessages,
  marquerTraite,
  supprimerAbonne,
  supprimerMessage,
} from "@/lib/contenus-site";

export const Route = createFileRoute("/_authenticated/admin/messages")({
  component: AdminMessagesPage,
  head: () => ({
    meta: [
      { title: "Messages et abonnés, Administration M'ANDAL" },
      { name: "robots", content: "noindex" },
    ],
  }),
});

function telechargerCsv(lignes: string[][], nom: string) {
  const csv = lignes.map((l) => l.map((c) => `"${c.replace(/"/g, '""')}"`).join(";")).join("\n");
  const a = document.createElement("a");
  a.href = URL.createObjectURL(new Blob(["﻿" + csv], { type: "text/csv" }));
  a.download = nom;
  a.click();
  URL.revokeObjectURL(a.href);
}

function AdminMessagesPage() {
  const queryClient = useQueryClient();
  const messages = useQuery({
    queryKey: ["admin-messages"],
    queryFn: chargerMessages,
    retry: false,
  });
  const abonnes = useQuery({ queryKey: ["admin-abonnes"], queryFn: chargerAbonnes, retry: false });
  const action = (p: Promise<void>, ok: string, cle: string) =>
    void p
      .then(() => {
        toast.success(ok);
        void queryClient.invalidateQueries({ queryKey: [cle] });
      })
      .catch((e: Error) => toast.error(e.message));

  return (
    <div className="space-y-8">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Messages et abonnés</h1>
        <p className="text-sm text-muted-foreground">
          Messages du formulaire de contact et inscrits à la lettre d'information.
        </p>
      </div>
      <ErreurChargement error={messages.error} />

      <section className="space-y-3">
        <h2 className="font-semibold text-foreground">
          Messages ({messages.data?.filter((m) => !m.traite).length ?? 0} à traiter)
        </h2>
        {(messages.data ?? []).length === 0 ? (
          <p className="text-sm text-muted-foreground">Aucun message.</p>
        ) : (
          <ul className="space-y-2">
            {messages.data!.map((m) => (
              <li
                key={m.id}
                className={`rounded-xl border border-border bg-card p-4 ${m.traite ? "opacity-60" : ""}`}
              >
                <div className="flex flex-wrap items-start justify-between gap-2">
                  <div>
                    <p className="font-semibold text-foreground">{m.sujet}</p>
                    <p className="text-xs text-muted-foreground">
                      {m.nom} · {[m.email, m.telephone].filter(Boolean).join(" · ")} ·{" "}
                      {new Date(m.created_at).toLocaleString("fr-FR")}
                    </p>
                  </div>
                  <div className="flex gap-2">
                    <Button
                      size="sm"
                      variant="outline"
                      className="rounded-lg"
                      onClick={() =>
                        action(
                          marquerTraite(m.id, !m.traite),
                          m.traite ? "Remis à traiter." : "Marqué comme traité.",
                          "admin-messages",
                        )
                      }
                    >
                      {m.traite ? "À traiter" : "Traité"}
                    </Button>
                    <Button
                      size="sm"
                      variant="ghost"
                      className="rounded-lg text-destructive"
                      onClick={() =>
                        window.confirm("Supprimer ce message ?") &&
                        action(supprimerMessage(m.id), "Message supprimé.", "admin-messages")
                      }
                    >
                      Supprimer
                    </Button>
                  </div>
                </div>
                <p className="mt-2 whitespace-pre-wrap text-sm text-foreground">{m.message}</p>
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="space-y-3">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h2 className="font-semibold text-foreground">
            Abonnés à la lettre d'information ({abonnes.data?.length ?? 0})
          </h2>
          <Button
            size="sm"
            variant="outline"
            className="rounded-lg"
            disabled={!abonnes.data?.length}
            onClick={() =>
              telechargerCsv(
                [
                  ["E-mail", "WhatsApp", "Date"],
                  ...(abonnes.data ?? []).map((a) => [
                    a.email ?? "",
                    a.whatsapp ?? "",
                    new Date(a.created_at).toLocaleDateString("fr-FR"),
                  ]),
                ],
                "abonnes-mandal.csv",
              )
            }
          >
            Exporter (CSV)
          </Button>
        </div>
        <ul className="divide-y divide-border rounded-xl border border-border bg-card">
          {(abonnes.data ?? []).map((a) => (
            <li key={a.id} className="flex items-center justify-between gap-2 px-4 py-2 text-sm">
              <span>{a.email ?? a.whatsapp}</span>
              <Button
                size="sm"
                variant="ghost"
                className="text-destructive"
                onClick={() =>
                  window.confirm("Retirer cet abonné ?") &&
                  action(supprimerAbonne(a.id), "Abonné retiré.", "admin-abonnes")
                }
              >
                Retirer
              </Button>
            </li>
          ))}
        </ul>
      </section>
    </div>
  );
}
