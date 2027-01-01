import { describe, expect, it, vi } from "vitest";

vi.mock("@tanstack/react-start/server", () => ({ getRequest: () => null }));

import {
  etablissementsPourIA,
  opportunitesPourIA,
  structureCoursPourIA,
} from "@/lib/connaissances-ia.server";

type Ligne = Record<string, unknown>;
/** Faux client Supabase : renvoie les lignes données, quelle que soit la requête. */
function faux(lignes: Ligne[]) {
  const requete = {
    select: () => requete,
    eq: () => requete,
    order: () => requete,
    limit: () => requete,
    then: (ok: (r: { data: Ligne[]; error: null }) => unknown) => ok({ data: lignes, error: null }),
  };
  return { from: () => requete } as never;
}

describe("données transmises à Mandal IA", () => {
  it("donne les universités et écoles pour une question d'orientation", () => {
    const t = etablissementsPourIA("Quelles écoles à l'Université de Bertoua ?");
    expect(t).toContain("Université de Bertoua");
    expect(t).toContain("ENS");
    expect(etablissementsPourIA("Explique le théorème de Pythagore")).toBe("");
  });

  it("donne les bourses avec leur source et signale une date passée", async () => {
    const t = await opportunitesPourIA(
      faux([
        {
          type: "bourse",
          titre: "Bourse test",
          pays: "Canada",
          date_limite: "2020-01-15",
          lien_officiel: "https://exemple.org",
          verifie_le: null,
        },
      ]),
      "Quelles bourses pour étudier au Canada ?",
    );
    expect(t).toContain("Bourse test");
    expect(t).toContain("15/01/2020 (PASSÉE)");
    expect(t).toContain("source officielle : https://exemple.org");
    expect(t).toContain("non encore vérifié");
    expect(await opportunitesPourIA(faux([]), "Résous x + 2 = 5")).toBe("");
  });

  it("donne les chapitres des cours de la classe de l'élève, dans l'ordre", async () => {
    const t = await structureCoursPourIA(
      faux([
        {
          titre: "Mathématiques, 4ème",
          classes: { nom: "4ème", niveau: "4ème" },
          chapitres: [
            { titre: "Fractions", ordre: 2, concepts: [{ id: "a" }] },
            { titre: "Nombres relatifs", ordre: 1, concepts: [{ id: "b" }, { id: "c" }] },
          ],
        },
        {
          titre: "Mathématiques, 3ème",
          classes: { nom: "3ème", niveau: "3ème" },
          chapitres: [{ titre: "Thalès", ordre: 1, concepts: [] }],
        },
      ]),
      "4e",
      "Bonjour",
    );
    expect(t).toContain("Classe choisie par l'élève : 4ème");
    expect(t).toContain(
      "« Mathématiques, 4ème » (2 chapitres, 3 leçons) : 1. Nombres relatifs ; 2. Fractions",
    );
    expect(t).not.toContain("Thalès");
  });
});
