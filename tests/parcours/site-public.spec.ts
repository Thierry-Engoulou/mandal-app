import { expect, test, type Page } from "@playwright/test";

/** Ouvre une page et attend qu'elle soit interactive (React prêt). */
async function ouvrir(page: Page, chemin: string) {
  await page.goto(chemin);
  await page.waitForLoadState("networkidle");
}

const ordinateur = (nom: string) => nom === "ordinateur";

test("l'accueil présente M'ANDAL et mène à l'inscription", async ({ page }) => {
  await ouvrir(page, "/");
  await expect(page).toHaveTitle("M'ANDAL : éducation, citoyenneté et culture");
  await expect(page.getByRole("heading", { level: 1 })).toContainText("Apprendre avec sourire");
  await page.getByRole("link", { name: "Créer mon compte gratuit" }).first().click();
  await expect(page).toHaveURL(/\/inscription$/);
  await expect(page.getByRole("heading", { name: "Créer un compte M'ANDAL" })).toBeVisible();
});

test("le menu déroulant ouvre directement une rubrique", async ({ page }, info) => {
  test.skip(!ordinateur(info.project.name), "menus déroulants au survol : ordinateur");
  await ouvrir(page, "/");
  await page
    .getByRole("navigation", { name: "Navigation principale" })
    .getByRole("link", { name: "Citoyenneté" })
    .hover();
  await page.getByRole("link", { name: "Lutte contre la corruption", exact: true }).click();
  await expect(page).toHaveURL(/\/citoyennete\/corruption$/);
  await expect(page.getByText("Qu'est-ce que la corruption ?")).toBeVisible();
});

test("le menu du téléphone donne accès aux onglets", async ({ page }, info) => {
  test.skip(ordinateur(info.project.name), "menu repliable : téléphone");
  await ouvrir(page, "/");
  await page.getByRole("button", { name: "Ouvrir le menu" }).click();
  const menu = page.getByRole("dialog");
  await menu.getByRole("link", { name: "Examens & Concours" }).click();
  await expect(page).toHaveURL(/\/examens-concours$/);
});

test("les anciennes adresses redirigent vers les nouvelles", async ({ page }) => {
  for (const [ancienne, nouvelle] of [
    ["/mandal-sup", /\/orientation-bourses\/superieur$/],
    ["/education?niveau=3e", /\/education\/classe\/3e$/],
    ["/education?rubrique=general", /\/education\/general$/],
    ["/education/concours", /\/examens-concours\/concours$/],
    ["/demande-inscription", /\/demande-parrainage$/],
  ] as const) {
    await page.goto(ancienne);
    await expect(page).toHaveURL(nouvelle);
  }
});

test("une page de classe affiche son fil d'Ariane", async ({ page }) => {
  await ouvrir(page, "/education/classe/3e");
  const fil = page.getByRole("navigation", { name: "Fil d'Ariane" });
  await expect(fil).toContainText("Accueil");
  await expect(fil).toContainText("Académie Éducation");
  await expect(page.getByRole("heading", { level: 1, name: "3ème" })).toBeVisible();
});

test("la recherche de l'en-tête trouve une rubrique", async ({ page }, info) => {
  test.skip(!ordinateur(info.project.name), "recherche de l'en-tête : ordinateur");
  await ouvrir(page, "/");
  const recherche = page.getByRole("searchbox", { name: "Rechercher sur M'ANDAL" }).first();
  await recherche.fill("corruption");
  await page
    .getByRole("button", { name: /Lutte contre la corruption/ })
    .first()
    .click();
  await expect(page).toHaveURL(/\/citoyennete\/corruption$/);
});

test("une adresse inconnue affiche la page 404 en français", async ({ page }) => {
  const reponse = await page.goto("/cette-page-n-existe-pas");
  expect(reponse?.status()).toBe(404);
  await expect(page.getByText("Page introuvable")).toBeVisible();
});

test("aucune référence technique n'apparaît sur les images", async ({ page }) => {
  for (const chemin of ["/", "/education", "/citoyennete", "/culture", "/partenaires"]) {
    await page.goto(chemin);
    const texte = await page.locator("body").innerText();
    expect(texte).not.toMatch(/Photo\s*:|\.(jpe?g|png|webp)\b|IMG_\d+/i);
    // Chaque image a un texte alternatif (vide pour les images décoratives).
    const sansAlt = await page.locator("img:not([alt])").count();
    expect(sansAlt, `${chemin} : images sans attribut alt`).toBe(0);
  }
});

test("le lien d'évitement mène au contenu au clavier", async ({ page }, info) => {
  test.skip(!ordinateur(info.project.name), "navigation au clavier : ordinateur");
  await ouvrir(page, "/");
  await page.keyboard.press("Tab");
  const lien = page.getByRole("link", { name: "Aller au contenu" });
  await expect(lien).toBeFocused();
  await expect(lien).toBeVisible();
});

test("le plan du site et robots.txt excluent les espaces privés", async ({ request }) => {
  const sitemap = await (await request.get("/sitemap.xml")).text();
  expect(sitemap).toContain("/examens-concours/concours</loc>");
  expect(sitemap).not.toMatch(/\/(admin|etudiant|enseignant)\b/);
  const robots = await (await request.get("/robots.txt")).text();
  expect(robots).toContain("Disallow: /admin");
  expect(robots).toContain("Sitemap:");
});
