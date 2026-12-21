-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 5 : Les statistiques
-- Module 18 : Organisation et gestion des données, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 5, 'Module 18 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Séries groupées en classes et effectifs cumulés', 1, 'texte', 'Quand les valeurs sont nombreuses, on les regroupe en **classes de même amplitude**, par exemple $[0;5[$, $[5;10[$, et ainsi de suite.

Le **centre de classe** est la moyenne de ses deux bornes. Il représente toute la classe dans les calculs.

Les **effectifs cumulés croissants** s''obtiennent en additionnant au fur et à mesure. Le dernier doit valoir $N$, et c''est le contrôle.

Les **effectifs cumulés décroissants** partent de $N$ et diminuent. Le dernier doit valoir l''effectif de la dernière classe.

On fait de même avec les **fréquences cumulées**, dont la dernière croissante vaut 1, soit 100 %.

Pour représenter une série groupée, on utilise un **histogramme** : des rectangles accolés, sans espace entre eux, puisque les classes sont continues. C''est ce qui le distingue du diagramme à bâtons.

**Exercice corrigé**

Les tailles de 40 élèves se répartissent ainsi : $[150;160[$ : 6 ; $[160;170[$ : 14 ; $[170;180[$ : 15 ; $[180;190[$ : 5. Donne les centres de classes et les effectifs cumulés croissants.

*Correction.* Les centres sont les milieux : 155, 165, 175 et 185.

Effectifs cumulés croissants :

Jusqu''à 160 : 6. Jusqu''à 170 : $6+14 = 20$. Jusqu''à 180 : $20+15 = 35$. Jusqu''à 190 : $35+5 = 40$.

Le dernier vaut bien $N = 40$, donc le cumul est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : classes, centres et cumuls', 2, 'interactif', '{
  "widget": "series-groupees-cumuls",
  "consigne": "Construis le tableau complet d''une série groupée, avec centres, cumuls croissants et décroissants, et leurs contrôles."
}', NULL, 10),
    (v_chapitre_id, 'Mode, moyenne et médiane', 3, 'texte', 'Trois caractéristiques de position, qui ne disent pas la même chose.

Le **mode**, ou la **classe modale** pour une série groupée, est la valeur ou la classe de plus grand effectif.

La **moyenne** se calcule avec les centres de classes :

$$\overline{x} = \frac{\sum n_i x_i}{N}$$

La **médiane** $Me$ est la valeur correspondant à l''effectif cumulé $\dfrac{N}{2}$. Elle partage la série en deux moitiés : autant d''individus en dessous qu''au-dessus.

La différence entre moyenne et médiane est importante. La moyenne est sensible aux valeurs extrêmes, la médiane ne l''est pas. Dans un village où une personne gagne mille fois plus que les autres, la moyenne des revenus est trompeuse, la médiane reste représentative.

**Exercice corrigé**

Reprends les tailles : $[150;160[$ : 6 ; $[160;170[$ : 14 ; $[170;180[$ : 15 ; $[180;190[$ : 5. Donne la classe modale et calcule la moyenne.

*Correction.* Le plus grand effectif est 15, donc la **classe modale est $[170;180[$**.

Pour la moyenne, on utilise les centres :

$$155 \times 6 + 165 \times 14 + 175 \times 15 + 185 \times 5 = 930 + 2310 + 2625 + 925 = 6790$$

$$\overline{x} = \frac{6790}{40} = 169{,}75 \text{ cm}$$

Pour la médiane : $\dfrac{N}{2} = 20$, et l''effectif cumulé atteint exactement 20 à la borne 170. La **médiane vaut 170 cm**.

Moyenne et médiane sont proches ici, ce qui indique une série assez symétrique.', NULL, 12),
    (v_chapitre_id, 'Simulation : mode, moyenne et médiane', 4, 'interactif', '{
  "widget": "position-statistique-2c",
  "consigne": "Ajoute une valeur extrême et regarde la moyenne se déplacer alors que la médiane reste stable."
}', NULL, 10),
    (v_chapitre_id, 'Écart-moyen, variance et écart-type', 5, 'texte', 'Les caractéristiques de position ne suffisent pas. Deux séries peuvent avoir la même moyenne et être très différentes : l''une groupée, l''autre dispersée. D''où les caractéristiques de **dispersion**.

L''**écart-moyen** est la moyenne des écarts à la moyenne, pris en valeur absolue :

$$e_m = \frac{\sum n_i |x_i - \overline{x}|}{N}$$

La **variance** utilise les carrés plutôt que les valeurs absolues, ce qui la rend plus commode à calculer :

$$V = \frac{\sum n_i x_i^2}{N} - \overline{x}^2$$

Cette formule est celle qu''il faut utiliser en pratique : on calcule la moyenne des carrés, puis on retire le carré de la moyenne.

L''**écart-type** est la racine carrée de la variance :

$$\sigma = \sqrt{V}$$

Son intérêt : il s''exprime dans la **même unité** que les données, contrairement à la variance qui est en unité au carré. Un écart-type petit signifie une série groupée autour de sa moyenne, un écart-type grand une série dispersée.

**Exercice corrigé**

Une série a pour moyenne 10, et la moyenne des carrés vaut 116. Calcule la variance et l''écart-type.

*Correction.*

$$V = 116 - 10^2 = 116 - 100 = 16$$

$$\sigma = \sqrt{16} = 4$$

**La variance vaut 16 et l''écart-type 4.**

Contrôle de bon sens : la variance est toujours positive, puisque la moyenne des carrés dépasse toujours le carré de la moyenne. Si tu trouves une variance négative, c''est qu''il y a une erreur de calcul.', NULL, 12),
    (v_chapitre_id, 'Simulation : la dispersion d''une série', 6, 'interactif', '{
  "widget": "dispersion-ecart-type",
  "consigne": "Compare deux séries de même moyenne mais de dispersions différentes. L''écart-type les distingue aussitôt."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 7, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Pour une série groupée, la moyenne se calcule avec :",
      "choix": [
        "les bornes inférieures",
        "les centres de classes",
        "les effectifs cumulés",
        "les fréquences seulement"
      ],
      "bonne": 1,
      "explication": "Le centre de classe représente toute la classe dans les calculs."
    },
    {
      "question": "La médiane correspond à l''effectif cumulé :",
      "choix": [
        "$N$",
        "$N/2$",
        "$N/4$",
        "le plus grand"
      ],
      "bonne": 1,
      "explication": "Elle partage la série en deux moitiés d''effectifs égaux."
    },
    {
      "question": "La variance se calcule par :",
      "choix": [
        "moyenne des carrés moins carré de la moyenne",
        "carré de la moyenne moins moyenne des carrés",
        "racine de la moyenne",
        "somme des écarts"
      ],
      "bonne": 0,
      "explication": "C''est la formule pratique, et elle donne toujours un résultat positif."
    },
    {
      "question": "Si la moyenne vaut 10 et la moyenne des carrés 116, l''écart-type vaut :",
      "choix": [
        "16",
        "4",
        "106",
        "2"
      ],
      "bonne": 1,
      "explication": "La variance vaut 116 − 100 = 16, et l''écart-type en est la racine, soit 4."
    },
    {
      "question": "Quel est l''intérêt de l''écart-type par rapport à la variance ?",
      "choix": [
        "il est plus petit",
        "il s''exprime dans la même unité que les données",
        "il est toujours entier",
        "il est plus facile à calculer"
      ],
      "bonne": 1,
      "explication": "La variance est en unité au carré, ce qui la rend difficile à interpréter directement."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 5, Les statistiques.';
END $s2c$;
