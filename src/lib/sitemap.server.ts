// Plan du site (sitemap.xml) : la liste des pages publiques, construite à
// partir des mêmes données que les menus, pour rester à jour automatiquement.
import { TOUS_LES_PARCOURS } from "@/lib/education-structure";
import { ONGLETS_SITE } from "@/lib/menus-site";
import { SITE_INFO } from "@/lib/site-info";

const PAGES_FIXES = [
  "/",
  "/education",
  "/citoyennete",
  "/culture",
  "/banque-epreuves",
  "/actualites",
  "/ressources",
  "/a-propos",
  "/contact",
  "/examens-concours",
  "/orientation-bourses",
  "/parrainage",
  "/partenaires",
  "/faq",
  "/inscription",
  "/demande-parrainage",
  "/mentions-legales",
  "/confidentialite",
  "/cookies",
  "/conditions-utilisation",
  "/credits-photos",
];

export function construireSitemap(): string {
  const chemins = new Set(PAGES_FIXES);
  for (const onglet of ONGLETS_SITE)
    for (const sous of onglet.sousMenus) chemins.add(`${onglet.to}/${sous.rubrique}`);
  for (const p of TOUS_LES_PARCOURS) chemins.add(`/education/classe/${p.id}`);
  const urls = [...chemins]
    .map((c) => `  <url><loc>${SITE_INFO.url}${c === "/" ? "/" : c}</loc></url>`)
    .join("\n");
  return `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls}\n</urlset>\n`;
}
