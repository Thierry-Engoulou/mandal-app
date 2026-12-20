-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 7 : Les angles
-- Module 3 : Configurations et transformations élémentaires du plan — 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles', 7, 'Module 3 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Décrire et mesurer un angle', 1, 'texte', 'Un angle mesure une **ouverture**. Deux routes qui partent d''un même carrefour
forment un angle ; plus elles s''écartent, plus l''angle est grand.

### De quoi un angle est fait

> Un angle est formé par **deux demi-droites de même origine**. Cette origine
> est le **sommet**, et les deux demi-droites sont les **côtés**.

### La notation, et son piège

L''angle formé par [BA) et [BC) se note **ABC**, avec un petit chapeau au-dessus
des trois lettres.

> **La lettre du milieu est toujours le sommet.**

C''est la règle à ne jamais oublier. ABC et CBA désignent le même angle — on a
seulement échangé les deux côtés — mais **BAC est un autre angle**, puisque le
sommet y est A.

Quand il n''y a pas d''ambiguïté, on écrit simplement B avec un chapeau.

### La mesure

L''unité est le **degré**, noté **°**. D''où vient-elle ? D''un partage : on coupe
l''angle plat en 180 parties égales, et chacune vaut 1°.

Pourquoi 180, et pas 100 ? C''est un héritage des Babyloniens, qui comptaient en
base 60. Le nombre 360 a l''avantage d''avoir énormément de diviseurs — on peut
le partager en 2, 3, 4, 5, 6, 8, 9, 10, 12… — ce qui est bien commode.

### Le rapporteur, en trois gestes

Beaucoup d''élèves lisent le rapporteur de travers toute l''année. Les trois
gestes sont :

> 1. Place le **centre** du rapporteur — le petit trait au milieu du bord
>    droit — exactement **sur le sommet** de l''angle.
> 2. Fais tourner le rapporteur jusqu''à ce que la graduation **zéro** tombe
>    sur **l''un des côtés**.
> 3. Lis la mesure là où le **second côté** coupe le rapporteur, sur la
>    graduation **qui part de ton zéro**.

Le troisième geste est celui qui pose problème. Un rapporteur porte **deux
séries de graduations**, l''une qui monte de gauche à droite, l''autre de droite
à gauche. Il faut suivre celle qui commence à ton zéro, et pas l''autre.

Comment vérifier ? **Regarde l''angle.** S''il est manifestement plus fermé qu''un
angle droit et que tu lis 130°, tu t''es trompé de série : c''est 50°. La somme
des deux lectures fait toujours 180.

### Construire un angle

Même opération à l''envers : on trace un côté, on pose le rapporteur, on marque
un point à la graduation voulue, on relie au sommet.

---

### Exercice corrigé

*1. Dans l''angle noté MNP, quel point est le sommet ?*
*2. Un élève mesure un angle nettement plus fermé qu''un angle droit et annonce
145°. Qu''en penses-tu ?*
*3. Combien de degrés dans un demi-tour ? Dans un quart de tour ?*

**Corrigé.**

**1.** Le sommet est **N**, la lettre du milieu. Les côtés sont [NM) et [NP).
Attention : l''angle MNP et l''angle NMP ne sont pas les mêmes du tout.

**2.** Il s''est trompé de série de graduations. Un angle plus fermé qu''un angle
droit est **aigu**, donc sa mesure est inférieure à 90°. La bonne réponse se
trouve en faisant 180 − 145 = **35°**.
Le réflexe à prendre : avant de lire, décide si l''angle est aigu ou obtus. La
lecture doit confirmer, pas surprendre.

