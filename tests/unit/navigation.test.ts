import { describe, expect, it } from "vitest";
import { ONGLETS_SITE, titreRubrique } from "@/lib/menus-site";
import { rechercherSite } from "@/lib/recherche-site";
import { construireSitemap } from "@/lib/sitemap.server";
import { RUBRIQUES_CITOYENNETE, RUBRIQUES_CULTURE } from "@/lib/volets";

describe("menus du site", () => {
  it("n'a pas deux rubriques avec le même identifiant dans un onglet", () => {
    for (const o of ONGLETS_SITE) {
      const ids = o.sousMenus.map((s) => s.rubrique);
      expect(new Set(ids).size).toBe(ids.length);
    }
  });

  it("retrouve le titre d'une rubrique", () => {
    expect(titreRubrique("/examens-concours", "concours")).toBe("Concours des grandes écoles");
  });

  it("n'utilise aucun tiret long dans les textes des volets", () => {
    const textes = [...RUBRIQUES_CITOYENNETE, ...RUBRIQUES_CULTURE].flatMap((r) => [
      r.titre,
      r.resume,
      ...r.points.flatMap((p) => [p.titre, p.texte]),
    ]);
    for (const t of textes) expect(t).not.toMatch(/[—–]/);
  });
});

describe("recherche du site", () => {
  it("trouve un concours sans tenir compte des accents ni des majuscules", () => {
    const r = rechercherSite("enspd");
    expect(r.some((x) => x.lien === "/examens-concours/concours")).toBe(true);
  });

  it("trouve une rubrique de citoyenneté", () => {
    expect(rechercherSite("corruption")[0]?.lien).toBe("/citoyennete/corruption");
  });

  it("ne renvoie rien pour une recherche vide", () => {
    expect(rechercherSite("   ")).toEqual([]);
  });
});

describe("plan du site", () => {
  const xml = construireSitemap();
  const urls = [...xml.matchAll(/<loc>([^<]+)<\/loc>/g)].map((m) => m[1]);

  it("liste chaque page une seule fois", () => {
    expect(new Set(urls).size).toBe(urls.length);
  });

  it("contient les onglets et leurs rubriques", () => {
    expect(urls).toContain("https://mandal-education.vercel.app/");
    expect(urls).toContain("https://mandal-education.vercel.app/examens-concours/concours");
    expect(urls).toContain("https://mandal-education.vercel.app/citoyennete/corruption");
  });

  it("n'expose aucun espace privé", () => {
    expect(urls.some((u) => /\/(admin|etudiant|enseignant|etablissement)\b/.test(u ?? ""))).toBe(
      false,
    );
  });
});
