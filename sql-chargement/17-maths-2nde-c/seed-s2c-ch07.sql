-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 7 : Les angles inscrits et les polygones réguliers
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles inscrits et les polygones réguliers', 7, 'Module 19 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'L''angle inscrit et l''angle au centre', 1, 'texte', 'Dans un cercle, un **angle inscrit** a son sommet **sur** le cercle, et un **angle au centre** a son sommet au centre.

**Théorème de l''angle inscrit.** Un angle inscrit vaut la **moitié** de l''angle au centre qui intercepte le même arc.

$$\widehat{\text{inscrit}} = \frac{1}{2} \widehat{\text{au centre}}$$

Conséquence immédiate : deux angles inscrits qui interceptent le **même arc** sont **égaux**, où que soient leurs sommets sur le cercle. C''est ce qui rend le théorème si utile.

Autre conséquence, que tu connais déjà : un angle inscrit qui intercepte un **demi-cercle** vaut 90°, puisque l''angle au centre correspondant est un angle plat. C''est pourquoi un triangle inscrit dans un cercle dont un côté est un diamètre est rectangle.

**L''angle entre une corde et une demi-tangente** a la même mesure que l''angle inscrit interceptant le même arc. C''est le cas limite où l''un des côtés de l''angle inscrit devient tangent.

**Exercice corrigé**

Dans un cercle de centre $O$, l''angle au centre $\widehat{AOB}$ mesure 110°. Quelle est la mesure de l''angle inscrit $\widehat{AMB}$, pour $M$ sur le grand arc ?

*Correction.* L''angle inscrit $\widehat{AMB}$ et l''angle au centre $\widehat{AOB}$ interceptent le même arc $AB$.

D''après le théorème de l''angle inscrit :

$$\widehat{AMB} = \frac{110°}{2} = 55°$$

Et cette mesure ne dépend pas de la position de $M$ sur ce grand arc : tous les points donnent 55°.

Remarque : si $M$ était sur le **petit** arc, l''angle au centre à considérer serait l''angle rentrant $360 - 110 = 250°$, et l''angle inscrit vaudrait 125°. Les deux positions donnent des angles supplémentaires.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''angle inscrit', 2, 'interactif', '{
  "widget": "angle-inscrit-centre",
  "consigne": "Fais glisser le sommet de l''angle inscrit sur le cercle. Sa mesure ne bouge pas tant qu''il intercepte le même arc."
}', NULL, 10),
    (v_chapitre_id, 'Quadrilatère inscriptible et polygones réguliers', 3, 'texte', '**Quadrilatère inscriptible.** Un quadrilatère convexe est inscriptible dans un cercle si et seulement si ses **angles opposés sont supplémentaires** :

$$\widehat{A} + \widehat{C} = 180° \qquad \widehat{B} + \widehat{D} = 180°$$

C''est une conséquence directe du théorème de l''angle inscrit. Pour un quadrilatère **croisé**, la condition devient l''égalité de deux angles opposés.

Ce critère sert dans les deux sens : pour calculer un angle quand on sait que le quadrilatère est inscriptible, et pour démontrer qu''il l''est quand on connaît les angles.

**Polygones réguliers.** Pour un polygone régulier à $n$ côtés, avec $n \leqslant 12$ au programme, l''angle au centre vaut :

$$\alpha = \frac{360°}{n}$$

La construction se fait à la règle et au compas pour certains cas, ou au rapporteur en reportant l''angle au centre $n$ fois.

Les cas constructibles au compas seul sont le triangle équilatéral, le carré, l''hexagone, l''octogone et le dodécagone, par bissections successives.

**Exercice corrigé**

Dans un quadrilatère $ABCD$ inscrit dans un cercle, $\widehat{A} = 75°$ et $\widehat{B} = 95°$. Calcule $\widehat{C}$ et $\widehat{D}$.

*Correction.* Le quadrilatère est inscrit, donc ses angles opposés sont supplémentaires.

$$\widehat{C} = 180° - \widehat{A} = 180° - 75° = 105°$$

$$\widehat{D} = 180° - \widehat{B} = 180° - 95° = 85°$$

Contrôle : la somme des quatre angles d''un quadrilatère vaut 360°.

$$75 + 95 + 105 + 85 = 360$$

C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : quadrilatère inscriptible et polygones', 4, 'interactif', '{
  "widget": "quadrilatere-inscriptible",
  "consigne": "Déforme le quadrilatère et surveille la somme des angles opposés. Construis ensuite un polygone régulier par report de l''angle au centre."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "Un angle inscrit vaut :",
      "choix": [
        "le double de l''angle au centre",
        "la moitié de l''angle au centre",
        "autant que l''angle au centre",
        "90 degrés toujours"
      ],
      "bonne": 1,
      "explication": "C''est le théorème de l''angle inscrit, à condition qu''ils interceptent le même arc."
    },
    {
      "question": "Si l''angle au centre vaut 110°, l''angle inscrit interceptant le même arc vaut :",
      "choix": [
        "220°",
        "55°",
        "110°",
        "70°"
      ],
      "bonne": 1,
      "explication": "La moitié de 110 vaut 55 degrés, et cela ne dépend pas de la position du sommet sur l''arc."
    },
    {
      "question": "Deux angles inscrits interceptant le même arc sont :",
      "choix": [
        "supplémentaires",
        "égaux",
        "complémentaires",
        "opposés"
      ],
      "bonne": 1,
      "explication": "Ils valent tous deux la moitié du même angle au centre."
    },
    {
      "question": "Un quadrilatère convexe est inscriptible si et seulement si :",
      "choix": [
        "ses côtés sont égaux",
        "ses angles opposés sont supplémentaires",
        "ses diagonales sont égales",
        "il a un centre de symétrie"
      ],
      "bonne": 1,
      "explication": "La somme de deux angles opposés doit valoir 180 degrés."
    },
    {
      "question": "L''angle au centre d''un polygone régulier à n côtés vaut :",
      "choix": [
        "$\\dfrac{180}{n}$",
        "$\\dfrac{360}{n}$",
        "$180 - \\dfrac{360}{n}$",
        "$n \\times 360$"
      ],
      "bonne": 1,
      "explication": "Les n angles au centre se partagent le tour complet."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Les angles inscrits et les polygones réguliers.';
END $s2c$;
