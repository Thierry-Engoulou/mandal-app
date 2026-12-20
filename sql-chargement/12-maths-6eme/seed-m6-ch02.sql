-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 2 : Les droites du plan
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
  WHERE programme_id = v_programme_id AND ordre = 2;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les droites du plan', 2, 'Module 3 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 2 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 2 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La droite, la demi-droite et le segment', 1, 'texte', 'Nous passons à la géométrie, et nous commençons par l''objet le plus simple de
tous : **la droite**. Simple à dessiner, mais avec un vocabulaire qu''il faut
tenir exactement, sous peine de perdre des points pendant six ans.

### Ce qu''est une droite

Une droite est une ligne **parfaitement rectiligne et illimitée des deux
côtés**. Sur ta feuille tu n''en dessines qu''un morceau, forcément — mais tu
dois l''imaginer qui continue au-delà du bord.

Deux propriétés fondent toute la géométrie du plan :

> **Par un point passe une infinité de droites.** Pose ton crayon sur un point
> et fais-le pivoter : chaque position est une droite différente.
>
> **Par deux points distincts passe une et une seule droite.** Dès que tu as
> deux points, la droite est fixée. On la note **(AB)** — ou (BA), c''est la
> même.

Cette seconde propriété explique pourquoi, pour tracer une droite, on a besoin
de deux points et pas d''un seul.

### Appartenance et alignement

> **A ∈ (D)** se lit « A appartient à (D) », c''est-à-dire que le point A est
> sur la droite.
> **A ∉ (D)** se lit « n''appartient pas ».

Trois points qui sont sur une même droite sont dits **alignés**. C''est un mot
qu''on te demandera souvent de justifier.

### Demi-droite et segment

Un point O posé sur une droite la coupe en deux morceaux illimités d''un seul
côté : ce sont les **demi-droites** d''origine O.

> **[OA)** se lit « la demi-droite d''origine O passant par A ». Le crochet
> marque le bout fermé, la parenthèse le bout ouvert.

Et si on arrête des deux côtés, on obtient un **segment** :

> **[AB]**, le segment d''extrémités A et B.

### Les quatre notations qu''il ne faut jamais mélanger

Voilà le tableau à savoir par cœur. Il reviendra jusqu''en Terminale.

> **(AB)** — la droite. Illimitée.
> **[AB)** — la demi-droite d''origine A passant par B.
> **[AB]** — le segment. Un ensemble de points.
> **AB** — la longueur du segment. **Un nombre.**

La dernière est la plus maltraitée. *AB = 5 cm* a un sens : la longueur vaut 5
centimètres. *[AB] = 5 cm* n''en a aucun : un ensemble de points n''est pas une
longueur. C''est comme dire qu''une route est égale à trois kilomètres.

### Le régionnement du plan

Une droite partage le plan en **deux demi-plans**, dont elle est la frontière.
Si tu ajoutes un point A qui n''est pas sur la droite, le plan se lit en trois
parties : la droite elle-même, le demi-plan qui contient A, et celui qui ne le
contient pas.

---

### Exercice corrigé

*Sur une figure, trois points A, B et C sont alignés dans cet ordre, et un
point D est en dehors de la droite.*
*1. Écris trois façons de nommer la droite qui porte A, B et C.*
*2. Que vaut l''expression « [AC] = 7 cm » ? Corrige-la.*
*3. Le point D appartient-il à (AB) ? Écris-le avec le bon symbole.*

**Corrigé.**

**1.** Puisque les trois points sont alignés, ils sont tous sur la même droite,
et deux points quelconques suffisent à la nommer : **(AB)**, **(AC)** ou
**(BC)**. On pourrait aussi écrire (BA), (CA), (CB) : l''ordre ne change rien.

**2.** L''expression est **fausse**. [AC] désigne le segment, c''est-à-dire un
ensemble de points, et un ensemble de points ne peut pas valoir 7 centimètres.
Il fallait écrire **AC = 7 cm**, sans crochets, puisqu''on parle de la longueur.

