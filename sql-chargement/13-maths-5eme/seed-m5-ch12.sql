-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 12 : Le cercle
-- Module 7 : Configurations et transformations élémentaires du plan — 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cercle', 12, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 12 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 12 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le cercle circonscrit à un triangle', 1, 'texte', 'Le **cercle circonscrit** à un triangle est le cercle qui passe par ses trois sommets.

Tout triangle en possède un, et un seul. Pour en trouver le centre, on utilise la caractérisation de la médiatrice.

Le centre doit être à égale distance de $A$ et de $B$ : il est donc sur la médiatrice de $[AB]$. Il doit aussi être à égale distance de $B$ et de $C$ : il est donc sur la médiatrice de $[BC]$.

Le centre est donc le **point d''intersection des médiatrices** des côtés. Et comme il est alors automatiquement à égale distance de $A$ et de $C$, la troisième médiatrice y passe aussi : les trois médiatrices d''un triangle sont concourantes.

Le rayon est la distance de ce centre à n''importe lequel des trois sommets.

**Cas particulier à connaître.** Dans un triangle **rectangle**, le centre du cercle circonscrit est le **milieu de l''hypoténuse**. L''hypoténuse en est donc un diamètre.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $A$, avec $BC = 10$ cm. Où se trouve le centre de son cercle circonscrit, et quel est son rayon ?

*Correction.* Le triangle est rectangle en $A$, donc son hypoténuse est $[BC]$, le côté opposé à l''angle droit.

Le centre du cercle circonscrit est donc le **milieu $O$ de $[BC]$**.

Le rayon vaut la moitié de l''hypoténuse :

$$r = \frac{BC}{2} = \frac{10}{2} = 5 \text{ cm}$$

