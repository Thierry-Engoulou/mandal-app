import { describe, expect, it } from "vitest";
import { programmePourClasse } from "@/lib/correspondance-classe";

// Programmes réellement présents en base (titre, classe, niveau de la classe).
const P = (titre: string, classeNom: string | null = null, classeNiveau: string | null = null) => ({
  titre,
  classeNom,
  classeNiveau,
});
const catalogue = [
  P("Chimie, 1ère C", "1ère C", "1ère"),
  P("Chimie, 1ère D", "1ère D", "1ère"),
  P("Informatique, 1ère A", "1ère A", "Première"),
  P("Français, Première", "Première", "Première"),
  P("Mathématiques, Terminale C", "Terminale C", "Terminale"),
  P("Mathématiques, Terminale D", "Terminale D", "Terminale"),
  P("Français, Terminale", "Terminale", "Terminale"),
  P("Physique-Chimie, Terminale", "Terminale", "Terminale"),
  P("Mathématiques, 3ème", "3ème", "3ème"),
  P("PCT, 3ème", "3ème", "3ème"),
  P("Mathématiques, 6ème", "6ème", "6ème"),
  P("Physique-Chimie, PCT", "PCT", "PCT"),
  P("Citoyenneté & Culture"),
  P("Informatique & Numérique"),
];
const pour = (valeur: string) =>
  catalogue.filter((p) => programmePourClasse(p, valeur)).map((p) => p.titre);

describe("cours d'une classe", () => {
  it("Terminale D : sa série, les cours communs de Terminale et les cours pour tous", () => {
    expect(pour("tle-d")).toEqual([
      "Mathématiques, Terminale D",
      "Français, Terminale",
      "Physique-Chimie, Terminale",
      "Citoyenneté & Culture",
      "Informatique & Numérique",
    ]);
  });

  it("1ère C ne voit ni la 1ère D ni la 1ère A", () => {
    expect(pour("1ere-c")).toEqual([
      "Chimie, 1ère C",
      "Français, Première",
      "Citoyenneté & Culture",
      "Informatique & Numérique",
    ]);
  });

  it("3ème et 6ème", () => {
    expect(pour("3e")).toEqual([
      "Mathématiques, 3ème",
      "PCT, 3ème",
      "Citoyenneté & Culture",
      "Informatique & Numérique",
    ]);
    expect(pour("6e")).toContain("Mathématiques, 6ème");
    expect(pour("6e")).not.toContain("Mathématiques, 3ème");
  });

  it("anciens choix sans série : toutes les séries du niveau", () => {
    expect(pour("probatoire")).toEqual([
      "Chimie, 1ère C",
      "Chimie, 1ère D",
      "Informatique, 1ère A",
      "Français, Première",
      "Citoyenneté & Culture",
      "Informatique & Numérique",
    ]);
    expect(pour("bac")).toContain("Mathématiques, Terminale C");
  });

  it("concours et université : plus jamais tout le catalogue", () => {
    expect(pour("medecine")).toEqual(["Citoyenneté & Culture", "Informatique & Numérique"]);
    expect(pour("iut")).toEqual(["Citoyenneté & Culture", "Informatique & Numérique"]);
    expect(pour("universite")).toEqual(["Citoyenneté & Culture", "Informatique & Numérique"]);
  });

  it("une classe sans cours en base (5ème) n'en reçoit pas d'une autre", () => {
    expect(pour("5e")).toEqual(["Citoyenneté & Culture", "Informatique & Numérique"]);
  });

  it("les nouveaux cours de 5ème, 4ème et 2nde", () => {
    const nouveaux = [
      P("Mathématiques, 5ème", "5ème", "5ème"),
      P("Mathématiques, 4ème", "4ème", "4ème"),
      P("Mathématiques, 2nde A", "2nde A", "2nde"),
      P("Mathématiques, 2nde C", "2nde C", "2nde"),
    ];
    const de = (v: string) => nouveaux.filter((p) => programmePourClasse(p, v)).map((p) => p.titre);
    expect(de("5e")).toEqual(["Mathématiques, 5ème"]);
    expect(de("4e")).toEqual(["Mathématiques, 4ème"]);
    expect(de("2nde-a")).toEqual(["Mathématiques, 2nde A"]);
    expect(de("2nde-c")).toEqual(["Mathématiques, 2nde C"]);
  });
});
