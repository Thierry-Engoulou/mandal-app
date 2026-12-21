-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 3 : Équations, inéquations et systèmes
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
  WHERE programme_id = v_programme_id AND ordre = 3;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Équations, inéquations et systèmes', 3, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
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
    (v_chapitre_id, 'Équations se ramenant au premier degré', 1, 'texte', 'Quatre formes au programme, et chacune a sa méthode.

**L''équation produit.** $(ax+b)(cx+d) = 0$ équivaut à $ax+b = 0$ **ou** $cx+d = 0$. Un produit est nul si et seulement si l''un de ses facteurs l''est. Il y a donc en général deux solutions.

**L''équation avec valeur absolue.** $|ax+b| = c$. Si $c \geqslant 0$, elle équivaut à $ax+b = c$ ou $ax+b = -c$. Si $c < 0$, il n''y a **aucune solution**, puisqu''une valeur absolue est toujours positive.

**L''équation quotient.** $\dfrac{ax+b}{cx+d} = e$ équivaut à $ax+b = e(cx+d)$, **à condition que** $cx+d \neq 0$. Il faut écarter la valeur interdite avant de commencer, et vérifier à la fin que la solution trouvée ne tombe pas dessus.

**Exercice corrigé**

Résous $(2x-6)(x+4) = 0$ puis $|3x - 1| = 5$.

*Correction.* Pour l''équation produit :

$$2x - 6 = 0 \quad \text{ou} \quad x + 4 = 0$$

$$x = 3 \quad \text{ou} \quad x = -4$$

Les solutions sont $3$ et $-4$.

Pour la valeur absolue, comme $5 \geqslant 0$ :

$$3x - 1 = 5 \quad \text{ou} \quad 3x - 1 = -5$$

$$x = 2 \quad \text{ou} \quad x = -\frac{4}{3}$$

Vérification pour $x = -\dfrac{4}{3}$ : $3 \times \left(-\dfrac{4}{3}\right) - 1 = -4 - 1 = -5$, et $|-5| = 5$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : équation produit, valeur absolue, quotient', 2, 'interactif', '{
  "widget": "equations-formes-2a",
  "consigne": "Choisis la forme et déroule la méthode. La simulation signale les valeurs interdites et les cas sans solution."
}', NULL, 10),
    (v_chapitre_id, 'Le tableau de signes et les inéquations', 3, 'texte', 'Pour résoudre une inéquation produit ou quotient, on ne développe pas. On dresse un **tableau de signes**.

La méthode tient en quatre temps.

**Un.** Tout ramener à un membre, l''autre valant zéro.

**Deux.** Factoriser ce membre.

**Trois.** Chercher les valeurs qui annulent chaque facteur, et les ranger dans l''ordre croissant.

**Quatre.** Dresser le tableau, ligne par facteur, puis une ligne de produit ou de quotient.

Pour le signe de $ax+b$ : il est du signe de $a$ **après** la racine $-\dfrac{b}{a}$, et du signe contraire avant.

Pour un quotient, la valeur qui annule le dénominateur est une **double barre** dans le tableau : elle est toujours exclue de la solution.

**Exercice corrigé**

Résous $(x-2)(x+3) \leqslant 0$.

*Correction.* Le membre de droite est déjà nul et le membre de gauche déjà factorisé.

Les racines sont $x = 2$ et $x = -3$. On les range : $-3$ puis $2$.

Pour $x < -3$ : $x-2$ est négatif, $x+3$ est négatif, donc le produit est **positif**.

Pour $-3 < x < 2$ : $x-2$ est négatif, $x+3$ est positif, donc le produit est **négatif**.

Pour $x > 2$ : les deux sont positifs, donc le produit est **positif**.

On cherche où le produit est négatif ou nul, donc :

$$S = [-3 ; 2]$$

Les crochets sont fermés, car l''inégalité est large et les racines annulent le produit.', NULL, 12),
    (v_chapitre_id, 'Simulation : dresser un tableau de signes', 4, 'interactif', '{
  "widget": "tableau-signes-2a",
  "consigne": "Place les racines, remplis chaque ligne, et lis la solution. La double barre apparaît pour les quotients."
}', NULL, 10),
    (v_chapitre_id, 'Les systèmes dans ℝ²', 5, 'texte', 'Un **système linéaire** de deux équations à deux inconnues se résout par deux méthodes.

**La substitution.** On isole une inconnue dans une équation, et on la remplace dans l''autre. Pratique quand un coefficient vaut 1.

**La combinaison linéaire.** On multiplie les équations pour que les coefficients d''une inconnue soient opposés, puis on additionne. Pratique dans tous les autres cas.

Trois issues possibles. Une solution unique, le cas général. Aucune solution, si les droites sont parallèles. Une infinité, si les deux équations décrivent la même droite.

**Pour les systèmes d''inéquations**, on travaille graphiquement. Chaque inéquation correspond à un **demi-plan** limité par une droite frontière. On hachure ce qui ne convient pas, et la zone restée blanche est l''ensemble des solutions.

**Exercice corrigé**

Résous le système $\begin{cases} 2x + y = 7 \\ 3x - y = 8 \end{cases}$

*Correction.* Les coefficients de $y$ sont déjà opposés : $+1$ et $-1$. On additionne les deux équations membre à membre :

$$(2x + 3x) + (y - y) = 7 + 8$$

$$5x = 15 \quad \text{donc} \quad x = 3$$

On reporte dans la première équation :

$$2 \times 3 + y = 7 \quad \text{donc} \quad y = 1$$

**La solution est le couple $(3 ; 1)$.**

Vérification dans la seconde équation : $3 \times 3 - 1 = 8$. C''est juste. Vérifier dans l''équation qui n''a pas servi au report est le bon réflexe.', NULL, 12),
    (v_chapitre_id, 'Simulation : résoudre un système', 6, 'interactif', '{
  "widget": "systemes-deux-methodes",
  "consigne": "Compare la substitution et la combinaison sur le même système, puis visualise les deux droites et leur point d''intersection."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 3', 7, 'quiz', '{
  "titre": "Quiz du chapitre 3",
  "questions": [
    {
      "question": "Les solutions de $(2x-6)(x+4) = 0$ sont :",
      "choix": [
        "3 et −4",
        "3 et 4",
        "−3 et 4",
        "6 et −4"
      ],
      "bonne": 0,
      "explication": "Un produit est nul quand l''un des facteurs l''est : 2x − 6 = 0 donne 3, et x + 4 = 0 donne −4."
    },
    {
      "question": "L''équation $|3x - 1| = -5$ :",
      "choix": [
        "a deux solutions",
        "a une solution",
        "n''a aucune solution",
        "a une infinité de solutions"
      ],
      "bonne": 2,
      "explication": "Une valeur absolue est toujours positive ou nulle, donc elle ne peut jamais valoir −5."
    },
    {
      "question": "La solution de $(x-2)(x+3) \\leqslant 0$ est :",
      "choix": [
        "$]-\\infty ; -3] \\cup [2 ; +\\infty[$",
        "$[-3 ; 2]$",
        "$]-3 ; 2[$",
        "$[2 ; 3]$"
      ],
      "bonne": 1,
      "explication": "Le produit est négatif entre les deux racines, et les crochets sont fermés car l''inégalité est large."
    },
    {
      "question": "Dans un tableau de signes d''un quotient, la valeur qui annule le dénominateur :",
      "choix": [
        "fait partie de la solution",
        "est marquée par une double barre et exclue",
        "ne change rien",
        "annule tout le quotient"
      ],
      "bonne": 1,
      "explication": "C''est une valeur interdite : le quotient n''existe pas en ce point."
    },
    {
      "question": "La solution du système $2x + y = 7$ et $3x - y = 8$ est :",
      "choix": [
        "$(3 ; 1)$",
        "$(1 ; 3)$",
        "$(5 ; -3)$",
        "il n''y a pas de solution"
      ],
      "bonne": 0,
      "explication": "En additionnant, 5x = 15 donc x = 3, puis y = 1. On vérifie dans la seconde équation."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 3, Équations, inéquations et systèmes.';
END $s2a$;
