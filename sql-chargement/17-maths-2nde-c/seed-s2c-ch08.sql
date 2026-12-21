-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 8 : Les angles orientés et la trigonométrie
-- Module 19 : Configurations et transformations élémentaires du plan, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles orientés et la trigonométrie', 8, 'Module 19 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Le cercle trigonométrique et le radian', 1, 'texte', 'Le **cercle trigonométrique** est le cercle de centre $O$ et de rayon 1, muni d''un sens direct, celui inverse des aiguilles d''une montre.

Le **radian** est une unité d''angle définie par :

$$\pi \text{ rad} = 180°$$

D''où les conversions usuelles : $90° = \dfrac{\pi}{2}$, $60° = \dfrac{\pi}{3}$, $45° = \dfrac{\pi}{4}$, $30° = \dfrac{\pi}{6}$.

L''intérêt du radian apparaît dans la **longueur d''un arc**. Pour un cercle de rayon $R$ et un angle $\alpha$ **en radians** :

$$\ell = R\alpha$$

Formule remarquablement simple, qui ne vaut qu''en radians. En degrés, il faudrait repasser par la fraction du tour.

La **mesure principale** d''un angle orienté est celle qui appartient à l''intervalle $]-\pi ; \pi]$. Pour la trouver, on ajoute ou on retire des multiples de $2\pi$ jusqu''à tomber dans cet intervalle.

**Exercice corrigé**

Donne la mesure principale de l''angle $\dfrac{25\pi}{6}$, puis la longueur d''un arc de rayon 6 cm intercepté par un angle de $\dfrac{\pi}{3}$.

*Correction.* On retire des multiples de $2\pi = \dfrac{12\pi}{6}$ :

$$\frac{25\pi}{6} - \frac{12\pi}{6} = \frac{13\pi}{6} \qquad \frac{13\pi}{6} - \frac{12\pi}{6} = \frac{\pi}{6}$$

Comme $\dfrac{\pi}{6}$ appartient à $]-\pi ; \pi]$, c''est la **mesure principale**.

Pour l''arc :

