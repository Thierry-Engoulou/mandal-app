import { describe, expect, it } from "vitest";
import { moyenneDerniereTentative } from "@/lib/notes";

describe("moyenneDerniereTentative", () => {
  it("renvoie null sans tentative", () => {
    expect(moyenneDerniereTentative([])).toBeNull();
  });

  it("garde la dernière tentative de chaque quiz", () => {
    expect(
      moyenneDerniereTentative([
        { concept_id: "a", note_sur_20: 10, created_at: "2026-12-01T10:00:00Z" },
        { concept_id: "a", note_sur_20: 16, created_at: "2026-12-02T10:00:00Z" },
        { concept_id: "b", note_sur_20: 12, created_at: "2026-12-01T09:00:00Z" },
      ]),
    ).toBe(14);
  });

  it("arrondit à deux décimales", () => {
    expect(
      moyenneDerniereTentative([
        { concept_id: "a", note_sur_20: 13.33, created_at: "2026-12-01T10:00:00Z" },
        { concept_id: "b", note_sur_20: 15, created_at: "2026-12-01T10:00:00Z" },
        { concept_id: "c", note_sur_20: 6.67, created_at: "2026-12-01T10:00:00Z" },
      ]),
    ).toBe(11.67);
  });
});
