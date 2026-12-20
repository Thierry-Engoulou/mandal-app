-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 1 : L'arithmétique : division euclidienne, puissances et nombres premiers
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 13 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'L''arithmétique : division euclidienne, puissances et nombres premiers', 1, 'Module 5 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 1 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 1 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La division euclidienne', 1, 'texte', 'Quand tu partages 47 mangues entre 6 vendeuses du marché de Mokolo, chacune en reçoit 7 et il en reste 5. Tu viens de faire une division euclidienne.

Pour deux entiers naturels $a$ et $b$ avec $b \neq 0$, il existe un seul couple d''entiers $(q ; r)$ tel que :

$$a = b \times q + r \quad \text{avec} \quad 0 \leqslant r < b$$

On appelle $a$ le dividende, $b$ le diviseur, $q$ le quotient et $r$ le reste.

Retiens bien la condition $r < b$ : c''est elle qui rend le couple unique. Si tu trouves un reste plus grand que le diviseur, c''est que tu n''as pas poussé le partage assez loin.

Quand le reste vaut 0, on dit que $a$ est divisible par $b$, ou que $b$ est un diviseur de $a$, ou encore que $a$ est un multiple de $b$. Ces trois phrases disent la même chose.

**Exercice corrigé**

Pose la division euclidienne de 253 par 7, puis écris l''égalité qui la résume.

*Correction.* On cherche combien de fois 7 tient dans 253. $7 \times 30 = 210$, $7 \times 36 = 252$. On ne peut pas aller jusqu''à 37, car $7 \times 37 = 259 > 253$. Donc $q = 36$ et $r = 253 - 252 = 1$.

$$253 = 7 \times 36 + 1 \quad \text{avec} \quad 0 \leqslant 1 < 7$$

