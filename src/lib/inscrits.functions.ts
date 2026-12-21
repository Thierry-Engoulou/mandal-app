import { createServerFn } from "@tanstack/react-start";
import { getRequest } from "@tanstack/react-start/server";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { decrireAppareil } from "@/lib/appareil";
import { libelleClasse } from "@/lib/classes-inscription";

/** Durée de conservation du journal des connexions (jours). */
const CONSERVATION_JOURS = 180;

async function admin() {
  const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
  return supabaseAdmin;
}

function enTete(nom: string): string | null {
  const v = getRequest()?.headers.get(nom);
  if (!v) return null;
  try {
    return decodeURIComponent(v);
  } catch {
    return v;
  }
}

/**
 * Note la ville (déduite de l'adresse IP par Vercel) et l'appareil de la personne
 * connectée. Appelé une fois par session de navigation. L'adresse IP elle-même
 * n'est jamais enregistrée.
 */
export const enregistrerConnexion = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    const db = await admin();
    const { appareil, systeme, navigateur } = decrireAppareil(enTete("user-agent"));
    const { error } = await db.from("connexions").insert({
      user_id: context.userId,
      ville: enTete("x-vercel-ip-city"),
      region: enTete("x-vercel-ip-country-region"),
      pays: enTete("x-vercel-ip-country"),
      appareil,
      systeme,
      navigateur,
    });
    if (error) throw new Error(error.message);
    const limite = new Date(Date.now() - CONSERVATION_JOURS * 86_400_000).toISOString();
    await db.from("connexions").delete().eq("user_id", context.userId).lt("created_at", limite);
    return { ok: true };
  });

export type Inscrit = {
  id: string;
  nom: string | null;
  prenom: string | null;
  nom_complet: string;
  sexe: string | null;
  date_naissance: string | null;
  email: string | null;
  telephone: string | null;
  localite: string | null;
  statut: string | null;
  role: string;
  etablissement: string | null;
  classe: string | null;
  inscrit_le: string;
  derniere_connexion: string | null;
  ville_connexion: string | null;
  pays_connexion: string | null;
  appareil: string | null;
  connexions_30j: number;
};

/** Toutes les fiches des inscrits, réservé aux administrateurs. */
export const listerInscrits = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<Inscrit[]> => {
    const { data: moi } = await context.supabase
      .from("profiles")
      .select("role")
      .eq("id", context.userId)
      .maybeSingle();
    if (moi?.role !== "admin" && moi?.role !== "super_admin") {
      throw new Error("Accès réservé aux administrateurs de la plateforme.");
    }
    const db = await admin();

    const [profils, fiches, journal, utilisateurs] = await Promise.all([
      db
        .from("profiles")
        .select("id, role, full_name, nom, prenom, niveau, created_at, etablissements(nom)")
        .order("created_at", { ascending: false }),
      db.from("profils_prives").select("*"),
      db
        .from("connexions")
        .select("user_id, ville, pays, appareil, systeme, navigateur, created_at")
        .gte("created_at", new Date(Date.now() - 30 * 86_400_000).toISOString())
        .order("created_at", { ascending: false })
        .limit(5000),
      db.auth.admin.listUsers({ page: 1, perPage: 1000 }),
    ]);
    if (profils.error) throw new Error(profils.error.message);

    const ficheDe = new Map((fiches.data ?? []).map((f) => [f.id, f]));
    const emailDe = new Map(
      (utilisateurs.data?.users ?? []).map((u) => [
        u.id,
        { email: u.email ?? null, classe: (u.user_metadata?.["classe_id"] as string) ?? null },
      ]),
    );
    // Copie de secours de la fiche, gardée dans le compte (utile si la table
    // profils_prives n'existe pas encore ou si l'enregistrement a échoué).
    const metaDe = new Map(
      (utilisateurs.data?.users ?? []).map((u) => [u.id, u.user_metadata ?? {}]),
    );
    const texte = (v: unknown) => (typeof v === "string" && v.trim() ? v.trim() : null);
    const derniere = new Map<string, NonNullable<typeof journal.data>[number]>();
    const nb = new Map<string, number>();
    for (const c of journal.data ?? []) {
      if (!derniere.has(c.user_id)) derniere.set(c.user_id, c);
      nb.set(c.user_id, (nb.get(c.user_id) ?? 0) + 1);
    }

    return (profils.data ?? []).map((p) => {
      const f = ficheDe.get(p.id);
      const m = metaDe.get(p.id) ?? {};
      const c = derniere.get(p.id);
      return {
        id: p.id,
        nom: p.nom,
        prenom: p.prenom,
        nom_complet: [p.prenom, p.nom].filter(Boolean).join(" ") || p.full_name || "Sans nom",
        sexe: f?.sexe ?? texte(m["sexe"]),
        date_naissance: f?.date_naissance ?? texte(m["date_naissance"]),
        email: emailDe.get(p.id)?.email ?? null,
        telephone: f?.telephone ?? texte(m["telephone"]),
        localite: f?.localite ?? texte(m["localite"]),
        statut: f?.statut ?? texte(m["statut"]),
        role: p.role,
        etablissement:
          f?.etablissement_nom ?? texte(m["etablissement_nom"]) ?? p.etablissements?.nom ?? null,
        classe: libelleClasse(emailDe.get(p.id)?.classe) ?? (p.niveau || null),
        inscrit_le: p.created_at,
        derniere_connexion: c?.created_at ?? null,
        ville_connexion: c?.ville ?? null,
        pays_connexion: c?.pays ?? null,
        appareil: c ? [c.appareil, c.systeme, c.navigateur].filter(Boolean).join(" · ") : null,
        connexions_30j: nb.get(p.id) ?? 0,
      };
    });
  });
