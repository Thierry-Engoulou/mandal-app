import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Switch } from "@/components/ui/switch";
import { Textarea } from "@/components/ui/textarea";
import {
  chargerOpportunites,
  enregistrerOpportunite,
  formaterDate,
  supprimerOpportunite,
  type Opportunite,
  type TypeOpportunite,
} from "@/lib/opportunites";

export const Route = createFileRoute("/_authenticated/admin/opportunites")({
  component: AdminOpportunitesPage,
  head: () => ({
    meta: [
      { title: "Concours et bourses, Administration M'ANDAL" },
      { name: "robots", content: "noindex" },
    ],
  }),
});

const CHAMPS_TEXTE = [
  ["organisme", "Organisme"],
  ["pays", "Pays"],
  ["niveau", "Niveau (ex. : après le Bac, master)"],
  ["domaine", "Domaine"],
] as const;

type Brouillon = Partial<Opportunite> & { type: TypeOpportunite };

const aujourdHui = () => new Date().toISOString().slice(0, 10);

function AdminOpportunitesPage() {
  const queryClient = useQueryClient();
  const [onglet, setOnglet] = useState<TypeOpportunite>("concours");
  const [b, setB] = useState<Brouillon | null>(null);
  const [envoi, setEnvoi] = useState(false);
  const { data, error } = useQuery({
    queryKey: ["admin-opportunites", onglet],
    queryFn: () => chargerOpportunites(onglet, true),
    retry: false,
  });

  const rafraichir = () => {
    void queryClient.invalidateQueries({ queryKey: ["admin-opportunites"] });
    void queryClient.invalidateQueries({ queryKey: ["opportunites"] });
  };

  const champ = (cle: keyof Opportunite) => ({
    value: (b?.[cle] as string | null | undefined) ?? "",
    onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) =>
      b && setB({ ...b, [cle]: e.target.value || null }),
  });

  const sauver = async () => {
    if (!b?.titre || !b.lien_officiel) return;
    setEnvoi(true);
    try {
      const { id, type, titre, lien_officiel, ...reste } = b;
      await enregistrerOpportunite({
        ...(id ? { id } : {}),
        type,
        titre: titre.trim(),
        lien_officiel: lien_officiel.trim(),
        organisme: reste.organisme ?? null,
        pays: reste.pays ?? null,
        niveau: reste.niveau ?? null,
        domaine: reste.domaine ?? null,
        description: reste.description ?? null,
        criteres: reste.criteres ?? null,
        pieces: reste.pieces ?? null,
        date_limite: reste.date_limite ?? null,
        date_epreuves: reste.date_epreuves ?? null,
        verifie_le: reste.verifie_le ?? null,
        publie: reste.publie ?? true,
      });
      toast.success("Fiche enregistrée.");
      setB(null);
      rafraichir();
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl font-bold text-foreground">Concours et bourses</h1>
          <p className="text-sm text-muted-foreground">
            Chaque fiche porte son lien officiel et la date à laquelle vous l'avez vérifiée. Ne
            saisissez une date que si elle figure sur la source officielle.
          </p>
        </div>
        <Button
          className="rounded-xl"
          onClick={() => setB({ type: onglet, publie: true, verifie_le: aujourdHui() })}
        >
          Nouvelle fiche
        </Button>
      </div>

      <div className="flex gap-2">
        {(["concours", "bourse"] as const).map((t) => (
          <Button
            key={t}
            size="sm"
            variant={onglet === t ? "default" : "outline"}
            className="rounded-full"
            onClick={() => setOnglet(t)}
          >
            {t === "concours" ? "Concours" : "Bourses"}
          </Button>
        ))}
      </div>

      {error ? (
        <p className="rounded-2xl bg-destructive/10 p-4 text-sm text-destructive">
          {(error as Error).message}
        </p>
      ) : data === null ? (
        <p className="rounded-2xl bg-destructive/10 p-4 text-sm text-destructive">
          Fonction pas encore activée : exécutez le script 20261205090000_concours_bourses.sql dans
          Supabase.
        </p>
      ) : null}

      {b ? (
        <section className="space-y-4 rounded-2xl border border-border bg-card p-5">
          <div className="grid gap-4 sm:grid-cols-2">
            <div className="space-y-1.5 sm:col-span-2">
              <Label htmlFor="titre">Titre</Label>
              <Input id="titre" maxLength={200} {...champ("titre")} />
            </div>
            <div className="space-y-1.5 sm:col-span-2">
              <Label htmlFor="lien">Lien officiel (https://)</Label>
              <Input id="lien" type="url" {...champ("lien_officiel")} />
            </div>
            {CHAMPS_TEXTE.map(([cle, libelle]) => (
              <div key={cle} className="space-y-1.5">
                <Label htmlFor={cle}>{libelle}</Label>
                <Input id={cle} maxLength={200} {...champ(cle)} />
              </div>
            ))}
            <div className="space-y-1.5">
              <Label htmlFor="limite">Date limite</Label>
              <Input id="limite" type="date" {...champ("date_limite")} />
            </div>
            {b.type === "concours" ? (
              <div className="space-y-1.5">
                <Label htmlFor="epreuves">Date des épreuves</Label>
                <Input id="epreuves" type="date" {...champ("date_epreuves")} />
              </div>
            ) : null}
            <div className="space-y-1.5">
              <Label htmlFor="verifie">Vérifié le</Label>
              <Input id="verifie" type="date" {...champ("verifie_le")} />
            </div>
          </div>
          {(
            [
              ["description", "Description"],
              ["criteres", "Conditions d'admission ou d'éligibilité"],
              ["pieces", "Pièces à fournir"],
            ] as const
          ).map(([cle, libelle]) => (
            <div key={cle} className="space-y-1.5">
              <Label htmlFor={cle}>{libelle}</Label>
              <Textarea id={cle} rows={3} maxLength={4000} {...champ(cle)} />
            </div>
          ))}
          <label className="flex items-center gap-2 text-sm font-medium">
            <Switch checked={b.publie ?? true} onCheckedChange={(v) => setB({ ...b, publie: v })} />
            Publiée
          </label>
          <div className="flex gap-2">
            <Button
              className="rounded-xl"
              disabled={envoi || !b.titre || !b.lien_officiel}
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
        {(data ?? []).map((o) => (
          <li
            key={o.id}
            className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-border bg-card p-4"
          >
            <div className="min-w-0">
              <p className="font-semibold text-foreground">{o.titre}</p>
              <p className="text-xs text-muted-foreground">
                {[o.pays, formaterDate(o.date_limite) && `limite ${formaterDate(o.date_limite)}`]
                  .filter(Boolean)
                  .join(" · ")}
                {" · "}
                {o.verifie_le ? `vérifié le ${formaterDate(o.verifie_le)}` : "à vérifier"}
                {o.publie ? "" : " · non publiée"}
              </p>
            </div>
            <div className="flex gap-2">
              <Button
                size="sm"
                variant="outline"
                className="rounded-lg"
                onClick={() => setB({ ...o, type: o.type as TypeOpportunite })}
              >
                Modifier
              </Button>
              <Button
                size="sm"
                variant="ghost"
                className="rounded-lg text-destructive"
                onClick={() => {
                  if (!window.confirm(`Supprimer « ${o.titre} » ?`)) return;
                  void supprimerOpportunite(o.id)
                    .then(() => {
                      toast.success("Fiche supprimée.");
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
