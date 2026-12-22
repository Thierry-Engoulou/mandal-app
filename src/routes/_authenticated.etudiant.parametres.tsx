import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useEffect, useState, type ReactNode } from "react";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import { useProfile } from "@/lib/use-profile";
import { GROUPES_CLASSES } from "@/lib/classes-inscription";
import { SITE_INFO } from "@/lib/site-info";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Switch } from "@/components/ui/switch";
import { Textarea } from "@/components/ui/textarea";
import { FicheProfil } from "@/components/fiche-profil";
import { useServerFn } from "@tanstack/react-start";
import { monCodeParent, retirerParent } from "@/lib/parent.functions";

export const Route = createFileRoute("/_authenticated/etudiant/parametres")({
  component: StudentSettingsPage,
  head: () => ({
    meta: [
      { title: "Paramètres, M'ANDAL" },
      { name: "description", content: "Profil, compte, notifications et préférences." },
      { name: "robots", content: "noindex" },
    ],
  }),
});

/** Réglages gardés dans le compte (métadonnées de l'utilisateur). */
type Reglages = {
  classe_id?: string;
  etablissement?: string;
  ville?: string;
  telephone?: string;
  notifications?: {
    rappels: boolean;
    epreuves: boolean;
    annonces: boolean;
    email: boolean;
    whatsapp: boolean;
  };
  apprentissage?: {
    matieres: string[];
    objectif: string;
    rythme: string;
    langue: string;
  };
  confidentialite?: { profilVisible: boolean };
};

const NOTIFS_DEFAUT = {
  rappels: true,
  epreuves: true,
  annonces: true,
  email: true,
  whatsapp: false,
};
const APPRENTISSAGE_DEFAUT = { matieres: [], objectif: "", rythme: "regulier", langue: "fr" };
const MATIERES = [
  "Mathématiques",
  "Physique",
  "Chimie",
  "SVT",
  "Français",
  "Anglais",
  "Histoire-Géographie",
  "Philosophie",
  "Informatique",
];

const SECTIONS = [
  ["profil", "Profil"],
  ["informations", "Mes informations"],
  ["compte", "Compte et sécurité"],
  ["parents", "Code pour mes parents"],
  ["notifications", "Notifications"],
  ["apprentissage", "Préférences d'apprentissage"],
  ["confidentialite", "Confidentialité"],
  ["aide", "Aide"],
] as const;

function useCompte() {
  return useQuery({
    queryKey: ["mon-compte"],
    queryFn: async () => {
      const { data, error } = await supabase.auth.getUser();
      if (error || !data.user) throw new Error(error?.message ?? "Session expirée.");
      return data.user;
    },
  });
}

/** Enregistre des réglages dans le compte (fusionnés avec les existants). */
async function enregistrer(reglages: Reglages) {
  const { error } = await supabase.auth.updateUser({ data: reglages });
  if (error) throw new Error(error.message);
}

function Carte({ id, titre, children }: { id: string; titre: string; children: ReactNode }) {
  return (
    <section id={id} className="scroll-mt-24 rounded-2xl border border-border bg-card p-6">
      <h2 className="font-display text-lg font-bold text-foreground">{titre}</h2>
      <div className="mt-4 space-y-4">{children}</div>
    </section>
  );
}

function Ligne({
  libelle,
  aide,
  children,
}: {
  libelle: string;
  aide?: string;
  children: ReactNode;
}) {
  return (
    <div className="flex items-center justify-between gap-4">
      <div>
        <p className="text-sm font-medium text-foreground">{libelle}</p>
        {aide ? <p className="text-xs text-muted-foreground">{aide}</p> : null}
      </div>
      {children}
    </div>
  );
}

function StudentSettingsPage() {
  const { data: compte } = useCompte();
  const meta = (compte?.user_metadata ?? {}) as Reglages;

  return (
    <div className="space-y-6">
      <div>
        <h1 className="font-display text-2xl font-bold text-foreground">Paramètres</h1>
        <p className="text-sm text-muted-foreground">
          Ton profil, ton compte, tes notifications et tes préférences.
        </p>
      </div>

      <nav className="flex flex-wrap gap-2" aria-label="Sections des paramètres">
        {SECTIONS.map(([id, libelle]) => (
          <a
            key={id}
            href={`#${id}`}
            className="rounded-full border border-border bg-card px-3 py-1.5 text-xs font-semibold text-foreground transition hover:border-primary hover:text-primary"
          >
            {libelle}
          </a>
        ))}
      </nav>

      {compte ? (
        <>
          <SectionProfil meta={meta} />
          <FicheProfil userId={compte.id} statutParDefaut="eleve" />
          <SectionCompte email={compte.email ?? ""} meta={meta} />
          <SectionCodeParents />
          <SectionNotifications meta={meta} />
          <SectionApprentissage meta={meta} />
          <SectionConfidentialite meta={meta} />
          <SectionAide />
        </>
      ) : (
        <p className="text-sm text-muted-foreground">Chargement…</p>
      )}
    </div>
  );
}

