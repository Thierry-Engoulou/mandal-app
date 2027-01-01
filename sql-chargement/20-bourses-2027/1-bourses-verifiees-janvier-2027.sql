-- Bourses vérifiées sur les sites officiels le 1er janvier 2027.
-- À exécuter dans Supabase > SQL Editor. Relançable sans doublon.
-- Mandal IA les lit automatiquement dès qu'elles sont publiées.

INSERT INTO public.opportunites
  (type, titre, organisme, pays, niveau, domaine, description, criteres, date_limite, lien_officiel, verifie_le)
VALUES
  (
    'bourse',
    'Bourse conjointe Türkiye Bursları – Banque islamique de développement (2027)',
    'YTB (gouvernement turc) et Banque islamique de développement (BID)',
    'Turquie',
    'BTS/DUT (Associate), Licence, Master, Doctorat',
    'Domaines liés aux objectifs de développement durable (liste sur le site officiel)',
    'Bourse complète : allocation mensuelle, aide au logement, frais de scolarité, assurance maladie, une année de cours de turc et un billet d''avion aller-retour. Candidatures du 10 janvier au 20 février 2027, uniquement en ligne sur le site Türkiye Scholarships.',
    'Ouverte aux bons élèves et étudiants des pays membres de la BID et des communautés musulmanes. Vérifier la liste des pays et des filières sur le site officiel. Sur le formulaire, répondre « Yes » à la rubrique « Joint Scholarship Programs ».',
    DATE '2027-02-20',
    'https://www.turkiyeburslari.gov.tr/announcements/ytb-islamic-development-bank-isdb-joint-scholarship-program-2027-applicaiton-period-128',
    DATE '2027-01-01'
  ),
  (
    'bourse',
    'Türkiye Bursları, bourses du gouvernement turc',
    'YTB (gouvernement turc)',
    'Turquie',
    'Licence, Master, Doctorat',
    'Toutes disciplines',
    'Programme de bourses du gouvernement turc, candidatures en ligne et gratuites. Les dates de la session 2027 n''étaient pas encore publiées au 1er janvier 2027 : surveiller le calendrier officiel.',
    'Sélection au mérite, avec une forte importance donnée aux résultats scolaires.',
    NULL,
    'https://www.turkiyeburslari.gov.tr/',
    DATE '2027-01-01'
  )
ON CONFLICT (type, titre) DO UPDATE SET
  organisme = EXCLUDED.organisme,
  pays = EXCLUDED.pays,
  niveau = EXCLUDED.niveau,
  domaine = EXCLUDED.domaine,
  description = EXCLUDED.description,
  criteres = EXCLUDED.criteres,
  date_limite = EXCLUDED.date_limite,
  lien_officiel = EXCLUDED.lien_officiel,
  verifie_le = EXCLUDED.verifie_le,
  publie = true;

SELECT type, titre, date_limite, verifie_le FROM public.opportunites ORDER BY verifie_le DESC NULLS LAST, titre;
