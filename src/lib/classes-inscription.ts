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
