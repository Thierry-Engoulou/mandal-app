import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import type { User } from "@supabase/supabase-js";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { libelleClasse } from "@/lib/classes-inscription";
import { moyenneDerniereTentative } from "@/lib/notes";
import {
  afficherCode,
  codeValide,
  genererCode,
  normaliserCode,
  statsClasse,
  type StatsClasse,
} from "@/lib/suivi-parent";

/**
 * Liaison parent/enfant. Les liens sont gardés dans les app_metadata des comptes, que
 * seul le serveur (clé secrète) peut modifier :
 *  - enfant : app_metadata.code_parent = code à donner à ses parents ;
 *  - parent : app_metadata.enfants = identifiants des enfants suivis.
 * Un parent ne peut donc pas s'ajouter un enfant sans son code.
 */

const MAX_ENFANTS = 10;

async function admin() {
  const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
  return supabaseAdmin;
}

type Db = Awaited<ReturnType<typeof admin>>;

async function tousLesComptes(db: Db): Promise<User[]> {
  const comptes: User[] = [];
  for (let page = 1; page <= 50; page++) {
    const { data, error } = await db.auth.admin.listUsers({ page, perPage: 1000 });
    if (error) throw new Error(error.message);
    comptes.push(...data.users);
    if (data.users.length < 1000) break;
  }
  return comptes;
}

function enfantsDe(u: User | null | undefined): string[] {
  const e = (u?.app_metadata ?? {})["enfants"];
  return Array.isArray(e) ? e.filter((x): x is string => typeof x === "string") : [];
}

function nomDe(
  u: User,
  p?: { nom: string | null; prenom: string | null; full_name: string | null },
) {
  const m = u.user_metadata ?? {};
  return (
    [p?.prenom, p?.nom].filter(Boolean).join(" ") ||
    p?.full_name ||
    (typeof m["full_name"] === "string" ? (m["full_name"] as string) : "") ||
    "Sans nom"
  );
}

async function compte(db: Db, id: string): Promise<User> {
  const { data, error } = await db.auth.admin.getUserById(id);
  if (error || !data.user) throw new Error("Compte introuvable.");
  return data.user;
}

async function exigerAdmin(db: Db, userId: string) {
  const { data } = await db.from("profiles").select("role").eq("id", userId).maybeSingle();
  if (data?.role !== "admin" && data?.role !== "super_admin") {
    throw new Error("Accès réservé aux administrateurs de la plateforme.");
  }
}

export type LienParent = {
  parent_id: string;
  parent_nom: string;
  parent_email: string | null;
  enfants: { id: string; nom: string; email: string | null }[];
};

/** Administration : tous les comptes parents reliés à au moins un enfant. */
export const listerLiensParents = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<{ liens: LienParent[] }> => {
    const db = await admin();
    await exigerAdmin(db, context.userId);
    const comptes = await tousLesComptes(db);
    const compteDe = new Map(comptes.map((u) => [u.id, u]));
    const { data: profils } = await db.from("profiles").select("id, nom, prenom, full_name");
    const profilDe = new Map((profils ?? []).map((p) => [p.id, p]));
    const liens = comptes
      .filter((u) => enfantsDe(u).length > 0)
      .map((u) => ({
        parent_id: u.id,
        parent_nom: nomDe(u, profilDe.get(u.id)),
        parent_email: u.email ?? null,
        enfants: enfantsDe(u)
          .map((id) => compteDe.get(id))
          .filter((e): e is User => !!e)
          .map((e) => ({ id: e.id, nom: nomDe(e, profilDe.get(e.id)), email: e.email ?? null })),
      }))
      .sort((a, b) => a.parent_nom.localeCompare(b.parent_nom, "fr"));
    return { liens };
  });

/* ------------------------------------------------------------------ */
/* Côté enfant : son code et les parents qui le suivent                */
/* ------------------------------------------------------------------ */

export type MonCodeParent = { code: string; parents: { id: string; nom: string }[] };

export const monCodeParent = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => z.object({ renouveler: z.boolean().optional() }).parse(d ?? {}))
  .handler(async ({ context, data }): Promise<MonCodeParent> => {
    const db = await admin();
    const moi = await compte(db, context.userId);
    let code = (moi.app_metadata ?? {})["code_parent"] as string | undefined;
    if (!code || data.renouveler) {
      code = genererCode();
      const { error } = await db.auth.admin.updateUserById(context.userId, {
        app_metadata: { ...moi.app_metadata, code_parent: code },
      });
      if (error) throw new Error(error.message);
    }
    const comptes = await tousLesComptes(db);
    const parents = comptes.filter((u) => enfantsDe(u).includes(context.userId));
    const { data: profils } = await db
      .from("profiles")
      .select("id, nom, prenom, full_name")
      .in(
        "id",
        parents.map((p) => p.id),
      );
    const profilDe = new Map((profils ?? []).map((p) => [p.id, p]));
    return {
      code: afficherCode(code),
      parents: parents.map((p) => ({ id: p.id, nom: nomDe(p, profilDe.get(p.id)) })),
    };
  });

