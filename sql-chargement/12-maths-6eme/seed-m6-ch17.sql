-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 17 : La proportionnalité
-- Module 2 : Organisation et gestion des données — 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 17;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité', 17, 'Module 2 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 17 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 17 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître et compléter un tableau de proportionnalité', 1, 'texte', 'Dernier chapitre de l''année, et sans doute le plus utile dans la vie courante :
la **proportionnalité**.

### L''idée

Deux grandeurs sont proportionnelles quand, en multipliant l''une par un nombre,
l''autre est multipliée par le même nombre.

> Si 1 kg de riz coûte 650 F, alors 3 kg coûtent 3 × 650 = 1 950 F.

Le prix est proportionnel à la masse. En revanche, l''âge d''une personne n''est
pas proportionnel à sa taille : un enfant de 10 ans ne mesure pas le double
d''un enfant de 5 ans.

### Le tableau

> Un **tableau de proportionnalité** est un tableau où l''on passe de la
> première ligne à la seconde en multipliant **toujours par le même nombre non
> nul**, appelé **coefficient de proportionnalité**.

| kg de riz | 1 | 3 | 5 |
|---|---|---|---|
| prix (F) | 650 | 1 950 | 3 250 |

Le coefficient est **650** : on multiplie la masse par 650 pour obtenir le
prix. Dans l''autre sens, on divise par 650.

### Comment vérifier qu''un tableau est proportionnel

> On calcule les **quotients** d''une ligne par l''autre, colonne par colonne.
> S''ils sont tous égaux, le tableau est proportionnel.

> 650 ÷ 1 = 650 ; 1 950 ÷ 3 = 650 ; 3 250 ÷ 5 = 650. Égaux : c''est
> proportionnel.

Un seul quotient différent suffit à dire que non. C''est un test rapide et sûr.

### La quatrième proportionnelle

C''est le nom savant de « trouver le nombre manquant ».

> Dans le tableau [[a, c], [b, x]], on a **x = (b × c) / a**.

En pratique : **on multiplie les deux nombres qui se font face en diagonale, et
on divise par le troisième**. C''est ce qu''on appelle aussi la **règle de
trois**.

> 4 cahiers coûtent 1 200 F. Combien coûtent 7 cahiers ?
> x = (7 × 1 200) / 4 = 8 400 / 4 = **2 100 F**.

### Vérifier son résultat

Toujours se demander si l''ordre de grandeur est plausible. 7 cahiers coûtent
forcément **plus** que 4 cahiers. Si tu trouves moins, tu as inversé la
division.

---

### Exercice corrigé

*1. Ce tableau est-il proportionnel ? [3 ; 5 ; 8] et [12 ; 20 ; 30].*
*2. 5 mètres de tissu coûtent 7 500 F. Combien coûtent 8 mètres ?*
*3. Un maçon pose 36 parpaings en 3 heures. Combien en pose-t-il en 5 heures,
au même rythme ?*

**Corrigé.**

**1.** On calcule les quotients : 12 ÷ 3 = 4 ; 20 ÷ 5 = 4 ; 30 ÷ 8 = 3,75.
Le troisième diffère : le tableau **n''est pas proportionnel**.
Pour qu''il le soit, la dernière case devrait contenir 8 × 4 = 32.

**2.** x = (8 × 7 500) / 5 = 60 000 / 5 = **12 000 F**.
Vérifie : 8 mètres coûtent plus que 5 mètres. C''est cohérent.
On pouvait aussi passer par le prix d''un mètre : 7 500 ÷ 5 = 1 500 F le mètre,
puis 8 × 1 500 = 12 000 F. Même résultat, et parfois plus simple.

