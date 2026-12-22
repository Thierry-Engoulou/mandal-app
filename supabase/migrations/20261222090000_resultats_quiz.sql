-- Résultats des quiz des leçons : chaque tentative est notée automatiquement
-- (note sur 20) et conservée, pour suivre l'évolution de l'élève.
-- Lecture : l'élève (les siens), l'administration, et l'équipe pédagogique
-- de son établissement. Écriture : l'élève, pour lui-même uniquement.

CREATE TABLE IF NOT EXISTS public.resultats_quiz (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  eleve_id uuid NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  concept_id uuid NOT NULL REFERENCES public.concepts(id) ON DELETE CASCADE,
  bonnes integer NOT NULL CHECK (bonnes >= 0),
  total integer NOT NULL CHECK (total > 0 AND total <= 200),
  note_sur_20 numeric(4, 2) GENERATED ALWAYS AS (round(bonnes::numeric * 20 / total, 2)) STORED,
  reponses jsonb NOT NULL DEFAULT '[]'::jsonb,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT resultats_quiz_bonnes_max CHECK (bonnes <= total)
);

CREATE INDEX IF NOT EXISTS resultats_quiz_eleve_idx
  ON public.resultats_quiz (eleve_id, created_at DESC);
CREATE INDEX IF NOT EXISTS resultats_quiz_concept_idx
  ON public.resultats_quiz (concept_id);

ALTER TABLE public.resultats_quiz ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Eleve enregistre ses quiz" ON public.resultats_quiz;
CREATE POLICY "Eleve enregistre ses quiz" ON public.resultats_quiz
  FOR INSERT TO authenticated
  WITH CHECK (eleve_id = auth.uid());

DROP POLICY IF EXISTS "Lecture des resultats de quiz" ON public.resultats_quiz;
CREATE POLICY "Lecture des resultats de quiz" ON public.resultats_quiz
  FOR SELECT TO authenticated
  USING (
    eleve_id = auth.uid()
    OR private.is_super(auth.uid())
    OR EXISTS (
      SELECT 1 FROM public.profiles p
      WHERE p.id = resultats_quiz.eleve_id
        AND p.etablissement_id = private.etab(auth.uid())
        AND (private.is_teacher(auth.uid()) OR private.is_chef(auth.uid(), p.etablissement_id))
    )
  );

GRANT SELECT, INSERT ON public.resultats_quiz TO authenticated;

-- Demande à l'API de prendre en compte la nouvelle table tout de suite.
NOTIFY pgrst, 'reload schema';
