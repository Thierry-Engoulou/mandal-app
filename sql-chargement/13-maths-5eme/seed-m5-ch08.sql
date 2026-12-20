-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 8 : Les triangles
-- Module 7 : Configurations et transformations élémentaires du plan — 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun) — 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les triangles', 8, 'Module 7 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'La somme des angles d''un triangle', 1, 'texte', 'Dans **tout** triangle, la somme des mesures des trois angles vaut 180°.

$$\widehat{A} + \widehat{B} + \widehat{C} = 180°$$

Cette propriété ne dépend ni de la forme ni de la taille du triangle. Elle est vraie pour un petit triangle allongé comme pour un grand triangle régulier.

Tu peux la vérifier toi-même : découpe un triangle en papier, arrache ses trois coins et pose-les côte à côte sur une ligne. Ils forment un angle plat.

Deux conséquences utiles.

Un triangle ne peut pas avoir deux angles droits : il resterait 0° pour le troisième. Il ne peut pas non plus avoir deux angles obtus.

Dans un triangle rectangle, les deux angles aigus sont **complémentaires** : leur somme vaut 90°, puisque l''angle droit occupe déjà 90° sur les 180.

**Exercice corrigé**

Dans un triangle $ABC$, $\widehat{A} = 47°$ et $\widehat{B} = 68°$. Calcule $\widehat{C}$.

*Correction.* La somme des trois angles vaut 180°, donc :

$$\widehat{C} = 180° - 47° - 68° = 180° - 115° = 65°$$

$$\widehat{C} = 65°$$

