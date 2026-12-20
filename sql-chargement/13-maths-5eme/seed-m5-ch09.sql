-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 9 : Les polygones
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
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les polygones', 9, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 9 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 9 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître les polygones', 1, 'texte', 'Un polygone est une figure fermée formée de segments. On le nomme par son nombre de côtés.

Trois côtés : triangle. Quatre : quadrilatère. Cinq : **pentagone**. Six : **hexagone**. Huit : **octogone**.

Un polygone est **régulier** quand tous ses côtés ont la même longueur **et** tous ses angles la même mesure. Il faut les deux conditions : un losange a quatre côtés égaux mais n''est pas régulier, parce que ses angles diffèrent.

Pour un polygone régulier à $n$ côtés, l''**angle au centre** vaut :

$$\frac{360°}{n}$$

C''est l''angle qui sépare deux sommets consécutifs vus depuis le centre. Pour l''hexagone, $360 \div 6 = 60°$ ; pour l''octogone, $360 \div 8 = 45°$.

Cette formule donne une méthode de construction : on trace un cercle et on reporte l''angle au centre autant de fois qu''il y a de côtés.

**Exercice corrigé**

Quel est l''angle au centre d''un pentagone régulier ? Comment le construire dans un cercle ?

*Correction.* Pour $n = 5$ :

$$\frac{360°}{5} = 72°$$

Pour le construire, on trace un cercle de centre $O$, on place un premier point $A$ sur le cercle, puis on reporte au rapporteur un angle de 72° depuis $[OA]$ pour obtenir $B$, et ainsi de suite.

