import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { PageBanniere } from "@/components/site/page-banniere";
import { BANNIERES } from "@/lib/bannieres";
import { envoyerMessageContact } from "@/lib/contenus-site";
import { SITE_INFO } from "@/lib/site-info";
import { useAntiRobot } from "@/lib/anti-robot";

export const Route = createFileRoute("/_site/contact")({
  head: () =>
    enTetePage({ titre: "Contact", description: "Écrire à l'équipe M'ANDAL.", chemin: "/contact" }),
  component: ContactPage,
});

const VIDE = { nom: "", email: "", telephone: "", sujet: "", message: "" };

function ContactPage() {
  const [f, setF] = useState(VIDE);
  const [envoi, setEnvoi] = useState(false);
  const [envoye, setEnvoye] = useState(false);
  const { champPiege, estRobot } = useAntiRobot();
  const champ = (cle: keyof typeof VIDE) => ({
    value: f[cle],
    onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) =>
      setF((x) => ({ ...x, [cle]: e.target.value })),
  });

  const envoyer = async (e: React.FormEvent) => {
    e.preventDefault();
    if (estRobot()) {
      // Réponse identique pour ne pas renseigner le robot.
      setEnvoye(true);
      return;
    }
    setEnvoi(true);
    try {
      await envoyerMessageContact(f);
      setEnvoye(true);
      setF(VIDE);
    } catch (err) {
      toast.error(err instanceof Error ? err.message : "Envoi impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <>
      <PageBanniere
        banniere={BANNIERES.contact}
        titre="Contact"
        sousTitre="Une question, une suggestion, un partenariat ? Écris-nous."
        fil={[{ label: "Contact" }]}
      />
      <main className="mx-auto grid max-w-7xl gap-10 px-5 py-10 lg:grid-cols-3 lg:px-8">
        <div className="space-y-4">
          <h2 className="font-display text-xl font-bold text-navy">Nos coordonnées</h2>
          <dl className="space-y-3 text-sm">
            <div>
              <dt className="font-semibold text-foreground">Téléphone et WhatsApp</dt>
              <dd className="text-muted-foreground">{SITE_INFO.telephone}</dd>
            </div>
            <div>
              <dt className="font-semibold text-foreground">E-mail</dt>
              <dd>
                <a href={`mailto:${SITE_INFO.email}`} className="text-primary hover:underline">
                  {SITE_INFO.email}
                </a>
              </dd>
            </div>
            <div>
              <dt className="font-semibold text-foreground">Adresse</dt>
              <dd className="text-muted-foreground">{SITE_INFO.adresse}</dd>
            </div>
          </dl>
        </div>

        <div className="lg:col-span-2">
          {envoye ? (
            <div className="rounded-2xl border border-border bg-secondary/60 p-8">
              <h2 className="font-display text-xl font-bold text-navy">Message envoyé</h2>
              <p className="mt-2 text-sm text-muted-foreground">
                Merci. L'équipe M'ANDAL te répondra au plus vite.
              </p>
              <Button
                variant="outline"
                className="mt-4 rounded-xl"
                onClick={() => setEnvoye(false)}
              >
                Envoyer un autre message
              </Button>
            </div>
          ) : (
            <form
              onSubmit={(e) => void envoyer(e)}
              className="relative space-y-4 rounded-2xl border border-border bg-white p-6"
            >
              {champPiege}
              <h2 className="font-display text-xl font-bold text-navy">Écrire à l'équipe</h2>
              <div className="grid gap-4 sm:grid-cols-2">
                <div className="space-y-1.5">
                  <Label htmlFor="nom">Nom</Label>
                  <Input id="nom" required minLength={2} maxLength={120} {...champ("nom")} />
                </div>
                <div className="space-y-1.5">
                  <Label htmlFor="sujet">Sujet</Label>
                  <Input id="sujet" required minLength={2} maxLength={200} {...champ("sujet")} />
                </div>
                <div className="space-y-1.5">
                  <Label htmlFor="email">E-mail</Label>
                  <Input id="email" type="email" maxLength={200} {...champ("email")} />
                </div>
                <div className="space-y-1.5">
                  <Label htmlFor="telephone">Téléphone ou WhatsApp</Label>
                  <Input id="telephone" type="tel" maxLength={30} {...champ("telephone")} />
                </div>
              </div>
              <p className="text-xs text-muted-foreground">
                Indique au moins un e-mail ou un téléphone pour qu'on puisse te répondre.
              </p>
              <div className="space-y-1.5">
                <Label htmlFor="message">Message</Label>
                <Textarea
                  id="message"
                  required
                  minLength={5}
                  maxLength={5000}
                  rows={6}
                  {...champ("message")}
                />
              </div>
              <Button type="submit" className="rounded-xl" disabled={envoi}>
                {envoi ? "Envoi…" : "Envoyer le message"}
              </Button>
            </form>
          )}
        </div>
      </main>
    </>
  );
}
