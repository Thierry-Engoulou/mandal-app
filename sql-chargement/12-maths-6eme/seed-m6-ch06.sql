-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 6 : Les fractions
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
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les fractions', 6, 'Module 1 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 6 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 6 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Comprendre, comparer et simplifier les fractions', 1, 'texte', 'Une fraction raconte un **partage**. Si tu coupes une galette en 4 parts égales
et que tu en prends 1, tu as pris **1/4** de la galette.

### L''écriture

> **a/b**, où **a** est le **numérateur** et **b** le **dénominateur**, avec
> **b ≠ 0**.

Les deux mots s''expliquent tout seuls :

> le **dénominateur** donne le **nom** de la part — des quarts, des
> huitièmes ;
> le **numérateur** **dénombre** : il dit combien on en prend.

Et le dénominateur ne peut pas être nul : partager en zéro parts n''a aucun
sens.

Tout entier naturel est une fraction : **7 = 7/1**.

### Des fractions égales

> On ne change pas la valeur d''une fraction en multipliant **ou** en divisant
> le numérateur **et** le dénominateur par un même nombre non nul.
>
> **(a × k) / (b × k) = a / b**

> 1/4 = 2/8 = 3/12 = 25/100

Sur un dessin, cela se voit : couper chaque quart en deux donne huit morceaux,
et il en faut deux pour faire le même quart. La part coloriée n''a pas bougé.

Le mot important est **et** : si tu multiplies seulement en haut, tu changes le
nombre.

### Simplifier

> **Simplifier** une fraction, c''est diviser le haut et le bas par un même
> nombre. Quand on ne peut plus, la fraction est **irréductible**.

> 18/24 = 9/12 = 3/4 — en divisant par 2, puis par 3.

On peut aussi y aller d''un coup en divisant par 6. Les deux chemins mènent au
même endroit ; le plus court demande de repérer le plus grand diviseur commun,
ce que tu feras en 5ème.

### Comparer à 1

C''est le premier réflexe, et il évite bien des erreurs.

> **a < b** → la fraction est **plus petite que 1** : 3/5.
> **a = b** → elle **vaut 1** : 5/5.
> **a > b** → elle est **plus grande que 1** : 7/5.

Ainsi, sans aucun calcul, tu sais que 3/5 < 7/5 : la première est en dessous de
1, la seconde au-dessus.

### Comparer deux fractions

Deux cas simples, et il faut se méfier du second.

> **Même dénominateur** : la plus grande est celle qui a le **plus grand
> numérateur**. 3/7 < 5/7.
>
> **Même numérateur** : la plus grande est celle qui a le **plus petit
> dénominateur**. 3/5 > 3/8.

Le second surprend, et pourtant c''est du bon sens : plus tu partages un gâteau,
plus les parts sont petites. Un huitième est moins qu''un cinquième.

Et si ni l''un ni l''autre n''est commun ? On **réduit au même dénominateur** :

> 2/3 et 3/4 → 8/12 et 9/12. Donc 2/3 < 3/4.

### Les fractions décimales

> Une **fraction décimale** a pour dénominateur 10, 100, 1000…

Elles font le pont avec le chapitre précédent :

> 4,15 = 415/100 et 2,35 = 235/100

Tout nombre décimal peut s''écrire ainsi. Il suffit de compter les chiffres
après la virgule pour savoir combien de zéros mettre au dénominateur.

---

### Exercice corrigé

*1. Simplifie : 18/24, 35/42, 100/250.*
*2. Compare sans calculer : 4/9 et 7/9 ; 5/6 et 5/11 ; 3/8 et 1.*
*3. Écris 0,375 sous forme de fraction, puis simplifie.*

**Corrigé.**

**1.** *18/24* : on divise par 6 → **3/4**. Irréductible, car 3 et 4 n''ont pas
de diviseur commun autre que 1.
*35/42* : on divise par 7 → **5/6**.
*100/250* : on divise par 50 → **2/5**. On pouvait aussi diviser par 10 puis par
5 : 10/25, puis 2/5.

**2.** *4/9 < 7/9* — même dénominateur, le plus grand numérateur l''emporte.
*5/6 > 5/11* — même numérateur, le plus **petit** dénominateur l''emporte : des
sixièmes sont plus gros que des onzièmes.
*3/8 < 1* — le numérateur est plus petit que le dénominateur.