// ----------------------------------------------------------------- Profil
function SectionProfil({ meta }: { meta: Reglages }) {
  const queryClient = useQueryClient();
  const { data: profil } = useProfile();
  const [prenom, setPrenom] = useState("");
  const [nom, setNom] = useState("");
  const [classe, setClasse] = useState(meta.classe_id ?? "");
  const [etablissement, setEtablissement] = useState(meta.etablissement ?? "");
  const [ville, setVille] = useState(meta.ville ?? "");
  const [envoi, setEnvoi] = useState(false);
  const [photoEnvoi, setPhotoEnvoi] = useState(false);

  useEffect(() => {
    if (!profil) return;
    setPrenom(profil.prenom ?? "");
    setNom(profil.nom ?? profil.full_name ?? "");
  }, [profil]);

  const { data: classesBase = [] } = useQuery({
    queryKey: ["classes-inscription"],
    queryFn: async () => {
      const { data } = await supabase.from("classes").select("id, nom, niveau").order("nom");
      return data ?? [];
    },
  });

  const sauver = async () => {
    if (!profil) return;
    setEnvoi(true);
    try {
      const complet = [prenom.trim(), nom.trim()].filter(Boolean).join(" ");
      const { error } = await supabase
        .from("profiles")
        .update({
          prenom: prenom.trim() || null,
          nom: nom.trim() || null,
          full_name: complet || null,
        })
        .eq("id", profil.id);
      if (error) throw new Error(error.message);
      await enregistrer({
        classe_id: classe,
        etablissement: etablissement.trim(),
        ville: ville.trim(),
        ...(complet ? { full_name: complet } : {}),
      } as Reglages);
      await queryClient.invalidateQueries({ queryKey: ["mon-profil"] });
      await queryClient.invalidateQueries({ queryKey: ["mon-compte"] });
      await queryClient.invalidateQueries({ queryKey: ["classe-inscription"] });
      toast.success("Profil enregistré.");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    } finally {
      setEnvoi(false);
    }
  };

  const changerPhoto = async (fichier: File | undefined) => {
    if (!fichier || !profil) return;
    if (!fichier.type.startsWith("image/")) {
      toast.error("Choisis une image (JPEG, PNG ou WebP).");
      return;
    }
    if (fichier.size > 3 * 1024 * 1024) {
      toast.error("L'image ne doit pas dépasser 3 Mo.");
      return;
    }
    setPhotoEnvoi(true);
    try {
      const ext = fichier.name.split(".").pop()?.toLowerCase() || "jpg";
      const chemin = `${profil.id}/photo-${Date.now()}.${ext}`;
      const { error } = await supabase.storage.from("avatars").upload(chemin, fichier, {
        contentType: fichier.type,
      });
      if (error) throw new Error(error.message);
      const url = supabase.storage.from("avatars").getPublicUrl(chemin).data.publicUrl;
      const { error: majErreur } = await supabase
        .from("profiles")
        .update({ avatar_url: url })
        .eq("id", profil.id);
      if (majErreur) throw new Error(majErreur.message);
      await queryClient.invalidateQueries({ queryKey: ["mon-profil"] });
      toast.success("Photo mise à jour.");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Envoi de la photo impossible.");
    } finally {
      setPhotoEnvoi(false);
    }
  };

  return (
    <Carte id="profil" titre="Profil">
      <div className="flex items-center gap-4">
        {profil?.avatar_url ? (
          <img
            src={profil.avatar_url}
            alt="Ta photo de profil"
            className="size-16 rounded-full object-cover"
          />
        ) : (
          <div className="flex size-16 items-center justify-center rounded-full bg-secondary text-lg font-bold text-muted-foreground">
            {(prenom || nom || "?").slice(0, 1).toUpperCase()}
          </div>
        )}
        <label className="cursor-pointer text-sm font-semibold text-primary hover:underline">
          {photoEnvoi ? "Envoi…" : "Changer la photo"}
          <input
            type="file"
            accept="image/jpeg,image/png,image/webp"
            className="sr-only"
            disabled={photoEnvoi}
            onChange={(e) => void changerPhoto(e.target.files?.[0])}
          />
        </label>
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-1.5">
          <Label htmlFor="prenom">Prénom</Label>
          <Input id="prenom" value={prenom} onChange={(e) => setPrenom(e.target.value)} />
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="nom">Nom</Label>
          <Input id="nom" value={nom} onChange={(e) => setNom(e.target.value)} />
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="classe">Classe ou concours</Label>
          <select
            id="classe"
            value={classe}
            onChange={(e) => setClasse(e.target.value)}
            className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
          >
            <option value="" disabled>
              Choisis ta classe ou ton concours
            </option>
            {GROUPES_CLASSES.map((g) => (
              <optgroup key={g.groupe} label={g.groupe}>
                {g.options.map((o) => (
                  <option key={o.valeur} value={o.valeur}>
                    {o.libelle}
                  </option>
                ))}
              </optgroup>
            ))}
            {classesBase.length ? (
              <optgroup label="Classes de l'établissement">
                {classesBase.map((c) => (
                  <option key={c.id} value={c.id}>
                    {c.nom}
                    {c.niveau ? ` (${c.niveau})` : ""}
                  </option>
                ))}
              </optgroup>
            ) : null}
          </select>
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="etablissement">Établissement</Label>
          <Input
            id="etablissement"
            value={etablissement}
            maxLength={120}
            placeholder="Ex. : Lycée de New-Bell"
            onChange={(e) => setEtablissement(e.target.value)}
          />
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="ville">Ville</Label>
          <Input
            id="ville"
            value={ville}
            maxLength={80}
            placeholder="Ex. : Douala"
            onChange={(e) => setVille(e.target.value)}
          />
        </div>
      </div>
      <Button className="rounded-xl" disabled={envoi} onClick={() => void sauver()}>
        {envoi ? "Enregistrement…" : "Enregistrer le profil"}
      </Button>
    </Carte>
  );
}

