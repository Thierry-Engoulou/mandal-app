-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 14 : La pyramide
-- Module 12 : Solides de l'espace, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 14;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La pyramide', 14, 'Module 12 : Solides de l''espace')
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
    (v_chapitre_id, 'Décrire une pyramide', 1, 'texte', 'Une **pyramide** est un solide formé d''une **base polygonale** et de **faces latérales triangulaires** ayant toutes un sommet commun, appelé le **sommet de la pyramide**.

Si la base a $n$ côtés, on compte facilement.

Faces : $n$ faces latérales, plus la base, soit $n + 1$.

Arêtes : $n$ arêtes de base, plus $n$ arêtes latérales, soit $2n$.

Sommets : $n$ sommets de base, plus le sommet de la pyramide, soit $n + 1$.

La **hauteur** $h$ de la pyramide est la distance du sommet au plan de la base. Ce n''est pas la longueur d''une arête latérale, et c''est une confusion fréquente.

La **formule d''Euler** permet de contrôler le dénombrement sur tout solide convexe :

$$S + F = A + 2$$

soit Sommets plus Faces égale Arêtes plus 2.

**Exercice corrigé**

Une pyramide a une base hexagonale. Compte ses faces, ses arêtes et ses sommets, puis vérifie la formule d''Euler.

*Correction.* Ici $n = 6$.

Faces : $6 + 1 = 7$, soit six triangles et un hexagone.

Arêtes : $2 \times 6 = 12$.

Sommets : $6 + 1 = 7$.

Vérification d''Euler :

$$S + F = 7 + 7 = 14 \qquad A + 2 = 12 + 2 = 14$$

Les deux membres sont égaux, donc le dénombrement est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : dénombrer une pyramide', 2, 'interactif', '{
  "widget": "pyramide-denombrement",
  "consigne": "Change le nombre de côtés de la base et compte à la main avant de comparer aux formules. Euler sert de contrôle."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume d''une pyramide régulière', 3, 'texte', 'Une pyramide est **régulière** lorsque sa base est un polygone régulier et que son sommet se projette au centre de la base. Les faces latérales sont alors des triangles isocèles identiques.

L''**apothème** de la pyramide est la hauteur d''une face latérale, mesurée depuis le sommet jusqu''au milieu d''une arête de base. Ne la confonds ni avec la hauteur de la pyramide, ni avec une arête latérale.

$$\mathcal{A}_{\text{lat}} = \frac{\mathcal{P}_{\text{base}} \times \text{apothème}}{2}$$

$$\mathcal{A}_{\text{tot}} = \mathcal{A}_{\text{lat}} + \mathcal{A}_{\text{base}}$$

Pour le **volume**, une formule à retenir absolument :

$$\mathcal{V} = \frac{\mathcal{A}_{\text{base}} \times h}{3}$$

Le tiers n''est pas arbitraire. Trois pyramides de même base et de même hauteur remplissent exactement un prisme de cette base et de cette hauteur. Une pyramide occupe donc le tiers du prisme qui la contient.

**Exercice corrigé**

Une pyramide régulière a une base carrée de 6 cm de côté, une hauteur de 8 cm et une apothème de 8,54 cm. Calcule son aire totale et son volume.

*Correction.* Aire de la base : $6 \times 6 = 36$ cm². Périmètre de la base : $4 \times 6 = 24$ cm.

$$\mathcal{A}_{\text{lat}} = \frac{24 \times 8{,}54}{2} = \frac{204{,}96}{2} = 102{,}48 \text{ cm}^2$$

$$\mathcal{A}_{\text{tot}} = 102{,}48 + 36 = 138{,}48 \text{ cm}^2$$

Pour le volume :

$$\mathcal{V} = \frac{36 \times 8}{3} = \frac{288}{3} = 96 \text{ cm}^3$$

Contrôle de bon sens : le prisme de même base et de même hauteur ferait $36 \times 8 = 288$ cm³, et notre pyramide en fait bien le tiers.', NULL, 12),
    (v_chapitre_id, 'Simulation : la pyramide, tiers du prisme', 4, 'interactif', '{
  "widget": "volume-pyramide-tiers",
  "consigne": "Verse trois pyramides dans un prisme de même base et de même hauteur. Le prisme se remplit exactement."
}', NULL, 10),
    (v_chapitre_id, 'Le patron d''une pyramide régulière à base carrée', 5, 'texte', 'Le patron se compose du **carré de base** et de **quatre triangles isocèles** identiques, rabattus sur les côtés du carré.

Chaque triangle a pour base un côté du carré, et pour hauteur l''**apothème** de la pyramide.

Pour le construire, il faut donc connaître deux longueurs : le côté $c$ du carré, et l''apothème $a$.

Si l''énoncé ne donne que la hauteur $h$ de la pyramide, on calcule l''apothème par Pythagore. Le triangle formé par la hauteur, la demi-arête de base et l''apothème est rectangle :

$$a^2 = h^2 + \left(\frac{c}{2}\right)^2$$

C''est l''étape que beaucoup d''élèves oublient, et sans elle le patron ne se referme pas.

**Exercice corrigé**

Une pyramide régulière à base carrée a un côté de base de 6 cm et une hauteur de 8 cm. Calcule l''apothème nécessaire pour tracer le patron.

*Correction.* La demi-arête de base vaut $6 \div 2 = 3$ cm.

Le triangle rectangle est formé par la hauteur de 8 cm et cette demi-arête de 3 cm.

$$a^2 = 8^2 + 3^2 = 64 + 9 = 73$$

$$a = \sqrt{73} \approx 8{,}54 \text{ cm}$$

**L''apothème mesure environ 8,54 cm.** C''est cette longueur qu''il faut reporter comme hauteur de chacun des quatre triangles du patron.

Remarque : l''apothème est plus grande que la hauteur de la pyramide, ce qui est normal puisqu''elle en est l''hypoténuse.', NULL, 12),
    (v_chapitre_id, 'Simulation : le patron de la pyramide', 6, 'interactif', '{
  "widget": "patron-pyramide-carree",
  "consigne": "Déplie et replie la pyramide, et calcule l''apothème par Pythagore avant de tracer les quatre triangles."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 14', 7, 'quiz', '{
  "titre": "Quiz du chapitre 14",
  "questions": [
    {
      "question": "Une pyramide à base hexagonale possède combien d''arêtes ?",
      "choix": [
        "6",
        "7",
        "12",
        "18"
      ],
      "bonne": 2,
      "explication": "2n = 12 arêtes : six à la base et six latérales."
    },
    {
      "question": "La formule d''Euler s''écrit :",
      "choix": [
        "$S + F = A + 2$",
        "$S + A = F + 2$",
        "$S = F + A$",
        "$S \\times F = A$"
      ],
      "bonne": 0,
      "explication": "Sommets plus Faces égale Arêtes plus 2, et elle sert de contrôle de dénombrement."
    },
    {
      "question": "Le volume d''une pyramide vaut :",
      "choix": [
        "aire de la base × hauteur",
        "(aire de la base × hauteur) ÷ 2",
        "(aire de la base × hauteur) ÷ 3",
        "périmètre × hauteur"
      ],
      "bonne": 2,
      "explication": "Trois pyramides de même base et de même hauteur remplissent exactement le prisme correspondant."
    },
    {
      "question": "Une pyramide de base carrée 6 cm et de hauteur 8 cm a pour volume :",
      "choix": [
        "288 cm³",
        "96 cm³",
        "144 cm³",
        "48 cm³"
      ],
      "bonne": 1,
      "explication": "(36 × 8) ÷ 3 = 96 cm³. La valeur 288 cm³ serait celle du prisme."
    },
    {
      "question": "L''apothème d''une pyramide régulière est :",
      "choix": [
        "la hauteur de la pyramide",
        "la hauteur d''une face latérale",
        "une arête latérale",
        "le côté de la base"
      ],
      "bonne": 1,
      "explication": "Elle sert à calculer l''aire latérale et à tracer le patron, et elle se calcule par Pythagore à partir de la hauteur."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 14, La pyramide.';
END $m4$;
