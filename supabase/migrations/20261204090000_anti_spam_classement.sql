-- Étape 5 (sécurité) : limites d'envoi des formulaires publics et classement
-- avec consentement. Annulation : supabase/rollbacks/20261204090000_down.sql.
-- Aucune donnée existante n'est modifiée ni supprimée.

-- ---------------------------------------------------------------------------
-- 1. Limites d'envoi (anti-spam) : un même expéditeur ne peut pas inonder les
--    formulaires, et le volume total par minute est plafonné.
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION private.limite_messages_contact()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (SELECT count(*) FROM public.messages_contact
      WHERE created_at > now() - interval '10 minutes'
        AND ((NEW.email IS NOT NULL AND lower(email) = lower(NEW.email))
          OR (NEW.telephone IS NOT NULL AND telephone = NEW.telephone))) >= 3 THEN
    RAISE EXCEPTION 'Trop de messages envoyés : réessaie dans quelques minutes.';
  END IF;
  IF (SELECT count(*) FROM public.messages_contact
      WHERE created_at > now() - interval '1 minute') >= 20 THEN
    RAISE EXCEPTION 'Le service est très sollicité : réessaie dans une minute.';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_limite_messages_contact ON public.messages_contact;
CREATE TRIGGER trg_limite_messages_contact BEFORE INSERT ON public.messages_contact
  FOR EACH ROW EXECUTE FUNCTION private.limite_messages_contact();

CREATE OR REPLACE FUNCTION private.limite_abonnes_lettre()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (SELECT count(*) FROM public.abonnes_lettre
      WHERE created_at > now() - interval '1 minute') >= 30 THEN
    RAISE EXCEPTION 'Le service est très sollicité : réessaie dans une minute.';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_limite_abonnes_lettre ON public.abonnes_lettre;
CREATE TRIGGER trg_limite_abonnes_lettre BEFORE INSERT ON public.abonnes_lettre
  FOR EACH ROW EXECUTE FUNCTION private.limite_abonnes_lettre();

CREATE OR REPLACE FUNCTION private.limite_demandes_parrainage()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (SELECT count(*) FROM public.student_applications
      WHERE created_at > now() - interval '24 hours'
        AND lower(email) = lower(NEW.email)) >= 3 THEN
    RAISE EXCEPTION 'Une demande a déjà été envoyée avec cette adresse : l''équipe te recontactera.';
  END IF;
  IF (SELECT count(*) FROM public.student_applications
      WHERE created_at > now() - interval '1 minute') >= 10 THEN
    RAISE EXCEPTION 'Le service est très sollicité : réessaie dans une minute.';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_limite_demandes_parrainage ON public.student_applications;
CREATE TRIGGER trg_limite_demandes_parrainage BEFORE INSERT ON public.student_applications
  FOR EACH ROW EXECUTE FUNCTION private.limite_demandes_parrainage();

-- ---------------------------------------------------------------------------
-- 2. Classement avec consentement : un élève n'apparaît sous son nom que s'il
--    l'a choisi (désactivé par défaut). Les autres sont « Élève anonyme ».
-- ---------------------------------------------------------------------------
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS classement_visible boolean NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION public.classement_eleves(p_limite integer DEFAULT 50)
RETURNS TABLE (rang bigint, est_moi boolean, nom text, etablissement text, xp integer)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT
    row_number() OVER (ORDER BY p.xp_total DESC, p.created_at) AS rang,
    p.id = auth.uid() AS est_moi,
    CASE
      WHEN p.id = auth.uid() OR p.classement_visible
        THEN coalesce(nullif(trim(concat_ws(' ', p.prenom, p.nom)), ''), p.full_name, 'Élève')
      ELSE 'Élève anonyme'
    END AS nom,
    CASE WHEN p.id = auth.uid() OR p.classement_visible THEN e.nom ELSE NULL END AS etablissement,
    p.xp_total AS xp
  FROM public.profiles p
  LEFT JOIN public.etablissements e ON e.id = p.etablissement_id
  WHERE p.role = 'student'
  ORDER BY p.xp_total DESC, p.created_at
  LIMIT least(greatest(p_limite, 1), 100);
$$;

REVOKE ALL ON FUNCTION public.classement_eleves(integer) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.classement_eleves(integer) TO authenticated;
