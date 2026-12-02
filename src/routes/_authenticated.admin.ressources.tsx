import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { ErreurChargement } from "@/components/site/erreur-activation";
import {
  THEMES_RESSOURCES,
  TYPES_RESSOURCES,
  chargerRessources,
  enregistrerRessource,
  supprimerRessource,
  televerserFichierRessource,
} from "@/lib/contenus-site";

export const Route = createFileRoute("/_authenticated/admin/ressources")({
  component: AdminRessourcesPage,
  head: () => ({
    meta: [{ title: "Ressources, Administration M'ANDAL" }, { name: "robots", content: "noindex" }],
  }),
});

const VIDE = {
  titre: "",
  description: "",
  theme: "education",
  type_ressource: "guide",
  lien_externe: "",
};

function AdminRessourcesPage() {
  const queryClient = useQueryClient();
  const { data = [], error } = useQuery({
    queryKey: ["admin-ressources"],
    queryFn: () => chargerRessources(true),
    retry: false,
  });
  const [f, setF] = useState(VIDE);
  const [fichier, setFichier] = useState<File | null>(null);
  const [envoi, setEnvoi] = useState(false);

  const rafraichir = () => {
    void queryClient.invalidateQueries({ queryKey: ["admin-ressources"] });
    void queryClient.invalidateQueries({ queryKey: ["ressources"] });
  };

  const ajouter = async () => {
    if (!fichier && !f.lien_externe.trim()) {
      toast.error("Ajoute un fichier ou un lien (https://…).");
      return;
    }
    setEnvoi(true);
    try {
      const fichier_chemin = fichier ? await televerserFichierRessource(fichier) : null;
      await enregistrerRessource({
        titre: f.titre.trim(),
        description: f.description.trim() || null,
        theme: f.theme,
        type_ressource: f.type_ressource,
        fichier_chemin,
        lien_externe: fichier ? null : f.lien_externe.trim(),
      });
      toast.success("Ressource ajoutée.");
      setF(VIDE);
      setFichier(null);
      rafraichir();
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Ajout impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Ressources</h1>
        <p className="text-sm text-muted-foreground">
          Guides, fiches d'orientation et textes officiels (page /ressources).
        </p>
      </div>
      <ErreurChargement error={error} />

      <section className="space-y-4 rounded-2xl border border-border bg-card p-5">
        <h2 className="font-semibold text-foreground">Ajouter une ressource</h2>
        <div className="grid gap-4 sm:grid-cols-2">
          <div className="space-y-1.5 sm:col-span-2">
            <Label htmlFor="titre">Titre</Label>
            <Input
              id="titre"
              value={f.titre}
              maxLength={200}
              onChange={(e) => setF({ ...f, titre: e.target.value })}
            />
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="theme">Thème</Label>
            <select
              id="theme"
              value={f.theme}
              onChange={(e) => setF({ ...f, theme: e.target.value })}
              className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
            >
              {Object.entries(THEMES_RESSOURCES).map(([c, l]) => (
                <option key={c} value={c}>
                  {l}
                </option>
              ))}
            </select>
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="type">Type</Label>
            <select
              id="type"
              value={f.type_ressource}
              onChange={(e) => setF({ ...f, type_ressource: e.target.value })}
              className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
            >
              {Object.entries(TYPES_RESSOURCES).map(([c, l]) => (
                <option key={c} value={c}>
                  {l}
                </option>
              ))}
            </select>
          </div>
          <div className="space-y-1.5 sm:col-span-2">
            <Label htmlFor="description">Description</Label>
            <Textarea
              id="description"
              rows={2}
              maxLength={1000}
              value={f.description}
              onChange={(e) => setF({ ...f, description: e.target.value })}
            />
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="fichier">Fichier (PDF ou image)</Label>
            <Input
              id="fichier"
              type="file"
              accept="application/pdf,image/jpeg,image/png,image/webp"
              onChange={(e) => setFichier(e.target.files?.[0] ?? null)}
            />
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="lien">Ou un lien (site officiel)</Label>
            <Input
              id="lien"
              type="url"
              placeholder="https://"
              value={f.lien_externe}
              disabled={Boolean(fichier)}
              onChange={(e) => setF({ ...f, lien_externe: e.target.value })}
            />
          </div>
        </div>
        <Button
          className="rounded-xl"
          disabled={envoi || f.titre.trim().length < 3}
          onClick={() => void ajouter()}
        >
          {envoi ? "Ajout…" : "Ajouter"}
        </Button>
      </section>

      <ul className="space-y-2">
        {data.map((r) => (
          <li
            key={r.id}
            className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-border bg-card p-4"
          >
            <div className="min-w-0">
              <p className="font-semibold text-foreground">{r.titre}</p>
              <p className="text-xs text-muted-foreground">
                {THEMES_RESSOURCES[r.theme as keyof typeof THEMES_RESSOURCES] ?? r.theme} ·{" "}
                {TYPES_RESSOURCES[r.type_ressource as keyof typeof TYPES_RESSOURCES] ??
                  r.type_ressource}
              </p>
            </div>
            <Button
              size="sm"
              variant="ghost"
              className="rounded-lg text-destructive"
              onClick={() => {
                if (!window.confirm(`Supprimer « ${r.titre} » ?`)) return;
                void supprimerRessource(r)
                  .then(() => {
                    toast.success("Ressource supprimée.");
                    rafraichir();
                  })
                  .catch((e: Error) => toast.error(e.message));
              }}
            >
              Supprimer
            </Button>
          </li>
        ))}
      </ul>
    </div>
  );
}
