import { useEffect, useState } from "react";
import { supabase } from "@/integrations/supabase/client";
import { AuthRequiredModal } from "@/components/auth-required-modal";
import { Button } from "@/components/ui/button";
import { RubriquesDepliantes, VoletEntete } from "@/components/site/volet";
import type { RubriqueVolet } from "@/lib/volets";

/** Page d'un volet (Citoyenneté, Culture) : rubriques dépliantes, détail au clic. */
export function PageVolet({
  titre,
  sousTitre,
  categorie,
  rubriques,
  ouverte,
}: {
  titre: string;
  sousTitre: string;
  categorie: "citoyennete" | "culture";
  rubriques: RubriqueVolet[];
  ouverte?: string | undefined;
}) {
  const [connecte, setConnecte] = useState(false);
  const [module, setModule] = useState<string | null>(null);

  useEffect(() => {
    void supabase.auth.getSession().then(({ data }) => setConnecte(Boolean(data.session)));
  }, []);

  const ouvrirModule = (nom: string) => {
    if (connecte) window.open("/etudiant/cours", "_blank", "noopener");
    else setModule(nom);
  };

  return (
    <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
      <AuthRequiredModal
        isOpen={module !== null}
        onClose={() => setModule(null)}
        title={module ?? titre}
        category={categorie}
      />
      <VoletEntete titre={titre} sousTitre={sousTitre} />
      <div className="mt-8">
        <RubriquesDepliantes
          ouverte={ouverte}
          rubriques={rubriques.map((r) => ({
            id: r.id,
            titre: r.titre,
            resume: r.resume,
            contenu: (
              <div className="space-y-5">
                <dl className="grid gap-4 sm:grid-cols-2">
                  {r.points.map((p) => (
                    <div key={p.titre} className="rounded-xl bg-secondary/60 p-4">
                      <dt className="font-semibold text-foreground">{p.titre}</dt>
                      <dd className="mt-1 leading-relaxed text-muted-foreground">{p.texte}</dd>
                    </div>
                  ))}
                </dl>
                <Button className="rounded-xl font-semibold" onClick={() => ouvrirModule(r.titre)}>
                  Ouvrir ce module
                </Button>
              </div>
            ),
          }))}
        />
      </div>
    </main>
  );
}
