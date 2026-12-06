import type { ReactNode } from "react";
import type { Banniere } from "@/lib/bannieres";
import { FilAriane, type Etape } from "@/components/site/fil-ariane";

/** Bannière d'un onglet : photo en arrière-plan, titre et fil d'Ariane. Le crédit
 *  de la photo (obligatoire) figure sur la page « Crédits photos ». */
export function PageBanniere({
  banniere,
  titre,
  sousTitre,
  fil,
  children,
}: {
  banniere?: Banniere | undefined;
  titre: string;
  sousTitre?: string;
  fil: Etape[];
  children?: ReactNode;
}) {
  return (
    <section className="relative overflow-hidden border-b border-border bg-background">
      {banniere ? (
        <>
          <img
            src={banniere.src}
            alt={banniere.alt}
            className="absolute inset-0 h-full w-full object-cover"
            style={{ objectPosition: banniere.cadrage ?? "center" }}
            loading="eager"
          />
          {/* Voile clair à gauche : la photo reste visible, le texte lisible. */}
          <div className="absolute inset-0 bg-gradient-to-r from-background via-background/85 to-background/10" />
        </>
      ) : null}
      <div className="relative mx-auto flex min-h-56 max-w-7xl flex-col justify-center px-5 py-10 sm:min-h-72 lg:px-8">
        <FilAriane etapes={fil} />
        <h1 className="mt-4 max-w-2xl font-display text-3xl font-bold tracking-tight text-navy sm:text-5xl">
          {titre}
        </h1>
        {sousTitre ? (
          <p className="mt-3 max-w-xl text-base text-foreground/80 sm:text-lg">{sousTitre}</p>
        ) : null}
        {children}
      </div>
    </section>
  );
}