**3.** x = (5 × 36) / 3 = 180 / 3 = **60 parpaings**.
Ici le passage par l''unité est immédiat : 36 ÷ 3 = 12 parpaings par heure, donc
5 × 12 = 60.', NULL, 12),
    (v_chapitre_id, 'Le tableau de proportionnalité, la règle de trois, le pourcentage et l''échelle', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 270" width="580" height="270">
<rect width="580" height="270" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le tableau de proportionnalité, et ce qu&apos;on en tire</text>

<g stroke="#334155" stroke-width="1.2" fill="none">
<rect x="60" y="42" width="90" height="28"/><rect x="150" y="42" width="90" height="28"/>
<rect x="240" y="42" width="90" height="28"/><rect x="330" y="42" width="90" height="28"/>
<rect x="60" y="70" width="90" height="28"/><rect x="150" y="70" width="90" height="28"/>
<rect x="240" y="70" width="90" height="28"/><rect x="330" y="70" width="90" height="28"/>
</g>
<rect x="60" y="42" width="90" height="28" fill="#f1f5f9"/>
<rect x="60" y="70" width="90" height="28" fill="#f1f5f9"/>
<g font-size="10" text-anchor="middle" fill="#0f172a">
<text x="105" y="61">kg de riz</text><text x="195" y="61">1</text><text x="285" y="61">3</text><text x="375" y="61">5</text>
<text x="105" y="89">prix (F)</text><text x="195" y="89">650</text><text x="285" y="89">1 950</text><text x="375" y="89">3 250</text>
</g>
<path d="M 195 36 Q 240 14 285 36" fill="none" stroke="#15803d" stroke-width="1.2"/>
<text x="240" y="12" text-anchor="middle" font-size="9" fill="#14532d">× 3</text>
<path d="M 195 104 Q 240 126 285 104" fill="none" stroke="#15803d" stroke-width="1.2"/>
<text x="240" y="138" text-anchor="middle" font-size="9" fill="#14532d">× 3</text>
<text x="450" y="61" font-size="9.5" fill="#1e3a8a">coefficient : × 650</text>
<text x="450" y="89" font-size="9.5" fill="#1e3a8a">dans l&apos;autre sens : ÷ 650</text>

<rect x="30" y="152" width="250" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="170" font-size="10" font-weight="700" fill="#14532d">LA QUATRIÈME PROPORTIONNELLE</text>
<text x="44" y="188" font-size="9.5" fill="#166534">tableau [[a, c], [b, x]] → x = (b × c) / a</text>
<text x="44" y="200" font-size="8.5" font-style="italic" fill="#475569">On multiplie les deux qui se font face, on divise par le troisième.</text>

<rect x="296" y="152" width="254" height="52" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="310" y="170" font-size="10" font-weight="700" fill="#1e3a8a">POURCENTAGE ET ÉCHELLE</text>
<text x="310" y="188" font-size="9.5" fill="#1e40af">t % de Q = (t / 100) × Q</text>
<text x="310" y="200" font-size="9.5" fill="#1e40af">Échelle = distance sur le plan / distance réelle</text>

<rect x="30" y="216" width="520" height="46" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="44" y="234" font-size="10" font-weight="700" fill="#7f1d1d">POUR UNE ÉCHELLE, LES DEUX DISTANCES DOIVENT ÊTRE DANS LA MÊME UNITÉ</text>
<text x="44" y="252" font-size="9" fill="#991b1b">3 cm sur un plan pour 150 m en vrai → 3 cm pour 15 000 cm → échelle 1 / 5 000.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : est-ce proportionnel ?', 3, 'interactif', '{
  "widget": "tableau-proportionnalite",
  "consigne": "Un tableau à deux lignes dont tu modifies les cases. La simulation calcule les quotients colonne par colonne et les affiche : tant qu''ils sont tous égaux, un voyant reste vert ; dès qu''une case rompt la régularité, il passe au rouge et la colonne fautive s''allume. Un second atelier te fait compléter des quatrièmes proportionnelles par deux chemins au choix — la règle de trois ou le passage par l''unité — et compare les deux pour que tu voies qu''ils donnent le même résultat. Les situations sont camerounaises : riz, tissu, transport, carburant."
}', NULL, 10),
    (v_chapitre_id, 'Les pourcentages', 4, 'texte', 'Un pourcentage est une fraction de dénominateur 100. Rien de plus.

### La définition

> **t %** se lit « t pour cent » et vaut **t / 100**.

> 15 % = 15/100 = 0,15
> 50 % = 50/100 = 1/2
> 100 % = le tout

### Appliquer un pourcentage

> Prendre **t %** d''une quantité Q, c''est calculer **(t / 100) × Q**.

> 15 % de 200 = (15 / 100) × 200 = 0,15 × 200 = **30**.

Un moyen plus rapide quand les nombres s''y prêtent : 10 % de 200 font 20, donc
5 % en font 10, donc 15 % en font 30. Le calcul mental par tranches de 10 % est
très efficace.

### Calculer un pourcentage

C''est la question inverse : quelle **part** représente une quantité dans un
total ?

> **Pourcentage = (partie / total) × 100**

> Sur 40 élèves, 14 sont des filles. Quel pourcentage ?
> (14 / 40) × 100 = 0,35 × 100 = **35 %**.

### Augmenter et diminuer

> **Remise de t %** sur un prix P : nouveau prix = **P − (t/100) × P**
> **Augmentation de t %** : nouveau prix = **P + (t/100) × P**

> Un article à 8 000 F avec 25 % de remise :
> remise = (25/100) × 8 000 = 2 000 F
> nouveau prix = 8 000 − 2 000 = **6 000 F**.

Un raccourci utile : une remise de 25 % laisse 75 % du prix. On peut donc faire
directement 0,75 × 8 000 = 6 000 F.

### Un pourcentage de quoi ?

C''est la question à se poser toujours. Une remise de 20 % puis une autre de
20 % **ne font pas 40 %** : la seconde s''applique sur un prix déjà réduit.

> 10 000 F, −20 % → 8 000 F. Puis −20 % de 8 000 → 6 400 F.
> Soit une remise totale de 36 %, et non de 40 %.

Tu reverras cela en 4ème. Pour l''instant, retiens seulement que les
pourcentages ne s''additionnent pas n''importe comment.

---

### Exercice corrigé

*1. Calcule 30 % de 1 500 F.*
*2. Sur 25 élèves, 15 ont la moyenne. Quel pourcentage ?*
*3. Un vélo coûte 45 000 F. Le marchand accorde 10 % de remise. Quel est le
prix payé ?*

**Corrigé.**

**1.** (30 / 100) × 1 500 = 0,3 × 1 500 = **450 F**.
Par tranches : 10 % de 1 500 font 150, donc 30 % en font 3 × 150 = 450.

**2.** (15 / 25) × 100 = 0,6 × 100 = **60 %**.

**3.** Remise = (10 / 100) × 45 000 = **4 500 F**.
Prix payé = 45 000 − 4 500 = **40 500 F**.
Par le raccourci : une remise de 10 % laisse 90 % du prix, soit
0,9 × 45 000 = 40 500 F.', NULL, 12),
    (v_chapitre_id, 'Simulation : pourcentages au marché', 5, 'interactif', '{
  "widget": "pourcentages-concrets",
  "consigne": "Un étal avec des articles et leurs prix, et des étiquettes de remise que tu appliques. La simulation calcule de deux façons en parallèle — la remise puis la soustraction, et le raccourci par le pourcentage restant — pour que tu voies qu''elles donnent le même prix. Un volet montre ce qui surprend tout le monde : deux remises successives de 20 % ne font pas 40 %, et la simulation déroule les deux calculs l''un après l''autre. Un dernier atelier fait le chemin inverse : on te donne un prix avant et après, tu retrouves le pourcentage."
}', NULL, 10),
    (v_chapitre_id, 'Les échelles', 6, 'texte', 'Une carte, un plan, une maquette : à chaque fois, on représente quelque chose
de grand en petit — ou l''inverse.

### La définition

> L''**échelle** est le quotient de la **distance sur le plan** par la
> **distance réelle**, les deux étant exprimées **dans la même unité**.
>
> **Échelle = distance sur le plan / distance réelle**

C''est un coefficient de proportionnalité, exactement comme le prix au kilo.

### La règle d''or

> **Les deux distances doivent être dans la même unité avant de faire le
> quotient.**

C''est là que tout se joue, et c''est là qu''on se trompe.

> 3 cm sur un plan représentent 150 m en vrai.
> On convertit : 150 m = 15 000 cm.
> Échelle = 3 / 15 000 = **1 / 5 000**.

On lit : « un cinq-millième », ce qui veut dire que 1 cm sur le plan vaut
5 000 cm en vrai.

### Lire une échelle

> **Échelle 1 / 5 000** : la réalité est 5 000 fois plus grande que le dessin.
> **Échelle 20 / 1** ou simplement 20 : le dessin est 20 fois plus grand que la
> réalité — c''est le cas d''un schéma de fourmi ou de rouage de montre.

### Les deux calculs

> **Distance réelle = distance sur le plan × D** (pour une échelle 1/D)
> **Distance sur le plan = distance réelle ÷ D**

> Sur une carte au 1 / 25 000, deux villages sont distants de 8 cm.
> Distance réelle = 8 × 25 000 = 200 000 cm = **2 km**.

Et vérifie toujours le bon sens : la distance réelle doit être **plus grande**
que celle du plan, pour une réduction.

---

### Exercice corrigé

*1. Une maison de 12 m de long est dessinée sur 6 cm. Quelle est l''échelle ?*
*2. Sur une carte au 1 / 50 000, deux villes sont séparées de 7 cm. Quelle est
la distance réelle en kilomètres ?*
*3. On veut dessiner un terrain de 80 m au 1 / 2 000. Quelle longueur sur le
plan ?*

**Corrigé.**

**1.** On convertit d''abord : 12 m = 1 200 cm.
Échelle = 6 / 1 200 = **1 / 200**.
On lit : 1 cm sur le dessin vaut 200 cm, c''est-à-dire 2 m, en vrai.

**2.** Distance réelle = 7 × 50 000 = 350 000 cm.
On convertit : 350 000 cm = 3 500 m = **3,5 km**.
Vérification de bon sens : deux villes à 3,5 km l''une de l''autre, c''est
plausible.

**3.** Distance sur le plan = distance réelle ÷ 2 000.
80 m = 8 000 cm, donc 8 000 ÷ 2 000 = **4 cm**.
Vérification : 4 cm sur le papier pour 80 m en vrai, c''est bien une réduction.', NULL, 12),
    (v_chapitre_id, 'Simulation : du plan au terrain', 7, 'interactif', '{
  "widget": "echelles",
  "consigne": "Un plan de maison et un curseur d''échelle. Quand tu changes l''échelle, le dessin grandit ou rétrécit et les cotes réelles se recalculent — on voit d''un coup ce que veut dire « un cinq-millième ». La simulation impose la conversion dans la même unité avant tout quotient : si tu divises des centimètres par des mètres, elle arrête le calcul et te montre pourquoi le résultat serait absurde. Un atelier de cartes du Cameroun te fait mesurer des distances entre villes et les convertir en kilomètres."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 17', 8, 'quiz', '{
  "titre": "Quiz du chapitre 17",
  "questions": [
    {
      "question": "Comment vérifie-t-on qu''un tableau est proportionnel ?",
      "choix": [
        "En regardant s''il est bien aligné",
        "En calculant les quotients colonne par colonne : ils doivent tous être égaux",
        "En additionnant les lignes",
        "En comparant les premiers nombres"
      ],
      "bonne": 1,
      "explication": "Un seul quotient différent suffit à dire que non. C''est un test rapide et sûr."
    },
    {
      "question": "4 cahiers coûtent 1 200 F. Combien coûtent 7 cahiers ?",
      "choix": [
        "1 500 F",
        "2 100 F",
        "8 400 F",
        "685 F"
      ],
      "bonne": 1,
      "explication": "x = (7 × 1 200) / 4 = 2 100 F. On pouvait aussi passer par l''unité : 300 F le cahier, puis 7 × 300."
    },
    {
      "question": "Que vaut 15 % de 200 ?",
      "choix": [
        "15",
        "30",
        "3",
        "1 500"
      ],
      "bonne": 1,
      "explication": "(15/100) × 200 = 30. Par tranches : 10 % font 20, donc 5 % font 10, donc 15 % font 30."
    },
    {
      "question": "Sur 40 élèves, 14 sont des filles. Quel pourcentage ?",
      "choix": [
        "14 %",
        "35 %",
        "40 %",
        "26 %"
      ],
      "bonne": 1,
      "explication": "(partie / total) × 100 = (14/40) × 100 = 35 %."
    },
    {
      "question": "Une remise de 20 %, puis une autre de 20 %, cela fait :",
      "choix": [
        "40 % de remise",
        "36 % de remise, car la seconde s''applique sur un prix déjà réduit",
        "20 % de remise",
        "Cela dépend du prix"
      ],
      "bonne": 1,
      "explication": "10 000 F devient 8 000 F, puis 6 400 F. Les pourcentages ne s''additionnent pas : il faut toujours se demander « un pourcentage DE QUOI ? »."
    },
    {
      "question": "3 cm sur un plan pour 150 m en vrai. Quelle échelle ?",
      "choix": [
        "1 / 50",
        "1 / 5 000",
        "1 / 150",
        "3 / 150"
      ],
      "bonne": 1,
      "explication": "Il faut d''abord convertir dans la même unité : 150 m = 15 000 cm. Puis 3 / 15 000 = 1 / 5 000."
    },
    {
      "question": "Sur une carte au 1 / 50 000, 7 cm représentent :",
      "choix": [
        "350 m",
        "3,5 km",
        "35 km",
        "7 km"
      ],
      "bonne": 1,
      "explication": "7 × 50 000 = 350 000 cm = 3 500 m = 3,5 km. Vérifie toujours le bon sens : la distance réelle doit être plus grande que celle du plan."
    },
    {
      "question": "L''âge d''une personne et sa taille sont-ils proportionnels ?",
      "choix": [
        "Oui",
        "Non : un enfant de 10 ans ne mesure pas le double d''un enfant de 5 ans",
        "Oui, jusqu''à 18 ans",
        "On ne peut pas le savoir"
      ],
      "bonne": 1,
      "explication": "Toutes les grandeurs qui augmentent ensemble ne sont pas proportionnelles pour autant. Le test des quotients permet de trancher."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 17, La proportionnalité.';
END $m6$;
