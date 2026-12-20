-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 12 : Les parallélogrammes
-- Module 3 : Configurations et transformations élémentaires du plan — 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les parallélogrammes', 12, 'Module 3 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 12 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 12 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La famille des parallélogrammes', 1, 'texte', 'Quatre figures, et une seule famille. Comprendre comment elles s''emboîtent évite
d''apprendre quatre listes de propriétés.

### Le parallélogramme

> Un **parallélogramme** est un quadrilatère dont les **côtés opposés sont
> parallèles deux à deux**.

De cette seule définition découlent trois propriétés :

> ses **côtés opposés sont de même longueur** : AB = CD et AD = BC ;
> ses **diagonales se coupent en leur milieu** ;
> ses **angles opposés ont la même mesure**.

Et il possède un **centre de symétrie** : le point où ses diagonales se
croisent. C''est la figure du chapitre précédent.

### Le rectangle

> Un **rectangle** est un parallélogramme qui a **quatre angles droits**.

Il garde donc tout ce qu''a le parallélogramme, et il ajoute :

> ses **diagonales sont de même longueur**.

### Le losange

> Un **losange** est un parallélogramme qui a **quatre côtés de même longueur**.

Il garde tout, et il ajoute :

> ses **diagonales sont perpendiculaires**.

### Le carré

> Un **carré** est à la fois un rectangle **et** un losange.

Donc : quatre angles droits, quatre côtés égaux, et des diagonales qui sont à
la fois de même longueur **et** perpendiculaires, et qui se coupent en leur
milieu.

Le carré est le plus riche de la famille. Tout ce qui est vrai pour les trois
autres est vrai pour lui.

### Les diagonales racontent tout

Voilà le tableau à retenir, parce qu''il permet de reconnaître une figure sans
mesurer un seul côté.

> **se coupent en leur milieu** → parallélogramme
> **+ même longueur** → rectangle
> **+ perpendiculaires** → losange
> **+ les deux** → carré

C''est la méthode la plus rapide pour identifier un quadrilatère sur une figure,
et celle qu''on attend dans les démonstrations.

### Construire le quatrième sommet

On connaît A, B et C, et on veut D tel que ABCD soit un parallélogramme. Deux
méthodes :

> **Au compas** : pointe en C, écartement AB ; pointe en A, écartement BC. Les
> arcs se coupent en D.
> **Par le milieu** : on trace [AC], on en prend le milieu O, et D est le
> symétrique de B par rapport à O.

La seconde est plus élégante, et elle réutilise la symétrie centrale.

Attention à l''ordre des lettres : dans ABCD, les côtés sont [AB], [BC], [CD] et
[DA]. Les diagonales sont [AC] et [BD]. Si tu places D au mauvais endroit, tu
obtiens un quadrilatère croisé.

---

### Exercice corrigé

*1. Un quadrilatère a ses diagonales qui se coupent en leur milieu et sont
perpendiculaires. Qu''est-ce que c''est ?*
*2. Un losange peut-il avoir un angle droit ? Si oui, comment l''appelle-t-on ?*
*3. Dans un parallélogramme ABCD, l''angle en A mesure 65°. Que vaut l''angle
en C ? Et celui en B ?*

**Corrigé.**

**1.** « Se coupent en leur milieu » donne le parallélogramme.
« Perpendiculaires » ajoute le losange.
C''est donc un **losange**. Et si elles étaient en plus de même longueur, ce
serait un carré.

**2.** **Oui.** Un losange avec un angle droit a forcément ses quatre angles
droits — car les angles opposés sont égaux et les angles consécutifs sont
supplémentaires. C''est donc un **carré** : à la fois losange et rectangle.

