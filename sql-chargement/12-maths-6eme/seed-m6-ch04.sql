-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 4 : Les segments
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
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les segments', 4, 'Module 3 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 4 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 4 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Mesurer et comparer des segments', 1, 'texte', 'Tu sais depuis le chapitre 2 ce qu''est un segment et comment on le note.
Occupons-nous maintenant de sa **longueur**.

### Longueur et distance

> La **longueur** du segment [AB] est la distance entre A et B. On la note
> **AB**, sans crochets, et c''est un **nombre**.

Rappelle-toi la différence : [AB] est un ensemble de points, AB est un nombre
de centimètres.

### Les conversions

Elles tombent à tous les devoirs, et elles se règlent avec le tableau des
longueurs :

> **km — hm — dam — m — dm — cm — mm**

Chaque case vaut dix fois la suivante. Donc :

> 1 km = 10 hm = 100 dam = 1 000 m = 10 000 dm = 100 000 cm = 1 000 000 mm

Pour convertir, compte les sauts de case et déplace la virgule d''autant de
rangs. De m vers cm, il y a deux sauts vers la droite : 3,5 m = 350 cm.

Et vérifie toujours par le bon sens : un mètre fait beaucoup de centimètres,
donc le nombre doit grandir.

### Comparer deux segments au compas

Pour savoir lequel de [AB] et [CD] est le plus long, tu n''as pas besoin de
règle graduée.

> Pointe du compas en A, mine en B : tu as « pris » la longueur AB.
> Reporte-la en partant de C : si la mine tombe avant D, alors AB < CD ; si elle
> tombe après, AB > CD ; si elle tombe sur D, les segments sont **superposables**.

> Deux segments [AB] et [EF] sont **superposables** si et seulement si AB = EF.

C''est un geste qu''on sous-estime et qui sert partout : le compas ne mesure pas,
il **reporte**. C''est beaucoup plus précis qu''une règle.

### Un point sur un segment

> Si un point M appartient au segment [AB], alors **MA + MB = AB**.

Et la réciproque est vraie aussi : si MA + MB = AB, alors M est sur [AB]. Cela
sert à démontrer qu''un point est bien entre deux autres.

Attention : si M n''est pas sur le segment, alors MA + MB **est plus grand** que
AB. Tu le vérifieras au chapitre sur les triangles, sous le nom d''inégalité
triangulaire.

---

### Exercice corrigé

*1. Convertis : 3,5 m en cm ; 420 mm en m ; 0,04 km en dm.*
*2. Sur un segment [AB] de 12 cm, un point M vérifie MA = 5 cm. Que vaut MB ?*
*3. Un point N vérifie NA = 7 cm et NB = 8 cm, avec AB = 12 cm. N est-il sur
[AB] ?*

**Corrigé.**

**1.** De m à cm : deux sauts à droite. **3,5 m = 350 cm.**
De mm à m : trois sauts à gauche. **420 mm = 0,42 m.**
De km à dm : quatre sauts à droite. **0,04 km = 400 dm.** Vérifie : 0,04 km =
40 m, et 40 m = 400 dm. C''est bien cela.

**2.** M est sur [AB], donc MA + MB = AB.
5 + MB = 12, donc **MB = 7 cm**.

