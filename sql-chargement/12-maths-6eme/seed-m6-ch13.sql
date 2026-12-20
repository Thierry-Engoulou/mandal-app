-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 13 : Le cube et le pavé droit
-- Module 4 : Solides de l'espace — 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 13;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cube et le pavé droit', 13, 'Module 4 : Solides de l''espace')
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
    (v_chapitre_id, 'Décrire un cube et un pavé droit', 1, 'texte', 'Nous quittons le plan pour l''**espace**. Les figures y ont trois dimensions, et
le vocabulaire change.

### Le pavé droit

> Un **pavé droit**, ou **parallélépipède rectangle**, est un solide dont les
> **six faces sont des rectangles**.

Une boîte d''allumettes, une brique, une salle de classe : ce sont des pavés
droits.

Il possède :

> **6 faces**, **12 arêtes**, **8 sommets**.

Et trois propriétés qui viennent des rectangles :

> les **faces opposées** sont parallèles et de même aire ;
> les faces **adjacentes** sont perpendiculaires ;
> les arêtes sont **parallèles et égales quatre par quatre**.

Ses trois dimensions portent des noms : la **longueur L**, la **largeur l**, la
**hauteur h**.

### Le cube

> Un **cube** est un pavé droit dont les **six faces sont des carrés**.

Il a donc lui aussi 6 faces, 12 arêtes et 8 sommets — mais ses **douze arêtes
sont de même longueur**, qu''on note **c** ou **a**.

Le cube est au pavé droit ce que le carré est au rectangle : un cas
particulier, plus régulier.

### Les perspectives

Sur ta feuille, on dessine un solide **en perspective cavalière** : les faces
cachées sont en **pointillés**, les arêtes parallèles dans la réalité restent
parallèles sur le dessin.

Attention : sur un dessin en perspective, **les angles droits ne paraissent pas
droits** et **les longueurs égales ne paraissent pas égales**. C''est le prix à
payer pour représenter trois dimensions sur deux. Il faut donc raisonner sur ce
qu''on sait du solide, pas sur ce qu''on voit du dessin.

### Compter sans se tromper

Pour compter les arêtes d''un pavé : il y en a **4 horizontales en haut**, **4
horizontales en bas**, et **4 verticales**. Total : 12.

Pour les sommets : **4 en haut**, **4 en bas**. Total : 8.

---

### Exercice corrigé

*1. Combien d''arêtes d''un pavé droit mesurent la même longueur que la hauteur ?*
*2. Une salle de classe mesure 8 m sur 6 m, et 3 m de haut. Combien de faces
sont des carrés ?*
*3. Pourquoi, sur un dessin en perspective, un cube ne ressemble-t-il pas à un
cube ?*

**Corrigé.**

**1.** Les arêtes sont égales quatre par quatre. Les quatre arêtes verticales
ont pour longueur la hauteur. Donc **4 arêtes**, dont la hauteur elle-même — ou
3 autres si l''on ne compte pas celle dont on parle.

**2.** Les faces sont : le sol et le plafond (8 × 6), deux murs (8 × 3), et deux
murs (6 × 3). **Aucune n''est un carré**, puisque dans chaque couple les deux
dimensions diffèrent.

**3.** Parce qu''on représente trois dimensions sur une feuille qui n''en a que
deux. La perspective cavalière déforme volontairement : elle incline la
troisième dimension et la raccourcit. Les angles droits deviennent obliques et
les longueurs égales se dessinent inégales.
C''est pourquoi il ne faut jamais mesurer sur un dessin en perspective : on
raisonne sur les propriétés du solide.', NULL, 12),
    (v_chapitre_id, 'Le pavé droit, son patron, et les formules', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le pavé droit, son patron, et ce qu&apos;on mesure dessus</text>

<g stroke="#334155" stroke-width="1.8" fill="none">
<rect x="50" y="76" width="120" height="76" fill="#dbeafe"/>
<path d="M 50 76 L 86 48 L 206 48 L 170 76"/>
<path d="M 206 48 L 206 124 L 170 152"/>
</g>
<g stroke="#94a3b8" stroke-width="1" stroke-dasharray="4 3" fill="none">
<path d="M 50 152 L 86 124 L 206 124"/>
<path d="M 86 48 L 86 124"/>
</g>
<text x="110" y="168" text-anchor="middle" font-size="9" fill="#1e3a8a">L</text>
<text x="192" y="92" text-anchor="middle" font-size="9" fill="#1e3a8a">l</text>
<text x="38" y="118" text-anchor="middle" font-size="9" fill="#1e3a8a">h</text>
<text x="128" y="190" text-anchor="middle" font-size="9.5" font-weight="700" fill="#0f172a">6 faces · 12 arêtes · 8 sommets</text>

<g stroke="#15803d" stroke-width="1.4" fill="#f0fdf4">
<rect x="300" y="100" width="60" height="44"/>
<rect x="360" y="100" width="40" height="44"/>
<rect x="400" y="100" width="60" height="44"/>
<rect x="460" y="100" width="40" height="44"/>
<rect x="300" y="56" width="60" height="44"/>
<rect x="300" y="144" width="60" height="44"/>
</g>
<text x="400" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#14532d">un patron : les 6 faces mises à plat</text>
<text x="400" y="220" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">Les arêtes qui se colleront doivent avoir la même longueur.</text>

<rect x="30" y="236" width="250" height="80" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#1e3a8a">PAVÉ DROIT (L, l, h)</text>
<text x="44" y="272" font-size="9" fill="#1e40af">Aire latérale : 2 × (L + l) × h</text>
<text x="44" y="288" font-size="9" fill="#1e40af">Aire totale : 2 × (L×l + L×h + l×h)</text>
<text x="44" y="304" font-size="9" fill="#1e40af">Volume : V = L × l × h</text>

<rect x="296" y="236" width="254" height="80" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="254" font-size="10" font-weight="700" fill="#78350f">VOLUME ET CAPACITÉ</text>
<text x="310" y="272" font-size="9" fill="#92400e">1 L = 1 dm³   ·   1 mL = 1 cm³</text>
<text x="310" y="288" font-size="9" fill="#92400e">1 m³ = 1 000 dm³ = 1 000 L</text>
<text x="310" y="304" font-size="8.5" font-style="italic" fill="#475569">Dans le tableau des volumes, chaque case contient TROIS chiffres.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : dépliez le pavé', 3, 'interactif', '{
  "widget": "patron-pave",
  "consigne": "Un pavé droit en perspective que tu fais tourner, et un bouton qui le déplie en patron sous tes yeux, face après face. Tu peux ensuite replier et voir quelles arêtes se rejoignent : la simulation les colore par paires, ce qui montre pourquoi deux arêtes à coller doivent avoir la même longueur. Un atelier te propose onze patrons de cube — certains se replient, d''autres pas — et tu paries avant de vérifier par l''animation. C''est l''exercice de devoir par excellence."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume du pavé droit', 4, 'texte', 'Trois grandeurs se calculent sur un solide, et il ne faut pas les confondre.

### L''aire latérale

> C''est l''aire des **quatre faces verticales**, sans le dessus ni le dessous.
>
> **A_latérale = 2 × (L + l) × h**

D''où vient cette formule ? Les quatre faces latérales mises bout à bout forment
un rectangle dont la hauteur est h et dont la longueur est le **périmètre de la
base**, c''est-à-dire 2 × (L + l). C''est exactement ce que montre le patron.

### L''aire totale

> C''est l''aire latérale **plus les deux bases**.
>
> **A_totale = 2 × (L×l + L×h + l×h)**

Autrement dit : les six faces vont par paires, et on additionne les trois aires
différentes, chacune comptée deux fois.

### Le volume

> **V = L × l × h**

Le volume mesure **l''espace intérieur**. On l''exprime en **cm³**, **dm³**,
**m³**.

Pourquoi ce produit ? Imagine le pavé rempli de petits cubes de 1 cm d''arête :
il y en a L sur la longueur, l sur la largeur, h en hauteur. Soit L × l × h
petits cubes.

### Le cube

Tout se simplifie, puisque les trois dimensions sont égales :

> **A_latérale = 4 × c × c**
> **A_totale = 6 × c × c**
> **V = c × c × c**

### Volume et capacité

Voilà le lien le plus utile de la leçon :

> **1 L = 1 dm³** et **1 mL = 1 cm³**
> **1 m³ = 1 000 dm³ = 1 000 L**

Un litre d''eau remplit exactement un cube de 10 cm d''arête. Retiens cette
image : elle permet de retrouver toutes les conversions.

Et attention au tableau des volumes : **chaque case contient trois chiffres**,
parce qu''on passe d''une unité à la suivante en multipliant par 1 000.

### L''unité trahit l''erreur

> aire → **cm²**
> volume → **cm³**

Si l''on te demande combien de litres contient une citerne et que ta réponse est
en cm², tu as calculé une aire. Vérifie l''unité avant de rendre.

---

### Exercice corrigé

*Une citerne a la forme d''un pavé droit de 2 m de long, 1,5 m de large et 1 m
de haut.*
*1. Quel est son volume en m³ ?*
*2. Combien de litres peut-elle contenir ?*
*3. On veut la peindre à l''extérieur, fond compris. Quelle surface faut-il
peindre ?*

**Corrigé.**

**1.** V = L × l × h = 2 × 1,5 × 1 = **3 m³**.

**2.** 1 m³ = 1 000 L, donc 3 m³ = **3 000 litres**.
Pour fixer les idées : c''est trois mille bouteilles d''un litre.

**3.** On demande toute la surface extérieure : c''est l''**aire totale**.
A = 2 × (L×l + L×h + l×h)
A = 2 × (2×1,5 + 2×1 + 1,5×1)
A = 2 × (3 + 2 + 1,5) = 2 × 6,5 = **13 m²**.

Remarque les unités : le volume est en m³, la surface à peindre en m². Si l''on
avait demandé la peinture des seules parois verticales, on aurait pris l''aire
latérale : 2 × (2 + 1,5) × 1 = 7 m².', NULL, 12),
    (v_chapitre_id, 'Simulation : remplir de petits cubes', 5, 'interactif', '{
  "widget": "volume-pave",
  "consigne": "Un pavé droit dont tu règles les trois dimensions, et qui se remplit de petits cubes d''un centimètre d''arête : tu les vois s''empiler rangée par rangée, étage par étage, et le compteur suit. Le produit L × l × h cesse d''être une formule et devient un dénombrement. Un second volet verse de l''eau dans le pavé et affiche la contenance en litres, pour que l''équivalence entre le décimètre cube et le litre se voie au lieu de s''apprendre. Un dernier atelier compare aire et volume sur le même solide, avec les unités."
}', NULL, 10),
    (v_chapitre_id, 'Construire et reconnaître un patron', 6, 'texte', 'Un **patron** est la figure plane qui, pliée, redonne le solide.

### Ce qu''est un patron

> Le patron d''un pavé droit est une figure plane composée de ses **six faces
> juxtaposées**, qui se replient le long des arêtes sans chevauchement et sans
> trou.

Il permet de fabriquer réellement le solide en carton. Pour cela, on ajoute des
**languettes** — des marges de collage — mais elles ne font pas partie du
patron au sens mathématique.

### Comment en tracer un

Une méthode qui marche toujours :

> 1. Trace une **face centrale** : un rectangle L × l.
> 2. Construis **de part et d''autre de ses quatre côtés** les quatre faces
>    latérales, de largeur h.
> 3. Ajoute la **sixième face**, identique à la première, sur l''un des côtés
>    extérieurs.

Tu obtiens une croix. C''est le patron le plus simple, mais ce n''est pas le
seul.

### La condition de validité

> Les arêtes destinées à se coller par pliage doivent avoir **exactement la
> même longueur**.

C''est le seul vrai critère. Quand un patron proposé ne marche pas, c''est
toujours que deux arêtes à coller ne correspondent pas — ou que deux faces se
chevaucheraient.

### Les patrons du cube

Le cube a **onze patrons différents**, à rotation près. C''est un résultat
surprenant et qui vaut la peine d''être connu : on pourrait croire qu''il n''y en
a qu''un ou deux.

Comment reconnaître un patron valide sans le découper ?

> Compte d''abord les faces : s''il n''y en a pas exactement **six**, c''est
> éliminé.
> Repère ensuite les faces qui deviendront **opposées** : dans une bande de
> quatre carrés alignés, le premier et le troisième sont opposés, le deuxième
> et le quatrième aussi.
> Vérifie qu''aucune position n''est occupée deux fois.

Avec un peu d''habitude, cela se voit. Au début, découpe : c''est en pliant qu''on
apprend.

---

### Exercice corrigé

*1. Combien de faces un patron de pavé droit doit-il comporter ?*
*2. Un patron de pavé droit a deux faces de 4 cm × 3 cm, deux de 4 cm × 2 cm,
et deux de 3 cm × 2 cm. Quelles sont les dimensions du pavé ?*
*3. À quoi servent les languettes, et font-elles partie du patron ?*

**Corrigé.**

**1.** **Six**, ni plus ni moins. Un patron à cinq faces laisserait un trou ; à
sept, deux faces se chevaucheraient.

**2.** Les six faces vont par paires, et chaque paire correspond à deux des
trois dimensions. On lit : 4 et 3, 4 et 2, 3 et 2.
Les trois dimensions sont donc **4 cm, 3 cm et 2 cm**.
Vérification : les trois paires possibles de ces trois nombres sont bien
(4 ; 3), (4 ; 2) et (3 ; 2). Tout concorde.

**3.** Les languettes sont des **marges de collage** : elles permettent de
fixer les faces entre elles quand on fabrique le solide en carton. Elles sont
indispensables en travaux pratiques, mais **ne font pas partie du patron au
sens mathématique** — le patron est l''ensemble des six faces, et rien d''autre.', NULL, 12),
    (v_chapitre_id, 'Simulation : ce patron se replie-t-il ?', 7, 'interactif', '{
  "widget": "reconnaitre-patron",
  "consigne": "Une série de figures en six carrés, et pour chacune une seule question : est-ce un patron de cube ? Tu paries, puis la simulation replie la figure devant toi — et quand cela rate, elle te montre exactement l''endroit où deux faces se chevauchent ou bien où il reste un trou. Elle te donne aussi la méthode pour répondre sans plier : compter les faces, puis repérer celles qui deviendront opposées. Dix-huit figures, dont les onze vrais patrons du cube mélangés à sept imposteurs."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 13', 8, 'quiz', '{
  "titre": "Quiz du chapitre 13",
  "questions": [
    {
      "question": "Combien d''arêtes possède un pavé droit ?",
      "choix": [
        "8",
        "12",
        "6",
        "4"
      ],
      "bonne": 1,
      "explication": "Quatre horizontales en haut, quatre en bas, et quatre verticales. Il a aussi 6 faces et 8 sommets — comme le cube, qui n''est qu''un pavé particulier."
    },
    {
      "question": "Volume d''un pavé de 2 m × 1,5 m × 1 m :",
      "choix": [
        "4,5 m³",
        "3 m³",
        "13 m³",
        "6,5 m³"
      ],
      "bonne": 1,
      "explication": "V = L × l × h. Imagine-le rempli de petits cubes d''un mètre d''arête : il y en a 2 sur la longueur, 1,5 sur la largeur et 1 en hauteur."
    },
    {
      "question": "Combien de litres dans 3 m³ ?",
      "choix": [
        "30 L",
        "3 000 L",
        "300 L",
        "3 L"
      ],
      "bonne": 1,
      "explication": "1 m³ = 1 000 dm³ = 1 000 L. Un litre remplit exactement un cube de 10 cm d''arête : c''est l''image qui permet de retrouver toutes les conversions."
    },
    {
      "question": "Combien de patrons différents le cube possède-t-il ?",
      "choix": [
        "1",
        "11",
        "6",
        "Une infinité"
      ],
      "bonne": 1,
      "explication": "C''est un résultat surprenant : on en imagine un ou deux, il y en a onze à rotation près."
    },
    {
      "question": "Quelle est la condition pour qu''un patron se replie correctement ?",
      "choix": [
        "Qu''il soit symétrique",
        "Que les arêtes destinées à se coller aient la même longueur",
        "Qu''il tienne sur une feuille",
        "Qu''il ait la forme d''une croix"
      ],
      "bonne": 1,
      "explication": "C''est le seul vrai critère. Quand un patron ne marche pas, c''est toujours que deux arêtes à coller ne correspondent pas, ou que deux faces se chevaucheraient."
    },
    {
      "question": "Sur un dessin en perspective cavalière, peut-on mesurer les longueurs ?",
      "choix": [
        "Oui, toujours",
        "Non : la perspective déforme volontairement les longueurs et les angles",
        "Oui, sauf les arêtes cachées",
        "Seulement les arêtes verticales"
      ],
      "bonne": 1,
      "explication": "On représente trois dimensions sur une feuille qui n''en a que deux : c''est le prix à payer. On raisonne sur les propriétés du solide, jamais sur le dessin."
    },
    {
      "question": "On veut peindre toute la surface extérieure d''une caisse. Que calcule-t-on ?",
      "choix": [
        "Le volume",
        "L''aire totale",
        "L''aire latérale",
        "Le périmètre"
      ],
      "bonne": 1,
      "explication": "L''aire latérale ne compte que les quatre faces verticales. Pour tout l''extérieur, il faut y ajouter le dessus et le dessous."
    },
    {
      "question": "Quelle unité pour un volume ?",
      "choix": [
        "cm",
        "cm³",
        "cm²",
        "Peu importe"
      ],
      "bonne": 1,
      "explication": "Une longueur en cm, une aire en cm², un volume en cm³. Si l''on te demande des litres et que ta réponse est en cm², tu as calculé une aire."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 13, Le cube et le pavé droit.';
END $m6$;
