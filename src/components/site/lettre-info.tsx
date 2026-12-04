import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { sAbonner } from "@/lib/contenus-site";
import { useAntiRobot } from "@/lib/anti-robot";

/** Inscription à la lettre d'information, par e-mail ou par WhatsApp. */
export function LettreInfo() {
  const [canal, setCanal] = useState<"email" | "whatsapp">("email");
  const [valeur, setValeur] = useState("");
  const [envoi, setEnvoi] = useState(false);
  const [ok, setOk] = useState(false);
  const { champPiege, estRobot } = useAntiRobot(2000);

  const envoyer = async (e: React.FormEvent) => {
    e.preventDefault();
    if (estRobot()) {
      setOk(true);
      return;
    }
    setEnvoi(true);
    try {
      await sAbonner(canal === "email" ? { email: valeur } : { whatsapp: valeur });
      setOk(true);
      setValeur("");
    } catch (err) {
      toast.error(err instanceof Error ? err.message : "Inscription impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  return (
    <div className="space-y-3">
      <h3 className="font-display text-base font-bold text-foreground">Lettre d'information</h3>
      {ok ? (
        <p className="text-sm text-muted-foreground">
          Merci, tu recevras nos prochaines nouvelles.
        </p>
      ) : (
        <form onSubmit={(e) => void envoyer(e)} className="relative space-y-2">
          {champPiege}
          <p className="text-sm text-muted-foreground">
            Concours, résultats et nouveautés, directement chez toi.
          </p>
          <div className="flex gap-1 text-xs font-semibold" role="radiogroup">
            {(["email", "whatsapp"] as const).map((c) => (
              <button
                key={c}
                type="button"
                role="radio"
                aria-checked={canal === c}
                onClick={() => setCanal(c)}
                className={
                  canal === c
                    ? "rounded-full bg-primary px-3 py-1 text-white"
                    : "rounded-full border border-border px-3 py-1 text-foreground hover:border-primary"
                }
              >
                {c === "email" ? "E-mail" : "WhatsApp"}
              </button>
            ))}
          </div>
          <div className="flex gap-2">
            <input
              type={canal === "email" ? "email" : "tel"}
              required
              value={valeur}
              onChange={(e) => setValeur(e.target.value)}
              placeholder={canal === "email" ? "ton@email.com" : "+237 6XX XX XX XX"}
              aria-label={canal === "email" ? "Adresse e-mail" : "Numéro WhatsApp"}
              className="h-10 min-w-0 flex-1 rounded-xl border border-border bg-white px-3 text-sm outline-none focus:border-primary focus:ring-2 focus:ring-primary/20"
            />
            <Button type="submit" className="rounded-xl" disabled={envoi}>
              {envoi ? "…" : "S'inscrire"}
            </Button>
          </div>
        </form>
      )}
    </div>
  );
}
