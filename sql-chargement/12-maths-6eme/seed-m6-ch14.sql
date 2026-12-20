-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 14 : Le cylindre de révolution
-- Module 4 : Solides de l'espace — 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 14;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cylindre de révolution', 14, 'Module 4 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 14 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 14 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Décrire un cylindre de révolution', 1, 'texte', 'Après le pavé, le solide rond : la boîte de conserve, le seau, le tuyau.

### Comment on l''engendre

> Un **cylindre de révolution** est le solide obtenu en faisant **tourner un
> rectangle autour de l''un de ses côtés**.

Ce côté devient l''**axe de révolution**. D''où le nom : le rectangle fait une
révolution complète, et balaie le cylindre.

### Ses éléments

> **deux bases** : des disques parallèles et identiques, de rayon **r** ;
> une **surface latérale** courbe ;
> une **hauteur h** : la distance entre les centres des deux bases ;
> un **axe** : la droite qui joint ces deux centres.

Remarque qu''il n''a **ni sommet ni arête** au sens du pavé. Les deux cercles qui
bordent les bases ne sont pas des arêtes : ce sont des courbes.

### Le patron : la grande surprise

C''est ici que le chapitre devient intéressant.

> Le patron d''un cylindre est fait de **deux disques** de rayon r, et d''un
> **rectangle**.

Un rectangle, oui. Prends une étiquette de boîte de conserve et décolle-la :
c''est un rectangle parfait.

Et ses dimensions ?

> sa **largeur** est la hauteur **h** du cylindre ;
> sa **longueur** est le **périmètre du disque de base**, soit **2 × π × r**.

Autrement dit, le rectangle doit faire exactement le tour du disque. C''est de
là que viendra la formule de l''aire latérale.

### Construire le patron

> 1. Trace un rectangle de largeur h et de longueur 2 × π × r. Calcule cette
>    longueur avant de tracer.
> 2. Trace deux disques de rayon r, l''un contre le grand côté du haut, l''autre
>    contre celui du bas.

L''erreur classique est de tracer un rectangle de longueur égale au **diamètre**
au lieu du périmètre : le patron est alors bien trop court et l''étiquette ne
fait pas le tour.

---

### Exercice corrigé

*Un cylindre a un rayon de 3 cm et une hauteur de 10 cm. On prend π ≈ 3,14.*
*1. Quelles sont les dimensions du rectangle de son patron ?*
*2. Combien de disques faut-il tracer, et de quel rayon ?*
*3. Un élève trace un rectangle de 6 cm sur 10 cm. Quelle erreur a-t-il faite ?*

**Corrigé.**

**1.** La largeur du rectangle est la hauteur du cylindre : **10 cm**.
Sa longueur est le périmètre du disque de base :
2 × π × r = 2 × 3,14 × 3 = **18,84 cm**.
Le rectangle mesure donc **18,84 cm sur 10 cm**.

**2.** **Deux disques**, de rayon **3 cm** chacun — les deux bases.