Et l''on a $OA = OB = OC = 5$ cm, ce qui donne au passage une propriété utile : dans un triangle rectangle, la médiane issue de l''angle droit mesure la moitié de l''hypoténuse.', NULL, 12),
    (v_chapitre_id, 'Simulation : le cercle circonscrit', 2, 'interactif', '{
  "widget": "cercle-circonscrit",
  "consigne": "Déplace les sommets et regarde les trois médiatrices se croiser en un seul point. Rends le triangle rectangle : le centre glisse sur l''hypoténuse."
}', NULL, 10),
    (v_chapitre_id, 'Les positions relatives de deux cercles', 3, 'texte', 'Deux cercles $\mathcal{C}(O ; r)$ et $\mathcal{C}''(O'' ; r'')$, avec $r \geqslant r''$, peuvent se placer de cinq façons. Tout se décide en comparant la distance $OO''$ aux deux sommes et différences des rayons.

**Disjoints extérieurement** : $OO'' > r + r''$. Ils sont l''un à côté de l''autre, sans se toucher. Aucun point commun.

**Tangents extérieurement** : $OO'' = r + r''$. Ils se touchent en un seul point, et chacun reste à l''extérieur de l''autre.

**Sécants** : $r - r'' < OO'' < r + r''$. Ils se coupent en deux points.

**Tangents intérieurement** : $OO'' = r - r''$. Le petit touche le grand de l''intérieur, en un seul point.

**Disjoints intérieurement** : $OO'' < r - r''$. Le petit est entièrement à l''intérieur du grand, sans le toucher.

La méthode est toujours la même : calcule $r + r''$, calcule $r - r''$, et place $OO''$ par rapport à ces deux nombres.

**Exercice corrigé**

Deux cercles ont pour rayons $r = 7$ cm et $r'' = 3$ cm, et leurs centres sont distants de $OO'' = 10$ cm. Quelle est leur position relative ? Et si $OO'' = 5$ cm ?

*Correction.* Calculons les repères : $r + r'' = 10$ cm et $r - r'' = 4$ cm.

Premier cas : $OO'' = 10 = r + r''$. Les cercles sont **tangents extérieurement** : ils se touchent en un seul point.

Second cas : $OO'' = 5$ cm. On a $4 < 5 < 10$, donc $r - r'' < OO'' < r + r''$. Les cercles sont **sécants** : ils se coupent en deux points.', NULL, 12),
    (v_chapitre_id, 'Simulation : deux cercles qui se rapprochent', 4, 'interactif', '{
  "widget": "positions-deux-cercles",
  "consigne": "Fais varier la distance entre les centres et les deux rayons. Les cinq positions défilent, et les valeurs charnières s''affichent."
}', NULL, 10),
    (v_chapitre_id, 'Tangente et vocabulaire du cercle', 5, 'texte', 'Révisons et complétons le vocabulaire.

Le **rayon** relie le centre à un point du cercle. Le **diamètre** traverse le cercle en passant par le centre, et vaut deux fois le rayon.

Une **corde** joint deux points du cercle sans passer forcément par le centre. Le diamètre est la plus longue des cordes.

Un **arc** est une portion du cercle entre deux points.

Une **tangente** est une droite qui touche le cercle en un seul point. Propriété essentielle : **la tangente est perpendiculaire au rayon** mené au point de contact.

Pour un point $M$ et un cercle de centre $O$ et de rayon $r$, trois positions : $M$ est à l''intérieur si $OM < r$, sur le cercle si $OM = r$, à l''extérieur si $OM > r$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. La droite $(d)$ est tangente au cercle en $T$. Que vaut $OT$, et quel est l''angle entre $(OT)$ et $(d)$ ?

*Correction.* Le point $T$ appartient au cercle, donc $OT$ est un rayon :

$$OT = 6 \text{ cm}$$

La tangente étant perpendiculaire au rayon mené au point de contact, l''angle entre $(OT)$ et $(d)$ est un **angle droit**, soit 90°.

Conséquence pratique : $T$ est le point de $(d)$ le plus proche de $O$. Tout autre point de la tangente est à plus de 6 cm du centre, donc à l''extérieur du cercle.', NULL, 12),
    (v_chapitre_id, 'Simulation : dedans, dessus, dehors', 6, 'interactif', '{
  "widget": "cercle-tangente-position",
  "consigne": "Déplace un point et une droite autour du cercle. Surveille la distance au centre et l''angle au point de contact."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 12', 7, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Le centre du cercle circonscrit à un triangle est le point d''intersection :",
      "choix": [
        "des médianes",
        "des hauteurs",
        "des médiatrices",
        "des bissectrices"
      ],
      "bonne": 2,
      "explication": "Le centre doit être à égale distance des trois sommets, ce qui est exactement la caractérisation des médiatrices."
    },
    {
      "question": "Dans un triangle rectangle, le centre du cercle circonscrit est :",
      "choix": [
        "le sommet de l''angle droit",
        "le milieu de l''hypoténuse",
        "le centre de gravité",
        "en dehors du triangle"
      ],
      "bonne": 1,
      "explication": "L''hypoténuse est un diamètre du cercle circonscrit, donc son milieu en est le centre."
    },
    {
      "question": "Un triangle rectangle a une hypoténuse de 10 cm. Le rayon de son cercle circonscrit vaut :",
      "choix": [
        "10 cm",
        "5 cm",
        "20 cm",
        "on ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Le rayon est la moitié de l''hypoténuse : 5 cm."
    },
    {
      "question": "Deux cercles de rayons 7 cm et 3 cm ont leurs centres distants de 10 cm. Ils sont :",
      "choix": [
        "sécants",
        "tangents extérieurement",
        "disjoints extérieurement",
        "tangents intérieurement"
      ],
      "bonne": 1,
      "explication": "OO'' = 10 = 7 + 3, exactement la somme des rayons : les cercles se touchent en un seul point, de l''extérieur."
    },
    {
      "question": "Une tangente à un cercle est perpendiculaire :",
      "choix": [
        "à une corde",
        "au diamètre horizontal",
        "au rayon mené au point de contact",
        "à toutes les cordes"
      ],
      "bonne": 2,
      "explication": "C''est la propriété fondamentale de la tangente, et elle fait du point de contact le point le plus proche du centre."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 12, Le cercle.';
END $m5$;