/** L'enfant retire l'accès d'un parent. */
export const retirerParent = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => z.object({ parentId: z.string().uuid() }).parse(d))
  .handler(async ({ context, data }) => {
    const db = await admin();
    const parent = await compte(db, data.parentId);
    const enfants = enfantsDe(parent);
    if (!enfants.includes(context.userId)) return { ok: true };
    const { error } = await db.auth.admin.updateUserById(parent.id, {
      app_metadata: {
        ...parent.app_metadata,
        enfants: enfants.filter((e) => e !== context.userId),
      },
    });
    if (error) throw new Error(error.message);
    return { ok: true };
  });

/* ------------------------------------------------------------------ */
/* Côté parent : relier, retirer, suivre                              */
/* ------------------------------------------------------------------ */

export const lierEnfant = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => z.object({ code: z.string().max(20) }).parse(d))
  .handler(async ({ context, data }): Promise<{ nom: string }> => {
    const code = normaliserCode(data.code);
    if (!codeValide(code)) {
      throw new Error("Code incorrect : il a 8 caractères, par exemple ABCD-EFGH.");
    }
    const db = await admin();
    const comptes = await tousLesComptes(db);
    const enfant = comptes.find((u) => (u.app_metadata ?? {})["code_parent"] === code);
    if (!enfant) {
      throw new Error("Aucun élève ne correspond à ce code. Vérifie-le auprès de ton enfant.");
    }
    if (enfant.id === context.userId) {
      throw new Error("Ce code est le tien : il faut celui de ton enfant.");
    }
    const moi = comptes.find((u) => u.id === context.userId) ?? (await compte(db, context.userId));
    const enfants = enfantsDe(moi);
    if (!enfants.includes(enfant.id)) {
      if (enfants.length >= MAX_ENFANTS) throw new Error("Nombre maximal d'enfants atteint.");
      const { error } = await db.auth.admin.updateUserById(context.userId, {
        app_metadata: { ...moi.app_metadata, enfants: [...enfants, enfant.id] },
      });
      if (error) throw new Error(error.message);
    }
    const { data: p } = await db
      .from("profiles")
      .select("nom, prenom, full_name")
      .eq("id", enfant.id)
      .maybeSingle();
    return { nom: nomDe(enfant, p ?? undefined) };
  });

export const delierEnfant = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => z.object({ eleveId: z.string().uuid() }).parse(d))
  .handler(async ({ context, data }) => {
    const db = await admin();
    const moi = await compte(db, context.userId);
    const { error } = await db.auth.admin.updateUserById(context.userId, {
      app_metadata: {
        ...moi.app_metadata,
        enfants: enfantsDe(moi).filter((e) => e !== data.eleveId),
      },
    });
    if (error) throw new Error(error.message);
    return { ok: true };
  });

export type ActiviteEnfant = {
  type: "lecon" | "quiz";
  titre: string;
  cours: string | null;
  note: number | null;
  date: string;
};

export type SuiviEnfant = {
  id: string;
  nom: string;
  classe: string | null;
  etablissement: string | null;
  lecons_terminees: number;
  quiz_faits: number;
  moyenne: number | null;
  derniere_activite: string | null;
  activites: ActiviteEnfant[];
  classe_stats: StatsClasse | null;
};

type ConceptJoint = {
  titre?: string;
  chapitres?: { programmes?: { titre?: string } | null } | null;
} | null;

