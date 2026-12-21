-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 8 : Les triangles : milieux, droites concourantes et Pythagore
-- Module 11 : Configurations et transformations élémentaires du plan, 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les triangles : milieux, droites concourantes et Pythagore', 8, 'Module 11 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 8 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 8 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le théorème des milieux', 1, 'texte', 'Deux énoncés à ne pas confondre, car ils ne servent pas à la même chose.

**Théorème direct.** Dans un triangle $ABC$, si $I$ est le milieu de $[AB]$ et $J$ le milieu de $[AC]$, alors :

$$(IJ) \parallel (BC) \qquad \text{et} \qquad IJ = \frac{BC}{2}$$

Deux conclusions d''un coup : le parallélisme et la longueur.

**Réciproque.** Dans un triangle $ABC$, la droite qui passe par le milieu $I$ de $[AB]$ et qui est parallèle à $(BC)$ coupe $[AC]$ en son milieu.

Le direct part de **deux milieux** et conclut sur le parallélisme. La réciproque part d''**un milieu et du parallélisme** et conclut sur le second milieu.

Dans une rédaction, annonce toujours lequel tu utilises, et vérifie que ses hypothèses sont bien réunies. C''est ce que le barème attend.

**Exercice corrigé**

Dans un triangle $ABC$, $I$ est le milieu de $[AB]$ et $J$ celui de $[AC]$. On sait que $BC = 9$ cm. Calcule $IJ$ et justifie que $(IJ)$ et $(BC)$ sont parallèles.

*Correction.* $I$ et $J$ sont les milieux de deux côtés du triangle $ABC$.

Or, d''après le théorème des milieux, la droite qui joint les milieux de deux côtés est parallèle au troisième côté, et sa longueur en est la moitié.

Donc $(IJ)$ est parallèle à $(BC)$, et :

$$IJ = \frac{BC}{2} = \frac{9}{2} = 4{,}5 \text{ cm}$$

