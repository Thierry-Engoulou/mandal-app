import { describe, expect, it } from "vitest";
import { joindreTelephone, numeroValide, separerTelephone } from "@/lib/indicatifs";

describe("indicatifs téléphoniques", () => {
  it("valide les numéros camerounais à 9 chiffres", () => {
    expect(numeroValide("+237", "699000000")).toBe(true);
    expect(numeroValide("+237", "6 99 00 00 00")).toBe(true);
    expect(numeroValide("+237", "233456789")).toBe(true);
    expect(numeroValide("+237", "69900000")).toBe(false);
    expect(numeroValide("+237", "999000000")).toBe(false);
  });

  it("accepte les autres pays de 6 à 14 chiffres", () => {
    expect(numeroValide("+33", "612345678")).toBe(true);
    expect(numeroValide("+33", "12345")).toBe(false);
  });

  it("enregistre et relit le numéro avec son indicatif", () => {
    const v = joindreTelephone("+241", "06 12 34 56");
    expect(v).toBe("+241 06123456");
    expect(separerTelephone(v)).toEqual({ indicatif: "+241", numero: "06123456" });
  });

  it("met +237 par défaut pour un ancien numéro sans indicatif", () => {
    expect(separerTelephone("699000000")).toEqual({ indicatif: "+237", numero: "699000000" });
  });
});
