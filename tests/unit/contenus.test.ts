import { describe, expect, it } from "vitest";
import { devinerDepuisNom } from "@/lib/banque-constantes";
import { sansTiretsLongs } from "@/lib/gemini.server";

describe("banque d'épreuves : lecture du nom de fichier", () => {
  it("devine l'examen, la série, l'année et la matière", () => {
    const m = devinerDepuisNom("BAC_D_2023_Maths.pdf");
    expect(m.type_examen).toBe("Baccalauréat");
    expect(m.serie).toBe("D");
    expect(m.annee).toBe("2023");
    expect(m.matiere).toBe("Mathématiques");
  });

  it("reste vide quand le nom ne dit rien", () => {
    const m = devinerDepuisNom("scan0001.pdf");
    expect(m.type_examen).toBe("");
    expect(m.annee).toBe("");
  });
});

describe("Mandal IA : suppression des tirets longs", () => {
  it("remplace l'incise par une virgule", () => {
    expect(sansTiretsLongs("La réponse — en bref — est oui.")).toBe(
      "La réponse, en bref, est oui.",
    );
  });

  it("garde les liaisons chimiques sous forme de trait d'union", () => {
    expect(sansTiretsLongs("CH₃—CH₂—OH")).toBe("CH₃ - CH₂ - OH");
  });

  it("transforme les puces en début de ligne", () => {
    expect(sansTiretsLongs("— premier\n— second")).toBe("- premier\n- second");
  });
});