/** Progression des enfants suivis, avec les statistiques anonymes de leur classe. */
export const suiviEnfants = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) =>
    z.object({ parentId: z.string().uuid().optional() }).parse(d ?? {}),
  )
  .handler(async ({ context, data }): Promise<{ enfants: SuiviEnfant[] }> => {
    const db = await admin();
    // Un administrateur peut voir l'espace d'un parent, en lecture.
    let cible = context.userId;
    if (data.parentId && data.parentId !== context.userId) {
      await exigerAdmin(db, context.userId);
      cible = data.parentId;
    }
    const moi = await compte(db, cible);
    const ids = enfantsDe(moi);
    if (ids.length === 0) return { enfants: [] };

    const comptes = await tousLesComptes(db);
    const compteDe = new Map(comptes.map((u) => [u.id, u]));
    const classeDe = (id: string) => {
      const c = compteDe.get(id)?.user_metadata?.["classe_id"];
      return typeof c === "string" && c ? c : null;
    };

    // Camarades : élèves (pas les parents) ayant la même classe qu'un des enfants.
    const classes = new Set(ids.map(classeDe).filter((c): c is string => !!c));
    const [profilsEleves, fiches] = await Promise.all([
      db
        .from("profiles")
        .select("id, nom, prenom, full_name, etablissements(nom)")
        .eq("role", "student"),
      db.from("profils_prives").select("id, statut, etablissement_nom"),
    ]);
    const ficheDe = new Map((fiches.data ?? []).map((f) => [f.id, f]));
    const statutDe = (id: string) =>
      ficheDe.get(id)?.statut ??
      (compteDe.get(id)?.user_metadata?.["statut"] as string | undefined) ??
      null;
    const profilDe = new Map((profilsEleves.data ?? []).map((p) => [p.id, p]));
    const camarades = (profilsEleves.data ?? [])
      .map((p) => p.id)
      .filter((id) => {
        const c = classeDe(id);
        return c !== null && classes.has(c) && statutDe(id) !== "parent";
      });
    const concernes = [...new Set([...camarades, ...ids])];

    const [lecons, quiz] = await Promise.all([
      db
        .from("progression_concepts")
        .select("eleve_id, updated_at")
        .eq("termine", true)
        .in("eleve_id", concernes),
      db
        .from("resultats_quiz")
        .select("eleve_id, concept_id, note_sur_20, created_at")
        .in("eleve_id", concernes),
    ]);
    const leconsDe = new Map<string, string[]>();
    for (const l of lecons.data ?? []) {
      leconsDe.set(l.eleve_id, [...(leconsDe.get(l.eleve_id) ?? []), l.updated_at]);
    }
    const quizDe = new Map<
      string,
      { concept_id: string; note_sur_20: number; created_at: string }[]
    >();
    for (const q of quiz.data ?? []) {
      quizDe.set(q.eleve_id, [...(quizDe.get(q.eleve_id) ?? []), q]);
    }
    const resume = (id: string) => ({
      id,
      moyenne: moyenneDerniereTentative(quizDe.get(id) ?? []),
      lecons: leconsDe.get(id)?.length ?? 0,
    });

    const joint = "titre, chapitres(programmes(titre))";
    const enfants = await Promise.all(
      ids
        .filter((id) => compteDe.has(id))
        .map(async (id): Promise<SuiviEnfant> => {
          const u = compteDe.get(id)!;
          const p = profilDe.get(id);
          const classe = classeDe(id);
          const [l, q] = await Promise.all([
            db
              .from("progression_concepts")
              .select(`updated_at, concepts(${joint})`)
              .eq("eleve_id", id)
              .eq("termine", true)
              .order("updated_at", { ascending: false })
              .limit(15),
            db
              .from("resultats_quiz")
              .select(`note_sur_20, created_at, concepts(${joint})`)
              .eq("eleve_id", id)
              .order("created_at", { ascending: false })
              .limit(15),
          ]);
          const decrire = (c: unknown) => {
            const k = c as ConceptJoint;
            return { titre: k?.titre ?? "Leçon", cours: k?.chapitres?.programmes?.titre ?? null };
          };
          const activites: ActiviteEnfant[] = [
            ...(l.data ?? []).map((x) => ({
              type: "lecon" as const,
              ...decrire(x.concepts),
              note: null,
              date: x.updated_at,
            })),
            ...(q.data ?? []).map((x) => ({
              type: "quiz" as const,
              ...decrire(x.concepts),
              note: Number(x.note_sur_20),
              date: x.created_at,
            })),
          ]
            .sort((a, b) => b.date.localeCompare(a.date))
            .slice(0, 15);
          const r = resume(id);
          const dates = [
            ...(leconsDe.get(id) ?? []),
            ...(quizDe.get(id) ?? []).map((t) => t.created_at),
          ];
          return {
            id,
            nom: nomDe(u, p),
            classe: libelleClasse(classe),
            etablissement: ficheDe.get(id)?.etablissement_nom ?? p?.etablissements?.nom ?? null,
            lecons_terminees: r.lecons,
            quiz_faits: new Set((quizDe.get(id) ?? []).map((t) => t.concept_id)).size,
            moyenne: r.moyenne,
            derniere_activite: dates.sort().pop() ?? null,
            activites,
            classe_stats: classe
              ? statsClasse(camarades.filter((c) => classeDe(c) === classe).map(resume), id)
              : null,
          };
        }),
    );
    return { enfants };
  });