**3.** Un demi-tour est un angle plat : **180°**. Un quart de tour est un angle
droit : **90°**. Et le tour complet vaut 360°.', NULL, 12),
    (v_chapitre_id, 'Les angles, du plus fermé au plus ouvert, et la bissectrice', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Les angles, du plus fermé au plus ouvert</text>

<g stroke="#334155" stroke-width="1.8" fill="none">
<path d="M 60 120 L 60 70"/><path d="M 60 120 L 110 120"/>
<path d="M 170 120 L 170 70"/><path d="M 170 120 L 220 120"/>
<path d="M 280 120 L 280 70"/><path d="M 280 120 L 330 120"/>
<path d="M 390 120 L 365 76"/><path d="M 390 120 L 440 120"/>
<path d="M 500 120 L 450 120"/><path d="M 500 120 L 550 120"/>
</g>
<path d="M 60 110 A 10 10 0 0 0 70 120" fill="none" stroke="#2563eb" stroke-width="1.6"/>
<path d="M 170 102 A 18 18 0 0 0 188 120" fill="none" stroke="#15803d" stroke-width="1.6"/>
<rect x="280" y="108" width="12" height="12" fill="none" stroke="#b91c1c" stroke-width="1.6"/>
<path d="M 374 98 A 20 20 0 0 0 410 120" fill="none" stroke="#ca8a04" stroke-width="1.6"/>
<path d="M 480 120 A 20 20 0 0 0 520 120" fill="none" stroke="#7c3aed" stroke-width="1.6"/>

<text x="60" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#1e3a8a">aigu</text>
<text x="60" y="154" text-anchor="middle" font-size="8" fill="#64748b">0° &lt; α &lt; 90°</text>
<text x="170" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#14532d">aigu</text>
<text x="170" y="154" text-anchor="middle" font-size="8" fill="#64748b">plus ouvert</text>
<text x="286" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#7f1d1d">droit</text>
<text x="286" y="154" text-anchor="middle" font-size="8" fill="#64748b">α = 90°</text>
<text x="398" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#78350f">obtus</text>
<text x="398" y="154" text-anchor="middle" font-size="8" fill="#64748b">90° &lt; α &lt; 180°</text>
<text x="500" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#5b21b6">plat</text>
<text x="500" y="154" text-anchor="middle" font-size="8" fill="#64748b">α = 180°</text>

<rect x="30" y="172" width="250" height="68" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="44" y="190" font-size="10" font-weight="700" fill="#0f172a">SAILLANT, RENTRANT, PLEIN</text>
<text x="44" y="208" font-size="9" fill="#334155">saillant : de 0° à 180° — ceux du dessus</text>
<text x="44" y="222" font-size="9" fill="#334155">rentrant : de 180° à 360° — l&apos;autre côté</text>
<text x="44" y="236" font-size="9" fill="#334155">plein : 360° — le tour complet</text>

<rect x="296" y="172" width="254" height="68" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.2"/>
<text x="310" y="190" font-size="10" font-weight="700" fill="#1e3a8a">LE RAPPORTEUR, EN TROIS GESTES</text>
<text x="310" y="206" font-size="9" fill="#1e40af">1. le centre du rapporteur sur le SOMMET</text>
<text x="310" y="220" font-size="9" fill="#1e40af">2. le zéro aligné sur un CÔTÉ</text>
<text x="310" y="234" font-size="9" fill="#1e40af">3. lire sur la graduation qui part de ce zéro</text>

<rect x="30" y="252" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="270" font-size="10" font-weight="700" fill="#14532d">LA BISSECTRICE : elle coupe l&apos;angle en deux parts égales</text>
<line x1="80" y1="310" x2="190" y2="310" stroke="#334155" stroke-width="1.6"/>
<line x1="80" y1="310" x2="160" y2="268" stroke="#334155" stroke-width="1.6"/>
<line x1="80" y1="310" x2="182" y2="286" stroke="#15803d" stroke-width="1.8"/>
<text x="188" y="286" font-size="9" font-weight="700" fill="#14532d">[OE)</text>
<text x="76" y="322" font-size="9" font-weight="700" fill="#0f172a">O</text>
<text x="240" y="290" font-size="9.5" fill="#166534">mes(AOE) = mes(EOB) = mes(AOB) / 2</text>
<text x="240" y="306" font-size="8.5" font-style="italic" fill="#475569">C&apos;est une demi-droite issue du sommet, pas une droite entière.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : lire le rapporteur', 3, 'interactif', '{
  "widget": "mesurer-angle-rapporteur",
  "consigne": "Un angle et un rapporteur que tu places toi-même : il faut le centrer sur le sommet et aligner le zéro sur un côté, et la simulation refuse de donner une lecture tant que ces deux gestes ne sont pas faits. Elle affiche alors les deux séries de graduations et te demande laquelle suivre — puis compare ta réponse à la nature de l''angle pour te montrer l''erreur quand tu as pris la mauvaise. Vingt angles, dont la moitié d''obtus, parce que c''est là qu''on se trompe."
}', NULL, 10),
    (v_chapitre_id, 'Les angles particuliers', 4, 'texte', 'Selon leur ouverture, les angles portent des noms. En savoir six suffit pour
toute la scolarité.

### Les angles saillants, de 0° à 180°

> **nul** — α = 0° : les deux côtés sont confondus.
> **aigu** — 0° < α < 90° : plus fermé qu''un angle droit.
> **droit** — α = 90° : les côtés sont perpendiculaires.
> **obtus** — 90° < α < 180° : plus ouvert qu''un angle droit.
> **plat** — α = 180° : les côtés sont dans le prolongement l''un de l''autre.

Pour ne pas confondre aigu et obtus : *aigu* est de la même famille qu''*aiguille*
et qu''*aiguiser* — c''est ce qui est pointu, donc fermé. *Obtus*, en français
courant, désigne quelqu''un de lent à comprendre : c''est l''épais, le large.

### Au-delà de 180°

> **rentrant** — 180° < α < 360° : l''angle « de l''autre côté ».
> **plein** — α = 360° : le tour complet.

Deux demi-droites découpent toujours **deux angles** : un saillant et un
rentrant, dont la somme fait 360°. Quand on parle d''un angle sans préciser, on
désigne le saillant.

### Angles adjacents

> Deux angles sont **adjacents** s''ils ont :
> le **même sommet**, un **côté commun**, et s''ils sont **de part et d''autre**
> de ce côté commun.

Les trois conditions comptent. Deux angles qui se chevauchent ont bien un
sommet et un côté communs, mais ils ne sont pas de part et d''autre : ils ne
sont pas adjacents.

L''intérêt ? Deux angles adjacents **s''additionnent** : leurs mesures
s''ajoutent pour donner celle du grand angle.

---

### Exercice corrigé

*1. Classe ces angles : 12°, 90°, 143°, 180°, 265°, 89°.*
*2. Deux angles adjacents mesurent 37° et 53°. Que vaut l''angle total, et
comment s''appelle-t-il ?*
*3. Un angle saillant mesure 115°. Que mesure l''angle rentrant qui lui
correspond ?*

**Corrigé.**

**1.** *12°* — aigu. *90°* — droit. *143°* — obtus. *180°* — plat.
*265°* — rentrant, puisqu''il dépasse 180° sans atteindre 360°.
*89°* — aigu, et de très peu : c''est pourquoi on ne juge jamais un angle droit
à l''œil, on vérifie à l''équerre.

**2.** Les angles étant adjacents, leurs mesures s''additionnent :
37 + 53 = **90°**. C''est donc un **angle droit**.

**3.** Les deux angles formés par deux demi-droites font ensemble un tour
complet : 360 − 115 = **245°**.', NULL, 12),
    (v_chapitre_id, 'Simulation : reconnaître et additionner', 5, 'interactif', '{
  "widget": "classer-angles",
  "consigne": "Un angle que tu ouvres et fermes avec un curseur, et son nom qui change en direct : nul, aigu, droit, obtus, plat, rentrant. Les seuils de 90° et 180° s''allument au passage, pour que tu voies qu''un angle de 89° n''est pas droit. Un second atelier pose deux angles côte à côte et te demande s''ils sont adjacents — il faut vérifier les trois conditions, et la simulation te montre des cas où deux d''entre elles seulement sont remplies."
}', NULL, 10),
    (v_chapitre_id, 'La bissectrice d''un angle', 6, 'texte', 'La bissectrice est à l''angle ce que le milieu est au segment : elle le coupe en
deux parts égales.

### La définition

> La **bissectrice** de l''angle AOB est la **demi-droite** issue du sommet O
> qui partage l''angle en **deux angles adjacents de même mesure**.

> [OE) est la bissectrice de AOB ⇔ mes(AOE) = mes(EOB) = mes(AOB) / 2

Remarque le mot **demi-droite**. Pas une droite : elle part du sommet et s''en
va d''un seul côté.

### À la règle et au rapporteur

> 1. Mesure l''angle.
> 2. Divise par deux.
> 3. Construis un angle de cette mesure à partir d''un côté.

Si AOB mesure 70°, la bissectrice fait un angle de 35° avec chaque côté.

### Au compas : trois gestes, aucune mesure

C''est la construction élégante, et celle qu''on demande au devoir.

> 1. Pointe du compas **sur le sommet O**. Trace un arc qui coupe les deux
>    côtés : tu obtiens deux points, A et B.
> 2. Pointe en A, puis pointe en B, **même écartement** : deux arcs qui se
>    coupent en un point C.
> 3. Trace la demi-droite **[OC)**.

Pourquoi cela marche-t-il ? Parce que C est à égale distance de A et de B — tu
as pris le même écartement — et que O l''est aussi, par le premier geste. La
droite (OC) est donc la médiatrice de [AB], et elle coupe l''angle en deux.

Tu viens d''utiliser, sans t''en rendre compte, la propriété de la médiatrice du
chapitre 4. C''est ainsi que la géométrie s''emboîte.

### Un usage qui vient plus tard

Dans un triangle, les trois bissectrices se coupent en un même point, et ce
point est le centre du cercle inscrit — celui qui touche les trois côtés. Tu
verras cela en 5ème. Retiens seulement, pour l''instant, que la bissectrice
n''est pas un objet décoratif.

---

### Exercice corrigé

*1. [OE) est la bissectrice de AOB, et mes(AOB) = 84°. Que vaut mes(AOE) ?*
*2. mes(AOE) = 26° et [OE) est la bissectrice de AOB. Que vaut mes(AOB) ?*
*3. Pourquoi la construction au compas ne demande-t-elle aucune mesure ?*

**Corrigé.**

**1.** mes(AOE) = mes(AOB) / 2 = 84 / 2 = **42°**.

**2.** Cette fois on remonte : mes(AOB) = 2 × mes(AOE) = 2 × 26 = **52°**.
Pense à vérifier que c''est cohérent : 52° est bien un angle aigu, et sa moitié
26° l''est aussi.

**3.** Parce qu''elle ne repose que sur des **reports d''écartement**, et jamais
sur un nombre. Le premier arc place deux points à égale distance du sommet ; les
deux arcs suivants, tracés avec le même écartement, placent un point à égale
distance de ces deux-là. Tout vient de l''égalité des distances, dont le compas
est l''instrument — il ne mesure pas, il reporte.

C''est aussi ce qui rend la construction plus précise que le rapporteur : il n''y
a aucune lecture, donc aucune erreur de lecture.', NULL, 12),
    (v_chapitre_id, 'Simulation : la bissectrice au compas', 7, 'interactif', '{
  "widget": "bissectrice-compas",
  "consigne": "Tu construis la bissectrice geste par geste, et la simulation mesure les deux angles obtenus pour te montrer qu''ils sont égaux au dixième de degré — là où le rapporteur t''aurait donné un degré d''écart. Elle affiche aussi, à la demande, pourquoi cela marche : elle trace le segment [AB] et révèle que ta demi-droite en est la médiatrice. Un dernier volet compare les deux méthodes sur le même angle, compas contre rapporteur, et montre l''écart."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 8, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "Dans l''angle noté MNP, quel point est le sommet ?",
      "choix": [
        "M",
        "N",
        "P",
        "Les trois"
      ],
      "bonne": 1,
      "explication": "La lettre du milieu est toujours le sommet. MNP et PNM désignent le même angle, mais NMP en est un autre : le sommet y est M."
    },
    {
      "question": "Un angle de 89° est :",
      "choix": [
        "Droit",
        "Aigu",
        "Obtus",
        "Plat"
      ],
      "bonne": 1,
      "explication": "Il est aigu, et de très peu. C''est pourquoi on ne juge jamais un angle droit à l''œil : on le vérifie à l''équerre."
    },
    {
      "question": "Tu mesures un angle visiblement fermé et tu lis 145°. Que s''est-il passé ?",
      "choix": [
        "La mesure est juste",
        "Tu as suivi la mauvaise série de graduations : c''est 35°",
        "Le rapporteur est cassé",
        "L''angle est rentrant"
      ],
      "bonne": 1,
      "explication": "Un rapporteur porte deux séries de graduations, et la somme des deux lectures fait toujours 180. Décide si l''angle est aigu ou obtus AVANT de lire."
    },
    {
      "question": "La bissectrice d''un angle est :",
      "choix": [
        "Une droite",
        "Une demi-droite issue du sommet",
        "Un point",
        "Un segment"
      ],
      "bonne": 1,
      "explication": "Elle part du sommet et s''en va d''un seul côté. C''est l''équivalent, pour l''angle, de ce qu''est le milieu pour le segment."
    },
    {
      "question": "Quelles sont les TROIS conditions pour que deux angles soient adjacents ?",
      "choix": [
        "Même mesure, même sommet, même côté",
        "Même sommet, un côté commun, et de part et d''autre de ce côté",
        "Même côté et mesures égales",
        "Même sommet seulement"
      ],
      "bonne": 1,
      "explication": "La troisième condition est celle qu''on oublie : deux angles qui se chevauchent ont bien un sommet et un côté communs, mais ils ne sont pas de part et d''autre."
    },
    {
      "question": "Un angle saillant mesure 115°. Que mesure l''angle rentrant correspondant ?",
      "choix": [
        "65°",
        "245°",
        "180°",
        "115°"
      ],
      "bonne": 1,
      "explication": "Deux demi-droites découpent toujours deux angles dont la somme fait un tour complet : 360 − 115 = 245°."
    },
    {
      "question": "Pourquoi la construction de la bissectrice au compas est-elle plus précise ?",
      "choix": [
        "Le compas est un meilleur outil",
        "Elle ne repose que sur des reports d''écartement, sans aucune lecture de graduation",
        "Elle est plus rapide",
        "Elle n''est pas plus précise"
      ],
      "bonne": 1,
      "explication": "Aucune lecture, donc aucune erreur de lecture. Le compas ne mesure pas : il reporte des distances égales."
    },
    {
      "question": "D''où vient le degré comme unité d''angle ?",
      "choix": [
        "Du système métrique",
        "Du partage de l''angle plat en 180 parties égales, héritage babylonien",
        "De la taille du rapporteur",
        "Du nombre de jours de l''année"
      ],
      "bonne": 1,
      "explication": "360 a l''avantage d''avoir énormément de diviseurs — 2, 3, 4, 5, 6, 8, 9, 10, 12 — ce qui rend les partages commodes."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 7, Les angles.';
END $m6$;
