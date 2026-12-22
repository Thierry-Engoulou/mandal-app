import { describe, expect, it } from "vitest";
import { ANNEES_BLOCS, blocAnnee, examenDe, trierMatieres } from "@/lib/banque-categories";

const e = (type_examen: string, classe: string, titre = "", source: string | null = null) => ({
  type_examen,
  classe,
  titre,
  source,
});

describe("classement de la banque d'épreuves", () => {
  it("propose les années 2026 à 2018 puis « avant »", () => {
    expect(ANNEES_BLOCS[0]).toBe(2026);
    expect(ANNEES_BLOCS.at(-2)).toBe(2018);
    expect(ANNEES_BLOCS.at(-1)).toBe("avant");
    expect(blocAnnee(2019)).toBe(2019);
    expect(blocAnnee(2013)).toBe("avant");
    expect(blocAnnee(null)).toBeNull();
  });

  it("reconnaît les examens", () => {
    expect(examenDe(e("BEPC", "3ème"))).toBe("bepc");
    expect(examenDe(e("Probatoire", "1ère"))).toBe("probatoire");
    expect(examenDe(e("Baccalauréat", "Terminale"))).toBe("bac");
    expect(examenDe(e("GCE A Level", "Upper Sixth"))).toBe("gce");
    expect(examenDe(e("Autre", "2nde"))).toBe("autre");
  });

  it("reconnaît les concours", () => {
    const c = (titre: string, source: string | null = null) =>
      examenDe(e("Concours", "Supérieur / Concours", titre, source));
    expect(c("Concours d'entrée ENSP Douala 2016, Physique")).toBe("ensp");
    expect(c("Concours", "ENSPD, École nationale supérieure polytechnique de Douala")).toBe("ensp");
    expect(c("Concours d'entrée en 1re année des facultés de médecine, Anglais")).toBe("medecine");
    expect(c("Concours d'entrée à l'IUT de Douala")).toBe("iut");
    expect(c("Concours ENS Yaoundé")).toBe("concours");
  });

  it("met les matières principales en premier", () => {
    expect(trierMatieres(["SVT", "Anglais", "Mathématiques", "Chimie", "SVT"])).toEqual([
      "Mathématiques",
      "Chimie",
      "SVT",
      "Anglais",
    ]);
  });
});