**3.** 0,375 a trois chiffres après la virgule, donc le dénominateur est 1000 :
**375/1000**.
On simplifie par 125 : **3/8**. Ou par étapes : par 5 → 75/200, encore par 5 →
15/40, encore par 5 → 3/8.', NULL, 12),
    (v_chapitre_id, 'Fractions égales, comparaison à 1, et le piège du dénominateur', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Une fraction, c&apos;est un partage — et deux écritures peuvent dire la même part</text>

<rect x="40" y="46" width="200" height="40" fill="#ffffff" stroke="#334155" stroke-width="1.4"/>
<rect x="40" y="46" width="50" height="40" fill="#bfdbfe"/>
<line x1="90" y1="46" x2="90" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="140" y1="46" x2="140" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="190" y1="46" x2="190" y2="86" stroke="#334155" stroke-width="1"/>
<text x="140" y="106" text-anchor="middle" font-size="12" font-weight="700" fill="#1e3a8a">1/4</text>

<rect x="300" y="46" width="200" height="40" fill="#ffffff" stroke="#334155" stroke-width="1.4"/>
<rect x="300" y="46" width="50" height="40" fill="#bfdbfe"/>
<line x1="325" y1="46" x2="325" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="350" y1="46" x2="350" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="375" y1="46" x2="375" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="400" y1="46" x2="400" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="425" y1="46" x2="425" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="450" y1="46" x2="450" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="475" y1="46" x2="475" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<text x="400" y="106" text-anchor="middle" font-size="12" font-weight="700" fill="#1e3a8a">2/8</text>

<text x="270" y="72" text-anchor="middle" font-size="18" font-weight="700" fill="#15803d">=</text>
<text x="290" y="130" text-anchor="middle" font-size="9.5" font-style="italic" fill="#64748b">Même part coloriée : on a seulement coupé chaque morceau en deux.</text>

<rect x="30" y="146" width="254" height="76" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="164" font-size="10" font-weight="700" fill="#1e3a8a">MULTIPLIER OU DIVISER EN HAUT ET EN BAS</text>
<text x="44" y="184" font-size="10" fill="#1e40af">(a × k) / (b × k) = a / b</text>
<text x="44" y="202" font-size="9.5" fill="#1e40af">1/4 = 2/8 = 3/12 = 25/100</text>
<text x="44" y="216" font-size="8.5" font-style="italic" fill="#475569">La valeur ne bouge pas. Seule l&apos;écriture change.</text>

<rect x="296" y="146" width="254" height="76" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="164" font-size="10" font-weight="700" fill="#14532d">COMPARER À 1</text>
<text x="310" y="184" font-size="9.5" fill="#166534">a &lt; b  →  a/b &lt; 1   (3/5, moins d&apos;une part entière)</text>
<text x="310" y="200" font-size="9.5" fill="#166534">a = b  →  a/b = 1   (5/5, tout)</text>
<text x="310" y="216" font-size="9.5" fill="#166534">a &gt; b  →  a/b &gt; 1   (7/5, plus que tout)</text>

<rect x="30" y="236" width="520" height="76" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#7f1d1d">COMPARER DEUX FRACTIONS : LE PIÈGE DU DÉNOMINATEUR</text>
<text x="44" y="274" font-size="9.5" fill="#991b1b">Même dénominateur : le plus grand numérateur gagne.   3/7 &lt; 5/7</text>
<text x="44" y="292" font-size="9.5" fill="#991b1b">Même numérateur : le plus PETIT dénominateur gagne.   3/5 &gt; 3/8</text>
<text x="44" y="306" font-size="8.5" font-style="italic" fill="#475569">Plus on partage un gâteau, plus les parts rapetissent : 1/8 est plus petit que 1/5.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : des parts qui changent de nom', 3, 'interactif', '{
  "widget": "fractions-comparer",
  "consigne": "Une barre que tu découpes en autant de parts que tu veux, et une part coloriée. Quand tu redécoupes, la simulation montre la fraction changer d''écriture sans que la part bouge — 1/4 devient 2/8 sous tes yeux. Un second volet affiche deux barres côte à côte pour comparer : tu vois d''un coup pourquoi 1/8 est plus petit que 1/5, et le réflexe du dénominateur se prend tout seul. Quatorze comparaisons, dont six à même numérateur — ce sont celles qu''on rate."
}', NULL, 10),
    (v_chapitre_id, 'Calculer avec les fractions', 4, 'texte', 'Les quatre opérations sur les fractions, en 6ème, se limitent à l''essentiel. Et
chacune a sa règle, qui ne ressemble pas aux autres : c''est ce qui rend ce
chapitre piégeux.

### Addition et soustraction : il faut le même dénominateur

> **a/c + b/c = (a + b)/c** et **a/c − b/c = (a − b)/c**

**On additionne les numérateurs, et on garde le dénominateur.**

> 2/7 + 3/7 = 5/7

Pourquoi garder le dénominateur ? Parce que deux septièmes plus trois septièmes
font cinq septièmes, comme deux mangues plus trois mangues font cinq mangues.
Le dénominateur est le nom de la part, il ne s''additionne pas.

> **L''erreur à ne jamais commettre : 2/7 + 3/7 = 5/14.** Si tu ajoutes les
> dénominateurs, tu changes la taille des parts en cours de route.

Et si les dénominateurs **diffèrent**, il faut d''abord les rendre égaux :

> 1/2 + 1/3 → 3/6 + 2/6 = 5/6

### Multiplication : tout droit

> **(a/b) × (c/d) = (a × c) / (b × d)**

On multiplie les numérateurs entre eux, les dénominateurs entre eux. C''est la
seule opération où l''on travaille « en ligne ».

> (2/3) × (4/5) = 8/15

Et pour un entier : **a × (c/d) = (a × c)/d**, puisque l''entier a vaut a/1.

> 3 × (2/7) = 6/7

### Division : on retourne et on multiplie

> **Diviser par une fraction revient à multiplier par son inverse.**
>
> **(a/b) ÷ (c/d) = (a/b) × (d/c)**

L''**inverse** de c/d est d/c : on retourne la fraction.

> (2/3) ÷ (4/5) = (2/3) × (5/4) = 10/12 = 5/6

### Simplifier à la fin — ou avant

Un résultat se donne toujours sous forme irréductible. Et il est souvent plus
facile de simplifier **avant** de multiplier :

> (4/9) × (3/8) : plutôt que de calculer 12/72, on remarque que 4 et 8 se
> divisent par 4, et que 3 et 9 se divisent par 3. Il reste (1/3) × (1/2) = 1/6.

Même résultat, et des nombres bien plus petits.

---

### Exercice corrigé

*1. Calcule : 3/8 + 2/8 ; 5/6 − 1/6 ; 1/4 + 1/3.*
*2. Calcule et simplifie : (3/5) × (10/9).*
*3. Calcule : (7/4) ÷ (7/2).*
*4. Un élève écrit 1/2 + 1/2 = 2/4. Explique-lui son erreur.*

**Corrigé.**

**1.** *3/8 + 2/8 = 5/8* — même dénominateur, on additionne les numérateurs.
*5/6 − 1/6 = 4/6 = 2/3* — on simplifie le résultat.
*1/4 + 1/3* — dénominateurs différents. On réduit au même : 3/12 + 4/12 =
**7/12**.

**2.** On simplifie avant : 3 et 9 se divisent par 3 ; 10 et 5 se divisent par
5. Il reste (1/1) × (2/3) = **2/3**.
En calculant tout droit on aurait eu 30/45, qu''il aurait fallu simplifier par
15 pour retrouver 2/3. Même réponse, plus de travail.

**3.** On retourne la seconde : (7/4) × (2/7) = 14/28 = **1/2**.
En simplifiant avant : les deux 7 s''en vont, il reste (1/4) × (2/1) = 2/4 =
1/2.

**4.** Son résultat vaut moins que ce qu''il a additionné, ce qui est déjà
suspect : une moitié plus une moitié ne peut pas faire un demi.
Son erreur est d''avoir additionné les dénominateurs. Le dénominateur donne le
**nom** de la part — des demis — et ce nom ne change pas quand on compte des
parts. Un demi plus un demi font deux demis, c''est-à-dire **2/2 = 1**. Ce qui
est bien ce que dit le bon sens : deux moitiés font un entier.', NULL, 12),
    (v_chapitre_id, 'Simulation : additionner sans se tromper de parts', 5, 'interactif', '{
  "widget": "fractions-operations",
  "consigne": "Deux fractions représentées par des barres coloriées. Quand tu additionnes, la simulation essaie d''abord d''empiler les parts et te montre qu''elles ne s''emboîtent pas tant que les dénominateurs diffèrent — puis elle redécoupe les deux barres au même dénominateur, et l''addition devient évidente. Si tu additionnes les dénominateurs, elle dessine le résultat que tu obtiendrais et le compare au vrai : voir 1/2 + 1/2 donner moins qu''une moitié suffit pour ne plus jamais recommencer. Multiplication et division ont leur propre atelier, avec la simplification avant calcul."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 6', 6, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Combien font 2/7 + 3/7 ?",
      "choix": [
        "5/14",
        "5/7",
        "6/7",
        "5/49"
      ],
      "bonne": 1,
      "explication": "On additionne les numérateurs et on garde le dénominateur. Deux septièmes plus trois septièmes font cinq septièmes, comme deux mangues plus trois mangues font cinq mangues."
    },
    {
      "question": "Quelle fraction est la plus grande : 3/5 ou 3/8 ?",
      "choix": [
        "3/8",
        "3/5",
        "Elles sont égales",
        "On ne peut pas comparer"
      ],
      "bonne": 1,
      "explication": "Même numérateur : c''est le PLUS PETIT dénominateur qui l''emporte. Plus on partage un gâteau, plus les parts rapetissent."
    },
    {
      "question": "Pourquoi 1/4 et 2/8 sont-elles égales ?",
      "choix": [
        "Par hasard",
        "Parce qu''on a multiplié le numérateur ET le dénominateur par 2",
        "Parce que 1 + 4 = 2 + 8 − 5",
        "Elles ne sont pas égales"
      ],
      "bonne": 1,
      "explication": "Couper chaque quart en deux donne huit morceaux, et il en faut deux pour faire le même quart. La part coloriée n''a pas bougé, seule l''écriture a changé."
    },
    {
      "question": "Comment divise-t-on par une fraction ?",
      "choix": [
        "On divise les numérateurs entre eux",
        "On multiplie par son inverse, c''est-à-dire la fraction retournée",
        "On additionne les dénominateurs",
        "On ne peut pas"
      ],
      "bonne": 1,
      "explication": "(a/b) ÷ (c/d) = (a/b) × (d/c). L''inverse de c/d est d/c : on retourne la fraction."
    },
    {
      "question": "Que vaut (2/3) × (4/5) ?",
      "choix": [
        "6/8",
        "8/15",
        "8/8",
        "2/15"
      ],
      "bonne": 1,
      "explication": "Pour la multiplication seulement, on travaille en ligne : numérateurs entre eux, dénominateurs entre eux. C''est la seule opération qui fonctionne ainsi."
    },
    {
      "question": "Pourquoi le dénominateur ne peut-il pas être nul ?",
      "choix": [
        "Par convention",
        "Parce que partager en zéro parts n''a aucun sens",
        "Parce que zéro est pair",
        "Il peut l''être"
      ],
      "bonne": 1,
      "explication": "Le dénominateur dit en combien de parts on partage. Zéro part ne veut rien dire, et c''est pourquoi on ne divise jamais par zéro."
    },
    {
      "question": "Comment écrit-on 0,375 en fraction ?",
      "choix": [
        "375/10",
        "375/1000, qui se simplifie en 3/8",
        "0,375/1",
        "3/75"
      ],
      "bonne": 1,
      "explication": "Trois chiffres après la virgule, donc trois zéros au dénominateur. Puis on simplifie par 125 — ou par 5 trois fois de suite."
    },
    {
      "question": "Une fraction est dite irréductible quand :",
      "choix": [
        "Son numérateur vaut 1",
        "On ne peut plus la simplifier",
        "Son dénominateur est premier",
        "Elle est plus petite que 1"
      ],
      "bonne": 1,
      "explication": "C''est-à-dire quand le numérateur et le dénominateur n''ont plus aucun diviseur commun autre que 1. Un résultat se donne toujours sous cette forme."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 6, Les fractions.';
END $m6$;
