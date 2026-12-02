// Actualités, ressources, lettre d'information et messages de contact
// (tables et buckets créés par la migration 20261202090000).
import { supabase } from "@/integrations/supabase/client";
import type { Tables } from "@/integrations/supabase/types";

export type Article = Tables<"articles">;
export type Ressource = Tables<"ressources">;
export type MessageContact = Tables<"messages_contact">;
export type Abonne = Tables<"abonnes_lettre">;

export const CATEGORIES_ARTICLES = {
  concours: "Concours",
  resultats: "Résultats",
  evenements: "Événements",
  programme: "Vie du programme",
} as const;
export type CategorieArticle = keyof typeof CATEGORIES_ARTICLES;

export const THEMES_RESSOURCES = {
  education: "Éducation",
  orientation: "Orientation",
  citoyennete: "Citoyenneté",
  culture: "Culture",
} as const;

export const TYPES_RESSOURCES = {
  guide: "Guide",
  fiche: "Fiche d'orientation",
  texte_officiel: "Texte officiel",
  autre: "Autre document",
} as const;

/** Message clair quand la migration n'a pas encore été exécutée dans Supabase. */
function verifier(error: { message: string; code?: string } | null) {
  if (!error) return;
  if (
    error.code === "PGRST205" ||
    error.code === "42P01" ||
    /does not exist|schema cache/i.test(error.message)
  )
    throw new Error(
      "Fonction pas encore activée : exécutez le script 20261202090000_actualites_ressources_contact.sql dans Supabase.",
    );
  throw new Error(error.message);
}

export function urlPublique(bucket: "actualites" | "ressources", chemin: string) {
  return supabase.storage.from(bucket).getPublicUrl(chemin).data.publicUrl;
}

export function slugifier(texte: string) {
  return texte
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 80);
}

// ------------------------------------------------------------ Articles
export async function chargerArticles({
  categorie,
  limite = 50,
  tous = false,
}: { categorie?: string | undefined; limite?: number; tous?: boolean } = {}) {
  let q = supabase
    .from("articles")
    .select("*")
    .order("publie_le", { ascending: false, nullsFirst: tous })
    .order("created_at", { ascending: false })
    .limit(limite);
  if (!tous) q = q.eq("publie", true);
  if (categorie) q = q.eq("categorie", categorie);
  const { data, error } = await q;
  verifier(error);
  return data ?? [];
}

export async function chargerArticle(slug: string) {
  const { data, error } = await supabase
    .from("articles")
    .select("*")
    .eq("slug", slug)
    .maybeSingle();
  verifier(error);
  return data;
}

export async function televerserImageArticle(fichier: File) {
  if (!fichier.type.startsWith("image/")) throw new Error("Choisis une image JPEG, PNG ou WebP.");
  const ext = fichier.name.split(".").pop()?.toLowerCase() || "jpg";
  const chemin = `${crypto.randomUUID()}.${ext}`;
  const { error } = await supabase.storage
    .from("actualites")
    .upload(chemin, fichier, { contentType: fichier.type });
  if (error) throw new Error(error.message);
  return chemin;
}

export async function enregistrerArticle(
  article: Partial<Article> & { titre: string; slug: string },
) {
  const ligne = {
    ...article,
    publie_le: article.publie ? (article.publie_le ?? new Date().toISOString()) : null,
  };
  const { error } = article.id
    ? await supabase.from("articles").update(ligne).eq("id", article.id)
    : await supabase.from("articles").insert(ligne);
  if (error?.code === "23505") throw new Error("Un article a déjà cette adresse (slug).");
  verifier(error);
}

export async function supprimerArticle(a: Article) {
  const { error } = await supabase.from("articles").delete().eq("id", a.id);
  verifier(error);
  if (a.image_chemin) await supabase.storage.from("actualites").remove([a.image_chemin]);
}

// ----------------------------------------------------------- Ressources
export async function chargerRessources(tous = false) {
  let q = supabase.from("ressources").select("*").order("created_at", { ascending: false });
  if (!tous) q = q.eq("publie", true);
  const { data, error } = await q;
  verifier(error);
  return data ?? [];
}

export async function televerserFichierRessource(fichier: File) {
  const ext = fichier.name.split(".").pop()?.toLowerCase() || "pdf";
  const chemin = `${crypto.randomUUID()}.${ext}`;
  const { error } = await supabase.storage
    .from("ressources")
    .upload(chemin, fichier, { contentType: fichier.type || "application/pdf" });
  if (error) throw new Error(error.message);
  return chemin;
}

export async function enregistrerRessource(
  r: Partial<Ressource> & { titre: string; theme: string; type_ressource: string },
) {
  const { error } = r.id
    ? await supabase.from("ressources").update(r).eq("id", r.id)
    : await supabase.from("ressources").insert(r);
  verifier(error);
}

export async function supprimerRessource(r: Ressource) {
  const { error } = await supabase.from("ressources").delete().eq("id", r.id);
  verifier(error);
  if (r.fichier_chemin) await supabase.storage.from("ressources").remove([r.fichier_chemin]);
}

// -------------------------------------------- Lettre d'information, contact
export async function sAbonner({ email, whatsapp }: { email?: string; whatsapp?: string }) {
  const ligne = {
    email: email?.trim().toLowerCase() || null,
    whatsapp: whatsapp?.trim() || null,
  };
  if (!ligne.email && !ligne.whatsapp)
    throw new Error("Indique ton e-mail ou ton numéro WhatsApp.");
  const { error } = await supabase.from("abonnes_lettre").insert(ligne);
  if (error?.code === "23505") return; // déjà abonné : rien à faire
  if (error?.code === "23514") throw new Error("Adresse e-mail ou numéro invalide.");
  verifier(error);
}

export async function envoyerMessageContact(m: {
  nom: string;
  email: string;
  telephone: string;
  sujet: string;
  message: string;
}) {
  const ligne = {
    nom: m.nom.trim(),
    email: m.email.trim() || null,
    telephone: m.telephone.trim() || null,
    sujet: m.sujet.trim(),
    message: m.message.trim(),
  };
  if (!ligne.email && !ligne.telephone)
    throw new Error("Indique un e-mail ou un téléphone pour qu'on puisse te répondre.");
  const { error } = await supabase.from("messages_contact").insert(ligne);
  if (error?.code === "23514")
    throw new Error("Vérifie les champs : un texte est trop court ou trop long.");
  verifier(error);
}

export async function chargerMessages() {
  const { data, error } = await supabase
    .from("messages_contact")
    .select("*")
    .order("created_at", { ascending: false });
  verifier(error);
  return data ?? [];
}

export async function marquerTraite(id: string, traite: boolean) {
  const { error } = await supabase.from("messages_contact").update({ traite }).eq("id", id);
  verifier(error);
}

export async function supprimerMessage(id: string) {
  const { error } = await supabase.from("messages_contact").delete().eq("id", id);
  verifier(error);
}

export async function chargerAbonnes() {
  const { data, error } = await supabase
    .from("abonnes_lettre")
    .select("*")
    .order("created_at", { ascending: false });
  verifier(error);
  return data ?? [];
}

export async function supprimerAbonne(id: string) {
  const { error } = await supabase.from("abonnes_lettre").delete().eq("id", id);
  verifier(error);
}
