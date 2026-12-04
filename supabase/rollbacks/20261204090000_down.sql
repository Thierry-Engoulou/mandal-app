-- Annulation de la migration 20261204090000_anti_spam_classement.sql.
-- À exécuter dans l'éditeur SQL Supabase seulement si l'on veut revenir en arrière.
-- La colonne classement_visible est supprimée : les choix des élèves sont perdus.
DROP FUNCTION IF EXISTS public.classement_eleves(integer);
ALTER TABLE public.profiles DROP COLUMN IF EXISTS classement_visible;
DROP TRIGGER IF EXISTS trg_limite_demandes_parrainage ON public.student_applications;
DROP FUNCTION IF EXISTS private.limite_demandes_parrainage();
DROP TRIGGER IF EXISTS trg_limite_abonnes_lettre ON public.abonnes_lettre;
DROP FUNCTION IF EXISTS private.limite_abonnes_lettre();
DROP TRIGGER IF EXISTS trg_limite_messages_contact ON public.messages_contact;
DROP FUNCTION IF EXISTS private.limite_messages_contact();