Vérifie toujours deux choses : l''égalité est juste, et le reste est bien plus petit que le diviseur. Ici $1 < 7$, c''est bon.', NULL, 12),
    (v_chapitre_id, 'Simulation : poser la division', 2, 'interactif', '{
  "widget": "division-euclidienne-pas-a-pas",
  "consigne": "Choisis un dividende et un diviseur, puis descends les chiffres un à un. Surveille le reste : il doit toujours rester plus petit que le diviseur."
}', NULL, 10),
    (v_chapitre_id, 'Les puissances d''un nombre', 3, 'texte', 'Écrire $2 \times 2 \times 2 \times 2 \times 2$ est long. On écrit $2^5$, et on lit « deux puissance cinq ».

Pour un entier $n$ non nul :

$$a^n = \underbrace{a \times a \times \dots \times a}_{n \text{ facteurs}}$$

Le nombre $a$ s''appelle la base, et $n$ l''exposant. Par convention, $a^1 = a$, et $a^0 = 1$ pour tout $a \neq 0$.

Deux règles te serviront tout le temps :

$$a^n \times a^m = a^{n+m} \qquad \text{et} \qquad (a \times b)^n = a^n \times b^n$$

La première se comprend en comptant les facteurs : $2^3 \times 2^4$, c''est trois 2 suivis de quatre 2, donc sept 2 en tout.

Attention à ne pas confondre $a^n$ et $a \times n$. $3^4 = 81$, alors que $3 \times 4 = 12$. L''erreur est fréquente et coûte cher.

**Exercice corrigé**

Calcule $5^3$, puis écris $5^2 \times 5^4$ sous la forme d''une seule puissance.

*Correction.* $5^3 = 5 \times 5 \times 5 = 125$.

Pour le produit, on additionne les exposants : $5^2 \times 5^4 = 5^{2+4} = 5^6$. Et si tu veux vérifier, $5^6 = 15\,625$, qui est bien $25 \times 625$.', NULL, 12),
    (v_chapitre_id, 'Simulation : la machine à puissances', 4, 'interactif', '{
  "widget": "puissances-machine",
  "consigne": "Règle la base et l''exposant, puis vérifie la règle des produits. Essaie aussi de comparer $a^n$ et $a \\times n$ : l''écart grandit vite."
}', NULL, 10),
    (v_chapitre_id, 'Les nombres premiers', 5, 'texte', 'Un nombre premier est un entier naturel qui a exactement deux diviseurs distincts : 1 et lui-même.

Les premiers de la liste sont 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37...

Deux remarques que les examinateurs adorent :

Le nombre 1 n''est **pas** premier. Il n''a qu''un seul diviseur, lui-même, et la définition en demande deux.

Le nombre 2 est premier, et c''est le seul nombre premier pair. Tous les autres nombres pairs se divisent par 2, ce qui leur donne un troisième diviseur.

Pour savoir si un nombre est premier, tu l''essaies avec les diviseurs premiers successifs — 2, 3, 5, 7, 11... — et tu peux t''arrêter dès que le carré du diviseur dépasse le nombre.

**Exercice corrigé**

Le nombre 91 est-il premier ?

*Correction.* Il n''est pas pair, donc 2 ne convient pas. La somme de ses chiffres est $9 + 1 = 10$, qui n''est pas multiple de 3. Il ne finit ni par 0 ni par 5, donc 5 ne convient pas. On essaie 7 : $91 = 7 \times 13$.

Donc 91 **n''est pas premier** : il a quatre diviseurs, 1, 7, 13 et 91. C''est un piège classique, parce que 91 ressemble à un nombre premier.', NULL, 12),
    (v_chapitre_id, 'Simulation : le crible des nombres premiers', 6, 'interactif', '{
  "widget": "crible-eratosthene",
  "consigne": "Barre les multiples de 2, puis de 3, puis de 5, puis de 7. Ce qui reste debout dans la grille, ce sont les nombres premiers."
}', NULL, 10),
    (v_chapitre_id, 'Décomposer en produit de facteurs premiers', 7, 'texte', 'Tout entier naturel plus grand que 1 s''écrit d''une seule façon comme un produit de nombres premiers. C''est sa carte d''identité.

La méthode est mécanique : tu divises par le plus petit nombre premier possible, puis tu recommences avec le quotient, jusqu''à tomber sur 1.

Prenons 180. On divise par 2, puis encore par 2, puis par 3, puis par 3, puis par 5 :

$$180 = 2 \times 2 \times 3 \times 3 \times 5 = 2^2 \times 3^2 \times 5$$

Dispose tes calculs en deux colonnes : le nombre à gauche, le diviseur premier à droite. Tu ne te perdras pas.

**Exercice corrigé**

Décompose 504 en produit de facteurs premiers.

*Correction.* $504 \div 2 = 252$, $252 \div 2 = 126$, $126 \div 2 = 63$. On ne peut plus diviser par 2, car 63 est impair. $63 \div 3 = 21$, $21 \div 3 = 7$, et 7 est premier.

$$504 = 2^3 \times 3^2 \times 7$$

Vérification : $8 \times 9 = 72$, et $72 \times 7 = 504$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''arbre des facteurs', 8, 'interactif', '{
  "widget": "decomposition-facteurs-premiers",
  "consigne": "Divise par le plus petit facteur premier à chaque étape, et regarde l''arbre se construire jusqu''à ce qu''il ne reste que des nombres premiers."
}', NULL, 10),
    (v_chapitre_id, 'Le PGDC et le PPMC', 9, 'texte', 'Le **PGDC** de deux entiers est le Plus Grand Diviseur Commun : le plus grand nombre qui divise les deux à la fois.

Le **PPMC** est le Plus Petit Multiple Commun non nul : le plus petit nombre qui est multiple des deux à la fois.

Pour les trouver, tu peux lister. Prenons 18 et 24.

Diviseurs de 18 : 1, 2, 3, 6, 9, 18. Diviseurs de 24 : 1, 2, 3, 4, 6, 8, 12, 24. Les communs sont 1, 2, 3 et 6. Donc $\text{PGDC}(18 ; 24) = 6$.

Multiples de 18 : 18, 36, 54, 72... Multiples de 24 : 24, 48, 72... Le premier commun est 72. Donc $\text{PPMC}(18 ; 24) = 72$.

Ces deux nombres servent tout le temps : le PGDC pour simplifier une fraction d''un seul coup, le PPMC pour réduire deux fractions au même dénominateur sans gonfler les nombres.

**Exercice corrigé**

Un commerçant de Douala veut ranger 48 savons et 36 boîtes d''allumettes dans des cartons identiques, sans mélanger et sans qu''il reste rien. Quel est le plus grand nombre de cartons possible, et que contient chaque carton ?

*Correction.* Le nombre de cartons doit diviser 48 et diviser 36 : c''est un diviseur commun. On en veut le plus grand, donc le PGDC.

Diviseurs communs de 48 et 36 : 1, 2, 3, 4, 6, 12. Donc $\text{PGDC}(48 ; 36) = 12$.

Il peut faire **12 cartons**, contenant chacun $48 \div 12 = 4$ savons et $36 \div 12 = 3$ boîtes d''allumettes.', NULL, 12),
    (v_chapitre_id, 'Simulation : diviseurs et multiples communs', 10, 'interactif', '{
  "widget": "pgdc-ppmc",
  "consigne": "Choisis deux nombres et regarde leurs listes de diviseurs et de multiples se colorer. Le PGDC et le PPMC apparaissent là où les deux listes se rencontrent."
}', NULL, 10),
    (v_chapitre_id, 'Les critères de divisibilité par 4 et par 25', 11, 'texte', 'En 6ème tu as appris les critères par 2, 3, 5, 9 et 10. En 5ème, deux s''ajoutent.

**Par 4** : un nombre est divisible par 4 lorsque le nombre formé par ses **deux derniers chiffres** l''est.

Par exemple 316 : les deux derniers chiffres forment 16, et $16 = 4 \times 4$. Donc 316 est divisible par 4. En effet $316 = 4 \times 79$.

**Par 25** : un nombre est divisible par 25 lorsqu''il se termine par 00, 25, 50 ou 75.

Par exemple 1 375 se termine par 75, donc il est divisible par 25. En effet $1375 = 25 \times 55$.

Pourquoi deux chiffres suffisent-ils ? Parce que 100 est divisible par 4 et par 25. Tout ce qui est devant les deux derniers chiffres est un paquet de centaines, donc déjà divisible par 4 et par 25. Seul le reste compte.

**Exercice corrigé**

Parmi 2 348, 5 150 et 9 018, lesquels sont divisibles par 4 ? par 25 ?

*Correction.* Pour 2 348 : les deux derniers chiffres forment 48, et $48 = 4 \times 12$, donc **divisible par 4**. Il ne finit pas par 00, 25, 50 ou 75, donc pas par 25.

Pour 5 150 : 50 n''est pas divisible par 4, donc non. Mais il se termine par 50, donc **divisible par 25**.

Pour 9 018 : 18 n''est pas divisible par 4, et la fin n''est pas dans la liste du 25. Il n''est divisible ni par l''un ni par l''autre. Il est seulement pair.', NULL, 12),
    (v_chapitre_id, 'Simulation : les critères du 4 et du 25', 12, 'interactif', '{
  "widget": "criteres-4-et-25",
  "consigne": "Fais défiler les chiffres du nombre et regarde les deux derniers s''éclairer. Devine avant d''afficher la réponse."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 13, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "Dans la division euclidienne de 253 par 7, quel est le reste ?",
      "choix": [
        "1",
        "3",
        "6",
        "0"
      ],
      "bonne": 0,
      "explication": "253 = 7 × 36 + 1. Le reste vaut 1, et il est bien plus petit que 7."
    },
    {
      "question": "Que vaut $3^4$ ?",
      "choix": [
        "12",
        "64",
        "81",
        "27"
      ],
      "bonne": 2,
      "explication": "3 × 3 × 3 × 3 = 81. Le piège est de calculer 3 × 4 = 12."
    },
    {
      "question": "Lequel de ces nombres est premier ?",
      "choix": [
        "1",
        "91",
        "51",
        "29"
      ],
      "bonne": 3,
      "explication": "29 n''a que 1 et 29 comme diviseurs. 1 n''est pas premier, 91 = 7 × 13, et 51 = 3 × 17."
    },
    {
      "question": "Quelle est la décomposition de 180 en facteurs premiers ?",
      "choix": [
        "$2^2 \\times 3^2 \\times 5$",
        "$2 \\times 90$",
        "$3 \\times 60$",
        "$2^3 \\times 3 \\times 5$"
      ],
      "bonne": 0,
      "explication": "180 = 4 × 9 × 5 = 2² × 3² × 5. Les autres propositions contiennent des nombres qui ne sont pas premiers, ou ne redonnent pas 180."
    },
    {
      "question": "Quel est le PGDC de 48 et 36 ?",
      "choix": [
        "6",
        "12",
        "144",
        "4"
      ],
      "bonne": 1,
      "explication": "Les diviseurs communs sont 1, 2, 3, 4, 6 et 12. Le plus grand est 12. 144 serait le PPMC."
    },
    {
      "question": "Le nombre 1 375 est-il divisible par 25 ?",
      "choix": [
        "Oui, il se termine par 75",
        "Non, il est impair",
        "Oui, car 1 + 3 + 7 + 5 = 16",
        "Non, il ne se termine pas par 00"
      ],
      "bonne": 0,
      "explication": "Un nombre est divisible par 25 s''il se termine par 00, 25, 50 ou 75. Ici 75 convient : 1 375 = 25 × 55. Être impair n''empêche rien, et la somme des chiffres ne sert pas pour 25."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '13 leçons ajoutées au chapitre 1, L''arithmétique : division euclidienne, puissances et nombres premiers.';
END $m5$;
