-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 9 : Le cercle
-- Module 11 : Configurations et transformations élémentaires du plan, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cercle', 9, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Positions relatives d''une droite et d''un cercle', 1, 'texte', 'Soit un cercle $\mathcal{C}(O ; r)$ et une droite $(d)$. Tout se décide en comparant $r$ à la distance $d$ du centre à la droite, c''est-à-dire la longueur $OH$ où $H$ est le pied de la perpendiculaire.

**Si $d > r$** : la droite est **extérieure** au cercle. Aucun point commun.

**Si $d = r$** : la droite est **tangente** au cercle, en $H$. Un seul point commun, et $(d)$ est perpendiculaire à $(OH)$.

**Si $d < r$** : la droite est **sécante** au cercle. Deux points communs.

Le cas tangent est le plus riche, parce qu''il donne un angle droit gratuitement, et un angle droit ouvre la porte à Pythagore.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 5 cm. Une droite $(d)$ est telle que la distance de $O$ à $(d)$ vaut 5 cm. Un point $M$ de $(d)$ est à 13 cm de $O$. Calcule la distance de $M$ au point de contact.

*Correction.* Comme la distance du centre à la droite vaut exactement le rayon, $(d)$ est **tangente** au cercle, en un point $H$ tel que $OH = 5$ cm.

La tangente est perpendiculaire au rayon au point de contact, donc le triangle $OHM$ est rectangle en $H$.

D''après le théorème de Pythagore :

$$OM^2 = OH^2 + HM^2$$

$$13^2 = 5^2 + HM^2$$

$$HM^2 = 169 - 25 = 144 \quad \text{donc} \quad HM = 12 \text{ cm}$$

