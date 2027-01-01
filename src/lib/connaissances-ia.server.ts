// Données de M'ANDAL transmises à Mandal IA à chaque question : bourses et concours
// publiés par l'administration, universités et grandes écoles du Cameroun, et
// structure des cours de la classe de l'élève. L'IA n'est pas « réentraînée » :
// elle lit ces données à jour au moment de répondre, ce qui suffit à ce qu'une
// bourse ou un cours ajouté dans l'administration soit connu immédiatement.
import type { SupabaseClient } from "@supabase/supabase-js";
import type { Database } from "@/integrations/supabase/types";
import { CONCOURS_NATIONAUX, UNIVERSITES } from "./mandal-sup";
import { programmePourClasse } from "./correspondance-classe";
import { libelleClasse } from "./classes-inscription";

type Supabase = SupabaseClient<Database>;

export function normaliserQuestion(texte: string): string {
  return texte
    .toLowerCase()
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "");
}

const SUR_BOURSES_CONCOURS =
  /\b(bourses?|scholarships?|concours|etudier (a l'|en |au )|etudes? (a l'etranger|superieures?)|inscriptions?|date limite|deadline|candidature|admission|entrer (a|en|dans)|apres (le )?(bac|bepc|probatoire)|orientation)\b/;

const SUR_ETABLISSEMENTS =
  /\b(universites?|university|ecoles?|facultes?|instituts?|iut|ens|enset|enspd?|polytechnique|essec|iric|esstic|fmsb|grandes? ecoles?|etudes? superieures?|apres (le )?bac|orientation|filieres?|nouvelles? (universites?|ecoles?))\b/;

const SUR_COURS =
  /\b(programmes?|chapitres?|lecons?|cours|matieres?|plan|structure|sommaire|que (vais|dois)[- ]je (apprendre|etudier)|au programme)\b/;

function dateFr(iso: string | null): string | null {
  if (!iso) return null;
  const [a, m, j] = iso.split("-");
  return a && m && j ? `${j}/${m}/${a}` : iso;
}

/** Bourses et concours publiés (table opportunites), avec dates et source officielle. */
export async function opportunitesPourIA(supabase: Supabase, question: string): Promise<string> {
  if (!SUR_BOURSES_CONCOURS.test(normaliserQuestion(question))) return "";
  const { data, error } = await supabase
    .from("opportunites")
    .select(
      "type, titre, organisme, pays, niveau, domaine, description, criteres, date_limite, date_epreuves, lien_officiel, verifie_le",
    )
    .eq("publie", true)
    .order("date_limite", { ascending: true, nullsFirst: false })
    .limit(60);
  if (error) {
    console.error("[Mandal IA] bourses et concours illisibles :", error.message);
    return "";
  }
  if (!data?.length) return "";
  const aujourdhui = new Date().toISOString().slice(0, 10);
  return data
    .map((o) => {
      const passe = o.date_limite && o.date_limite < aujourdhui;
      return [
        `- [${o.type === "bourse" ? "Bourse" : "Concours"}] ${o.titre}`,
        [o.organisme, o.pays, o.niveau, o.domaine].filter(Boolean).join(", "),
        o.date_limite
          ? `date limite : ${dateFr(o.date_limite)}${passe ? " (PASSÉE)" : ""}`
          : "date limite : non communiquée",
        o.date_epreuves ? `épreuves : ${dateFr(o.date_epreuves)}` : "",
        o.description ? `résumé : ${o.description.slice(0, 400)}` : "",
        o.criteres ? `conditions : ${o.criteres.slice(0, 300)}` : "",
        `source officielle : ${o.lien_officiel}`,
        o.verifie_le ? `vérifié le ${dateFr(o.verifie_le)}` : "non encore vérifié par M'ANDAL",
      ]
        .filter(Boolean)
        .join(" | ");
    })
    .join("\n");
}

export const consignesOpportunites =
  () => `BOURSES ET CONCOURS PUBLIÉS PAR M'ANDAL (aujourd'hui : ${new Date().toLocaleDateString("fr-FR")})
- Pour toute question sur une bourse ou un concours, appuie-toi d'abord sur cette liste et donne la source officielle.
- Ne donne une date que si elle figure dans la liste ; une date marquée « PASSÉE » concerne une session terminée : dis-le et conseille de surveiller la prochaine session.
- Si une information n'est « pas encore vérifiée » ou n'est pas dans la liste, dis-le et renvoie au site officiel ; n'invente ni date, ni montant, ni condition.`;

