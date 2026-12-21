import { useEffect, useState } from "react";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import { ageDepuis } from "@/lib/appareil";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";

type Statut = "eleve" | "etudiant" | "enseignant" | "parent";

const STATUTS: { valeur: Statut; libelle: string }[] = [
  { valeur: "eleve", libelle: "Élève" },
  { valeur: "etudiant", libelle: "Étudiant" },
  { valeur: "enseignant", libelle: "Enseignant" },
  { valeur: "parent", libelle: "Parent" },
];

function useFiche(userId: string | undefined) {
  return useQuery({
    queryKey: ["fiche-profil", userId],
    enabled: !!userId,
    queryFn: async () => {
      const { data, error } = await supabase
        .from("profils_prives")
        .select("*")
        .eq("id", userId!)
        .maybeSingle();
      if (!error && data) return data;
      // Table absente ou fiche pas encore créée : copie de secours du compte.
      const { data: u } = await supabase.auth.getUser();
      const m = (u.user?.user_metadata ?? {}) as Record<string, unknown>;
      const t = (k: string) => (typeof m[k] === "string" && m[k] ? (m[k] as string) : null);
      if (!t("statut") && !t("sexe") && !t("localite")) return null;
      return {
        id: userId!,
        sexe: t("sexe"),
        date_naissance: t("date_naissance"),
        telephone: t("telephone"),
        localite: t("localite"),
        statut: t("statut"),
        etablissement_nom: t("etablissement_nom"),
        updated_at: "",
      };
    },
  });
}

/**
 * Fiche d'informations personnelles (sexe, date de naissance, téléphone, localité,
 * statut, établissement). Visible uniquement par la personne et l'administration.
 */
