-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 5 : La proportionnalité
-- Module 18 : Organisation et gestion des données, 3 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2a$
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

  -- La classe de 2nde A : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde A' OR nom ILIKE '2%A' OR nom ILIKE 'Seconde A%')
  ORDER BY (nom = '2nde A') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde A', '2nde A', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde A n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde A', 'Mathématiques — 2nde A');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde A', 'Programme officiel de mathématiques, classe de 2nde A (MINESEC, Cameroun), 2 modules, 7 chapitres, 90 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde A : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité', 5, 'Module 18 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 5 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 5 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître et modéliser une proportionnalité', 1, 'texte', 'Une situation est proportionnelle lorsqu''on passe d''une grandeur à l''autre en multipliant toujours par le même nombre, le **coefficient de proportionnalité**.

Le test reste le même qu''au collège : tous les quotients d''une ligne par l''autre doivent être égaux.

Cinq familles de problèmes relèvent de la proportionnalité, et il faut les reconnaître.

**Les partages proportionnels.** Répartir une somme proportionnellement à des parts.

**Les pourcentages.** Appliquer un taux, calculer une remise, une hausse.

**Les taux de variation.** Mesurer une évolution en pourcentage.

**Les échelles.** Passer du plan au terrain et retour.

**Les vitesses, débits et masses volumiques.** Une grandeur rapportée à une autre.

Le **taux de variation** mérite une formule. Si une quantité passe de $V_1$ à $V_2$ :

$$t = \frac{V_2 - V_1}{V_1} \times 100$$

Un taux positif est une hausse, un taux négatif une baisse.

**Exercice corrigé**

Un commerçant de Garoua partage un bénéfice de 180 000 F entre trois associés, proportionnellement à leurs apports de 200 000 F, 300 000 F et 400 000 F. Combien reçoit chacun ?

*Correction.* Le total des apports vaut $200 + 300 + 400 = 900$ milliers de francs.

Le coefficient de proportionnalité est :

$$k = \frac{180\,000}{900\,000} = 0{,}2$$

Chaque associé reçoit son apport multiplié par 0,2 :

Premier : $200\,000 \times 0{,}2 = 40\,000$ F.

Deuxième : $300\,000 \times 0{,}2 = 60\,000$ F.

Troisième : $400\,000 \times 0{,}2 = 80\,000$ F.

Contrôle : $40\,000 + 60\,000 + 80\,000 = 180\,000$ F. Le total est bien respecté.', NULL, 12),
    (v_chapitre_id, 'Simulation : partages, pourcentages et taux', 2, 'interactif', '{
  "widget": "proportionnalite-situations-2a",
  "consigne": "Choisis la situation, règle les données, et vois le coefficient commun apparaître. Le taux de variation se calcule au passage."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 3, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Le taux de variation d''une quantité passant de $V_1$ à $V_2$ vaut :",
      "choix": [
        "$\\dfrac{V_2 - V_1}{V_1} \\times 100$",
        "$\\dfrac{V_1 - V_2}{V_2} \\times 100$",
        "$V_2 - V_1$",
        "$\\dfrac{V_2}{V_1}$"
      ],
      "bonne": 0,
      "explication": "On rapporte la variation à la valeur de départ, puis on exprime en pourcentage."
    },
    {
      "question": "Un bénéfice de 180 000 F partagé proportionnellement à des apports de 200 000, 300 000 et 400 000 F donne au premier :",
      "choix": [
        "60 000 F",
        "40 000 F",
        "80 000 F",
        "20 000 F"
      ],
      "bonne": 1,
      "explication": "Le coefficient vaut 180 000 ÷ 900 000 = 0,2, et 200 000 × 0,2 = 40 000 F."
    },
    {
      "question": "Comment reconnaît-on une situation de proportionnalité ?",
      "choix": [
        "les nombres augmentent",
        "tous les quotients d''une ligne par l''autre sont égaux",
        "les nombres sont entiers",
        "il y a deux lignes"
      ],
      "bonne": 1,
      "explication": "Un coefficient unique entre les deux grandeurs est le seul test fiable."
    },
    {
      "question": "Une vitesse moyenne est :",
      "choix": [
        "une somme",
        "un coefficient de proportionnalité entre distance et durée",
        "une différence",
        "un pourcentage"
      ],
      "bonne": 1,
      "explication": "C''est la distance rapportée à la durée, donc un coefficient de proportionnalité."
    },
    {
      "question": "Un taux de variation négatif signifie :",
      "choix": [
        "une hausse",
        "une baisse",
        "aucune variation",
        "une erreur de calcul"
      ],
      "bonne": 1,
      "explication": "La valeur d''arrivée est inférieure à celle de départ."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '3 leçons ajoutées au chapitre 5, La proportionnalité.';
END $s2a$;
