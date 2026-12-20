-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 7 : Les distances et la médiatrice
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les distances et la médiatrice', 7, 'Module 7 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'L''inégalité triangulaire', 1, 'texte', 'Pour trois points $A$, $B$ et $C$ du plan, on a toujours :

$$AC \leqslant AB + BC$$

Autrement dit, le chemin direct de $A$ à $C$ n''est jamais plus long que le détour par $B$. La ligne droite est le plus court chemin.

Le cas d''égalité est le plus intéressant. On a $AC = AB + BC$ **si et seulement si** le point $B$ appartient au segment $[AC]$. Si $B$ est ailleurs, l''inégalité est stricte.

Cette propriété sert à savoir si un triangle est constructible. Pour trois longueurs données, le triangle existe seulement si **la plus grande est plus petite que la somme des deux autres**. Sinon les deux arcs de cercle ne se rencontrent jamais.

**Exercice corrigé**

Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?

*Correction.* La plus grande longueur est 9 cm. La somme des deux autres vaut $3 + 4 = 7$ cm.

Comme $9 > 7$, l''inégalité triangulaire n''est pas respectée : **ce triangle n''existe pas**.

En traçant, tu verrais les deux arcs rester chacun de leur côté, trop courts pour se croiser. En revanche, avec 3 cm, 4 cm et 6 cm, on aurait $6 < 3 + 4 = 7$, et le triangle serait constructible.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''inégalité triangulaire', 2, 'interactif', '{
  "widget": "inegalite-triangulaire",
  "consigne": "Règle les trois longueurs et regarde les arcs se rapprocher ou s''éloigner. Cherche le moment exact où le triangle cesse d''exister."
}', NULL, 10),
    (v_chapitre_id, 'Caractériser un segment et une médiatrice', 3, 'texte', 'Deux caractérisations à connaître par cœur, parce qu''elles servent à **justifier** et pas seulement à constater.

**Le segment.** Un point $M$ appartient au segment $[AB]$ si et seulement si :

$$MA + MB = AB$$

C''est le cas d''égalité de l''inégalité triangulaire. Si la somme dépasse $AB$, le point est en dehors du segment.

**La médiatrice.** Un point $M$ appartient à la médiatrice de $[AB]$ si et seulement si :

$$MA = MB$$

La médiatrice est donc **l''ensemble de tous les points à égale distance de $A$ et de $B$**. C''est sa vraie définition, bien plus utile que « la perpendiculaire au milieu », qui n''en est qu''une conséquence.

Pour la construire à la règle et au compas : tu prends un écartement plus grand que la moitié de $AB$, tu traces un arc depuis $A$, puis le même depuis $B$. Les deux arcs se coupent en deux points, et la droite qui les joint est la médiatrice.

**Exercice corrigé**

$A$ et $B$ sont deux points tels que $AB = 7$ cm. Un point $M$ vérifie $MA = 4$ cm et $MB = 3$ cm. Que peux-tu dire de $M$ ? Et si $MA = MB = 5$ cm ?

*Correction.* Premier cas : $MA + MB = 4 + 3 = 7 = AB$. L''égalité est atteinte, donc **$M$ appartient au segment $[AB]$**.

Second cas : $MA = MB = 5$ cm, donc $M$ est à égale distance de $A$ et de $B$ : **$M$ appartient à la médiatrice de $[AB]$**.

Remarque : il n''est pas sur $[AB]$, car $5 + 5 = 10 \neq 7$. Il est au-dessus ou au-dessous du segment.', NULL, 12),
    (v_chapitre_id, 'Simulation : la médiatrice, ensemble de points', 4, 'interactif', '{
  "widget": "mediatrice-ensemble-points",
  "consigne": "Déplace le point M et surveille MA et MB. Marque tous les endroits où les deux distances sont égales : la médiatrice se dessine d''elle-même."
}', NULL, 10),
    (v_chapitre_id, 'Construire à la règle et au compas', 5, 'texte', 'Trois constructions reposent sur le même geste : reporter un écartement.

**La médiatrice d''un segment.** Deux arcs de même rayon, depuis chaque extrémité. La droite qui joint leurs deux intersections est la médiatrice.

**Le milieu d''un segment.** C''est le point où la médiatrice coupe le segment. On ne mesure pas : on construit, et c''est bien plus précis.

**Reporter une longueur.** On ouvre le compas sur $[AB]$, et on pose la pointe où l''on veut. L''écartement ne change pas pendant le déplacement : c''est tout l''intérêt du compas.

Une règle de présentation qui rapporte des points à l''examen : **laisse les traits de construction visibles**. Un correcteur doit voir les arcs. Une figure propre mais sans traces de compas ne prouve rien.

**Exercice corrigé**

Construis un point $M$ tel que $MA = MB$ et $MA = 5$ cm, avec $AB = 7$ cm.

*Correction.* Puisque $MA = MB$, le point $M$ est sur la médiatrice de $[AB]$. On la construit d''abord, avec deux arcs de rayon supérieur à 3,5 cm.

Puisque $MA = 5$ cm, le point $M$ est aussi sur le cercle de centre $A$ et de rayon 5 cm. On trace ce cercle.

$M$ est donc à l''intersection de la médiatrice et de ce cercle. Il y a **deux solutions**, une de chaque côté du segment — et il faut le dire, c''est ce qu''attend le correcteur.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire au compas', 6, 'interactif', '{
  "widget": "construction-compas-5",
  "consigne": "Enchaîne les trois gestes : reporter une longueur, trouver un milieu, tracer une médiatrice. Les traits de construction restent affichés."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 7, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?",
      "choix": [
        "Oui",
        "Non, car 9 > 3 + 4",
        "Oui, mais il sera plat",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "La plus grande longueur doit rester inférieure à la somme des deux autres. Ici 9 > 7, donc les arcs ne se croisent pas."
    },
    {
      "question": "Si $MA + MB = AB$, que peut-on dire du point M ?",
      "choix": [
        "Il est sur la médiatrice de [AB]",
        "Il appartient au segment [AB]",
        "Il est le milieu de [AB]",
        "Il est en dehors de [AB]"
      ],
      "bonne": 1,
      "explication": "C''est le cas d''égalité de l''inégalité triangulaire : il caractérise exactement l''appartenance au segment. Le milieu vérifierait en plus MA = MB."
    },
    {
      "question": "La médiatrice de [AB] est l''ensemble des points M tels que :",
      "choix": [
        "MA + MB = AB",
        "MA = MB",
        "MA = AB",
        "MA × MB = AB"
      ],
      "bonne": 1,
      "explication": "L''équidistance est la définition même de la médiatrice. Être perpendiculaire au milieu en est la conséquence."
    },
    {
      "question": "Pour tracer une médiatrice au compas, l''écartement doit être :",
      "choix": [
        "égal à AB",
        "supérieur à la moitié de AB",
        "inférieur à la moitié de AB",
        "quelconque"
      ],
      "bonne": 1,
      "explication": "En dessous de la moitié de AB, les deux arcs restent chacun de leur côté et ne se coupent jamais."
    },
    {
      "question": "Combien y a-t-il de points M vérifiant MA = MB = 5 cm, avec AB = 7 cm ?",
      "choix": [
        "aucun",
        "un seul",
        "deux",
        "une infinité"
      ],
      "bonne": 2,
      "explication": "Le cercle de centre A et de rayon 5 cm coupe la médiatrice en deux points, un de chaque côté du segment."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 7, Les distances et la médiatrice.';
END $m5$;