**3.** D n''est pas sur la droite, donc **D ∉ (AB)**. Et remarque qu''on peut
aussi dire : les points A, B et D ne sont **pas alignés**.', NULL, 12),
    (v_chapitre_id, 'Droite, demi-droite, segment, et les deux positions relatives', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Droite, demi-droite, segment : trois objets, trois notations</text>

<line x1="40" y1="70" x2="250" y2="70" stroke="#2563eb" stroke-width="2"/>
<polygon points="40,70 50,66 50,74" fill="#2563eb"/>
<polygon points="250,70 240,66 240,74" fill="#2563eb"/>
<circle cx="100" cy="70" r="3.5" fill="#0f172a"/>
<circle cx="190" cy="70" r="3.5" fill="#0f172a"/>
<text x="98" y="60" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="188" y="60" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="145" y="92" text-anchor="middle" font-size="11" font-weight="700" fill="#1e3a8a">(AB)</text>
<text x="145" y="106" text-anchor="middle" font-size="9" fill="#475569">la droite : illimitée des deux côtés</text>

<line x1="330" y1="70" x2="540" y2="70" stroke="#15803d" stroke-width="2"/>
<polygon points="540,70 530,66 530,74" fill="#15803d"/>
<circle cx="360" cy="70" r="3.5" fill="#0f172a"/>
<circle cx="460" cy="70" r="3.5" fill="#0f172a"/>
<text x="358" y="60" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="458" y="60" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="435" y="92" text-anchor="middle" font-size="11" font-weight="700" fill="#14532d">[AB)</text>
<text x="435" y="106" text-anchor="middle" font-size="9" fill="#475569">la demi-droite : arrêtée en A</text>

<line x1="160" y1="140" x2="260" y2="140" stroke="#ca8a04" stroke-width="3"/>
<circle cx="160" cy="140" r="3.5" fill="#0f172a"/>
<circle cx="260" cy="140" r="3.5" fill="#0f172a"/>
<text x="158" y="130" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="258" y="130" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="210" y="162" text-anchor="middle" font-size="11" font-weight="700" fill="#78350f">[AB]</text>
<text x="210" y="176" text-anchor="middle" font-size="9" fill="#475569">le segment : arrêté des deux côtés</text>

<text x="330" y="146" font-size="11" font-weight="700" fill="#0f172a">AB</text>
<text x="360" y="146" font-size="10" fill="#334155">sans crochet ni parenthèse :</text>
<text x="360" y="162" font-size="10" fill="#334155">c&apos;est la LONGUEUR, un nombre.</text>
<text x="360" y="178" font-size="9" font-style="italic" fill="#64748b">AB = 4 cm a un sens ; [AB] = 4 cm n&apos;en a pas.</text>

<rect x="30" y="196" width="250" height="134" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="214" font-size="10" font-weight="700" fill="#1e3a8a">PERPENDICULAIRES</text>
<line x1="70" y1="246" x2="190" y2="246" stroke="#334155" stroke-width="1.8"/>
<line x1="130" y1="226" x2="130" y2="300" stroke="#334155" stroke-width="1.8"/>
<rect x="130" y="236" width="10" height="10" fill="none" stroke="#b91c1c" stroke-width="1.4"/>
<text x="196" y="250" font-size="10" fill="#1e40af">(d) ⊥ (d&apos;)</text>
<text x="44" y="320" font-size="9" fill="#1e40af">Par un point, il passe UNE SEULE perpendiculaire.</text>

<rect x="296" y="196" width="254" height="134" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="214" font-size="10" font-weight="700" fill="#14532d">PARALLÈLES</text>
<line x1="330" y1="240" x2="520" y2="240" stroke="#334155" stroke-width="1.8"/>
<line x1="330" y1="272" x2="520" y2="272" stroke="#334155" stroke-width="1.8"/>
<text x="528" y="244" font-size="10" fill="#166534">(d)</text>
<text x="528" y="276" font-size="10" fill="#166534">(d&apos;)</text>
<text x="310" y="300" font-size="9" fill="#166534">Deux droites perpendiculaires à une même</text>
<text x="310" y="312" font-size="9" fill="#166534">troisième sont parallèles entre elles.</text>
<text x="310" y="324" font-size="9" fill="#166534">Par un point, il passe UNE SEULE parallèle.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : la bonne notation', 3, 'interactif', '{
  "widget": "notations-droite",
  "consigne": "Une figure s''affiche avec des points, et la simulation te demande de désigner tantôt une droite, tantôt une demi-droite, tantôt un segment, tantôt une longueur. Tu composes la notation toi-même en choisissant les crochets et les parenthèses, et elle colorie sur la figure ce que tu viens d''écrire — illimité, arrêté d''un côté, arrêté des deux. Quand tu écris « [AB] = 5 cm », elle te montre pourquoi la phrase n''a pas de sens plutôt que de se contenter d''un faux."
}', NULL, 10),
    (v_chapitre_id, 'Droites sécantes et droites perpendiculaires', 4, 'texte', 'Deux droites du plan ne peuvent se trouver que dans deux situations : ou bien
elles se croisent, ou bien elles ne se croisent pas. Commençons par le premier
cas.

### Droites sécantes

> Deux droites sont **sécantes** si elles ont **un seul point commun**.

Ce point s''appelle leur **point d''intersection**. On dit que (D) et (L) sont
sécantes en O.

Et pourquoi un seul ? Parce que si elles en avaient deux, elles seraient
confondues : rappelle-toi qu''il ne passe qu''une seule droite par deux points.

Quand **plus de deux droites** passent par un même point, on dit qu''elles sont
**concourantes** en ce point. Le mot reviendra au chapitre sur les triangles.

### Droites perpendiculaires

> Deux droites sécantes qui forment un **angle droit** sont dites
> **perpendiculaires**. On note **(D) ⊥ (L)**.

L''angle droit se marque sur la figure par un petit carré. Sans ce carré, rien
ne dit sur un dessin que l''angle est droit — et le correcteur ne peut pas le
deviner. Marque-le toujours.

### La propriété d''unicité

> **Par un point donné, il passe une et une seule droite perpendiculaire à une
> droite donnée.**

Et cela vaut que le point soit **sur** la droite ou **en dehors**. C''est ce qui
rend la construction possible : tu poses ton équerre, et il n''y a qu''une
réponse.

### Construire, à l''équerre

Pour tracer la perpendiculaire à (D) passant par A :

> 1. Pose un côté de l''angle droit de l''équerre **le long de** (D).
> 2. Fais glisser l''équerre le long de la droite jusqu''à ce que l''autre côté
>    passe par A.
> 3. Trace le long de ce second côté.
> 4. **Marque le petit carré** au point d''intersection.

L''erreur classique est de poser l''équerre à l''œil sans la faire coulisser. On
obtient alors une droite presque perpendiculaire, et presque ne compte pas.

---

### Exercice corrigé

*Les droites (AB) et (CD) sont sécantes en I. La droite (EF) est perpendiculaire
à (AB) en I également.*
*1. Combien de droites passent par I dans cette figure ? Comment les appelle-t-on ?*
*2. Peut-on tracer une seconde perpendiculaire à (AB) passant par I ?*
*3. Que faut-il dessiner sur la figure pour que l''on voie l''angle droit ?*

**Corrigé.**

**1.** Trois droites passent par I : (AB), (CD) et (EF). Comme elles sont plus
de deux à passer par le même point, on dit qu''elles sont **concourantes en I**.

**2.** **Non.** La propriété d''unicité l''interdit : par un point donné il ne
passe qu''une seule perpendiculaire à une droite donnée. Toute autre droite
passant par I et coupant (AB) formerait un angle qui ne serait pas droit.

**3.** Un **petit carré** à l''intersection de (AB) et (EF), au point I. Sans
lui, la figure ne dit pas que l''angle est droit — même si tu l''as tracé
parfaitement à l''équerre.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire la perpendiculaire', 5, 'interactif', '{
  "widget": "perpendiculaire-unique",
  "consigne": "Une droite, un point, et une équerre que tu déplaces à la souris. Tu dois la poser le long de la droite puis la faire coulisser jusqu''au point — la simulation refuse de tracer tant que l''équerre n''est pas réellement appuyée sur la droite, et c''est là qu''est le geste. Un second volet te laisse essayer de tracer une deuxième perpendiculaire par le même point : elle se superpose toujours à la première, et tu vois l''unicité au lieu de l''apprendre."
}', NULL, 10),
    (v_chapitre_id, 'Droites parallèles', 6, 'texte', 'Reste le second cas : deux droites qui **ne se croisent pas**.

### Définition

> Deux droites sont **parallèles** lorsqu''elles n''ont aucun point commun, ou
> lorsqu''elles sont confondues. On note **(D) ∥ (D'')**.

Le cas des droites confondues surprend toujours. Il est pourtant commode : il
évite d''avoir à écrire « parallèles ou confondues » à chaque phrase. Quand on
veut exclure ce cas, on dit **strictement parallèles**.

Et surtout, retiens que des droites parallèles **ne se rapprochent jamais**.
Elles gardent partout le même écart. Deux droites qui se rapprochent finiront
par se couper, même si c''est très loin de ta feuille.

### La propriété qui sert à construire

> **Si deux droites sont perpendiculaires à une même troisième droite, alors
> elles sont parallèles entre elles.**

C''est elle qu''on utilise pour tracer une parallèle à l''équerre : on trace une
perpendiculaire, puis une perpendiculaire à cette perpendiculaire.

> Si (D) ⊥ (L) et (D'') ⊥ (L), alors (D) ∥ (D'').

### La propriété qui sert à démontrer

> **Si deux droites sont parallèles, toute droite parallèle à l''une est
> parallèle à l''autre.** Et de même pour « sécante » et « perpendiculaire ».

Autrement dit, le parallélisme se transmet. Si (D) ∥ (D'') et (D'') ∥ (D''''), alors
(D) ∥ (D''''). On s''en sert sans cesse en démonstration.

### L''unicité, encore

> **Par un point donné, il passe une et une seule droite parallèle à une droite
> donnée.**

Cette propriété porte un nom célèbre — on l''appelle l''axiome d''Euclide — et
elle est si peu évidente que des mathématiciens ont passé deux mille ans à
essayer de la démontrer. Sans y parvenir, d''ailleurs : elle est vraie dans le
plan, et fausse sur une sphère.

### Résumons les positions relatives

Deux droites du plan sont donc dans l''un de ces cas, et dans un seul :

> **sécantes** — un point commun, dont le cas particulier des
> **perpendiculaires** ;
> **strictement parallèles** — aucun point commun ;
> **confondues** — tous les points communs.

---

### Exercice corrigé

*On sait que (d1) ⊥ (d3), que (d2) ⊥ (d3), et que (d4) ∥ (d1).*
*1. Que peut-on dire de (d1) et (d2) ? Justifie.*
*2. Que peut-on dire de (d4) et (d2) ? Justifie.*
*3. Quelle est la position de (d4) par rapport à (d3) ?*

**Corrigé.**

**1.** (d1) et (d2) sont toutes deux perpendiculaires à (d3). Or **si deux
droites sont perpendiculaires à une même troisième, elles sont parallèles entre
elles**. Donc **(d1) ∥ (d2)**.

**2.** On sait que (d4) ∥ (d1), et on vient de montrer que (d1) ∥ (d2). Or **si
deux droites sont parallèles, toute droite parallèle à l''une est parallèle à
l''autre**. Donc **(d4) ∥ (d2)**.

**3.** (d4) ∥ (d1), et (d1) ⊥ (d3). Or **si deux droites sont parallèles, toute
droite perpendiculaire à l''une est perpendiculaire à l''autre**. Donc
**(d4) ⊥ (d3)**.

Remarque la forme de ces trois réponses : on cite ce qu''on sait, puis la
propriété, puis la conclusion. C''est le modèle de toute démonstration de
géométrie, et tu l''écriras des centaines de fois.', NULL, 12),
    (v_chapitre_id, 'Simulation : le parallélisme se transmet', 7, 'interactif', '{
  "widget": "parallele-transitivite",
  "consigne": "Quatre droites que tu peux faire pivoter, et un tableau qui affiche en temps réel leur position relative deux à deux. Tu fixes une perpendicularité, puis une autre, et tu vois le parallélisme apparaître tout seul dans le tableau. La simulation te propose ensuite des énoncés comme celui de l''exercice et te demande de choisir la propriété qui conclut — elle refuse la bonne réponse obtenue avec la mauvaise propriété, parce qu''au devoir c''est la justification qu''on compte."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 2', 8, 'quiz', '{
  "titre": "Quiz du chapitre 2",
  "questions": [
    {
      "question": "Combien de droites passent par deux points distincts A et B ?",
      "choix": [
        "Une infinité",
        "Une seule",
        "Deux",
        "Aucune"
      ],
      "bonne": 1,
      "explication": "Par UN point il passe une infinité de droites ; dès qu''on en a deux, la droite est fixée. C''est pour cela qu''il faut deux points pour tracer une droite."
    },
    {
      "question": "Que désigne l''écriture AB, sans crochet ni parenthèse ?",
      "choix": [
        "La droite passant par A et B",
        "La longueur du segment [AB], c''est-à-dire un nombre",
        "Le segment d''extrémités A et B",
        "La demi-droite d''origine A"
      ],
      "bonne": 1,
      "explication": "« AB = 5 cm » a un sens ; « [AB] = 5 cm » n''en a aucun, car un ensemble de points n''est pas une longueur."
    },
    {
      "question": "Comment note-t-on la demi-droite d''origine O passant par A ?",
      "choix": [
        "(OA)",
        "[OA)",
        "[OA]",
        "OA"
      ],
      "bonne": 1,
      "explication": "Le crochet marque le bout fermé — l''origine — et la parenthèse le bout ouvert, celui qui continue sans fin."
    },
    {
      "question": "Deux droites sécantes ont combien de points communs ?",
      "choix": [
        "Aucun",
        "Un seul",
        "Deux",
        "Une infinité"
      ],
      "bonne": 1,
      "explication": "Si elles en avaient deux, elles seraient confondues : il ne passe qu''une seule droite par deux points."
    },
    {
      "question": "(d1) et (d2) sont toutes deux perpendiculaires à (d3). Que conclut-on ?",
      "choix": [
        "(d1) et (d2) sont perpendiculaires",
        "(d1) et (d2) sont parallèles",
        "(d1) et (d2) sont sécantes",
        "On ne peut rien dire"
      ],
      "bonne": 1,
      "explication": "C''est la propriété qui sert à construire une parallèle à l''équerre : on trace une perpendiculaire, puis une perpendiculaire à cette perpendiculaire."
    },
    {
      "question": "Que faut-il dessiner pour indiquer un angle droit sur une figure ?",
      "choix": [
        "Une flèche",
        "Un petit carré au point d''intersection",
        "Un point plus gros",
        "Rien, cela se voit"
      ],
      "bonne": 1,
      "explication": "Sans le petit carré, rien ne dit sur un dessin que l''angle est droit, même s''il a été tracé parfaitement à l''équerre. Le correcteur ne peut pas le deviner."
    },
    {
      "question": "Combien de parallèles à une droite donnée passent par un point donné ?",
      "choix": [
        "Une infinité",
        "Une seule",
        "Deux",
        "Aucune"
      ],
      "bonne": 1,
      "explication": "C''est l''axiome d''Euclide. Il est si peu évident que des mathématiciens ont cherché deux mille ans à le démontrer : il est vrai dans le plan, et faux sur une sphère."
    },
    {
      "question": "Deux droites parallèles peuvent-elles se rapprocher peu à peu ?",
      "choix": [
        "Oui, lentement",
        "Non : elles gardent partout le même écart",
        "Oui, si elles sont très longues",
        "Cela dépend du dessin"
      ],
      "bonne": 1,
      "explication": "Deux droites qui se rapprochent finiront par se couper, même très loin de ta feuille. Elles sont donc sécantes, pas parallèles."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 2, Les droites du plan.';
END $m6$;
