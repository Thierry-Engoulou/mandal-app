-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 5 : La proportionnalité
-- Module 6 : Organisation et gestion des données — 9 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité', 5, 'Module 6 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 5 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 5 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître une situation de proportionnalité', 1, 'texte', 'Deux grandeurs sont proportionnelles quand on passe de l''une à l''autre en multipliant **toujours par le même nombre**. Ce nombre s''appelle le coefficient de proportionnalité.

Le test est simple : tu divises chaque valeur de la seconde ligne par celle du dessus. Si tu retrouves toujours le même quotient, c''est proportionnel.

| Kilos d''arachides | 1 | 2 | 5 | 8 |
|---|---|---|---|---|
| Prix en F CFA | 600 | 1 200 | 3 000 | 4 800 |

Ici $600 \div 1 = 600$, $1200 \div 2 = 600$, $3000 \div 5 = 600$, $4800 \div 8 = 600$. Le coefficient vaut 600 F par kilo.

Attention aux fausses proportionnalités. L''âge et la taille d''un enfant ne sont pas proportionnels : un homme de 40 ans ne mesure pas 17 mètres. De même, un prix auquel s''ajoute un transport fixe n''est plus proportionnel, parce que zéro article coûterait quand même le transport.

**Exercice corrigé**

Le tableau suivant est-il proportionnel ?

| Nombre de cahiers | 1 | 2 | 4 | 10 |
|---|---|---|---|---|
| Prix payé | 550 | 900 | 1 600 | 3 700 |

*Correction.* $550 \div 1 = 550$ mais $900 \div 2 = 450$. Les quotients diffèrent, donc **ce n''est pas proportionnel**.

