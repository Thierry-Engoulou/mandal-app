-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 8 : Les triangles
-- Module 3 : Configurations et transformations élémentaires du plan — 9 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les triangles', 8, 'Module 3 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 8 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 8 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le vocabulaire du triangle et sa construction', 1, 'texte', 'Le triangle est la figure la plus importante de toute la géométrie. Trois
points, trois segments, et pourtant des siècles de mathématiques.

### Ce qu''est un triangle

> Un **triangle** est le polygone formé par **trois points non alignés** reliés
> deux à deux.

Le mot *non alignés* est essentiel : si les trois points sont sur une même
droite, il n''y a pas de triangle, juste un segment.

Le triangle ABC a :

> **3 sommets** : A, B et C ;
> **3 côtés** : [AB], [BC] et [AC] ;
> **3 angles** : BAC, ABC et ACB.

L''ordre des lettres ne change rien : ABC, BCA, CAB désignent le même triangle.

### Construire un triangle

Deux situations reviennent sans cesse.

**On connaît les trois côtés.** Par exemple AB = 6 cm, AC = 4 cm, BC = 5 cm.

> 1. Trace le plus grand côté, [AB] de 6 cm. Toujours le plus grand en
>    premier : cela évite les mauvaises surprises.
> 2. Pointe du compas en A, écartement 4 cm : trace un arc.
> 3. Pointe en B, écartement 5 cm : trace un arc qui coupe le premier.
> 4. Le point d''intersection est C. Relie.

**On connaît deux côtés et l''angle entre eux.** Par exemple AB = 5 cm,
AC = 3 cm, et l''angle en A vaut 50°.

> 1. Trace [AB].
> 2. Au rapporteur, construis un angle de 50° en A.
> 3. Reporte 3 cm sur le second côté : tu obtiens C.
> 4. Relie B et C.

### Quand le triangle est impossible

Essaie de construire un triangle avec 3 cm, 4 cm et 9 cm. Les deux arcs ne se
croiseront jamais : 3 + 4 = 7, et 7 est plus petit que 9.

> Pour qu''un triangle existe, **le plus grand côté doit être plus petit que la
> somme des deux autres**.

Tu verras cela en 5ème sous le nom d''**inégalité triangulaire**. Pour l''instant,
retiens seulement le réflexe : avant de construire, vérifie que c''est possible.

### Le périmètre

> **P = AB + BC + AC**

C''est la somme des trois côtés. Rien de plus.

---

### Exercice corrigé

*1. Peut-on construire un triangle de côtés 7 cm, 3 cm et 3 cm ?*
*2. Un triangle a pour périmètre 24 cm, et deux de ses côtés mesurent 9 cm et
7 cm. Que vaut le troisième ?*
*3. Dans quel ordre construit-on un triangle dont on connaît les trois côtés ?*

**Corrigé.**

**1.** **Non.** Le plus grand côté est 7, et la somme des deux autres vaut
3 + 3 = 6. Or 7 > 6 : les deux arcs de compas, partant des extrémités du
segment de 7 cm avec des écartements de 3 cm, resteraient trop courts pour se
rencontrer.

**2.** Le périmètre est la somme des trois côtés :
9 + 7 + x = 24, donc x = 24 − 16 = **8 cm**.
Vérifie au passage que le triangle est possible : le plus grand côté est 9, et
7 + 8 = 15 > 9. C''est bon.

