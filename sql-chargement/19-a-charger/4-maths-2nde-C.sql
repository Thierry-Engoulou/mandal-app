-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 1 : Le calcul dans l'ensemble des nombres réels
-- Module 17 : Relations et opérations fondamentales dans l'ensemble des nombres réels, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le calcul dans l''ensemble des nombres réels', 1, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 1 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 1 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Radicaux, ordre et encadrements', 1, 'texte', 'L''ensemble $\mathbb{R}$ contient tous les précédents, $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{D} \subset \mathbb{Q} \subset \mathbb{R}$, et sa construction est hors programme.

**Les radicaux.** Pour $a \geqslant 0$ et $b \geqslant 0$ :

$$\sqrt{ab} = \sqrt{a}\sqrt{b} \qquad \sqrt{\frac{a}{b}} = \frac{\sqrt{a}}{\sqrt{b}} \quad (b>0)$$

$$\sqrt{a^{2n}} = a^n \qquad \sqrt{a^{2n+1}} = a^n\sqrt{a}$$

Pour supprimer un radical au dénominateur, on multiplie par l''**expression conjuguée** :

$$\frac{1}{\sqrt{a}+\sqrt{b}} = \frac{\sqrt{a}-\sqrt{b}}{a-b}$$

**L''ordre.** La méthode sûre est le signe de la différence : $a \leqslant b \iff a - b \leqslant 0$.

Pour $a$ et $b$ **positifs** seulement :

$$a \leqslant b \iff a^2 \leqslant b^2 \iff \sqrt{a} \leqslant \sqrt{b}$$

**Les encadrements.** Pour une somme, on ajoute les bornes correspondantes. Pour une **différence**, on n''enlève pas les bornes : on ajoute l''opposé, donc on **croise** les bornes. Pour un produit ou un quotient de nombres positifs, on multiplie ou divise les bornes correspondantes.

**Exercice corrigé**

On sait que $2 \leqslant x \leqslant 3$ et $5 \leqslant y \leqslant 7$. Encadre $x - y$.

*Correction.* On écrit la soustraction comme une addition de l''opposé : $x - y = x + (-y)$.

De $5 \leqslant y \leqslant 7$, on déduit en multipliant par $-1$, donc en inversant :

$$-7 \leqslant -y \leqslant -5$$

On ajoute alors les deux encadrements, bornes correspondantes :

$$2 + (-7) \leqslant x - y \leqslant 3 + (-5)$$

$$-5 \leqslant x - y \leqslant -2$$