L''explication : il y a 200 F de frais fixes, plus 350 F par cahier. On vérifie avec $350 \times 10 + 200 = 3700$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : proportionnel ou pas ?', 2, 'interactif', '{
  "widget": "proportionnalite-quotients",
  "consigne": "Affiche les quotients ligne par ligne. S''ils sont tous égaux, le tableau est proportionnel ; sinon, cherche ce qui casse la régularité."
}', NULL, 10),
    (v_chapitre_id, 'Vitesse, masse volumique et débit', 3, 'texte', 'Trois coefficients de proportionnalité portent un nom particulier, parce qu''on les rencontre partout.

**La vitesse moyenne** est le quotient de la distance par la durée :

$$v = \frac{d}{t}$$

Elle s''exprime en km/h ou en m/s. Un car qui fait 240 km en 3 h roule à $240 \div 3 = 80$ km/h.

**La masse volumique** est le quotient de la masse par le volume :

$$\rho = \frac{m}{V}$$

Elle s''exprime en g/cm³ ou en kg/m³. L''eau a une masse volumique de 1 g/cm³.

**Le débit** est le quotient du volume écoulé par la durée :

$$D = \frac{V}{t}$$

Il s''exprime en L/min ou en m³/h. Un robinet qui remplit un seau de 20 L en 4 min a un débit de 5 L/min.

Dans les trois cas, c''est la même idée : une grandeur rapportée à une autre. Et dans les trois cas, tu retrouves les deux autres formules en isolant : $d = v \times t$, $m = \rho \times V$, $V = D \times t$.

**Exercice corrigé**

Un taxi part de Douala à 7 h et arrive à Édéa, à 60 km, à 7 h 50. Quelle est sa vitesse moyenne en km/h ?

*Correction.* La durée est de 50 minutes, soit $\dfrac{50}{60} = \dfrac{5}{6}$ d''heure.

$$v = \frac{d}{t} = \frac{60}{\frac{5}{6}} = 60 \times \frac{6}{5} = 72$$

**La vitesse moyenne est de 72 km/h.**

Le piège est d''écrire $60 \div 50 = 1{,}2$ : on aurait mélangé des kilomètres et des minutes. Convertis toujours avant de diviser.', NULL, 12),
    (v_chapitre_id, 'Simulation : vitesse, débit, masse volumique', 4, 'interactif', '{
  "widget": "coefficients-nommes",
  "consigne": "Choisis la grandeur à calculer et règle les deux autres. La simulation refuse les unités incompatibles et te dit laquelle convertir."
}', NULL, 10),
    (v_chapitre_id, 'Pourcentages et échelles', 5, 'texte', 'Un pourcentage est une fraction de dénominateur 100. Appliquer $t\%$ à une quantité, c''est la multiplier par $\dfrac{t}{100}$.

$$t\% \text{ de } N = \frac{N \times t}{100}$$

Pour une remise, on soustrait ; pour une hausse, on ajoute. Une remise de 15 % sur 4 000 F : la remise vaut $\dfrac{4000 \times 15}{100} = 600$ F, et on paie $4000 - 600 = 3400$ F.

Une **échelle** est elle aussi un coefficient de proportionnalité. À l''échelle $\dfrac{1}{n}$, 1 cm sur le plan représente $n$ cm en vrai.

Donc : mesure réelle $=$ mesure sur le plan $\times\, n$, et mesure sur le plan $=$ mesure réelle $\div\, n$.

Plus $n$ est grand, plus le dessin est petit : une carte au $\dfrac{1}{1000}$ est bien plus réduite qu''un plan au $\dfrac{1}{50}$.

**Exercice corrigé**

Sur un plan à l''échelle $\dfrac{1}{200}$, une salle de classe mesure 4,5 cm de long. Quelle est sa longueur réelle, en mètres ?

*Correction.* Chaque centimètre du plan vaut 200 cm en vrai.

$$4{,}5 \times 200 = 900 \text{ cm}$$

Et $900 \text{ cm} = 9 \text{ m}$.

**La salle mesure 9 mètres de long.** Le résultat est crédible pour une salle de classe, ce qui est un bon signe.', NULL, 12),
    (v_chapitre_id, 'Simulation : pourcentages et échelles', 6, 'interactif', '{
  "widget": "pourcentage-echelle-5",
  "consigne": "Passe du plan au terrain et retour, et applique une remise ou une hausse. Les deux situations cachent le même coefficient."
}', NULL, 10),
    (v_chapitre_id, 'Représenter graphiquement une proportionnalité', 7, 'texte', 'Si tu portes une situation de proportionnalité sur un quadrillage, les points obtenus ont deux propriétés remarquables.

Ils sont **alignés**, et la droite qui les porte **passe par l''origine** du repère.

C''est logique : à zéro kilo d''arachides correspond zéro franc dépensé. Le point $(0 ; 0)$ fait toujours partie du nuage.

Et cela te donne un test graphique très rapide. Si les points ne sont pas alignés, ou si la droite ne vise pas l''origine, il n''y a pas proportionnalité.

C''est exactement ce qui distingue le prix avec frais de transport : les points sont bien alignés, mais la droite coupe l''axe vertical à 200 F, pas à zéro.

**Exercice corrigé**

On relève le prix payé selon le nombre de litres de pétrole acheté : 2 L pour 1 400 F, 5 L pour 3 500 F, 8 L pour 5 600 F. Les points sont-ils alignés avec l''origine ?

*Correction.* Calculons les quotients : $1400 \div 2 = 700$, $3500 \div 5 = 700$, $5600 \div 8 = 700$.

Le coefficient est constant et vaut 700 F par litre, donc la situation est proportionnelle. Les trois points sont donc **alignés avec l''origine**, sur la droite d''équation « prix $= 700 \times$ litres ».

On peut même lire un quatrième point sans calcul : pour 10 L, la droite donne 7 000 F.', NULL, 12),
    (v_chapitre_id, 'Simulation : la droite qui passe par l''origine', 8, 'interactif', '{
  "widget": "graphique-proportionnalite",
  "consigne": "Place les points d''un tableau sur le quadrillage. Ajoute des frais fixes et regarde la droite décoller de l''origine."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 9, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Comment reconnaît-on un tableau de proportionnalité ?",
      "choix": [
        "Les nombres augmentent",
        "Les quotients d''une ligne par l''autre sont tous égaux",
        "La première colonne vaut 1",
        "Les nombres sont entiers"
      ],
      "bonne": 1,
      "explication": "C''est le seul test fiable : un coefficient unique entre les deux lignes. Des nombres qui augmentent ne suffisent pas."
    },
    {
      "question": "Un car parcourt 240 km en 3 h. Sa vitesse moyenne est :",
      "choix": [
        "80 km/h",
        "720 km/h",
        "243 km/h",
        "0,0125 km/h"
      ],
      "bonne": 0,
      "explication": "v = d ÷ t = 240 ÷ 3 = 80 km/h. 720 viendrait d''une multiplication au lieu d''une division."
    },
    {
      "question": "Une remise de 15 % sur 4 000 F fait payer :",
      "choix": [
        "600 F",
        "3 400 F",
        "4 600 F",
        "3 985 F"
      ],
      "bonne": 1,
      "explication": "La remise vaut 600 F, donc on paie 4 000 − 600 = 3 400 F. La réponse 600 F est la remise elle-même, pas le prix payé."
    },
    {
      "question": "Sur un plan au 1/200, 4,5 cm représentent en réalité :",
      "choix": [
        "90 cm",
        "9 m",
        "900 m",
        "2,25 cm"
      ],
      "bonne": 1,
      "explication": "4,5 × 200 = 900 cm, soit 9 m. La conversion finale en mètres est ce qui est attendu."
    },
    {
      "question": "Sur un graphique, une situation de proportionnalité donne :",
      "choix": [
        "des points alignés passant par l''origine",
        "une courbe",
        "des points alignés quelconques",
        "des points dispersés"
      ],
      "bonne": 0,
      "explication": "Les deux conditions comptent. Des points alignés qui ne passent pas par l''origine signalent des frais fixes."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 5, La proportionnalité.';
END $m5$;