// ---------------------------------------------------- Compte et sécurité
function SectionCompte({ email, meta }: { email: string; meta: Reglages }) {
  const queryClient = useQueryClient();
  const [nouvelEmail, setNouvelEmail] = useState(email);
  const [telephone, setTelephone] = useState(meta.telephone ?? "");
  const [mdp, setMdp] = useState("");
  const [mdp2, setMdp2] = useState("");
  const [envoi, setEnvoi] = useState<string | null>(null);

  const action = async (cle: string, f: () => Promise<string>) => {
    setEnvoi(cle);
    try {
      toast.success(await f());
      await queryClient.invalidateQueries({ queryKey: ["mon-compte"] });
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Opération impossible.");
    } finally {
      setEnvoi(null);
    }
  };

  return (
    <Carte id="compte" titre="Compte et sécurité">
      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-1.5">
          <Label htmlFor="email">Adresse e-mail</Label>
          <Input
            id="email"
            type="email"
            value={nouvelEmail}
            onChange={(e) => setNouvelEmail(e.target.value)}
          />
          <Button
            variant="outline"
            size="sm"
            className="rounded-xl"
            disabled={envoi !== null || nouvelEmail.trim() === email}
            onClick={() =>
              void action("email", async () => {
                const { error } = await supabase.auth.updateUser({ email: nouvelEmail.trim() });
                if (error) throw new Error(error.message);
                return "Un e-mail de confirmation a été envoyé à la nouvelle adresse.";
              })
            }
          >
            Changer l'e-mail
          </Button>
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="telephone">Téléphone (WhatsApp)</Label>
          <Input
            id="telephone"
            type="tel"
            value={telephone}
            placeholder="+237 6XX XX XX XX"
            onChange={(e) => setTelephone(e.target.value)}
          />
          <Button
            variant="outline"
            size="sm"
            className="rounded-xl"
            disabled={envoi !== null}
            onClick={() =>
              void action("telephone", async () => {
                await enregistrer({ telephone: telephone.trim() });
                return "Téléphone enregistré.";
              })
            }
          >
            Enregistrer le téléphone
          </Button>
        </div>
      </div>

      <div className="border-t border-border pt-4">
        <p className="text-sm font-semibold text-foreground">Changer le mot de passe</p>
        <div className="mt-2 grid gap-3 sm:grid-cols-2">
          <Input
            type="password"
            placeholder="Nouveau mot de passe"
            autoComplete="new-password"
            value={mdp}
            onChange={(e) => setMdp(e.target.value)}
          />
          <Input
            type="password"
            placeholder="Confirmer le mot de passe"
            autoComplete="new-password"
            value={mdp2}
            onChange={(e) => setMdp2(e.target.value)}
          />
        </div>
        <Button
          className="mt-3 rounded-xl"
          disabled={envoi !== null || !mdp}
          onClick={() =>
            void action("mdp", async () => {
              if (mdp.length < 8) throw new Error("Au moins 8 caractères.");
              if (mdp !== mdp2) throw new Error("Les deux mots de passe ne correspondent pas.");
              const { error } = await supabase.auth.updateUser({ password: mdp });
              if (error) throw new Error(error.message);
              setMdp("");
              setMdp2("");
              return "Mot de passe modifié.";
            })
          }
        >
          Modifier le mot de passe
        </Button>
      </div>

      <div className="border-t border-border pt-4">
        <Ligne
          libelle="Déconnecter mes autres appareils"
          aide="Ferme ta session sur tous les autres téléphones et ordinateurs."
        >
          <Button
            variant="outline"
            className="rounded-xl"
            disabled={envoi !== null}
            onClick={() =>
              void action("autres", async () => {
                const { error } = await supabase.auth.signOut({ scope: "others" });
                if (error) throw new Error(error.message);
                return "Les autres appareils ont été déconnectés.";
              })
            }
          >
            Déconnecter
          </Button>
        </Ligne>
      </div>
    </Carte>
  );
}

