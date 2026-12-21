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
