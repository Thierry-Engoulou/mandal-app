-- Actualités (articles), ressources (bibliothèque de documents), abonnés à la
-- lettre d'information et messages du formulaire de contact.
-- Lecture publique des contenus publiés ; écriture réservée aux administrateurs.
-- Abonnés et messages : tout le monde peut en envoyer, seuls les
-- administrateurs peuvent les lire.

-- ---------------------------------------------------------------------------
-- Buckets (publics : images des articles, documents des ressources)
-- ---------------------------------------------------------------------------
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('actualites', 'actualites', true, 10485760,
        ARRAY['image/jpeg', 'image/png', 'image/webp'])
ON CONFLICT (id) DO NOTHING;

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('ressources', 'ressources', true, 31457280,
        ARRAY['application/pdf', 'image/jpeg', 'image/png', 'image/webp'])
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS "actualites ressources ajout" ON storage.objects;
CREATE POLICY "actualites ressources ajout" ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (bucket_id IN ('actualites', 'ressources') AND private.is_super(auth.uid()));

DROP POLICY IF EXISTS "actualites ressources suppression" ON storage.objects;
CREATE POLICY "actualites ressources suppression" ON storage.objects FOR DELETE TO authenticated
  USING (bucket_id IN ('actualites', 'ressources') AND private.is_super(auth.uid()));

-- ---------------------------------------------------------------------------
-- Articles
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.articles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titre text NOT NULL CHECK (char_length(titre) BETWEEN 3 AND 200),
  slug text NOT NULL UNIQUE CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  resume text CHECK (resume IS NULL OR char_length(resume) <= 400),
  contenu text NOT NULL DEFAULT '' CHECK (char_length(contenu) <= 50000),
  categorie text NOT NULL DEFAULT 'evenements'
    CHECK (categorie IN ('concours', 'resultats', 'evenements', 'programme')),
  image_chemin text,
  publie boolean NOT NULL DEFAULT false,
  publie_le timestamptz,
  auteur uuid REFERENCES auth.users(id) ON DELETE SET NULL DEFAULT auth.uid(),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS articles_publies_idx ON public.articles (publie, publie_le DESC);

DROP TRIGGER IF EXISTS trg_articles_updated ON public.articles;
CREATE TRIGGER trg_articles_updated BEFORE UPDATE ON public.articles
  FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

ALTER TABLE public.articles ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Articles publics" ON public.articles;
CREATE POLICY "Articles publics" ON public.articles FOR SELECT TO anon USING (publie);

DROP POLICY IF EXISTS "Articles lecture" ON public.articles;
CREATE POLICY "Articles lecture" ON public.articles FOR SELECT TO authenticated
  USING (publie OR private.is_super(auth.uid()));

DROP POLICY IF EXISTS "Articles gestion" ON public.articles;
CREATE POLICY "Articles gestion" ON public.articles FOR ALL TO authenticated
  USING (private.is_super(auth.uid())) WITH CHECK (private.is_super(auth.uid()));

GRANT SELECT ON public.articles TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.articles TO authenticated;

-- ---------------------------------------------------------------------------
-- Ressources
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ressources (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titre text NOT NULL CHECK (char_length(titre) BETWEEN 3 AND 200),
  description text CHECK (description IS NULL OR char_length(description) <= 1000),
  theme text NOT NULL CHECK (theme IN ('education', 'orientation', 'citoyennete', 'culture')),
  type_ressource text NOT NULL
    CHECK (type_ressource IN ('guide', 'fiche', 'texte_officiel', 'autre')),
  fichier_chemin text,
  lien_externe text CHECK (lien_externe IS NULL OR lien_externe ~ '^https://'),
  publie boolean NOT NULL DEFAULT true,
  ajoute_par uuid REFERENCES auth.users(id) ON DELETE SET NULL DEFAULT auth.uid(),
  created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (fichier_chemin IS NOT NULL OR lien_externe IS NOT NULL)
);

ALTER TABLE public.ressources ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Ressources publiques" ON public.ressources;
CREATE POLICY "Ressources publiques" ON public.ressources FOR SELECT TO anon USING (publie);

DROP POLICY IF EXISTS "Ressources lecture" ON public.ressources;
CREATE POLICY "Ressources lecture" ON public.ressources FOR SELECT TO authenticated
  USING (publie OR private.is_super(auth.uid()));

DROP POLICY IF EXISTS "Ressources gestion" ON public.ressources;
CREATE POLICY "Ressources gestion" ON public.ressources FOR ALL TO authenticated
  USING (private.is_super(auth.uid())) WITH CHECK (private.is_super(auth.uid()));

GRANT SELECT ON public.ressources TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.ressources TO authenticated;

-- ---------------------------------------------------------------------------
-- Lettre d'information
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.abonnes_lettre (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text CHECK (email IS NULL OR (char_length(email) <= 200 AND email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$')),
  whatsapp text CHECK (whatsapp IS NULL OR whatsapp ~ '^\+?[0-9 ]{8,20}$'),
  created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (email IS NOT NULL OR whatsapp IS NOT NULL)
);

CREATE UNIQUE INDEX IF NOT EXISTS abonnes_lettre_email_idx
  ON public.abonnes_lettre (lower(email)) WHERE email IS NOT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS abonnes_lettre_whatsapp_idx
  ON public.abonnes_lettre (whatsapp) WHERE whatsapp IS NOT NULL;

ALTER TABLE public.abonnes_lettre ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Abonnement" ON public.abonnes_lettre;
CREATE POLICY "Abonnement" ON public.abonnes_lettre FOR INSERT TO anon, authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Abonnes admin" ON public.abonnes_lettre;
CREATE POLICY "Abonnes admin" ON public.abonnes_lettre FOR ALL TO authenticated
  USING (private.is_super(auth.uid())) WITH CHECK (private.is_super(auth.uid()));

GRANT INSERT ON public.abonnes_lettre TO anon;
GRANT SELECT, INSERT, DELETE ON public.abonnes_lettre TO authenticated;

-- ---------------------------------------------------------------------------
-- Messages de contact
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.messages_contact (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nom text NOT NULL CHECK (char_length(nom) BETWEEN 2 AND 120),
  email text CHECK (email IS NULL OR char_length(email) <= 200),
  telephone text CHECK (telephone IS NULL OR char_length(telephone) <= 30),
  sujet text NOT NULL CHECK (char_length(sujet) BETWEEN 2 AND 200),
  message text NOT NULL CHECK (char_length(message) BETWEEN 5 AND 5000),
  traite boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (email IS NOT NULL OR telephone IS NOT NULL)
);

ALTER TABLE public.messages_contact ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Envoi de message" ON public.messages_contact;
CREATE POLICY "Envoi de message" ON public.messages_contact FOR INSERT TO anon, authenticated
  WITH CHECK (traite = false);

DROP POLICY IF EXISTS "Messages admin" ON public.messages_contact;
CREATE POLICY "Messages admin" ON public.messages_contact FOR ALL TO authenticated
  USING (private.is_super(auth.uid())) WITH CHECK (private.is_super(auth.uid()));

GRANT INSERT ON public.messages_contact TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.messages_contact TO authenticated;
