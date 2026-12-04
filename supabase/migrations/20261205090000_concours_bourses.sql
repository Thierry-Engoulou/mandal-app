-- Étape 4 : concours et bourses en base, avec source officielle et date de
-- vérification. Annulation : supabase/rollbacks/20261205090000_down.sql.
-- Les bourses déjà affichées sur le site (liste de src/lib/mandal-sup.ts) sont
-- reprises telles quelles, sans date de vérification (« à confirmer »).

CREATE TABLE IF NOT EXISTS public.opportunites (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  type text NOT NULL CHECK (type IN ('concours', 'bourse')),
  titre text NOT NULL CHECK (char_length(titre) BETWEEN 3 AND 200),
  organisme text CHECK (organisme IS NULL OR char_length(organisme) <= 200),
  pays text CHECK (pays IS NULL OR char_length(pays) <= 80),
  niveau text CHECK (niveau IS NULL OR char_length(niveau) <= 120),
  domaine text CHECK (domaine IS NULL OR char_length(domaine) <= 200),
  description text CHECK (description IS NULL OR char_length(description) <= 4000),
  criteres text CHECK (criteres IS NULL OR char_length(criteres) <= 4000),
  pieces text CHECK (pieces IS NULL OR char_length(pieces) <= 4000),
  date_limite date,
  date_epreuves date,
  lien_officiel text NOT NULL CHECK (lien_officiel ~ '^https://'),
  verifie_le date,
  publie boolean NOT NULL DEFAULT true,
  ajoute_par uuid REFERENCES auth.users(id) ON DELETE SET NULL DEFAULT auth.uid(),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (type, titre)
);

CREATE INDEX IF NOT EXISTS opportunites_type_idx ON public.opportunites (type, publie, date_limite);

DROP TRIGGER IF EXISTS trg_opportunites_updated ON public.opportunites;
CREATE TRIGGER trg_opportunites_updated BEFORE UPDATE ON public.opportunites
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

ALTER TABLE public.opportunites ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Opportunites publiques" ON public.opportunites;
CREATE POLICY "Opportunites publiques" ON public.opportunites FOR SELECT TO anon USING (publie);

DROP POLICY IF EXISTS "Opportunites lecture" ON public.opportunites;
CREATE POLICY "Opportunites lecture" ON public.opportunites FOR SELECT TO authenticated
  USING (publie OR private.is_super(auth.uid()));

DROP POLICY IF EXISTS "Opportunites gestion" ON public.opportunites;
CREATE POLICY "Opportunites gestion" ON public.opportunites FOR ALL TO authenticated
  USING (private.is_super(auth.uid())) WITH CHECK (private.is_super(auth.uid()));

GRANT SELECT ON public.opportunites TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.opportunites TO authenticated;

-- Reprise des bourses existantes (sans date de vérification).
INSERT INTO public.opportunites (type, titre, pays, lien_officiel) VALUES
  ('bourse', 'Campus France Cameroun (bourses du gouvernement français)', 'France', 'https://www.cameroun.campusfrance.org'),
  ('bourse', 'Bourses d''excellence Eiffel (master, doctorat)', 'France', 'https://www.campusfrance.org/fr/eiffel'),
  ('bourse', 'Australia Awards', 'Australie', 'https://www.dfat.gov.au/people-to-people/australia-awards'),
  ('bourse', 'Université du Luxembourg (bourses Guillaume Dupaix et autres aides)', 'Luxembourg', 'https://www.uni.lu'),
  ('bourse', 'ÉduCanada, bourses du gouvernement du Canada', 'Canada', 'https://www.educanada.ca/scholarships-bourses/index.aspx?lang=fra'),
  ('bourse', 'Bourses MAEC-AECID (coopération espagnole)', 'Espagne', 'https://www.aecid.gob.es'),
  ('bourse', 'DAAD, Office allemand d''échanges universitaires', 'Allemagne', 'https://www.daad.de'),
  ('bourse', 'Programme Fulbright (étudiants étrangers)', 'États-Unis', 'https://foreign.fulbrightonline.org'),
  ('bourse', 'EducationUSA (orientation officielle)', 'États-Unis', 'https://educationusa.state.gov'),
  ('bourse', 'ARES, bourses de coopération (Wallonie-Bruxelles)', 'Belgique', 'https://www.ares-ac.be'),
  ('bourse', 'VLIR-UOS, bourses (Flandre)', 'Belgique', 'https://www.vliruos.be'),
  ('bourse', 'Bourses Chevening', 'Royaume-Uni', 'https://www.chevening.org'),
  ('bourse', 'Commonwealth Scholarships', 'Royaume-Uni', 'https://cscuk.fcdo.gov.uk')
ON CONFLICT (type, titre) DO NOTHING;
