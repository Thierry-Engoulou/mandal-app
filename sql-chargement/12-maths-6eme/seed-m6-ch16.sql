-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 16 : Le calcul littéral
-- Module 1 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m6$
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

  -- La classe de 6ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '6ème' OR nom ILIKE '6%me' OR nom = '6e' OR nom ILIKE 'Sixi%me')
  ORDER BY (nom = '6ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '6ème', '6ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 6ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 6ème', 'Mathématiques — 6ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 6ème', 'Programme officiel de mathématiques, classe de 6ème (MINESEC, Cameroun) — 4 modules, 17 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 6ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 16;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le calcul littéral', 16, 'Module 1 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 16 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 16 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les règles de priorité des opérations', 1, 'texte', 'Combien font **2 + 3 × 4** ? Si tu calcules de gauche à droite, tu trouves 20.
C''est faux. La bonne réponse est **14**.

### Pourquoi un ordre

Parce que sans règle, une même expression aurait plusieurs résultats, et les
mathématiques ne pourraient rien dire. On a donc fixé un ordre, le même pour
tout le monde, et toutes les calculatrices du monde le respectent.

### L''ordre, en trois étages

> **1. Les parenthèses**, en commençant par les plus intérieures.
> **2. Les multiplications et les divisions**, de gauche à droite.
> **3. Les additions et les soustractions**, de gauche à droite.

> 2 + 3 × 4 : on fait d''abord 3 × 4 = 12, puis 2 + 12 = **14**.

### « De gauche à droite » compte

Dans un même étage, on avance de gauche à droite. Ce n''est pas un détail.

> 12 ÷ 3 × 2 : on fait 12 ÷ 3 = 4, puis 4 × 2 = **8**.
> Si l''on faisait 3 × 2 d''abord, on trouverait 12 ÷ 6 = 2. C''est faux.

Même chose pour la soustraction :

> 10 − 3 − 2 = 7 − 2 = **5**, et non 10 − 1 = 9.

### Les parenthèses changent tout

> (2 + 3) × 4 = 5 × 4 = **20**
> 2 + 3 × 4 = 2 + 12 = **14**

Les parenthèses servent précisément à forcer un autre ordre. Quand tu rédiges,
mets-en dès qu''il y a un doute : elles ne coûtent rien et évitent les
malentendus.

### Comment présenter un calcul

Écris **une égalité par ligne**, et ne change qu''une chose à chaque ligne.

```
A = 5 + 2 × (8 − 3)
A = 5 + 2 × 5
A = 5 + 10
A = 15
```

C''est ainsi que le correcteur suit ton raisonnement — et que tu retrouves ton
erreur quand il y en a une. Un calcul fait « dans la tête » et dont seul le
résultat apparaît ne vaut presque rien, même s''il est juste.

### La distributivité

> **k × (a + b) = k × a + k × b**

> 7 × 102 = 7 × (100 + 2) = 700 + 14 = **714**

C''est une propriété, et c''est aussi une technique de calcul mental redoutable.
Tu la retrouveras en 5ème sous le nom de **développement**.

---

### Exercice corrigé

*Calcule en détaillant.*
*1. A = 7 + 2 × 5*
*2. B = (7 + 2) × 5*
*3. C = 20 − 4 × 3 + 1*
*4. D = 36 ÷ 6 ÷ 3*
*5. Calcule 8 × 99 par la distributivité.*

**Corrigé.**

**1.** A = 7 + 2 × 5 → la multiplication d''abord.
A = 7 + 10 = **17**.

**2.** B = (7 + 2) × 5 → la parenthèse d''abord.
B = 9 × 5 = **45**.

**3.** C = 20 − 4 × 3 + 1 → la multiplication d''abord, puis de gauche à droite.
C = 20 − 12 + 1 = 8 + 1 = **9**.
L''erreur serait de faire 12 + 1 = 13 puis 20 − 13 = 7 : addition et
soustraction sont au même étage, donc on va de gauche à droite.

**4.** D = 36 ÷ 6 ÷ 3 → même étage, de gauche à droite.
D = 6 ÷ 3 = **2**.
En commençant par 6 ÷ 3 = 2, on aurait trouvé 36 ÷ 2 = 18. Faux.

**5.** 8 × 99 = 8 × (100 − 1) = 800 − 8 = **792**.
Beaucoup plus rapide que de poser la multiplication.', NULL, 12),
    (v_chapitre_id, 'Simulation : dans quel ordre ?', 2, 'interactif', '{
  "widget": "priorites-operations",
  "consigne": "Une expression s''affiche, et tu dois cliquer sur l''opération à effectuer en premier. La simulation l''entoure, la calcule, réécrit l''expression, et recommence — tu construis ainsi la suite d''égalités ligne par ligne, exactement comme on la rédige au devoir. Quand tu te trompes, elle calcule aussi dans TON ordre et affiche les deux résultats côte à côte : voir 20 et 14 pour la même expression vaut toutes les explications. Vingt expressions, dont six avec des parenthèses imbriquées."
}', NULL, 10),
    (v_chapitre_id, 'Les expressions littérales', 3, 'texte', 'Jusqu''ici, tes calculs ne contenaient que des nombres. Il est temps d''y mettre
des **lettres**.

### Ce qu''est une expression littérale

> Une **expression littérale** contient des nombres **et des lettres**, ces
> lettres représentant des nombres.

> 2a + 3 ; 5x − 3a ; a + 4

À quoi cela sert ? À écrire une règle valable pour tous les nombres à la fois.

> « Le périmètre d''un carré est quatre fois son côté » s''écrit **P = 4 × c**.

Une seule ligne remplace une infinité de cas particuliers. C''est tout le
pouvoir de l''algèbre.

### Les conventions d''écriture

Pour alléger, on supprime le signe × dans deux cas :

> **entre un nombre et une lettre** : 4 × c s''écrit **4c** ;
> **entre deux lettres** : a × b s''écrit **ab**.

Mais on ne le supprime **jamais entre deux nombres** : 4 × 5 ne peut pas
s''écrire 45.

Et le nombre se place **devant** la lettre : on écrit 4c, pas c4.

### Calculer la valeur numérique

> **Remplacer chaque lettre par sa valeur, puis calculer** en respectant les
> priorités.

> Si a = 2,5, alors a + 4 = 2,5 + 4 = **6,5**.
> Si x = 3, alors 4x = 4 × 3 = **12**.

Le geste qui évite toutes les erreurs : **rétablis le signe ×** avant de
remplacer.

> 4x avec x = 3 → 4 × 3 = 12.

Sans ce geste, on écrit « 43 » et on perd le point.

### Un cas à surveiller

> Si a = 5, combien vaut 2a ? **10**, et non 25.

C''est l''erreur la plus répandue du chapitre. Le 2 **multiplie** a, il ne se
colle pas devant.

### Calculer plus vite grâce aux propriétés

L''**associativité** et la **commutativité** permettent de regrouper
astucieusement :

> 17 + 36 + 3 = (17 + 3) + 36 = 20 + 36 = **56**
> 25 × 7 × 4 = (25 × 4) × 7 = 100 × 7 = **700**

On cherche les paires qui donnent des nombres ronds. C''est un réflexe de calcul
mental qui fait gagner beaucoup de temps aux devoirs.

---

### Exercice corrigé

*1. Écris sans le signe × : 3 × y ; a × b ; 7 × (m + 2).*
*2. Calcule 5x − 2 pour x = 4, puis pour x = 0,5.*
*3. Calcule astucieusement : 48 + 27 + 52 et 2 × 17 × 5.*
*4. Un élève écrit : « pour a = 3, 2a = 23 ». Corrige.*

**Corrigé.**

**1.** *3 × y = 3y.*
*a × b = ab.*
*7 × (m + 2) = 7(m + 2)* — on garde les parenthèses, elles sont
indispensables.

**2.** *Pour x = 4* : 5x − 2 = 5 × 4 − 2 = 20 − 2 = **18**.
*Pour x = 0,5* : 5 × 0,5 − 2 = 2,5 − 2 = **0,5**.
Remarque qu''on rétablit le signe × à chaque fois avant de remplacer.

**3.** *48 + 27 + 52* : on repère que 48 + 52 = 100.
= (48 + 52) + 27 = 100 + 27 = **127**.
*2 × 17 × 5* : on repère que 2 × 5 = 10.
= (2 × 5) × 17 = 10 × 17 = **170**.

**4.** Son erreur est d''avoir **collé** le 2 devant le 3 au lieu de multiplier.
L''écriture 2a signifie 2 × a. Donc pour a = 3 :
2a = 2 × 3 = **6**.
Le remède est toujours le même : **rétablir le signe ×** avant de remplacer la
lettre.', NULL, 12),
    (v_chapitre_id, 'Simulation : remplacer la lettre', 4, 'interactif', '{
  "widget": "expressions-litterales",
  "consigne": "Une expression littérale et un curseur qui fait varier la valeur de la lettre. Le calcul se refait à chaque cran, et la simulation affiche obligatoirement l''étape intermédiaire où le signe × est rétabli — c''est le geste qui empêche d''écrire 23 pour 2a quand a vaut 3. Un second atelier porte sur le calcul astucieux : on te donne une somme ou un produit de trois nombres, et tu regroupes toi-même ; la simulation chronomètre et compare au calcul posé bêtement."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 16', 5, 'quiz', '{
  "titre": "Quiz du chapitre 16",
  "questions": [
    {
      "question": "Combien font 2 + 3 × 4 ?",
      "choix": [
        "20",
        "14",
        "24",
        "9"
      ],
      "bonne": 1,
      "explication": "La multiplication passe avant l''addition : 3 × 4 = 12, puis 2 + 12 = 14. Toutes les calculatrices du monde appliquent cet ordre."
    },
    {
      "question": "Combien font 12 ÷ 3 × 2 ?",
      "choix": [
        "2",
        "8",
        "72",
        "18"
      ],
      "bonne": 1,
      "explication": "Multiplication et division sont au même étage : on va de gauche à droite. 12 ÷ 3 = 4, puis 4 × 2 = 8."
    },
    {
      "question": "Si a = 3, combien vaut 2a ?",
      "choix": [
        "23",
        "6",
        "5",
        "32"
      ],
      "bonne": 1,
      "explication": "2a signifie 2 × a. Le remède à cette erreur, la plus répandue du chapitre : rétablis le signe × avant de remplacer la lettre."
    },
    {
      "question": "Comment écrit-on 3 × y sans le signe × ?",
      "choix": [
        "y3",
        "3y",
        "3 y",
        "On ne peut pas"
      ],
      "bonne": 1,
      "explication": "Le nombre se place devant la lettre. On supprime le × entre un nombre et une lettre, ou entre deux lettres — mais jamais entre deux nombres."
    },
    {
      "question": "Combien font 10 − 3 − 2 ?",
      "choix": [
        "9",
        "5",
        "11",
        "15"
      ],
      "bonne": 1,
      "explication": "Addition et soustraction sont au même étage : de gauche à droite. 10 − 3 = 7, puis 7 − 2 = 5. Faire 3 − 2 d''abord donnerait 9, et c''est faux."
    },
    {
      "question": "Comment calculer 8 × 99 rapidement ?",
      "choix": [
        "En posant la multiplication",
        "8 × (100 − 1) = 800 − 8 = 792",
        "8 × 100 = 800",
        "C''est impossible de tête"
      ],
      "bonne": 1,
      "explication": "C''est la distributivité, et c''est aussi une technique de calcul mental. Tu la retrouveras en 5ème sous le nom de développement."
    },
    {
      "question": "Pourquoi écrit-on une égalité par ligne dans un calcul ?",
      "choix": [
        "Pour remplir la page",
        "Pour que le correcteur suive le raisonnement et qu''on retrouve son erreur",
        "C''est facultatif",
        "Pour faire plus joli"
      ],
      "bonne": 1,
      "explication": "Un calcul fait dans la tête et dont seul le résultat apparaît ne vaut presque rien, même s''il est juste. On ne change qu''une chose par ligne."
    },
    {
      "question": "Calcule astucieusement 48 + 27 + 52.",
      "choix": [
        "On ne peut pas",
        "(48 + 52) + 27 = 127",
        "48 + (27 + 52) = 127, sans astuce",
        "Il faut poser l''addition"
      ],
      "bonne": 1,
      "explication": "On cherche les paires qui donnent des nombres ronds : 48 + 52 = 100. C''est l''associativité et la commutativité mises au travail."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 16, Le calcul littéral.';
END $m6$;
