-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 3 : Les fonctions numériques d'une variable réelle
-- Module 17 : Relations et opérations fondamentales dans l'ensemble des nombres réels, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2c$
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

  -- La classe de 2nde C : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde C' OR nom ILIKE '2%C' OR nom ILIKE 'Seconde C%')
  ORDER BY (nom = '2nde C') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde C', '2nde C', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde C n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde C', 'Mathématiques — 2nde C');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde C', 'Programme officiel de mathématiques, classe de 2nde C (MINESEC, Cameroun), 4 modules, 12 chapitres, 150 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde C : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 3;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les fonctions numériques d''une variable réelle', 3, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 3 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 3 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Généralités sur les fonctions', 1, 'texte', 'Une fonction $f$ est définie par son **ensemble de définition** $D_f$ et par la règle qui associe à chaque $x$ son image $f(x)$.

Deux fonctions sont **égales sur un intervalle** si elles ont le même ensemble de définition et les mêmes images en tout point. Attention : $f(x) = \dfrac{x^2-1}{x-1}$ et $g(x) = x+1$ ne sont pas égales, car elles n''ont pas le même ensemble de définition.

On distingue deux lectures graphiques.

L''**image directe** d''un intervalle $[a;b]$ est l''ensemble des $f(x)$ pour $x$ dans $[a;b]$. On lit de l''axe des abscisses vers celui des ordonnées.

L''**image réciproque** d''un intervalle est l''ensemble des $x$ dont l''image y tombe. On lit dans l''autre sens.

**Exercice corrigé**

Soit $f(x) = \sqrt{x - 2}$. Donne son ensemble de définition, puis l''image directe de l''intervalle $[2 ; 11]$.

*Correction.* La racine carrée exige un radicande positif :

