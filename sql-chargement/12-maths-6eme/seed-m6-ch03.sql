-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 3 : Les nombres décimaux arithmétiques
-- Module 1 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 3;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les nombres décimaux arithmétiques', 3, 'Module 1 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 3 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 3 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Lire, écrire et comparer les nombres décimaux', 1, 'texte', 'Tous les nombres ne sont pas entiers. Un sac de riz pèse 4,5 kg, une course
dure 12,38 secondes, un terrain mesure 7,25 mètres. Ces nombres-là s''appellent
des **nombres décimaux**.

### Ce qu''est un nombre décimal

Un nombre décimal a une **partie entière** et une **partie décimale**, séparées
par une **virgule**.

> 12,18 = 12 + 0,18

La partie entière est 12, la partie décimale est 0,18. L''ensemble de ces
nombres se note **𝔻**, et il contient tous les entiers naturels : 7 est un
décimal dont la partie décimale est nulle.

### Les rangs après la virgule

Avant la virgule, tu connais : unités, dizaines, centaines. Après la virgule,
cela continue, mais en descendant :

> 1er rang : les **dixièmes**
> 2e rang : les **centièmes**
> 3e rang : les **millièmes**
> 4e rang : les **dix-millièmes**

Dans 12,18 : le chiffre des dixièmes est 1, celui des centièmes est 8.

### Les zéros inutiles

> On ne change pas un nombre décimal en ajoutant ou en supprimant des zéros
> **à gauche de la partie entière** ou **à droite de la partie décimale**.

> 022,40 = 22,4

Mais attention : le zéro de 2,05 n''est pas inutile du tout. Il est **entre**
deux chiffres significatifs, et l''enlever donnerait 2,5, qui est un autre
nombre.

### Comparer : la règle en deux temps

**Temps 1 — on compare les parties entières.**

> 4,37 > 3,36 parce que 4 > 3. Et c''est fini, on ne regarde pas plus loin.

**Temps 2 — si elles sont égales, on compare rang par rang après la virgule.**

> 2,001 et 2,01 : parties entières égales. Dixièmes : 0 et 0, égaux.
> Centièmes : 0 et 1. Donc **2,001 < 2,01**.

Voici le piège, et il attrape presque tout le monde : on croit que 2,001 est
plus grand **parce qu''il a plus de chiffres**. C''est vrai avant la virgule,
c''est faux après. Trois chiffres après la virgule ne font pas un grand nombre.

Une astuce pour s''en sortir : **complète avec des zéros** pour avoir autant de
chiffres des deux côtés.

> 2,001 et 2,010 — maintenant on compare 001 et 010, et c''est limpide.

---

### Exercice corrigé

*1. Dans 305,079 : donne le chiffre des centièmes et celui des dizaines.*
*2. Range dans l''ordre croissant : 5,7 ; 5,07 ; 5,77 ; 5,707 ; 5,1.*
*3. Simplifie l''écriture : 030,500 ; 7,0 ; 0,80.*

**Corrigé.**

**1.** Les centièmes sont au deuxième rang après la virgule : 305,0**7**9 → le
chiffre des centièmes est **7**. Les dizaines sont au deuxième rang avant la
virgule : 3**0**5,079 → le chiffre des dizaines est **0**.

**2.** On complète tout le monde à trois décimales :
5,700 ; 5,070 ; 5,770 ; 5,707 ; 5,100.
Les parties entières sont toutes égales à 5. On compare donc les décimales :
070 < 100 < 700 < 707 < 770.
D''où : **5,07 < 5,1 < 5,7 < 5,707 < 5,77**.