L''erreur à éviter serait d''écrire $2-5 \leqslant x-y \leqslant 3-7$, soit $-3 \leqslant x-y \leqslant -4$, un encadrement absurde puisque la borne de gauche dépasse celle de droite.', NULL, 12),
    (v_chapitre_id, 'Simulation : encadrer une différence', 2, 'interactif', '{
  "widget": "encadrement-difference-2c",
  "consigne": "Compare la méthode correcte, par ajout de l''opposé, et l''erreur classique. L''encadrement absurde apparaît aussitôt."
}', NULL, 10),
    (v_chapitre_id, 'Intervalles, valeur absolue et puissances', 3, 'texte', '**Les intervalles.** Bornés : $[a;b]$, $]a;b[$, $[a;b[$, $]a;b]$. Non bornés : $]-\infty;a]$, $[a;+\infty[$. L''infini porte toujours un crochet ouvert.

**La valeur absolue** :

$$|x| = x \text{ si } x \geqslant 0 \qquad |x| = -x \text{ si } x < 0$$

Trois propriétés à retenir : $|-x| = |x|$, puis $\sqrt{x^2} = |x|$, et enfin $\sqrt{(a-b\sqrt{c})^2} = |a-b\sqrt{c}|$.

Cette dernière est un classique d''examen. Il faut déterminer le signe de $a - b\sqrt{c}$ avant d''enlever les barres.

Interprétation géométrique utile : $|x - a|$ est la **distance** entre $x$ et $a$ sur la droite réelle. Donc $|x-a| \leqslant r$ signifie que $x$ est à une distance au plus $r$ de $a$, soit $a - r \leqslant x \leqslant a + r$.

**Les puissances** d''exposant entier relatif suivent les règles connues, avec $a^{-n} = \dfrac{1}{a^n}$ et $a^0 = 1$. L''**écriture scientifique** s''écrit $\pm a \times 10^n$ avec $1 \leqslant a < 10$.

**Exercice corrigé**

Écris $A = \sqrt{(3 - 2\sqrt{3})^2}$ sans radical ni valeur absolue.

*Correction.* D''après la propriété, $A = |3 - 2\sqrt{3}|$.

Déterminons le signe de $3 - 2\sqrt{3}$. On compare $3$ et $2\sqrt{3}$. Comme les deux sont positifs, on peut comparer leurs carrés :

$$3^2 = 9 \qquad (2\sqrt{3})^2 = 4 \times 3 = 12$$

Comme $9 < 12$, on a $3 < 2\sqrt{3}$, donc $3 - 2\sqrt{3}$ est **négatif**.

$$A = -(3 - 2\sqrt{3}) = 2\sqrt{3} - 3$$', NULL, 12),
    (v_chapitre_id, 'Simulation : valeur absolue comme distance', 4, 'interactif', '{
  "widget": "valeur-absolue-distance",
  "consigne": "Lis une valeur absolue comme une distance sur la droite réelle, et traduis une inégalité en intervalle."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 5, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "$\\sqrt{x^2}$ vaut :",
      "choix": [
        "$x$",
        "$|x|$",
        "$-x$",
        "$x^2$"
      ],
      "bonne": 1,
      "explication": "Une racine carrée est toujours positive, d''où la valeur absolue."
    },
    {
      "question": "Si $2 \\leqslant x \\leqslant 3$ et $5 \\leqslant y \\leqslant 7$, alors $x - y$ est encadré par :",
      "choix": [
        "$-3$ et $-4$",
        "$-5$ et $-2$",
        "$-2$ et $-5$",
        "$7$ et $10$"
      ],
      "bonne": 1,
      "explication": "On ajoute l''opposé : de −7 ≤ −y ≤ −5, on obtient −5 ≤ x − y ≤ −2."
    },
    {
      "question": "$|x - a| \\leqslant r$ signifie que :",
      "choix": [
        "$x \\leqslant a + r$ seulement",
        "$a - r \\leqslant x \\leqslant a + r$",
        "$x \\geqslant a$",
        "$x = a$"
      ],
      "bonne": 1,
      "explication": "C''est l''interprétation en distance : x est à une distance au plus r de a."
    },
    {
      "question": "Le nombre $3 - 2\\sqrt{3}$ est :",
      "choix": [
        "positif",
        "négatif",
        "nul",
        "on ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "9 < 12, donc 3 < 2 racine de 3, et la différence est négative."
    },
    {
      "question": "Dans l''écriture scientifique $a \\times 10^n$, on doit avoir :",
      "choix": [
        "$0 < a < 1$",
        "$1 \\leqslant a < 10$",
        "$a$ entier",
        "$n > 0$"
      ],
      "bonne": 1,
      "explication": "Le coefficient a doit comporter exactement un chiffre non nul avant la virgule."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 1, Le calcul dans l''ensemble des nombres réels.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 2 : Équations et inéquations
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
  WHERE programme_id = v_programme_id AND ordre = 2;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Équations et inéquations', 2, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 2 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 2 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Équations du premier degré et formes associées', 1, 'texte', 'Quatre formes, chacune avec sa méthode et ses pièges.

$$ax + b = 0 \iff x = -\frac{b}{a} \quad (a \neq 0)$$

$$(ax+b)(cx+d) = 0 \iff ax+b = 0 \text{ ou } cx+d = 0$$

$$|ax+b| = c \iff ax+b = c \text{ ou } ax+b = -c \quad (c \geqslant 0)$$

Si $c < 0$, l''équation avec valeur absolue n''a **aucune solution**.

$$\frac{ax+b}{cx+d} = 0 \iff ax+b = 0 \quad \text{et} \quad cx+d \neq 0$$

Un quotient est nul quand son **numérateur** est nul, jamais son dénominateur. Il faut écarter la valeur interdite dès le départ, et vérifier que la solution trouvée ne tombe pas dessus.

**Exercice corrigé**

Résous $\dfrac{2x-6}{x+1} = 0$.

*Correction.* Valeur interdite : $x + 1 = 0$, donc $x \neq -1$.

Le quotient est nul quand le numérateur l''est :

$$2x - 6 = 0 \implies x = 3$$

On vérifie que $3 \neq -1$ : la solution est acceptable.

$$S = \{3\}$$

Si la solution trouvée avait été $-1$, il aurait fallu la rejeter et conclure $S = \varnothing$. C''est le réflexe que le barème vérifie.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre formes d''équations', 2, 'interactif', '{
  "widget": "equations-formes-2c",
  "consigne": "Choisis la forme, repère les valeurs interdites, puis résous. Les cas sans solution sont signalés."
}', NULL, 10),
    (v_chapitre_id, 'Le second degré par la forme canonique', 3, 'texte', 'En 2nde C, le discriminant est hors programme. On résout le second degré par la **forme canonique**, qui ramène tout à une différence de deux carrés.

$$ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{b^2-4ac}{4a^2}\right]$$

La méthode est plus simple qu''elle n''en a l''air. On met $a$ en facteur, on complète le carré, et on reconnaît $A^2 - B^2$, qu''on factorise en $(A-B)(A+B)$.

Trois cas apparaissent naturellement. Si la quantité retranchée est **positive**, la factorisation donne deux racines. Si elle est **nulle**, il y a une racine double. Si elle est **négative**, le carré ne se factorise pas et il n''y a aucune racine réelle.

Une fois factorisé, on dresse le **tableau de signes du trinôme** pour résoudre les inéquations.

**Exercice corrigé**

Résous $x^2 - 6x + 5 = 0$ par la forme canonique.

*Correction.* On complète le carré. Le terme en $x$ vaut $-6x$, donc on pense à $(x-3)^2 = x^2 - 6x + 9$.

$$x^2 - 6x + 5 = (x-3)^2 - 9 + 5 = (x-3)^2 - 4$$

On reconnaît une différence de deux carrés, avec $A = x-3$ et $B = 2$ :

$$(x-3)^2 - 2^2 = \big[(x-3)-2\big]\big[(x-3)+2\big] = (x-5)(x-1)$$

L''équation devient $(x-5)(x-1) = 0$, d''où :

$$S = \{1 ; 5\}$$

Vérification : $1 - 6 + 5 = 0$, et $25 - 30 + 5 = 0$. Les deux conviennent.', NULL, 12),
    (v_chapitre_id, 'Simulation : la forme canonique', 4, 'interactif', '{
  "widget": "forme-canonique-2c",
  "consigne": "Complète le carré étape par étape, puis factorise la différence de deux carrés. Les trois cas apparaissent selon le signe."
}', NULL, 10),
    (v_chapitre_id, 'Systèmes et programmation linéaire', 5, 'texte', 'Un **système linéaire** dans $\mathbb{R}^2$ se résout par substitution ou par combinaison linéaire. Le déterminant et les systèmes à paramètres sont hors programme.

Les **systèmes d''inéquations** se résolvent graphiquement. Chaque inéquation correspond à un demi-plan limité par une droite frontière, et on hachure ce qui ne convient pas. La zone blanche restante s''appelle le **polygone des contraintes**.

La **programmation linéaire** va plus loin : on cherche le maximum ou le minimum d''une expression sur ce polygone.

**Propriété clé** : l''optimum est toujours atteint en un **sommet** du polygone des contraintes. Il suffit donc de calculer la valeur de l''expression en chaque sommet, et de comparer. On n''explore jamais l''intérieur.

C''est ce qui rend la méthode praticable à la main, et c''est aussi le point que les correcteurs attendent explicitement dans la rédaction.

**Exercice corrigé**

Un artisan de Bafoussam fabrique des tabourets et des tables. Les contraintes donnent le polygone de sommets $(0;0)$, $(0;4)$, $(3;3)$ et $(5;0)$. Le bénéfice vaut $B = 2x + 3y$ en milliers de francs. Où est le maximum ?

*Correction.* On calcule $B$ en chaque sommet.

En $(0;0)$ : $B = 0$.

En $(0;4)$ : $B = 0 + 12 = 12$.

En $(3;3)$ : $B = 6 + 9 = 15$.

En $(5;0)$ : $B = 10 + 0 = 10$.

Le plus grand est 15, atteint en $(3;3)$.

**Le bénéfice maximal vaut 15 000 F, pour 3 tabourets et 3 tables.**', NULL, 12),
    (v_chapitre_id, 'Simulation : programmation linéaire', 6, 'interactif', '{
  "widget": "programmation-lineaire-2c",
  "consigne": "Hachure les demi-plans, lis le polygone des contraintes, puis compare la valeur de l''objectif en chaque sommet."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 2', 7, 'quiz', '{
  "titre": "Quiz du chapitre 2",
  "questions": [
    {
      "question": "Un quotient $\\dfrac{ax+b}{cx+d}$ est nul lorsque :",
      "choix": [
        "le dénominateur est nul",
        "le numérateur est nul et le dénominateur ne l''est pas",
        "les deux sont nuls",
        "jamais"
      ],
      "bonne": 1,
      "explication": "Un quotient s''annule avec son numérateur, et le dénominateur doit rester non nul."
    },
    {
      "question": "La forme canonique de $x^2 - 6x + 5$ est :",
      "choix": [
        "$(x-3)^2 - 4$",
        "$(x-3)^2 + 4$",
        "$(x-6)^2 + 5$",
        "$(x+3)^2 - 4$"
      ],
      "bonne": 0,
      "explication": "(x − 3)² = x² − 6x + 9, et il faut retirer 4 pour retrouver le 5."
    },
    {
      "question": "Les solutions de $x^2 - 6x + 5 = 0$ sont :",
      "choix": [
        "1 et 5",
        "−1 et −5",
        "2 et 3",
        "il n''y en a pas"
      ],
      "bonne": 0,
      "explication": "La factorisation donne (x − 5)(x − 1) = 0."
    },
    {
      "question": "En programmation linéaire, l''optimum est atteint :",
      "choix": [
        "au centre du polygone",
        "en un sommet du polygone des contraintes",
        "n''importe où",
        "hors du polygone"
      ],
      "bonne": 1,
      "explication": "C''est ce qui rend la méthode praticable : il suffit de comparer la valeur en chaque sommet."
    },
    {
      "question": "L''équation $|2x+1| = -3$ :",
      "choix": [
        "a une solution",
        "a deux solutions",
        "n''a aucune solution",
        "a une infinité de solutions"
      ],
      "bonne": 2,
      "explication": "Une valeur absolue ne peut pas être négative."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 2, Équations et inéquations.';
END $s2c$;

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

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 4 : La notion de groupe
-- Module 17 : Relations et opérations fondamentales dans l'ensemble des nombres réels, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La notion de groupe', 4, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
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
    (v_chapitre_id, 'Loi de composition interne et propriétés', 1, 'texte', 'Une **loi de composition interne** sur un ensemble $E$ est une opération qui, à deux éléments de $E$, associe un élément **de $E$**. Le mot interne est essentiel : le résultat ne doit pas sortir de l''ensemble.

Par exemple, l''addition est interne sur $\mathbb{N}$, mais la soustraction ne l''est pas, puisque $3 - 5$ sort de $\mathbb{N}$.

Quatre propriétés se vérifient ensuite.

**Associativité** : $(x * y) * z = x * (y * z)$. On peut regrouper comme on veut.

**Élément neutre** $e$ : $x * e = e * x = x$ pour tout $x$. Il ne change rien.

**Symétrique** $x''$ de $x$ : $x * x'' = x'' * x = e$. Chaque élément a son annulateur.

**Commutativité** : $x * y = y * x$. L''ordre n''importe pas.

Les trois premières se vérifient dans l''ordre, car le symétrique n''a de sens que si le neutre existe.

**Exercice corrigé**

Sur $\mathbb{R}$, on définit $x * y = x + y - 3$. Cette loi est-elle interne, associative, commutative ? A-t-elle un élément neutre ?

*Correction.* **Interne** : la somme et la différence de réels restent réelles, donc oui.

**Commutative** : $y * x = y + x - 3 = x + y - 3 = x * y$. Oui.

**Associative** : $(x*y)*z = (x+y-3) + z - 3 = x+y+z-6$. Et $x*(y*z) = x + (y+z-3) - 3 = x+y+z-6$. Les deux coïncident, donc oui.

**Neutre** : on cherche $e$ tel que $x * e = x$, soit $x + e - 3 = x$, donc $e = 3$.

**L''élément neutre est 3**, et non 0. C''est le piège de l''exercice.', NULL, 12),
    (v_chapitre_id, 'Simulation : vérifier les propriétés d''une loi', 2, 'interactif', '{
  "widget": "loi-composition-interne",
  "consigne": "Choisis une loi et teste chaque propriété sur des exemples. Un seul contre-exemple suffit à la rejeter."
}', NULL, 10),
    (v_chapitre_id, 'La structure de groupe', 3, 'texte', 'Un ensemble $G$ muni d''une loi $*$ est un **groupe** lorsque quatre conditions sont réunies.

La loi est **interne** sur $G$.

Elle est **associative**.

Il existe un **élément neutre** $e$.

Tout élément admet un **symétrique** dans $G$.

Si de plus la loi est **commutative**, le groupe est dit commutatif, ou **abélien**.

Deux exemples fondamentaux à connaître : $(\mathbb{R}, +)$, dont le neutre est 0 et le symétrique de $x$ est $-x$ ; et $(\mathbb{R}^*, \times)$, dont le neutre est 1 et le symétrique de $x$ est $\dfrac{1}{x}$.

Pourquoi faut-il écarter zéro dans le second ? Parce que zéro n''a pas d''inverse. C''est la seule raison, et c''est une question d''examen fréquente.

Dans un groupe, l''**équation** $a * x = b$ a une solution unique :

$$x = a^{-1} * b$$

où $a^{-1}$ désigne le symétrique de $a$.

**Exercice corrigé**

Dans le groupe $(\mathbb{R}^*, \times)$, résous l''équation $5x = 3$. Puis dis pourquoi $(\mathbb{R}, \times)$ n''est pas un groupe.

*Correction.* Le symétrique de 5 pour la multiplication est $\dfrac{1}{5}$. Donc :

$$x = \frac{1}{5} \times 3 = \frac{3}{5}$$

Pour la seconde question : dans $(\mathbb{R}, \times)$, la loi est bien interne, associative, commutative, et 1 est élément neutre.

Mais **l''élément 0 n''a pas de symétrique** : il n''existe aucun réel $x$ tel que $0 \times x = 1$.

La quatrième condition échoue donc, et $(\mathbb{R}, \times)$ **n''est pas un groupe**. En retirant zéro, on obtient bien un groupe.', NULL, 12),
    (v_chapitre_id, 'Simulation : est-ce un groupe ?', 4, 'interactif', '{
  "widget": "structure-groupe",
  "consigne": "Teste les quatre conditions sur plusieurs ensembles et lois. Cherche celle qui échoue, et pourquoi."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 5, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "Une loi est interne sur E lorsque :",
      "choix": [
        "elle est commutative",
        "le résultat reste dans E",
        "elle a un neutre",
        "elle est associative"
      ],
      "bonne": 1,
      "explication": "C''est la définition même : l''opération ne doit pas faire sortir de l''ensemble."
    },
    {
      "question": "Pour la loi $x * y = x + y - 3$ sur $\\mathbb{R}$, l''élément neutre est :",
      "choix": [
        "0",
        "3",
        "−3",
        "1"
      ],
      "bonne": 1,
      "explication": "On résout x + e − 3 = x, ce qui donne e = 3, et non 0."
    },
    {
      "question": "Un groupe est dit abélien lorsque :",
      "choix": [
        "la loi est interne",
        "la loi est commutative",
        "le neutre est 0",
        "tout élément est son propre symétrique"
      ],
      "bonne": 1,
      "explication": "La commutativité est la condition supplémentaire qui rend un groupe abélien."
    },
    {
      "question": "Pourquoi $(\\mathbb{R}, \\times)$ n''est-il pas un groupe ?",
      "choix": [
        "la loi n''est pas associative",
        "il n''y a pas de neutre",
        "zéro n''a pas de symétrique",
        "la loi n''est pas interne"
      ],
      "bonne": 2,
      "explication": "Aucun réel multiplié par 0 ne donne 1, donc la condition du symétrique échoue."
    },
    {
      "question": "Dans un groupe, la solution de $a * x = b$ est :",
      "choix": [
        "$x = b * a$",
        "$x = a^{-1} * b$",
        "$x = b - a$",
        "il n''y a pas toujours de solution"
      ],
      "bonne": 1,
      "explication": "On compose à gauche par le symétrique de a, ce qui isole x."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 4, La notion de groupe.';
END $s2c$;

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

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 6 : Les vecteurs du plan
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les vecteurs du plan', 6, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 6 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 6 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Combinaisons linéaires et base du plan', 1, 'texte', 'Une **combinaison linéaire** de deux vecteurs $\vec{u}$ et $\vec{v}$ est un vecteur de la forme :

$$\vec{w} = \alpha \vec{u} + \beta \vec{v}$$

où $\alpha$ et $\beta$ sont des réels.

Un couple $(\vec{i}, \vec{j})$ de vecteurs **non colinéaires** forme une **base du plan**. Sa propriété fondamentale : tout vecteur $\vec{u}$ du plan s''écrit **de manière unique** :

$$\vec{u} = x\vec{i} + y\vec{j}$$

Le couple $(x ; y)$ s''appelle les **coordonnées** de $\vec{u}$ dans cette base.

Deux mots comptent. **Non colinéaires** : deux vecteurs portés par la même direction ne peuvent pas engendrer tout le plan. **Unique** : c''est ce qui permet d''identifier les coordonnées terme à terme dans une égalité vectorielle.

Une base est **orthonormée** lorsque $\vec{i} \perp \vec{j}$ et $\|\vec{i}\| = \|\vec{j}\| = 1$. Dans une telle base seulement :

$$\|\vec{u}\| = \sqrt{x^2 + y^2}$$

**Exercice corrigé**

Dans une base orthonormée, $\vec{u}(3 ; -4)$ et $\vec{v}(-1 ; 2)$. Calcule $\|\vec{u}\|$ puis les coordonnées de $\vec{w} = 2\vec{u} - 3\vec{v}$.

*Correction.* Pour la norme :

$$\|\vec{u}\| = \sqrt{3^2 + (-4)^2} = \sqrt{9+16} = \sqrt{25} = 5$$

Pour la combinaison, on calcule coordonnée par coordonnée.

Abscisse : $2 \times 3 - 3 \times (-1) = 6 + 3 = 9$.

Ordonnée : $2 \times (-4) - 3 \times 2 = -8 - 6 = -14$.

$$\vec{w}(9 ; -14)$$', NULL, 12),
    (v_chapitre_id, 'Simulation : base du plan et coordonnées', 2, 'interactif', '{
  "widget": "base-plan-coordonnees",
  "consigne": "Décompose un vecteur sur deux vecteurs de base. Rends-les colinéaires et vois la décomposition devenir impossible."
}', NULL, 10),
    (v_chapitre_id, 'Le déterminant et la colinéarité', 3, 'texte', 'Le **déterminant** de deux vecteurs $\vec{u}(x ; y)$ et $\vec{v}(x'' ; y'')$ est le nombre :

$$\det(\vec{u}, \vec{v}) = xy'' - x''y$$

On le calcule en croix, comme un produit en croix dont on prend la différence.

**Propriété fondamentale** :

$$\vec{u} \text{ et } \vec{v} \text{ sont colinéaires} \iff \det(\vec{u}, \vec{v}) = 0$$

C''est l''outil le plus rapide pour tester un alignement ou un parallélisme.

Pour montrer que trois points $A$, $B$ et $C$ sont **alignés**, il suffit de vérifier que $\det(\vec{AB}, \vec{AC}) = 0$.

Pour montrer que deux droites $(AB)$ et $(CD)$ sont **parallèles**, on vérifie que $\det(\vec{AB}, \vec{CD}) = 0$.

Attention à l''ordre dans le calcul : $xy'' - x''y$, et non $xy'' - xy''$. Une inversion donne le résultat opposé, mais la nullité, elle, ne change pas.

**Exercice corrigé**

Les points $A(1 ; 2)$, $B(4 ; 3)$ et $C(10 ; 5)$ sont-ils alignés ?

*Correction.* Calculons les deux vecteurs.

$$\vec{AB}(4-1 ; 3-2) = \vec{AB}(3 ; 1)$$

$$\vec{AC}(10-1 ; 5-2) = \vec{AC}(9 ; 3)$$

Le déterminant vaut :

$$\det(\vec{AB}, \vec{AC}) = 3 \times 3 - 9 \times 1 = 9 - 9 = 0$$

Le déterminant est nul, donc les vecteurs sont colinéaires, donc **les trois points sont alignés**.

On le voit aussi directement : $\vec{AC} = 3\vec{AB}$.', NULL, 12),
    (v_chapitre_id, 'Simulation : le déterminant et l''alignement', 4, 'interactif', '{
  "widget": "determinant-colinearite",
  "consigne": "Déplace trois points et surveille le déterminant. Il s''annule exactement au moment de l''alignement."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 6', 5, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Un couple de vecteurs forme une base du plan lorsqu''ils sont :",
      "choix": [
        "colinéaires",
        "non colinéaires",
        "orthogonaux",
        "de norme 1"
      ],
      "bonne": 1,
      "explication": "Deux vecteurs colinéaires ne peuvent pas engendrer tout le plan."
    },
    {
      "question": "Dans une base orthonormée, la norme de $\\vec{u}(3 ; -4)$ vaut :",
      "choix": [
        "5",
        "7",
        "1",
        "25"
      ],
      "bonne": 0,
      "explication": "La racine de 9 + 16 vaut 5. C''est le triplet (3 ; 4 ; 5)."
    },
    {
      "question": "Le déterminant de $\\vec{u}(x ; y)$ et $\\vec{v}(x'' ; y'')$ vaut :",
      "choix": [
        "$xx'' + yy''$",
        "$xy'' - x''y$",
        "$xy + x''y''$",
        "$xx'' - yy''$"
      ],
      "bonne": 1,
      "explication": "On calcule en croix et on prend la différence. La première expression est le produit scalaire."
    },
    {
      "question": "Deux vecteurs sont colinéaires si et seulement si leur déterminant est :",
      "choix": [
        "positif",
        "négatif",
        "nul",
        "égal à 1"
      ],
      "bonne": 2,
      "explication": "C''est le test le plus rapide pour l''alignement et le parallélisme."
    },
    {
      "question": "Les coordonnées de $2\\vec{u} - 3\\vec{v}$ avec $\\vec{u}(3;-4)$ et $\\vec{v}(-1;2)$ sont :",
      "choix": [
        "$(9 ; -14)$",
        "$(3 ; -2)$",
        "$(9 ; -2)$",
        "$(3 ; -14)$"
      ],
      "bonne": 0,
      "explication": "On calcule coordonnée par coordonnée : 6 + 3 = 9 et −8 − 6 = −14."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 6, Les vecteurs du plan.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 7 : Les angles inscrits et les polygones réguliers
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles inscrits et les polygones réguliers', 7, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 7 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 7 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'L''angle inscrit et l''angle au centre', 1, 'texte', 'Dans un cercle, un **angle inscrit** a son sommet **sur** le cercle, et un **angle au centre** a son sommet au centre.

**Théorème de l''angle inscrit.** Un angle inscrit vaut la **moitié** de l''angle au centre qui intercepte le même arc.

$$\widehat{\text{inscrit}} = \frac{1}{2} \widehat{\text{au centre}}$$

Conséquence immédiate : deux angles inscrits qui interceptent le **même arc** sont **égaux**, où que soient leurs sommets sur le cercle. C''est ce qui rend le théorème si utile.

Autre conséquence, que tu connais déjà : un angle inscrit qui intercepte un **demi-cercle** vaut 90°, puisque l''angle au centre correspondant est un angle plat. C''est pourquoi un triangle inscrit dans un cercle dont un côté est un diamètre est rectangle.

**L''angle entre une corde et une demi-tangente** a la même mesure que l''angle inscrit interceptant le même arc. C''est le cas limite où l''un des côtés de l''angle inscrit devient tangent.

**Exercice corrigé**

Dans un cercle de centre $O$, l''angle au centre $\widehat{AOB}$ mesure 110°. Quelle est la mesure de l''angle inscrit $\widehat{AMB}$, pour $M$ sur le grand arc ?

*Correction.* L''angle inscrit $\widehat{AMB}$ et l''angle au centre $\widehat{AOB}$ interceptent le même arc $AB$.

D''après le théorème de l''angle inscrit :

$$\widehat{AMB} = \frac{110°}{2} = 55°$$

Et cette mesure ne dépend pas de la position de $M$ sur ce grand arc : tous les points donnent 55°.

Remarque : si $M$ était sur le **petit** arc, l''angle au centre à considérer serait l''angle rentrant $360 - 110 = 250°$, et l''angle inscrit vaudrait 125°. Les deux positions donnent des angles supplémentaires.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''angle inscrit', 2, 'interactif', '{
  "widget": "angle-inscrit-centre",
  "consigne": "Fais glisser le sommet de l''angle inscrit sur le cercle. Sa mesure ne bouge pas tant qu''il intercepte le même arc."
}', NULL, 10),
    (v_chapitre_id, 'Quadrilatère inscriptible et polygones réguliers', 3, 'texte', '**Quadrilatère inscriptible.** Un quadrilatère convexe est inscriptible dans un cercle si et seulement si ses **angles opposés sont supplémentaires** :

$$\widehat{A} + \widehat{C} = 180° \qquad \widehat{B} + \widehat{D} = 180°$$

C''est une conséquence directe du théorème de l''angle inscrit. Pour un quadrilatère **croisé**, la condition devient l''égalité de deux angles opposés.

Ce critère sert dans les deux sens : pour calculer un angle quand on sait que le quadrilatère est inscriptible, et pour démontrer qu''il l''est quand on connaît les angles.

**Polygones réguliers.** Pour un polygone régulier à $n$ côtés, avec $n \leqslant 12$ au programme, l''angle au centre vaut :

$$\alpha = \frac{360°}{n}$$

La construction se fait à la règle et au compas pour certains cas, ou au rapporteur en reportant l''angle au centre $n$ fois.

Les cas constructibles au compas seul sont le triangle équilatéral, le carré, l''hexagone, l''octogone et le dodécagone, par bissections successives.

**Exercice corrigé**

Dans un quadrilatère $ABCD$ inscrit dans un cercle, $\widehat{A} = 75°$ et $\widehat{B} = 95°$. Calcule $\widehat{C}$ et $\widehat{D}$.

*Correction.* Le quadrilatère est inscrit, donc ses angles opposés sont supplémentaires.

$$\widehat{C} = 180° - \widehat{A} = 180° - 75° = 105°$$

$$\widehat{D} = 180° - \widehat{B} = 180° - 95° = 85°$$

Contrôle : la somme des quatre angles d''un quadrilatère vaut 360°.

$$75 + 95 + 105 + 85 = 360$$

C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : quadrilatère inscriptible et polygones', 4, 'interactif', '{
  "widget": "quadrilatere-inscriptible",
  "consigne": "Déforme le quadrilatère et surveille la somme des angles opposés. Construis ensuite un polygone régulier par report de l''angle au centre."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "Un angle inscrit vaut :",
      "choix": [
        "le double de l''angle au centre",
        "la moitié de l''angle au centre",
        "autant que l''angle au centre",
        "90 degrés toujours"
      ],
      "bonne": 1,
      "explication": "C''est le théorème de l''angle inscrit, à condition qu''ils interceptent le même arc."
    },
    {
      "question": "Si l''angle au centre vaut 110°, l''angle inscrit interceptant le même arc vaut :",
      "choix": [
        "220°",
        "55°",
        "110°",
        "70°"
      ],
      "bonne": 1,
      "explication": "La moitié de 110 vaut 55 degrés, et cela ne dépend pas de la position du sommet sur l''arc."
    },
    {
      "question": "Deux angles inscrits interceptant le même arc sont :",
      "choix": [
        "supplémentaires",
        "égaux",
        "complémentaires",
        "opposés"
      ],
      "bonne": 1,
      "explication": "Ils valent tous deux la moitié du même angle au centre."
    },
    {
      "question": "Un quadrilatère convexe est inscriptible si et seulement si :",
      "choix": [
        "ses côtés sont égaux",
        "ses angles opposés sont supplémentaires",
        "ses diagonales sont égales",
        "il a un centre de symétrie"
      ],
      "bonne": 1,
      "explication": "La somme de deux angles opposés doit valoir 180 degrés."
    },
    {
      "question": "L''angle au centre d''un polygone régulier à n côtés vaut :",
      "choix": [
        "$\\dfrac{180}{n}$",
        "$\\dfrac{360}{n}$",
        "$180 - \\dfrac{360}{n}$",
        "$n \\times 360$"
      ],
      "bonne": 1,
      "explication": "Les n angles au centre se partagent le tour complet."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Les angles inscrits et les polygones réguliers.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 8 : Les angles orientés et la trigonométrie
-- Module 19 : Configurations et transformations élémentaires du plan, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles orientés et la trigonométrie', 8, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 8 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 8 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le cercle trigonométrique et le radian', 1, 'texte', 'Le **cercle trigonométrique** est le cercle de centre $O$ et de rayon 1, muni d''un sens direct, celui inverse des aiguilles d''une montre.

Le **radian** est une unité d''angle définie par :

$$\pi \text{ rad} = 180°$$

D''où les conversions usuelles : $90° = \dfrac{\pi}{2}$, $60° = \dfrac{\pi}{3}$, $45° = \dfrac{\pi}{4}$, $30° = \dfrac{\pi}{6}$.

L''intérêt du radian apparaît dans la **longueur d''un arc**. Pour un cercle de rayon $R$ et un angle $\alpha$ **en radians** :

$$\ell = R\alpha$$

Formule remarquablement simple, qui ne vaut qu''en radians. En degrés, il faudrait repasser par la fraction du tour.

La **mesure principale** d''un angle orienté est celle qui appartient à l''intervalle $]-\pi ; \pi]$. Pour la trouver, on ajoute ou on retire des multiples de $2\pi$ jusqu''à tomber dans cet intervalle.

**Exercice corrigé**

Donne la mesure principale de l''angle $\dfrac{25\pi}{6}$, puis la longueur d''un arc de rayon 6 cm intercepté par un angle de $\dfrac{\pi}{3}$.

*Correction.* On retire des multiples de $2\pi = \dfrac{12\pi}{6}$ :

$$\frac{25\pi}{6} - \frac{12\pi}{6} = \frac{13\pi}{6} \qquad \frac{13\pi}{6} - \frac{12\pi}{6} = \frac{\pi}{6}$$

Comme $\dfrac{\pi}{6}$ appartient à $]-\pi ; \pi]$, c''est la **mesure principale**.

Pour l''arc :

$$\ell = R\alpha = 6 \times \frac{\pi}{3} = 2\pi \approx 6{,}28 \text{ cm}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : du degré au radian', 2, 'interactif', '{
  "widget": "cercle-trigonometrique-radian",
  "consigne": "Fais tourner le point sur le cercle et lis l''angle en degrés et en radians. La mesure principale se calcule au passage."
}', NULL, 10),
    (v_chapitre_id, 'Les relations trigonométriques fondamentales', 3, 'texte', 'Pour un réel $x$ dont le point image sur le cercle trigonométrique est $M$, on définit $\cos x$ comme l''abscisse de $M$, et $\sin x$ comme son ordonnée.

Comme $M$ est sur le cercle de rayon 1, le théorème de Pythagore donne immédiatement la relation fondamentale :

$$\cos^2 x + \sin^2 x = 1$$

La **tangente** se définit, lorsque $\cos x \neq 0$, par :

$$\tan x = \frac{\sin x}{\cos x}$$

Et en divisant la relation fondamentale par $\cos^2 x$, on obtient :

$$1 + \tan^2 x = \frac{1}{\cos^2 x}$$

Ces trois relations permettent de calculer l''une des trois fonctions à partir d''une autre, à condition de connaître le **signe** cherché, que donne le quadrant.

**Exercice corrigé**

On sait que $\sin x = \dfrac{3}{5}$ et que $x$ appartient au premier quadrant. Calcule $\cos x$ et $\tan x$.

*Correction.* D''après la relation fondamentale :

$$\cos^2 x = 1 - \sin^2 x = 1 - \frac{9}{25} = \frac{16}{25}$$

Donc $\cos x = \pm \dfrac{4}{5}$. Dans le premier quadrant, le cosinus est **positif** :

$$\cos x = \frac{4}{5}$$

Puis :

$$\tan x = \frac{\sin x}{\cos x} = \frac{3/5}{4/5} = \frac{3}{4}$$

L''étape du signe est celle que les correcteurs vérifient : sans le quadrant, on ne peut pas conclure.', NULL, 12),
    (v_chapitre_id, 'Simulation : cosinus, sinus et tangente', 4, 'interactif', '{
  "widget": "relations-trigonometriques",
  "consigne": "Déplace le point sur le cercle et lis les trois valeurs. La relation fondamentale reste vraie partout."
}', NULL, 10),
    (v_chapitre_id, 'Les angles associés', 5, 'texte', 'Six transformations de $x$ donnent des relations à connaître. Elles se lisent toutes sur le cercle trigonométrique, par symétrie.

**$-x$**, symétrique par rapport à l''axe des abscisses :

$$\cos(-x) = \cos x \qquad \sin(-x) = -\sin x$$

**$\pi - x$**, symétrique par rapport à l''axe des ordonnées :

$$\cos(\pi - x) = -\cos x \qquad \sin(\pi - x) = \sin x$$

**$\pi + x$**, symétrique par rapport à l''origine :

$$\cos(\pi + x) = -\cos x \qquad \sin(\pi + x) = -\sin x$$

**$x + 2\pi$**, un tour complet, ne change rien :

$$\cos(x + 2\pi) = \cos x \qquad \sin(x+2\pi) = \sin x$$

**$\dfrac{\pi}{2} - x$**, qui échange les deux :

$$\cos\left(\frac{\pi}{2}-x\right) = \sin x \qquad \sin\left(\frac{\pi}{2}-x\right) = \cos x$$

**$\dfrac{\pi}{2} + x$** :

$$\cos\left(\frac{\pi}{2}+x\right) = -\sin x \qquad \sin\left(\frac{\pi}{2}+x\right) = \cos x$$

Ne les apprends pas par cœur : dessine le cercle, place le point, et lis le signe et la coordonnée. C''est plus sûr et plus rapide.

**Exercice corrigé**

Sachant que $\cos\dfrac{\pi}{3} = \dfrac{1}{2}$, calcule $\cos\dfrac{2\pi}{3}$ et $\sin\dfrac{5\pi}{6}$.

*Correction.* Pour le premier, on remarque que $\dfrac{2\pi}{3} = \pi - \dfrac{\pi}{3}$ :

$$\cos\frac{2\pi}{3} = -\cos\frac{\pi}{3} = -\frac{1}{2}$$

Pour le second, $\dfrac{5\pi}{6} = \pi - \dfrac{\pi}{6}$, et le sinus se conserve :

$$\sin\frac{5\pi}{6} = \sin\frac{\pi}{6} = \frac{1}{2}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : les angles associés', 6, 'interactif', '{
  "widget": "angles-associes",
  "consigne": "Choisis la transformation et vois le point image se déplacer par symétrie. Les signes se lisent sur les coordonnées."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 7, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "Combien vaut $\\pi$ radians en degrés ?",
      "choix": [
        "90°",
        "180°",
        "360°",
        "60°"
      ],
      "bonne": 1,
      "explication": "C''est la définition du radian, et toutes les conversions en découlent."
    },
    {
      "question": "La longueur d''un arc de rayon R et d''angle α en radians vaut :",
      "choix": [
        "$R + \\alpha$",
        "$R\\alpha$",
        "$\\dfrac{\\alpha}{360} \\times 2\\pi R$",
        "$\\dfrac{R}{\\alpha}$"
      ],
      "bonne": 1,
      "explication": "C''est l''intérêt du radian. La troisième formule est la version en degrés."
    },
    {
      "question": "La mesure principale appartient à l''intervalle :",
      "choix": [
        "$[0 ; 2\\pi[$",
        "$]-\\pi ; \\pi]$",
        "$[-\\pi ; \\pi[$",
        "$[0 ; \\pi]$"
      ],
      "bonne": 1,
      "explication": "On ajoute ou retire des multiples de 2π jusqu''à tomber dans cet intervalle."
    },
    {
      "question": "Si $\\sin x = \\dfrac{3}{5}$ et x est dans le premier quadrant, alors $\\cos x$ vaut :",
      "choix": [
        "$\\dfrac{4}{5}$",
        "$-\\dfrac{4}{5}$",
        "$\\dfrac{2}{5}$",
        "$\\dfrac{16}{25}$"
      ],
      "bonne": 0,
      "explication": "Le carré vaut 16/25, et le cosinus est positif dans le premier quadrant."
    },
    {
      "question": "$\\cos(\\pi - x)$ vaut :",
      "choix": [
        "$\\cos x$",
        "$-\\cos x$",
        "$\\sin x$",
        "$-\\sin x$"
      ],
      "bonne": 1,
      "explication": "La symétrie par rapport à l''axe des ordonnées change le signe de l''abscisse."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 8, Les angles orientés et la trigonométrie.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 9 : Le produit scalaire
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le produit scalaire', 9, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 9 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 9 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les quatre expressions du produit scalaire', 1, 'texte', 'Le produit scalaire de deux vecteurs est un **nombre**, pas un vecteur. Il s''exprime de quatre façons, et savoir choisir la bonne fait gagner beaucoup de temps.

**Expression trigonométrique**, quand on connaît longueurs et angles :

$$\vec{u} \cdot \vec{v} = \|\vec{u}\| \times \|\vec{v}\| \times \cos(\vec{u}, \vec{v})$$

**Expression par projeté orthogonal**, en présence d''angles droits, avec $H$ le projeté de $C$ sur $(AB)$ :

$$\vec{AB} \cdot \vec{AC} = \vec{AB} \cdot \vec{AH}$$

**Expression par les normes**, pour les calculs purement métriques :

$$\vec{u} \cdot \vec{v} = \frac{1}{2}\left[\|\vec{u}\|^2 + \|\vec{v}\|^2 - \|\vec{u}-\vec{v}\|^2\right]$$

**Expression analytique**, en base orthonormée, quand on a les coordonnées :

$$\vec{u} \cdot \vec{v} = xx'' + yy''$$

Deux propriétés essentielles :

$$\vec{u} \perp \vec{v} \iff \vec{u} \cdot \vec{v} = 0 \qquad \vec{u}^{\,2} = \|\vec{u}\|^2$$

**Exercice corrigé**

Dans une base orthonormée, $\vec{u}(3 ; -2)$ et $\vec{v}(4 ; 6)$. Calcule leur produit scalaire et conclus.

*Correction.* L''expression analytique est la plus directe ici :

$$\vec{u} \cdot \vec{v} = 3 \times 4 + (-2) \times 6 = 12 - 12 = 0$$

Le produit scalaire est nul, donc **les deux vecteurs sont orthogonaux**.

Remarque : ne confonds pas avec le déterminant, $3 \times 6 - 4 \times (-2) = 18 + 8 = 26$, qui n''est pas nul. Les vecteurs sont donc orthogonaux mais pas colinéaires, ce qui est cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre expressions', 2, 'interactif', '{
  "widget": "produit-scalaire-expressions",
  "consigne": "Le même couple de vecteurs calculé de quatre façons. Les quatre résultats coïncident toujours."
}', NULL, 10),
    (v_chapitre_id, 'Les relations métriques dans un triangle', 3, 'texte', 'Le produit scalaire donne trois relations qui achèvent l''étude du triangle. On note $a = BC$, $b = AC$, $c = AB$, $\mathcal{A}$ l''aire et $R$ le rayon du cercle circonscrit.

**Théorème d''Al-Kashi**, qui généralise Pythagore à tout triangle :

$$a^2 = b^2 + c^2 - 2bc\cos\widehat{A}$$

Quand $\widehat{A} = 90°$, le cosinus s''annule et on retrouve exactement Pythagore. C''est la bonne façon de retenir la formule.

**Aire et loi des sinus** :

$$\mathcal{A} = \frac{1}{2}bc\sin\widehat{A} \qquad \frac{a}{\sin\widehat{A}} = \frac{b}{\sin\widehat{B}} = \frac{c}{\sin\widehat{C}} = \frac{abc}{2\mathcal{A}} = 2R$$

**Théorème de la médiane**, avec $A''$ milieu de $[BC]$ :

$$AB^2 + AC^2 = 2AA''^2 + \frac{BC^2}{2} \qquad \vec{AB} \cdot \vec{AC} = AA''^2 - \frac{BC^2}{4}$$

Le choix de la formule dépend des données. Deux côtés et l''angle entre eux : Al-Kashi. Un côté et deux angles : loi des sinus. Une médiane : théorème de la médiane.

**Exercice corrigé**

Dans un triangle, $b = 5$ cm, $c = 8$ cm et $\widehat{A} = 60°$. Calcule $a$.

*Correction.* On connaît deux côtés et l''angle compris entre eux : c''est Al-Kashi.

$$a^2 = 5^2 + 8^2 - 2 \times 5 \times 8 \times \cos 60°$$

Or $\cos 60° = \dfrac{1}{2}$ :

$$a^2 = 25 + 64 - 80 \times \frac{1}{2} = 89 - 40 = 49$$

$$a = 7 \text{ cm}$$

Contrôle de bon sens : $a = 7$ est compris entre $8 - 5 = 3$ et $8 + 5 = 13$, comme l''exige l''inégalité triangulaire.', NULL, 12),
    (v_chapitre_id, 'Simulation : Al-Kashi et la loi des sinus', 4, 'interactif', '{
  "widget": "relations-metriques-triangle",
  "consigne": "Déforme le triangle et surveille les deux formules. Rends l''angle droit et Al-Kashi redevient Pythagore."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 5, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Le produit scalaire de deux vecteurs est :",
      "choix": [
        "un vecteur",
        "un nombre",
        "un angle",
        "une longueur toujours positive"
      ],
      "bonne": 1,
      "explication": "C''est un nombre réel, qui peut d''ailleurs être négatif."
    },
    {
      "question": "En base orthonormée, le produit scalaire de $\\vec{u}(x;y)$ et $\\vec{v}(x'';y'')$ vaut :",
      "choix": [
        "$xy'' - x''y$",
        "$xx'' + yy''$",
        "$xx'' - yy''$",
        "$xy + x''y''$"
      ],
      "bonne": 1,
      "explication": "La première expression est le déterminant, qui teste la colinéarité, pas l''orthogonalité."
    },
    {
      "question": "$\\vec{u}(3;-2)$ et $\\vec{v}(4;6)$ sont :",
      "choix": [
        "colinéaires",
        "orthogonaux",
        "égaux",
        "opposés"
      ],
      "bonne": 1,
      "explication": "Leur produit scalaire vaut 12 − 12 = 0."
    },
    {
      "question": "Dans un triangle avec b = 5, c = 8 et l''angle A de 60°, le côté a vaut :",
      "choix": [
        "7 cm",
        "9 cm",
        "13 cm",
        "3 cm"
      ],
      "bonne": 0,
      "explication": "Al-Kashi donne a² = 25 + 64 − 40 = 49, donc a = 7 cm."
    },
    {
      "question": "Le théorème d''Al-Kashi se réduit à Pythagore quand :",
      "choix": [
        "le triangle est isocèle",
        "l''angle A vaut 90°",
        "le triangle est équilatéral",
        "jamais"
      ],
      "bonne": 1,
      "explication": "Le cosinus de 90 degrés est nul, et le terme correctif disparaît."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 9, Le produit scalaire.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 10 : Droites et cercles dans le plan
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Droites et cercles dans le plan', 10, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 10 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 10 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Représenter une droite dans le plan', 1, 'texte', 'Une droite $(D)$ passant par $A(x_0 ; y_0)$ et de vecteur directeur $\vec{u}(a ; b)$ se décrit de deux façons.

**La représentation paramétrique** suit le mouvement d''un point le long de la droite :

$$\begin{cases} x = x_0 + at \\ y = y_0 + bt \end{cases} \quad t \in \mathbb{R}$$

Chaque valeur du paramètre $t$ donne un point de la droite, et $t = 0$ redonne $A$.

**L''équation cartésienne** s''écrit :

$$ux + vy + w = 0$$

Deux lectures immédiates : le vecteur $(-v ; u)$ est un **vecteur directeur**, et le vecteur $(u ; v)$ est un **vecteur normal**, c''est-à-dire perpendiculaire à la droite.

Pour passer du paramétrique au cartésien, on élimine $t$ entre les deux équations.

**Exercice corrigé**

Donne une équation cartésienne de la droite passant par $A(1 ; 2)$ et de vecteur directeur $\vec{u}(3 ; -1)$.

*Correction.* Méthode par le déterminant : un point $M(x ; y)$ appartient à la droite si et seulement si $\vec{AM}$ et $\vec{u}$ sont colinéaires.

$$\vec{AM}(x-1 ; y-2)$$

$$\det(\vec{AM}, \vec{u}) = (x-1)(-1) - 3(y-2) = 0$$

$$-x + 1 - 3y + 6 = 0$$

$$-x - 3y + 7 = 0 \quad \text{ou} \quad x + 3y - 7 = 0$$

Vérification avec $A$ : $1 + 3 \times 2 - 7 = 0$. Le point appartient bien à la droite.

Contrôle du vecteur directeur : avec $u = 1$ et $v = 3$, le directeur est $(-3 ; 1)$, qui est bien colinéaire à $(3 ; -1)$.', NULL, 12),
    (v_chapitre_id, 'Simulation : paramétrique et cartésienne', 2, 'interactif', '{
  "widget": "droite-equations-2c",
  "consigne": "Fais varier le paramètre et vois le point parcourir la droite. L''équation cartésienne se déduit en éliminant t."
}', NULL, 10),
    (v_chapitre_id, 'L''équation d''un cercle', 3, 'texte', 'Le cercle de centre $\Omega(a ; b)$ et de rayon $R$ a pour équation :

$$(x-a)^2 + (y-b)^2 = R^2$$

C''est simplement la traduction de $\Omega M = R$, élevée au carré pour supprimer la racine.

En développant, on obtient la **forme développée** :

$$x^2 + y^2 - 2ax - 2by + c = 0$$

Pour retrouver le centre et le rayon à partir de cette forme, on complète les carrés en $x$ et en $y$. Si le second membre obtenu est négatif, l''équation ne décrit aucun cercle.

**Caractérisation par le diamètre.** Le cercle de diamètre $[AB]$ est l''ensemble des points $M$ tels que :

$$\vec{MA} \cdot \vec{MB} = 0$$

C''est la traduction vectorielle du fait qu''un angle inscrit dans un demi-cercle est droit.

**L''intersection d''une droite et d''un cercle** se trouve en résolvant le système de leurs deux équations, par substitution. On obtient une équation du second degré, dont le nombre de solutions donne la position relative : deux points, un seul, ou aucun.

**Exercice corrigé**

Détermine le centre et le rayon du cercle d''équation $x^2 + y^2 - 6x + 4y - 12 = 0$.

*Correction.* On complète les carrés.

Pour $x$ : $x^2 - 6x = (x-3)^2 - 9$.

Pour $y$ : $y^2 + 4y = (y+2)^2 - 4$.

L''équation devient :

$$(x-3)^2 - 9 + (y+2)^2 - 4 - 12 = 0$$

$$(x-3)^2 + (y+2)^2 = 25$$

**Le centre est $\Omega(3 ; -2)$ et le rayon vaut $\sqrt{25} = 5$.**

Attention au signe : dans $(y+2)^2$, l''ordonnée du centre est $-2$, et non $+2$.', NULL, 12),
    (v_chapitre_id, 'Simulation : équation de cercle et intersections', 4, 'interactif', '{
  "widget": "cercle-equation-2c",
  "consigne": "Complète les carrés pour retrouver centre et rayon, puis coupe le cercle par une droite et compte les points."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 5, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "Dans l''équation $ux + vy + w = 0$, un vecteur normal est :",
      "choix": [
        "$(u ; v)$",
        "$(-v ; u)$",
        "$(w ; 0)$",
        "$(v ; u)$"
      ],
      "bonne": 0,
      "explication": "Le couple des coefficients donne le vecteur normal, et (−v ; u) donne le directeur."
    },
    {
      "question": "Une équation cartésienne de la droite passant par $A(1;2)$ de directeur $\\vec{u}(3;-1)$ est :",
      "choix": [
        "$x + 3y - 7 = 0$",
        "$3x - y + 1 = 0$",
        "$x - 3y + 5 = 0$",
        "$3x + y - 5 = 0$"
      ],
      "bonne": 0,
      "explication": "On annule le déterminant de AM et de u, et on vérifie que A satisfait l''équation."
    },
    {
      "question": "L''équation d''un cercle de centre $\\Omega(a;b)$ et de rayon R est :",
      "choix": [
        "$(x-a)^2 + (y-b)^2 = R$",
        "$(x-a)^2 + (y-b)^2 = R^2$",
        "$(x+a)^2 + (y+b)^2 = R^2$",
        "$x^2 + y^2 = R^2$"
      ],
      "bonne": 1,
      "explication": "C''est la traduction de la distance au centre, élevée au carré."
    },
    {
      "question": "Le cercle $x^2 + y^2 - 6x + 4y - 12 = 0$ a pour centre :",
      "choix": [
        "$(3 ; -2)$",
        "$(-3 ; 2)$",
        "$(6 ; -4)$",
        "$(3 ; 2)$"
      ],
      "bonne": 0,
      "explication": "En complétant les carrés, on obtient (x − 3)² + (y + 2)² = 25, donc le centre est (3 ; −2)."
    },
    {
      "question": "Le cercle de diamètre [AB] est l''ensemble des M tels que :",
      "choix": [
        "$MA = MB$",
        "$\\vec{MA} \\cdot \\vec{MB} = 0$",
        "$MA + MB = AB$",
        "$\\det(\\vec{MA}, \\vec{MB}) = 0$"
      ],
      "bonne": 1,
      "explication": "C''est la traduction vectorielle de l''angle droit inscrit dans un demi-cercle."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 10, Droites et cercles dans le plan.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 11 : Les transformations du plan
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les transformations du plan', 11, 'Module 19 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 11 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 11 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les isométries du plan', 1, 'texte', 'Une **isométrie** est une transformation qui conserve les distances. Quatre sont au programme.

La **symétrie orthogonale** d''axe $(d)$ : chaque point a pour image son symétrique par pliage. Elle retourne la figure.

La **symétrie centrale** de centre $O$ : c''est la rotation d''un demi-tour autour de $O$.

La **translation** de vecteur $\vec{u}$ : tous les points glissent de la même façon.

La **rotation** de centre $O$ et d''angle $\theta$, dans le plan orienté : chaque point tourne de $\theta$ autour de $O$, en conservant sa distance au centre.

Toutes conservent les distances, les angles, l''alignement, le parallélisme, les aires et les cercles. Elles diffèrent par ce qu''elles laissent fixe : un axe entier pour la symétrie orthogonale, un seul point pour la symétrie centrale et la rotation, aucun point pour une translation non nulle.

**Exercice corrigé**

Quelle transformation envoie un triangle sur un triangle superposable, sans le retourner, et en laissant un seul point fixe ?

*Correction.* Conserver les distances sans retourner la figure écarte la **symétrie orthogonale**, qui inverse le sens de parcours.

Laisser un point fixe écarte la **translation**, qui n''en laisse aucun si son vecteur est non nul.

Restent la **rotation** et la **symétrie centrale**, cette dernière étant d''ailleurs la rotation d''angle $180°$.

La réponse est donc une **rotation** de centre ce point fixe.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre isométries', 2, 'interactif', '{
  "widget": "isometries-plan",
  "consigne": "Applique chaque transformation à la même figure et compare. Repère les points fixes et le sens de parcours."
}', NULL, 10),
    (v_chapitre_id, 'L''homothétie et ses usages', 3, 'texte', 'L''**homothétie** de centre $O$ et de rapport $k$, avec $k \neq 0$, associe à tout point $M$ le point $M''$ tel que :

$$\vec{OM''} = k\,\vec{OM}$$

Elle n''est pas une isométrie : elle **multiplie les longueurs par $|k|$**. Les aires, elles, sont multipliées par $k^2$.

Elle conserve en revanche les angles, l''alignement et le parallélisme. Une droite et son image sont toujours parallèles.

Le signe de $k$ compte. Si $k > 0$, l''image est du même côté du centre. Si $k < 0$, elle est de l''autre côté, et la figure est retournée par le centre. Pour $k = -1$, on retrouve exactement la symétrie centrale.

Ces transformations servent à trois choses au programme : construire des images, déterminer des **lieux géométriques**, et résoudre des problèmes de **chemin minimum**, d''alignement ou de position de droites.

Le problème du chemin minimum est le plus élégant. Pour trouver le plus court chemin d''un point $A$ à un point $B$ en touchant une droite $(d)$, on remplace $B$ par son symétrique $B''$ par rapport à $(d)$. Le chemin le plus court passe alors par l''intersection de $[AB'']$ avec $(d)$, puisqu''une ligne droite est le plus court chemin.

**Exercice corrigé**

Une homothétie de centre $O$ et de rapport $k = 3$ transforme un triangle d''aire 5 cm². Quelle est l''aire du triangle image ?

*Correction.* L''homothétie multiplie les longueurs par $|k| = 3$.

Les aires, elles, sont multipliées par $k^2$, puisqu''une aire est un produit de deux longueurs :

$$\mathcal{A}'' = 3^2 \times 5 = 9 \times 5 = 45 \text{ cm}^2$$

**L''aire du triangle image est de 45 cm².**

L''erreur à éviter serait de multiplier par 3, ce qui donnerait 15 cm². Le facteur est bien le carré du rapport.', NULL, 12),
    (v_chapitre_id, 'Simulation : homothétie et chemin minimum', 4, 'interactif', '{
  "widget": "homothetie-chemin-minimum",
  "consigne": "Change le rapport, y compris en négatif, et regarde la figure grandir ou se retourner. Résous ensuite un chemin minimum par symétrie."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 11', 5, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "Laquelle de ces transformations retourne la figure ?",
      "choix": [
        "la translation",
        "la symétrie orthogonale",
        "la rotation",
        "l''homothétie de rapport positif"
      ],
      "bonne": 1,
      "explication": "Elle agit comme un miroir et inverse le sens de parcours des sommets."
    },
    {
      "question": "La symétrie centrale est aussi :",
      "choix": [
        "une translation",
        "une rotation d''angle 180°",
        "une homothétie de rapport 2",
        "une symétrie orthogonale"
      ],
      "bonne": 1,
      "explication": "C''est le demi-tour autour du centre, et c''est aussi l''homothétie de rapport −1."
    },
    {
      "question": "Une homothétie de rapport k multiplie les aires par :",
      "choix": [
        "$k$",
        "$k^2$",
        "$2k$",
        "$|k|$"
      ],
      "bonne": 1,
      "explication": "Une aire est un produit de deux longueurs, chacune multipliée par k."
    },
    {
      "question": "Une homothétie de rapport 3 transforme un triangle d''aire 5 cm². L''aire image vaut :",
      "choix": [
        "15 cm²",
        "45 cm²",
        "8 cm²",
        "5 cm²"
      ],
      "bonne": 1,
      "explication": "9 × 5 = 45 cm². Multiplier par 3 seulement est l''erreur classique."
    },
    {
      "question": "Pour trouver le plus court chemin de A à B en touchant une droite (d), on utilise :",
      "choix": [
        "une translation",
        "le symétrique de B par rapport à (d)",
        "une homothétie",
        "la médiatrice de [AB]"
      ],
      "bonne": 1,
      "explication": "Le chemin devient alors une ligne droite, qui est le plus court chemin."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 11, Les transformations du plan.';
END $s2c$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 12 : La géométrie dans l'espace
-- Module 20 : Géométrie dans l'espace, 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La géométrie dans l''espace', 12, 'Module 20 : Géométrie dans l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 12 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 12 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les axiomes d''incidence', 1, 'texte', 'La géométrie de l''espace repose sur deux axiomes, admis sans démonstration.

**Par deux points distincts passe une unique droite.**

**Par trois points non alignés passe un unique plan.**

Le mot **non alignés** est essentiel. Si les trois points sont alignés, une infinité de plans les contiennent : imagine une porte qui tourne autour de ses gonds, tous ses plans contiennent la même droite.

Deux conséquences utiles pour déterminer un plan. Un plan est aussi défini par une droite et un point hors de cette droite, ou par deux droites sécantes, ou par deux droites parallèles distinctes.

Le repérage dans l''espace est hors programme en 2nde C.

**Exercice corrigé**

Combien de plans passent par trois points alignés ? Et par une droite et un point hors de cette droite ?

*Correction.* Par trois points alignés, il passe une **infinité** de plans. L''axiome exige des points non alignés, et c''est précisément pourquoi.

Par une droite $(d)$ et un point $A$ hors de $(d)$, il passe un **unique** plan. En effet, on peut choisir deux points distincts sur $(d)$ : avec $A$, cela fait trois points non alignés, puisque $A$ n''est pas sur $(d)$. L''axiome s''applique.', NULL, 12),
    (v_chapitre_id, 'Simulation : déterminer un plan', 2, 'interactif', '{
  "widget": "axiomes-incidence-espace",
  "consigne": "Place des points et des droites dans l''espace et vois quand le plan devient unique. Aligne les trois points pour voir l''infinité."
}', NULL, 10),
    (v_chapitre_id, 'Les positions relatives dans l''espace', 3, 'texte', 'Trois tableaux à connaître, et le pavé droit permet de tout visualiser.

**Deux droites.** Elles sont **coplanaires**, et alors sécantes ou parallèles ; ou **non coplanaires**, et alors elles ne se rencontrent jamais sans être parallèles.

**Une droite et un plan.** Trois cas. La droite est **incluse** dans le plan. Elle lui est **strictement parallèle**, sans aucun point commun. Elle lui est **sécante**, en exactement un point.

**Deux plans.** Deux cas seulement. Ils sont **parallèles**, confondus ou strictement parallèles. Ou ils sont **sécants**, et leur intersection est alors une **droite**, jamais un point.

Ce dernier point est celui que les élèves ratent le plus. Deux plans qui se coupent le font toujours selon une droite entière.

**Exercice corrigé**

Dans un cube $ABCDEFGH$, précise la position relative de la droite $(AE)$ et du plan $(BCGF)$, puis celle des plans $(ABCD)$ et $(ABFE)$.

*Correction.* La droite $(AE)$ est une arête verticale de la face avant gauche. Le plan $(BCGF)$ est la face de droite.

$(AE)$ n''a aucun point commun avec cette face, et elle est parallèle aux arêtes verticales $(BF)$ et $(CG)$ qui y sont contenues. Donc $(AE)$ est **strictement parallèle** au plan $(BCGF)$.

Pour les deux plans : $(ABCD)$ est la face du bas, $(ABFE)$ une face verticale. Ils se rencontrent, donc ils sont sécants, et leur intersection est la droite $(AB)$, qui est l''arête commune.', NULL, 12),
    (v_chapitre_id, 'Simulation : positions relatives dans le cube', 4, 'interactif', '{
  "widget": "positions-relatives-cube",
  "consigne": "Choisis deux éléments du cube, arêtes ou faces, et vois leur position relative s''afficher avec la justification."
}', NULL, 10),
    (v_chapitre_id, 'Le cube et les positions relatives', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" width="400" height="260">
  <rect x="0" y="0" width="400" height="260" fill="#ffffff"/>
  <polygon points="80,200 220,200 280,150 140,150" fill="#dbeafe" fill-opacity="0.55" stroke="#2563eb" stroke-width="1.6"/>
  <polygon points="80,80 220,80 280,30 140,30" fill="#dbeafe" fill-opacity="0.35" stroke="#2563eb" stroke-width="1.6"/>
  <line x1="80" y1="200" x2="80" y2="80" stroke="#b91c1c" stroke-width="2.4"/>
  <line x1="220" y1="200" x2="220" y2="80" stroke="#334155" stroke-width="1.6"/>
  <line x1="280" y1="150" x2="280" y2="30" stroke="#334155" stroke-width="1.6"/>
  <line x1="140" y1="150" x2="140" y2="30" stroke="#334155" stroke-width="1.6" stroke-dasharray="4 3"/>
  <polygon points="220,200 280,150 280,30 220,80" fill="#bbf7d0" fill-opacity="0.45" stroke="#14532d" stroke-width="1.6"/>
  <circle cx="80" cy="200" r="3.5" fill="#0f172a"/><text x="66" y="214" font-size="11" font-weight="700" fill="#0f172a">A</text>
  <circle cx="220" cy="200" r="3.5" fill="#0f172a"/><text x="218" y="216" font-size="11" font-weight="700" fill="#0f172a">B</text>
  <circle cx="280" cy="150" r="3.5" fill="#0f172a"/><text x="286" y="156" font-size="11" font-weight="700" fill="#0f172a">C</text>
  <circle cx="140" cy="150" r="3.5" fill="#0f172a"/><text x="126" y="146" font-size="11" font-weight="700" fill="#0f172a">D</text>
  <circle cx="80" cy="80" r="3.5" fill="#0f172a"/><text x="66" y="76" font-size="11" font-weight="700" fill="#0f172a">E</text>
  <circle cx="220" cy="80" r="3.5" fill="#0f172a"/><text x="222" y="74" font-size="11" font-weight="700" fill="#0f172a">F</text>
  <circle cx="280" cy="30" r="3.5" fill="#0f172a"/><text x="286" y="28" font-size="11" font-weight="700" fill="#0f172a">G</text>
  <circle cx="140" cy="30" r="3.5" fill="#0f172a"/><text x="126" y="26" font-size="11" font-weight="700" fill="#0f172a">H</text>
  <text x="20" y="140" font-size="10" fill="#7f1d1d">(AE)</text>
  <text x="300" y="110" font-size="10" fill="#14532d">plan (BCGF)</text>
  <text x="200" y="248" font-size="10" fill="#475569" text-anchor="middle">(AE) est strictement parallele au plan (BCGF)</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 12', 6, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Par trois points alignés passent :",
      "choix": [
        "un seul plan",
        "aucun plan",
        "une infinité de plans",
        "exactement deux plans"
      ],
      "bonne": 2,
      "explication": "C''est pourquoi l''axiome exige que les trois points soient non alignés."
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
      "explication": "Deux plans qui se rencontrent le font toujours selon une droite entière."
    },
    {
      "question": "Deux droites de l''espace qui ne sont ni sécantes ni parallèles sont :",
      "choix": [
        "confondues",
        "non coplanaires",
        "perpendiculaires",
        "impossibles"
      ],
      "bonne": 1,
      "explication": "Aucun plan ne les contient toutes les deux : c''est le cas propre à l''espace."
    },
    {
      "question": "Une droite et un plan peuvent être :",
      "choix": [
        "seulement sécants",
        "sécants, strictement parallèles, ou la droite incluse dans le plan",
        "toujours parallèles",
        "toujours perpendiculaires"
      ],
      "bonne": 1,
      "explication": "Trois cas, et le troisième correspond à une droite entièrement contenue dans le plan."
    },
    {
      "question": "Un plan est déterminé de façon unique par :",
      "choix": [
        "deux points",
        "une droite et un point hors de cette droite",
        "trois points alignés",
        "un seul point"
      ],
      "bonne": 1,
      "explication": "Deux points de la droite plus le point extérieur forment trois points non alignés."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 12, La géométrie dans l''espace.';
END $s2c$;

