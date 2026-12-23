-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 1 : Les calculs dans l'ensemble des nombres réels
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
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les calculs dans l''ensemble des nombres réels', 1, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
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
    (v_chapitre_id, 'L''ensemble ℝ et les radicaux', 1, 'texte', 'L''ensemble des nombres réels se note $\mathbb{R}$. Il contient tous les ensembles que tu connais :

$$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{D} \subset \mathbb{Q} \subset \mathbb{R}$$

Il contient en plus les nombres **irrationnels**, qui ne s''écrivent pas comme une fraction. Les plus célèbres sont $\sqrt{2}$ et $\pi$.

**Les radicaux.** Pour $a \geqslant 0$ et $b \geqslant 0$ :

$$\sqrt{ab} = \sqrt{a} \times \sqrt{b} \qquad \sqrt{\frac{a}{b}} = \frac{\sqrt{a}}{\sqrt{b}} \quad (b > 0)$$

Attention, il n''existe **aucune** règle pour $\sqrt{a + b}$. Écrire $\sqrt{9+16} = 3+4$ est faux : le vrai résultat est $\sqrt{25} = 5$.

**Rendre rationnel un dénominateur.** On multiplie haut et bas par l''**expression conjuguée** :

$$\frac{1}{\sqrt{a} + \sqrt{b}} = \frac{\sqrt{a} - \sqrt{b}}{a - b}$$

Cela marche grâce à l''identité $(x+y)(x-y) = x^2 - y^2$, qui fait disparaître les racines.

**Exercice corrigé**

Simplifie $\sqrt{50}$, puis rends rationnel le dénominateur de $\dfrac{3}{\sqrt{5} - \sqrt{2}}$.

*Correction.* Pour $\sqrt{50}$, on cherche le plus grand carré parfait qui divise 50 : c''est 25.

$$\sqrt{50} = \sqrt{25 \times 2} = \sqrt{25} \times \sqrt{2} = 5\sqrt{2}$$

Pour le quotient, on multiplie par le conjugué $\sqrt{5} + \sqrt{2}$ :

$$\frac{3}{\sqrt{5}-\sqrt{2}} = \frac{3(\sqrt{5}+\sqrt{2})}{(\sqrt{5}-\sqrt{2})(\sqrt{5}+\sqrt{2})} = \frac{3(\sqrt{5}+\sqrt{2})}{5-2} = \frac{3(\sqrt{5}+\sqrt{2})}{3} = \sqrt{5}+\sqrt{2}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : simplifier un radical', 2, 'interactif', '{
  "widget": "radicaux-conjugue",
  "consigne": "Extrais les carrés parfaits, puis fais disparaître la racine du dénominateur par l''expression conjuguée."
}', NULL, 10),
    (v_chapitre_id, 'Ordre, intervalles et valeur absolue', 3, 'texte', '**Comparer.** Pour comparer deux réels, le plus sûr est d''étudier le signe de leur différence :

$$a \leqslant b \iff a - b \leqslant 0$$

Ajouter un même nombre ne change pas le sens. Multiplier par $c$ conserve le sens si $c > 0$, et **l''inverse** si $c < 0$.

Pour $a$ et $b$ positifs :

$$a \leqslant b \iff a^2 \leqslant b^2 \iff \sqrt{a} \leqslant \sqrt{b}$$

Cette équivalence est fausse si l''un des deux est négatif : $-5 \leqslant 2$, mais $25 \geqslant 4$.

**Les intervalles** notent des ensembles de réels. Un crochet tourné vers l''intérieur inclut la borne, tourné vers l''extérieur il l''exclut. $[a ; b]$ est fermé, $]a ; b[$ est ouvert, et l''infini s''écrit toujours avec un crochet ouvert : $]-\infty ; a]$.

**La valeur absolue** se définit par :

$$|x| = x \text{ si } x \geqslant 0 \qquad |x| = -x \text{ si } x < 0$$

Propriétés : $|-x| = |x|$ et surtout $\sqrt{x^2} = |x|$, et non $x$. C''est l''erreur la plus fréquente du chapitre.

**Exercice corrigé**

Écris sans valeur absolue $A = |3 - \pi|$ et $B = \sqrt{(2 - \sqrt{5})^2}$.

