import { describe, expect, it } from "vitest";
import {
  afficherCode,
  codeValide,
  genererCode,
  normaliserCode,
  statsClasse,
} from "@/lib/suivi-parent";

describe("code de liaison parent", () => {
  it("génère un code de 8 caractères lisibles", () => {
    for (let i = 0; i < 50; i++) {
      const c = genererCode();
      expect(codeValide(c)).toBe(true);
      expect(c).not.toMatch(/[01ILO]/);
    }
  });

  it("normalise la saisie du parent", () => {
    expect(normaliserCode(" abcd-efgh ")).toBe("ABCDEFGH");
    expect(afficherCode("ABCDEFGH")).toBe("ABCD-EFGH");
    expect(codeValide("ABCD")).toBe(false);
    expect(codeValide("ABCDEFG0")).toBe(false);
  });
});

describe("statistiques anonymes de la classe", () => {
  const classe = [
    { id: "a", moyenne: 15, lecons: 4 },
    { id: "b", moyenne: 12, lecons: 2 },
    { id: "c", moyenne: 15, lecons: 0 },
    { id: "d", moyenne: 9, lecons: 6 },
    { id: "e", moyenne: null, lecons: 3 },
  ];

  it("donne la moyenne de la classe et le rang de l'enfant", () => {
    expect(statsClasse(classe, "b")).toEqual({
      effectif: 5,
      eleves_notes: 4,
      moyenne_classe: 12.75,
      rang: 3,
      lecons_moyenne: 3,
    });
  });

  it("met les ex æquo au même rang", () => {
    expect(statsClasse(classe, "a").rang).toBe(1);
    expect(statsClasse(classe, "c").rang).toBe(1);
  });

  it("pas de rang pour un enfant sans note", () => {
    expect(statsClasse(classe, "e").rang).toBeNull();
  });

  it("ne révèle rien quand la classe est trop petite", () => {
    const petite = [
      { id: "a", moyenne: 15, lecons: 1 },
      { id: "b", moyenne: 10, lecons: 1 },
    ];
    const s = statsClasse(petite, "a");
    expect(s.moyenne_classe).toBeNull();
    expect(s.rang).toBeNull();
    expect(s.lecons_moyenne).toBeNull();
  });
});
