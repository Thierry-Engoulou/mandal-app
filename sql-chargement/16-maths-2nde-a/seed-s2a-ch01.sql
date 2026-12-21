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
