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
