-- Fiche complète des inscrits et journal des connexions.
--
-- 1. profils_prives : sexe, date de naissance, téléphone, localité, statut déclaré
--    (élève, étudiant, enseignant, parent) et établissement fréquenté.
--    Table séparée de profiles : ces données ne sont lisibles que par la personne
--    elle-même et par les administrateurs (profiles est lu par d'autres comptes :
--    enseignants, classement, messagerie).
-- 2. connexions : ville (déduite de l'adresse IP par Vercel) et appareil de chaque
--    connexion. Écrite uniquement par le serveur, lue uniquement par les
--    administrateurs. Conservée 180 jours.
-- 3. handle_new_user : enregistre la fiche transmise à l'inscription par e-mail.

-- ---------------------------------------------------------------------------
-- 1. Fiche privée
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.profils_prives (
  id uuid PRIMARY KEY REFERENCES auth.users (id) ON DELETE CASCADE,
  sexe text CHECK (sexe IN ('F', 'M')),
  date_naissance date CHECK (date_naissance >= DATE '1900-01-01'),
  telephone text CHECK (char_length(telephone) <= 20),
  localite text CHECK (char_length(localite) <= 120),
  statut text CHECK (statut IN ('eleve', 'etudiant', 'enseignant', 'parent')),
  etablissement_nom text CHECK (char_length(etablissement_nom) <= 160),
  updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.profils_prives ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS profils_prives_lecture ON public.profils_prives;
CREATE POLICY profils_prives_lecture ON public.profils_prives
  FOR SELECT TO authenticated
  USING (id = auth.uid() OR private.is_super(auth.uid()));

DROP POLICY IF EXISTS profils_prives_creation ON public.profils_prives;
CREATE POLICY profils_prives_creation ON public.profils_prives
  FOR INSERT TO authenticated
  WITH CHECK (id = auth.uid());

DROP POLICY IF EXISTS profils_prives_modification ON public.profils_prives;
CREATE POLICY profils_prives_modification ON public.profils_prives
  FOR UPDATE TO authenticated
  USING (id = auth.uid())
  WITH CHECK (id = auth.uid());

GRANT SELECT, INSERT, UPDATE ON public.profils_prives TO authenticated;

-- Date de naissance dans le futur refusée ; updated_at tenu à jour.
CREATE OR REPLACE FUNCTION private.profils_prives_garde()
RETURNS trigger LANGUAGE plpgsql SET search_path = public AS $$
BEGIN
  IF NEW.date_naissance IS NOT NULL AND NEW.date_naissance > current_date THEN
    RAISE EXCEPTION 'Date de naissance invalide.';
  END IF;
  NEW.telephone := nullif(btrim(NEW.telephone), '');
  NEW.localite := nullif(btrim(NEW.localite), '');
  NEW.etablissement_nom := nullif(btrim(NEW.etablissement_nom), '');
  NEW.updated_at := now();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS profils_prives_garde ON public.profils_prives;
CREATE TRIGGER profils_prives_garde
  BEFORE INSERT OR UPDATE ON public.profils_prives
  FOR EACH ROW EXECUTE FUNCTION private.profils_prives_garde();

-- ---------------------------------------------------------------------------
-- 2. Journal des connexions
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.connexions (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id uuid NOT NULL REFERENCES auth.users (id) ON DELETE CASCADE,
  ville text,
  region text,
  pays text,
  appareil text,
  systeme text,
  navigateur text,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS connexions_user_date_idx ON public.connexions (user_id, created_at DESC);

ALTER TABLE public.connexions ENABLE ROW LEVEL SECURITY;

-- Aucune écriture depuis le navigateur : le serveur écrit avec la clé de service.
DROP POLICY IF EXISTS connexions_lecture_admin ON public.connexions;
CREATE POLICY connexions_lecture_admin ON public.connexions
  FOR SELECT TO authenticated
  USING (private.is_super(auth.uid()));

GRANT SELECT ON public.connexions TO authenticated;

-- ---------------------------------------------------------------------------
-- 3. Inscription : la fiche transmise par le formulaire est enregistrée
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  meta jsonb := coalesce(NEW.raw_user_meta_data, '{}'::jsonb);
  meta_role app_role;
  meta_classe uuid;
  classe_etab uuid;
BEGIN
  -- Seuls les rôles "student" et "teacher" peuvent être choisis à l'inscription.
  meta_role := CASE
    WHEN meta ->> 'role' = 'teacher' THEN 'teacher'::app_role
    ELSE 'student'::app_role
  END;

  IF meta_role = 'student' THEN
    BEGIN
      meta_classe := (meta ->> 'classe_id')::uuid;
    EXCEPTION WHEN others THEN
      meta_classe := NULL;
    END;
    IF meta_classe IS NOT NULL THEN
      SELECT etablissement_id INTO classe_etab FROM public.classes WHERE id = meta_classe;
      IF classe_etab IS NULL THEN
        meta_classe := NULL;
      END IF;
    END IF;
  END IF;

  INSERT INTO public.profiles (id, role, full_name, nom, prenom, avatar_url, etablissement_id, statut_validation)
  VALUES (
    NEW.id,
    meta_role,
    COALESCE(meta ->> 'full_name', meta ->> 'name', split_part(NEW.email, '@', 1)),
    COALESCE(meta ->> 'nom', meta ->> 'family_name'),
    COALESCE(meta ->> 'prenom', meta ->> 'given_name'),
    COALESCE(meta ->> 'avatar_url', meta ->> 'picture'),
    classe_etab,
    CASE WHEN meta_role = 'teacher' THEN 'en_attente'::validation_statut ELSE 'approuve'::validation_statut END
  )
  ON CONFLICT (id) DO NOTHING;

  IF meta_classe IS NOT NULL THEN
    INSERT INTO public.class_membres (class_id, eleve_id)
    VALUES (meta_classe, NEW.id)
    ON CONFLICT (class_id, eleve_id) DO NOTHING;
  END IF;

  -- Fiche privée : une valeur invalide ne doit jamais bloquer la création du compte.
  IF meta ? 'statut' THEN
    BEGIN
      INSERT INTO public.profils_prives (id, sexe, date_naissance, telephone, localite, statut, etablissement_nom)
      VALUES (
        NEW.id,
        nullif(meta ->> 'sexe', ''),
        nullif(meta ->> 'date_naissance', '')::date,
        meta ->> 'telephone',
        meta ->> 'localite',
        nullif(meta ->> 'statut', ''),
        meta ->> 'etablissement_nom'
      )
      ON CONFLICT (id) DO NOTHING;
    EXCEPTION WHEN others THEN
      RAISE WARNING 'Fiche privée non enregistrée pour % : %', NEW.id, SQLERRM;
    END;
  END IF;

  RETURN NEW;
END;
$$;
REVOKE EXECUTE ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;

-- ---------------------------------------------------------------------------
-- 4. Reprise : fiches saisies avant l'exécution de ce script
-- ---------------------------------------------------------------------------
-- Le site garde aussi la fiche dans les métadonnées du compte ; on la recopie
-- ici. Une ligne invalide est ignorée sans bloquer les autres. Ré-exécutable.
DO $$
DECLARE
  u record;
  m jsonb;
BEGIN
  FOR u IN SELECT id, raw_user_meta_data FROM auth.users WHERE raw_user_meta_data ? 'statut' LOOP
    m := u.raw_user_meta_data;
    BEGIN
      INSERT INTO public.profils_prives
        (id, sexe, date_naissance, telephone, localite, statut, etablissement_nom)
      VALUES (
        u.id,
        CASE WHEN m->>'sexe' IN ('F', 'M') THEN m->>'sexe' END,
        NULLIF(m->>'date_naissance', '')::date,
        NULLIF(m->>'telephone', ''),
        NULLIF(m->>'localite', ''),
        CASE WHEN m->>'statut' IN ('eleve', 'etudiant', 'enseignant', 'parent') THEN m->>'statut' END,
        NULLIF(m->>'etablissement_nom', '')
      )
      ON CONFLICT (id) DO NOTHING;
    EXCEPTION WHEN others THEN
      RAISE WARNING 'Fiche non reprise pour % : %', u.id, SQLERRM;
    END;
  END LOOP;
END;
$$;

-- Demande à l'API de prendre en compte les nouvelles tables tout de suite.
NOTIFY pgrst, 'reload schema';