**3.** Il a pris le **diamètre** (2 × 3 = 6 cm) au lieu du **périmètre**
(18,84 cm). Son rectangle est donc trois fois trop court : enroulé autour du
disque, il n''en ferait même pas le tiers du tour.
Le réflexe à prendre : la longueur du rectangle, c''est **le tour** du disque,
donc il y a un π dedans.', NULL, 12),
    (v_chapitre_id, 'Le cylindre, son patron, et les trois formules', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 300" width="580" height="300">
<rect width="580" height="300" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le cylindre : deux disques et un rectangle enroulé</text>

<ellipse cx="110" cy="66" rx="52" ry="18" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<path d="M 58 66 L 58 176" stroke="#2563eb" stroke-width="1.8" fill="none"/>
<path d="M 162 66 L 162 176" stroke="#2563eb" stroke-width="1.8" fill="none"/>
<path d="M 58 176 A 52 18 0 0 0 162 176" fill="none" stroke="#2563eb" stroke-width="1.8"/>
<path d="M 58 176 A 52 18 0 0 1 162 176" fill="none" stroke="#94a3b8" stroke-width="1" stroke-dasharray="4 3"/>
<line x1="110" y1="66" x2="110" y2="176" stroke="#b91c1c" stroke-width="1.2" stroke-dasharray="4 3"/>
<line x1="110" y1="66" x2="162" y2="66" stroke="#15803d" stroke-width="1.6"/>
<text x="136" y="60" font-size="9" font-weight="700" fill="#14532d">r</text>
<text x="118" y="126" font-size="9" font-weight="700" fill="#7f1d1d">h</text>
<text x="110" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#1e3a8a">le solide</text>

<circle cx="250" cy="76" r="26" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5"/>
<circle cx="250" cy="178" r="26" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5"/>
<rect x="296" y="76" width="180" height="102" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.5"/>
<text x="386" y="132" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">2 × π × r</text>
<text x="488" y="132" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">h</text>
<line x1="296" y1="192" x2="476" y2="192" stroke="#ca8a04" stroke-width="1"/>
<line x1="490" y1="76" x2="490" y2="178" stroke="#ca8a04" stroke-width="1"/>
<text x="360" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#78350f">le patron</text>
<text x="360" y="220" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">La longueur du rectangle est le TOUR du disque.</text>

<rect x="30" y="236" width="520" height="56" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#14532d">LES TROIS FORMULES</text>
<text x="44" y="272" font-size="9.5" fill="#166534">Aire latérale : A = 2 × π × r × h</text>
<text x="230" y="272" font-size="9.5" fill="#166534">Aire totale : + 2 × π × r × r</text>
<text x="420" y="272" font-size="9.5" fill="#166534">Volume : V = π × r × r × h</text>
<text x="44" y="286" font-size="8.5" font-style="italic" fill="#475569">Toutes les trois se déduisent du patron : l&apos;aire latérale est celle du rectangle, et le volume est l&apos;aire de la base par la hauteur.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : dérouler l''étiquette', 3, 'interactif', '{
  "widget": "patron-cylindre",
  "consigne": "Un cylindre dont tu règles le rayon et la hauteur, et un curseur qui déroule sa surface latérale comme on décolle une étiquette de boîte de conserve. Tu vois le rectangle apparaître, et sa longueur se mesurer exactement sur le tour du disque — le périmètre et le grand côté s''affichent côte à côte pour qu''on voie qu''ils sont égaux. Si tu construis un rectangle trop court, la simulation l''enroule quand même et te montre le trou qui reste. Un volet annexe fait tourner le rectangle autour de son côté pour engendrer le cylindre, à l''envers."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume du cylindre', 4, 'texte', 'Trois formules, et toutes les trois se lisent sur le patron.

### L''aire latérale

> **A_latérale = 2 × π × r × h**

C''est simplement l''aire du rectangle du patron : longueur × largeur, soit
(2 × π × r) × h.

Rien à apprendre par cœur, donc, si tu as compris le patron.

### L''aire totale

> **A_totale = 2 × π × r × h + 2 × π × r × r**

L''aire latérale, plus les **deux disques** de base. Chaque disque vaut π × r × r,
et il y en a deux.

### Le volume

> **V = π × r × r × h**

C''est **l''aire de la base multipliée par la hauteur**. La même idée que pour le
pavé droit, où l''on faisait (L × l) × h : l''aire du fond, multipliée par la
hauteur.

Cette règle vaut pour tous les solides droits : **volume = aire de la base ×
hauteur**. Retiens-la, elle te servira pour le prisme en 5ème.

### Choisir la bonne formule

Comme toujours, l''énoncé dit ce qu''il veut :

> **« Combien de peinture pour le tour ? »** → aire latérale, en m².
> **« Combien d''étiquette, de couvercle et de fond ? »** → aire totale, en m².
> **« Combien de litres ? »** → volume, en dm³ ou en litres.

### Le piège du diamètre

Comme pour le cercle, si l''énoncé donne le **diamètre**, il faut le diviser par
deux avant tout calcul. Un seau de 40 cm de diamètre a un rayon de 20 cm, et
c''est 20 qui entre dans les formules.

---

### Exercice corrigé

*Un seau cylindrique a un diamètre de 30 cm et une hauteur de 40 cm. On prend
π ≈ 3,14.*
*1. Quel est son volume en cm³ ?*
*2. Combien de litres contient-il ?*
*3. Quelle est l''aire de sa surface latérale ?*

**Corrigé.**

**1.** D''abord le rayon : r = 30 / 2 = 15 cm.
V = π × r × r × h = 3,14 × 15 × 15 × 40
V = 3,14 × 225 × 40 = 3,14 × 9 000 = **28 260 cm³**.

**2.** 1 L = 1 dm³ = 1 000 cm³.
28 260 ÷ 1 000 = **28,26 litres**.
Un seau de 28 litres : c''est plausible pour un seau de cette taille, ce qui est
un bon signe.

**3.** A_latérale = 2 × π × r × h = 2 × 3,14 × 15 × 40
A = 6,28 × 600 = **3 768 cm²**.

Remarque les trois unités : cm³ pour le volume, litres pour la capacité, cm²
pour l''aire. Une réponse dans la mauvaise unité est une réponse fausse.', NULL, 12),
    (v_chapitre_id, 'Simulation : le seau qui se remplit', 5, 'interactif', '{
  "widget": "volume-cylindre",
  "consigne": "Un cylindre dont tu règles le rayon et la hauteur, et de l''eau qui monte dedans pendant qu''un compteur affiche les litres. La simulation dessine à côté le disque de base pavé de petits carrés et montre que le volume n''est rien d''autre que cette aire répétée sur toute la hauteur. Un atelier de problèmes concrets suit — un fût, une citerne, un tuyau — et il commence toujours par te demander si l''énoncé donne le rayon ou le diamètre, parce que c''est là que se perdent la plupart des points."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 14', 6, 'quiz', '{
  "titre": "Quiz du chapitre 14",
  "questions": [
    {
      "question": "Quelle est la forme de la surface latérale d''un cylindre, une fois dépliée ?",
      "choix": [
        "Un disque",
        "Un rectangle",
        "Un triangle",
        "Un secteur de cercle"
      ],
      "bonne": 1,
      "explication": "Décolle l''étiquette d''une boîte de conserve : c''est un rectangle parfait. Le secteur de cercle, lui, est le patron latéral du cône, que tu verras en 4ème."
    },
    {
      "question": "Quelle est la longueur du rectangle dans le patron d''un cylindre ?",
      "choix": [
        "Le diamètre de la base",
        "Le périmètre de la base, soit 2 × π × r",
        "Le rayon",
        "La hauteur"
      ],
      "bonne": 1,
      "explication": "Le rectangle doit faire exactement le tour du disque. Prendre le diamètre donne un rectangle trois fois trop court."
    },
    {
      "question": "Volume d''un cylindre de rayon r et de hauteur h :",
      "choix": [
        "2 × π × r × h",
        "π × r × r × h",
        "π × r × h",
        "2 × π × r × r"
      ],
      "bonne": 1,
      "explication": "C''est l''aire de la base multipliée par la hauteur. La règle vaut pour tous les solides droits : volume = aire de la base × hauteur."
    },
    {
      "question": "Un seau a 30 cm de diamètre. Que vaut r dans les formules ?",
      "choix": [
        "30 cm",
        "15 cm",
        "60 cm",
        "3,14 cm"
      ],
      "bonne": 1,
      "explication": "Le rayon est la moitié du diamètre. Oublier de diviser est l''erreur qui coûte le plus de points dans tout ce chapitre."
    },
    {
      "question": "Comment un cylindre de révolution est-il engendré ?",
      "choix": [
        "En empilant des disques",
        "En faisant tourner un rectangle autour de l''un de ses côtés",
        "En pliant un rectangle",
        "En découpant un cône"
      ],
      "bonne": 1,
      "explication": "D''où le mot « révolution » : le rectangle fait un tour complet et balaie le solide. Le côté autour duquel il tourne devient l''axe."
    },
    {
      "question": "28 260 cm³, combien de litres ?",
      "choix": [
        "282,6 L",
        "28,26 L",
        "2 826 L",
        "2,826 L"
      ],
      "bonne": 1,
      "explication": "1 L = 1 dm³ = 1 000 cm³, donc on divise par 1 000. Et le bon sens confirme : 28 litres, c''est plausible pour un seau."
    },
    {
      "question": "Combien d''arêtes possède un cylindre ?",
      "choix": [
        "2",
        "Aucune : les cercles des bases sont des courbes, pas des arêtes",
        "12",
        "1"
      ],
      "bonne": 1,
      "explication": "Il n''a ni sommet ni arête au sens du pavé droit. C''est un solide rond, et son vocabulaire est différent."
    },
    {
      "question": "D''où vient la formule de l''aire latérale, 2 × π × r × h ?",
      "choix": [
        "Il faut l''apprendre par cœur",
        "C''est l''aire du rectangle du patron : sa longueur 2πr multipliée par sa largeur h",
        "C''est l''aire des deux disques",
        "C''est le volume divisé par r"
      ],
      "bonne": 1,
      "explication": "Les trois formules du cylindre se lisent sur le patron. Comprendre le patron dispense de les retenir."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 14, Le cylindre de révolution.';
END $m6$;
