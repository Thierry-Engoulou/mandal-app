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
