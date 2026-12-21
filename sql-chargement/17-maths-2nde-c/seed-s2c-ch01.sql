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