$$x - 2 \geqslant 0 \implies x \geqslant 2 \implies D_f = [2 ; +\infty[$$

Pour l''image directe, la fonction racine est croissante, donc on calcule les images des deux bornes.

$$f(2) = \sqrt{0} = 0 \qquad f(11) = \sqrt{9} = 3$$

Comme $f$ est croissante sur $[2;11]$, l''image directe est $[0 ; 3]$.

Remarque : la croissance est ce qui permet de se contenter des bornes. Sur un intervalle où la fonction change de sens, il faudrait découper.', NULL, 12),
    (v_chapitre_id, 'Simulation : image directe et image réciproque', 2, 'interactif', '{
  "widget": "images-directe-reciproque",
  "consigne": "Colore un intervalle sur un axe et vois son image apparaître sur l''autre. Les deux lectures se font en sens contraires."
}', NULL, 10),
    (v_chapitre_id, 'Taux d''accroissement et variations', 3, 'texte', 'Pour $x_1 \neq x_2$ dans un intervalle $I$ :

$$T = \frac{f(x_2) - f(x_1)}{x_2 - x_1}$$

Si $T \geqslant 0$ pour tous les couples de $I$, alors $f$ est **croissante** sur $I$. Si $T \leqslant 0$, elle est **décroissante** sur $I$.

Géométriquement, $T$ est la pente du segment joignant les deux points de la courbe. Une pente positive monte, une pente négative descend.

Le mot important est **sur $I$**. Une fonction n''est jamais croissante dans l''absolu : elle l''est sur un intervalle, et peut changer de sens ailleurs.

Le **tableau de variations** résume tout : les intervalles en haut, les flèches de sens au milieu, les valeurs aux bornes aux extrémités des flèches.

**Exercice corrigé**

Soit $f(x) = \dfrac{1}{x}$ sur $]0 ; +\infty[$. Calcule le taux d''accroissement entre $x_1$ et $x_2$ et conclus.

*Correction.*

$$T = \frac{\dfrac{1}{x_2} - \dfrac{1}{x_1}}{x_2 - x_1} = \frac{\dfrac{x_1 - x_2}{x_1 x_2}}{x_2 - x_1}$$

Or $x_1 - x_2 = -(x_2 - x_1)$, donc :

$$T = \frac{-(x_2-x_1)}{x_1 x_2 (x_2 - x_1)} = \frac{-1}{x_1 x_2}$$

Sur $]0;+\infty[$, les deux abscisses sont positives, donc $x_1 x_2 > 0$, donc $T < 0$.

**La fonction inverse est décroissante sur $]0 ; +\infty[$.** Elle l''est aussi sur $]-\infty ; 0[$, mais pas sur la réunion des deux : entre $-1$ et $1$, elle passe de $-1$ à $1$, ce qui semblerait croissant.', NULL, 12),
    (v_chapitre_id, 'Simulation : taux d''accroissement et tableau', 4, 'interactif', '{
  "widget": "taux-variations-2c",
  "consigne": "Déplace deux points sur la courbe, lis la pente, et construis le tableau de variations intervalle par intervalle."
}', NULL, 10),
    (v_chapitre_id, 'Les fonctions de référence', 5, 'texte', 'Six allures à reconnaître immédiatement.

$x \mapsto ax+b$, la fonction **affine**, dont la courbe est une **droite** de pente $a$.

Les fonctions **affines par intervalle**, dont la courbe est faite de morceaux de droites raccordés. La valeur absolue d''une affine en est le cas le plus courant, avec son allure en V.

$x \mapsto ax^2$, dont la courbe est une **parabole** de sommet l''origine, tournée vers le haut si $a>0$.

$x \mapsto \sqrt{ax}$, définie seulement là où $ax \geqslant 0$, dont la courbe part de l''origine et monte de plus en plus lentement.

$x \mapsto \dfrac{a}{x}$, dont la courbe est une **hyperbole** en deux branches, non définie en zéro.

$x \mapsto ax^3$, dont la courbe est une **cubique**, symétrique par rapport à l''origine, croissante sur tout $\mathbb{R}$ si $a>0$.

Une différence utile entre $x^2$ et $x^3$ : le carré est toujours positif et la parabole remonte des deux côtés, alors que le cube garde le signe de $x$ et la cubique traverse l''origine en continuant de monter.

**Exercice corrigé**

Donne l''ensemble de définition de $f(x) = \sqrt{6 - 2x}$ et décris l''allure de sa courbe.

*Correction.* Le radicande doit être positif :

$$6 - 2x \geqslant 0 \implies -2x \geqslant -6 \implies x \leqslant 3$$

Attention, la division par $-2$ inverse le sens.

$$D_f = \,]-\infty ; 3]$$

La courbe est une demi-branche de racine, mais **retournée** : elle part du point $(3 ; 0)$ et monte vers la gauche, puisque le coefficient de $x$ sous le radical est négatif.', NULL, 12),
    (v_chapitre_id, 'Simulation : les six fonctions de référence', 6, 'interactif', '{
  "widget": "fonctions-reference-2c",
  "consigne": "Fais varier le coefficient et reconnais chaque allure. Compare la parabole et la cubique sur le même repère."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 3', 7, 'quiz', '{
  "titre": "Quiz du chapitre 3",
  "questions": [
    {
      "question": "L''ensemble de définition de $f(x) = \\sqrt{x-2}$ est :",
      "choix": [
        "$\\mathbb{R}$",
        "$[2 ; +\\infty[$",
        "$]-\\infty ; 2]$",
        "$\\mathbb{R}$ privé de 2"
      ],
      "bonne": 1,
      "explication": "Le radicande doit être positif, donc x au moins égal à 2."
    },
    {
      "question": "Le taux d''accroissement de $x \\mapsto \\dfrac{1}{x}$ vaut :",
      "choix": [
        "$\\dfrac{1}{x_1 x_2}$",
        "$\\dfrac{-1}{x_1 x_2}$",
        "$x_1 x_2$",
        "1"
      ],
      "bonne": 1,
      "explication": "Après simplification, le taux vaut l''opposé de l''inverse du produit, donc la fonction décroît sur chaque intervalle."
    },
    {
      "question": "L''ensemble de définition de $f(x) = \\sqrt{6-2x}$ est :",
      "choix": [
        "$[3 ; +\\infty[$",
        "$]-\\infty ; 3]$",
        "$\\mathbb{R}$",
        "$[0 ; 3]$"
      ],
      "bonne": 1,
      "explication": "6 − 2x ≥ 0 donne x ≤ 3, car la division par −2 inverse le sens."
    },
    {
      "question": "La courbe de $x \\mapsto ax^3$ est :",
      "choix": [
        "une parabole",
        "une cubique symétrique par rapport à l''origine",
        "une hyperbole",
        "une droite"
      ],
      "bonne": 1,
      "explication": "Contrairement au carré, le cube garde le signe de x, et la courbe traverse l''origine."
    },
    {
      "question": "Deux fonctions sont égales sur un intervalle si :",
      "choix": [
        "elles ont la même formule",
        "elles ont le même ensemble de définition et les mêmes images",
        "elles ont la même courbe en un point",
        "elles ont le même nom"
      ],
      "bonne": 1,
      "explication": "Deux formules qui se simplifient l''une en l''autre peuvent avoir des ensembles de définition différents."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 3, Les fonctions numériques d''une variable réelle.';
END $s2c$;
