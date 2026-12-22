import { useEffect, useState } from "react";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import { ageDepuis } from "@/lib/appareil";
import { joindreTelephone, numeroValide, separerTelephone } from "@/lib/indicatifs";
import { useProfile } from "@/lib/use-profile";
import { ChampTelephone } from "@/components/champ-telephone";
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

export type Fiche = {
  id: string;
  sexe: string | null;
  date_naissance: string | null;
  telephone: string | null;
  localite: string | null;
  statut: string | null;
  etablissement_nom: string | null;
  updated_at: string;
};

/** Fiche privée de la personne (ou, à défaut, sa copie gardée dans le compte). */
export function useFiche(userId: string | undefined) {
  return useQuery({
    queryKey: ["fiche-profil", userId],
    enabled: !!userId,
    queryFn: async (): Promise<Fiche | null> => {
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

/** Toutes les informations demandées à l'inscription sont-elles présentes ? */
export function ficheComplete(f: Fiche | null | undefined): boolean {
  if (!f || !f.sexe || !f.date_naissance || !f.telephone || !f.localite || !f.statut) return false;
  if ((f.statut === "eleve" || f.statut === "etudiant") && !f.etablissement_nom) return false;
  return true;
}

/**
 * Fiche d'informations personnelles (sexe, date de naissance, téléphone, localité,
 * statut, établissement). Visible uniquement par la personne et l'administration.
 * En mode `obligatoire`, tout est requis, avec le nom et le prénom : c'est la
 * dernière étape de l'inscription (après Google notamment).
 */
export function FicheProfil({
  userId,
  statutParDefaut,
  obligatoire = false,
}: {
  userId: string | undefined;
  statutParDefaut?: Statut;
  obligatoire?: boolean;
}) {
  const qc = useQueryClient();
  const { data: profil } = useProfile();
  const { data: fiche, isLoading } = useFiche(userId);
  const [nom, setNom] = useState("");
  const [prenom, setPrenom] = useState("");
  const [sexe, setSexe] = useState<"F" | "M" | "">("");
  const [dateNaissance, setDateNaissance] = useState("");
  const [indicatif, setIndicatif] = useState("+237");
  const [telephone, setTelephone] = useState("");
  const [localite, setLocalite] = useState("");
  const [statut, setStatut] = useState<Statut | "">(statutParDefaut ?? "");
  const [etablissement, setEtablissement] = useState("");
  const [envoi, setEnvoi] = useState(false);

  useEffect(() => {
    if (!profil) return;
    setNom(profil.nom ?? "");
    setPrenom(profil.prenom ?? "");
  }, [profil]);

  useEffect(() => {
    if (!fiche) return;
    setSexe((fiche.sexe as "F" | "M" | null) ?? "");
    setDateNaissance(fiche.date_naissance ?? "");
    const tel = separerTelephone(fiche.telephone);
    setIndicatif(tel.indicatif);
    setTelephone(tel.numero);
    setLocalite(fiche.localite ?? "");
    setStatut((fiche.statut as Statut | null) ?? statutParDefaut ?? "");
    setEtablissement(fiche.etablissement_nom ?? "");
  }, [fiche, statutParDefaut]);

  const scolarise = statut === "eleve" || statut === "etudiant";
  const incomplet = !isLoading && !ficheComplete(fiche);

  const erreur = (): string | null => {
    if (obligatoire && (!nom.trim() || !prenom.trim())) return "Indique ton nom et ton prénom.";
    if (obligatoire && !sexe) return "Indique ton sexe.";
    if (obligatoire && !dateNaissance) return "Indique ta date de naissance.";
    if (dateNaissance) {
      const age = ageDepuis(dateNaissance);
      if (age === null || age < 5) return "Vérifie ta date de naissance.";
    }
    if ((obligatoire || telephone) && !numeroValide(indicatif, telephone)) {
      return indicatif === "+237"
        ? "Indique un numéro camerounais valide : 9 chiffres, ex. 6XXXXXXXX."
        : "Indique un numéro de téléphone valide.";
    }
    if (obligatoire && !localite.trim()) return "Indique ta ville ou ta localité.";
    if (obligatoire && !statut) return "Choisis : élève, étudiant, enseignant ou parent.";
    if (obligatoire && scolarise && !etablissement.trim()) return "Indique ton établissement.";
    return null;
  };

  const enregistrer = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!userId) return;
    const message = erreur();
    if (message) {
      toast.error(message);
      return;
    }
    setEnvoi(true);
    const valeurs = {
      sexe: sexe || null,
      date_naissance: dateNaissance || null,
      telephone: telephone.trim() ? joindreTelephone(indicatif, telephone) : null,
      localite: localite.trim() || null,
      statut: statut || null,
      etablissement_nom: scolarise ? etablissement.trim() || null : null,
    };
    // Copie de secours dans le compte, puis fiche privée.
    const copie = await supabase.auth.updateUser({ data: valeurs });
    const { error } = await supabase
      .from("profils_prives")
      .upsert({ id: userId, ...valeurs }, { onConflict: "id" });
    if (obligatoire && nom.trim() && prenom.trim()) {
      await supabase
        .from("profiles")
        .update({
          nom: nom.trim(),
          prenom: prenom.trim(),
          full_name: `${prenom.trim()} ${nom.trim()}`,
        })
        .eq("id", userId);
      void qc.invalidateQueries({ queryKey: ["mon-profil"] });
    }
    setEnvoi(false);
    const tableAbsente = error?.code === "PGRST205" || error?.code === "42P01";
    if (copie.error || (error && !tableAbsente)) {
      toast.error((error ?? copie.error)?.message ?? "Enregistrement impossible.");
      return;
    }
    toast.success(
      obligatoire ? "Merci, ton inscription est complète." : "Informations enregistrées.",
    );
    void qc.invalidateQueries({ queryKey: ["fiche-profil", userId] });
  };

  const etoile = obligatoire ? <span className="text-destructive"> *</span> : null;

  return (
    <section
      id="informations"
      className="scroll-mt-24 rounded-2xl border border-border bg-card p-6"
    >
      <h2 className="font-display text-lg font-bold text-foreground">
        {obligatoire ? "Dernière étape : complète ton inscription" : "Mes informations"}
      </h2>
      <p className="mt-1 text-sm text-muted-foreground">
        {obligatoire
          ? "Ces informations sont nécessaires pour accéder aux cours et aux épreuves. "
          : ""}
        Visibles uniquement par toi et par l'équipe M'ANDAL.
      </p>
      {incomplet && !obligatoire && (
        <p className="mt-3 rounded-xl bg-warning/10 px-3 py-2 text-sm font-medium text-foreground">
          Complète tes informations ci-dessous, puis clique sur « Enregistrer ».
        </p>
      )}

      <form onSubmit={enregistrer} className="mt-5 grid gap-4 sm:grid-cols-2">
        {obligatoire && (
          <>
            <div className="space-y-2">
              <Label htmlFor="fiche-nom">Nom{etoile}</Label>
              <Input
                id="fiche-nom"
                value={nom}
                onChange={(e) => setNom(e.target.value)}
                autoComplete="family-name"
                className="rounded-xl"
              />
            </div>
            <div className="space-y-2">
              <Label htmlFor="fiche-prenom">Prénom{etoile}</Label>
              <Input
                id="fiche-prenom"
                value={prenom}
                onChange={(e) => setPrenom(e.target.value)}
                autoComplete="given-name"
                className="rounded-xl"
              />
            </div>
          </>
        )}
        <div className="space-y-2">
          <Label>Sexe{etoile}</Label>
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
          <Label htmlFor="fiche-naissance">Date de naissance{etoile}</Label>
          <Input
            id="fiche-naissance"
            type="date"
            value={dateNaissance}
            max={new Date().toISOString().slice(0, 10)}
            onChange={(e) => setDateNaissance(e.target.value)}
            className="rounded-xl"
          />
        </div>
        <div className="space-y-2 sm:col-span-2">
          <Label htmlFor="fiche-tel">Téléphone{etoile}</Label>
          <ChampTelephone
            id="fiche-tel"
            indicatif={indicatif}
            numero={telephone}
            onIndicatif={setIndicatif}
            onNumero={setTelephone}
          />
        </div>
        <div className="space-y-2 sm:col-span-2">
          <Label htmlFor="fiche-localite">Ville ou localité{etoile}</Label>
          <Input
            id="fiche-localite"
            value={localite}
            onChange={(e) => setLocalite(e.target.value)}
            placeholder="Ex. : Méri, Ngambè, Douala"
            className="rounded-xl"
          />
        </div>
        <div className="space-y-2 sm:col-span-2">
          <Label>Je suis{etoile}</Label>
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
            <Label htmlFor="fiche-etab">Établissement fréquenté{etoile}</Label>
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
            {envoi ? "Enregistrement…" : obligatoire ? "Valider et continuer" : "Enregistrer"}
          </Button>
        </div>
      </form>
    </section>
  );
}
