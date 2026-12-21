-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 4 : Les équations et inéquations du premier degré
-- Module 9 : Relations et opérations fondamentales dans l'ensemble des nombres rationnels, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les équations et inéquations du premier degré', 4, 'Module 9 : Relations et opérations fondamentales dans l''ensemble des nombres rationnels')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 4 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 4 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Résoudre une équation du premier degré', 1, 'texte', 'Une équation du premier degré à une inconnue s''écrit, après transformation :

$$ax + b = 0 \quad \text{avec } a \neq 0$$

Sa solution unique est :

$$x = -\frac{b}{a}$$

En pratique, on procède par étapes. On développe s''il y a des parenthèses. On regroupe les termes en $x$ d''un côté et les nombres de l''autre. On divise par le coefficient de $x$.

Le principe reste celui de la balance : ce qu''on fait d''un côté, on le fait de l''autre.

Et on **vérifie toujours** en remplaçant $x$ par la valeur trouvée dans l''équation de départ.

**Exercice corrigé**

Résous $5(x - 2) = 3x + 4$.

*Correction.* On développe le membre de gauche :

$$5x - 10 = 3x + 4$$

On enlève $3x$ des deux côtés :

$$2x - 10 = 4$$

On ajoute 10 des deux côtés :

$$2x = 14$$

On divise par 2 :

$$x = 7$$

Vérification : à gauche, $5(7-2) = 5 \times 5 = 25$. À droite, $3 \times 7 + 4 = 25$. Les deux membres sont égaux, donc $x = 7$ est bien la solution.', NULL, 12),
    (v_chapitre_id, 'Simulation : résoudre pas à pas', 2, 'interactif', '{
  "widget": "equation-premier-degre-4",
  "consigne": "Choisis l''opération à faire des deux côtés. La simulation refuse les gestes qui rompent l''égalité."
}', NULL, 10),
    (v_chapitre_id, 'Résoudre une inéquation du premier degré', 3, 'texte', 'Une inéquation ressemble à une équation, mais avec $<$, $>$, $\leqslant$ ou $\geqslant$ à la place du signe égal.

On la résout de la même façon, **avec une règle en plus, et elle est capitale** :

Quand on **multiplie ou divise les deux membres par un nombre négatif**, il faut **inverser le sens** de l''inégalité.

Additionner ou soustraire ne change jamais le sens. Seules la multiplication et la division par un négatif l''inversent.

La solution n''est pas un nombre unique, mais un **ensemble** de nombres. On le représente sur une droite graduée, en hachurant la partie qui ne convient pas.

**Exercice corrigé**

Résous $-3x + 7 \leqslant 1$, puis représente les solutions.

*Correction.* On enlève 7 des deux côtés :

$$-3x \leqslant -6$$

On divise par $-3$. Le diviseur est négatif, donc **on inverse le sens** :

$$x \geqslant 2$$

Les solutions sont tous les nombres supérieurs ou égaux à 2.

Vérification avec une valeur : prenons $x = 5$, qui est dans l''ensemble. $-3 \times 5 + 7 = -8$, et $-8 \leqslant 1$. C''est vrai.

Prenons $x = 0$, qui n''y est pas. $-3 \times 0 + 7 = 7$, et $7 \leqslant 1$ est faux. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''inégalité qui bascule', 4, 'interactif', '{
  "widget": "inequation-sens-inverse",
  "consigne": "Divise par un nombre positif puis par un nombre négatif, et regarde le sens de l''inégalité basculer."
}', NULL, 10),
    (v_chapitre_id, 'Mettre un problème en équation ou en inéquation', 5, 'texte', 'C''est l''exercice le plus rentable du chapitre. La méthode tient toujours en quatre temps.

**Un.** Nomme l''inconnue avec précision, et donne son unité. « Soit $x$ le nombre de… »

**Deux.** Traduis l''énoncé. Un mot comme « au moins » donne $\geqslant$, « au plus » donne $\leqslant$, « dépasse » donne $>$.

**Trois.** Résous.

**Quatre.** Réponds par une phrase, et contrôle que le résultat a un sens. Un nombre d''élèves ne peut être ni négatif, ni décimal.

Ce dernier point compte pour les inéquations : si la solution est $x \geqslant 7{,}5$ et que $x$ est un nombre entier d''objets, la réponse concrète est $x \geqslant 8$.

**Exercice corrigé**

Un vendeur de Bafoussam achète un carton de savons 12 000 F. Il veut gagner au moins 3 000 F en revendant les 40 savons. À quel prix minimum doit-il vendre chaque savon ?

*Correction.* Soit $x$ le prix de vente d''un savon, en francs CFA.

La recette totale est $40x$. Le bénéfice est la recette moins l''achat, soit $40x - 12000$. Il doit valoir au moins 3 000 F :

$$40x - 12000 \geqslant 3000$$

$$40x \geqslant 15000$$

$$x \geqslant 375$$

**Il doit vendre chaque savon au moins 375 F CFA.**

Contrôle : à 375 F, la recette vaut $40 \times 375 = 15\,000$ F, et le bénéfice $15\,000 - 12\,000 = 3\,000$ F. C''est exactement le minimum voulu.', NULL, 12),
    (v_chapitre_id, 'Simulation : traduire un énoncé', 6, 'interactif', '{
  "widget": "mise-en-inequation",
  "consigne": "Repère les mots qui imposent le sens de l''inégalité, puis assemble l''inéquation. Les traductions fausses sont expliquées."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 7, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "La solution de $5(x - 2) = 3x + 4$ est :",
      "choix": [
        "7",
        "3",
        "−7",
        "2"
      ],
      "bonne": 0,
      "explication": "5x − 10 = 3x + 4, donc 2x = 14 et x = 7. On vérifie : les deux membres valent 25."
    },
    {
      "question": "En divisant les deux membres d''une inéquation par un nombre négatif, il faut :",
      "choix": [
        "ne rien changer",
        "inverser le sens de l''inégalité",
        "changer le signe du résultat",
        "diviser aussi par le signe"
      ],
      "bonne": 1,
      "explication": "C''est la règle propre aux inéquations, et la source d''erreur la plus fréquente du chapitre."
    },
    {
      "question": "La solution de $-3x + 7 \\leqslant 1$ est :",
      "choix": [
        "$x \\leqslant 2$",
        "$x \\geqslant 2$",
        "$x \\leqslant -2$",
        "$x \\geqslant -2$"
      ],
      "bonne": 1,
      "explication": "−3x ≤ −6, et la division par −3 inverse le sens : x ≥ 2."
    },
    {
      "question": "Dans un énoncé, l''expression « au moins » se traduit par :",
      "choix": [
        "$<$",
        "$>$",
        "$\\geqslant$",
        "$\\leqslant$"
      ],
      "bonne": 2,
      "explication": "« Au moins 3 000 F » signifie 3 000 F ou plus, donc supérieur ou égal."
    },
    {
      "question": "Une inéquation a pour solution $x \\geqslant 7{,}5$, et x est un nombre entier d''objets. La réponse concrète est :",
      "choix": [
        "$x \\geqslant 7{,}5$",
        "$x \\geqslant 7$",
        "$x \\geqslant 8$",
        "il n''y a pas de solution"
      ],
      "bonne": 2,
      "explication": "7 ne convient pas car 7 < 7,5. Le premier entier qui convient est 8, et le contexte impose de le dire."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 4, Les équations et inéquations du premier degré.';
END $m4$;
