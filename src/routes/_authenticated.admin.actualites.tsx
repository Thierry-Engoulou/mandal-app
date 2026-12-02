import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Switch } from "@/components/ui/switch";
import { Textarea } from "@/components/ui/textarea";
import { ErreurChargement } from "@/components/site/erreur-activation";
import {
  CATEGORIES_ARTICLES,
  chargerArticles,
  enregistrerArticle,
  slugifier,
  supprimerArticle,
  televerserImageArticle,
  urlPublique,
  type Article,
} from "@/lib/contenus-site";

export const Route = createFileRoute("/_authenticated/admin/actualites")({
  component: AdminActualitesPage,
  head: () => ({
    meta: [{ title: "Actualités, Administration M'ANDAL" }, { name: "robots", content: "noindex" }],
  }),
});

type Brouillon = {
  id?: string;
  titre: string;
  slug: string;
  resume: string;
  contenu: string;
  categorie: string;
  image_chemin: string | null;
  publie: boolean;
  publie_le: string | null;
};

const NOUVEAU: Brouillon = {
  titre: "",
  slug: "",
  resume: "",
  contenu: "",
  categorie: "evenements",
  image_chemin: null,
  publie: false,
  publie_le: null,
};

function AdminActualitesPage() {
  const queryClient = useQueryClient();
  const { data = [], error } = useQuery({
    queryKey: ["admin-articles"],
    queryFn: () => chargerArticles({ tous: true, limite: 500 }),
    retry: false,
  });
  const [b, setB] = useState<Brouillon | null>(null);
  const [envoi, setEnvoi] = useState(false);

  const rafraichir = () => {
    void queryClient.invalidateQueries({ queryKey: ["admin-articles"] });
    void queryClient.invalidateQueries({ queryKey: ["articles"] });
  };

  const editer = (a: Article) =>
    setB({
      id: a.id,
      titre: a.titre,
      slug: a.slug,
      resume: a.resume ?? "",
      contenu: a.contenu,
      categorie: a.categorie,
      image_chemin: a.image_chemin,
      publie: a.publie,
      publie_le: a.publie_le,
    });

  const sauver = async () => {
    if (!b) return;
    setEnvoi(true);
    try {
      await enregistrerArticle({
        ...(b.id ? { id: b.id } : {}),
        titre: b.titre.trim(),
        slug: b.slug || slugifier(b.titre),
        resume: b.resume.trim() || null,
        contenu: b.contenu,
        categorie: b.categorie,
        image_chemin: b.image_chemin,
        publie: b.publie,
        publie_le: b.publie_le,
      });
      toast.success(b.publie ? "Article publié." : "Brouillon enregistré.");
      setB(null);
      rafraichir();
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  const image = async (f: File | undefined) => {
    if (!f || !b) return;
    try {
      const chemin = await televerserImageArticle(f);
      setB({ ...b, image_chemin: chemin });
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Envoi de l'image impossible.");
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-foreground">Actualités</h1>
          <p className="text-sm text-muted-foreground">
            Articles sur les concours, les résultats et les événements (page /actualites).
          </p>
        </div>
        <Button className="rounded-xl" onClick={() => setB({ ...NOUVEAU })}>
          Nouvel article
        </Button>
      </div>
      <ErreurChargement error={error} />

      {b ? (
        <section className="space-y-4 rounded-2xl border border-border bg-card p-5">
          <div className="grid gap-4 sm:grid-cols-2">
            <div className="space-y-1.5">
              <Label htmlFor="titre">Titre</Label>
              <Input
                id="titre"
                value={b.titre}
                maxLength={200}
                onChange={(e) =>
                  setB({
                    ...b,
                    titre: e.target.value,
                    slug: b.id ? b.slug : slugifier(e.target.value),
                  })
                }
              />
            </div>
            <div className="space-y-1.5">
              <Label htmlFor="categorie">Catégorie</Label>
              <select
                id="categorie"
                value={b.categorie}
                onChange={(e) => setB({ ...b, categorie: e.target.value })}
                className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
              >
                {Object.entries(CATEGORIES_ARTICLES).map(([cle, libelle]) => (
                  <option key={cle} value={cle}>
                    {libelle}
                  </option>
                ))}
              </select>
            </div>
          </div>
          <p className="text-xs text-muted-foreground">Adresse : /actualites/{b.slug || "…"}</p>
          <div className="space-y-1.5">
            <Label htmlFor="resume">Résumé (affiché sur la carte)</Label>
            <Textarea
              id="resume"
              rows={2}
              maxLength={400}
              value={b.resume}
              onChange={(e) => setB({ ...b, resume: e.target.value })}
            />
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="contenu">
              Texte (titres avec ##, listes avec -, gras avec **mot**)
            </Label>
            <Textarea
              id="contenu"
              rows={12}
              maxLength={50000}
              value={b.contenu}
              onChange={(e) => setB({ ...b, contenu: e.target.value })}
            />
          </div>
          <div className="flex flex-wrap items-center gap-4">
            {b.image_chemin ? (
              <img
                src={urlPublique("actualites", b.image_chemin)}
                alt=""
                className="h-20 rounded-lg object-cover"
              />
            ) : null}
            <label className="cursor-pointer text-sm font-semibold text-primary hover:underline">
              {b.image_chemin ? "Changer l'image" : "Ajouter une image"}
              <input
                type="file"
                accept="image/jpeg,image/png,image/webp"
                className="sr-only"
                onChange={(e) => void image(e.target.files?.[0])}
              />
            </label>
            <label className="flex items-center gap-2 text-sm font-medium">
              <Switch checked={b.publie} onCheckedChange={(v) => setB({ ...b, publie: v })} />
              Publié
            </label>
          </div>
          <div className="flex gap-2">
            <Button
              className="rounded-xl"
              disabled={envoi || b.titre.trim().length < 3}
              onClick={() => void sauver()}
            >
              {envoi ? "Enregistrement…" : "Enregistrer"}
            </Button>
            <Button variant="ghost" className="rounded-xl" onClick={() => setB(null)}>
              Annuler
            </Button>
          </div>
        </section>
      ) : null}

      <ul className="space-y-2">
        {data.map((a) => (
          <li
            key={a.id}
            className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-border bg-card p-4"
          >
            <div className="min-w-0">
              <p className="font-semibold text-foreground">{a.titre}</p>
              <p className="text-xs text-muted-foreground">
                {CATEGORIES_ARTICLES[a.categorie as keyof typeof CATEGORIES_ARTICLES] ??
                  a.categorie}{" "}
                · {a.publie ? "Publié" : "Brouillon"}
              </p>
            </div>
            <div className="flex gap-2">
              <Button size="sm" variant="outline" className="rounded-lg" onClick={() => editer(a)}>
                Modifier
              </Button>
              <Button
                size="sm"
                variant="ghost"
                className="rounded-lg text-destructive"
                onClick={() => {
                  if (!window.confirm(`Supprimer « ${a.titre} » ?`)) return;
                  void supprimerArticle(a)
                    .then(() => {
                      toast.success("Article supprimé.");
                      rafraichir();
                    })
                    .catch((e: Error) => toast.error(e.message));
                }}
              >
                Supprimer
              </Button>
            </div>
          </li>
        ))}
      </ul>
    </div>
  );
}
