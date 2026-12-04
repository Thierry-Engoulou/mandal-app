import { describe, expect, it } from "vitest";
import { estPassee, formaterDate } from "@/lib/opportunites";

describe("concours et bourses : dates", () => {
  it("affiche une date en français", () => {
    expect(formaterDate("2027-03-15")).toBe("15 mars 2027");
  });

  it("n'invente rien quand la date est inconnue", () => {
    expect(formaterDate(null)).toBeNull();
    expect(estPassee(null)).toBe(false);
  });

  it("considère une échéance passée seulement après la fin de la journée", () => {
    const midi = new Date("2027-03-15T12:00:00");
    expect(estPassee("2027-03-15", midi)).toBe(false);
    expect(estPassee("2027-03-14", midi)).toBe(true);
  });
});
