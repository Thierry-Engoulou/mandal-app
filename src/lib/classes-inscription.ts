// Classes et concours proposés à l'inscription et dans les paramètres de l'élève.
export const GROUPES_CLASSES: { groupe: string; options: { valeur: string; libelle: string }[] }[] =
  [
    {
      groupe: "Examens",
      options: [
        { valeur: "bepc", libelle: "BEPC (3ème)" },
        { valeur: "probatoire", libelle: "Probatoire (1ère)" },
        { valeur: "bac", libelle: "Baccalauréat (Terminale)" },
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

/** Libellé lisible d'une classe ou d'un concours choisi à l'inscription. */
export function libelleClasse(valeur: string | null | undefined): string | null {
  if (!valeur) return null;
  for (const g of GROUPES_CLASSES) {
    const o = g.options.find((x) => x.valeur === valeur);
    if (o) return o.libelle;
  }
  // Identifiant d'une classe créée par un établissement.
  return /^[0-9a-f-]{36}$/i.test(valeur) ? "Classe d'un établissement" : valeur;
}
