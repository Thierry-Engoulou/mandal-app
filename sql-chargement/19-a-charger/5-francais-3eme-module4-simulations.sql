-- ---------------------------------------------------------------------------
-- M'Andal, Français de 3ème, module 4 : les 25 simulations
--
-- Les huit chapitres du module 4 sont déjà en base avec leurs leçons de
-- texte, leurs figures et leurs quiz. Il leur manquait les simulations, qui
-- attendaient que leurs composants React soient réécrits. C'est fait, et ce
-- script vient les poser à la place qui leur était réservée.
--
-- La garde est posée leçon par leçon, et non chapitre par chapitre. Les
-- chapitres ayant déjà du contenu, une garde au niveau du chapitre
-- bloquerait tout le script. Ici chaque leçon regarde si son titre existe
-- déjà, et ne s'écrit que s'il manque.
--
-- Vous pouvez donc le lancer autant de fois que vous voulez : la deuxième
-- fois, il n'ajoute rien et vous le dit.
--
-- Si un chapitre manque en base, le script ne s'arrête pas pour autant. Il
-- vous signale lequel et continue avec les autres.
-- ---------------------------------------------------------------------------
DO $fr3comp$
DECLARE
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_existe int;
  v_combien int;
  v_posees int := 0;
BEGIN
  -- Le programme a été renommé en cours de route : il s'appelle aujourd'hui
  -- « Français, 3ème » mais s'écrivait autrefois avec un tiret long. On accepte les deux,
  -- faute de quoi on risquerait d'en créer un second.
  SELECT count(*) INTO v_combien FROM public.programmes p
  WHERE p.titre IN ('Français, 3ème', 'Français — 3ème');

  IF v_combien = 0 THEN
    RAISE EXCEPTION 'Je ne retrouve pas le programme de Français de 3ème. Lancez d''abord les scripts du module 4, dans le dossier 11-francais-3eme-module4.';
  END IF;

  -- Deux programmes portant les deux orthographes, ce serait le signe que le
  -- renommage a laissé un doublon derrière lui. Mieux vaut s'arrêter que de
  -- poser les leçons dans le mauvais.
  IF v_combien > 1 THEN
    RAISE EXCEPTION 'Attention : je trouve % programmes de Français de 3ème en base, sous les deux orthographes. Il faut fusionner les doublons avant de charger quoi que ce soit, sinon les leçons iront dans le mauvais.', v_combien;
  END IF;

  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Français, 3ème', 'Français — 3ème');

  -- =====================================================================
  -- Chapitre 25 : Les niveaux de langue
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 25;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 25 est introuvable. Lancez d''abord seed-fr3-ch25.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : trier par niveau de langue
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : trier par niveau de langue';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : trier par niveau de langue', 3, 'interactif', '{
  "widget": "trier-niveaux-langue",
  "consigne": "Neuf phrases disent trois choses, chacune de trois façons. Range chaque phrase dans son niveau, et compare les trios."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : le niveau que la situation demande
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : le niveau que la situation demande';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : le niveau que la situation demande', 5, 'interactif', '{
  "widget": "niveau-selon-situation",
  "consigne": "Cinq situations de la vie scolaire. Choisis le niveau qui convient, et vois pourquoi le plus élevé n''est pas toujours le bon."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : faire monter ou descendre une phrase
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : faire monter ou descendre une phrase';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : faire monter ou descendre une phrase', 7, 'interactif', '{
  "widget": "traduire-niveau-langue",
  "consigne": "Change le niveau d''une phrase sans toucher à son sens. Tu n''écris que le mot demandé, la simulation corrige et explique."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 26 : Les figures de style
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 26;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 26 est introuvable. Lancez d''abord seed-fr3-ch26.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : les quatre familles de figures
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : les quatre familles de figures';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : les quatre familles de figures', 3, 'interactif', '{
  "widget": "familles-figures",
  "consigne": "Douze figures de style à ranger dans leur famille. Si tu hésites, lis l''aide de la famille avant de choisir."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : nommer la figure
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : nommer la figure';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : nommer la figure', 5, 'interactif', '{
  "widget": "nommer-la-figure",
  "consigne": "Huit phrases, huit figures à reconnaître. La simulation insiste sur les deux confusions qui reviennent toujours."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : le moule de réponse en quatre mouvements
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : le moule de réponse en quatre mouvements';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : le moule de réponse en quatre mouvements', 7, 'interactif', '{
  "widget": "effet-de-la-figure",
  "consigne": "Remets dans l''ordre les quatre mouvements d''une bonne réponse. C''est le moule qui sert pour toutes les figures."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 27 : L''accord du participe passé des verbes pronominaux
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 27;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 27 est introuvable. Lancez d''abord seed-fr3-ch27.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : les quatre sortes de pronominaux
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : les quatre sortes de pronominaux';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : les quatre sortes de pronominaux', 3, 'interactif', '{
  "widget": "sortes-pronominaux",
  "consigne": "Range neuf phrases selon la sorte de verbe pronominal. Ce tri n''est pas décoratif, c''est lui qui commande l''accord."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : le test qui décide, COD ou COI
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : le test qui décide, COD ou COI';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : le test qui décide, COD ou COI', 5, 'interactif', '{
  "widget": "test-cod-coi",
  "consigne": "Suis le test en cinq étapes sur deux phrases qui ne diffèrent que par deux mots, et vois l''accord changer."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : accorder le participe passé
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : accorder le participe passé';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : accorder le participe passé', 7, 'interactif', '{
  "widget": "accorder-pronominal",
  "consigne": "Dix phrases rangées par paires. Compare chaque paire avant de répondre, c''est là que tout se joue."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 28 : Le mode impératif
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 28;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 28 est introuvable. Lancez d''abord seed-fr3-ch28.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : fabriquer l'impératif
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : fabriquer l''impératif';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : fabriquer l''impératif', 3, 'interactif', '{
  "widget": "former-imperatif",
  "consigne": "Huit verbes à mettre à l''impératif. Le s qui tombe, le s qui revient devant y et en, et les quatre irréguliers."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : la place des pronoms
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : la place des pronoms';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : la place des pronoms', 5, 'interactif', '{
  "widget": "pronoms-imperatif",
  "consigne": "Six questions sur les pronoms compléments. Tout se joue entre la forme affirmative et la forme négative."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : passer un ordre à la forme négative
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : passer un ordre à la forme négative';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : passer un ordre à la forme négative', 7, 'interactif', '{
  "widget": "imperatif-negatif",
  "consigne": "Cinq ordres à retourner. Écris la phrase entière, la simulation te dit précisément ce qui a bougé."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 8 : Simulation : ce que l'impératif veut dire
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : ce que l''impératif veut dire';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : ce que l''impératif veut dire', 8, 'interactif', '{
  "widget": "valeurs-imperatif",
  "consigne": "Ordre, conseil, interdiction ou prière. Range huit phrases selon ce qu''elles font vraiment, pas selon leur forme."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 29 : La formation des mots
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 29;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 29 est introuvable. Lancez d''abord seed-fr3-ch29.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : les trois façons de fabriquer un mot
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : les trois façons de fabriquer un mot';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : les trois façons de fabriquer un mot', 3, 'interactif', '{
  "widget": "fabriquer-un-mot",
  "consigne": "Dérivation, composition, emprunt. Neuf mots à ranger, et un test simple pour ne plus confondre les deux premiers."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : les racines savantes de la santé
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : les racines savantes de la santé';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : les racines savantes de la santé', 5, 'interactif', '{
  "widget": "racines-sante",
  "consigne": "Six mots médicaux à décoder sans dictionnaire. Tu n''as pas besoin de les connaître, seulement de les découper."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : vraies et fausses familles
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : vraies et fausses familles';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : vraies et fausses familles', 7, 'interactif', '{
  "widget": "familles-de-mots",
  "consigne": "Huit paires de mots qui se ressemblent. Dis lesquelles sont de la même famille, et méfie-toi de ton œil."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 30 : Lecture méthodique : le texte explicatif et injonctif
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 30;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 30 est introuvable. Lancez d''abord seed-fr3-ch30.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : explicatif ou injonctif
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : explicatif ou injonctif';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : explicatif ou injonctif', 3, 'interactif', '{
  "widget": "explicatif-ou-injonctif",
  "consigne": "Huit extraits d''une même brochure de santé. Range chacun dans son type, et regarde comment les deux s''alternent."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : nommer les procédés d'explication
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : nommer les procédés d''explication';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : nommer les procédés d''explication', 5, 'interactif', '{
  "widget": "procedes-explicatifs",
  "consigne": "Six phrases, six procédés. Repère le connecteur avant de nommer, c''est lui qui donne la réponse."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : la méthode, dans l'ordre
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : la méthode, dans l''ordre';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : la méthode, dans l''ordre', 7, 'interactif', '{
  "widget": "methode-etude-texte",
  "consigne": "Remets dans l''ordre les six gestes de la lecture méthodique, tels qu''ils se font le jour de l''examen."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 31 : Introduire et conclure une argumentation, raconter pour argumenter
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 31;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 31 est introuvable. Lancez d''abord seed-fr3-ch31.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : monter une introduction
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : monter une introduction';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : monter une introduction', 3, 'interactif', '{
  "widget": "monter-introduction",
  "consigne": "Les trois morceaux d''une introduction, mélangés. Remets-les dans l''ordre, et vois ce qu''une bonne amorce remplace."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : monter une conclusion
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : monter une conclusion';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : monter une conclusion', 5, 'interactif', '{
  "widget": "monter-conclusion",
  "consigne": "Bilan, réponse, ouverture. Même travail sur la conclusion du même devoir, avec les deux fautes qui reviennent."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : raconter pour argumenter
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : raconter pour argumenter';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : raconter pour argumenter', 7, 'interactif', '{
  "widget": "recit-qui-argumente",
  "consigne": "Quatre questions sur le récit qui sert une thèse. Longueur, temps, et la phrase que tout le monde oublie."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- =====================================================================
  -- Chapitre 32 : Commenter une image et introduire une citation à l''oral
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = 32;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre 32 est introuvable. Lancez d''abord seed-fr3-ch32.sql, puis revenez ici.';
  ELSE
  -- Ordre 3 : Simulation : commenter une image en quatre étapes
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : commenter une image en quatre étapes';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : commenter une image en quatre étapes', 3, 'interactif', '{
  "widget": "lire-une-image",
  "consigne": "Huit phrases d''un commentaire d''affiche. Range chacune dans son étape, et vois pourquoi l''ordre compte autant."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 5 : Simulation : introduire une citation
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : introduire une citation';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : introduire une citation', 5, 'interactif', '{
  "widget": "introduire-citation",
  "consigne": "Quatre questions sur l''art de citer, à l''écrit comme à l''oral. Le quatrième temps est celui qui rapporte."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;

  -- Ordre 7 : Simulation : tenir une minute devant un jury
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = 'Simulation : tenir une minute devant un jury';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, 'Simulation : tenir une minute devant un jury', 7, 'interactif', '{
  "widget": "minute-devant-jury",
  "consigne": "Cinq moments, soixante secondes. Remets-les dans l''ordre et note le temps donné à chacun."
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
  END IF;

  -- ---------------------------------------------------------------------
  -- Le mot de la fin
  -- ---------------------------------------------------------------------
  IF v_posees = 0 THEN
    RAISE NOTICE 'Rien à faire : les 25 simulations étaient déjà en place. Le script n''a rien ajouté.';
  ELSE
    RAISE NOTICE 'C''est fait : % simulations posées sur les 25 attendues.', v_posees;
  END IF;
END $fr3comp$;

