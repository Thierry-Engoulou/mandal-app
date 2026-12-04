# Déploiement

## Site web (Vercel)

- Chaque fusion sur la branche `main` de GitHub déclenche un déploiement
  automatique sur Vercel (https://mandal-education.vercel.app).
- Chaque pull request reçoit une adresse d'aperçu, publiée par Vercel en
  commentaire de la pull request.
- Commande de build : `npm install --legacy-peer-deps && npm run build`
  (`vercel.json`, préréglage `NITRO_PRESET=vercel`).
- Variables d'environnement : publiques dans `.env` (voir `.env.example`), secrètes
  dans Vercel > Settings > Environment Variables (`SUPABASE_SERVICE_ROLE_KEY`,
  `GEMINI_API_KEY`).
- Revenir à une version précédente : Vercel > Deployments > choisir un
  déploiement > « Promote to Production ».

## Avant de fusionner

La CI GitHub (`.github/workflows/ci.yml`) doit être verte : typecheck, lint, tests,
build. Si la pull request contient une migration, l'exécuter dans Supabase après
la fusion (`docs/MIGRATIONS.md`).

## Lovable

Le dépôt est relié à Lovable : les commits de `main` apparaissent dans l'éditeur.
Ne jamais réécrire l'historique déjà publié (pas de force-push), sous peine de
perdre l'historique côté Lovable.

## Application Android

Le dossier `mobile/` contient une application Capacitor qui affiche le site en ligne.
Le workflow `.github/workflows/android.yml` construit l'APK et le teste sur un
émulateur ; l'APK est téléchargeable dans les artefacts du workflow. Une mise à jour
du site est visible dans l'application sans la republier.
