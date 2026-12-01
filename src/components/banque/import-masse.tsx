import { useState } from "react";
import {
  CheckCircle2,
  Copy,
  FileUp,
  LoaderCircle,
  Send,
  Trash2,
  TriangleAlert,
} from "lucide-react";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import {
  DoublonError,
  deposerEpreuve,
  devinerDepuisNom,
  empreinte,
  metaIncomplete,
  sansAccents,
  type MetaEpreuve,
} from "@/lib/banque";
import { ChampsEpreuve } from "@/components/banque/depot-form";
import { PickFileButton } from "@/components/pick-file-button";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { cn } from "@/lib/utils";

type Ligne = {
  id: string;
  fichier: File;
  meta: MetaEpreuve;
  etat: "pret" | "envoi" | "ok" | "erreur" | "doublon";
  erreur?: string | undefined;
};

/** Clé d'une épreuve : même examen, même année et même titre = doublon. */
function cle(m: Pick<MetaEpreuve, "titre" | "type_examen" | "annee">): string {
  const titre = sansAccents(m.titre)
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, " ")
    .trim();
  return `${m.type_examen}|${m.annee || ""}|${titre}`;
}

/** Épreuves déjà dans la banque (toutes, y compris en attente), par paquets de 1 000. */
async function clesExistantes(): Promise<Set<string>> {
  const cles = new Set<string>();
  for (let debut = 0; ; debut += 1000) {
    const { data, error } = await supabase
      .from("banque_epreuves")
      .select("titre, type_examen, annee")
      .range(debut, debut + 999);
    if (error) throw new Error(error.message);
    for (const e of data ?? [])
      cles.add(
        cle({ titre: e.titre, type_examen: e.type_examen, annee: e.annee ? String(e.annee) : "" }),
      );
    if ((data ?? []).length < 1000) break;
  }
  return cles;
}

/** Import de nombreuses épreuves d'un coup : une épreuve par fichier, informations
 *  devinées d'après le nom du fichier puis corrigeables ligne par ligne. */