// ---------------------------------------------------------- Notifications
/** Code que l'élève donne à ses parents pour qu'ils suivent sa progression. */
function SectionCodeParents() {
  const obtenir = useServerFn(monCodeParent);
  const retirer = useServerFn(retirerParent);
  const qc = useQueryClient();
  const { data, isLoading, error } = useQuery({
    queryKey: ["code-parent"],
    queryFn: () => obtenir({ data: {} }),
  });

  const renouveler = async () => {
    if (
      !window.confirm(
        "Créer un nouveau code ? L'ancien ne marchera plus. Les parents déjà reliés gardent leur accès.",
      )
    )
      return;
    try {
      qc.setQueryData(["code-parent"], await obtenir({ data: { renouveler: true } }));
      toast.success("Nouveau code créé.");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Action impossible.");
    }
  };

  const enlever = async (id: string, nom: string) => {
    if (!window.confirm(`Retirer l'accès de ${nom} à ta progression ?`)) return;
    try {
      await retirer({ data: { parentId: id } });
      await qc.invalidateQueries({ queryKey: ["code-parent"] });
      toast.success("Accès retiré.");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Action impossible.");
    }
  };

  return (
    <Carte id="parents" titre="Code pour mes parents">
      <p className="text-sm text-muted-foreground">
        Donne ce code à ton parent : après avoir créé son compte M'ANDAL (statut « Parent »), il le
        saisit dans « Suivi de mon enfant » et voit tes leçons terminées, tes notes de quiz et ta
        place dans la classe. Tes camarades ne sont jamais nommés.
      </p>
      {isLoading ? (
        <p className="text-sm text-muted-foreground">Chargement…</p>
      ) : error || !data ? (
        <p className="text-sm text-destructive">
          {error instanceof Error ? error.message : "Le code n'a pas pu être chargé."}
        </p>
      ) : (
        <>
          <div className="flex flex-wrap items-center gap-3">
            <span className="rounded-xl border-2 border-dashed border-primary/40 bg-primary/5 px-5 py-2 font-mono text-2xl font-bold tracking-[0.2em] text-primary">
              {data.code}
            </span>
            <Button variant="outline" size="sm" onClick={renouveler}>
              Nouveau code
            </Button>
          </div>
          <div>
            <p className="text-sm font-medium text-foreground">
              Parents qui suivent ta progression
            </p>
            {data.parents.length === 0 ? (
              <p className="text-xs text-muted-foreground">Personne pour le moment.</p>
            ) : (
              <ul className="mt-1 space-y-1">
                {data.parents.map((p) => (
                  <li key={p.id} className="flex items-center justify-between gap-3 text-sm">
                    <span>{p.nom}</span>
                    <Button variant="ghost" size="sm" onClick={() => enlever(p.id, p.nom)}>
                      Retirer
                    </Button>
                  </li>
                ))}
              </ul>
            )}
          </div>
        </>
      )}
    </Carte>
  );
}