Tu reconnais le triplet $(5 ; 12 ; 13)$.', NULL, 12),
    (v_chapitre_id, 'Simulation : la droite qui s''approche du cercle', 2, 'interactif', '{
  "widget": "droite-cercle-positions",
  "consigne": "Rapproche la droite du centre et surveille la distance. Les trois positions se succèdent, avec leurs valeurs charnières."
}', NULL, 10),
    (v_chapitre_id, 'Construire les tangentes à un cercle', 3, 'texte', 'Deux constructions sont au programme.

**La tangente en un point $A$ du cercle.** C''est immédiat : on trace le rayon $[OA]$, puis la perpendiculaire à $(OA)$ passant par $A$. Une seule tangente existe en chaque point du cercle.

**Les tangentes issues d''un point $P$ extérieur.** Là, il y en a exactement **deux**, et la construction repose sur une idée élégante.

Si $T$ est un point de contact, alors l''angle $\widehat{OTP}$ est droit. Donc $T$ voit le segment $[OP]$ sous un angle droit, donc $T$ appartient au **cercle de diamètre $[OP]$**.

D''où la méthode : on trace le cercle de diamètre $[OP]$, et il coupe le cercle de départ en deux points, qui sont les deux points de contact.

Propriété utile : les deux tangentes issues de $P$ ont la même longueur, $PT_1 = PT_2$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. Un point $P$ est tel que $OP = 10$ cm. Calcule la longueur des tangentes issues de $P$.

*Correction.* Soit $T$ un point de contact. Le triangle $OTP$ est rectangle en $T$, puisque la tangente est perpendiculaire au rayon.

$$OP^2 = OT^2 + TP^2$$

$$10^2 = 6^2 + TP^2$$

$$TP^2 = 100 - 36 = 64 \quad \text{donc} \quad TP = 8 \text{ cm}$$

**Les deux tangentes issues de $P$ mesurent 8 cm chacune.** Encore un triplet connu, $(6 ; 8 ; 10)$.', NULL, 12),
    (v_chapitre_id, 'Simulation : les deux tangentes depuis un point', 4, 'interactif', '{
  "widget": "tangentes-point-exterieur",
  "consigne": "Trace le cercle de diamètre OP et regarde apparaître les deux points de contact. Approche P du cercle : les deux tangentes se rejoignent."
}', NULL, 10),
    (v_chapitre_id, 'Angle au centre et longueur d''arc', 5, 'texte', 'Un **angle au centre** a son sommet au centre du cercle. Il **intercepte** un arc, celui qui est compris entre ses deux côtés.

**Propriété.** Dans un même cercle, deux angles au centre égaux interceptent deux arcs de même longueur, et réciproquement.

C''est logique : l''arc est proportionnel à l''angle. Un angle deux fois plus grand découpe un arc deux fois plus long.

D''où la formule de la **longueur d''un arc** intercepté par un angle au centre de mesure $\alpha$ :

$$\ell = \frac{\alpha}{360°} \times 2\pi r$$

On prend la fraction du tour complet, puis on l''applique au périmètre entier. Un angle de 360° redonne bien $2\pi r$, et un angle de 90° donne le quart du périmètre.

**Exercice corrigé**

Dans un cercle de rayon 10 cm, un angle au centre mesure 72°. Quelle est la longueur de l''arc intercepté ?

*Correction.* Le périmètre complet vaut :

$$2 \times 3{,}14 \times 10 = 62{,}8 \text{ cm}$$

L''arc correspond à la fraction $\dfrac{72}{360} = \dfrac{1}{5}$ du tour.

$$\ell = \frac{1}{5} \times 62{,}8 = 12{,}56 \text{ cm}$$

**L''arc mesure environ 12,56 cm.**

Contrôle de bon sens : un cinquième du tour, c''est bien ce qu''on attend pour 72°, puisque $5 \times 72 = 360$.', NULL, 12),
    (v_chapitre_id, 'Simulation : angle au centre et arc', 6, 'interactif', '{
  "widget": "angle-centre-arc",
  "consigne": "Ouvre l''angle au centre et regarde l''arc s''allonger proportionnellement. La fraction du tour s''affiche à chaque instant."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 7, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Si la distance du centre à la droite vaut exactement le rayon, la droite est :",
      "choix": [
        "extérieure",
        "tangente",
        "sécante",
        "un diamètre"
      ],
      "bonne": 1,
      "explication": "Un seul point commun, et la tangente est perpendiculaire au rayon en ce point."
    },
    {
      "question": "Combien de tangentes peut-on tracer depuis un point extérieur à un cercle ?",
      "choix": [
        "une",
        "deux",
        "trois",
        "une infinité"
      ],
      "bonne": 1,
      "explication": "Exactement deux, et elles ont la même longueur depuis ce point."
    },
    {
      "question": "Avec OP = 10 cm et un rayon de 6 cm, la longueur de chaque tangente issue de P est :",
      "choix": [
        "4 cm",
        "8 cm",
        "16 cm",
        "136 cm"
      ],
      "bonne": 1,
      "explication": "Le triangle est rectangle au point de contact : TP² = 100 − 36 = 64, donc TP = 8 cm."
    },
    {
      "question": "La longueur d''un arc intercepté par un angle au centre α vaut :",
      "choix": [
        "$\\alpha \\times r$",
        "$\\dfrac{\\alpha}{360} \\times 2\\pi r$",
        "$\\dfrac{\\alpha}{180} \\times \\pi r^2$",
        "$2\\pi r$"
      ],
      "bonne": 1,
      "explication": "On prend la fraction du tour complet, puis on l''applique au périmètre."
    },
    {
      "question": "Dans un cercle de rayon 10 cm, un angle au centre de 72° intercepte un arc de :",
      "choix": [
        "12,56 cm",
        "62,8 cm",
        "7,2 cm",
        "31,4 cm"
      ],
      "bonne": 0,
      "explication": "72° est le cinquième de 360°, donc l''arc vaut 62,8 ÷ 5 = 12,56 cm."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 9, Le cercle.';
END $m4$;
