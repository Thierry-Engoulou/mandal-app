/** Lecture simple de l'en-tête User-Agent : type d'appareil, système et navigateur. */
export type Appareil = { appareil: string; systeme: string; navigateur: string };

export function decrireAppareil(ua: string | null | undefined): Appareil {
  const u = ua ?? "";

  // L'application Android M'ANDAL affiche le site dans une vue web (« wv »).
  const appli = /; wv\)/.test(u) && /Android/.test(u);

  const systeme = /Windows NT/.test(u)
    ? "Windows"
    : /Android/.test(u)
      ? "Android"
      : /iPhone|iPad|iPod/.test(u)
        ? "iOS"
        : /Mac OS X|Macintosh/.test(u)
          ? "macOS"
          : /CrOS/.test(u)
            ? "ChromeOS"
            : /Linux/.test(u)
              ? "Linux"
              : "Inconnu";

  const appareil =
    /iPad|Tablet/.test(u) || (/Android/.test(u) && !/Mobile/.test(u))
      ? "Tablette"
      : /Mobi|iPhone|Android/.test(u)
        ? "Téléphone"
        : systeme === "Inconnu"
          ? "Inconnu"
          : "Ordinateur";

  const navigateur = appli
    ? "Application M'ANDAL"
    : /OPR\/|Opera/.test(u)
      ? "Opera"
      : /Edg\//.test(u)
        ? "Edge"
        : /SamsungBrowser/.test(u)
          ? "Samsung Internet"
          : /Firefox|FxiOS/.test(u)
            ? "Firefox"
            : /Chrome|CriOS/.test(u)
              ? "Chrome"
              : /Safari/.test(u)
                ? "Safari"
                : "Inconnu";

  return { appareil, systeme, navigateur };
}

/** Âge en années révolues à une date donnée (date de naissance au format AAAA-MM-JJ). */
export function ageDepuis(
  dateNaissance: string | null | undefined,
  ref = new Date(),
): number | null {
  if (!dateNaissance) return null;
  const [a, m, j] = dateNaissance.split("-").map(Number);
  if (!a || !m || !j) return null;
  let age = ref.getFullYear() - a;
  if (ref.getMonth() + 1 < m || (ref.getMonth() + 1 === m && ref.getDate() < j)) age -= 1;
  return age >= 0 && age < 130 ? age : null;
}
