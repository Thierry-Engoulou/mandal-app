// Concours et bourses : fiches en base (table opportunites), chacune avec son
// lien officiel et sa date de vérification. Aucune date n'est inventée : un
// champ vide s'affiche « à confirmer ».
import { supabase } from "@/integrations/supabase/client";
import type { Tables } from "@/integrations/supabase/types";

export type Opportunite = Tables<"opportunites">;
export type TypeOpportunite = "concours" | "bourse";

/** Fiches publiées d'un type ; null si la table n'existe pas encore (migration
 *  non exécutée), pour que la page garde son contenu précédent. */
export async function chargerOpportunites(
  type: TypeOpportunite,
  tous = false,
): Promise<Opportunite[] | null> {
  let q = supabase
    .from("opportunites")
    .select("*")
    .eq("type", type)
    .order("date_limite", { ascending: true, nullsFirst: false })
    .order("titre");
  if (!tous) q = q.eq("publie", true);
  const { data, error } = await q;
  if (error) {
    if (error.code === "PGRST205" || /schema cache|does not exist/i.test(error.message))
      return null;
    throw new Error(error.message);
  }
  return data ?? [];
}

export async function enregistrerOpportunite(
  o: Partial<Opportunite> & { type: string; titre: string; lien_officiel: string },
) {
  const { error } = o.id
    ? await supabase.from("opportunites").update(o).eq("id", o.id)
    : await supabase.from("opportunites").insert(o);
  if (error?.code === "23505") throw new Error("Une fiche porte déjà ce titre.");
  if (error?.code === "23514")
    throw new Error("Vérifie les champs : le lien officiel doit commencer par https://");
  if (error) throw new Error(error.message);
}

export async function supprimerOpportunite(id: string) {
  const { error } = await supabase.from("opportunites").delete().eq("id", id);
  if (error) throw new Error(error.message);
}

export function formaterDate(d: string | null) {
  if (!d) return null;
  return new Date(`${d}T12:00:00`).toLocaleDateString("fr-FR", {
    day: "numeric",
    month: "long",
    year: "numeric",
  });
}

/** Une échéance passée n'est plus mise en avant. */
export function estPassee(d: string | null, aujourdHui = new Date()) {
  if (!d) return false;
  return new Date(`${d}T23:59:59`) < aujourdHui;
}
