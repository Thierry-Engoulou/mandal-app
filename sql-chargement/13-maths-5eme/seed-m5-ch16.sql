-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 16 : La sphère et la boule
-- Module 8 : Solides de l'espace — 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun) — 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 16;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La sphère et la boule', 16, 'Module 8 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 16 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 16 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La sphère et la boule : deux objets différents', 1, 'texte', 'C''est la distinction centrale du chapitre, et elle revient à chaque examen.

La **sphère** $\mathcal{S}(O ; r)$ est l''ensemble des points $M$ de l''espace tels que $OM = r$. C''est une **surface**, comme la peau d''un ballon. Elle est creuse.

La **boule** $\mathcal{B}(O ; r)$ est l''ensemble des points $M$ tels que $OM \leqslant r$. C''est un **volume plein**, comme une bille ou une mangue.

Le rapport entre les deux est exactement celui du cercle et du disque, mais dans l''espace.

Vocabulaire associé : le **centre** $O$, le **rayon** $r$, et le **diamètre** qui vaut $2r$ et passe par le centre.

Un plan qui coupe une sphère donne un **cercle**. Si le plan passe par le centre, ce cercle a le même rayon que la sphère : c''est un **grand cercle**. Sur la Terre, l''équateur est un grand cercle.

**Exercice corrigé**

Une bille a un rayon de 1,2 cm. Si l''on parle de la quantité de verre qu''elle contient, parle-t-on de la sphère ou de la boule ? Et si l''on parle de la peinture pour la recouvrir ?

*Correction.* La quantité de verre est une quantité de matière qui remplit l''objet : c''est un **volume**, donc on parle de la **boule**.

La peinture recouvre seulement la surface extérieure : c''est une **aire**, donc on parle de la **sphère**.