Remarque la forme de la rédaction : les hypothèses, puis la propriété, puis la conclusion. Ce sont les trois temps que le correcteur cherche.', NULL, 12),
    (v_chapitre_id, 'Simulation : le théorème des milieux', 2, 'interactif', '{
  "widget": "theoreme-milieux",
  "consigne": "Déplace les sommets et surveille le rapport entre IJ et BC. Il reste bloqué sur un demi."
}', NULL, 10),
    (v_chapitre_id, 'Les quatre droites concourantes du triangle', 3, 'texte', 'Les quatre familles de droites que tu connais ont chacune un point de concours, et chacun porte un nom.

Les **médiatrices** se coupent au **centre du cercle circonscrit**. Il est équidistant des trois sommets, et c''est pour cela que le cercle passe par eux.

Les **bissectrices** se coupent au **centre du cercle inscrit**. Il est équidistant des trois côtés, et c''est pour cela que le cercle est tangent à chacun.

Les **hauteurs** se coupent à l''**orthocentre**. Il peut se trouver à l''extérieur du triangle, ce qui surprend souvent.

Les **médianes** se coupent au **centre de gravité**, noté $G$. Il se situe aux deux tiers de chaque médiane à partir du sommet.

Ce dernier point est le plus précis, donc le plus souvent demandé. Si $A$ est un sommet et $M$ le milieu du côté opposé, alors :

$$AG = \frac{2}{3} AM \qquad \text{et} \qquad GM = \frac{1}{3} AM$$

**Exercice corrigé**

Dans un triangle $ABC$, $M$ est le milieu de $[BC]$ et $G$ le centre de gravité. On sait que $AM = 12$ cm. Calcule $AG$ et $GM$.

*Correction.* Le centre de gravité se situe aux deux tiers de la médiane à partir du sommet.

$$AG = \frac{2}{3} \times 12 = 8 \text{ cm}$$

$$GM = \frac{1}{3} \times 12 = 4 \text{ cm}$$

Contrôle : $AG + GM = 8 + 4 = 12 = AM$. Les deux morceaux reconstituent bien la médiane, et $AG$ est le double de $GM$.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre points de concours', 4, 'interactif', '{
  "widget": "points-concours-triangle",
  "consigne": "Affiche chaque famille de droites et son point de concours. Rends le triangle obtusangle pour voir l''orthocentre sortir."
}', NULL, 10),
    (v_chapitre_id, 'Le théorème de Pythagore', 5, 'texte', '**Théorème direct.** Si $ABC$ est un triangle rectangle en $A$, alors :

$$BC^2 = AB^2 + AC^2$$

Le côté $[BC]$, opposé à l''angle droit, est l''**hypoténuse**. C''est toujours le plus long, et c''est lui qui est seul de son côté dans l''égalité.

**Réciproque.** Si dans un triangle $ABC$ on a $BC^2 = AB^2 + AC^2$, alors $ABC$ est rectangle en $A$.

Le direct sert à **calculer une longueur** quand on sait déjà que le triangle est rectangle. La réciproque sert à **démontrer qu''un triangle est rectangle**. Ne les échange pas.

Quelques **triplets pythagoriciens** à reconnaître de loin : $(3 ; 4 ; 5)$, $(5 ; 12 ; 13)$, $(6 ; 8 ; 10)$, $(8 ; 15 ; 17)$. Ils reviennent souvent dans les exercices.

Et une autre relation métrique, utile quand on connaît la hauteur. Si $H$ est le pied de la hauteur issue de $A$ :

$$AB \times AC = BC \times AH$$

Elle vient du calcul de l''aire par deux chemins différents.

**Exercice corrigé**

Un triangle a pour côtés 9 cm, 12 cm et 15 cm. Est-il rectangle ?

*Correction.* Le plus long côté est 15 cm : s''il y a un angle droit, ce côté en est l''hypoténuse.

Calculons séparément les deux membres.

$$15^2 = 225$$

$$9^2 + 12^2 = 81 + 144 = 225$$

Les deux résultats sont égaux, donc d''après la **réciproque** du théorème de Pythagore, le triangle **est rectangle**, et l''angle droit est opposé au côté de 15 cm.

Remarque : $(9 ; 12 ; 15)$ est le triplet $(3 ; 4 ; 5)$ multiplié par 3.', NULL, 12),
    (v_chapitre_id, 'Simulation : Pythagore et sa réciproque', 6, 'interactif', '{
  "widget": "pythagore-reciproque",
  "consigne": "Calcule les deux membres séparément et compare. Déforme le triangle pour voir l''égalité se rompre."
}', NULL, 10),
    (v_chapitre_id, 'Simulation : la relation métrique AB fois AC', 7, 'interactif', '{
  "widget": "relation-metrique-hauteur",
  "consigne": "Vérifie que le produit des côtés de l''angle droit égale le produit de l''hypoténuse par la hauteur, en calculant l''aire de deux façons."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 8, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "I et J sont les milieux de [AB] et [AC], et BC = 9 cm. Alors IJ vaut :",
      "choix": [
        "9 cm",
        "4,5 cm",
        "18 cm",
        "3 cm"
      ],
      "bonne": 1,
      "explication": "Le segment des milieux vaut la moitié du troisième côté, soit 4,5 cm."
    },
    {
      "question": "Le point de concours des bissectrices est :",
      "choix": [
        "l''orthocentre",
        "le centre du cercle inscrit",
        "le centre du cercle circonscrit",
        "le centre de gravité"
      ],
      "bonne": 1,
      "explication": "Les bissectrices donnent des points équidistants des trois côtés, donc le centre du cercle tangent aux trois côtés."
    },
    {
      "question": "Si AM = 12 cm est une médiane et G le centre de gravité, alors AG vaut :",
      "choix": [
        "4 cm",
        "6 cm",
        "8 cm",
        "12 cm"
      ],
      "bonne": 2,
      "explication": "G est aux deux tiers depuis le sommet : AG = 2/3 × 12 = 8 cm, et GM = 4 cm."
    },
    {
      "question": "Un triangle a pour côtés 9, 12 et 15 cm. Il est :",
      "choix": [
        "rectangle",
        "isocèle",
        "équilatéral",
        "quelconque"
      ],
      "bonne": 0,
      "explication": "15² = 225 et 9² + 12² = 225. D''après la réciproque de Pythagore, il est rectangle."
    },
    {
      "question": "Pour démontrer qu''un triangle est rectangle, on utilise :",
      "choix": [
        "le théorème direct de Pythagore",
        "la réciproque de Pythagore",
        "le théorème des milieux",
        "la relation métrique"
      ],
      "bonne": 1,
      "explication": "Le direct calcule une longueur dans un triangle déjà connu comme rectangle. La réciproque, elle, prouve l''angle droit."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 8, Les triangles : milieux, droites concourantes et Pythagore.';
END $m4$;