Contrôle : $47 + 68 + 65 = 180$. C''est juste. Et comme aucun angle ne dépasse 90°, le triangle est acutangle.', NULL, 12),
    (v_chapitre_id, 'Simulation : les 180 degrés', 2, 'interactif', '{
  "widget": "somme-angles-triangle",
  "consigne": "Déforme le triangle en déplaçant ses sommets. Les trois mesures changent, mais leur somme reste bloquée sur 180°."
}', NULL, 10),
    (v_chapitre_id, 'Les triangles particuliers', 3, 'texte', 'Trois formes reviennent sans cesse, chacune avec ses propriétés caractéristiques.

**Le triangle isocèle** a deux côtés de même longueur. Ses deux angles à la base sont alors égaux, et réciproquement : deux angles égaux entraînent deux côtés égaux.

**Le triangle équilatéral** a ses trois côtés de même longueur. Ses trois angles valent donc chacun $180° \div 3 = 60°$, quelle que soit sa taille.

**Le triangle rectangle** a un angle droit. Son plus long côté, opposé à l''angle droit, s''appelle l''hypoténuse. Et ses deux angles aigus sont complémentaires.

Un triangle peut cumuler : un triangle rectangle isocèle a un angle de 90° et deux angles de 45°.

**Exercice corrigé**

Un triangle $ABC$ est isocèle en $A$, et $\widehat{A} = 40°$. Calcule les deux autres angles.

*Correction.* Isocèle en $A$ signifie que $AB = AC$, donc les angles à la base, $\widehat{B}$ et $\widehat{C}$, sont égaux.

Il reste $180° - 40° = 140°$ à partager entre eux, à parts égales :

$$\widehat{B} = \widehat{C} = \frac{140°}{2} = 70°$$

Contrôle : $40 + 70 + 70 = 180$. C''est juste.

Attention au piège : l''angle au sommet n''est pas forcément celui qui est donné. Lis toujours en quel sommet le triangle est isocèle.', NULL, 12),
    (v_chapitre_id, 'Simulation : reconnaître un triangle', 4, 'interactif', '{
  "widget": "triangles-particuliers-5",
  "consigne": "Déplace un sommet jusqu''à obtenir un isocèle, un rectangle, puis un rectangle isocèle. Les mesures confirment ou démentent ton œil."
}', NULL, 10),
    (v_chapitre_id, 'Construire un triangle et calculer son aire', 5, 'texte', 'En 5ème, une construction nouvelle s''ajoute : connaissant **un côté et les deux angles qui lui sont adjacents**.

La méthode : tu traces le côté à la règle, puis tu reportes chaque angle au rapporteur depuis chacune de ses extrémités. Les deux demi-droites obtenues se coupent au troisième sommet.

Cela marche toujours, à une condition : la somme des deux angles donnés doit rester inférieure à 180°. Sinon les deux demi-droites s''éloignent l''une de l''autre et ne se rencontrent jamais.

Pour l''**aire**, la formule est :

$$\mathcal{A} = \frac{\text{base} \times \text{hauteur}}{2}$$

La hauteur est le segment perpendiculaire mené du sommet opposé à la base. Ce n''est pas le côté oblique : c''est l''erreur la plus fréquente.

Et tu peux choisir n''importe lequel des trois côtés comme base, à condition de prendre la hauteur qui lui correspond. Le résultat sera le même : c''est un excellent moyen de vérifier un calcul.

**Exercice corrigé**

Construis le triangle $ABC$ tel que $BC = 6$ cm, $\widehat{B} = 50°$ et $\widehat{C} = 60°$. Quelle est la mesure de $\widehat{A}$ ? Puis calcule l''aire sachant que la hauteur issue de $A$ mesure 3,5 cm.

*Correction.* On trace $[BC]$ de 6 cm. Depuis $B$, on reporte 50° ; depuis $C$, on reporte 60°. Les deux demi-droites se coupent en $A$.

L''angle restant vaut $\widehat{A} = 180° - 50° - 60° = 70°$.

Pour l''aire, avec $[BC]$ comme base :

$$\mathcal{A} = \frac{6 \times 3{,}5}{2} = \frac{21}{2} = 10{,}5 \text{ cm}^2$$', NULL, 12),
    (v_chapitre_id, 'Simulation : la base et sa hauteur', 6, 'interactif', '{
  "widget": "aire-triangle-5",
  "consigne": "Change de base et regarde la hauteur correspondante bouger. L''aire, elle, ne bouge pas : c''est ton contrôle de calcul."
}', NULL, 10),
    (v_chapitre_id, 'Les droites particulières du triangle', 7, 'texte', 'Quatre familles de droites, qu''il ne faut pas confondre. Deux partent d''un sommet, deux se rapportent à un côté ou à un angle.

La **hauteur** part d''un sommet et tombe perpendiculairement sur le côté opposé. Dans un triangle obtusangle, elle peut tomber en dehors du triangle, et c''est normal.

La **médiane** part d''un sommet et rejoint le **milieu** du côté opposé. Elle n''est pas perpendiculaire, sauf cas particulier.

La **médiatrice** se rapporte à un **côté** : elle lui est perpendiculaire et passe par son milieu. Elle ne passe pas forcément par un sommet.

La **bissectrice** se rapporte à un **angle** : elle le partage en deux angles égaux.

Un bon réflexe pour ne plus les confondre : demande-toi d''abord si la droite part d''un sommet ou se rapporte à un côté.

Dans un triangle isocèle en $A$, les quatre droites issues de $A$ se confondent. C''est le seul cas où cela arrive, et cela sert souvent à démontrer.

**Exercice corrigé**

Dans un triangle $ABC$, la droite $(d)$ passe par $A$ et coupe $[BC]$ en son milieu $I$. Est-ce une médiane, une médiatrice ou une hauteur ?

*Correction.* Elle part du sommet $A$ et rejoint le milieu du côté opposé : c''est donc une **médiane**.

Ce n''est pas une médiatrice, car une médiatrice n''a aucune raison de passer par $A$. Et ce n''est une hauteur que si, en plus, $(AI)$ est perpendiculaire à $(BC)$ — ce qui n''arriverait que si le triangle était isocèle en $A$.', NULL, 12),
    (v_chapitre_id, 'Simulation : hauteur, médiane, médiatrice, bissectrice', 8, 'interactif', '{
  "widget": "droites-triangle-5",
  "consigne": "Choisis la droite à tracer et déplace le sommet. Repère le moment où les quatre se confondent : il te dira quelle est la forme du triangle."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 9, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "Dans un triangle, $\\widehat{A} = 47°$ et $\\widehat{B} = 68°$. Combien vaut $\\widehat{C}$ ?",
      "choix": [
        "65°",
        "115°",
        "75°",
        "45°"
      ],
      "bonne": 0,
      "explication": "180 − 47 − 68 = 65°. La réponse 115° est la somme des deux angles donnés, pas le troisième."
    },
    {
      "question": "Dans un triangle équilatéral, chaque angle mesure :",
      "choix": [
        "45°",
        "60°",
        "90°",
        "cela dépend de la taille"
      ],
      "bonne": 1,
      "explication": "180 ÷ 3 = 60°, et cela ne dépend jamais de la taille du triangle."
    },
    {
      "question": "Un triangle isocèle en A a $\\widehat{A} = 40°$. Les angles à la base valent :",
      "choix": [
        "40°",
        "70°",
        "100°",
        "140°"
      ],
      "bonne": 1,
      "explication": "Il reste 140° à partager entre deux angles égaux, soit 70° chacun."
    },
    {
      "question": "L''aire d''un triangle de base 6 cm et de hauteur 3,5 cm vaut :",
      "choix": [
        "21 cm²",
        "10,5 cm²",
        "9,5 cm²",
        "10,5 cm"
      ],
      "bonne": 1,
      "explication": "(6 × 3,5) ÷ 2 = 10,5 cm². Oublier de diviser par 2 donne 21, et l''unité d''une aire est le cm²."
    },
    {
      "question": "Une droite qui part d''un sommet et rejoint le milieu du côté opposé est :",
      "choix": [
        "une hauteur",
        "une médiane",
        "une médiatrice",
        "une bissectrice"
      ],
      "bonne": 1,
      "explication": "C''est la définition de la médiane. La médiatrice se rapporte à un côté, pas à un sommet."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 8, Les triangles.';
END $m5$;
