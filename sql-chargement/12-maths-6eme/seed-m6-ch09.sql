-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 9 : Les nombres décimaux relatifs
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
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les nombres décimaux relatifs', 9, 'Module 1 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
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
    (v_chapitre_id, 'Les nombres relatifs et leur comparaison', 1, 'texte', 'Jusqu''ici, tous tes nombres étaient positifs. Mais il arrive qu''on ait besoin
d''aller **en dessous de zéro** : une température de −3 °C, une dette de
5 000 francs, un sous-sol au niveau −2.

### Positifs et négatifs

> Les **nombres relatifs** comprennent les nombres **positifs** — précédés de +
> ou de rien — et les nombres **négatifs**, précédés de **−**.

> +7 ou 7, +2,5, 0 sont positifs.
> −7, −2,5 sont négatifs.

Le zéro est à part : il n''est ni positif ni négatif, ou plutôt il est les deux.

Deux ensembles nouveaux :

> **ℤ** — les entiers relatifs : …, −3, −2, −1, 0, +1, +2, +3, …
> **𝔻** — les décimaux relatifs : −36,7 ; +21,8 ; 0 …

Et les inclusions : **ℕ ⊂ ℤ ⊂ 𝔻**. Chaque sac contient le précédent.

### La distance à zéro

> La **distance à zéro** d''un nombre relatif est ce nombre **écrit sans son
> signe**. Elle est toujours positive.

> La distance à zéro de −8,5 est 8,5.
> Celle de +18 est 18.

Sur une droite graduée, c''est littéralement la distance qui sépare le point de
l''origine. D''où le nom.

### Les opposés

> Deux nombres sont **opposés** s''ils ont la **même distance à zéro** et des
> **signes contraires**.

> L''opposé de +4,2 est −4,2. L''opposé de −7 est +7.
> Et leur somme est toujours **nulle** : (+a) + (−a) = 0.

Sur la droite graduée, deux opposés sont symétriques par rapport à l''origine —
ce qui annonce joliment le chapitre suivant.

### Comparer : une seule règle

> Sur une droite graduée, **le nombre le plus à droite est le plus grand**.

Tout découle de là. Mais il faut en tirer trois conséquences, parce que c''est
là qu''on se trompe.

> **Tout nombre négatif est inférieur à 0**, et donc inférieur à tout nombre
> positif. *−100 < 1*, même si 100 est plus grand que 1.
>
> **Entre deux positifs**, le plus grand est celui qui a la plus grande
> distance à zéro. C''est l''ordre que tu connais.
>
> **Entre deux négatifs, c''est l''inverse** : le plus grand est celui qui a la
> **plus petite** distance à zéro. *−12 > −58*, parce que 12 < 58.

### Pourquoi le dernier cas surprend

Parce qu''on regarde le nombre et pas le signe. On voit 58, on le trouve grand,
on conclut.

Le remède est une image. Pense à une **dette** : devoir 58 000 francs est pire
que devoir 12 000. Donc −58 est « pire », c''est-à-dire plus petit, que −12.
Ou pense au **froid** : −12 °C est plus chaud que −58 °C.

---

### Exercice corrigé

*1. Donne la distance à zéro et l''opposé de : −9 ; +3,5 ; 0.*
*2. Compare : −7 et +2 ; −15 et −9 ; −0,5 et −0,8.*
*3. Range dans l''ordre croissant : −4 ; +1 ; −12 ; 0 ; +7 ; −0,5.*

**Corrigé.**

**1.** *−9* : distance à zéro **9**, opposé **+9**.
*+3,5* : distance à zéro **3,5**, opposé **−3,5**.
*0* : distance à zéro **0**, et son opposé est **0** lui-même — c''est le seul
nombre qui est son propre opposé.

**2.** *−7 < +2* — un négatif est toujours plus petit qu''un positif.
*−15 < −9* — entre deux négatifs, c''est celui qui a la plus petite distance à
zéro qui l''emporte, donc −9 est le plus grand.
*−0,5 > −0,8* — même raisonnement : 0,5 < 0,8, donc −0,5 est le plus grand.

**3.** On place mentalement sur la droite graduée, et on lit de gauche à
droite :
**−12 < −4 < −0,5 < 0 < +1 < +7**.', NULL, 12),
    (v_chapitre_id, 'La droite graduée, les opposés, et les deux règles d''addition', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 300" width="580" height="300">
<rect width="580" height="300" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La droite graduée : tout se lit dessus</text>

<line x1="40" y1="80" x2="545" y2="80" stroke="#334155" stroke-width="2"/>
<polygon points="545,80 535,76 535,84" fill="#334155"/>
<g stroke="#334155" stroke-width="1.2">
<line x1="60" y1="74" x2="60" y2="86"/><line x1="120" y1="74" x2="120" y2="86"/>
<line x1="180" y1="74" x2="180" y2="86"/><line x1="240" y1="74" x2="240" y2="86"/>
<line x1="300" y1="70" x2="300" y2="90"/><line x1="360" y1="74" x2="360" y2="86"/>
<line x1="420" y1="74" x2="420" y2="86"/><line x1="480" y1="74" x2="480" y2="86"/>
</g>
<g font-size="10" text-anchor="middle" fill="#334155">
<text x="60" y="104">−4</text><text x="120" y="104">−3</text><text x="180" y="104">−2</text>
<text x="240" y="104">−1</text><text x="300" y="104" font-weight="700">0</text><text x="360" y="104">+1</text>
<text x="420" y="104">+2</text><text x="480" y="104">+3</text>
</g>
<text x="300" y="118" text-anchor="middle" font-size="8" fill="#64748b">origine</text>

<circle cx="180" cy="80" r="4" fill="#b91c1c"/>
<circle cx="420" cy="80" r="4" fill="#15803d"/>
<text x="180" y="62" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">A(−2)</text>
<text x="420" y="62" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">B(+2)</text>
<path d="M 180 46 Q 300 20 420 46" fill="none" stroke="#7c3aed" stroke-width="1.3" stroke-dasharray="4 3"/>
<text x="300" y="34" text-anchor="middle" font-size="9" font-weight="700" fill="#5b21b6">opposés : même distance à zéro, signes contraires</text>

<rect x="30" y="132" width="250" height="78" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="150" font-size="10" font-weight="700" fill="#1e3a8a">COMPARER</text>
<text x="44" y="168" font-size="9.5" fill="#1e40af">Le plus à DROITE est le plus grand. Toujours.</text>
<text x="44" y="184" font-size="9.5" fill="#1e40af">Tout négatif &lt; 0 &lt; tout positif.</text>
<text x="44" y="200" font-size="9.5" fill="#1e40af">Entre négatifs : −12 &gt; −58, car 12 &lt; 58.</text>

<rect x="296" y="132" width="254" height="78" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="150" font-size="10" font-weight="700" fill="#78350f">LE PIÈGE DES NÉGATIFS</text>
<text x="310" y="168" font-size="9.5" fill="#92400e">On croit que −58 est grand parce que 58 l&apos;est.</text>
<text x="310" y="184" font-size="9.5" fill="#92400e">C&apos;est l&apos;inverse : plus on descend, plus c&apos;est petit.</text>
<text x="310" y="200" font-size="8.5" font-style="italic" fill="#475569">Pense à une dette : devoir 58 est pire que devoir 12.</text>

<rect x="30" y="224" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="242" font-size="10" font-weight="700" fill="#14532d">ADDITIONNER : DEUX RÈGLES, SELON LES SIGNES</text>
<text x="44" y="260" font-size="9.5" fill="#166534">Même signe → on garde le signe, on ADDITIONNE les distances à zéro.</text>
<text x="56" y="274" font-size="9" font-style="italic" fill="#475569">(−22) + (−14) = −36</text>
<text x="310" y="260" font-size="9.5" fill="#166534">Signes contraires → signe du plus fort, on SOUSTRAIT.</text>
<text x="322" y="274" font-size="9" font-style="italic" fill="#475569">(−28) + (+20) = −8</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : la droite graduée', 3, 'interactif', '{
  "widget": "relatifs-droite-graduee",
  "consigne": "Une droite graduée sur laquelle tu places des points et tu lis leur abscisse. La simulation affiche la distance à zéro comme une longueur dessinée, et place l''opposé de chaque point d''un clic — tu vois les deux se répondre de part et d''autre de l''origine. Un atelier de comparaison te donne des paires à ranger, et il insiste sur les couples de deux négatifs : quand tu te trompes, il te montre les deux points sur la droite plutôt que de te dire simplement faux."
}', NULL, 10),
    (v_chapitre_id, 'Additionner des nombres relatifs', 4, 'texte', 'L''addition des relatifs tient en **deux règles**, selon que les signes sont les
mêmes ou non.

### Règle 1 — même signe

> On **garde le signe commun** et on **additionne** les distances à zéro.

> (+13) + (+8,6) = **+21,6**
> (−22) + (−14) = **−36**

C''est intuitif : deux dettes s''ajoutent, deux gains s''ajoutent.

### Règle 2 — signes contraires

> On **garde le signe de celui qui a la plus grande distance à zéro**, et on
> **soustrait** la plus petite distance de la plus grande.

> (−28) + (+20) : les distances sont 28 et 20. La plus grande est 28, et elle
> porte le signe −. On fait 28 − 20 = 8, et on met le signe : **−8**.
>
> (+17,43) + (−5,16) : distances 17,43 et 5,16. La plus grande porte le signe +.
> 17,43 − 5,16 = 12,27, donc **+12,27**.

L''image de la dette fonctionne encore : tu dois 28 000 et tu gagnes 20 000 ; il
te reste une dette de 8 000.

### Le cas des opposés

> (+a) + (−a) = **0**

C''est la règle 2 poussée à son terme : les deux distances sont égales, la
soustraction donne zéro, et le signe n''a plus d''importance.

### La méthode en trois questions

Quand tu hésites, pose-toi ces trois questions dans l''ordre :

> 1. Les signes sont-ils les mêmes ?
> 2. Si oui → j''additionne et je garde le signe.
> 3. Si non → je repère la plus grande distance, je soustrais, et je prends
>    **son** signe.

Écris ces trois lignes dans ta marge pendant quelques devoirs. Au bout d''un
moment, tu ne les écriras plus.

### Vérifier son résultat

Le signe du résultat doit être **celui du plus fort**. Si tu additionnes −30 et
+4 et que tu trouves un résultat positif, c''est faux avant même de vérifier le
calcul : 30 l''emporte sur 4, donc le résultat est négatif.

Ce réflexe-là te sauvera plus souvent que la règle elle-même.

---

### Exercice corrigé

*1. Calcule : (−8) + (−5) ; (+12) + (−7) ; (−4,5) + (+9) ; (−6) + (+6).*
*2. Une température est de −3 °C au lever du jour. Elle monte de 11 degrés dans
la matinée, puis redescend de 5 degrés le soir. Quelle est la température du
soir ?*

**Corrigé.**

**1.** *(−8) + (−5)* : même signe, on additionne les distances et on garde le
signe : **−13**.
*(+12) + (−7)* : signes contraires. Distances 12 et 7 ; la plus grande est 12,
de signe +. 12 − 7 = 5. Résultat : **+5**.
*(−4,5) + (+9)* : distances 4,5 et 9 ; la plus grande est 9, de signe +.
9 − 4,5 = 4,5. Résultat : **+4,5**.
*(−6) + (+6)* : des opposés. Résultat : **0**.

**2.** Monter de 11 degrés, c''est ajouter +11. Redescendre de 5, c''est ajouter
−5.
(−3) + (+11) = +8, puis (+8) + (−5) = **+3**.
La température du soir est de **+3 °C**.
Vérifie que c''est plausible : on est monté de 11 puis redescendu de 5, soit
+6 au total depuis −3. On arrive bien à +3.', NULL, 12),
    (v_chapitre_id, 'Simulation : additionner des relatifs', 5, 'interactif', '{
  "widget": "additionner-relatifs",
  "consigne": "Deux nombres relatifs figurés par des flèches sur une droite graduée : les positives vers la droite, les négatives vers la gauche. Tu les mets bout à bout et tu lis le résultat — l''addition devient un déplacement, et les deux règles apparaissent d''elles-mêmes selon que les flèches vont dans le même sens ou se font face. La simulation te demande le signe du résultat AVANT le calcul, parce que c''est ce réflexe-là qui sauve au devoir. Un atelier de températures et de dettes applique ensuite tout cela à des situations concrètes."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 6, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Quel est le plus grand : −12 ou −58 ?",
      "choix": [
        "−58, car 58 est plus grand que 12",
        "−12",
        "Ils sont égaux",
        "On ne peut pas comparer deux négatifs"
      ],
      "bonne": 1,
      "explication": "Entre deux négatifs, c''est celui qui a la PLUS PETITE distance à zéro qui l''emporte. Pense à une dette : devoir 58 est pire que devoir 12."
    },
    {
      "question": "Quelle est la distance à zéro de −8,5 ?",
      "choix": [
        "−8,5",
        "8,5",
        "0",
        "8"
      ],
      "bonne": 1,
      "explication": "C''est le nombre écrit sans son signe, et elle est toujours positive. Sur une droite graduée, c''est littéralement la distance qui sépare le point de l''origine."
    },
    {
      "question": "Combien font (−22) + (−14) ?",
      "choix": [
        "−8",
        "−36",
        "+36",
        "+8"
      ],
      "bonne": 1,
      "explication": "Mêmes signes : on garde le signe commun et on additionne les distances à zéro. Deux dettes s''ajoutent."
    },
    {
      "question": "Combien font (−28) + (+20) ?",
      "choix": [
        "+48",
        "−8",
        "−48",
        "+8"
      ],
      "bonne": 1,
      "explication": "Signes contraires : on prend le signe du plus fort — ici 28, qui est négatif — et on soustrait 28 − 20 = 8. Tu dois 28 et tu gagnes 20 : il reste une dette de 8."
    },
    {
      "question": "Quel est l''opposé de +4,2 ?",
      "choix": [
        "4,2",
        "−4,2",
        "1/4,2",
        "0"
      ],
      "bonne": 1,
      "explication": "Même distance à zéro, signe contraire. Et leur somme est toujours nulle. Sur la droite graduée, deux opposés sont symétriques par rapport à l''origine."
    },
    {
      "question": "Avant de calculer (−30) + (+4), quel sera le signe du résultat ?",
      "choix": [
        "Positif",
        "Négatif, car 30 l''emporte sur 4",
        "On ne peut pas le savoir d''avance",
        "Nul"
      ],
      "bonne": 1,
      "explication": "Le signe du résultat est celui du plus fort. Ce réflexe permet de repérer une erreur avant même d''avoir vérifié le calcul."
    },
    {
      "question": "Quel nombre est son propre opposé ?",
      "choix": [
        "1",
        "0",
        "−1",
        "Aucun"
      ],
      "bonne": 1,
      "explication": "Sa distance à zéro vaut 0, et il n''a pas de signe. C''est le seul nombre dans ce cas."
    },
    {
      "question": "Quelle inclusion est correcte ?",
      "choix": [
        "𝔻 ⊂ ℤ ⊂ ℕ",
        "ℕ ⊂ ℤ ⊂ 𝔻",
        "ℤ ⊂ ℕ ⊂ 𝔻",
        "ℕ ⊂ 𝔻 ⊂ ℤ"
      ],
      "bonne": 1,
      "explication": "Chaque sac contient le précédent : les entiers naturels sont des entiers relatifs, qui sont eux-mêmes des décimaux relatifs."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 9, Les nombres décimaux relatifs.';
END $m6$;