**3.** On commence par **le plus grand côté**, qu''on trace à la règle. Puis on
place les deux autres au compas, en traçant un arc depuis chaque extrémité.
Commencer par le plus grand garantit que les arcs se croisent bien de part et
d''autre, si le triangle est possible.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire un triangle au compas', 2, 'interactif', '{
  "widget": "construire-triangle",
  "consigne": "Trois longueurs que tu choisis, et une construction qui se fait geste par geste : le premier côté à la règle, puis deux arcs de compas. Quand tu demandes un triangle impossible, la simulation trace quand même les arcs et te les montre se manquer — c''est la meilleure façon de comprendre pourquoi le plus grand côté doit rester plus petit que la somme des deux autres. Un second atelier construit à partir de deux côtés et de l''angle entre eux."
}', NULL, 10),
    (v_chapitre_id, 'Les triangles particuliers', 3, 'texte', 'Certains triangles ont des régularités qui leur valent un nom et des propriétés
à part.

### Le triangle isocèle

> Un triangle **isocèle en A** a **deux côtés de même longueur** : AB = AC.

Le sommet A s''appelle le **sommet principal**, et [BC] la **base**.

Et voici la propriété qui sert tout le temps :

> Un triangle isocèle a **deux angles de même mesure** : les deux **angles à la
> base**, ABC et ACB.

Elle marche dans les deux sens. Si deux angles d''un triangle sont égaux, le
triangle est isocèle — et tu peux en déduire une égalité de longueurs.

### Le triangle équilatéral

> Un triangle **équilatéral** a ses **trois côtés de même longueur**.

Et par conséquent ses trois angles sont égaux. Comme ils font ensemble 180°,
chacun vaut **60°**. Toujours. Un triangle équilatéral de 2 cm de côté et un de
200 m de côté ont exactement les mêmes angles.

Remarque qu''un triangle équilatéral est un cas particulier d''isocèle : il est
isocèle depuis n''importe lequel de ses trois sommets.

### Le triangle rectangle

> Un triangle **rectangle en A** a un **angle droit** en A.

Le côté opposé à l''angle droit s''appelle l''**hypoténuse**, et c''est toujours le
**plus long côté** du triangle.

Pourquoi le plus long ? Parce qu''il fait face au plus grand angle. C''est une
règle générale dans tout triangle : au plus grand angle correspond le plus
grand côté.

### Le triangle rectangle isocèle

Il cumule les deux : un angle droit, et les deux côtés de l''angle droit égaux.
Ses deux angles aigus valent alors 45° chacun.

### Et le quatrième nom

Un triangle qui n''a aucune de ces particularités est dit **quelconque** ou
**scalène**. Ce n''est pas un défaut : c''est simplement le cas général.

---

### Exercice corrigé

*1. Dans un triangle isocèle en A, l''angle en B mesure 50°. Que vaut l''angle
en C ?*
*2. Un triangle a deux côtés de 5 cm et un de 5 cm. Comment s''appelle-t-il, et
que valent ses angles ?*
*3. Dans un triangle rectangle, quel côté est le plus long, et pourquoi ?*

**Corrigé.**

**1.** Le triangle est isocèle **en A**, donc le sommet principal est A et la
base est [BC]. Les angles à la base sont ceux en B et en C, et ils sont égaux.
Donc l''angle en C mesure **50°**.
On pourrait même aller plus loin : les trois angles font 180°, donc celui en A
vaut 180 − 50 − 50 = 80°. Tu démontreras cette somme en 5ème.

**2.** Trois côtés de 5 cm : le triangle est **équilatéral**. Ses trois angles
mesurent donc **60°** chacun, quelle que soit la taille du triangle.

**3.** C''est l''**hypoténuse**, le côté opposé à l''angle droit. La raison tient
en une phrase : dans tout triangle, au plus grand angle correspond le plus
grand côté — et l''angle droit, qui mesure 90°, est forcément le plus grand des
trois, puisque les deux autres doivent se partager les 90° restants.', NULL, 12),
    (v_chapitre_id, 'Simulation : reconnaître un triangle', 4, 'interactif', '{
  "widget": "triangles-particuliers",
  "consigne": "Un triangle dont tu déplaces les trois sommets à la souris. La simulation affiche en direct les trois longueurs et les trois angles, et annonce la nature du triangle dès qu''il en prend une : isocèle, équilatéral, rectangle, rectangle isocèle. Les égalités s''allument au moment exact où elles deviennent vraies, et tu vois les angles à la base rester égaux pendant que tu déformes un isocèle. Un volet à part te fait chercher : trouve un triangle rectangle isocèle, puis un équilatéral — et tu découvres qu''il n''y a qu''une forme possible pour le second."
}', NULL, 10),
    (v_chapitre_id, 'Les quatre droites particulières du triangle', 5, 'texte', 'Dans un triangle, on trace quatre familles de droites. Il y en a trois de
chaque famille, une par sommet ou par côté. Les confondre est l''erreur la plus
fréquente de l''année — alors prenons le temps.

### La hauteur

> La **hauteur** issue d''un sommet est la droite qui **passe par ce sommet** et
> qui est **perpendiculaire au côté opposé**.

Le mot important est *perpendiculaire*. La hauteur ne passe pas forcément par
le milieu du côté.

Et attention : dans un triangle obtus, la hauteur peut tomber **en dehors** du
triangle. C''est normal, et c''est pourquoi on dit « perpendiculaire au support
du côté opposé ».

### La médiane

> La **médiane** issue d''un sommet est la droite qui **passe par ce sommet** et
> par le **milieu du côté opposé**.

Le mot important est *milieu*. La médiane n''est pas perpendiculaire au côté, en
général.

**Hauteur et médiane ne se confondent que dans un cas** : dans un triangle
isocèle, et seulement depuis le sommet principal. Partout ailleurs, ce sont
deux droites différentes.

### La médiatrice d''un côté

> La **médiatrice** d''un côté est la droite **perpendiculaire à ce côté** et
> passant par son **milieu**.

C''est exactement la définition du chapitre 4, appliquée à un côté du triangle.
Remarque qu''elle ne passe pas par un sommet, en général : elle n''est pas « issue
d''un sommet », elle est « relative à un côté ».

### La bissectrice d''un angle

> La **bissectrice** d''un angle du triangle partage cet angle en deux angles
> égaux.

C''est la définition du chapitre 7.

### Un tableau pour ne plus se tromper

> **hauteur** — part d''un sommet, **perpendiculaire** au côté opposé
> **médiane** — part d''un sommet, passe par le **milieu** du côté opposé
> **médiatrice** — relative à un **côté** : perpendiculaire **et** par le milieu
> **bissectrice** — relative à un **angle** : le coupe en deux

Deux questions suffisent à identifier n''importe laquelle : *part-elle d''un
sommet ?* et *passe-t-elle par un milieu, ou est-elle perpendiculaire, ou les
deux ?*

### Ce qui vient ensuite

Chaque famille de trois droites est **concourante** : les trois hauteurs se
coupent en un même point, les trois médianes aussi, et ainsi de suite. Ces
quatre points ont des noms et des propriétés remarquables, que tu étudieras en
4ème. Pour l''instant, sache les tracer et les nommer.

---

### Exercice corrigé

*Dans un triangle ABC, on trace la droite (d) qui passe par A et par le milieu
de [BC].*
*1. Comment s''appelle (d) ?*
*2. Si de plus (d) est perpendiculaire à (BC), que peut-on dire du triangle ?*
*3. Combien de hauteurs un triangle possède-t-il ?*

**Corrigé.**

**1.** Elle part d''un sommet et passe par le milieu du côté opposé : c''est la
**médiane** issue de A.

**2.** Si cette médiane est en plus perpendiculaire à (BC), alors elle est à la
fois médiane et hauteur. Or **cela n''arrive que dans un triangle isocèle, depuis
le sommet principal**. Donc le triangle est **isocèle en A**, c''est-à-dire que
AB = AC.
Remarque au passage que (d) est alors aussi la médiatrice de [BC], et la
bissectrice de l''angle en A : les quatre droites se confondent. C''est la
situation la plus riche du chapitre.

**3.** **Trois** : une par sommet. Et de même pour les médianes, les médiatrices
et les bissectrices. Un triangle porte donc douze droites particulières en tout,
si on les trace toutes.', NULL, 12),
    (v_chapitre_id, 'Simulation : hauteur ou médiane ?', 6, 'interactif', '{
  "widget": "droites-du-triangle",
  "consigne": "Un triangle et quatre interrupteurs : hauteurs, médianes, médiatrices, bissectrices. Tu les allumes séparément ou ensemble, et tu déformes le triangle à la souris. Deux choses se voient alors qu''aucun dessin de livre ne montre : la hauteur qui sort du triangle quand l''angle devient obtus, et les quatre droites qui se superposent d''un coup quand le triangle devient isocèle. Un quiz de reconnaissance termine : une droite s''affiche seule, et tu dois dire laquelle c''est en posant les deux bonnes questions."
}', NULL, 10),
    (v_chapitre_id, 'Périmètre et aire d''un triangle', 7, 'texte', 'Deux formules, dont une qui demande un peu d''attention.

### Le périmètre

> **P = AB + BC + AC**

La somme des trois côtés. C''est une longueur : le résultat est en cm, m, km.

### L''aire

> **A = (base × hauteur) / 2**

Et voici ce qu''il faut comprendre : **la base et la hauteur vont ensemble**.

> Si tu prends [BC] comme base, la hauteur est celle **issue de A**,
> c''est-à-dire la perpendiculaire à (BC) passant par A.

On ne peut pas prendre une base d''un côté et une hauteur d''ailleurs. C''est
l''erreur qui coûte le plus de points dans les calculs d''aire.

En revanche, **n''importe lequel des trois côtés peut servir de base** — à
condition de prendre la hauteur qui lui correspond. Les trois calculs donnent
le même résultat, ce qui est un bon moyen de vérifier.

### Pourquoi divise-t-on par deux ?

Parce qu''un triangle est la **moitié d''un rectangle**. Trace un rectangle, puis
l''une de ses diagonales : tu obtiens deux triangles rectangles identiques.
L''aire du rectangle est base × hauteur ; celle de chaque triangle en est la
moitié.

Et cela vaut aussi pour les triangles qui ne sont pas rectangles, par un
découpage un peu plus malin que tu verras plus tard.

### Le cas du triangle rectangle

> Dans un triangle rectangle, **les deux côtés de l''angle droit** sont l''un la
> base, l''autre la hauteur.

C''est pratique : pas besoin de tracer quoi que ce soit, les deux longueurs sont
déjà là.

> Triangle rectangle de côtés 3 cm et 4 cm autour de l''angle droit :
> A = (3 × 4) / 2 = **6 cm²**.

L''hypoténuse ne sert pas dans ce calcul. Les élèves qui la prennent comme base
se trompent, parce que la hauteur relative à l''hypoténuse est une autre
longueur, qu''on ne connaît pas.

### L''unité

Une aire est une **surface** : elle se mesure en **cm²**, **m²**. Si ta réponse
est en cm, tu as calculé un périmètre sans le vouloir.

---

### Exercice corrigé

*1. Un triangle a pour côtés 6 cm, 8 cm et 10 cm. Calcule son périmètre.*
*2. Ce triangle est rectangle (vérifie-le plus tard, en 4ème). Calcule son aire.*
*3. Un triangle a une base de 7 cm et une aire de 21 cm². Que vaut la hauteur
relative à cette base ?*

**Corrigé.**

**1.** P = 6 + 8 + 10 = **24 cm**.

**2.** Les deux côtés de l''angle droit sont 6 cm et 8 cm — l''hypoténuse est le
plus long, donc 10 cm, et elle ne sert pas ici.
A = (6 × 8) / 2 = 48 / 2 = **24 cm²**.
Remarque la coïncidence amusante : le périmètre vaut 24 cm et l''aire 24 cm².
Ce sont deux grandeurs différentes, et le fait qu''elles portent le même nombre
ne veut rien dire — leurs unités ne sont pas les mêmes.

**3.** On remonte la formule : A = (base × hauteur) / 2, donc
21 = (7 × h) / 2, donc 7 × h = 42, donc **h = 6 cm**.', NULL, 12),
    (v_chapitre_id, 'Simulation : la base et sa hauteur', 8, 'interactif', '{
  "widget": "aire-triangle",
  "consigne": "Un triangle dont tu choisis la base en cliquant sur un côté : la hauteur correspondante apparaît aussitôt, et le calcul se fait sous tes yeux. Tu essaies les trois côtés l''un après l''autre et tu constates que l''aire ne change pas — alors que la base et la hauteur, elles, changent à chaque fois. Si tu tentes d''associer une base avec la mauvaise hauteur, la simulation dessine le rectangle que ton calcul mesure vraiment, et tu vois qu''il ne correspond à rien. Un volet final déforme le triangle en gardant base et hauteur fixes : l''aire reste constante, ce qui surprend toujours."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 9, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "Quelle est la différence entre une hauteur et une médiane ?",
      "choix": [
        "Aucune",
        "La hauteur est perpendiculaire au côté opposé ; la médiane passe par son milieu",
        "La hauteur part d''un côté, la médiane d''un sommet",
        "La médiane est perpendiculaire"
      ],
      "bonne": 1,
      "explication": "Les deux partent d''un sommet, mais l''une est perpendiculaire et l''autre passe par le milieu. Elles ne se confondent que dans un triangle isocèle, depuis le sommet principal."
    },
    {
      "question": "Peut-on construire un triangle de côtés 7 cm, 3 cm et 3 cm ?",
      "choix": [
        "Oui",
        "Non : 3 + 3 = 6, et 6 est plus petit que 7",
        "Oui, mais il est très plat",
        "On ne peut pas savoir sans essayer"
      ],
      "bonne": 1,
      "explication": "Les deux arcs de compas, partant des extrémités du segment de 7 cm avec des écartements de 3 cm, resteraient trop courts pour se rencontrer."
    },
    {
      "question": "Combien mesurent les angles d''un triangle équilatéral ?",
      "choix": [
        "90° chacun",
        "60° chacun",
        "45° chacun",
        "Cela dépend de sa taille"
      ],
      "bonne": 1,
      "explication": "Les trois angles sont égaux et font ensemble 180°. Un équilatéral de 2 cm de côté et un de 200 m ont exactement les mêmes angles."
    },
    {
      "question": "Dans un triangle rectangle, quel côté est l''hypoténuse ?",
      "choix": [
        "Le plus court",
        "Celui qui est opposé à l''angle droit, et c''est le plus long",
        "N''importe lequel",
        "Celui qui est horizontal"
      ],
      "bonne": 1,
      "explication": "Dans tout triangle, au plus grand angle correspond le plus grand côté. L''angle droit étant le plus grand des trois, le côté qui lui fait face est le plus long."
    },
    {
      "question": "Pour calculer l''aire d''un triangle, quelle hauteur prend-on ?",
      "choix": [
        "La plus grande",
        "Celle qui correspond à la base choisie",
        "N''importe laquelle",
        "Toujours celle issue du sommet du haut"
      ],
      "bonne": 1,
      "explication": "La base et la hauteur vont ensemble. N''importe quel côté peut servir de base, à condition de prendre SA hauteur : les trois calculs donnent alors le même résultat."
    },
    {
      "question": "Triangle rectangle de côtés 3 cm et 4 cm autour de l''angle droit. Son aire ?",
      "choix": [
        "12 cm²",
        "6 cm²",
        "7 cm²",
        "10 cm²"
      ],
      "bonne": 1,
      "explication": "(3 × 4) / 2 = 6 cm². Les deux côtés de l''angle droit servent de base et de hauteur ; l''hypoténuse ne sert pas dans ce calcul."
    },
    {
      "question": "Pourquoi divise-t-on par deux dans la formule de l''aire ?",
      "choix": [
        "Par convention",
        "Parce qu''un triangle est la moitié d''un rectangle de même base et de même hauteur",
        "Parce qu''il y a deux dimensions",
        "Pour simplifier le calcul"
      ],
      "bonne": 1,
      "explication": "Trace un rectangle et l''une de ses diagonales : tu obtiens deux triangles identiques. L''aire de chacun est la moitié de celle du rectangle."
    },
    {
      "question": "Dans un triangle isocèle en A, l''angle en B vaut 50°. Que vaut l''angle en C ?",
      "choix": [
        "40°",
        "50°",
        "80°",
        "130°"
      ],
      "bonne": 1,
      "explication": "A est le sommet principal, donc [BC] est la base, et les deux angles à la base sont égaux. On pourrait même en déduire l''angle en A : 180 − 50 − 50 = 80°."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 8, Les triangles.';
END $m6$;
