-- Annule 20261221090000_fiche_inscrits_connexions.sql.
-- ATTENTION : supprime les fiches privées et le journal des connexions.
-- handle_new_user reste dans sa nouvelle version : sans la table profils_prives,
-- le bloc « fiche privée » échoue en silence (avertissement) et le compte est créé.
DROP TABLE IF EXISTS public.connexions;
DROP TABLE IF EXISTS public.profils_prives;
DROP FUNCTION IF EXISTS private.profils_prives_garde();
