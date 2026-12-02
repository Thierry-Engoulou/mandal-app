import { Link } from "@tanstack/react-router";
import { ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

export type Etape = { label: string; to?: string; search?: Record<string, string | undefined> };

/** Fil d'Ariane : Accueil > Éducation > Terminale C. */
export function FilAriane({ etapes, className }: { etapes: Etape[]; className?: string }) {
  const toutes: Etape[] = [{ label: "Accueil", to: "/" }, ...etapes];
  return (
    <nav aria-label="Fil d'Ariane" className={cn("text-sm", className)}>
      <ol className="flex flex-wrap items-center gap-1 text-muted-foreground">
        {toutes.map((e, i) => {
          const derniere = i === toutes.length - 1;
          return (
            <li key={`${e.label}-${i}`} className="flex items-center gap-1">
              {i > 0 ? <ChevronRight className="size-3.5" aria-hidden="true" /> : null}
              {e.to && !derniere ? (
                <Link
                  to={e.to}
                  search={e.search as never}
                  className="transition-colors hover:text-primary hover:underline"
                >
                  {e.label}
                </Link>
              ) : (
                <span
                  aria-current={derniere ? "page" : undefined}
                  className="font-medium text-foreground"
                >
                  {e.label}
                </span>
              )}
            </li>
          );
        })}
      </ol>
    </nav>
  );
}
