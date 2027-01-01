// Journal des questions des utilisateurs : l'équipe M'ANDAL s'en sert pour enrichir
// la base (nouvelles réponses du guide, fiches, cours). Voir la table
// public.journal_questions et la page Administration → Questions des utilisateurs.

/** Phrases de refus de Mandal IA et du conseiller (question hors charte). */
const REFUS = [
  "je reponds seulement aux questions sur tes cours",
  "je ne peux repondre qu'aux questions relatives",
];

function sansAccents(texte: string): string {
  return texte
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[’`]/g, "'");
}

/** true si la réponse est un refus : la question sortait de la charte de M'ANDAL. */
export function estHorsCharte(reponse: string): boolean {
  const r = sansAccents(reponse);
  return REFUS.some((phrase) => r.includes(phrase));
}

/** Forme commune d'une question, pour regrouper celles qui se répètent. */
export function formeCommune(question: string): string {
  return sansAccents(question)
    .replace(/[^a-z0-9 ]+/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}
