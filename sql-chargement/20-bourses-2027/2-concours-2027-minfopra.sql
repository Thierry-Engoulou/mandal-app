-- Concours 2027 ouverts par le MINFOPRA (arrêtés du 30 décembre 2026),
-- vérifiés sur minfopra.gov.cm le 1er janvier 2027.
-- À exécuter dans Supabase > SQL Editor. Relançable sans doublon.

INSERT INTO public.opportunites
  (type, titre, organisme, pays, niveau, domaine, description, criteres, pieces, date_limite, date_epreuves, lien_officiel, verifie_le)
VALUES
  (
    'concours',
    'CAPESA : élèves Analystes Statisticiens (AS), session 2027',
    'MINFOPRA, Centre d''Appui aux Écoles de Statistique Africaines (CAPESA), ISSEA Yaoundé',
    'Cameroun',
    'Après le Bac scientifique (C, D, E, S)',
    'Statistique',
    'Arrêté n°000148/MINFOPRA du 30 décembre 2026 : 10 places. Épreuves écrites les 5 et 6 avril 2027 à Yaoundé (ISSEA), centre unique : mathématiques (2 compositions), ordre général, contraction de texte. Programme de la Terminale C. Un test de présélection peut être organisé si plus de 100 candidats s''inscrivent.',
    'Camerounais des deux sexes, nés après le 31 décembre 2004 (22 ans au plus en 2027), dispense d''âge de 5 ans pour les personnes handicapées titulaires de la carte d''invalidité. Être titulaire d''un Bac scientifique (C, D, E, S).',
    'Deux dossiers (un pour le CAPESA, un pour le MINFOPRA) : fiche d''inscription (timbrée pour le MINFOPRA), acte de naissance, diplôme et attestation de présentation de l''original certifiés de moins de 3 mois, photo 4x4, casier judiciaire bulletin n°3, certificat médical du secteur public, quittance de 20 000 FCFA (Express Union). Dépôt au MINFOPRA, Direction du Développement des Ressources Humaines de l''État, porte 405.',
    DATE '2027-01-29',
    DATE '2027-04-05',
    'https://www.minfopra.gov.cm/index.php/fr/publications/2419-les-concours-d-entree-au-capesa-et-a-l-iford-sont-ouverts',
    DATE '2027-01-01'
  ),
  (
    'concours',
    'CAPESA : élèves Ingénieurs Statisticiens Économistes (ISE), session 2027',
    'MINFOPRA, Centre d''Appui aux Écoles de Statistique Africaines (CAPESA), ISSEA Yaoundé',
    'Cameroun',
    'Licence (mathématiques ou sciences économiques)',
    'Statistique, économie',
    'Arrêté n°000146/MINFOPRA du 30 décembre 2026 : 10 places. Épreuves écrites les 7 et 8 avril 2027 à Yaoundé (ISSEA), centre unique. Deux options pour les candidats externes : mathématiques et économie.',
    'Candidats externes : nés après le 31 décembre 2000 (26 ans au plus en 2027), licence en mathématiques (option mathématiques) ou licence de sciences économiques (option économie). Candidats internes : Ingénieurs des Travaux Statistiques fonctionnaires, nés après le 31 décembre 1986, avec au moins 2 ans d''expérience au 1er janvier 2027. Dispense d''âge de 5 ans pour les personnes handicapées.',
    'Deux dossiers (CAPESA et MINFOPRA), pièces certifiées de moins de 3 mois, quittance de 20 000 FCFA (Express Union). Dépôt au MINFOPRA, porte 405.',
    DATE '2027-01-29',
    DATE '2027-04-07',
    'https://www.minfopra.gov.cm/index.php/fr/publications/2419-les-concours-d-entree-au-capesa-et-a-l-iford-sont-ouverts',
    DATE '2027-01-01'
  ),
  (
    'concours',
    'IFORD : 1re année de Master professionnel en démographie, session 2027',
    'MINFOPRA, Institut de Formation et de Recherche Démographiques (IFORD), Yaoundé',
    'Cameroun',
    'Licence',
    'Démographie',
    'Arrêté n°000149/MINFOPRA du 30 décembre 2026, année académique 2027-2028 : 5 places pour le type A et 5 places pour le type B. Épreuves écrites les 23 et 24 février 2027 à Yaoundé, centre unique.',
    'Camerounais de 17 à 31 ans au 1er janvier 2027 (nés entre le 01/01/1996 et le 01/01/2010), dispense d''âge de 5 ans pour les personnes handicapées. Type A : licence en démographie, géographie, sociologie ou anthropologie. Type B : licence en sciences économiques, statistique, mathématiques, informatique, ou diplôme d''Ingénieur des Travaux Statistiques.',
    'Deux dossiers (IFORD et MINFOPRA) : fiche d''inscription timbrée à 1 500 FCFA, acte de naissance, diplôme et attestation de présentation de l''original certifiés, photo 4x4, casier judiciaire bulletin n°3, certificat médical du secteur public de moins de 3 mois, quittance de 20 000 FCFA (Express Union). Dépôt au MINFOPRA, porte 405.',
    DATE '2027-01-25',
    DATE '2027-02-23',
    'https://www.minfopra.gov.cm/index.php/fr/publications/2419-les-concours-d-entree-au-capesa-et-a-l-iford-sont-ouverts',
    DATE '2027-01-01'
  )
ON CONFLICT (type, titre) DO UPDATE SET
  organisme = EXCLUDED.organisme,
  pays = EXCLUDED.pays,
  niveau = EXCLUDED.niveau,
  domaine = EXCLUDED.domaine,
  description = EXCLUDED.description,
  criteres = EXCLUDED.criteres,
  pieces = EXCLUDED.pieces,
  date_limite = EXCLUDED.date_limite,
  date_epreuves = EXCLUDED.date_epreuves,
  lien_officiel = EXCLUDED.lien_officiel,
  verifie_le = EXCLUDED.verifie_le,
  publie = true;

SELECT type, titre, date_limite, date_epreuves FROM public.opportunites WHERE type = 'concours' ORDER BY date_limite;
