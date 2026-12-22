/** Moyenne sur 20 des quiz : pour chaque quiz, la dernière tentative compte. */
export function moyenneDerniereTentative(
  tentatives: { concept_id: string; note_sur_20: number; created_at: string }[],
): number | null {
  const derniere = new Map<string, { note: number; date: string }>();
  for (const t of tentatives) {
    const d = derniere.get(t.concept_id);
    if (!d || t.created_at > d.date) {
      derniere.set(t.concept_id, { note: Number(t.note_sur_20), date: t.created_at });
    }
  }
  if (derniere.size === 0) return null;
  const somme = [...derniere.values()].reduce((s, d) => s + d.note, 0);
  return Math.round((somme / derniere.size) * 100) / 100;
}