*Correction.* On sait que $\pi \approx 3{,}14$, donc $3 - \pi$ est **négatif**. Donc :

$$A = -(3 - \pi) = \pi - 3$$

Pour $B$, on applique $\sqrt{x^2} = |x|$ :

$$B = |2 - \sqrt{5}|$$

Or $\sqrt{5} \approx 2{,}24$, donc $2 - \sqrt{5}$ est négatif :

$$B = \sqrt{5} - 2$$

Dans les deux cas, le réflexe est le même : déterminer le signe de l''expression avant d''enlever les barres.', NULL, 12),
    (v_chapitre_id, 'Simulation : valeur absolue et intervalles', 4, 'interactif', '{
  "widget": "valeur-absolue-intervalles",
  "consigne": "Place un nombre sur la droite et lis sa valeur absolue comme une distance à zéro. Les intervalles se colorent."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 5, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "Que vaut $\\sqrt{50}$ sous forme simplifiée ?",
      "choix": [
        "$5\\sqrt{2}$",
        "$25\\sqrt{2}$",
        "$2\\sqrt{5}$",
        "$10\\sqrt{5}$"
      ],
      "bonne": 0,
      "explication": "50 = 25 × 2, et la racine de 25 vaut 5. Donc 5 racine de 2."
    },
    {
      "question": "$\\sqrt{9 + 16}$ vaut :",
      "choix": [
        "7",
        "5",
        "25",
        "3 + 4"
      ],
      "bonne": 1,
      "explication": "Il n''existe aucune règle pour la racine d''une somme : il faut calculer 9 + 16 = 25, puis la racine, soit 5."
    },
    {
      "question": "$\\sqrt{x^2}$ est égal à :",
      "choix": [
        "$x$",
        "$|x|$",
        "$-x$",
        "$x^2$"
      ],
      "bonne": 1,
      "explication": "La racine carrée est toujours positive, donc le résultat est la valeur absolue de x."
    },
    {
      "question": "Si $c < 0$ et $a \\leqslant b$, alors :",
      "choix": [
        "$ac \\leqslant bc$",
        "$ac \\geqslant bc$",
        "$ac = bc$",
        "on ne peut rien dire"
      ],
      "bonne": 1,
      "explication": "Multiplier par un nombre négatif inverse le sens de l''inégalité."
    },
    {
      "question": "$|3 - \\pi|$ vaut :",
      "choix": [
        "$3 - \\pi$",
        "$\\pi - 3$",
        "$\\pi + 3$",
        "0"
      ],
      "bonne": 1,
      "explication": "Comme π dépasse 3, la quantité 3 − π est négative, et sa valeur absolue est son opposé."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 1, Les calculs dans l''ensemble des nombres réels.';
END $s2a$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 2 : Le calcul littéral et les produits remarquables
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
  WHERE programme_id = v_programme_id AND ordre = 2;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le calcul littéral et les produits remarquables', 2, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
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
    (v_chapitre_id, 'Les produits remarquables de degré 2 et 3', 1, 'texte', 'Aux trois identités de 4ème s''ajoutent, en 2nde A, celles de degré 3.

$$(a+b)^2 = a^2 + 2ab + b^2 \qquad (a-b)^2 = a^2 - 2ab + b^2 \qquad (a+b)(a-b) = a^2-b^2$$

$$(a+b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$$

$$(a-b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$

$$a^3 - b^3 = (a-b)(a^2 + ab + b^2)$$

Pour les cubes, remarque le rythme des coefficients : 1, 3, 3, 1. Et dans $(a-b)^3$, les signes alternent.

La dernière identité est la plus utile pour factoriser : une différence de deux cubes se factorise toujours, contrairement à une somme de deux carrés.

**Exercice corrigé**

Développe $(2x + 1)^3$, puis factorise $8x^3 - 27$.

*Correction.* Avec $a = 2x$ et $b = 1$ :

$$(2x+1)^3 = (2x)^3 + 3(2x)^2(1) + 3(2x)(1)^2 + 1^3 = 8x^3 + 12x^2 + 6x + 1$$

Pour la factorisation, on reconnaît $8x^3 = (2x)^3$ et $27 = 3^3$, donc $a = 2x$ et $b = 3$ :

$$8x^3 - 27 = (2x - 3)\big[(2x)^2 + (2x)(3) + 3^2\big] = (2x-3)(4x^2 + 6x + 9)$$', NULL, 12),
    (v_chapitre_id, 'Simulation : développer et factoriser', 2, 'interactif', '{
  "widget": "produits-remarquables-degre3",
  "consigne": "Choisis l''identité, puis assemble le développement terme à terme. Le contrôle se fait en redéveloppant."
}', NULL, 10),
    (v_chapitre_id, 'Simplifier une fraction rationnelle', 3, 'texte', 'Une **fraction rationnelle** est un quotient de deux polynômes. Pour la simplifier, on factorise le numérateur et le dénominateur, puis on supprime le facteur commun.

Mais attention : **il faut toujours préciser la condition d''existence**, c''est-à-dire les valeurs qui annulent le dénominateur. Elles sont interdites, et la simplification ne les fait pas disparaître.

Si l''on écrit $\dfrac{x^2-4}{x-2} = x+2$, cela n''est vrai que pour $x \neq 2$. En $x = 2$, le membre de gauche n''existe pas, alors que celui de droite vaudrait 4.

Oublier cette condition coûte des points à chaque devoir, et c''est la première chose que le correcteur cherche.

**Exercice corrigé**

Simplifie $F = \dfrac{x^2 - 9}{x^2 + 6x + 9}$ en précisant sa condition d''existence.

*Correction.* Factorisons les deux membres.

Numérateur : $x^2 - 9 = (x-3)(x+3)$, une différence de deux carrés.

Dénominateur : $x^2 + 6x + 9 = (x+3)^2$, car le double produit $2 \times x \times 3$ vaut bien $6x$.

Le dénominateur s''annule pour $x = -3$, donc la **condition d''existence est $x \neq -3$**.

Pour $x \neq -3$ :

$$F = \frac{(x-3)(x+3)}{(x+3)^2} = \frac{x-3}{x+3}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : simplifier avec condition d''existence', 4, 'interactif', '{
  "widget": "fraction-rationnelle-2a",
  "consigne": "Factorise les deux membres, repère les valeurs interdites, puis simplifie. La simulation refuse une simplification sans condition."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 2', 5, 'quiz', '{
  "titre": "Quiz du chapitre 2",
  "questions": [
    {
      "question": "Le développement de $(a+b)^3$ est :",
      "choix": [
        "$a^3 + b^3$",
        "$a^3 + 3a^2b + 3ab^2 + b^3$",
        "$a^3 + 2ab + b^3$",
        "$a^3 + 3ab + b^3$"
      ],
      "bonne": 1,
      "explication": "Les coefficients suivent le rythme 1, 3, 3, 1."
    },
    {
      "question": "La factorisation de $8x^3 - 27$ est :",
      "choix": [
        "$(2x-3)(4x^2+6x+9)$",
        "$(2x-3)^3$",
        "$(2x-3)(2x+3)$",
        "elle est impossible"
      ],
      "bonne": 0,
      "explication": "C''est une différence de deux cubes, avec a = 2x et b = 3."
    },
    {
      "question": "En simplifiant $\\dfrac{x^2-4}{x-2}$, il faut préciser :",
      "choix": [
        "$x \\neq 0$",
        "$x \\neq 2$",
        "$x \\neq -2$",
        "rien du tout"
      ],
      "bonne": 1,
      "explication": "Le dénominateur s''annule en 2, donc cette valeur est interdite et la simplification ne vaut que pour x différent de 2."
    },
    {
      "question": "Dans $(a-b)^3$, le terme en $a^2b$ est :",
      "choix": [
        "$+3a^2b$",
        "$-3a^2b$",
        "$+a^2b$",
        "il n''y en a pas"
      ],
      "bonne": 1,
      "explication": "Les signes alternent dans le développement du cube d''une différence."
    },
    {
      "question": "$x^2 + 6x + 9$ se factorise en :",
      "choix": [
        "$(x+3)(x-3)$",
        "$(x+3)^2$",
        "$(x+6)(x+3)$",
        "$(x+9)^2$"
      ],
      "bonne": 1,
      "explication": "Le double produit 2 × x × 3 vaut 6x : c''est le carré d''une somme."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 2, Le calcul littéral et les produits remarquables.';
END $s2a$;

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

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 4 : Les fonctions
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
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les fonctions', 4, 'Module 17 : Relations et opérations fondamentales dans l''ensemble des nombres réels')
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
    (v_chapitre_id, 'Fonction, image et antécédent', 1, 'texte', 'Une **fonction** $f$ associe à un nombre $x$ au plus un nombre, noté $f(x)$.

L''**ensemble de définition** $D_f$ est l''ensemble des valeurs de $x$ pour lesquelles $f(x)$ existe. Deux interdits à connaître : on ne divise jamais par zéro, et on ne prend jamais la racine carrée d''un nombre négatif.

$f(x)$ s''appelle l''**image** de $x$. Inversement, si $f(a) = b$, alors $a$ est un **antécédent** de $b$.

La différence compte. Un nombre a **au plus une image**, mais il peut avoir **plusieurs antécédents**, ou aucun. Sur une courbe, on lit une image en partant de l''axe des abscisses, et un antécédent en partant de l''axe des ordonnées.

La **courbe représentative** $\mathcal{C}_f$ est l''ensemble des points de coordonnées $(x ; f(x))$.

**Exercice corrigé**

Soit $f(x) = \dfrac{2x+1}{x-3}$. Donne son ensemble de définition, puis calcule $f(5)$ et cherche l''antécédent de 2.

*Correction.* Le dénominateur ne doit pas s''annuler : $x - 3 \neq 0$, donc $x \neq 3$.

$$D_f = \mathbb{R} \setminus \{3\} = ]-\infty ; 3[ \,\cup\, ]3 ; +\infty[$$

Image de 5 :

$$f(5) = \frac{2 \times 5 + 1}{5 - 3} = \frac{11}{2} = 5{,}5$$

Antécédent de 2 : on résout $f(x) = 2$.

$$\frac{2x+1}{x-3} = 2 \implies 2x + 1 = 2(x-3) = 2x - 6 \implies 1 = -6$$

C''est impossible, donc **2 n''a aucun antécédent** par $f$.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire images et antécédents', 2, 'interactif', '{
  "widget": "image-antecedent-courbe",
  "consigne": "Lis une image en partant de l''axe horizontal, un antécédent en partant de l''axe vertical. Cherche un nombre à deux antécédents."
}', NULL, 10),
    (v_chapitre_id, 'Le taux d''accroissement et le sens de variation', 3, 'texte', 'Pour savoir si une fonction monte ou descend sur un intervalle, on calcule son **taux d''accroissement**. Pour $x_1 \neq x_2$ :

$$T = \frac{f(x_2) - f(x_1)}{x_2 - x_1}$$

C''est la variation des images divisée par la variation des abscisses, autrement dit la pente du segment qui joint les deux points de la courbe.

**Si $T \geqslant 0$** pour tous les couples d''un intervalle $I$, alors $f$ est **croissante** sur $I$.

**Si $T \leqslant 0$**, alors $f$ est **décroissante** sur $I$.

Attention : la variation se dit toujours **sur un intervalle**. Une même fonction peut être décroissante puis croissante. Dire qu''une fonction est croissante sans préciser où n''a pas de sens.

**Exercice corrigé**

Soit $f(x) = x^2$. Calcule le taux d''accroissement entre $-3$ et $-1$, puis entre 1 et 3. Conclus.

*Correction.* Entre $-3$ et $-1$ :

$$T = \frac{f(-1) - f(-3)}{-1 - (-3)} = \frac{1 - 9}{2} = \frac{-8}{2} = -4$$

Le taux est négatif, donc $f$ **décroît** sur cet intervalle.

Entre 1 et 3 :

$$T = \frac{f(3) - f(1)}{3 - 1} = \frac{9 - 1}{2} = 4$$

Le taux est positif, donc $f$ **croît** sur cet intervalle.

Conclusion : la fonction carré décroît sur $]-\infty ; 0]$ puis croît sur $[0 ; +\infty[$. C''est bien ce que montre la parabole, avec son sommet en zéro.', NULL, 12),
    (v_chapitre_id, 'Simulation : le taux d''accroissement', 4, 'interactif', '{
  "widget": "taux-accroissement-2a",
  "consigne": "Place deux points sur la courbe et lis la pente du segment. Le signe du taux donne le sens de variation."
}', NULL, 10),
    (v_chapitre_id, 'Les fonctions usuelles', 5, 'texte', 'Cinq familles sont au programme, chacune avec une allure à reconnaître du premier coup d''œil.

**La fonction affine** $x \mapsto ax + b$. Sa courbe est une **droite**. Le nombre $a$ est le coefficient directeur : la fonction croît si $a > 0$, décroît si $a < 0$, et est constante si $a = 0$. Le nombre $b$ est l''ordonnée à l''origine.

**La valeur absolue d''une affine** $x \mapsto |ax+b|$. Sa courbe est faite de deux demi-droites formant un **V**, dont la pointe touche l''axe des abscisses au point où $ax+b$ s''annule.

**La fonction carré** $x \mapsto ax^2$. Sa courbe est une **parabole**, tournée vers le haut si $a > 0$, vers le bas si $a < 0$.

**La fonction racine** $x \mapsto \sqrt{ax}$. Sa courbe est une demi-branche qui part de l''origine et monte de plus en plus lentement.

**La fonction inverse** $x \mapsto \dfrac{a}{x}$. Sa courbe est une **hyperbole**, en deux morceaux, et elle n''est pas définie en zéro.

**Exercice corrigé**

Décris l''allure de la courbe de $f(x) = |2x - 4|$ et donne les coordonnées de sa pointe.

*Correction.* La fonction est la valeur absolue d''une affine, donc sa courbe est un **V**.

La pointe se trouve là où l''expression intérieure s''annule :

$$2x - 4 = 0 \implies x = 2$$

En ce point, $f(2) = |0| = 0$. La pointe a donc pour coordonnées $(2 ; 0)$, et elle touche l''axe des abscisses.

Pour $x \geqslant 2$, la courbe suit la droite $y = 2x-4$, de pente $+2$. Pour $x < 2$, elle suit $y = -(2x-4) = -2x+4$, de pente $-2$. Les deux pentes sont opposées, ce qui donne la symétrie du V.', NULL, 12),
    (v_chapitre_id, 'Simulation : les cinq fonctions usuelles', 6, 'interactif', '{
  "widget": "fonctions-usuelles-2a",
  "consigne": "Change les coefficients et reconnais chaque allure : droite, V, parabole, racine, hyperbole."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 7, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "L''ensemble de définition de $f(x) = \\dfrac{2x+1}{x-3}$ est :",
      "choix": [
        "$\\mathbb{R}$",
        "$\\mathbb{R}$ privé de 3",
        "$\\mathbb{R}$ privé de 0",
        "$[3 ; +\\infty[$"
      ],
      "bonne": 1,
      "explication": "Le dénominateur s''annule en 3, et on ne divise jamais par zéro."
    },
    {
      "question": "Un nombre peut avoir :",
      "choix": [
        "plusieurs images",
        "plusieurs antécédents",
        "ni image ni antécédent jamais",
        "exactement un antécédent toujours"
      ],
      "bonne": 1,
      "explication": "Une fonction associe au plus une image à chaque nombre, mais un même nombre peut être atteint par plusieurs antécédents."
    },
    {
      "question": "Si le taux d''accroissement est négatif sur un intervalle, la fonction y est :",
      "choix": [
        "croissante",
        "décroissante",
        "constante",
        "nulle"
      ],
      "bonne": 1,
      "explication": "Un taux négatif signifie que les images baissent quand x augmente."
    },
    {
      "question": "La courbe de $x \\mapsto |2x-4|$ est :",
      "choix": [
        "une droite",
        "un V dont la pointe est en $(2 ; 0)$",
        "une parabole",
        "une hyperbole"
      ],
      "bonne": 1,
      "explication": "La pointe se trouve là où l''expression intérieure s''annule, soit en x = 2."
    },
    {
      "question": "La courbe de $x \\mapsto \\dfrac{a}{x}$ s''appelle :",
      "choix": [
        "une parabole",
        "une hyperbole",
        "une droite",
        "une sinusoïde"
      ],
      "bonne": 1,
      "explication": "Elle est en deux morceaux et n''est pas définie en zéro."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 4, Les fonctions.';
END $s2a$;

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

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 6 : Les statistiques
-- Module 18 : Organisation et gestion des données, 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 18 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Effectifs, fréquences, mode et moyenne', 1, 'texte', 'Un **tableau statistique** présente, pour chaque modalité, son effectif $n_i$ et sa fréquence.

$$f_i = \frac{n_i}{N} \qquad f_i\% = \frac{n_i}{N} \times 100$$

La somme des effectifs vaut $N$, la somme des fréquences vaut 1, et la somme des pourcentages vaut 100. Trois contrôles gratuits.

Le **mode** est la modalité de plus grand effectif. C''est la modalité, pas son effectif.

La **moyenne** se calcule en tenant compte des effectifs :

$$\overline{x} = \frac{\sum n_i x_i}{N}$$

Elle n''a de sens que pour un caractère quantitatif. On ne calcule pas la moyenne d''une couleur.

**Exercice corrigé**

Dans une classe de 40 élèves, les notes sont : 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3). Calcule la moyenne et donne le mode.

*Correction.* Somme des produits :

$$8 \times 5 + 10 \times 12 + 12 \times 14 + 14 \times 6 + 16 \times 3 = 40 + 120 + 168 + 84 + 48 = 460$$

Effectif total : $5 + 12 + 14 + 6 + 3 = 40$. Cohérent avec l''énoncé.

$$\overline{x} = \frac{460}{40} = 11{,}5$$

**La moyenne est 11,5 sur 20.**

Le plus grand effectif est 14, pour la note 12. **Le mode est 12.**

Contrôle de bon sens : la moyenne tombe entre 8 et 16, et proche du mode. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : tableau statistique complet', 2, 'interactif', '{
  "widget": "tableau-statistique-2a",
  "consigne": "Remplis les effectifs et regarde fréquences, pourcentages, mode et moyenne se calculer. Les trois contrôles s''affichent."
}', NULL, 10),
    (v_chapitre_id, 'Les diagrammes circulaires', 3, 'texte', 'Quatre représentations sont au programme : le diagramme à **bâtons**, à **bandes**, **circulaire**, **semi-circulaire**, et le **pictogramme**.

Le diagramme circulaire répartit un disque entier entre les modalités. Chaque secteur a un angle proportionnel à la fréquence :

$$\alpha = f \times 360°$$

Pour un diagramme **semi-circulaire**, le disque est remplacé par un demi-disque :

$$\alpha = f \times 180°$$

Le contrôle est immédiat : la somme des angles doit faire exactement 360°, ou 180° pour le semi-circulaire. Si tu ne tombes pas juste, une fréquence est fausse.

Un **pictogramme** remplace les barres par des dessins répétés, chacun valant un nombre fixe d''individus. Il faut toujours indiquer la valeur d''un motif, sinon le lecteur ne peut rien conclure.

**Exercice corrigé**

Sur 40 élèves, 16 préfèrent le football, 12 le handball, 8 le basket et 4 l''athlétisme. Calcule les angles du diagramme circulaire.

*Correction.* Les fréquences valent :

Football : $\dfrac{16}{40} = 0{,}4$, donc $\alpha = 0{,}4 \times 360 = 144°$.

Handball : $\dfrac{12}{40} = 0{,}3$, donc $\alpha = 108°$.

Basket : $\dfrac{8}{40} = 0{,}2$, donc $\alpha = 72°$.

Athlétisme : $\dfrac{4}{40} = 0{,}1$, donc $\alpha = 36°$.

Contrôle : $144 + 108 + 72 + 36 = 360°$. Le disque est exactement rempli.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire un diagramme circulaire', 4, 'interactif', '{
  "widget": "diagramme-circulaire-2a",
  "consigne": "Change les effectifs et vois les secteurs se redécouper. La somme des angles reste bloquée sur 360 degrés."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme circulaire des sports préférés', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <path d="M 140 120 L 140 40 A 80 80 0 0 1 187 185 Z" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <path d="M 140 120 L 187 185 A 80 80 0 0 1 62 161 Z" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <path d="M 140 120 L 62 161 A 80 80 0 0 1 64 70 Z" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <path d="M 140 120 L 64 70 A 80 80 0 0 1 140 40 Z" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <circle cx="140" cy="120" r="3" fill="#0f172a"/>
  <rect x="250" y="55" width="14" height="14" fill="#93c5fd" stroke="#1e3a8a"/>
  <text x="272" y="67" font-size="11" fill="#0f172a">Football, 144 degres</text>
  <rect x="250" y="85" width="14" height="14" fill="#86efac" stroke="#14532d"/>
  <text x="272" y="97" font-size="11" fill="#0f172a">Handball, 108 degres</text>
  <rect x="250" y="115" width="14" height="14" fill="#fcd34d" stroke="#92400e"/>
  <text x="272" y="127" font-size="11" fill="#0f172a">Basket, 72 degres</text>
  <rect x="250" y="145" width="14" height="14" fill="#fca5a5" stroke="#7f1d1d"/>
  <text x="272" y="157" font-size="11" fill="#0f172a">Athletisme, 36 degres</text>
  <text x="250" y="186" font-size="10" fill="#475569">total : 360 degres</text>
  <text x="140" y="222" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">40 eleves interroges</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 6, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Dans un diagramme circulaire, l''angle d''un secteur vaut :",
      "choix": [
        "fréquence × 180°",
        "fréquence × 360°",
        "effectif × 360°",
        "effectif ÷ 360"
      ],
      "bonne": 1,
      "explication": "Le disque entier représente le total, donc 360 degrés. Pour un semi-circulaire, ce serait 180 degrés."
    },
    {
      "question": "Sur 40 élèves, 16 préfèrent le football. L''angle du secteur vaut :",
      "choix": [
        "144°",
        "160°",
        "40°",
        "16°"
      ],
      "bonne": 0,
      "explication": "La fréquence vaut 0,4, et 0,4 × 360 = 144 degrés."
    },
    {
      "question": "Avec les notes 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3), la moyenne vaut :",
      "choix": [
        "12",
        "11,5",
        "460",
        "60"
      ],
      "bonne": 1,
      "explication": "460 ÷ 40 = 11,5. La valeur 460 est la somme des produits avant division."
    },
    {
      "question": "Dans un pictogramme, il faut toujours préciser :",
      "choix": [
        "la couleur",
        "la valeur d''un motif",
        "l''effectif total seulement",
        "le mode"
      ],
      "bonne": 1,
      "explication": "Sans la valeur d''un motif, le lecteur ne peut tirer aucune conclusion chiffrée."
    },
    {
      "question": "Le contrôle d''un diagramme circulaire est :",
      "choix": [
        "que la somme des angles fasse 360°",
        "que les secteurs soient égaux",
        "que l''effectif total soit 100",
        "qu''il y ait quatre secteurs"
      ],
      "bonne": 0,
      "explication": "Si la somme ne tombe pas sur 360 degrés, une fréquence a été mal calculée."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 6, Les statistiques.';
END $s2a$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 7 : Le dénombrement
-- Module 18 : Organisation et gestion des données, 5 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le dénombrement', 7, 'Module 18 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Le diagramme de Venn', 1, 'texte', 'Dénombrer, c''est compter sans oublier ni compter deux fois. Le **diagramme de Venn** est l''outil qui évite les doubles comptages.

On représente chaque ensemble par un ovale, et leur partie commune par le chevauchement.

La formule fondamentale est :

$$\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B) - \text{Card}(A \cap B)$$

Pourquoi soustraire ? Parce que les éléments de l''intersection ont été comptés **deux fois**, une fois dans $A$ et une fois dans $B$. On les retire une fois pour rétablir le compte.

Méthode pratique : remplis toujours **l''intersection en premier**, puis complète chaque zone par soustraction. En partant des bords, on se trompe presque à coup sûr.

**Exercice corrigé**

Dans une classe de 50 élèves, 30 font de l''anglais, 25 de l''espagnol, et 12 font les deux. Combien n''en font aucune des deux ?

*Correction.* Calculons d''abord le nombre d''élèves qui font au moins une langue :

$$\text{Card}(A \cup E) = 30 + 25 - 12 = 43$$

Les autres n''en font aucune :

$$50 - 43 = 7$$

**Sept élèves ne font aucune des deux langues.**

Détail des zones : anglais seul, $30 - 12 = 18$. Espagnol seul, $25 - 12 = 13$. Les deux, 12. Aucune, 7.

Contrôle : $18 + 13 + 12 + 7 = 50$. Toutes les zones reconstituent l''effectif.', NULL, 12),
    (v_chapitre_id, 'Simulation : le diagramme de Venn', 2, 'interactif', '{
  "widget": "diagramme-venn",
  "consigne": "Remplis l''intersection d''abord, puis les autres zones. La simulation signale les doubles comptages."
}', NULL, 10),
    (v_chapitre_id, 'Tableaux à double entrée et arbres de choix', 3, 'texte', 'Deux autres outils complètent le dénombrement.

**Le tableau à double entrée** croise deux critères. Chaque case compte les individus qui ont à la fois la modalité de sa ligne et celle de sa colonne. Les totaux en marge servent de contrôle : chaque ligne et chaque colonne doit se recomposer.

**L''arbre de choix** sert aux expériences en plusieurs étapes, trois au maximum au programme. À chaque étape, on trace une branche par possibilité.

Le nombre total d''issues est le **produit** du nombre de possibilités à chaque étape. Si tu as 3 choix, puis 4, puis 2, le total vaut $3 \times 4 \times 2 = 24$.

**L''arbre des parties** sert à dénombrer tous les sous-ensembles d''un ensemble fini. Pour chaque élément, deux possibilités : on le prend, ou on ne le prend pas. D''où le résultat :

$$\text{un ensemble à } n \text{ éléments possède } 2^n \text{ parties}$$

N''oublie pas que l''ensemble vide et l''ensemble entier comptent parmi ces parties.

**Exercice corrigé**

Un élève compose sa tenue avec 3 chemises, 4 pantalons et 2 paires de chaussures. Combien de tenues différentes peut-il former ? Et combien de parties possède un ensemble de 5 éléments ?

*Correction.* L''arbre a trois étages. À chaque chemise correspondent 4 pantalons, et à chaque couple correspondent 2 paires de chaussures.

$$3 \times 4 \times 2 = 24$$

**Il peut former 24 tenues différentes.**

Pour les parties d''un ensemble à 5 éléments :

$$2^5 = 32$$

**Il possède 32 parties**, en comptant l''ensemble vide et l''ensemble lui-même.', NULL, 12),
    (v_chapitre_id, 'Simulation : arbre de choix et arbre des parties', 4, 'interactif', '{
  "widget": "arbres-denombrement",
  "consigne": "Construis l''arbre étage par étage et compte les issues. Vérifie que le produit des possibilités donne le même résultat."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "La formule du cardinal d''une réunion est :",
      "choix": [
        "Card(A) + Card(B)",
        "Card(A) + Card(B) − Card(A ∩ B)",
        "Card(A) × Card(B)",
        "Card(A) − Card(B)"
      ],
      "bonne": 1,
      "explication": "Les éléments de l''intersection ont été comptés deux fois, il faut les retirer une fois."
    },
    {
      "question": "Sur 50 élèves, 30 font anglais, 25 espagnol et 12 les deux. Combien n''en font aucune ?",
      "choix": [
        "7",
        "5",
        "13",
        "18"
      ],
      "bonne": 0,
      "explication": "30 + 25 − 12 = 43 font au moins une langue, donc 50 − 43 = 7 n''en font aucune."
    },
    {
      "question": "Avec 3 chemises, 4 pantalons et 2 paires de chaussures, le nombre de tenues est :",
      "choix": [
        "9",
        "24",
        "12",
        "14"
      ],
      "bonne": 1,
      "explication": "On multiplie les possibilités de chaque étape : 3 × 4 × 2 = 24."
    },
    {
      "question": "Un ensemble à 5 éléments possède combien de parties ?",
      "choix": [
        "5",
        "10",
        "25",
        "32"
      ],
      "bonne": 3,
      "explication": "2 puissance 5 = 32, en comptant l''ensemble vide et l''ensemble entier."
    },
    {
      "question": "Pour remplir un diagramme de Venn, on commence par :",
      "choix": [
        "les zones extérieures",
        "l''intersection",
        "le total",
        "peu importe"
      ],
      "bonne": 1,
      "explication": "En partant de l''intersection, chaque autre zone s''obtient par simple soustraction sans risque de double comptage."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Le dénombrement.';
END $s2a$;