$$\ell = R\alpha = 6 \times \frac{\pi}{3} = 2\pi \approx 6{,}28 \text{ cm}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : du degré au radian', 2, 'interactif', '{
  "widget": "cercle-trigonometrique-radian",
  "consigne": "Fais tourner le point sur le cercle et lis l''angle en degrés et en radians. La mesure principale se calcule au passage."
}', NULL, 10),
    (v_chapitre_id, 'Les relations trigonométriques fondamentales', 3, 'texte', 'Pour un réel $x$ dont le point image sur le cercle trigonométrique est $M$, on définit $\cos x$ comme l''abscisse de $M$, et $\sin x$ comme son ordonnée.

Comme $M$ est sur le cercle de rayon 1, le théorème de Pythagore donne immédiatement la relation fondamentale :

$$\cos^2 x + \sin^2 x = 1$$

La **tangente** se définit, lorsque $\cos x \neq 0$, par :

$$\tan x = \frac{\sin x}{\cos x}$$

Et en divisant la relation fondamentale par $\cos^2 x$, on obtient :

$$1 + \tan^2 x = \frac{1}{\cos^2 x}$$

Ces trois relations permettent de calculer l''une des trois fonctions à partir d''une autre, à condition de connaître le **signe** cherché, que donne le quadrant.

**Exercice corrigé**

On sait que $\sin x = \dfrac{3}{5}$ et que $x$ appartient au premier quadrant. Calcule $\cos x$ et $\tan x$.

*Correction.* D''après la relation fondamentale :

$$\cos^2 x = 1 - \sin^2 x = 1 - \frac{9}{25} = \frac{16}{25}$$

Donc $\cos x = \pm \dfrac{4}{5}$. Dans le premier quadrant, le cosinus est **positif** :

$$\cos x = \frac{4}{5}$$

Puis :

$$\tan x = \frac{\sin x}{\cos x} = \frac{3/5}{4/5} = \frac{3}{4}$$

L''étape du signe est celle que les correcteurs vérifient : sans le quadrant, on ne peut pas conclure.', NULL, 12),
    (v_chapitre_id, 'Simulation : cosinus, sinus et tangente', 4, 'interactif', '{
  "widget": "relations-trigonometriques",
  "consigne": "Déplace le point sur le cercle et lis les trois valeurs. La relation fondamentale reste vraie partout."
}', NULL, 10),
    (v_chapitre_id, 'Les angles associés', 5, 'texte', 'Six transformations de $x$ donnent des relations à connaître. Elles se lisent toutes sur le cercle trigonométrique, par symétrie.

**$-x$**, symétrique par rapport à l''axe des abscisses :

$$\cos(-x) = \cos x \qquad \sin(-x) = -\sin x$$

**$\pi - x$**, symétrique par rapport à l''axe des ordonnées :

$$\cos(\pi - x) = -\cos x \qquad \sin(\pi - x) = \sin x$$

**$\pi + x$**, symétrique par rapport à l''origine :

$$\cos(\pi + x) = -\cos x \qquad \sin(\pi + x) = -\sin x$$

**$x + 2\pi$**, un tour complet, ne change rien :

$$\cos(x + 2\pi) = \cos x \qquad \sin(x+2\pi) = \sin x$$

**$\dfrac{\pi}{2} - x$**, qui échange les deux :

$$\cos\left(\frac{\pi}{2}-x\right) = \sin x \qquad \sin\left(\frac{\pi}{2}-x\right) = \cos x$$

**$\dfrac{\pi}{2} + x$** :

$$\cos\left(\frac{\pi}{2}+x\right) = -\sin x \qquad \sin\left(\frac{\pi}{2}+x\right) = \cos x$$

Ne les apprends pas par cœur : dessine le cercle, place le point, et lis le signe et la coordonnée. C''est plus sûr et plus rapide.

**Exercice corrigé**

Sachant que $\cos\dfrac{\pi}{3} = \dfrac{1}{2}$, calcule $\cos\dfrac{2\pi}{3}$ et $\sin\dfrac{5\pi}{6}$.

*Correction.* Pour le premier, on remarque que $\dfrac{2\pi}{3} = \pi - \dfrac{\pi}{3}$ :

$$\cos\frac{2\pi}{3} = -\cos\frac{\pi}{3} = -\frac{1}{2}$$

Pour le second, $\dfrac{5\pi}{6} = \pi - \dfrac{\pi}{6}$, et le sinus se conserve :

$$\sin\frac{5\pi}{6} = \sin\frac{\pi}{6} = \frac{1}{2}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : les angles associés', 6, 'interactif', '{
  "widget": "angles-associes",
  "consigne": "Choisis la transformation et vois le point image se déplacer par symétrie. Les signes se lisent sur les coordonnées."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 7, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "Combien vaut $\\pi$ radians en degrés ?",
      "choix": [
        "90°",
        "180°",
        "360°",
        "60°"
      ],
      "bonne": 1,
      "explication": "C''est la définition du radian, et toutes les conversions en découlent."
    },
    {
      "question": "La longueur d''un arc de rayon R et d''angle α en radians vaut :",
      "choix": [
        "$R + \\alpha$",
        "$R\\alpha$",
        "$\\dfrac{\\alpha}{360} \\times 2\\pi R$",
        "$\\dfrac{R}{\\alpha}$"
      ],
      "bonne": 1,
      "explication": "C''est l''intérêt du radian. La troisième formule est la version en degrés."
    },
    {
      "question": "La mesure principale appartient à l''intervalle :",
      "choix": [
        "$[0 ; 2\\pi[$",
        "$]-\\pi ; \\pi]$",
        "$[-\\pi ; \\pi[$",
        "$[0 ; \\pi]$"
      ],
      "bonne": 1,
      "explication": "On ajoute ou retire des multiples de 2π jusqu''à tomber dans cet intervalle."
    },
    {
      "question": "Si $\\sin x = \\dfrac{3}{5}$ et x est dans le premier quadrant, alors $\\cos x$ vaut :",
      "choix": [
        "$\\dfrac{4}{5}$",
        "$-\\dfrac{4}{5}$",
        "$\\dfrac{2}{5}$",
        "$\\dfrac{16}{25}$"
      ],
      "bonne": 0,
      "explication": "Le carré vaut 16/25, et le cosinus est positif dans le premier quadrant."
    },
    {
      "question": "$\\cos(\\pi - x)$ vaut :",
      "choix": [
        "$\\cos x$",
        "$-\\cos x$",
        "$\\sin x$",
        "$-\\sin x$"
      ],
      "bonne": 1,
      "explication": "La symétrie par rapport à l''axe des ordonnées change le signe de l''abscisse."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 8, Les angles orientés et la trigonométrie.';
END $s2c$;
