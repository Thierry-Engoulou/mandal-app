-- Annule 20270101110000_journal_questions.sql (supprime le journal des questions).
DROP TRIGGER IF EXISTS trg_limite_journal_questions ON public.journal_questions;
DROP FUNCTION IF EXISTS private.limite_journal_questions();
DROP TABLE IF EXISTS public.journal_questions;
