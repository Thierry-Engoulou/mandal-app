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
