-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 7 : Les distances et la bissectrice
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les distances et la bissectrice', 7, 'Module 11 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 7 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 7 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La distance d''un point à une droite', 1, 'texte', 'La distance d''un point $A$ à une droite $(d)$ est la longueur $AH$, où $H$ est le **pied de la perpendiculaire** à $(d)$ passant par $A$.

Ce n''est pas une définition arbitraire : c''est la **plus courte** de toutes les distances de $A$ aux points de $(d)$. Tout autre point $M$ de la droite donne $AM > AH$.

Pourquoi ? Parce que le triangle $AHM$ est rectangle en $H$, et que dans un triangle rectangle, l''hypoténuse est toujours le plus long côté. Or $[AM]$ est l''hypoténuse.

La **distance entre deux droites parallèles** se définit de la même façon : on prend un point quelconque de l''une, et on mesure sa distance à l''autre. Le résultat ne dépend pas du point choisi, et c''est justement ce qui caractérise des droites parallèles.

**Exercice corrigé**

$(d)$ est une droite et $A$ un point hors de $(d)$. On place $H$, pied de la perpendiculaire issue de $A$, et un autre point $M$ de $(d)$ avec $HM = 4$ cm. Sachant que $AH = 3$ cm, calcule $AM$.

*Correction.* Le triangle $AHM$ est rectangle en $H$, puisque $(AH)$ est perpendiculaire à $(d)$.

D''après le théorème de Pythagore :

$$AM^2 = AH^2 + HM^2 = 3^2 + 4^2 = 9 + 16 = 25$$

$$AM = 5 \text{ cm}$$

On vérifie que $AM = 5 > AH = 3$ : la distance de $A$ à la droite est bien la plus courte.', NULL, 12),
    (v_chapitre_id, 'Simulation : la plus courte distance', 2, 'interactif', '{
  "widget": "distance-point-droite",
  "consigne": "Fais glisser un point le long de la droite et regarde la longueur mesurée. Cherche le minimum : il tombe sur la perpendiculaire."
}', NULL, 10),
    (v_chapitre_id, 'La caractérisation de la bissectrice', 3, 'texte', 'En 6ème, la bissectrice était la demi-droite qui partage un angle en deux angles égaux. En 4ème, on en donne une seconde définition, bien plus utile pour démontrer.

**Un point $M$ appartient à la bissectrice d''un angle si et seulement si il est équidistant des deux côtés de cet angle.**

Équidistant des côtés signifie : à la même distance de chacune des deux droites, donc avec deux perpendiculaires de même longueur.

Compare avec ce que tu sais déjà. La médiatrice est l''ensemble des points équidistants de deux **points**. La bissectrice est l''ensemble des points équidistants de deux **droites**. Deux objets différents, même idée.

C''est cette caractérisation qui explique le cercle inscrit dans un triangle, que tu verras au chapitre suivant.

**Exercice corrigé**

Un terrain a la forme d''un angle formé par deux murs. On veut y planter un arbre à égale distance des deux murs, et à 6 m du sommet de l''angle. Où le planter, et combien y a-t-il de solutions ?

*Correction.* Être à égale distance des deux murs signifie appartenir à la **bissectrice** de l''angle qu''ils forment.

Être à 6 m du sommet $S$ signifie appartenir au **cercle** de centre $S$ et de rayon 6 m.

L''arbre se trouve donc à l''intersection de la bissectrice et de ce cercle. À l''intérieur de l''angle, il y a **une seule solution**.

Remarque : si on ne se limitait pas à l''intérieur de l''angle, la droite portant la bissectrice couperait le cercle en deux points, mais le second serait à l''extérieur du terrain.', NULL, 12),
    (v_chapitre_id, 'Simulation : la bissectrice, ensemble de points', 4, 'interactif', '{
  "widget": "bissectrice-equidistance-4",
  "consigne": "Déplace un point et compare ses deux distances aux côtés. Marque les positions où elles sont égales."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "La distance d''un point A à une droite (d) est :",
      "choix": [
        "la distance à un point quelconque de (d)",
        "la longueur AH où H est le pied de la perpendiculaire",
        "la moyenne des distances",
        "toujours nulle"
      ],
      "bonne": 1,
      "explication": "C''est la plus courte distance de A aux points de (d), et elle se mesure sur la perpendiculaire."
    },
    {
      "question": "Si AH = 3 cm et HM = 4 cm, avec H pied de la perpendiculaire, alors AM vaut :",
      "choix": [
        "5 cm",
        "7 cm",
        "1 cm",
        "12 cm"
      ],
      "bonne": 0,
      "explication": "Le triangle AHM est rectangle en H, donc AM² = 9 + 16 = 25 et AM = 5 cm."
    },
    {
      "question": "Un point équidistant des deux côtés d''un angle appartient :",
      "choix": [
        "à la médiatrice",
        "à la bissectrice",
        "à la hauteur",
        "au cercle circonscrit"
      ],
      "bonne": 1,
      "explication": "C''est la caractérisation de la bissectrice. La médiatrice, elle, concerne l''équidistance à deux points."
    },
    {
      "question": "La médiatrice est l''ensemble des points équidistants :",
      "choix": [
        "de deux droites",
        "de deux points",
        "de trois points",
        "d''un point et d''une droite"
      ],
      "bonne": 1,
      "explication": "Deux points pour la médiatrice, deux droites pour la bissectrice : même idée, objets différents."
    },
    {
      "question": "La distance entre deux droites parallèles :",
      "choix": [
        "dépend du point choisi",
        "est la même partout",
        "est nulle",
        "ne se définit pas"
      ],
      "bonne": 1,
      "explication": "C''est justement ce qui caractérise le parallélisme : l''écart reste constant tout du long."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Les distances et la bissectrice.';
END $m4$;
