import { useEffect, useState, type ReactNode } from "react";
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import { cn } from "@/lib/utils";

/** En-tête sobre d'un volet (Éducation, Citoyenneté, Culture). */
export function VoletEntete({ titre, sousTitre }: { titre: string; sousTitre: string }) {
  return (
    <div className="border-b border-border pb-6">
      <h1 className="font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
        {titre}
      </h1>
      <p className="mt-2 max-w-3xl text-base text-muted-foreground sm:text-lg">{sousTitre}</p>
    </div>
  );
}

export type RubriqueDepliante = {
  id: string;
  titre: string;
  resume?: string | undefined;
  contenu: ReactNode;
};

/** Liste de rubriques en menu déroulant : le détail ne s'affiche qu'au clic. */
export function RubriquesDepliantes({
  rubriques,
  ouverte,
  imbriquee = false,
}: {
  rubriques: RubriqueDepliante[];
  /** Rubrique ouverte à l'arrivée sur la page (lien de recherche, par exemple). */
  ouverte?: string | undefined;
  /** Sous-rubriques affichées à l'intérieur d'une rubrique. */
  imbriquee?: boolean;
}) {
  const [ouvertes, setOuvertes] = useState<string[]>(ouverte ? [ouverte] : []);

  // Choix d'une rubrique dans le menu de l'en-tête : elle s'ouvre et la page y défile.
  useEffect(() => {
    if (!ouverte || !rubriques.some((r) => r.id === ouverte)) return;
    setOuvertes((o) => (o.includes(ouverte) ? o : [...o, ouverte]));
    requestAnimationFrame(() =>
      document.getElementById(ouverte)?.scrollIntoView({ behavior: "smooth", block: "start" }),
    );
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [ouverte]);

  return (
    <Accordion
      type="multiple"
      value={ouvertes}
      onValueChange={setOuvertes}
      className={cn(imbriquee ? "space-y-2" : "space-y-3")}
    >
      {rubriques.map((r) => (
        <AccordionItem
          key={r.id}
          value={r.id}
          id={r.id}
          className={cn(
            "scroll-mt-32 rounded-2xl border border-border bg-white px-5 transition-colors data-[state=open]:border-primary",
            imbriquee && "rounded-xl px-4",
          )}
        >
          <AccordionTrigger className="group gap-4 py-4 hover:no-underline">
            <span>
              <span
                className={cn(
                  "block font-display font-bold text-navy transition-colors group-hover:text-primary",
                  imbriquee ? "text-base" : "text-lg sm:text-xl",
                )}
              >
                {r.titre}
              </span>
              {r.resume ? (
                <span className="mt-0.5 block text-sm font-normal text-muted-foreground">
                  {r.resume}
                </span>
              ) : null}
            </span>
          </AccordionTrigger>
          <AccordionContent className="pb-5">{r.contenu}</AccordionContent>
        </AccordionItem>
      ))}
    </Accordion>
  );
}
