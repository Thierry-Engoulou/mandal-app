-- ---------------------------------------------------------------------------
-- M'Andal, nettoyage typographique des leçons
--
-- Ce script enlève les tirets cadratins et demi-cadratins du contenu des
-- leçons et de leurs titres, et les remplace par une ponctuation française
-- ordinaire : une parenthèse quand deux tirets encadrent une incise, une
-- virgule quand le tiret est seul.
--
-- Il ne touche pas aux titres des programmes ni à ceux des chapitres : ces
-- colonnes servent à retrouver les enregistrements, et les modifier casserait
-- les anciens scripts.
--
-- Il est relançable : une fois les tirets partis, il ne trouve plus rien à
-- faire et le dit.
-- ---------------------------------------------------------------------------
DO $nettoyage$
DECLARE
  v_avant int;
  v_apres int;
  v_titres int;
BEGIN
  SELECT count(*) INTO v_avant
  FROM public.concepts
  WHERE contenu_texte LIKE '%' || chr(8212) || '%'
     OR contenu_texte LIKE '%' || chr(8211) || '%';

  IF v_avant = 0 THEN
    RAISE NOTICE 'Aucune leçon ne contient de tiret cadratin. Il n''y a rien à nettoyer.';
  ELSE
    RAISE NOTICE 'Je trouve % leçons à nettoyer. Je commence.', v_avant;
  END IF;

  -- On ramène d'abord le demi-cadratin sur le cadratin, pour n'avoir qu'un cas.
  UPDATE public.concepts
  SET contenu_texte = replace(contenu_texte, chr(8211), chr(8212))
  WHERE contenu_texte LIKE '%' || chr(8211) || '%';

  -- Deux tirets qui encadrent une incise deviennent une parenthèse. On répète
  -- trois fois, pour les rares phrases qui en contiennent plusieurs paires.
  FOR v_apres IN 1..3 LOOP
    UPDATE public.concepts
    SET contenu_texte = regexp_replace(
          contenu_texte,
          ' ' || chr(8212) || ' ([^' || chr(8212) || E'\n]{1,160}) ' || chr(8212) || ' ',
          ' (\1) ',
          'g')
    WHERE contenu_texte LIKE '%' || chr(8212) || '%';
  END LOOP;

  -- Le tiret resté seul devient une virgule.
  UPDATE public.concepts
  SET contenu_texte = replace(contenu_texte, ' ' || chr(8212) || ' ', ', ')
  WHERE contenu_texte LIKE '%' || chr(8212) || '%';

  -- Un tiret collé à la ponctuation, ou en fin de ligne.
  UPDATE public.concepts
  SET contenu_texte = replace(replace(contenu_texte, ' ' || chr(8212), ','), chr(8212), '')
  WHERE contenu_texte LIKE '%' || chr(8212) || '%';

  -- Les doubles virgules que le remplacement a pu créer.
  UPDATE public.concepts
  SET contenu_texte = regexp_replace(contenu_texte, ',\s*,', ',', 'g')
  WHERE contenu_texte ~ ',\s*,';

  UPDATE public.concepts
  SET contenu_texte = regexp_replace(contenu_texte, ',\s*\)', ')', 'g')
  WHERE contenu_texte ~ ',\s*\)';

  -- Les titres des leçons, eux aussi.
  UPDATE public.concepts
  SET titre = replace(replace(replace(titre, ' ' || chr(8212) || ' ', ', '),
                              chr(8211), ''), chr(8212), '')
  WHERE titre LIKE '%' || chr(8212) || '%' OR titre LIKE '%' || chr(8211) || '%';
  GET DIAGNOSTICS v_titres = ROW_COUNT;

  SELECT count(*) INTO v_apres
  FROM public.concepts
  WHERE contenu_texte LIKE '%' || chr(8212) || '%'
     OR contenu_texte LIKE '%' || chr(8211) || '%';

  RAISE NOTICE 'Leçons nettoyées : %. Titres nettoyés : %. Il reste % leçon(s) avec un tiret.',
    v_avant - v_apres, v_titres, v_apres;
END $nettoyage$;
