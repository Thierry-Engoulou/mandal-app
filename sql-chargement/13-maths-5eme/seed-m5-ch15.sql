-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 15 : Le prisme droit
-- Module 8 : Solides de l'espace — 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 15;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le prisme droit', 15, 'Module 8 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 15 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 15 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Décrire un prisme droit', 1, 'texte', 'Un **prisme droit** est un solide formé de deux **bases** polygonales, parallèles et superposables, reliées par des **faces latérales rectangulaires** perpendiculaires aux bases.

Si la base a $n$ côtés, tu peux tout compter sans dessiner.

Nombre de faces latérales : $n$, une par côté de la base.

Nombre total de faces : $n + 2$, en ajoutant les deux bases.

Nombre d''arêtes : $3n$ — $n$ sur chaque base, et $n$ arêtes latérales.

Nombre de sommets : $2n$, les sommets des deux bases.

La **hauteur** du prisme est la distance entre les deux bases, c''est-à-dire la longueur d''une arête latérale.

Remarque utile : le pavé droit que tu connais depuis la 6ème est un prisme droit dont la base est un rectangle. Le cube aussi.

**Exercice corrigé**

Un prisme droit a pour base un pentagone. Combien a-t-il de faces, d''arêtes et de sommets ?

*Correction.* La base a $n = 5$ côtés.

Faces : $n + 2 = 5 + 2 = 7$ faces, dont 5 rectangulaires et 2 pentagonales.

Arêtes : $3n = 3 \times 5 = 15$ arêtes.

Sommets : $2n = 2 \times 5 = 10$ sommets.

Contrôle possible avec la relation d''Euler, $S - A + F = 2$ : $10 - 15 + 7 = 2$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : compter les faces, arêtes et sommets', 2, 'interactif', '{
  "widget": "prisme-denombrement",
  "consigne": "Change le nombre de côtés de la base et regarde le solide se transformer. Compte à la main, puis compare aux formules."
}', NULL, 10),
    (v_chapitre_id, 'Les aires du prisme droit', 3, 'texte', 'Déplie le prisme et tout devient simple. Son patron est fait de deux bases identiques, et d''un grand rectangle qui fait le tour.

**L''aire latérale** est l''aire de ce grand rectangle. Sa largeur est le périmètre de la base, sa hauteur est celle du prisme :

$$\mathcal{A}_{\text{lat}} = \mathcal{P}_{\text{base}} \times h$$

**L''aire totale** ajoute les deux bases :

$$\mathcal{A}_{\text{tot}} = \mathcal{A}_{\text{lat}} + 2 \times \mathcal{A}_{\text{base}}$$

C''est la même idée que pour le cylindre : ce qui fait le tour se déplie en rectangle, et ce qui ferme se compte deux fois.

**Exercice corrigé**

Un prisme droit a pour base un triangle de côtés 3 cm, 4 cm et 5 cm, d''aire 6 cm². Sa hauteur est de 10 cm. Calcule son aire latérale, puis son aire totale.

*Correction.* Le périmètre de la base vaut $3 + 4 + 5 = 12$ cm.

$$\mathcal{A}_{\text{lat}} = 12 \times 10 = 120 \text{ cm}^2$$

$$\mathcal{A}_{\text{tot}} = 120 + 2 \times 6 = 120 + 12 = 132 \text{ cm}^2$$

**L''aire totale est de 132 cm².**

Remarque : le triangle de côtés 3, 4 et 5 est rectangle, et son aire vaut bien $\dfrac{3 \times 4}{2} = 6$ cm².', NULL, 12),
    (v_chapitre_id, 'Simulation : déplier le prisme', 4, 'interactif', '{
  "widget": "patron-prisme-droit",
  "consigne": "Déplie et replie le prisme. La largeur du grand rectangle est le périmètre de la base : vérifie-le en comptant."
}', NULL, 10),
    (v_chapitre_id, 'Le volume du prisme droit', 5, 'texte', 'Le volume d''un prisme droit obéit à la règle la plus générale de la géométrie dans l''espace :

$$\mathcal{V} = \mathcal{A}_{\text{base}} \times h$$

L''idée est la même que pour le pavé : on empile des tranches identiques, toutes de la forme de la base. Il y en a autant que la hauteur l''autorise.

Cette formule marche pour le pavé droit, pour le cube, pour le prisme à base triangulaire, et même pour le cylindre — dont la base est un disque. C''est pour cela qu''il vaut mieux la retenir sous cette forme que sous la forme « longueur fois largeur fois hauteur », qui ne vaut que pour le pavé.

Attention aux unités. Une aire est en cm², un volume en cm³. Et pour les contenances : $1 \text{ L} = 1 \text{ dm}^3 = 1000 \text{ cm}^3$.

**Exercice corrigé**

Une rigole en béton a la forme d''un prisme droit dont la base est un trapèze d''aire 0,45 m². Elle mesure 12 m de long. Quel volume de terre a-t-il fallu creuser, et combien cela fait-il de litres ?

*Correction.* Ici la hauteur du prisme est sa longueur, 12 m.

$$\mathcal{V} = 0{,}45 \times 12 = 5{,}4 \text{ m}^3$$

Pour les litres : $1 \text{ m}^3 = 1000 \text{ L}$, donc

$$5{,}4 \text{ m}^3 = 5400 \text{ L}$$

**Il a fallu creuser 5,4 m³, soit 5 400 litres.**', NULL, 12),
    (v_chapitre_id, 'Simulation : empiler les tranches', 6, 'interactif', '{
  "widget": "volume-prisme",
  "consigne": "Choisis la forme de la base, puis empile les tranches une à une. Le volume se construit en même temps que le solide."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 15', 7, 'quiz', '{
  "titre": "Quiz du chapitre 15",
  "questions": [
    {
      "question": "Un prisme droit dont la base a 5 côtés possède combien de faces ?",
      "choix": [
        "5",
        "7",
        "10",
        "15"
      ],
      "bonne": 1,
      "explication": "n + 2 = 5 + 2 = 7 faces : cinq rectangles latéraux et deux pentagones."
    },
    {
      "question": "Combien d''arêtes a un prisme droit à base pentagonale ?",
      "choix": [
        "10",
        "12",
        "15",
        "20"
      ],
      "bonne": 2,
      "explication": "3n = 15 arêtes : cinq en haut, cinq en bas, cinq verticales."
    },
    {
      "question": "L''aire latérale d''un prisme droit vaut :",
      "choix": [
        "aire de la base × hauteur",
        "périmètre de la base × hauteur",
        "2 × aire de la base",
        "périmètre × périmètre"
      ],
      "bonne": 1,
      "explication": "La face latérale dépliée est un rectangle de largeur égale au périmètre de la base."
    },
    {
      "question": "Le volume d''un prisme droit vaut :",
      "choix": [
        "périmètre de la base × hauteur",
        "aire de la base × hauteur",
        "aire totale × hauteur",
        "longueur × largeur × hauteur"
      ],
      "bonne": 1,
      "explication": "Aire de la base fois hauteur, car on empile des tranches identiques à la base. La dernière formule ne vaut que pour le pavé."
    },
    {
      "question": "Un prisme de base 0,45 m² et de longueur 12 m a un volume de :",
      "choix": [
        "5,4 m³",
        "54 m³",
        "5,4 m²",
        "0,0375 m³"
      ],
      "bonne": 0,
      "explication": "0,45 × 12 = 5,4 m³, soit 5 400 litres. Un volume s''exprime en m³, pas en m²."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 15, Le prisme droit.';
END $m5$;
