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
