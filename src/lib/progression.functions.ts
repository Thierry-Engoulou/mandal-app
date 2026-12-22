import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Database } from "@/integrations/supabase/types";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { libelleClasse } from "@/lib/classes-inscription";
import { moyenneDerniereTentative } from "@/lib/notes";

async function admin() {
  const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
  return supabaseAdmin;
}

async function exigerAdmin(context: { supabase: SupabaseClient<Database>; userId: string }) {
  const { data: moi } = await context.supabase
    .from("profiles")
    .select("role")
    .eq("id", context.userId)
    .maybeSingle();
  if (moi?.role !== "admin" && moi?.role !== "super_admin") {
    throw new Error("Accès réservé aux administrateurs de la plateforme.");
  }
}

export type LigneProgression = {
  id: string;
  nom_complet: string;
  role: string;
  statut: string | null;
  classe: string | null;
  etablissement: string | null;
  lecons_terminees: number;
  quiz_faits: number;
  tentatives: number;
  moyenne_quiz: number | null;
  derniere_activite: string | null;
};

/** Résumé de la progression de chaque élève (administration uniquement). */
export const listerProgression = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(
    async ({ context }): Promise<{ lignes: LigneProgression[]; quizDisponible: boolean }> => {
      await exigerAdmin(context);
      const db = await admin();

      const [profils, lecons, quiz, fiches, utilisateurs] = await Promise.all([
        db
          .from("profiles")
          .select("id, role, full_name, nom, prenom, niveau, etablissements(nom)")
          .in("role", ["student", "teacher"]),
        db.from("progression_concepts").select("eleve_id, updated_at").eq("termine", true),
        db.from("resultats_quiz").select("eleve_id, concept_id, note_sur_20, created_at"),
        db.from("profils_prives").select("id, statut, etablissement_nom"),
        db.auth.admin.listUsers({ page: 1, perPage: 1000 }),
      ]);
      if (profils.error) throw new Error(profils.error.message);

      const ficheDe = new Map((fiches.data ?? []).map((f) => [f.id, f]));
      const metaDe = new Map(
        (utilisateurs.data?.users ?? []).map((u) => [u.id, u.user_metadata ?? {}]),
      );
      const leconsDe = new Map<string, { n: number; derniere: string }>();
      for (const l of lecons.data ?? []) {
        const e = leconsDe.get(l.eleve_id) ?? { n: 0, derniere: "" };
        e.n += 1;
        if (l.updated_at > e.derniere) e.derniere = l.updated_at;
        leconsDe.set(l.eleve_id, e);
      }
      const quizDe = new Map<
        string,
        { concept_id: string; note_sur_20: number; created_at: string }[]
      >();
      for (const q of quiz.data ?? []) {
        const liste = quizDe.get(q.eleve_id) ?? [];
        liste.push(q);
        quizDe.set(q.eleve_id, liste);
      }

      const lignes = (profils.data ?? []).map((p): LigneProgression => {
        const f = ficheDe.get(p.id);
        const m = metaDe.get(p.id) ?? {};
        const l = leconsDe.get(p.id);
        const q = quizDe.get(p.id) ?? [];
        const derniereQuiz = q.reduce((d, t) => (t.created_at > d ? t.created_at : d), "");
        const derniere = [l?.derniere ?? "", derniereQuiz].sort().pop() || null;
        const statutMeta = typeof m["statut"] === "string" ? (m["statut"] as string) : null;
        return {
          id: p.id,
          nom_complet: [p.prenom, p.nom].filter(Boolean).join(" ") || p.full_name || "Sans nom",
          role: p.role,
          statut: f?.statut ?? statutMeta,
          classe: libelleClasse(m["classe_id"] as string | undefined) ?? (p.niveau || null),
          etablissement: f?.etablissement_nom ?? p.etablissements?.nom ?? null,
          lecons_terminees: l?.n ?? 0,
          quiz_faits: new Set(q.map((t) => t.concept_id)).size,
          tentatives: q.length,
          moyenne_quiz: moyenneDerniereTentative(q),
          derniere_activite: derniere,
        };
      });
      lignes.sort((a, b) => (b.derniere_activite ?? "").localeCompare(a.derniere_activite ?? ""));
      return { lignes, quizDisponible: !quiz.error };
    },
  );

export type DetailProgression = {
  lecons: { titre: string; chapitre: string | null; cours: string | null; date: string }[];
  quiz: {
    titre: string;
    chapitre: string | null;
    cours: string | null;
    bonnes: number;
    total: number;
    note: number;
    date: string;
  }[];
};

type ConceptJoint = {
  titre?: string;
  chapitres?: { titre?: string; programmes?: { titre?: string } | null } | null;
} | null;

/** Détail d'un élève : leçons terminées et toutes ses tentatives de quiz. */
export const detailProgression = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => z.object({ eleveId: z.string().uuid() }).parse(d))
  .handler(async ({ context, data }): Promise<DetailProgression> => {
    await exigerAdmin(context);
    const db = await admin();
    const joint = "titre, chapitres(titre, programmes(titre))";
    const [lecons, quiz] = await Promise.all([
      db
        .from("progression_concepts")
        .select(`updated_at, concepts(${joint})`)
        .eq("eleve_id", data.eleveId)
        .eq("termine", true)
        .order("updated_at", { ascending: false }),
      db
        .from("resultats_quiz")
        .select(`bonnes, total, note_sur_20, created_at, concepts(${joint})`)
        .eq("eleve_id", data.eleveId)
        .order("created_at", { ascending: false })
        .limit(500),
    ]);
    const decrire = (c: unknown) => {
      const k = c as ConceptJoint;
      return {
        titre: k?.titre ?? "Leçon supprimée",
        chapitre: k?.chapitres?.titre ?? null,
        cours: k?.chapitres?.programmes?.titre ?? null,
      };
    };
    return {
      lecons: (lecons.data ?? []).map((l) => ({ ...decrire(l.concepts), date: l.updated_at })),
      quiz: (quiz.data ?? []).map((q) => ({
        ...decrire(q.concepts),
        bonnes: q.bonnes,
        total: q.total,
        note: Number(q.note_sur_20),
        date: q.created_at,
      })),
    };
  });