/** Universités d'État, leurs grandes écoles et les concours nationaux (M'Andal'Sup). */
export function etablissementsPourIA(question: string): string {
  if (!SUR_ETABLISSEMENTS.test(normaliserQuestion(question))) return "";
  const universites = UNIVERSITES.map(
    (u) =>
      `- ${u.nom} (${u.region})${u.site ? `, ${u.site}` : ""} : ${u.presentation}\n  Écoles : ${u.ecoles
        .map((e) => `${e.sigle} (${e.nom}${e.precision ? `, ${e.precision}` : ""})`)
        .join(" ; ")}`,
  ).join("\n");
  const concours = CONCOURS_NATIONAUX.map((c) => `- ${c.tutelle} : ${c.contenu}`).join("\n");
  return `UNIVERSITÉS D'ÉTAT DU CAMEROUN ET LEURS GRANDES ÉCOLES (liste M'ANDAL)
${universites}

CONCOURS NATIONAUX PAR MINISTÈRE
${concours}

- Présente ces établissements tels qu'ils figurent ici. Pour un établissement absent de la liste (par exemple une école privée ou une création très récente), dis que M'ANDAL ne l'a pas encore référencé et renvoie au MINESUP.`;
}

/** Structure des cours M'ANDAL de la classe choisie par l'élève (programmes, chapitres, nombre de leçons). */
export async function structureCoursPourIA(
  supabase: Supabase,
  classeChoisie: string | null,
  question: string,
): Promise<string> {
  const { data, error } = await supabase
    .from("programmes")
    .select("titre, classes(nom, niveau), chapitres(titre, ordre, concepts(id))")
    .order("titre");
  if (error || !data?.length) return "";

  const lignes = data.map((p) => {
    const c = Array.isArray(p.classes) ? p.classes[0] : p.classes;
    return {
      p,
      classe: { titre: p.titre, classeNom: c?.nom ?? null, classeNiveau: c?.niveau ?? null },
    };
  });

  const siens = classeChoisie
    ? lignes.filter((l) => programmePourClasse(l.classe, classeChoisie))
    : [];
  const detail = siens
    .map(({ p }) => {
      const chapitres = [...(p.chapitres ?? [])].sort((a, b) => a.ordre - b.ordre);
      const lecons = chapitres.reduce((n, ch) => n + (ch.concepts?.length ?? 0), 0);
      if (!chapitres.length)
        return `- « ${p.titre} » : en préparation (aucun chapitre pour l'instant)`;
      return `- « ${p.titre} » (${chapitres.length} chapitres, ${lecons} leçons) : ${chapitres
        .map((ch, i) => `${i + 1}. ${ch.titre}`)
        .join(" ; ")}`;
    })
    .join("\n");

  // Catalogue complet seulement si l'élève pose une question sur les cours.
  const catalogue = SUR_COURS.test(normaliserQuestion(question))
    ? lignes
        .filter(({ p }) => (p.chapitres?.length ?? 0) > 0)
        .map(({ p }) => `« ${p.titre} »`)
        .join(", ")
    : "";

  const classe = libelleClasse(classeChoisie);
  return [
    classe ? `Classe choisie par l'élève : ${classe}` : "L'élève n'a pas encore choisi sa classe.",
    detail ? `Cours M'ANDAL de sa classe, dans l'ordre du programme :\n${detail}` : "",
    catalogue ? `Tous les cours disponibles sur M'ANDAL : ${catalogue}` : "",
  ]
    .filter(Boolean)
    .join("\n")
    .slice(0, 9000);
}

/** Classe choisie par l'élève (métadonnées du compte, lues à jour). */
export async function classeDeLEleve(supabase: Supabase): Promise<string | null> {
  const { getRequest } = await import("@tanstack/react-start/server");
  const jeton = getRequest()
    ?.headers.get("authorization")
    ?.replace(/^Bearer /, "");
  if (!jeton) return null;
  const { data } = await supabase.auth.getUser(jeton);
  const valeur = data.user?.user_metadata?.["classe_id"];
  return typeof valeur === "string" && valeur ? valeur : null;
}
