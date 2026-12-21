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
