-- Journal des questions des utilisateurs (guide de l'accueil, Mandal IA, conseiller
-- d'orientation) : l'équipe M'ANDAL s'en sert pour enrichir la base (nouvelles
-- réponses du guide, fiches, cours). Annulation : supabase/rollbacks/20270101110000_down.sql.
-- Aucune donnée existante n'est modifiée ni supprimée.

CREATE TABLE IF NOT EXISTS public.journal_questions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  source text NOT NULL CHECK (source IN ('guide', 'mandal_ia', 'orientation')),
  question text NOT NULL CHECK (char_length(question) BETWEEN 1 AND 4000),
  reponse text CHECK (reponse IS NULL OR char_length(reponse) <= 20000),
  -- Réponses du guide affichées (identifiants), NULL si le guide n'avait rien.
  reponses_guide text CHECK (reponses_guide IS NULL OR char_length(reponses_guide) <= 300),
  -- true : dans la charte (éducation, orientation, site) ; false : refusée ; NULL : inconnu.
  dans_charte boolean,
  -- Compte de l'auteur (NULL pour un visiteur non connecté).
  user_id uuid REFERENCES auth.users(id) ON DELETE SET NULL DEFAULT auth.uid(),
  classe_id text CHECK (classe_id IS NULL OR char_length(classe_id) <= 60),
  page text CHECK (page IS NULL OR char_length(page) <= 300),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS journal_questions_created_at_idx
  ON public.journal_questions (created_at DESC);

ALTER TABLE public.journal_questions ENABLE ROW LEVEL SECURITY;

-- Tout le monde peut enregistrer une question, à son nom ou anonymement, jamais au
-- nom d'un autre. Personne ne peut la lire ni la modifier par l'API publique :
-- les administrateurs la consultent depuis le serveur (page Administration).
DROP POLICY IF EXISTS "Enregistrer une question" ON public.journal_questions;
CREATE POLICY "Enregistrer une question" ON public.journal_questions
  FOR INSERT TO anon, authenticated
  WITH CHECK (user_id IS NULL OR user_id = auth.uid());

GRANT INSERT ON public.journal_questions TO anon, authenticated;

-- Anti-spam : un même compte ou l'ensemble des visiteurs ne peuvent pas inonder le journal.
CREATE OR REPLACE FUNCTION private.limite_journal_questions()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.user_id IS NOT NULL AND (SELECT count(*) FROM public.journal_questions
      WHERE created_at > now() - interval '1 minute' AND user_id = NEW.user_id) >= 30 THEN
    RAISE EXCEPTION 'Trop de questions envoyées : réessaie dans une minute.';
  END IF;
  IF NEW.user_id IS NULL AND (SELECT count(*) FROM public.journal_questions
      WHERE created_at > now() - interval '1 minute' AND user_id IS NULL) >= 120 THEN
    RAISE EXCEPTION 'Le service est très sollicité : réessaie dans une minute.';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_limite_journal_questions ON public.journal_questions;
CREATE TRIGGER trg_limite_journal_questions BEFORE INSERT ON public.journal_questions
  FOR EACH ROW EXECUTE FUNCTION private.limite_journal_questions();
