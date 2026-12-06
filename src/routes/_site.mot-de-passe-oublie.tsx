import { createFileRoute, Link } from "@tanstack/react-router";
import { useState } from "react";
import { toast } from "sonner";
import { enTetePage } from "@/lib/seo";
import { supabase } from "@/integrations/supabase/client";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

export const Route = createFileRoute("/_site/mot-de-passe-oublie")({
  head: () =>
    enTetePage({ titre: "Mot de passe oublié", chemin: "/mot-de-passe-oublie", indexer: false }),
  component: MotDePasseOubliePage,
});

function MotDePasseOubliePage() {
  const [email, setEmail] = useState("");
  const [envoi, setEnvoi] = useState(false);
  const [envoye, setEnvoye] = useState(false);

  const envoyer = async (e: React.FormEvent) => {
    e.preventDefault();
    setEnvoi(true);
    const { error } = await supabase.auth.resetPasswordForEmail(email.trim(), {
      redirectTo: `${window.location.origin}/nouveau-mot-de-passe`,
    });
    setEnvoi(false);
    // Même message que l'adresse existe ou non : on ne révèle pas qui a un compte.
    if (error && !/not found|invalid/i.test(error.message)) {
      toast.error("Envoi impossible pour le moment. Réessaie dans quelques minutes.");
      return;
    }
    setEnvoye(true);
  };

  return (
    <main className="mx-auto max-w-md px-4 py-12">
      <div className="rounded-2xl border border-border bg-white p-8 shadow-sm">
        <h1 className="font-display text-2xl font-bold text-navy">Mot de passe oublié</h1>
        {envoye ? (
          <p className="mt-3 text-sm text-muted-foreground">
            Si un compte existe avec l'adresse <strong>{email}</strong>, un e-mail vient d'être
            envoyé avec un lien pour choisir un nouveau mot de passe. Pense à regarder dans les
            courriers indésirables.
          </p>
        ) : (
          <form onSubmit={(e) => void envoyer(e)} className="mt-4 space-y-4">
            <p className="text-sm text-muted-foreground">
              Indique l'adresse e-mail de ton compte : tu recevras un lien pour choisir un nouveau
              mot de passe.
            </p>
            <div className="space-y-2">
              <Label htmlFor="email">Adresse e-mail</Label>
              <Input
                id="email"
                type="email"
                required
                autoComplete="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="rounded-xl"
              />
            </div>
            <Button type="submit" className="w-full rounded-xl" disabled={envoi}>
              {envoi ? "Envoi…" : "Recevoir le lien"}
            </Button>
          </form>
        )}
        <p className="mt-6 text-center text-sm">
          <Link to="/auth" className="font-medium text-primary hover:underline">
            Retour à la connexion
          </Link>
        </p>
      </div>
    </main>
  );
}
