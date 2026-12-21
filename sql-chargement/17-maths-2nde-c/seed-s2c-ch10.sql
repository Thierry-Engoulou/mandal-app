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