function SectionNotifications({ meta }: { meta: Reglages }) {
  const [n, setN] = useState({ ...NOTIFS_DEFAUT, ...meta.notifications });
  const maj = async (cle: keyof typeof n, valeur: boolean) => {
    const suivant = { ...n, [cle]: valeur };
    setN(suivant);
    try {
      await enregistrer({ notifications: suivant });
    } catch (e) {
      setN(n);
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    }
  };
  return (
    <Carte id="notifications" titre="Notifications">
      <Ligne libelle="Rappels d'étude" aide="Un rappel pour réviser régulièrement.">
        <Switch checked={n.rappels} onCheckedChange={(v) => void maj("rappels", v)} />
      </Ligne>
      <Ligne libelle="Nouvelles épreuves" aide="Quand des épreuves de ta classe sont publiées.">
        <Switch checked={n.epreuves} onCheckedChange={(v) => void maj("epreuves", v)} />
      </Ligne>
      <Ligne libelle="Annonces" aide="Actualités et événements M'ANDAL.">
        <Switch checked={n.annonces} onCheckedChange={(v) => void maj("annonces", v)} />
      </Ligne>
      <div className="border-t border-border pt-4">
        <p className="mb-3 text-sm font-semibold text-foreground">Recevoir par</p>
        <div className="space-y-3">
          <Ligne libelle="E-mail">
            <Switch checked={n.email} onCheckedChange={(v) => void maj("email", v)} />
          </Ligne>
          <Ligne libelle="WhatsApp" aide="Renseigne ton numéro dans « Compte et sécurité ».">
            <Switch checked={n.whatsapp} onCheckedChange={(v) => void maj("whatsapp", v)} />
          </Ligne>
        </div>
      </div>
    </Carte>
  );
}

// -------------------------------------------- Préférences d'apprentissage
function SectionApprentissage({ meta }: { meta: Reglages }) {
  const [a, setA] = useState({ ...APPRENTISSAGE_DEFAUT, ...meta.apprentissage });
  const [envoi, setEnvoi] = useState(false);
  const basculer = (m: string) =>
    setA((x) => ({
      ...x,
      matieres: x.matieres.includes(m) ? x.matieres.filter((y) => y !== m) : [...x.matieres, m],
    }));
  const sauver = async () => {
    setEnvoi(true);
    try {
      await enregistrer({ apprentissage: { ...a, objectif: a.objectif.trim() } });
      toast.success("Préférences enregistrées.");
    } catch (e) {
      toast.error(e instanceof Error ? e.message : "Enregistrement impossible.");
    } finally {
      setEnvoi(false);
    }
  };
  return (
    <Carte id="apprentissage" titre="Préférences d'apprentissage">
      <div>
        <p className="text-sm font-medium text-foreground">Matières favorites</p>
        <div className="mt-2 flex flex-wrap gap-2">
          {MATIERES.map((m) => {
            const actif = a.matieres.includes(m);
            return (
              <button
                key={m}
                type="button"
                aria-pressed={actif}
                onClick={() => basculer(m)}
                className={
                  actif
                    ? "rounded-full border border-primary bg-primary px-3 py-1 text-xs font-semibold text-primary-foreground"
                    : "rounded-full border border-border px-3 py-1 text-xs font-semibold text-foreground hover:border-primary"
                }
              >
                {m}
              </button>
            );
          })}
        </div>
      </div>
      <div className="space-y-1.5">
        <Label htmlFor="objectif">Objectif</Label>
        <Textarea
          id="objectif"
          rows={2}
          maxLength={300}
          placeholder="Ex. : obtenir le Bac C avec mention et réussir le concours de l'ENSPD"
          value={a.objectif}
          onChange={(e) => setA((x) => ({ ...x, objectif: e.target.value }))}
        />
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        <div className="space-y-1.5">
          <Label htmlFor="rythme">Rythme de révision</Label>
          <select
            id="rythme"
            value={a.rythme}
            onChange={(e) => setA((x) => ({ ...x, rythme: e.target.value }))}
            className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
          >
            <option value="leger">Léger (2 à 3 séances par semaine)</option>
            <option value="regulier">Régulier (une séance par jour)</option>
            <option value="intensif">Intensif (plusieurs séances par jour)</option>
          </select>
        </div>
        <div className="space-y-1.5">
          <Label htmlFor="langue">Langue</Label>
          <select
            id="langue"
            value={a.langue}
            onChange={(e) => setA((x) => ({ ...x, langue: e.target.value }))}
            className="h-9 w-full rounded-md border border-input bg-transparent px-3 text-sm"
          >
            <option value="fr">Français</option>
            <option value="en">English</option>
          </select>
        </div>
      </div>
      <Button className="rounded-xl" disabled={envoi} onClick={() => void sauver()}>
        {envoi ? "Enregistrement…" : "Enregistrer les préférences"}
      </Button>
    </Carte>
  );
}

