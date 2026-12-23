// Classes et concours proposés à l'inscription et dans les paramètres de l'élève.
export const GROUPES_CLASSES: { groupe: string; options: { valeur: string; libelle: string }[] }[] =
  [
    {
      groupe: "Premier cycle",
      options: [
        { valeur: "6e", libelle: "6ème" },
        { valeur: "5e", libelle: "5ème" },
        { valeur: "4e", libelle: "4ème" },
        { valeur: "3e", libelle: "3ème (BEPC)" },
      ],
    },
    {
      groupe: "Second cycle",
      options: [
        { valeur: "2nde-a", libelle: "2nde A" },
        { valeur: "2nde-c", libelle: "2nde C" },
        { valeur: "1ere-a", libelle: "1ère A (Probatoire)" },
        { valeur: "1ere-c", libelle: "1ère C (Probatoire)" },
        { valeur: "1ere-d", libelle: "1ère D (Probatoire)" },
        { valeur: "1ere-e", libelle: "1ère E (Probatoire)" },
        { valeur: "tle-a", libelle: "Terminale A (Bac)" },
        { valeur: "tle-c", libelle: "Terminale C (Bac)" },
        { valeur: "tle-d", libelle: "Terminale D (Bac)" },
        { valeur: "tle-e", libelle: "Terminale E (Bac)" },
      ],
    },
    {
      groupe: "Concours",
      options: [
        { valeur: "enspd", libelle: "Concours ENSPD (Polytechnique de Douala)" },
        { valeur: "iut", libelle: "Concours IUT" },
        { valeur: "medecine", libelle: "Concours de médecine" },
      ],
    },
  ];

/** Choix proposés avant la liste des classes précises : encore portés par d'anciens comptes. */
const ANCIENS_CHOIX: Record<string, string> = {
  bepc: "BEPC (3ème)",
  probatoire: "Probatoire (1ère)",
  bac: "Baccalauréat (Terminale)",
  universite: "Université",
};

/** Ancien choix qui ne précise pas la série : on invite l'élève à préciser sa classe. */
export function classeImprecise(valeur: string | null | undefined): boolean {
  return !valeur || valeur in ANCIENS_CHOIX;
}

/** Libellé lisible d'une classe ou d'un concours choisi à l'inscription. */
export function libelleClasse(valeur: string | null | undefined): string | null {
  if (!valeur) return null;
  for (const g of GROUPES_CLASSES) {
    const o = g.options.find((x) => x.valeur === valeur);
    if (o) return o.libelle;
  }
  if (ANCIENS_CHOIX[valeur]) return ANCIENS_CHOIX[valeur];
  // Identifiant d'une classe créée par un établissement.
  return /^[0-9a-f-]{36}$/i.test(valeur) ? "Classe d'un établissement" : valeur;
}
