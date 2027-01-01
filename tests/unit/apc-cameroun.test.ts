import { describe, expect, it } from "vitest";
import { CADRE_APC, SOURCES_APC, apcPourIA } from "@/lib/apc-cameroun";
import { chercherGuide } from "@/lib/guide-site";

describe("base APC de Mandal IA", () => {
  it("cite uniquement des sources en https, officielles ou universitaires", () => {
    expect(SOURCES_APC.length).toBeGreaterThanOrEqual(4);
    for (const s of SOURCES_APC) expect(s.url).toMatch(/^https:\/\//);
    expect(SOURCES_APC.some((s) => s.nature === "officielle")).toBe(true);
  });

  it("décrit la structure et la correction APC camerounaises", () => {
    expect(CADRE_APC).toContain("Partie A : Évaluation des ressources");
    expect(CADRE_APC).toContain("Partie B : Évaluation des compétences");
    expect(CADRE_APC).toContain("n°26/18/MINESEC/IGE/DECC");
    expect(CADRE_APC).toContain("Règle des 3/4");
    expect(CADRE_APC).toContain("FCFA");
  });

  it("ajoute des consignes propres à chaque outil", () => {
    expect(apcPourIA("correction")).toContain("critère par critère");
    expect(apcPourIA("epreuve")).toContain("situation de vie camerounaise");
    expect(apcPourIA("repetiteur")).toContain("situation de vie camerounaise");
  });

  it("le guide de l'accueil répond aux questions sur l'APC", () => {
    expect(chercherGuide("c'est quoi l'APC ?")[0]?.id).toBe("apc");
    expect(chercherGuide("comment est notée la partie B")[0]?.id).toBe("apc");
  });
});