// -------------------------------------------------------- Confidentialité
function SectionConfidentialite({ meta: _meta }: { meta: Reglages }) {
  const queryClient = useQueryClient();
  const { data: profil } = useProfile();
  const { data: visibleBase } = useQuery({
    enabled: !!profil,
    queryKey: ["classement-visible", profil?.id],
    queryFn: async () => {
      const { data } = await supabase
        .from("profiles")
        .select("classement_visible")
        .eq("id", profil!.id)
        .maybeSingle();
      return data?.classement_visible ?? false;
    },
  });
  const [visible, setVisible] = useState(false);
  useEffect(() => setVisible(visibleBase ?? false), [visibleBase]);

  const maj = async (v: boolean) => {
    if (!profil) return;
    setVisible(v);
    const { error } = await supabase
      .from("profiles")
      .update({ classement_visible: v })
      .eq("id", profil.id);
    if (error) {
      setVisible(!v);
      toast.error(
        /classement_visible/.test(error.message)
          ? "Ce réglage sera disponible après la prochaine mise à jour de la base."
          : error.message,
      );
      return;
    }
    void queryClient.invalidateQueries({ queryKey: ["classement"] });
    void queryClient.invalidateQueries({ queryKey: ["classement-visible"] });
  };

  const telecharger = async () => {
    const { data } = await supabase.auth.getUser();
    const contenu = JSON.stringify(
      { compte: { email: data.user?.email, reglages: data.user?.user_metadata }, profil },
      null,
      2,
    );
    const lien = document.createElement("a");
    lien.href = URL.createObjectURL(new Blob([contenu], { type: "application/json" }));
    lien.download = "mes-donnees-mandal.json";
    lien.click();
    URL.revokeObjectURL(lien.href);
  };

  return (
    <Carte id="confidentialite" titre="Confidentialité">
      <Ligne
        libelle="Apparaître sous mon nom dans le classement"
        aide="Désactivé par défaut : les autres élèves voient « Élève anonyme » à ta place."
      >
        <Switch checked={visible} onCheckedChange={(v) => void maj(v)} />
      </Ligne>
      <div className="border-t border-border pt-4">
        <p className="text-sm font-semibold text-foreground">Mes données personnelles</p>
        <p className="mt-1 text-xs text-muted-foreground">
          Télécharge une copie des informations de ton compte. Pour toute autre demande
          (rectification, effacement), écris à {SITE_INFO.email}.
        </p>
        <div className="mt-3 flex flex-wrap gap-2">
          <Button variant="outline" className="rounded-xl" onClick={() => void telecharger()}>
            Télécharger mes données
          </Button>
          <Button asChild variant="ghost" className="rounded-xl">
            <Link to="/confidentialite" target="_blank">
              Politique de confidentialité
            </Link>
          </Button>
        </div>
      </div>
    </Carte>
  );
}

// ------------------------------------------------------------------- Aide
function SectionAide() {
  const sujet = encodeURIComponent("Signalement d'un problème sur M'ANDAL");
  return (
    <Carte id="aide" titre="Aide">
      <div className="grid gap-3 sm:grid-cols-3">
        <Link
          to="/etudiant/aide"
          className="rounded-xl border border-border p-4 transition hover:border-primary"
        >
          <p className="font-semibold text-foreground">FAQ</p>
          <p className="text-xs text-muted-foreground">Les réponses aux questions fréquentes.</p>
        </Link>
        <a
          href={`mailto:${SITE_INFO.email}`}
          className="rounded-xl border border-border p-4 transition hover:border-primary"
        >
          <p className="font-semibold text-foreground">Contact</p>
          <p className="text-xs text-muted-foreground">
            {SITE_INFO.email}, {SITE_INFO.telephone}
          </p>
        </a>
        <a
          href={`mailto:${SITE_INFO.email}?subject=${sujet}`}
          className="rounded-xl border border-border p-4 transition hover:border-primary"
        >
          <p className="font-semibold text-foreground">Signaler un problème</p>
          <p className="text-xs text-muted-foreground">Décris ce qui ne marche pas.</p>
        </a>
      </div>
    </Carte>
  );
}