**3.** L''angle en **C** est opposé à celui en A, donc il vaut **65°**.
Les angles **consécutifs** d''un parallélogramme sont supplémentaires — ils font
180° ensemble, car les côtés sont parallèles. Donc l''angle en **B** vaut
180 − 65 = **115°**. Et celui en D vaut également 115°.
Vérification : 65 + 115 + 65 + 115 = 360°, ce qui est bien la somme des angles
d''un quadrilatère.', NULL, 12),
    (v_chapitre_id, 'Les quatre quadrilatères, leurs diagonales et leurs formules', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La famille des parallélogrammes</text>

<g stroke-width="1.8">
<polygon points="50,100 160,100 130,46 20,46" fill="#eff6ff" stroke="#2563eb"/>
<polygon points="200,100 310,100 310,46 200,46" fill="#f0fdf4" stroke="#15803d"/>
<polygon points="390,73 425,40 460,73 425,106" fill="#fef3c7" stroke="#ca8a04"/>
<polygon points="500,100 560,100 560,40 500,40" fill="#fae8ff" stroke="#7c3aed"/>
</g>
<text x="90" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">parallélogramme</text>
<text x="255" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">rectangle</text>
<text x="425" y="124" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">losange</text>
<text x="530" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#5b21b6">carré</text>

<text x="90" y="136" text-anchor="middle" font-size="8" fill="#64748b">côtés opposés parallèles</text>
<text x="255" y="136" text-anchor="middle" font-size="8" fill="#64748b">+ 4 angles droits</text>
<text x="425" y="140" text-anchor="middle" font-size="8" fill="#64748b">+ 4 côtés égaux</text>
<text x="530" y="136" text-anchor="middle" font-size="8" fill="#64748b">les deux à la fois</text>

<path d="M 160 148 L 255 148 L 255 160" fill="none" stroke="#94a3b8" stroke-width="1"/>
<path d="M 425 148 L 530 148 L 530 160" fill="none" stroke="#94a3b8" stroke-width="1"/>
<path d="M 255 160 L 530 160" fill="none" stroke="#94a3b8" stroke-width="1"/>

<rect x="30" y="172" width="520" height="70" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="44" y="190" font-size="10" font-weight="700" fill="#0f172a">LES DIAGONALES RACONTENT TOUT</text>
<text x="44" y="208" font-size="9" fill="#334155">parallélogramme : elles se coupent en leur MILIEU</text>
<text x="300" y="208" font-size="9" fill="#334155">rectangle : en plus, elles sont de MÊME LONGUEUR</text>
<text x="44" y="224" font-size="9" fill="#334155">losange : en plus, elles sont PERPENDICULAIRES</text>
<text x="300" y="224" font-size="9" fill="#334155">carré : milieu, même longueur ET perpendiculaires</text>
<text x="44" y="238" font-size="8.5" font-style="italic" fill="#64748b">Pour reconnaître un quadrilatère, regarde d&apos;abord ses diagonales : elles suffisent presque toujours.</text>

<rect x="30" y="254" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="272" font-size="10" font-weight="700" fill="#14532d">PÉRIMÈTRES ET AIRES</text>
<text x="44" y="290" font-size="9" fill="#166534">parallélogramme : P = 2(a + b)   ·   A = base × hauteur</text>
<text x="310" y="290" font-size="9" fill="#166534">rectangle : P = 2(L + l)   ·   A = L × l</text>
<text x="44" y="306" font-size="9" fill="#166534">losange : P = 4c   ·   A = (D × d) / 2</text>
<text x="310" y="306" font-size="9" fill="#166534">carré : P = 4c   ·   A = c × c</text>
<text x="44" y="318" font-size="8" font-style="italic" fill="#475569">Pour le parallélogramme, la hauteur n&apos;est pas le côté : c&apos;est la distance entre les deux bases.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : la famille des quadrilatères', 3, 'interactif', '{
  "widget": "famille-parallelogrammes",
  "consigne": "Un quadrilatère dont tu déplaces les quatre sommets. La simulation surveille en direct les côtés, les angles et surtout les diagonales, et affiche le nom de la figure dès qu''elle en mérite un — parallélogramme, puis rectangle, puis carré quand tu continues à l''ajuster. Un panneau montre les trois tests des diagonales qui s''allument un à un : milieu, même longueur, perpendiculaires. Un second atelier te donne trois sommets et te fait placer le quatrième, par le compas ou par la symétrie centrale, au choix."
}', NULL, 10),
    (v_chapitre_id, 'Périmètres et aires des quadrilatères', 4, 'texte', 'Quatre figures, quatre couples de formules. La difficulté n''est pas de les
retenir, mais de ne pas confondre la **hauteur** avec un **côté**.

### Le parallélogramme

> **P = 2 × (a + b)** où a et b sont deux côtés consécutifs
> **A = base × hauteur**

Et voici le point délicat : la **hauteur** d''un parallélogramme n''est **pas**
le côté oblique. C''est la **distance entre la base et le côté opposé**,
mesurée perpendiculairement.

Si tu prends le côté oblique comme hauteur, tu trouves une aire trop grande.
C''est l''erreur n° 1 du chapitre.

### Le rectangle

> **P = 2 × (L + l)**
> **A = L × l**

Ici, pas de piège : la hauteur **est** un côté, puisque les angles sont droits.

### Le losange

> **P = 4 × c**
> **A = (D × d) / 2** où D et d sont les deux diagonales

La formule avec les diagonales est la plus commode. Mais puisqu''un losange est
un parallélogramme, la formule base × hauteur marche aussi — à condition
d''avoir la hauteur, ce qui est rarement le cas.

### Le carré

> **P = 4 × c**
> **A = c × c**

### Comment choisir sa formule

Regarde **ce que l''énoncé te donne**.

> Deux diagonales ? → formule du losange.
> Une base et une hauteur ? → base × hauteur.
> Longueur et largeur ? → rectangle.

Et vérifie toujours l''unité : une aire est en cm², un périmètre en cm.

---

### Exercice corrigé

*1. Un parallélogramme a une base de 8 cm, un côté oblique de 5 cm et une
hauteur de 4 cm. Calcule son périmètre et son aire.*
*2. Un losange a des diagonales de 6 cm et 8 cm. Quelle est son aire ?*
*3. Un carré et un rectangle ont le même périmètre, 24 cm. Le rectangle mesure
8 cm de long. Lequel a la plus grande aire ?*

**Corrigé.**

**1.** *Périmètre* : les côtés consécutifs sont 8 cm et 5 cm.
P = 2 × (8 + 5) = 2 × 13 = **26 cm**.
*Aire* : A = base × hauteur = 8 × 4 = **32 cm²**.
L''erreur à éviter était de calculer 8 × 5 = 40 cm², en prenant le côté oblique
pour la hauteur. Remarque que 5 cm, c''est plus que 4 cm : le côté oblique est
toujours plus long que la hauteur, sauf dans un rectangle où ils sont égaux.

**2.** A = (D × d) / 2 = (8 × 6) / 2 = 48 / 2 = **24 cm²**.

**3.** *Le carré* : P = 4c = 24, donc c = 6 cm, et A = 6 × 6 = **36 cm²**.
*Le rectangle* : P = 2 × (L + l) = 24, donc L + l = 12. Avec L = 8, on a
l = 4 cm, et A = 8 × 4 = **32 cm²**.
C''est donc le **carré** qui a la plus grande aire.

Ce résultat est général et vaut la peine d''être retenu : **à périmètre égal,
c''est le carré qui enferme la plus grande surface** parmi tous les rectangles.
C''est pour cela qu''un éleveur qui a cent mètres de grillage a intérêt à faire
un enclos carré.', NULL, 12),
    (v_chapitre_id, 'Simulation : la hauteur n''est pas le côté', 5, 'interactif', '{
  "widget": "aires-quadrilateres",
  "consigne": "Un parallélogramme que tu déformes en poussant son sommet : la base ne bouge pas, la hauteur non plus, et l''aire reste constante pendant que le côté oblique s''allonge. C''est la manipulation qui règle définitivement la confusion entre hauteur et côté. La simulation montre à côté le rectangle de même aire, obtenu en découpant un triangle et en le reportant de l''autre côté. Un atelier de problèmes te fait ensuite choisir la bonne formule selon les données, et vérifie l''unité de ta réponse avant le calcul."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 12', 6, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Les diagonales d''un quadrilatère se coupent en leur milieu et sont perpendiculaires. C''est :",
      "choix": [
        "Un rectangle",
        "Un losange",
        "Un trapèze",
        "Un carré forcément"
      ],
      "bonne": 1,
      "explication": "« Milieu » donne le parallélogramme, « perpendiculaires » ajoute le losange. Il faudrait qu''elles soient en plus de même longueur pour avoir un carré."
    },
    {
      "question": "Quelle est l''aire d''un parallélogramme de base 8 cm, côté oblique 5 cm et hauteur 4 cm ?",
      "choix": [
        "40 cm²",
        "32 cm²",
        "20 cm²",
        "26 cm²"
      ],
      "bonne": 1,
      "explication": "A = base × hauteur = 8 × 4. Prendre le côté oblique (5 cm) pour la hauteur donnerait 40 cm², et c''est l''erreur n° 1 du chapitre."
    },
    {
      "question": "Aire d''un losange de diagonales 6 cm et 8 cm :",
      "choix": [
        "48 cm²",
        "24 cm²",
        "14 cm²",
        "28 cm²"
      ],
      "bonne": 1,
      "explication": "A = (D × d) / 2 = 48 / 2 = 24 cm². C''est la formule la plus commode, car on connaît rarement la hauteur d''un losange."
    },
    {
      "question": "Un losange ayant un angle droit est :",
      "choix": [
        "Impossible",
        "Un carré",
        "Un rectangle non carré",
        "Un trapèze"
      ],
      "bonne": 1,
      "explication": "Un angle droit entraîne les quatre, puisque les angles opposés sont égaux et les consécutifs supplémentaires. Losange plus rectangle égale carré."
    },
    {
      "question": "Dans un parallélogramme, l''angle en A vaut 65°. Que vaut l''angle en B ?",
      "choix": [
        "65°",
        "115°",
        "25°",
        "90°"
      ],
      "bonne": 1,
      "explication": "Les angles consécutifs sont supplémentaires : 180 − 65 = 115°. Ce sont les angles OPPOSÉS qui sont égaux — celui en C vaut donc 65°."
    },
    {
      "question": "À périmètre égal, quel rectangle enferme la plus grande aire ?",
      "choix": [
        "Le plus allongé",
        "Le carré",
        "Cela ne dépend pas de la forme",
        "Le plus plat"
      ],
      "bonne": 1,
      "explication": "Avec 24 cm de périmètre : le carré de 6 cm de côté fait 36 cm², le rectangle 8 × 4 n''en fait que 32. Un éleveur avec cent mètres de grillage a intérêt à faire un enclos carré."
    },
    {
      "question": "Quel quadrilatère a un centre de symétrie mais aucun axe ?",
      "choix": [
        "Le carré",
        "Le parallélogramme quelconque",
        "Le losange",
        "Le rectangle"
      ],
      "bonne": 1,
      "explication": "Le croisement de ses diagonales est bien un centre, mais aucun pliage ne superpose ses deux moitiés. Avoir un centre et avoir un axe sont deux choses distinctes."
    },
    {
      "question": "Pour reconnaître rapidement un quadrilatère, que regarde-t-on en premier ?",
      "choix": [
        "La longueur des côtés",
        "Les diagonales : milieu, longueur, perpendicularité",
        "Les angles un par un",
        "Son aire"
      ],
      "bonne": 1,
      "explication": "Trois tests sur les diagonales suffisent à distinguer les quatre figures, et c''est ce qu''on attend dans les démonstrations."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 12, Les parallélogrammes.';
END $m6$;
