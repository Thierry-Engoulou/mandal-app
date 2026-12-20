-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 13 : Le repérage d'un point sur une droite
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
  WHERE programme_id = v_programme_id AND ordre = 13;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage d''un point sur une droite', 13, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 13 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 13 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Abscisse et distance à zéro', 1, 'texte', 'Une droite graduée a trois ingrédients : une origine, notée $O$, un sens de parcours, et une unité de longueur.

Tout point $M$ de cette droite est alors repéré par un seul nombre, son **abscisse**, notée $x_M$. On écrit $M(x_M)$.

Les points situés dans le sens de parcours ont une abscisse positive, les autres une abscisse négative. L''origine a pour abscisse 0.

La **distance à zéro** de $x_M$ est la longueur $OM$. C''est le nombre sans son signe.

Deux points ayant des abscisses **opposées**, comme $-4$ et $+4$, sont à la même distance de l''origine, de part et d''autre.

**Exercice corrigé**

Sur une droite graduée d''unité 1 cm, place les points $A(-3)$, $B(2{,}5)$ et $C(-3)$. Que remarques-tu ? Donne la distance à zéro de chacun.

*Correction.* $A$ et $C$ ont la même abscisse $-3$ : ce sont donc **le même point**. Un point n''a qu''une seule abscisse, et une abscisse ne désigne qu''un seul point.

Distance à zéro de $A$ : $OA = 3$ cm. Distance à zéro de $B$ : $OB = 2{,}5$ cm.

Remarque : $A$ est plus loin de l''origine que $B$, bien que son abscisse soit plus petite. La distance ne tient pas compte du signe.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et placer une abscisse', 2, 'interactif', '{
  "widget": "abscisse-droite-graduee",
  "consigne": "Place des points à partir de leur abscisse, puis lis l''abscisse de points déjà posés. Change l''unité et regarde ce qui change — et ce qui ne change pas."
}', NULL, 10),
    (v_chapitre_id, 'La distance entre deux points', 3, 'texte', 'Pour calculer la distance entre deux points $A$ et $B$ d''une droite graduée, on soustrait les abscisses — mais toujours dans le bon sens.

$$AB = |x_B - x_A|$$

Les barres signifient « distance à zéro du résultat », c''est-à-dire sans le signe. En pratique, retiens la formule parlante :

$$AB = \text{la plus grande abscisse} - \text{la plus petite}$$

Une distance est **toujours positive**. Si tu trouves un résultat négatif, tu as soustrait à l''envers : change simplement le signe.

Et l''abscisse du **milieu** $I$ de $[AB]$ est la demi-somme :

$$x_I = \frac{x_A + x_B}{2}$$

**Exercice corrigé**

Soit $A(-4)$ et $B(7)$. Calcule $AB$, puis l''abscisse du milieu $I$ de $[AB]$.

*Correction.* La plus grande abscisse est 7, la plus petite est $-4$ :

$$AB = 7 - (-4) = 7 + 4 = 11$$

Attention au double signe moins : soustraire $-4$ revient à ajouter 4. C''est l''erreur la plus courante de ce calcul.

Pour le milieu :

$$x_I = \frac{-4 + 7}{2} = \frac{3}{2} = 1{,}5$$

Contrôle : $I$ doit être à égale distance de $A$ et de $B$. $IA = 1{,}5 - (-4) = 5{,}5$ et $IB = 7 - 1{,}5 = 5{,}5$. C''est juste, et $5{,}5$ est bien la moitié de 11.', NULL, 12),
    (v_chapitre_id, 'Simulation : distance et milieu', 4, 'interactif', '{
  "widget": "distance-milieu-abscisses",
  "consigne": "Déplace A et B sur la droite. La distance et le milieu se recalculent, et le double signe moins est mis en évidence quand il apparaît."
}', NULL, 10),
    (v_chapitre_id, 'Ranger des décimaux relatifs sur la droite', 5, 'texte', 'La droite graduée est le meilleur outil pour ranger des nombres relatifs, parce qu''elle rend la règle évidente : **le plus petit est le plus à gauche**.

Plus besoin de se demander si $-5$ est plus grand que $-2$ : il suffit de les placer. $-5$ est à gauche de $-2$, donc $-5 < -2$.

Pour placer un décimal, découpe l''intervalle entre deux entiers. Pour $-3{,}4$, il faut aller entre $-3$ et $-4$, et plus précisément à quatre dixièmes après $-3$ en allant vers la gauche.

Un piège fréquent : entre $-2{,}5$ et $-2{,}05$, lequel est le plus grand ? Compare d''abord les distances à zéro : $2{,}5 > 2{,}05$. Donc $-2{,}5$ est plus loin à gauche, donc plus petit. Autrement dit $-2{,}5 < -2{,}05$.

**Exercice corrigé**

Range dans l''ordre décroissant : $-1{,}8$ ; $0{,}3$ ; $-0{,}9$ ; $2$ ; $-2{,}1$.

*Correction.* Décroissant signifie du plus grand au plus petit, donc de droite à gauche sur la droite graduée.

Les positifs d''abord, du plus grand : 2, puis $0{,}3$.

Puis les négatifs, du plus proche de zéro au plus éloigné : $-0{,}9$, puis $-1{,}8$, puis $-2{,}1$.

$$2 > 0{,}3 > -0{,}9 > -1{,}8 > -2{,}1$$', NULL, 12),
    (v_chapitre_id, 'Simulation : ranger sur la droite', 6, 'interactif', '{
  "widget": "ranger-decimaux-relatifs",
  "consigne": "Place les nombres puis range-les. Le classement se vérifie tout seul : il suffit de lire la droite de gauche à droite."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 13', 7, 'quiz', '{
  "titre": "Quiz du chapitre 13",
  "questions": [
    {
      "question": "La distance à zéro de $-7{,}2$ vaut :",
      "choix": [
        "−7,2",
        "7,2",
        "0",
        "14,4"
      ],
      "bonne": 1,
      "explication": "La distance à zéro est le nombre sans son signe, et elle est toujours positive."
    },
    {
      "question": "Soit $A(-4)$ et $B(7)$. Combien vaut $AB$ ?",
      "choix": [
        "3",
        "11",
        "−11",
        "28"
      ],
      "bonne": 1,
      "explication": "AB = 7 − (−4) = 7 + 4 = 11. La réponse 3 vient d''une addition des abscisses au lieu de la soustraction."
    },
    {
      "question": "L''abscisse du milieu de [AB] avec $A(-4)$ et $B(7)$ est :",
      "choix": [
        "1,5",
        "11",
        "5,5",
        "3"
      ],
      "bonne": 0,
      "explication": "C''est la demi-somme : (−4 + 7) ÷ 2 = 1,5. La valeur 5,5 est la moitié de la distance, pas l''abscisse."
    },
    {
      "question": "Lequel de ces nombres est le plus grand ?",
      "choix": [
        "−2,5",
        "−2,05",
        "−3",
        "−2,9"
      ],
      "bonne": 1,
      "explication": "Entre négatifs, le plus grand est le plus proche de zéro : 2,05 est la plus petite distance à zéro."
    },
    {
      "question": "Une distance entre deux points peut-elle être négative ?",
      "choix": [
        "Oui, si les deux abscisses sont négatives",
        "Non, jamais",
        "Oui, si on soustrait à l''envers",
        "Seulement à gauche de l''origine"
      ],
      "bonne": 1,
      "explication": "Une distance est toujours positive. Un résultat négatif signale simplement qu''on a soustrait dans le mauvais sens."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 13, Le repérage d''un point sur une droite.';
END $m5$;
