import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { toast } from "sonner";
import { enTetePage } from "@/lib/seo";
import { supabase } from "@/integrations/supabase/client";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

export const Route = createFileRoute("/_site/nouveau-mot-de-passe")({
  ssr: false,
  head: () =>
    enTetePage({ titre: "Nouveau mot de passe", chemin: "/nouveau-mot-de-passe", indexer: false }),
  component: NouveauMotDePassePage,
});

/** Page ouverte depuis le lien reçu par e-mail : la session de récupération est
 *  créée automatiquement par Supabase à l'ouverture du lien. */
function NouveauMotDePassePage() {
  const navigate = useNavigate();
  const [pret, setPret] = useState<boolean | null>(null);
  const [mdp, setMdp] = useState("");
  const [mdp2, setMdp2] = useState("");
  const [envoi, setEnvoi] = useState(false);

  useEffect(() => {
    const { data } = supabase.auth.onAuthStateChange((evenement, session) => {
      if (evenement === "PASSWORD_RECOVERY" || session) setPret(true);
    });
    void supabase.auth.getSession().then(({ data: d }) => {
      if (d.session) setPret(true);
    });
    const delai = setTimeout(() => setPret((p) => p ?? false), 4000);
    return () => {
      data.subscription.unsubscribe();
      clearTimeout(delai);
    };
  }, []);

  const enregistrer = async (e: React.FormEvent) => {
    e.preventDefault();
    if (mdp.length < 8) {
      toast.error("Le mot de passe doit contenir au moins 8 caractères.");
      return;
    }
    if (mdp !== mdp2) {
      toast.error("Les deux mots de passe ne correspondent pas.");
      return;
    }
    setEnvoi(true);
    const { error } = await supabase.auth.updateUser({ password: mdp });
    setEnvoi(false);
    if (error) {
      toast.error(error.message);
      return;
    }
    toast.success("Mot de passe modifié. Tu peux te connecter.");
    await supabase.auth.signOut();
    void navigate({ to: "/auth" });
  };

  return (
    <main className="mx-auto max-w-md px-4 py-12">
      <div className="rounded-2xl border border-border bg-white p-8 shadow-sm">
        <h1 className="font-display text-2xl font-bold text-navy">Nouveau mot de passe</h1>
        {pret === null ? (
          <p className="mt-3 text-sm text-muted-foreground">Vérification du lien…</p>
        ) : pret === false ? (
          <div className="mt-3 space-y-3 text-sm text-muted-foreground">
            <p>Ce lien n'est plus valable (il a expiré ou a déjà servi).</p>
            <Link to="/mot-de-passe-oublie" className="font-medium text-primary hover:underline">
              Demander un nouveau lien
            </Link>
          </div>
        ) : (
          <form onSubmit={(e) => void enregistrer(e)} className="mt-4 space-y-4">
            <div className="space-y-2">
              <Label htmlFor="mdp">Nouveau mot de passe</Label>
              <Input
                id="mdp"
                type="password"
                autoComplete="new-password"
                required
                minLength={8}
                value={mdp}
                onChange={(e) => setMdp(e.target.value)}
                className="rounded-xl"
              />
            </div>
            <div className="space-y-2">
              <Label htmlFor="mdp2">Confirmer le mot de passe</Label>
              <Input
                id="mdp2"
                type="password"
                autoComplete="new-password"
                required
                value={mdp2}
                onChange={(e) => setMdp2(e.target.value)}
                className="rounded-xl"
              />
            </div>
            <Button type="submit" className="w-full rounded-xl" disabled={envoi}>
              {envoi ? "Enregistrement…" : "Enregistrer le mot de passe"}
            </Button>
          </form>
        )}
      </div>
    </main>
  );
}