Retiens le réflexe : recouvrir, peindre, emballer renvoient à la sphère et à une aire en cm². Remplir, contenir, peser renvoient à la boule et à un volume en cm³.', NULL, 12),
    (v_chapitre_id, 'Simulation : sphère ou boule ?', 2, 'interactif', '{
  "widget": "sphere-ou-boule",
  "consigne": "Pour chaque situation proposée, choisis entre la surface et le volume. La simulation montre la coupe du solide pour t''aider à trancher."
}', NULL, 10),
    (v_chapitre_id, 'L''aire de la sphère', 3, 'texte', 'L''aire d''une sphère de rayon $r$ est donnée par :

$$\mathcal{A} = 4 \times \pi \times r^2$$

Elle s''exprime en unités d''aire : cm², m².

Une façon de la retenir : c''est exactement **quatre fois l''aire du grand cercle**, qui vaut $\pi r^2$. Un fabricant de ballons doit donc découper l''équivalent de quatre disques pour en couvrir un seul.

Attention au carré : c''est $r^2$, pas $r$. Si le rayon double, l''aire est multipliée par **quatre**, pas par deux.

En 5ème, on prend $\pi \approx 3{,}14$ sauf indication contraire, et on précise toujours qu''il s''agit d''une valeur approchée.

**Exercice corrigé**

Un ballon a un diamètre de 22 cm. Quelle est l''aire de sa surface, arrondie au cm² ?

*Correction.* Le rayon est la moitié du diamètre :

$$r = \frac{22}{2} = 11 \text{ cm}$$

$$\mathcal{A} = 4 \times 3{,}14 \times 11^2 = 4 \times 3{,}14 \times 121$$

$$\mathcal{A} = 12{,}56 \times 121 = 1519{,}76 \text{ cm}^2$$

**L''aire vaut environ 1 520 cm².**

Le piège de cet exercice est d''utiliser 22 au lieu de 11 : on trouverait quatre fois trop. Lis toujours si l''énoncé donne le rayon ou le diamètre.', NULL, 12),
    (v_chapitre_id, 'Simulation : quatre fois le grand cercle', 4, 'interactif', '{
  "widget": "aire-sphere",
  "consigne": "Fais varier le rayon et compare l''aire de la sphère à celle de son grand cercle. Le rapport reste bloqué sur 4."
}', NULL, 10),
    (v_chapitre_id, 'Le volume de la boule', 5, 'texte', 'Le volume d''une boule de rayon $r$ est :

$$\mathcal{V} = \frac{4}{3} \times \pi \times r^3$$

Il s''exprime en unités de volume : cm³, m³, et se convertit en litres avec $1 \text{ L} = 1000 \text{ cm}^3$.

Cette fois c''est $r^3$, le rayon au cube. Conséquence spectaculaire : si le rayon double, le volume est multiplié par **huit**. C''est pourquoi une mangue deux fois plus large pèse huit fois plus lourd, à matière égale.

Méthode de calcul sans se tromper : calcule d''abord $r^3$, multiplie par $\pi$, multiplie par 4, puis divise par 3. En quatre temps, dans cet ordre.

**Exercice corrigé**

Un réservoir sphérique a un rayon de 1,5 m. Quel est son volume en m³, puis en litres ?

*Correction.* Calculons $r^3$ d''abord :

$$1{,}5^3 = 1{,}5 \times 1{,}5 \times 1{,}5 = 3{,}375$$

Puis :

$$\mathcal{V} = \frac{4}{3} \times 3{,}14 \times 3{,}375 = \frac{4 \times 3{,}14 \times 3{,}375}{3} = \frac{42{,}39}{3} = 14{,}13$$

Le volume vaut environ **14,13 m³**.

Pour les litres : $1 \text{ m}^3 = 1000 \text{ L}$, donc le réservoir contient environ **14 130 litres**.

Contrôle de bon sens : une sphère de 3 m de diamètre tient dans un cube de 3 m d''arête, qui fait 27 m³. Nos 14 m³ représentent un peu plus de la moitié, ce qui est l''ordre de grandeur attendu.', NULL, 12),
    (v_chapitre_id, 'Simulation : le volume au cube', 6, 'interactif', '{
  "widget": "volume-boule",
  "consigne": "Double le rayon et regarde le volume être multiplié par huit. Compare aussi la boule au cube qui la contient."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 16', 7, 'quiz', '{
  "titre": "Quiz du chapitre 16",
  "questions": [
    {
      "question": "La sphère $\\mathcal{S}(O ; r)$ est l''ensemble des points M tels que :",
      "choix": [
        "$OM \\leqslant r$",
        "$OM = r$",
        "$OM < r$",
        "$OM \\geqslant r$"
      ],
      "bonne": 1,
      "explication": "La sphère est la surface, donc l''égalité stricte. L''inégalité large décrit la boule, qui est pleine."
    },
    {
      "question": "Pour calculer la peinture nécessaire à recouvrir un ballon, on calcule :",
      "choix": [
        "le volume de la boule",
        "l''aire de la sphère",
        "le périmètre du grand cercle",
        "le diamètre"
      ],
      "bonne": 1,
      "explication": "Recouvrir est une question de surface, donc d''aire, exprimée en cm²."
    },
    {
      "question": "L''aire d''une sphère de rayon r vaut :",
      "choix": [
        "$\\pi r^2$",
        "$4\\pi r^2$",
        "$\\frac{4}{3}\\pi r^3$",
        "$2\\pi r$"
      ],
      "bonne": 1,
      "explication": "C''est quatre fois l''aire du grand cercle. La troisième formule est le volume de la boule."
    },
    {
      "question": "Un ballon de diamètre 22 cm a une aire d''environ :",
      "choix": [
        "1 520 cm²",
        "6 079 cm²",
        "380 cm²",
        "1 520 cm³"
      ],
      "bonne": 0,
      "explication": "Le rayon vaut 11 cm, et 4 × 3,14 × 121 ≈ 1 520 cm². Utiliser 22 au lieu de 11 donnerait quatre fois trop."
    },
    {
      "question": "Si le rayon d''une boule double, son volume est multiplié par :",
      "choix": [
        "2",
        "4",
        "8",
        "6"
      ],
      "bonne": 2,
      "explication": "Le volume dépend de r³, et 2³ = 8. L''aire, elle, dépend de r² et serait multipliée par 4."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 16, La sphère et la boule.';
END $m5$;
