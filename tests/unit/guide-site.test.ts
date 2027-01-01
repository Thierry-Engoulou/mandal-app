import { readdirSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { GUIDE_SITE, chercherGuide, guidePourIA } from "@/lib/guide-site";
import { RUBRIQUES_EXAMENS, RUBRIQUES_ORIENTATION } from "@/lib/menus-site";

// Chemins réels du site, déduits des fichiers de routes (« _site.faq.tsx » → « /faq »).
function cheminsDuSite(): Set<string> {
  const chemins = new Set<string>(["/"]);
  for (const fichier of readdirSync("src/routes")) {
    if (!fichier.endsWith(".tsx") || fichier.includes("$")) continue;
    const segments = fichier
      .replace(/\.tsx$/, "")
      .split(".")
      .filter((s) => !s.startsWith("_") && s !== "index");
    chemins.add(`/${segments.join("/")}`);
  }
  for (const r of RUBRIQUES_EXAMENS) chemins.add(`/examens-concours/${r.rubrique}`);
  for (const r of RUBRIQUES_ORIENTATION) chemins.add(`/orientation-bourses/${r.rubrique}`);
  return chemins;
}

describe("guide du site", () => {
  it("ne donne que des liens vers des pages qui existent", () => {
    const chemins = cheminsDuSite();
    const liens = GUIDE_SITE.flatMap((e) =>
      [...e.reponse.matchAll(/\]\((\/[^)]*)\)/g)].map((m) => m[1]),
    );
    expect(liens.length).toBeGreaterThan(20);
    for (const lien of liens) expect(chemins, lien).toContain(lien);
  });

  it("trouve la bonne réponse aux questions des visiteurs", () => {
    expect(chercherGuide("Comment on fait pour avoir les accès aux cours ?")[0]?.id).toBe("cours");
    expect(chercherGuide("comment faire corriger mon sujet traité")[0]?.id).toBe("correction");
    expect(chercherGuide("Comment m'orienter après le bac ?")[0]?.id).toBe("orientation");
    expect(chercherGuide("J'ai oublié mon mot de passe")[0]?.id).toBe("mot-de-passe");
    expect(chercherGuide("où télécharger les anciens sujets du BEPC")[0]?.id).toBe("banque");
    expect(chercherGuide("combien de questions par jour ?")[0]?.id).toBe("limite");
  });

  it("ne répond rien quand la question ne concerne pas le site", () => {
    expect(chercherGuide("quelle heure est-il à Paris")).toEqual([]);
  });

  it("est transmis à Mandal IA avec ses liens", () => {
    const texte = guidePourIA();
    expect(texte).toContain("[Corriger ma copie](/etudiant/correction)");
    expect(texte).toContain("N'invente aucune page");
  });
});
