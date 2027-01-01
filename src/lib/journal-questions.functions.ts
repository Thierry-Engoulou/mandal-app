import { createServerFn } from "@tanstack/react-start";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { libelleClasse } from "@/lib/classes-inscription";

export type QuestionJournal = {
  id: string;
  source: "guide" | "mandal_ia" | "orientation";
  question: string;
  reponse: string | null;
  reponses_guide: string | null;
  dans_charte: boolean | null;
  page: string | null;
  created_at: string;
  /** Compte de l'auteur : null pour un visiteur non connecté. */
  compte: { nom: string; email: string | null; role: string; classe: string | null } | null;
};

/** Dernières questions des utilisateurs, avec leur compte. Réservé aux administrateurs. */
export const listerQuestions = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<QuestionJournal[]> => {
    const { data: moi } = await context.supabase
      .from("profiles")
      .select("role")
      .eq("id", context.userId)
      .maybeSingle();
    if (moi?.role !== "admin" && moi?.role !== "super_admin") {
      throw new Error("Accès réservé aux administrateurs de la plateforme.");
    }
    const { supabaseAdmin: db } = await import("@/integrations/supabase/client.server");

    const { data, error } = await db
      .from("journal_questions")
      .select(
        "id, source, question, reponse, reponses_guide, dans_charte, page, created_at, user_id, classe_id",
      )
      .order("created_at", { ascending: false })
      .limit(2000);
    if (error) throw new Error(error.message);

    const ids = [...new Set((data ?? []).map((q) => q.user_id).filter((v): v is string => !!v))];
    const [profils, utilisateurs] = await Promise.all([
      ids.length
        ? db.from("profiles").select("id, role, full_name, nom, prenom").in("id", ids)
        : Promise.resolve({ data: [] as never[] }),
      ids.length
        ? db.auth.admin.listUsers({ page: 1, perPage: 1000 })
        : Promise.resolve({ data: { users: [] } }),
    ]);
    const profilDe = new Map((profils.data ?? []).map((p) => [p.id, p]));
    const compteDe = new Map(
      (utilisateurs.data?.users ?? []).map((u) => [
        u.id,
        { email: u.email ?? null, classe: (u.user_metadata?.["classe_id"] as string) ?? null },
      ]),
    );

    return (data ?? []).map((q) => {
      const p = q.user_id ? profilDe.get(q.user_id) : undefined;
      const u = q.user_id ? compteDe.get(q.user_id) : undefined;
      const classe = q.classe_id ?? u?.classe ?? null;
      return {
        id: q.id,
        source: q.source as QuestionJournal["source"],
        question: q.question,
        reponse: q.reponse,
        reponses_guide: q.reponses_guide,
        dans_charte: q.dans_charte,
        page: q.page,
        created_at: q.created_at,
        compte: q.user_id
          ? {
              nom:
                [p?.prenom, p?.nom].filter(Boolean).join(" ") || p?.full_name || "Compte sans nom",
              email: u?.email ?? null,
              role: p?.role ?? "student",
              classe: classe ? libelleClasse(classe) : null,
            }
          : null,
      };
    });
  });
