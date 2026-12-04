import { describe, expect, it } from "vitest";
import { encoderPourUrl, lienWhatsApp } from "@/lib/whatsapp";

describe("liens WhatsApp", () => {
  it("encode l'apostrophe de M'ANDAL et les parenthèses", () => {
    expect(encoderPourUrl("M'ANDAL (Douala)")).toBe("M%27ANDAL%20%28Douala%29");
  });

  it("construit un lien avec numéro et message pré-rempli", () => {
    expect(lienWhatsApp("Bonjour M'ANDAL", "237690504128")).toBe(
      "https://wa.me/237690504128?text=Bonjour%20M%27ANDAL",
    );
  });

  it("laisse le choix du destinataire sans numéro", () => {
    expect(lienWhatsApp("Salut")).toBe("https://wa.me/?text=Salut");
  });
});