export function ImportMasse({ userId, onTermine }: { userId: string; onTermine?: () => void }) {
  const [lignes, setLignes] = useState<Ligne[]>([]);
  const [commun, setCommun] = useState<Pick<MetaEpreuve, "source" | "session">>({
    source: "",
    session: "",
  });
  const [enCours, setEnCours] = useState(false);

  const ajouter = (files: FileList | null) => {
    if (!files?.length) return;
    setLignes((l) => [
      ...l,
      // Un même fichier (nom et taille) choisi deux fois n'est gardé qu'une fois.
      ...Array.from(files)
        .filter((f) => !l.some((x) => x.fichier.name === f.name && x.fichier.size === f.size))
        .map((fichier) => ({
          id: crypto.randomUUID(),
          fichier,
          meta: devinerDepuisNom(fichier.name),
          etat: "pret" as const,
        })),
    ]);
  };

  const maj = (id: string, patch: Partial<Ligne>) =>
    setLignes((l) => l.map((x) => (x.id === id ? { ...x, ...patch } : x)));

  const aEnvoyer = lignes.filter((l) => l.etat === "pret" || l.etat === "erreur");
  const incompletes = aEnvoyer.filter((l) => metaIncomplete(l.meta)).length;

  const toutPublier = async () => {
    setEnCours(true);
    let ok = 0;
    let doublons = 0;
    let deja: Set<string>;
    try {
      deja = await clesExistantes();
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Banque d'épreuves indisponible.");
      setEnCours(false);
      return;
    }
    const empreintes = new Set<string>();
    for (const ligne of aEnvoyer) {
      const meta = {
        ...ligne.meta,
        source: ligne.meta.source || commun.source,
        session: ligne.meta.session || commun.session,
      };
      const probleme = metaIncomplete(meta);
      if (probleme) {
        maj(ligne.id, { etat: "erreur", erreur: probleme });
        continue;
      }
      // Doublons : même épreuve déjà publiée, ou même fichier deux fois dans la sélection.
      const hash = await empreinte(ligne.fichier);
      if (deja.has(cle(meta)) || empreintes.has(hash)) {
        maj(ligne.id, { etat: "doublon", erreur: "Déjà dans la banque d'épreuves : ignorée." });
        doublons++;
        continue;
      }
      empreintes.add(hash);
      maj(ligne.id, { etat: "envoi", erreur: undefined });
      try {
        await deposerEpreuve({ userId, sujet: [ligne.fichier], meta, publier: true });
        deja.add(cle(meta));
        maj(ligne.id, { etat: "ok" });
        ok++;
      } catch (e) {
        if (e instanceof DoublonError) {
          maj(ligne.id, {
            etat: "doublon",
            erreur: "Ce fichier est déjà dans la banque : ignoré.",
          });
          doublons++;
        } else {
          maj(ligne.id, { etat: "erreur", erreur: e instanceof Error ? e.message : "Échec" });
        }
      }
    }
    setEnCours(false);
    if (ok) {
      toast.success(`${ok} épreuve${ok > 1 ? "s" : ""} publiée${ok > 1 ? "s" : ""}.`);
      onTermine?.();
    }
    if (doublons)
      toast.info(`${doublons} doublon${doublons > 1 ? "s" : ""} ignoré${doublons > 1 ? "s" : ""}.`);
  };

  return (
    <div className="space-y-4">
      <div className="space-y-3 rounded-2xl bg-card p-5 text-sm shadow-sm">
        <p className="font-semibold text-foreground">Comment ça marche</p>
        <ol className="list-decimal space-y-1 pl-5 text-muted-foreground">
          <li>Choisis tous tes fichiers d'un coup (PDF ou photos) : une épreuve par fichier.</li>
          <li>
            Les informations sont devinées d'après le nom du fichier, par exemple{" "}
            <code className="rounded bg-secondary px-1">BAC_D_2023_Maths.pdf</code> ou{" "}
            <code className="rounded bg-secondary px-1">GCE_OL_2021_Chemistry.pdf</code>.
          </li>
          <li>Vérifie et complète chaque ligne, puis clique sur « Tout publier ».</li>
          <li>
            Les doublons sont ignorés : une épreuve déjà publiée (même examen, même année, même
            titre) ou un fichier identique à un fichier déjà envoyé.
          </li>
        </ol>
        <p className="text-xs text-muted-foreground">
          Pour une épreuve en plusieurs photos, utilise plutôt l'onglet « Ajouter une épreuve ».
        </p>
        <div className="flex flex-wrap items-center gap-2">
          <PickFileButton
            icon={<FileUp className="size-4" />}
            label="Choisir les fichiers"
            accept="application/pdf,image/jpeg,image/png,image/webp"
            multiple
            onFiles={ajouter}
            disabled={enCours}
          />
          {lignes.length ? (
            <Button
              variant="ghost"
              size="sm"
              className="rounded-xl"
              disabled={enCours}
              onClick={() =>
                setLignes((l) => l.filter((x) => x.etat !== "ok" && x.etat !== "doublon"))
              }
            >
              Retirer les lignes publiées et les doublons
            </Button>
          ) : null}
        </div>
      </div>

      {lignes.length ? (
        <>
          <div className="grid gap-3 rounded-2xl bg-card p-4 shadow-sm sm:grid-cols-2">
            <div className="space-y-1">
              <p className="text-xs font-semibold text-muted-foreground">
                Source pour toutes les lignes (si vide)
              </p>
              <Input
                value={commun.source}
                onChange={(e) => setCommun({ ...commun, source: e.target.value })}
                placeholder="Ex. : Lycée Leclerc de Yaoundé"
              />
            </div>
            <div className="space-y-1">
              <p className="text-xs font-semibold text-muted-foreground">
                Session pour toutes les lignes (si vide)
              </p>
              <Input
                value={commun.session}
                onChange={(e) => setCommun({ ...commun, session: e.target.value })}
                placeholder="Ex. : Juin"
              />
            </div>
          </div>

          <div className="space-y-3">
            {lignes.map((l) => {
              const probleme = metaIncomplete(l.meta);
              return (
                <div
                  key={l.id}
                  className={cn(
                    "space-y-3 rounded-2xl bg-card p-4 shadow-sm",
                    (l.etat === "ok" || l.etat === "doublon") && "opacity-60",
                    l.etat === "erreur" && "ring-1 ring-destructive",
                  )}
                >
                  <div className="flex items-center gap-2 text-sm">
                    {l.etat === "ok" ? (
                      <CheckCircle2 className="size-4 text-success" />
                    ) : l.etat === "doublon" ? (
                      <Copy className="size-4 text-muted-foreground" />
                    ) : l.etat === "envoi" ? (
                      <LoaderCircle className="size-4 animate-spin" />
                    ) : probleme || l.etat === "erreur" ? (
                      <TriangleAlert className="size-4 text-warning" />
                    ) : null}
                    <span className="min-w-0 flex-1 truncate font-medium">{l.fichier.name}</span>
                    <span className="text-xs text-muted-foreground">
                      {(l.fichier.size / 1024 / 1024).toFixed(1)} Mo
                    </span>
                    <button
                      type="button"
                      disabled={enCours || l.etat === "envoi"}
                      onClick={() => setLignes((x) => x.filter((y) => y.id !== l.id))}
                      aria-label="Retirer"
                    >
                      <Trash2 className="size-4 text-muted-foreground" />
                    </button>
                  </div>
                  {l.etat !== "ok" && l.etat !== "doublon" ? (
                    <>
                      <Input
                        value={l.meta.titre}
                        onChange={(e) => maj(l.id, { meta: { ...l.meta, titre: e.target.value } })}
                        placeholder="Titre"
                      />
                      <ChampsEpreuve
                        compact
                        meta={l.meta}
                        onChange={(meta) => maj(l.id, { meta, etat: "pret", erreur: undefined })}
                      />
                    </>
                  ) : null}
                  {l.erreur || (probleme && l.etat !== "ok") ? (
                    <p className="text-xs text-destructive">{l.erreur ?? probleme}</p>
                  ) : null}
                </div>
              );
            })}
          </div>

          <div className="sticky bottom-4 flex flex-wrap items-center gap-3 rounded-2xl bg-card p-4 shadow-lg">
            <Button
              className="rounded-xl"
              disabled={enCours || aEnvoyer.length === 0}
              onClick={() => void toutPublier()}
            >
              {enCours ? (
                <LoaderCircle className="size-4 animate-spin" />
              ) : (
                <Send className="size-4" />
              )}
              Tout publier ({aEnvoyer.length - incompletes})
            </Button>
            {incompletes ? (
              <span className="text-xs text-muted-foreground">
                {incompletes} ligne{incompletes > 1 ? "s" : ""} incomplète
                {incompletes > 1 ? "s" : ""} (ignorée
                {incompletes > 1 ? "s" : ""})
              </span>
            ) : null}
          </div>
        </>
      ) : null}
    </div>
  );
}
