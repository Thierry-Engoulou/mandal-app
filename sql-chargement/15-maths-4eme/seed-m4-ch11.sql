-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 11 : La translation
-- Module 11 : Configurations et transformations élémentaires du plan, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La translation', 11, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Définir une translation', 1, 'texte', 'La **translation de vecteur $\vec{u}$** est la transformation qui, à tout point $M$, associe le point $M''$ tel que :

$$\vec{MM''} = \vec{u}$$

Autrement dit, tous les points sont déplacés de la même façon : même direction, même sens, même longueur. C''est un glissement, sans rotation ni retournement.

C''est la différence avec les symétries que tu connais. La symétrie orthogonale retourne la figure comme un miroir, la symétrie centrale lui fait faire un demi-tour, mais la translation la fait seulement glisser. Elle garde donc son sens de parcours.

La translation de vecteur $\vec{0}$ laisse tous les points en place : c''est la transformation identique.

**Exercice corrigé**

$ABCD$ est un parallélogramme. Quelle est l''image de $A$ par la translation de vecteur $\vec{AB}$ ? Et celle de $D$ ?

*Correction.* Par définition, l''image de $A$ est le point $A''$ tel que $\vec{AA''} = \vec{AB}$. Donc $A'' = B$ : **l''image de $A$ est $B$**.

Pour $D$ : l''image est le point $D''$ tel que $\vec{DD''} = \vec{AB}$.

Or $ABCD$ est un parallélogramme, donc $\vec{AB} = \vec{DC}$. Donc $\vec{DD''} = \vec{DC}$, ce qui donne $D'' = C$.

**L''image de $D$ est $C$.** Autrement dit, la translation de vecteur $\vec{AB}$ transforme le segment $[AD]$ en $[BC]$.', NULL, 12),
    (v_chapitre_id, 'Simulation : glisser une figure', 2, 'interactif', '{
  "widget": "translation-vecteur",
  "consigne": "Règle le vecteur de translation et regarde la figure glisser. Compare avec une symétrie : le sens de parcours ne s''inverse pas."
}', NULL, 10),
    (v_chapitre_id, 'Ce que la translation conserve', 3, 'texte', 'La translation conserve beaucoup de choses, et c''est ce qui la rend utile pour démontrer.

Elle conserve l''**alignement** : trois points alignés ont des images alignées.

Elle conserve les **longueurs** : $A''B'' = AB$.

Elle conserve les **mesures d''angles**.

Elle conserve les **cercles** : l''image d''un cercle est un cercle de **même rayon**, dont le centre est l''image du centre.

Elle conserve le **parallélisme**, et mieux encore : une droite et son image sont **parallèles entre elles**. C''est une propriété propre à la translation, que la symétrie centrale partage mais pas la symétrie orthogonale.

Conséquence pratique : l''image d''une figure est toujours superposable à la figure de départ, sans avoir besoin de la retourner.

**Exercice corrigé**

Un cercle de centre $O$ et de rayon 4 cm a pour image, par une translation de vecteur $\vec{u}$, un cercle de centre $O''$. Que peut-on dire de ce cercle image, et de la distance $OO''$ ?

*Correction.* La translation conserve les cercles et leur rayon. Donc l''image est un **cercle de centre $O''$ et de rayon 4 cm**, identique au premier.

Le centre $O''$ est l''image de $O$, donc $\vec{OO''} = \vec{u}$.

La distance $OO''$ est donc égale à la **longueur du vecteur $\vec{u}$**.

Remarque : si cette longueur dépasse 8 cm, soit deux fois le rayon, les deux cercles n''ont aucun point commun. S''il vaut exactement 8 cm, ils sont tangents extérieurement.', NULL, 12),
    (v_chapitre_id, 'Simulation : ce que la translation conserve', 4, 'interactif', '{
  "widget": "translation-conservation",
  "consigne": "Mesure longueurs, angles et rayons avant et après. Cherche ce qui change : seule la position bouge."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 11', 5, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "L''image de M par la translation de vecteur $\\vec{u}$ est le point M'' tel que :",
      "choix": [
        "$\\vec{MM''} = \\vec{u}$",
        "$\\vec{M''M} = \\vec{u}$",
        "$MM'' = u$",
        "$\\vec{MM''} = -\\vec{u}$"
      ],
      "bonne": 0,
      "explication": "Le vecteur part de M et arrive en M'', dans le sens du vecteur de translation."
    },
    {
      "question": "ABCD est un parallélogramme. L''image de D par la translation de vecteur $\\vec{AB}$ est :",
      "choix": [
        "A",
        "B",
        "C",
        "D"
      ],
      "bonne": 2,
      "explication": "Dans un parallélogramme, AB = DC, donc l''image de D est C."
    },
    {
      "question": "L''image d''un cercle par une translation est :",
      "choix": [
        "un cercle de même rayon",
        "un cercle plus grand",
        "une droite",
        "un point"
      ],
      "bonne": 0,
      "explication": "La translation conserve les longueurs, donc le rayon ne change pas. Seul le centre se déplace."
    },
    {
      "question": "Une droite et son image par une translation sont :",
      "choix": [
        "perpendiculaires",
        "parallèles",
        "sécantes",
        "confondues seulement"
      ],
      "bonne": 1,
      "explication": "C''est une propriété propre à la translation. Elles peuvent même être confondues si le vecteur a la direction de la droite."
    },
    {
      "question": "Quelle différence entre une translation et une symétrie orthogonale ?",
      "choix": [
        "aucune",
        "la translation ne retourne pas la figure",
        "la translation change les longueurs",
        "la symétrie conserve plus de choses"
      ],
      "bonne": 1,
      "explication": "La translation fait glisser et garde le sens de parcours, là où la symétrie orthogonale retourne la figure comme un miroir."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 11, La translation.';
END $m4$;
