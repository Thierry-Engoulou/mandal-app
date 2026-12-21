-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 5 : La proportionnalité et le produit en croix
-- Module 10 : Organisation et gestion des données, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité et le produit en croix', 5, 'Module 10 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Le produit en croix', 1, 'texte', 'Dans un tableau de proportionnalité à deux colonnes, les quatre nombres sont liés par une égalité très commode.

Si $\dfrac{a}{b} = \dfrac{c}{d}$, avec $b \neq 0$ et $d \neq 0$, alors :

$$a \times d = b \times c$$

On multiplie en diagonale, et les deux produits sont égaux. C''est le **produit en croix**.

Son intérêt : il permet de retrouver une quatrième valeur quand on en connaît trois. On isole l''inconnue comme dans n''importe quelle équation.

Attention à bien ranger le tableau avant de croiser : les grandeurs de même nature doivent être sur la même ligne. Mélanger des kilos et des francs dans une même ligne fausse tout.

**Exercice corrigé**

Au marché, 3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?

*Correction.* Dressons le tableau, les kilos sur une ligne, les francs sur l''autre.

| Kilos | 3 | 7 |
|---|---|---|
| Prix en F | 1 500 | $x$ |

Le produit en croix donne :

$$3 \times x = 7 \times 1500$$

$$3x = 10\,500$$

$$x = \frac{10500}{3} = 3500$$

**Sept kilos coûtent 3 500 F CFA.**

Contrôle de bon sens : 7 kg, c''est un peu plus du double de 3 kg, et 3 500 F est un peu plus du double de 1 500 F. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : le produit en croix', 2, 'interactif', '{
  "widget": "produit-en-croix",
  "consigne": "Place les trois valeurs connues dans le tableau, croise les diagonales, et isole l''inconnue."
}', NULL, 10),
    (v_chapitre_id, 'La linéarité d''un tableau de proportionnalité', 3, 'texte', 'Un tableau de proportionnalité se manipule colonne par colonne, et c''est souvent plus rapide que le produit en croix.

**On peut additionner deux colonnes** pour en former une nouvelle. Si 3 kg coûtent 1 500 F et 4 kg coûtent 2 000 F, alors 7 kg coûtent $1500 + 2000 = 3500$ F.

**On peut multiplier une colonne par un même nombre non nul.** Si 3 kg coûtent 1 500 F, alors 6 kg coûtent $2 \times 1500 = 3000$ F, et 1,5 kg coûtent $1500 \div 2 = 750$ F.

On peut aussi soustraire deux colonnes. Si 7 kg coûtent 3 500 F et 3 kg coûtent 1 500 F, alors 4 kg coûtent $3500 - 1500 = 2000$ F.

Ces gestes ne marchent **que** dans un tableau de proportionnalité. Avec des frais fixes, ils donnent des résultats faux : c''est d''ailleurs un bon test.

**Exercice corrigé**

Sachant que 5 cahiers coûtent 1 750 F, trouve le prix de 12 cahiers sans poser de division compliquée.

*Correction.* On décompose 12 en $10 + 2$.

Pour 10 cahiers, on multiplie la colonne des 5 par 2 : $2 \times 1750 = 3500$ F.

Pour 2 cahiers, on part des 10 et on divise par 5 : $3500 \div 5 = 700$ F.

Pour 12 cahiers, on additionne les deux colonnes : $3500 + 700 = 4200$ F.

**Douze cahiers coûtent 4 200 F CFA.**

Contrôle par le coefficient : un cahier coûte $1750 \div 5 = 350$ F, et $350 \times 12 = 4200$ F. Même résultat.', NULL, 12),
    (v_chapitre_id, 'Simulation : jouer avec les colonnes', 4, 'interactif', '{
  "widget": "linearite-tableau",
  "consigne": "Additionne, soustrais ou multiplie des colonnes pour atteindre la valeur cherchée. Essaie ensuite sur un tableau non proportionnel."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 5, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Si $\\dfrac{a}{b} = \\dfrac{c}{d}$, alors :",
      "choix": [
        "$a \\times c = b \\times d$",
        "$a \\times d = b \\times c$",
        "$a + d = b + c$",
        "$a \\times b = c \\times d$"
      ],
      "bonne": 1,
      "explication": "On multiplie en diagonale : a avec d, et b avec c."
    },
    {
      "question": "3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?",
      "choix": [
        "3 500 F",
        "4 500 F",
        "2 500 F",
        "10 500 F"
      ],
      "bonne": 0,
      "explication": "3x = 7 × 1 500 = 10 500, donc x = 3 500 F. La valeur 10 500 est le produit avant division."
    },
    {
      "question": "Dans un tableau de proportionnalité, on peut :",
      "choix": [
        "additionner deux colonnes",
        "ajouter un même nombre à chaque case",
        "additionner les deux lignes",
        "rien faire d''autre que le produit en croix"
      ],
      "bonne": 0,
      "explication": "C''est la linéarité : additionner deux colonnes en forme une nouvelle, valable pour les deux lignes à la fois."
    },
    {
      "question": "Avant d''appliquer le produit en croix, il faut :",
      "choix": [
        "simplifier les fractions",
        "ranger les grandeurs de même nature sur la même ligne",
        "convertir en pourcentages",
        "calculer la moyenne"
      ],
      "bonne": 1,
      "explication": "Mélanger des kilos et des francs sur une même ligne fausse complètement le calcul."
    },
    {
      "question": "Les règles de linéarité s''appliquent :",
      "choix": [
        "à tous les tableaux",
        "seulement aux tableaux de proportionnalité",
        "seulement avec des entiers",
        "seulement à deux colonnes"
      ],
      "bonne": 1,
      "explication": "Avec des frais fixes, additionner deux colonnes donne un résultat faux, ce qui sert justement de test."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 5, La proportionnalité et le produit en croix.';
END $m4$;