**3.** Si N était sur [AB], on aurait NA + NB = AB, c''est-à-dire 7 + 8 = 12.
Or 7 + 8 = 15, et 15 ≠ 12.
Donc **N n''est pas sur le segment [AB]**. Il est ailleurs dans le plan, et la
somme de ses distances aux deux extrémités dépasse la longueur du segment.', NULL, 12),
    (v_chapitre_id, 'Simulation : comparer au compas', 2, 'interactif', '{
  "widget": "comparer-segments-compas",
  "consigne": "Deux segments de longueurs différentes, et un compas que tu manipules : tu poses la pointe, tu écartes jusqu''à la seconde extrémité, puis tu reportes ailleurs. La simulation montre l''écartement conservé pendant le déplacement, et te fait conclure : plus court, plus long, superposable. Un second atelier fait l''inverse — on te donne une longueur à reporter trois fois bout à bout, pour construire un segment triple sans jamais mesurer."
}', NULL, 10),
    (v_chapitre_id, 'Le milieu d''un segment', 3, 'texte', 'Le milieu est le point qui coupe un segment en deux parts égales. Simple — à
condition de retenir qu''il y a **deux conditions**, et non une seule.

### La définition complète

> **I est le milieu de [AB]** si et seulement si :
> **I appartient à [AB]**, et **IA = IB**.

Les deux conditions comptent. Un point peut être à égale distance de A et de B
sans être le milieu : tous les points de la médiatrice le sont, et ils ne sont
pas sur le segment. Nous y venons dans la leçon suivante.

Et une conséquence qui sert tout le temps :

> **IA = IB = AB / 2**

### Construire le milieu

**À la règle graduée** : tu mesures AB, tu divises par deux, tu reportes cette
longueur depuis A.

> Si AB = 9 cm, le milieu est à 4,5 cm de A.

**Au compas** : tu construis la médiatrice (leçon suivante), et le point où
elle coupe le segment est le milieu. C''est plus long, mais c''est plus précis,
et cela ne demande aucune division.

### Pourquoi « le » milieu et non « un » milieu

Parce qu''il n''y en a qu''un. Si deux points I et J vérifiaient les deux
conditions, ils seraient à la même distance de A sur le même segment, donc
confondus. On dit que le milieu est **unique**, et c''est pour cela qu''on écrit
*le* milieu.

### Un usage immédiat

Le milieu sert à caractériser bien des figures que tu verras cette année :

> le **centre d''un cercle** est le milieu de chacun de ses diamètres ;
> le **centre de symétrie** d''une figure est le milieu de chaque segment
> joignant un point à son symétrique ;
> les **diagonales d''un parallélogramme** se coupent en leur milieu.

Chaque fois, c''est la même définition qui revient.

---

### Exercice corrigé

*1. [AB] mesure 13 cm. I est le milieu de [AB]. Que vaut IA ?*
*2. K est le milieu de [MN] et KM = 3,7 cm. Que vaut MN ?*
*3. Sur une droite, A, I et B sont placés dans cet ordre avec AI = 4 cm et
IB = 4 cm. Peut-on affirmer que I est le milieu de [AB] ? Et si l''ordre était
A, B, I ?*

**Corrigé.**

**1.** IA = AB / 2 = 13 / 2 = **6,5 cm**. Remarque que la réponse n''est pas un
entier, et c''est normal : il n''y a aucune raison pour qu''un milieu tombe sur
un nombre rond.

**2.** KM est la moitié de MN, donc MN = 2 × KM = 2 × 3,7 = **7,4 cm**.

**3.** *Premier cas* : les points sont dans l''ordre A, I, B, donc I appartient
bien à [AB] ; et AI = IB. Les deux conditions sont remplies : **oui, I est le
milieu**.

*Second cas* : si l''ordre est A, B, I, alors I n''est pas entre A et B, donc
**I n''appartient pas à [AB]**. La première condition tombe, et I n''est pas le
milieu — même si les deux distances étaient égales. D''ailleurs elles ne le
seraient pas : vérifie avec AI + IB.', NULL, 12),
    (v_chapitre_id, 'Simulation : où est le milieu ?', 4, 'interactif', '{
  "widget": "milieu-segment",
  "consigne": "Un segment et un point que tu déplaces le long d''une droite. Deux compteurs affichent IA et IB en temps réel, et un voyant ne s''allume que lorsque les DEUX conditions sont réunies : le point sur le segment, et les deux distances égales. Tu peux sortir le point du segment et voir le voyant rester éteint alors que les distances se rapprochent — c''est tout l''intérêt de la manipulation. Six segments, dont deux où le milieu ne tombe pas sur une graduation entière."
}', NULL, 10),
    (v_chapitre_id, 'La médiatrice d''un segment', 5, 'texte', 'Nous terminons par un objet que tu utiliseras pendant six ans : la
**médiatrice**.

### La définition

> La **médiatrice** d''un segment [AB] est la **droite** qui passe par le milieu
> de [AB] et qui est **perpendiculaire** à (AB).

Deux conditions, là encore : passer par le milieu, et être perpendiculaire.

Et une différence capitale avec le milieu :

> le **milieu** est un **point** ;
> la **médiatrice** est une **droite**.

Confondre les deux est l''erreur la plus fréquente du chapitre. Si on te demande
la médiatrice et que tu donnes un point, la réponse est fausse quand bien même
le point serait juste.

### La propriété, dans les deux sens

C''est elle qui rend la médiatrice si utile.

> **Sens direct.** Si M appartient à la médiatrice de [AB], alors **MA = MB**.
>
> **Sens réciproque.** Si **MA = MB**, alors M appartient à la médiatrice de
> [AB].

Autrement dit, la médiatrice est **l''ensemble de tous les points situés à égale
distance de A et de B**. Pas un de plus, pas un de moins.

On se sert du premier sens pour **calculer** une longueur, et du second pour
**démontrer** qu''un point est sur la médiatrice.

### La construction au compas

Trois gestes, et aucune mesure.

> 1. Pointe du compas en A, écartement **plus grand que la moitié de AB**.
>    Trace deux arcs, un de chaque côté du segment.
> 2. **Sans changer l''écartement**, pointe en B. Trace deux arcs qui coupent les
>    premiers en deux points.
> 3. Trace la droite qui joint ces deux points : c''est la médiatrice.

Si l''écartement est trop petit, les arcs ne se croisent pas : c''est le seul
incident possible, et il se répare en écartant davantage.

Pourquoi cela marche ? Parce que les deux points d''intersection sont, par
construction, à égale distance de A et de B. Ils sont donc sur la médiatrice,
d''après le sens réciproque de la propriété. Et deux points suffisent à tracer
une droite.

### À quoi cela sert, concrètement

> Trouver un point à égale distance de deux villages pour y creuser un puits.
> Construire le centre du cercle qui passe par trois points.
> Démontrer qu''un triangle est isocèle.

Tu feras les trois cette année ou la prochaine.

---

### Exercice corrigé

*1. (d) est la médiatrice de [AB]. Le point M est sur (d) et MA = 6 cm. Que
vaut MB ?*
*2. On sait que PA = PB = 5 cm. Que peut-on en déduire sur P ?*
*3. Pourquoi faut-il, au compas, un écartement plus grand que la moitié de AB ?*

**Corrigé.**

**1.** M est sur la médiatrice de [AB], donc d''après le sens direct de la
propriété, **MA = MB**. Donc **MB = 6 cm**.

**2.** PA = PB signifie que P est à égale distance de A et de B. D''après le sens
réciproque, **P appartient à la médiatrice de [AB]**.
Attention à ne pas conclure que P est le milieu : on n''a aucune raison de
penser que P est sur le segment. Il est quelque part sur la médiatrice, et
c''est tout ce qu''on peut dire.

**3.** Parce qu''avec un écartement inférieur à la moitié de AB, les deux arcs
tracés depuis A et les deux arcs tracés depuis B **ne se rencontrent pas** :
ils restent chacun de leur côté, trop courts pour se croiser. Il n''y a alors
aucun point d''intersection, donc aucune droite à tracer.', NULL, 12),
    (v_chapitre_id, 'Le milieu, la médiatrice, et la construction au compas', 6, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Milieu et médiatrice : deux objets à ne pas confondre</text>

<rect x="30" y="38" width="250" height="138" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="56" font-size="11" font-weight="700" fill="#1e3a8a">LE MILIEU : un POINT</text>
<line x1="60" y1="96" x2="250" y2="96" stroke="#334155" stroke-width="2.4"/>
<circle cx="60" cy="96" r="4" fill="#0f172a"/>
<circle cx="250" cy="96" r="4" fill="#0f172a"/>
<circle cx="155" cy="96" r="4.5" fill="#2563eb"/>
<text x="56" y="86" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="246" y="86" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="151" y="86" font-size="10" font-weight="700" fill="#1e3a8a">I</text>
<line x1="60" y1="110" x2="155" y2="110" stroke="#2563eb" stroke-width="1"/>
<line x1="155" y1="110" x2="250" y2="110" stroke="#2563eb" stroke-width="1"/>
<text x="107" y="124" text-anchor="middle" font-size="9" fill="#1e40af">IA</text>
<text x="202" y="124" text-anchor="middle" font-size="9" fill="#1e40af">IB</text>
<text x="44" y="146" font-size="9.5" fill="#1e40af">I ∈ [AB] et IA = IB = AB / 2</text>
<text x="44" y="164" font-size="9" font-style="italic" fill="#475569">Les deux conditions comptent : un point peut être</text>
<text x="44" y="174" font-size="9" font-style="italic" fill="#475569">à égale distance de A et B sans être sur [AB].</text>

<rect x="296" y="38" width="254" height="138" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="56" font-size="11" font-weight="700" fill="#14532d">LA MÉDIATRICE : une DROITE</text>
<line x1="330" y1="120" x2="520" y2="120" stroke="#334155" stroke-width="2.4"/>
<circle cx="330" cy="120" r="4" fill="#0f172a"/>
<circle cx="520" cy="120" r="4" fill="#0f172a"/>
<circle cx="425" cy="120" r="4" fill="#15803d"/>
<line x1="425" y1="70" x2="425" y2="168" stroke="#15803d" stroke-width="2"/>
<rect x="425" y="110" width="10" height="10" fill="none" stroke="#b91c1c" stroke-width="1.3"/>
<text x="326" y="110" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="516" y="110" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="434" y="80" font-size="10" font-weight="700" fill="#14532d">(d)</text>
<circle cx="425" cy="78" r="3.5" fill="#15803d"/>
<text x="400" y="74" font-size="9" fill="#166534">M</text>
<line x1="330" y1="120" x2="425" y2="78" stroke="#15803d" stroke-width="0.9" stroke-dasharray="3 2"/>
<line x1="520" y1="120" x2="425" y2="78" stroke="#15803d" stroke-width="0.9" stroke-dasharray="3 2"/>
<text x="310" y="162" font-size="9.5" fill="#166534">(d) ⊥ (AB) et (d) passe par le milieu</text>
<text x="310" y="174" font-size="9" font-style="italic" fill="#475569">Tout point M de (d) vérifie MA = MB.</text>

<rect x="30" y="190" width="520" height="62" rx="6" fill="#1e293b"/>
<text x="290" y="208" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">LA MÉDIATRICE AU COMPAS, EN TROIS GESTES</text>
<text x="48" y="228" font-size="9" fill="#cbd5e1">1. Pointe en A, un écartement plus grand que la moitié de AB : deux arcs.</text>
<text x="48" y="242" font-size="9" fill="#cbd5e1">2. Même écartement, pointe en B : deux arcs qui coupent les premiers en deux points.</text>
<text x="310" y="228" font-size="9" fill="#cbd5e1">3. La droite qui joint ces deux points est la médiatrice.</text>
<text x="310" y="242" font-size="8.5" font-style="italic" fill="#94a3b8">Si l&apos;écartement est trop petit, les arcs ne se croisent pas.</text>

<rect x="30" y="264" width="520" height="62" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="44" y="282" font-size="10" font-weight="700" fill="#78350f">LA PROPRIÉTÉ, DANS LES DEUX SENS</text>
<text x="44" y="300" font-size="9.5" fill="#92400e">Si M est sur la médiatrice de [AB], alors MA = MB.</text>
<text x="44" y="316" font-size="9.5" fill="#92400e">Et si MA = MB, alors M est sur la médiatrice de [AB].</text>
<text x="330" y="308" font-size="8.5" font-style="italic" fill="#475569">On s&apos;en sert dans un sens pour calculer,</text>
<text x="330" y="320" font-size="8.5" font-style="italic" fill="#475569">dans l&apos;autre pour démontrer.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : la médiatrice au compas', 7, 'interactif', '{
  "widget": "mediatrice-equidistance",
  "consigne": "Tu construis la médiatrice geste par geste : écartement du compas, arcs depuis A, arcs depuis B, puis la droite. La simulation te laisse choisir un écartement trop petit pour que tu voies les arcs se manquer, et comprennes la condition au lieu de l''apprendre. Une fois la droite tracée, tu promènes un point M dessus : deux compteurs affichent MA et MB, et ils restent égaux où que tu ailles. Un dernier volet pose la question dans l''autre sens — on te donne des points et leurs distances, et tu dis lesquels sont sur la médiatrice."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 8, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "La médiatrice d''un segment, c''est :",
      "choix": [
        "Un point",
        "Une droite",
        "Un segment",
        "Une longueur"
      ],
      "bonne": 1,
      "explication": "C''est l''erreur la plus fréquente du chapitre : le milieu est un POINT, la médiatrice est une DROITE. Donner un point quand on demande la médiatrice est faux, même si le point est juste."
    },
    {
      "question": "Quelles sont les DEUX conditions pour que I soit le milieu de [AB] ?",
      "choix": [
        "IA = IB seulement",
        "I appartient à [AB] ET IA = IB",
        "I est sur (AB) seulement",
        "IA + IB = AB seulement"
      ],
      "bonne": 1,
      "explication": "Tous les points de la médiatrice vérifient IA = IB sans être le milieu, parce qu''ils ne sont pas sur le segment. Les deux conditions comptent."
    },
    {
      "question": "M est sur la médiatrice de [AB] et MA = 6 cm. Que vaut MB ?",
      "choix": [
        "3 cm",
        "6 cm",
        "12 cm",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "La médiatrice est l''ensemble des points à égale distance des deux extrémités. Où que soit M sur cette droite, MA = MB."
    },
    {
      "question": "On sait que PA = PB. Que peut-on en déduire ?",
      "choix": [
        "P est le milieu de [AB]",
        "P appartient à la médiatrice de [AB]",
        "P appartient au segment [AB]",
        "Rien du tout"
      ],
      "bonne": 1,
      "explication": "C''est le sens réciproque de la propriété. Conclure que P est le milieu serait aller trop loin : rien ne dit que P est sur le segment."
    },
    {
      "question": "Au compas, pourquoi l''écartement doit-il dépasser la moitié de AB ?",
      "choix": [
        "Pour que le tracé soit plus beau",
        "Sinon les arcs tracés depuis A et depuis B ne se croisent pas",
        "Pour respecter l''échelle",
        "Ce n''est pas obligatoire"
      ],
      "bonne": 1,
      "explication": "Avec un écartement trop petit, les arcs restent chacun de leur côté. Sans point d''intersection, il n''y a aucune droite à tracer."
    },
    {
      "question": "M appartient à [AB]. Quelle égalité est toujours vraie ?",
      "choix": [
        "MA = MB",
        "MA + MB = AB",
        "MA − MB = AB",
        "MA × MB = AB"
      ],
      "bonne": 1,
      "explication": "Et la réciproque est vraie aussi : si MA + MB = AB, alors M est sur le segment. Si M est ailleurs, la somme dépasse AB."
    },
    {
      "question": "3,5 m, combien de centimètres ?",
      "choix": [
        "35 cm",
        "350 cm",
        "3 500 cm",
        "0,035 cm"
      ],
      "bonne": 1,
      "explication": "De m à cm, il y a deux sauts de case vers la droite. Et le bon sens confirme : un mètre fait beaucoup de centimètres, donc le nombre doit grandir."
    },
    {
      "question": "Que signifie « deux segments superposables » ?",
      "choix": [
        "Ils sont parallèles",
        "Ils ont la même longueur",
        "Ils ont le même milieu",
        "Ils se coupent"
      ],
      "bonne": 1,
      "explication": "[AB] et [EF] sont superposables si et seulement si AB = EF. C''est ce qu''on vérifie au compas, sans jamais mesurer : le compas ne mesure pas, il reporte."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 4, Les segments.';
END $m6$;
