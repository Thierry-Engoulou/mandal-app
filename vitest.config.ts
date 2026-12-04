import { defineConfig } from "vitest/config";
import { fileURLToPath } from "node:url";

// Tests unitaires de la logique métier (sans navigateur ni base de données).
export default defineConfig({
  resolve: { alias: { "@": fileURLToPath(new URL("./src", import.meta.url)) } },
  test: { include: ["tests/unit/**/*.test.ts"], environment: "node" },
});