export function FicheProfil({
  userId,
  statutParDefaut,
}: {
  userId: string | undefined;
  statutParDefaut?: Statut;
}) {
  const qc = useQueryClient();
  const { data: fiche, isLoading } = useFiche(userId);
  const [sexe, setSexe] = useState<"F" | "M" | "">("");
  const [dateNaissance, setDateNaissance] = useState("");
  const [telephone, setTelephone] = useState("");
  const [localite, setLocalite] = useState("");
  const [statut, setStatut] = useState<Statut | "">(statutParDefaut ?? "");
  const [etablissement, setEtablissement] = useState("");
  const [envoi, setEnvoi] = useState(false);

  useEffect(() => {
    if (!fiche) return;
    setSexe((fiche.sexe as "F" | "M" | null) ?? "");
    setDateNaissance(fiche.date_naissance ?? "");
    setTelephone(fiche.telephone ?? "");
    setLocalite(fiche.localite ?? "");
    setStatut((fiche.statut as Statut | null) ?? statutParDefaut ?? "");
    setEtablissement(fiche.etablissement_nom ?? "");
  }, [fiche, statutParDefaut]);

  const scolarise = statut === "eleve" || statut === "etudiant";
  const incomplet =
    !isLoading && (!fiche || !fiche.sexe || !fiche.date_naissance || !fiche.localite);

  const enregistrer = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!userId) return;
    if (dateNaissance) {
      const age = ageDepuis(dateNaissance);
      if (age === null || age < 5) {
        toast.error("Vérifie ta date de naissance.");
        return;
      }
    }
    if (telephone && !/^\+?[\d ]{8,20}$/.test(telephone.trim())) {
      toast.error("Numéro de téléphone invalide.");
      return;
    }
    setEnvoi(true);
    const valeurs = {
      sexe: sexe || null,
      date_naissance: dateNaissance || null,
      telephone: telephone.trim() || null,
      localite: localite.trim() || null,
      statut: statut || null,
      etablissement_nom: scolarise ? etablissement.trim() || null : null,
    };
    // Copie de secours dans le compte, puis fiche privée.
    const copie = await supabase.auth.updateUser({ data: valeurs });
    const { error } = await supabase
      .from("profils_prives")
      .upsert({ id: userId, ...valeurs }, { onConflict: "id" });
    setEnvoi(false);
    const tableAbsente = error?.code === "PGRST205" || error?.code === "42P01";
    if (copie.error || (error && !tableAbsente)) {
      toast.error((error ?? copie.error)?.message ?? "Enregistrement impossible.");
      return;
    }
    toast.success("Informations enregistrées.");
    void qc.invalidateQueries({ queryKey: ["fiche-profil", userId] });
  };

  return (
    <section
      id="informations"
      className="scroll-mt-24 rounded-2xl border border-border bg-card p-6"
    >
      <h2 className="font-display text-lg font-bold text-foreground">Mes informations</h2>
      <p className="mt-1 text-sm text-muted-foreground">
        Visibles uniquement par toi et par l'équipe M'ANDAL. Elles nous aident à mieux connaître les
        personnes que nous accompagnons.
      </p>
      {incomplet && (
        <p className="mt-3 rounded-xl bg-warning/10 px-3 py-2 text-sm font-medium text-foreground">
          Complète tes informations ci-dessous, puis clique sur « Enregistrer ».
        </p>
      )}

      <form onSubmit={enregistrer} className="mt-5 grid gap-4 sm:grid-cols-2">
        <div className="space-y-2">
          <Label>Sexe</Label>
          <div className="flex gap-2">
            {(
              [
                ["F", "Féminin"],
                ["M", "Masculin"],
              ] as const
            ).map(([v, l]) => (
              <button
                key={v}
                type="button"
                onClick={() => setSexe(v)}
                aria-pressed={sexe === v}
                className={`flex-1 rounded-xl border px-3 py-2 text-sm font-semibold transition ${
                  sexe === v
                    ? "border-primary bg-primary/10 text-primary"
                    : "border-input text-foreground hover:bg-secondary"
                }`}
              >
                {l}
              </button>
            ))}
          </div>
        </div>
        <div className="space-y-2">
          <Label htmlFor="fiche-naissance">Date de naissance</Label>
          <Input
            id="fiche-naissance"
            type="date"
            value={dateNaissance}
            max={new Date().toISOString().slice(0, 10)}
            onChange={(e) => setDateNaissance(e.target.value)}
            className="rounded-xl"
          />
        </div>
        <div className="space-y-2">
          <Label htmlFor="fiche-tel">Téléphone</Label>
          <Input
            id="fiche-tel"
            type="tel"
            inputMode="tel"
            value={telephone}
            onChange={(e) => setTelephone(e.target.value)}
            placeholder="Ex. : 6 99 00 00 00"
            className="rounded-xl"
          />
        </div>
        <div className="space-y-2">
          <Label htmlFor="fiche-localite">Ville ou localité</Label>
          <Input
            id="fiche-localite"
            value={localite}
            onChange={(e) => setLocalite(e.target.value)}
            placeholder="Ex. : Méri, Ngambè, Douala"
            className="rounded-xl"
          />
        </div>
        <div className="space-y-2 sm:col-span-2">
          <Label>Je suis</Label>
          <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
            {STATUTS.map((s) => (
              <button
                key={s.valeur}
                type="button"
                onClick={() => setStatut(s.valeur)}
                aria-pressed={statut === s.valeur}
                className={`rounded-xl border px-3 py-2 text-sm font-semibold transition ${
                  statut === s.valeur
                    ? "border-primary bg-primary/10 text-primary"
                    : "border-input text-foreground hover:bg-secondary"
                }`}
              >
                {s.libelle}
              </button>
            ))}
          </div>
        </div>
        {scolarise && (
          <div className="space-y-2 sm:col-span-2">
            <Label htmlFor="fiche-etab">Établissement fréquenté</Label>
            <Input
              id="fiche-etab"
              value={etablissement}
              onChange={(e) => setEtablissement(e.target.value)}
              placeholder="Ex. : Lycée bilingue de Ngambè"
              className="rounded-xl"
            />
          </div>
        )}
        <div className="sm:col-span-2">
          <Button type="submit" disabled={envoi || !userId} className="rounded-xl">
            {envoi ? "Enregistrement…" : "Enregistrer"}
          </Button>
        </div>
      </form>
    </section>
  );
}
