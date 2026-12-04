import { describe, expect, it } from "vitest";
import { enTetePage, TITRE_SITE } from "@/lib/seo";

const valeur = (h: ReturnType<typeof enTetePage>, cle: string) =>
  h.meta.find((m) => ("property" in m && m.property === cle) || ("name" in m && m.name === cle))
    ?.content;

describe("en-têtes de page", () => {
  it("donne le même titre à l'onglet, à Google et aux aperçus de liens", () => {
    const h = enTetePage({ titre: "Culture", chemin: "/culture" });
    const titre = h.meta.find((m) => "title" in m)?.title;
    expect(titre).toBe("Culture, M'ANDAL");
    expect(valeur(h, "og:title")).toBe(titre);
    expect(valeur(h, "twitter:title")).toBe(titre);
  });

  it("utilise le titre du site pour l'accueil", () => {
    expect(enTetePage({}).meta[0]).toEqual({ title: TITRE_SITE });
  });

  it("pose une adresse canonique et une image d'aperçu absolues", () => {
    const h = enTetePage({ titre: "Contact", chemin: "/contact" });
    expect(h.links[0]?.href).toBe("https://mandal-education.vercel.app/contact");
    expect(valeur(h, "og:image")).toMatch(/^https:\/\/.+\.jpg$/);
  });

  it("exclut des moteurs de recherche les pages marquées non indexables", () => {
    expect(valeur(enTetePage({ titre: "Connexion", indexer: false }), "robots")).toBe("noindex");
    expect(valeur(enTetePage({ titre: "Culture" }), "robots")).toBeUndefined();
  });
});