Contrôle : $5 \times 72 = 360$. On revient exactement au point de départ, ce qui prouve que la construction se referme.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''angle au centre', 2, 'interactif', '{
  "widget": "polygone-regulier-5",
  "consigne": "Choisis le nombre de côtés et regarde l''angle au centre se calculer. Reporte-le tout autour du cercle jusqu''à refermer le polygone."
}', NULL, 10),
    (v_chapitre_id, 'Les caractérisations du parallélogramme', 3, 'texte', 'Un quadrilatère est un parallélogramme lorsque ses côtés opposés sont parallèles. Mais pour **démontrer** qu''une figure en est un, tu disposes de quatre portes d''entrée, et il suffit d''en franchir une seule.

Un quadrilatère est un parallélogramme si :

ses côtés opposés sont parallèles deux à deux ;

ou ses côtés opposés sont de même longueur deux à deux ;

ou ses **diagonales se coupent en leur milieu** ;

ou ses angles opposés sont égaux — et alors deux angles consécutifs sont supplémentaires, leur somme vaut 180°.

La troisième est la plus utile en exercice : une seule vérification, sur le point d''intersection des diagonales.

Et la famille se précise : avec un angle droit, c''est un **rectangle** ; avec deux côtés consécutifs égaux, un **losange** ; avec les deux, un **carré**.

**Exercice corrigé**

$ABCD$ est un quadrilatère dont les diagonales $[AC]$ et $[BD]$ se coupent en leur milieu $O$. De plus, $AC = BD$. Quelle est la nature précise de $ABCD$ ?

*Correction.* Les diagonales se coupent en leur milieu, donc $ABCD$ est un **parallélogramme**.

De plus, ses diagonales sont de même longueur. Or un parallélogramme dont les diagonales sont égales est un **rectangle**.

$ABCD$ est donc un rectangle. Il faudrait en plus des diagonales perpendiculaires pour que ce soit un carré.', NULL, 12),
    (v_chapitre_id, 'Simulation : la famille des quadrilatères', 4, 'interactif', '{
  "widget": "famille-quadrilateres-5",
  "consigne": "Déforme le quadrilatère et surveille les quatre caractérisations. Le nom de la figure change dès qu''une condition s''ajoute."
}', NULL, 10),
    (v_chapitre_id, 'Trapèzes, axes et centres de symétrie', 5, 'texte', 'Un **trapèze** est un quadrilatère qui a au moins deux côtés opposés parallèles. Ces deux côtés s''appellent les bases.

Le **trapèze isocèle** a en plus ses deux côtés non parallèles de même longueur. Il possède alors **un axe de symétrie** : la médiatrice de ses bases.

Attention : un trapèze isocèle n''a pas de centre de symétrie. Avoir un axe et avoir un centre sont deux choses différentes.

Résumons pour les figures du programme.

Le parallélogramme a un centre de symétrie — le point d''intersection des diagonales — mais aucun axe.

Le rectangle a un centre et deux axes ; le losange, un centre et deux axes ; le carré, un centre et quatre axes.

L''hexagone régulier a un centre et six axes ; l''octogone régulier, un centre et huit axes.

**Exercice corrigé**

Combien d''axes de symétrie possède un hexagone régulier ? A-t-il un centre de symétrie ?

*Correction.* L''hexagone régulier possède **six axes de symétrie** : trois passent par deux sommets opposés, et trois par les milieux de deux côtés opposés.

Il possède aussi un **centre de symétrie**, le centre du cercle qui le circonscrit. En effet, un demi-tour autour de ce point ramène la figure sur elle-même.

Règle générale utile : un polygone régulier à $n$ côtés a $n$ axes de symétrie, et il a un centre de symétrie seulement si $n$ est **pair**. Le triangle équilatéral, avec $n = 3$, n''en a donc pas.', NULL, 12),
    (v_chapitre_id, 'Simulation : axes et centre d''un polygone', 6, 'interactif', '{
  "widget": "symetries-polygones",
  "consigne": "Fais tourner ou replier la figure. Compte les axes, puis vérifie si le demi-tour la ramène sur elle-même."
}', NULL, 10),
    (v_chapitre_id, 'Les aires du parallélogramme et du trapèze', 7, 'texte', 'Deux formules nouvelles, et dans les deux cas un découpage explique tout.

**Le parallélogramme.**

$$\mathcal{A} = \text{base} \times \text{hauteur}$$

Pourquoi ? Découpe le triangle qui dépasse à droite et glisse-le à gauche : tu obtiens un rectangle de mêmes base et hauteur. Rien n''a été ajouté ni enlevé, donc l''aire est la même.

La hauteur est le segment perpendiculaire entre les deux bases, **pas le côté oblique**. C''est l''erreur qui coûte le plus de points.

**Le trapèze.**

$$\mathcal{A} = \frac{(B + b) \times h}{2}$$

où $B$ et $b$ sont les deux bases et $h$ la hauteur. Autrement dit : la moyenne des deux bases, multipliée par la hauteur.

Pourquoi ? Deux trapèzes identiques, dont l''un retourné, s''assemblent en un parallélogramme de base $B + b$ et de hauteur $h$. Le trapèze en est la moitié.

**Exercice corrigé**

Un champ a la forme d''un trapèze dont les bases mesurent 25 m et 15 m, et la hauteur 12 m. Quelle est son aire ?

*Correction.*

$$\mathcal{A} = \frac{(25 + 15) \times 12}{2} = \frac{40 \times 12}{2} = \frac{480}{2} = 240$$

**L''aire du champ est de 240 m².**

Contrôle de bon sens : le trapèze est compris entre un rectangle de 15 m sur 12 m (180 m²) et un de 25 m sur 12 m (300 m²). Nos 240 m² sont bien entre les deux.', NULL, 12),
    (v_chapitre_id, 'Simulation : découper pour trouver l''aire', 8, 'interactif', '{
  "widget": "aires-parallelogramme-trapeze",
  "consigne": "Fais glisser le triangle du parallélogramme, puis retourne un second trapèze pour fabriquer le parallélogramme. Les formules se construisent sous tes yeux."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 9, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Quel est l''angle au centre d''un pentagone régulier ?",
      "choix": [
        "60°",
        "72°",
        "45°",
        "108°"
      ],
      "bonne": 1,
      "explication": "360 ÷ 5 = 72°. La valeur 108° est l''angle intérieur du pentagone, pas l''angle au centre."
    },
    {
      "question": "Un quadrilatère dont les diagonales se coupent en leur milieu est :",
      "choix": [
        "un trapèze",
        "un parallélogramme",
        "forcément un carré",
        "un polygone régulier"
      ],
      "bonne": 1,
      "explication": "C''est l''une des quatre caractérisations du parallélogramme, et la plus rapide à vérifier."
    },
    {
      "question": "Un parallélogramme dont les diagonales sont de même longueur est :",
      "choix": [
        "un losange",
        "un rectangle",
        "un trapèze",
        "un carré"
      ],
      "bonne": 1,
      "explication": "Des diagonales égales donnent un rectangle. Il faudrait en plus qu''elles soient perpendiculaires pour avoir un carré."
    },
    {
      "question": "Combien d''axes de symétrie a un hexagone régulier ?",
      "choix": [
        "3",
        "6",
        "2",
        "une infinité"
      ],
      "bonne": 1,
      "explication": "Un polygone régulier à n côtés a n axes de symétrie, donc six ici."
    },
    {
      "question": "L''aire d''un trapèze de bases 25 m et 15 m et de hauteur 12 m vaut :",
      "choix": [
        "480 m²",
        "240 m²",
        "300 m²",
        "40 m²"
      ],
      "bonne": 1,
      "explication": "(25 + 15) × 12 ÷ 2 = 240 m². Oublier de diviser par 2 donne 480."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 9, Les polygones.';
END $m5$;
