import { useQuery } from "@tanstack/react-query";
import type { ReactNode } from "react";
import { ExternalLink } from "lucide-react";
import {
  chargerOpportunites,
  estPassee,
  formaterDate,
  type Opportunite,
  type TypeOpportunite,
} from "@/lib/opportunites";

function Champ({ libelle, valeur }: { libelle: string; valeur: string | null }) {
  if (!valeur) return null;
  return (
    <div>
      <dt className="text-xs font-semibold uppercase tracking-wide text-muted-foreground">
        {libelle}
      </dt>
      <dd className="mt-0.5 whitespace-pre-line text-foreground/90">{valeur}</dd>
    </div>
  );
}

function Fiche({ o }: { o: Opportunite }) {
  const limite = formaterDate(o.date_limite);
  const epreuves = formaterDate(o.date_epreuves);
  const verifie = formaterDate(o.verifie_le);
  const passee = estPassee(o.date_limite);
  return (
    <li className="rounded-xl border border-border bg-white p-4">
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div>
          <p className="font-semibold text-foreground">{o.titre}</p>
          <p className="text-xs text-muted-foreground">
            {[o.organisme, o.pays, o.niveau].filter(Boolean).join(" · ")}
          </p>
        </div>
        {o.type === "bourse" || limite ? (
          <span
            className={
              passee
                ? "rounded-full bg-secondary px-2.5 py-0.5 text-xs font-semibold text-muted-foreground"
                : "rounded-full bg-primary/10 px-2.5 py-0.5 text-xs font-semibold text-primary"
            }
          >
            {limite
              ? `${passee ? "Clôturé le" : "Date limite :"} ${limite}`
              : "Date limite à confirmer"}
          </span>
        ) : null}
      </div>
      <dl className="mt-3 grid gap-3 text-sm sm:grid-cols-2">
        <Champ libelle="Description" valeur={o.description} />
        <Champ libelle="Domaine" valeur={o.domaine} />
        <Champ libelle="Conditions" valeur={o.criteres} />
        <Champ libelle="Pièces à fournir" valeur={o.pieces} />
        {o.type === "concours" ? (
          <Champ libelle="Date des épreuves" valeur={epreuves ?? "À confirmer"} />
        ) : null}
      </dl>
      <div className="mt-3 flex flex-wrap items-center justify-between gap-2 text-xs">
        <a
          href={o.lien_officiel}
          target="_blank"
          rel="noopener noreferrer"
          className="inline-flex items-center gap-1.5 text-sm font-semibold text-primary hover:underline"
        >
          <ExternalLink className="size-3.5" /> Source officielle
        </a>
        <span className="text-muted-foreground">
          {verifie ? `Informations vérifiées le ${verifie}` : "Date de vérification à confirmer"}
        </span>
      </div>
    </li>
  );
}

/** Concours ou bourses publiés ; `repli` s'affiche si la table n'existe pas encore. */
export function ListeOpportunites({
  type,
  repli,
  vide,
}: {
  type: TypeOpportunite;
  repli?: ReactNode;
  vide: string;
}) {
  const { data, isLoading, error } = useQuery({
    queryKey: ["opportunites", type],
    queryFn: () => chargerOpportunites(type),
    retry: false,
  });
  if (isLoading) return <p className="text-muted-foreground">Chargement…</p>;
  // Table absente (migration non exécutée) ou erreur réseau : contenu de repli.
  if (error || data === null || data === undefined)
    return (
      <>
        {repli ?? (
          <p className="text-muted-foreground">
            Ces informations ne peuvent pas être chargées pour le moment. Réessaie plus tard.
          </p>
        )}
      </>
    );
  return (
    <div className="space-y-3">
      {data.length === 0 ? (
        <p className="text-muted-foreground">{vide}</p>
      ) : (
        <ul className="space-y-3">
          {data.map((o) => (
            <Fiche key={o.id} o={o} />
          ))}
        </ul>
      )}
      <p className="text-xs text-muted-foreground">
        Les conditions, montants et dates changent chaque année : vérifie toujours sur la source
        officielle avant de constituer ton dossier.
      </p>
    </div>
  );
}
