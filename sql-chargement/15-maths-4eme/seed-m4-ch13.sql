-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 13 : Les plans et les droites de l'espace
-- Module 12 : Solides de l'espace, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
DECLARE
  v_matiere_id uuid;
  v_classe_id uuid;
  v_etab_id uuid;
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_nb_etabs int;
  v_deja int;
BEGIN
  -- La matière, on ne la crée qu'une fois pour toutes.
  INSERT INTO public.matieres (nom) VALUES ('Mathématiques') ON CONFLICT (nom) DO NOTHING;
  SELECT id INTO v_matiere_id FROM public.matieres WHERE nom = 'Mathématiques';

  -- L'établissement, on le retrouve à partir des classes déjà en base.
  SELECT count(DISTINCT etablissement_id) INTO v_nb_etabs FROM public.classes;
  IF v_nb_etabs <> 1 THEN
    RAISE EXCEPTION 'Je ne sais pas à quel établissement rattacher cette classe : j''en trouve % dans la table des classes, et il m''en faudrait exactement un.', v_nb_etabs;
  END IF;
  SELECT etablissement_id INTO v_etab_id FROM public.classes LIMIT 1;

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 13;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les plans et les droites de l''espace', 13, 'Module 12 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 13 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 13 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Deux droites de l''espace', 1, 'texte', 'Dans le plan, deux droites sont soit parallèles, soit sécantes. Dans l''espace, un troisième cas apparaît, et c''est la nouveauté de ce chapitre.

Deux droites sont **coplanaires** lorsqu''il existe un plan qui les contient toutes les deux. Elles sont alors parallèles ou sécantes, comme dans le plan.

Deux droites sont **non coplanaires** lorsqu''aucun plan ne les contient toutes les deux. Elles ne se coupent pas et ne sont pas parallèles : elles passent l''une au-dessus de l''autre sans se rencontrer.

Le pavé droit est l''outil idéal pour visualiser tout cela. Prends un pavé $ABCDEFGH$, avec $ABCD$ la face du bas et $EFGH$ celle du haut.

Les droites $(AB)$ et $(CD)$ sont parallèles : elles sont dans la face du bas.

Les droites $(AB)$ et $(AD)$ sont sécantes en $A$.

Les droites $(AB)$ et $(CG)$ sont **non coplanaires** : aucun plan du pavé ne les contient ensemble.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est la position relative de $(AE)$ et $(BC)$ ?

*Correction.* La droite $(AE)$ est une arête verticale, la droite $(BC)$ une arête horizontale de la face du bas.

Elles ne se coupent pas : $A$ n''appartient pas à $(BC)$, et $E$ est au-dessus.

Elles ne sont pas parallèles : l''une est verticale, l''autre horizontale.

Comme deux droites coplanaires sont forcément parallèles ou sécantes, ces deux-là sont **non coplanaires**.

Méthode générale : si deux droites ne se coupent pas et ne sont pas parallèles, elles sont non coplanaires. Il n''y a pas d''autre possibilité.', NULL, 12),
    (v_chapitre_id, 'Simulation : les droites d''un pavé droit', 2, 'interactif', '{
  "widget": "droites-espace-pave",
  "consigne": "Choisis deux arêtes du pavé et vois leur position relative. Cherche toutes les paires non coplanaires."
}', NULL, 10),
    (v_chapitre_id, 'Droites et plans, plans entre eux', 3, 'texte', '**Une droite et un plan** peuvent se trouver dans trois situations.

Ils sont **sécants** : ils ont exactement un point commun, le point de percée.

Ils sont **parallèles** sans point commun : la droite passe à distance du plan.

La droite est **incluse** dans le plan : tous ses points lui appartiennent. On dit aussi qu''elle est contenue dans le plan.

**Deux plans** se trouvent dans deux situations seulement.

Ils sont **sécants** : leur intersection est une **droite**, jamais un point. C''est le point qui surprend le plus, mais il suffit de regarder deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne verticale.

Ils sont **parallèles** : strictement parallèles s''ils n''ont aucun point commun, ou confondus s''il s''agit du même plan.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est l''intersection des plans $(ABCD)$ et $(ABFE)$ ?

*Correction.* Le plan $(ABCD)$ est la face du bas, le plan $(ABFE)$ est une face verticale.

Ces deux plans ne sont pas parallèles, puisqu''ils se rencontrent.

Leur intersection n''est pas un point mais une **droite** : tous les points communs aux deux faces forment l''arête qu''elles partagent.

**L''intersection est la droite $(AB)$.**

Remarque : les plans $(ABCD)$ et $(EFGH)$, eux, sont **parallèles**, puisqu''il s''agit des deux faces opposées du pavé.', NULL, 12),
    (v_chapitre_id, 'Simulation : droites et plans de l''espace', 4, 'interactif', '{
  "widget": "positions-plans-espace",
  "consigne": "Sélectionne deux faces du pavé et vois leur intersection apparaître. Les faces opposées, elles, restent parallèles."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 13', 5, 'quiz', '{
  "titre": "Quiz du chapitre 13",
  "questions": [
    {
      "question": "Deux droites de l''espace qui ne se coupent pas et ne sont pas parallèles sont :",
      "choix": [
        "confondues",
        "non coplanaires",
        "perpendiculaires",
        "impossibles"
      ],
      "bonne": 1,
      "explication": "C''est le cas propre à l''espace : aucun plan ne les contient toutes les deux."
    },
    {
      "question": "L''intersection de deux plans sécants est :",
      "choix": [
        "un point",
        "une droite",
        "un plan",
        "vide"
      ],
      "bonne": 1,
      "explication": "Comme deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne."
    },
    {
      "question": "Dans un pavé droit ABCDEFGH, les plans (ABCD) et (EFGH) sont :",
      "choix": [
        "sécants",
        "parallèles",
        "perpendiculaires",
        "confondus"
      ],
      "bonne": 1,
      "explication": "Ce sont les deux faces opposées du pavé, donc des plans parallèles."
    },
    {
      "question": "Une droite peut être, par rapport à un plan :",
      "choix": [
        "seulement sécante ou parallèle",
        "sécante, parallèle, ou incluse dans le plan",
        "seulement incluse",
        "toujours perpendiculaire"
      ],
      "bonne": 1,
      "explication": "Trois cas, et le troisième consiste à ce que tous les points de la droite appartiennent au plan."
    },
    {
      "question": "Dans un pavé ABCDEFGH, les droites (AE) et (BC) sont :",
      "choix": [
        "parallèles",
        "sécantes",
        "non coplanaires",
        "confondues"
      ],
      "bonne": 2,
      "explication": "Elles ne se coupent pas et ne sont pas parallèles, donc aucun plan ne les contient ensemble."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 13, Les plans et les droites de l''espace.';
END $m4$;
