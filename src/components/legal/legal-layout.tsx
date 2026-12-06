import type { ReactNode } from "react";
import { SITE_INFO } from "@/lib/site-info";

/** Mise en page commune des pages légales (texte lisible, sans décor). */
export function LegalLayout({ titre, children }: { titre: string; children: ReactNode }) {
  return (
    <div className="bg-white text-foreground">
      <main className="mx-auto max-w-3xl px-4 py-10">
        <h1 className="font-display text-3xl font-bold tracking-tight text-navy">{titre}</h1>
        <p className="mt-2 text-sm text-muted-foreground">
          Dernière mise à jour : {SITE_INFO.miseAJour}
        </p>
        <div className="legal-content mt-8 space-y-6 text-[15px] leading-relaxed text-foreground [&_a]:text-primary [&_a]:underline [&_h2]:mt-8 [&_h2]:font-display [&_h2]:text-xl [&_h2]:font-bold [&_li]:ml-5 [&_li]:list-disc [&_table]:w-full [&_table]:text-sm [&_td]:border [&_td]:border-border [&_td]:p-2 [&_td]:align-top [&_th]:border [&_th]:border-border [&_th]:bg-muted [&_th]:p-2 [&_th]:text-left [&_ul]:space-y-1">
          {children}
        </div>
      </main>
    </div>
  );
}
