import { describe, expect, it } from "vitest";
import { ageDepuis, decrireAppareil } from "@/lib/appareil";

describe("appareil de connexion", () => {
  it("reconnaît un téléphone Android avec Chrome", () => {
    expect(
      decrireAppareil(
        "Mozilla/5.0 (Linux; Android 13; SM-A145F) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36",
      ),
    ).toEqual({ appareil: "Téléphone", systeme: "Android", navigateur: "Chrome" });
  });

  it("reconnaît l'application Android M'ANDAL", () => {
    expect(
      decrireAppareil(
        "Mozilla/5.0 (Linux; Android 12; TECNO KG5; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/119.0 Mobile Safari/537.36",
      ).navigateur,
    ).toBe("Application M'ANDAL");
  });

  it("reconnaît un ordinateur Windows avec Edge et un iPhone avec Safari", () => {
    expect(
      decrireAppareil(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36 Edg/120.0",
      ),
    ).toEqual({ appareil: "Ordinateur", systeme: "Windows", navigateur: "Edge" });
    expect(
      decrireAppareil(
        "Mozilla/5.0 (iPhone; CPU iPhone OS 17_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.1 Mobile/15E148 Safari/604.1",
      ),
    ).toEqual({ appareil: "Téléphone", systeme: "iOS", navigateur: "Safari" });
  });

  it("reste prudent quand l'en-tête est absent", () => {
    expect(decrireAppareil(null)).toEqual({
      appareil: "Inconnu",
      systeme: "Inconnu",
      navigateur: "Inconnu",
    });
  });
});

describe("âge", () => {
  const ref = new Date(2026, 11, 21);
  it("compte les années révolues", () => {
    expect(ageDepuis("2010-12-21", ref)).toBe(16);
    expect(ageDepuis("2010-12-22", ref)).toBe(15);
  });
  it("ignore une date absente ou invalide", () => {
    expect(ageDepuis(null, ref)).toBeNull();
    expect(ageDepuis("abc", ref)).toBeNull();
  });
});