**3.** *030,500 = 30,5* — le zéro de gauche et les deux zéros de droite ne
servent à rien.
*7,0 = 7* — un décimal dont la partie décimale est nulle est un entier.
*0,80 = 0,8* — mais le zéro **avant** la virgule, lui, reste : on écrit 0,8 et
non ,8.', NULL, 12),
    (v_chapitre_id, 'Les rangs décimaux, la comparaison et le décalage de la virgule', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Un nombre décimal : les rangs continuent après la virgule</text>

<rect x="60" y="40" width="200" height="24" rx="3" fill="#dbeafe" stroke="#2563eb" stroke-width="1.2"/>
<rect x="276" y="40" width="200" height="24" rx="3" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.2"/>
<text x="160" y="57" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">PARTIE ENTIÈRE</text>
<text x="376" y="57" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">PARTIE DÉCIMALE</text>

<text x="88" y="82" text-anchor="middle" font-size="8" fill="#64748b">centaines</text>
<text x="156" y="82" text-anchor="middle" font-size="8" fill="#64748b">dizaines</text>
<text x="224" y="82" text-anchor="middle" font-size="8" fill="#64748b">unités</text>
<text x="310" y="82" text-anchor="middle" font-size="8" fill="#64748b">dixièmes</text>
<text x="378" y="82" text-anchor="middle" font-size="8" fill="#64748b">centièmes</text>
<text x="446" y="82" text-anchor="middle" font-size="8" fill="#64748b">millièmes</text>

<text x="88" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#cbd5e1">0</text>
<text x="156" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#1e3a8a">1</text>
<text x="224" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#1e3a8a">2</text>
<text x="252" y="112" text-anchor="middle" font-size="26" font-weight="700" fill="#b91c1c">,</text>
<text x="310" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#78350f">1</text>
<text x="378" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#78350f">8</text>
<text x="446" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#cbd5e1">0</text>

<text x="60" y="140" font-size="11" fill="#0f172a">12,18 = 12 + 0,18</text>
<text x="290" y="140" font-size="10" font-style="italic" fill="#64748b">Les deux zéros gris ne servent à rien : 012,180 = 12,18.</text>

<rect x="30" y="158" width="520" height="70" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="176" font-size="10" font-weight="700" fill="#14532d">COMPARER : D&apos;ABORD LA PARTIE ENTIÈRE, ENSUITE RANG PAR RANG</text>
<text x="44" y="194" font-size="10" fill="#166534">4,37 &gt; 3,36 — les parties entières suffisent : 4 &gt; 3.</text>
<text x="44" y="210" font-size="10" fill="#166534">2,001 &lt; 2,01 — parties entières égales ; dixièmes 0 = 0 ; centièmes 0 &lt; 1. Fini.</text>
<text x="44" y="224" font-size="8.5" font-style="italic" fill="#475569">Le piège : croire que 2,001 est plus grand parce qu&apos;il a plus de chiffres. Après la virgule, c&apos;est faux.</text>

<rect x="30" y="240" width="254" height="84" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="258" font-size="10" font-weight="700" fill="#1e3a8a">× 10, × 100, × 1000</text>
<text x="44" y="276" font-size="10" fill="#1e40af">la virgule part vers la DROITE</text>
<text x="44" y="294" font-size="11" font-style="italic" fill="#334155">3,45 × 100 = 345</text>
<text x="44" y="312" font-size="9" fill="#64748b">le nombre devient plus grand</text>

<rect x="296" y="240" width="254" height="84" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="310" y="258" font-size="10" font-weight="700" fill="#7f1d1d">÷ 10, ÷ 100, ÷ 1000</text>
<text x="310" y="276" font-size="10" fill="#991b1b">la virgule part vers la GAUCHE</text>
<text x="310" y="294" font-size="11" font-style="italic" fill="#334155">3,45 ÷ 100 = 0,0345</text>
<text x="310" y="312" font-size="9" fill="#64748b">le nombre devient plus petit</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : comparer rang par rang', 3, 'interactif', '{
  "widget": "comparer-decimaux",
  "consigne": "Deux décimaux s''affichent l''un sous l''autre, alignés sur leur virgule. Tu avances rang par rang : la simulation allume les deux chiffres comparés et s''arrête dès que la décision est prise. Un bouton « compléter par des zéros » aligne les écritures et montre pourquoi 2,001 est plus petit que 2,01. Seize paires, dont huit choisies pour que le nombre qui a le plus de chiffres soit le plus petit — c''est exactement le piège du devoir."
}', NULL, 10),
    (v_chapitre_id, 'Calculer avec les nombres décimaux', 4, 'texte', 'Les quatre opérations fonctionnent comme sur les entiers. Il n''y a que **la
virgule** à surveiller, et chaque opération a sa propre règle.

### Addition et soustraction : aligner les virgules

> On pose les nombres **les virgules l''une sous l''autre**, et on complète par
> des zéros si besoin.

```
   12,40
 +  3,75
 -------
   16,15
```

L''erreur est d''aligner les derniers chiffres, par réflexe. Alors 12,4 + 3,75
donne n''importe quoi. **La virgule commande l''alignement, pas le bord droit.**

### Multiplication : on compte les décimales

> On multiplie **sans tenir compte des virgules**, puis on place la virgule au
> résultat de sorte qu''il ait **autant de chiffres après la virgule que les
> deux facteurs réunis**.

> 2,5 × 1,2 : on calcule 25 × 12 = 300.
> 2,5 a une décimale, 1,2 en a une : total deux décimales.
> Donc le résultat est 3,00, c''est-à-dire **3**.

Ne cherche pas à aligner quoi que ce soit : en multiplication, l''alignement des
virgules n''a aucune importance.

### Multiplier et diviser par 10, 100, 1000

C''est le calcul le plus utile de l''année, parce qu''il sert dans toutes les
conversions.

> **Multiplier** par 10, 100, 1000 : la virgule se déplace de 1, 2 ou 3 rangs
> **vers la droite**.
> *3,45 × 100 = 345*
>
> **Diviser** par 10, 100, 1000 : la virgule se déplace de 1, 2 ou 3 rangs
> **vers la gauche**.
> *3,45 ÷ 100 = 0,0345*

Et par 0,1 ; 0,01 ; 0,001, c''est l''inverse : multiplier par 0,1 revient à
diviser par 10.

Comment ne jamais se tromper de sens ? **Demande-toi si le résultat doit être
plus grand ou plus petit.** 3,45 × 100 doit être beaucoup plus grand : la
virgule va donc vers la droite. C''est plus sûr que d''apprendre le sens par
cœur.

### Diviser par un nombre à virgule

On ne sait pas diviser par 1,5. Mais on sait diviser par 15.

> On **multiplie le dividende et le diviseur par 10, 100 ou 1000** jusqu''à ce
> que le diviseur devienne entier. Le quotient ne change pas.

> 7,5 ÷ 1,5 = 75 ÷ 15 = 5

C''est permis parce qu''on agrandit les deux nombres dans la même proportion :
le résultat de la division ne bouge pas.

---

### Exercice corrigé

*1. Pose et calcule : 14,8 + 3,07 et 20 − 6,35.*
*2. Calcule 0,4 × 0,25 sans poser l''opération.*
*3. Convertis 2 430 g en kilogrammes, puis 0,07 km en mètres.*
*4. Calcule 9,6 ÷ 0,8.*

**Corrigé.**

**1.** On aligne les virgules et on complète :
14,80 + 3,07 = **17,87**.
20,00 − 6,35 = **13,65**. Remarque qu''on écrit 20,00 pour pouvoir soustraire :
sans ces zéros, la soustraction ne se pose pas.

**2.** On calcule 4 × 25 = 100. Les facteurs ont une et deux décimales, soit
trois en tout. Le résultat s''écrit donc avec trois décimales : 0,100.
Soit **0,1**.

**3.** 1 kg = 1000 g, donc on divise par 1000 : la virgule part de trois rangs
vers la gauche. 2 430 g = **2,43 kg**.
1 km = 1000 m, donc on multiplie par 1000 : trois rangs vers la droite.
0,07 km = **70 m**.
Dans les deux cas, pose-toi la question du sens : 2 430 grammes, c''est peu de
kilos, donc le nombre doit diminuer.

**4.** Le diviseur 0,8 n''est pas entier : on multiplie les deux par 10.
9,6 ÷ 0,8 = 96 ÷ 8 = **12**.', NULL, 12),
    (v_chapitre_id, 'Simulation : la virgule qui se déplace', 5, 'interactif', '{
  "widget": "virgule-decalage",
  "consigne": "Un nombre décimal, et des boutons × 10, × 100, ÷ 10, ÷ 100. À chaque clic, la virgule glisse sous tes yeux, d''un cran à la fois, et une jauge montre si le nombre grandit ou diminue — pour que tu attrapes le réflexe de vérifier le sens avant de bouger la virgule. Un atelier de conversions enchaîne ensuite : grammes en kilogrammes, centimètres en mètres, et la simulation t''oblige à dire d''abord si le nombre doit grandir ou rapetisser."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 3', 6, 'quiz', '{
  "titre": "Quiz du chapitre 3",
  "questions": [
    {
      "question": "Quel est le plus grand : 2,001 ou 2,01 ?",
      "choix": [
        "2,001, car il a plus de chiffres",
        "2,01",
        "Ils sont égaux",
        "On ne peut pas comparer"
      ],
      "bonne": 1,
      "explication": "Complète par des zéros pour voir : 2,001 et 2,010. On compare alors 001 et 010. Après la virgule, avoir plus de chiffres ne rend pas plus grand."
    },
    {
      "question": "Dans 305,079, quel est le chiffre des centièmes ?",
      "choix": [
        "0",
        "7",
        "9",
        "5"
      ],
      "bonne": 1,
      "explication": "Après la virgule, les rangs descendent : dixièmes, centièmes, millièmes. Le deuxième chiffre après la virgule est donc celui des centièmes."
    },
    {
      "question": "Pour poser 12,4 + 3,75, comment aligne-t-on ?",
      "choix": [
        "Sur les derniers chiffres, à droite",
        "Sur les virgules, l''une sous l''autre",
        "Sur les premiers chiffres, à gauche",
        "Peu importe"
      ],
      "bonne": 1,
      "explication": "La virgule commande l''alignement. Aligner sur le bord droit par réflexe fait additionner des dixièmes avec des centièmes."
    },
    {
      "question": "2,5 × 1,2 : combien de chiffres après la virgule dans le résultat ?",
      "choix": [
        "Un",
        "Deux",
        "Trois",
        "Aucun"
      ],
      "bonne": 1,
      "explication": "On additionne les décimales des deux facteurs : 1 + 1 = 2. On calcule 25 × 12 = 300, puis on place la virgule : 3,00, soit 3."
    },
    {
      "question": "3,45 × 100 vaut :",
      "choix": [
        "0,0345",
        "345",
        "34,5",
        "3450"
      ],
      "bonne": 1,
      "explication": "Multiplier par 100 déplace la virgule de deux rangs vers la droite. Le vrai réflexe est de se demander d''abord si le résultat doit être plus grand : oui, donc la virgule va à droite."
    },
    {
      "question": "Combien vaut 030,500 ?",
      "choix": [
        "30,5",
        "305",
        "3,05",
        "30 500"
      ],
      "bonne": 1,
      "explication": "Le zéro à gauche de la partie entière et les zéros à droite de la partie décimale ne servent à rien. Mais le zéro de 2,05, lui, est entre deux chiffres : l''enlever changerait le nombre."
    },
    {
      "question": "Comment divise-t-on 9,6 par 0,8 ?",
      "choix": [
        "On déplace la virgule du résultat",
        "On multiplie les deux nombres par 10 : 96 ÷ 8 = 12",
        "On divise d''abord par 8 puis par 10",
        "C''est impossible"
      ],
      "bonne": 1,
      "explication": "On agrandit les deux nombres dans la même proportion, donc le quotient ne change pas. On s''arrête dès que le diviseur est entier."
    },
    {
      "question": "2 430 g, combien de kilogrammes ?",
      "choix": [
        "24,30 kg",
        "2,43 kg",
        "243 kg",
        "0,243 kg"
      ],
      "bonne": 1,
      "explication": "1 kg = 1000 g, donc on divise par 1000 : trois rangs vers la gauche. Et le bon sens confirme : 2 430 grammes, c''est un peu plus de deux kilos."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 3, Les nombres décimaux arithmétiques.';
END $m6$;
