/**
 * Espace parent : code de liaison parent/enfant et statistiques anonymes de la classe.
 * Fonctions pures, testées dans tests/unit/suivi-parent.test.ts.
 */

/** Lettres et chiffres sans ambiguïté à la lecture (pas de 0/O, 1/I/L). */
const ALPHABET = "ABCDEFGHJKMNPQRSTUVWXYZ23456789";
export const LONGUEUR_CODE = 8;

/** Code de liaison aléatoire, affiché en deux groupes : « ABCD-EFGH ». */
export function genererCode(aleatoire: (n: number) => Uint8Array = defaut): string {
  const octets = aleatoire(LONGUEUR_CODE);
  let code = "";
  for (let i = 0; i < LONGUEUR_CODE; i++) code += ALPHABET[octets[i]! % ALPHABET.length];
  return code;
}

function defaut(n: number): Uint8Array {
  const t = new Uint8Array(n);
  globalThis.crypto.getRandomValues(t);
  return t;
}

/** Code saisi par le parent : majuscules, sans espaces ni tirets. */
export function normaliserCode(saisie: string): string {
  return saisie.toUpperCase().replace(/[^A-Z0-9]/g, "");
}

export function afficherCode(code: string): string {
  return code.length === LONGUEUR_CODE ? `${code.slice(0, 4)}-${code.slice(4)}` : code;
}

export function codeValide(code: string): boolean {
  return code.length === LONGUEUR_CODE && [...code].every((c) => ALPHABET.includes(c));
}

/** En dessous de ce nombre d'élèves notés, la moyenne et le rang ne sont pas montrés :
 *  avec deux élèves, la moyenne de la classe révélerait la note de l'autre. */
export const MIN_ELEVES_COMPARAISON = 3;

export type ResumeEleve = { id: string; moyenne: number | null; lecons: number };

export type StatsClasse = {
  effectif: number;
  eleves_notes: number;
  moyenne_classe: number | null;
  rang: number | null;
  lecons_moyenne: number | null;
};

/**
 * Statistiques de la classe vues par le parent, sans aucun nom.
 * Rang : 1 + nombre d'élèves ayant une moyenne strictement supérieure (ex æquo au même rang).
 */
export function statsClasse(eleves: ResumeEleve[], enfantId: string): StatsClasse {
  const notes = eleves.filter((e) => e.moyenne !== null) as (ResumeEleve & { moyenne: number })[];
  const assez = notes.length >= MIN_ELEVES_COMPARAISON;
  const enfant = notes.find((e) => e.id === enfantId);
  const somme = notes.reduce((s, e) => s + e.moyenne, 0);
  const lecons = eleves.reduce((s, e) => s + e.lecons, 0);
  return {
    effectif: eleves.length,
    eleves_notes: notes.length,
    moyenne_classe: assez ? Math.round((somme / notes.length) * 100) / 100 : null,
    rang: assez && enfant ? 1 + notes.filter((e) => e.moyenne > enfant.moyenne).length : null,
    lecons_moyenne:
      eleves.length >= MIN_ELEVES_COMPARAISON
        ? Math.round((lecons / eleves.length) * 10) / 10
        : null,
  };
}
