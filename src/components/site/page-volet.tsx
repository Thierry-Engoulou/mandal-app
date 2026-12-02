import { useEffect, useState } from "react";
import { supabase } from "@/integrations/supabase/client";
import { AuthRequiredModal } from "@/components/auth-required-modal";
import { Button } from "@/components/ui/button";
import { RubriquesDepliantes } from "@/components/site/volet";
import { PageBanniere } from "@/components/site/page-banniere";
import { Partager } from "@/components/site/partager";
import { BANNIERES } from "@/lib/bannieres";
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
    <>
      <PageBanniere
        banniere={BANNIERES[categorie]}
        titre={titre}
        sousTitre={sousTitre}
        fil={[{ label: titre }]}
      />
      <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
        <AuthRequiredModal
          isOpen={module !== null}
          onClose={() => setModule(null)}
          title={module ?? titre}
          category={categorie}
        />
        <div>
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
                  <div className="flex flex-wrap items-center justify-between gap-3">
                    <Button
                      className="rounded-xl font-semibold"
                      onClick={() => ouvrirModule(r.titre)}
                    >
                      Ouvrir ce module
                    </Button>
                    <Partager
                      titre={`${r.titre}, M'ANDAL`}
                      chemin={`/${categorie}?rubrique=${r.id}`}
                    />
                  </div>
                </div>
              ),
            }))}
          />
        </div>
      </main>
    </>
  );
}
