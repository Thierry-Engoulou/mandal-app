-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 9 : Le produit scalaire
-- Module 19 : Configurations et transformations élémentaires du plan, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2c$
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

  -- La classe de 2nde C : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde C' OR nom ILIKE '2%C' OR nom ILIKE 'Seconde C%')
  ORDER BY (nom = '2nde C') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde C', '2nde C', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde C n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde C', 'Mathématiques — 2nde C');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde C', 'Programme officiel de mathématiques, classe de 2nde C (MINESEC, Cameroun), 4 modules, 12 chapitres, 150 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde C : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le produit scalaire', 9, 'Module 19 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Les quatre expressions du produit scalaire', 1, 'texte', 'Le produit scalaire de deux vecteurs est un **nombre**, pas un vecteur. Il s''exprime de quatre façons, et savoir choisir la bonne fait gagner beaucoup de temps.

**Expression trigonométrique**, quand on connaît longueurs et angles :

$$\vec{u} \cdot \vec{v} = \|\vec{u}\| \times \|\vec{v}\| \times \cos(\vec{u}, \vec{v})$$

**Expression par projeté orthogonal**, en présence d''angles droits, avec $H$ le projeté de $C$ sur $(AB)$ :

$$\vec{AB} \cdot \vec{AC} = \vec{AB} \cdot \vec{AH}$$

**Expression par les normes**, pour les calculs purement métriques :

$$\vec{u} \cdot \vec{v} = \frac{1}{2}\left[\|\vec{u}\|^2 + \|\vec{v}\|^2 - \|\vec{u}-\vec{v}\|^2\right]$$

**Expression analytique**, en base orthonormée, quand on a les coordonnées :

$$\vec{u} \cdot \vec{v} = xx'' + yy''$$

Deux propriétés essentielles :

$$\vec{u} \perp \vec{v} \iff \vec{u} \cdot \vec{v} = 0 \qquad \vec{u}^{\,2} = \|\vec{u}\|^2$$

**Exercice corrigé**

Dans une base orthonormée, $\vec{u}(3 ; -2)$ et $\vec{v}(4 ; 6)$. Calcule leur produit scalaire et conclus.

*Correction.* L''expression analytique est la plus directe ici :

$$\vec{u} \cdot \vec{v} = 3 \times 4 + (-2) \times 6 = 12 - 12 = 0$$

Le produit scalaire est nul, donc **les deux vecteurs sont orthogonaux**.

Remarque : ne confonds pas avec le déterminant, $3 \times 6 - 4 \times (-2) = 18 + 8 = 26$, qui n''est pas nul. Les vecteurs sont donc orthogonaux mais pas colinéaires, ce qui est cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre expressions', 2, 'interactif', '{
  "widget": "produit-scalaire-expressions",
  "consigne": "Le même couple de vecteurs calculé de quatre façons. Les quatre résultats coïncident toujours."
}', NULL, 10),
    (v_chapitre_id, 'Les relations métriques dans un triangle', 3, 'texte', 'Le produit scalaire donne trois relations qui achèvent l''étude du triangle. On note $a = BC$, $b = AC$, $c = AB$, $\mathcal{A}$ l''aire et $R$ le rayon du cercle circonscrit.

**Théorème d''Al-Kashi**, qui généralise Pythagore à tout triangle :

$$a^2 = b^2 + c^2 - 2bc\cos\widehat{A}$$

Quand $\widehat{A} = 90°$, le cosinus s''annule et on retrouve exactement Pythagore. C''est la bonne façon de retenir la formule.

**Aire et loi des sinus** :

$$\mathcal{A} = \frac{1}{2}bc\sin\widehat{A} \qquad \frac{a}{\sin\widehat{A}} = \frac{b}{\sin\widehat{B}} = \frac{c}{\sin\widehat{C}} = \frac{abc}{2\mathcal{A}} = 2R$$

**Théorème de la médiane**, avec $A''$ milieu de $[BC]$ :

$$AB^2 + AC^2 = 2AA''^2 + \frac{BC^2}{2} \qquad \vec{AB} \cdot \vec{AC} = AA''^2 - \frac{BC^2}{4}$$

Le choix de la formule dépend des données. Deux côtés et l''angle entre eux : Al-Kashi. Un côté et deux angles : loi des sinus. Une médiane : théorème de la médiane.

**Exercice corrigé**

Dans un triangle, $b = 5$ cm, $c = 8$ cm et $\widehat{A} = 60°$. Calcule $a$.

*Correction.* On connaît deux côtés et l''angle compris entre eux : c''est Al-Kashi.

$$a^2 = 5^2 + 8^2 - 2 \times 5 \times 8 \times \cos 60°$$

Or $\cos 60° = \dfrac{1}{2}$ :

$$a^2 = 25 + 64 - 80 \times \frac{1}{2} = 89 - 40 = 49$$

$$a = 7 \text{ cm}$$

Contrôle de bon sens : $a = 7$ est compris entre $8 - 5 = 3$ et $8 + 5 = 13$, comme l''exige l''inégalité triangulaire.', NULL, 12),
    (v_chapitre_id, 'Simulation : Al-Kashi et la loi des sinus', 4, 'interactif', '{
  "widget": "relations-metriques-triangle",
  "consigne": "Déforme le triangle et surveille les deux formules. Rends l''angle droit et Al-Kashi redevient Pythagore."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 5, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Le produit scalaire de deux vecteurs est :",
      "choix": [
        "un vecteur",
        "un nombre",
        "un angle",
        "une longueur toujours positive"
      ],
      "bonne": 1,
      "explication": "C''est un nombre réel, qui peut d''ailleurs être négatif."
    },
    {
      "question": "En base orthonormée, le produit scalaire de $\\vec{u}(x;y)$ et $\\vec{v}(x'';y'')$ vaut :",
      "choix": [
        "$xy'' - x''y$",
        "$xx'' + yy''$",
        "$xx'' - yy''$",
        "$xy + x''y''$"
      ],
      "bonne": 1,
      "explication": "La première expression est le déterminant, qui teste la colinéarité, pas l''orthogonalité."
    },
    {
      "question": "$\\vec{u}(3;-2)$ et $\\vec{v}(4;6)$ sont :",
      "choix": [
        "colinéaires",
        "orthogonaux",
        "égaux",
        "opposés"
      ],
      "bonne": 1,
      "explication": "Leur produit scalaire vaut 12 − 12 = 0."
    },
    {
      "question": "Dans un triangle avec b = 5, c = 8 et l''angle A de 60°, le côté a vaut :",
      "choix": [
        "7 cm",
        "9 cm",
        "13 cm",
        "3 cm"
      ],
      "bonne": 0,
      "explication": "Al-Kashi donne a² = 25 + 64 − 40 = 49, donc a = 7 cm."
    },
    {
      "question": "Le théorème d''Al-Kashi se réduit à Pythagore quand :",
      "choix": [
        "le triangle est isocèle",
        "l''angle A vaut 90°",
        "le triangle est équilatéral",
        "jamais"
      ],
      "bonne": 1,
      "explication": "Le cosinus de 90 degrés est nul, et le terme correctif disparaît."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 9, Le produit scalaire.';
END $s2c$;
