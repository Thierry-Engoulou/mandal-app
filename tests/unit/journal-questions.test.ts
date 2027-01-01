import { describe, expect, it } from "vitest";
import { estHorsCharte, formeCommune } from "@/lib/journal-questions";

describe("journal des questions", () => {
  it("reconnaît les refus de Mandal IA et du conseiller (hors charte)", () => {
    expect(
      estHorsCharte(
        "Je suis Mandal IA, ton répétiteur : je réponds seulement aux questions sur tes cours, tes examens et ton orientation.",
      ),
    ).toBe(true);
    expect(
      estHorsCharte(
        "Je suis Mandal IA, votre conseiller dédié exclusivement à l'éducation, aux cours et à l'orientation scolaire. Je ne peux répondre qu'aux questions relatives à votre parcours académique.",
      ),
    ).toBe(true);
    expect(estHorsCharte("La dérivée de x² est 2x.")).toBe(false);
  });

  it("regroupe les questions écrites différemment", () => {
    expect(formeCommune("Comment avoir accès aux COURS ?")).toBe(
      formeCommune("comment avoir accès aux cours"),
    );
  });
});
