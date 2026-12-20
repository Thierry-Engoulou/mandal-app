-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 28 : Le mode impératif
-- Module 4 : Bien-être et santé — 9 leçons
--
-- Version allégée : 5 leçons sur 9. Les 4 simulations de ce
-- chapitre attendent que leurs composants React soient réécrits ; elles
-- seront posées plus tard par un script de complément.
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $fr3$
DECLARE
  v_matiere_id uuid;
  v_classe_id uuid;
  v_etab_id uuid;
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_nb_etabs int;
  v_deja int;
BEGIN
  -- La matière Français : on ne la crée qu'une fois pour toutes.
  INSERT INTO public.matieres (nom) VALUES ('Français') ON CONFLICT (nom) DO NOTHING;
  SELECT id INTO v_matiere_id FROM public.matieres WHERE nom = 'Français';

  -- L'établissement, on le retrouve à partir des classes déjà en base.
  SELECT count(DISTINCT etablissement_id) INTO v_nb_etabs FROM public.classes;
  IF v_nb_etabs <> 1 THEN
    RAISE EXCEPTION 'Je ne sais pas à quel établissement rattacher cette classe : j''en trouve % dans la table des classes, et il m''en faudrait exactement un.', v_nb_etabs;
  END IF;
  SELECT etablissement_id INTO v_etab_id FROM public.classes LIMIT 1;

  -- Le programme de Français de la 3ème existe-t-il déjà ?
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre = 'Français — 3ème';

  -- Non : on le crée, et la classe avec si besoin.
  IF v_programme_id IS NULL THEN
    -- La classe a pu être écrite de plusieurs façons : 3ème, 3e, Troisième.
    SELECT id INTO v_classe_id FROM public.classes
    WHERE etablissement_id = v_etab_id
      AND (nom = '3ème' OR nom ILIKE '3%me' OR nom ILIKE 'Troisi%me' OR nom = '3e')
    ORDER BY (nom = '3ème') DESC
    LIMIT 1;

    IF v_classe_id IS NULL THEN
      INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
      VALUES (v_etab_id, '3ème', '3ème', NULL)
      RETURNING id INTO v_classe_id;
      RAISE NOTICE 'La classe de 3ème n''existait pas : je viens de la créer.';
    END IF;

    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Français — 3ème',
            'Programme officiel de Français 1ère langue, classe de 3ème (MINESEC, Cameroun) — 5 modules, 40 chapitres.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de Français de la 3ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 28;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le mode impératif', 28, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 28 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 28 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Fabriquer l''impératif', 1, 'texte', '
L''impératif est le mode de l''ordre, du conseil et de la consigne. C''est aussi
le mode des notices, des recettes et des messages de santé publique — ce qui
tombe bien, puisque c''est le thème de notre module.

Et c''est une question qui tombe au BEPC : à la session **2025**, la question
II.2 portait sur la phrase « Boualem, frappe-la » et demandait le mode et le
temps du verbe, puis la réécriture à l''imparfait. Deux points, pour qui sait
reconnaître un impératif.

### Trois personnes, et pas une de plus

L''impératif n''a que **trois formes**, et aucune n''a de sujet exprimé.

> **2e personne du singulier** — *mange*
> **1re personne du pluriel** — *mangeons*
> **2e personne du pluriel** — *mangez*

Pas de *je*, pas de *il*, pas de *ils*. Pour donner un ordre à quelqu''un dont
on parle, le français emploie le subjonctif : *qu''il parte*.

### La fabrication

On part du **présent de l''indicatif** et on enlève le pronom sujet.

> tu manges → **mange**
> nous mangeons → **mangeons**
> vous mangez → **mangez**

Une seule chose change : à la deuxième personne du singulier, **les verbes du
1er groupe perdent leur -s**.

> tu manges → mange · tu parles → parle · tu vas → **va**

Et les autres groupes le gardent :

> tu prends → prends · tu finis → finis · tu viens → viens

Le verbe *aller*, bien qu''irrégulier, suit la règle du 1er groupe : *va*.

### Le -s qui revient

Devant les pronoms **en** et **y**, le -s réapparaît, pour que la liaison se
fasse.

> *Des mangues ? **Manges-en**.*
> *Au dispensaire ? **Vas-y**.*
> *Du courage ? **Aies-en**.*

Dis à voix haute « mange-en » : la bouche refuse. C''est l''oreille qui commande
cette règle, pas la grammaire.

### Les quatre irréguliers

Aucune méthode ne les donne. Il faut les savoir.

> **être** : sois, soyons, soyez
> **avoir** : aie, ayons, ayez
> **savoir** : sache, sachons, sachez
> **vouloir** : veuille, veuillons, **veuillez**

*Veuillez* est le plus utile des quatre : c''est la formule des lettres
officielles. *Veuillez agréer, Monsieur le Directeur, l''expression de…*

### L''impératif passé, en un mot

Il existe, et il est rare : *aie fini avant midi*, *soyez partis à huit
heures*. Il exprime un ordre dont l''exécution doit être achevée à un moment
donné. Sache le reconnaître, tu n''auras presque jamais à l''écrire.

---

### Exercice corrigé

*Mets ces verbes à l''impératif, aux trois personnes.*

> 1. aller — 2. prendre — 3. être — 4. manger — 5. savoir — 6. finir

**Corrigé.**

**1.** *va, allons, allez.* Le -s tombe au singulier, parce que *aller* se
comporte comme un verbe du 1er groupe. Mais : *vas-y*.

**2.** *prends, prenons, prenez.* 3e groupe : le -s reste.

**3.** *sois, soyons, soyez.* Irrégulier, à savoir par cœur.

**4.** *mange, mangeons, mangez.* Le -s tombe. Et *manges-en* devant « en ».

**5.** *sache, sachons, sachez.* Irrégulier. La forme *sachez* sert souvent
dans les consignes : *sachez reconnaître les signes du paludisme*.

**6.** *finis, finissons, finissez.* 2e groupe : le -s reste.

Trois erreurs classiques à éviter : écrire *vas* tout court, écrire *sois* avec
un -t, et écrire *veuillez* en un seul mot avec *vouloir*.
', NULL, 15),
    (v_chapitre_id, 'L''impératif : fabrication, pronoms et irréguliers', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">L&apos;impératif : trois personnes, pas de sujet, et un -s qui tombe</text>

<rect x="20" y="40" width="540" height="92" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.4"/>
<text x="36" y="60" font-size="11" font-weight="700" fill="#14532d">LA FABRICATION : on part du présent de l&apos;indicatif, on enlève le sujet</text>
<text x="48" y="80" font-size="9" fill="#166534">tu manges</text>
<text x="160" y="80" font-size="9" fill="#166534">→</text>
<text x="186" y="80" font-size="9" font-weight="700" fill="#14532d">mange</text>
<text x="280" y="80" font-size="8.5" fill="#15803d">1er groupe : le -s TOMBE à la 2e personne</text>
<text x="48" y="98" font-size="9" fill="#166534">nous mangeons</text>
<text x="160" y="98" font-size="9" fill="#166534">→</text>
<text x="186" y="98" font-size="9" font-weight="700" fill="#14532d">mangeons</text>
<text x="280" y="98" font-size="8.5" fill="#15803d">la 1re du pluriel ne change pas</text>
<text x="48" y="116" font-size="9" fill="#166534">vous mangez</text>
<text x="160" y="116" font-size="9" fill="#166534">→</text>
<text x="186" y="116" font-size="9" font-weight="700" fill="#14532d">mangez</text>
<text x="280" y="116" font-size="8.5" fill="#15803d">la 2e du pluriel non plus</text>

<rect x="20" y="140" width="268" height="82" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.4"/>
<text x="36" y="158" font-size="10" font-weight="700" fill="#78350f">LE -S QUI REVIENT</text>
<text x="36" y="176" font-size="8.5" fill="#92400e">devant les pronoms EN et Y, le -s revient</text>
<text x="36" y="194" font-size="8.5" font-style="italic" fill="#92400e">mange → manges-en · va → vas-y</text>
<text x="36" y="212" font-size="8" fill="#475569">C&apos;est l&apos;oreille qui commande : « mange-en » ne se dit pas.</text>

<rect x="296" y="140" width="264" height="82" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.4"/>
<text x="312" y="158" font-size="10" font-weight="700" fill="#7f1d1d">LES QUATRE IRRÉGULIERS</text>
<text x="312" y="176" font-size="8.5" fill="#991b1b">être : sois, soyons, soyez</text>
<text x="312" y="190" font-size="8.5" fill="#991b1b">avoir : aie, ayons, ayez</text>
<text x="312" y="204" font-size="8.5" fill="#991b1b">savoir : sache · vouloir : veuille, veuillez</text>
<text x="312" y="216" font-size="8" fill="#475569">Aucune méthode ne les donne : il faut les savoir.</text>

<rect x="20" y="230" width="540" height="100" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.4"/>
<text x="36" y="250" font-size="11" font-weight="700" fill="#1e3a8a">LA PLACE DES PRONOMS CHANGE AVEC LA NÉGATION</text>
<text x="48" y="272" font-size="9.5" font-weight="700" fill="#15803d">AFFIRMATIF : après, avec un trait d&apos;union</text>
<text x="48" y="290" font-size="9" font-style="italic" fill="#1e40af">donne-le-moi · lève-toi · parlons-en</text>
<text x="48" y="304" font-size="8" fill="#475569">et « me » devient « moi », « te » devient « toi »</text>
<text x="310" y="272" font-size="9.5" font-weight="700" fill="#b91c1c">NÉGATIF : avant, sans trait d&apos;union</text>
<text x="310" y="290" font-size="9" font-style="italic" fill="#1e40af">ne me le donne pas · ne te lève pas</text>
<text x="310" y="304" font-size="8" fill="#475569">et « moi » redevient « me », « toi » redevient « te »</text>
<text x="290" y="324" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">Mettre une phrase à la forme négative fait donc bouger trois choses à la fois.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Les pronoms, et ce que la négation leur fait', 4, 'texte', '
C''est ici que l''impératif devient difficile, et c''est ici que le BEPC vient
chercher ses points : **la place des pronoms**.

### À la forme affirmative : après, avec un trait d''union

> *Donne-**moi** ce livre.*
> *Lève-**toi**.*
> *Parlons-**en**.*
> *Prends-**le**.*

Trois choses à remarquer.

**Le trait d''union est obligatoire.** *Donne moi* sans trait d''union est une
faute, et elle est visible.

**Les pronoms *me* et *te* deviennent *moi* et *toi*.**

> *tu me donnes* → *donne-**moi*** · *tu te lèves* → *lève-**toi***

**Quand il y a deux pronoms, le COD passe devant le COI.**

> *Donne-**le**-**moi**.* — et non *donne-moi-le*.

C''est l''inverse de l''ordre habituel : *tu me le donnes*. À l''impératif
affirmatif, tout se retourne.

### À la forme négative : avant, sans trait d''union

> *Ne **me** donne pas ce livre.*
> *Ne **te** lève pas.*
> *N''en parlons pas.*
> *Ne **le** prends pas.*

Et les pronoms redeviennent *me* et *te*. Et l''ordre redevient l''ordre normal :

> *Ne **me le** donne pas.*

### Le tableau qu''il faut avoir en tête

> affirmatif : *Donne-le-moi.*
> négatif : *Ne me le donne pas.*

Entre les deux, **trois choses bougent en même temps** : la place des pronoms,
leur forme, et leur ordre. C''est pour cela que la réécriture d''un impératif
affirmatif à la forme négative est un exercice de BEPC : elle teste trois
règles d''un coup.

### Les verbes pronominaux à l''impératif

Ils suivent la même logique, et ce sont les plus demandés dans les textes de
santé.

> *Lave-toi les mains.* → *Ne te lave pas les mains.*
> *Soignons-nous.* → *Ne nous soignons pas.*
> *Reposez-vous.* → *Ne vous reposez pas.*

### Ce qui n''est pas un impératif

Attention à deux confusions qui coûtent la question du BEPC.

**Le présent de l''indicatif à la 2e personne.** *Tu manges* a un sujet.
*Mange* n''en a pas. La présence ou l''absence du sujet est le premier indice.

**L''infinitif de consigne.** Les notices écrivent souvent *Prendre un comprimé
matin et soir* : c''est un infinitif, pas un impératif. Il a la même valeur
d''ordre, mais ce n''est pas le même mode. Si le BEPC demande le mode, réponds
*infinitif*, et explique que sa valeur est injonctive.

---

### Exercice corrigé

*Mets ces phrases à la forme négative.*

> 1. *Donne-le-moi.*
> 2. *Lève-toi tôt.*
> 3. *Parlons-en demain.*
> 4. *Lavez-vous les mains.*
> 5. *Prends-en deux.*

**Corrigé.**

**1.** *Ne me le donne pas.* Les pronoms passent avant, *moi* redevient *me*, et
l''ordre se remet à l''endroit : COI puis COD.

**2.** *Ne te lève pas tôt.* *Toi* redevient *te*, et passe devant le verbe.

**3.** *N''en parlons pas demain.* Le *ne* s''élide devant *en*.

**4.** *Ne vous lavez pas les mains.* Le pronom *vous* ne change pas de forme,
mais il change de place, et le trait d''union disparaît.

**5.** *N''en prends pas deux.* Et remarque : le -s de *prends* était là parce
que c''est un verbe du 3e groupe, pas à cause du *en*.

Le numéro 1 est le seul qui fasse bouger les trois choses à la fois. C''est
celui que le BEPC choisit.
', NULL, 15),
    (v_chapitre_id, 'L''impératif au travail : le texte injonctif', 6, 'texte', '
Nous avons appris à fabriquer l''impératif. Voyons maintenant à quoi il sert, et
ce chapitre annonce déjà le suivant.

### Le texte injonctif, c''est quoi

C''est un texte qui dit **ce qu''il faut faire** : une recette, une notice de
médicament, un règlement intérieur, une affiche de prévention, un mode
d''emploi.

Il se reconnaît à quatre marques.

> des **verbes d''action** à l''impératif, à l''infinitif ou au futur ;
> la **deuxième personne**, ou aucune personne du tout ;
> des **connecteurs d''ordre** : d''abord, ensuite, puis, enfin ;
> et souvent une **mise en page** en étapes, en tirets ou en numéros.

### Les quatre façons de donner un ordre

Le même conseil de santé s''écrit de quatre façons, et le choix n''est pas
neutre.

> **impératif** — *Lavez-vous les mains avant chaque repas.*
> **infinitif** — *Se laver les mains avant chaque repas.*
> **futur** — *Vous vous laverez les mains avant chaque repas.*
> **subjonctif** — *Il faut que vous vous laviez les mains avant chaque repas.*

Quatre modes, un seul message. Mais pas le même effet.

L''**impératif** s''adresse à toi, directement. Il est chaleureux ou brutal selon
le ton, et c''est le mode de l''affiche et du conseil.

L''**infinitif** ne s''adresse à personne en particulier. Il est neutre,
impersonnel, et c''est le mode de la notice et de la recette. On ne se sent ni
visé ni commandé.

Le **futur** est plus solennel. C''est le mode du règlement et de la loi : *Les
élèves se présenteront à sept heures*. Il énonce comme un fait ce qui est un
ordre.

Le **subjonctif** passe par une obligation extérieure : *il faut que*. Il
atténue l''ordre en le rejetant sur une nécessité.

### Pourquoi cela compte pour toi

Parce que le BEPC te demandera un jour de réécrire une consigne dans un autre
mode, et parce que le chapitre 30 te fera lire un texte explicatif et
injonctif de santé publique, où il faudra justement repérer ces marques.

Et parce qu''à l''expression écrite, écrire une affiche ou un règlement te
rapporte des points si tu tiens le mode d''un bout à l''autre. Mélanger
impératif et infinitif dans la même consigne est une faute de cohérence.

### Un exemple camerounais

Voici une consigne de prévention telle qu''on la lit sur les affiches des
centres de santé :

> **Dormez sous une moustiquaire imprégnée.**
> **Videz les eaux stagnantes autour de la maison.**
> **Au premier signe de fièvre, rendez-vous au centre de santé.**

Trois impératifs, deuxième personne du pluriel, trois actions concrètes. Et
remarque l''ordre : on commence par ce qui protège, on continue par ce qui
prévient, on finit par ce qu''il faut faire quand il est trop tard. Un texte
injonctif bien écrit a une progression, lui aussi.

---

### Exercice corrigé

*Réécris cette notice aux trois autres modes, et dis à quelle situation chacun
conviendrait.*

> *Prenez un comprimé le matin et un comprimé le soir, pendant cinq jours.*

**Corrigé.**

**Infinitif.** *Prendre un comprimé le matin et un comprimé le soir, pendant
cinq jours.* C''est la forme qu''on lit sur la boîte : impersonnelle, valable
pour tout le monde, sans que personne ne soit interpellé.

**Futur.** *Vous prendrez un comprimé le matin et un comprimé le soir, pendant
cinq jours.* C''est la forme de l''ordonnance, ou de la parole du médecin : elle
énonce ce qui va se passer, avec autorité.

**Subjonctif.** *Il faut que vous preniez un comprimé le matin et un comprimé le
soir, pendant cinq jours.* C''est la forme de l''explication à un proche :
l''obligation vient du traitement, pas de celui qui parle.

Trois remarques de forme. Au subjonctif, *prendre* donne *que vous **preniez***
et non *prendiez*. Au futur, *prendre* donne *vous **prendrez***, avec deux r
qu''on oublie souvent. Et à l''infinitif, le verbe ne porte aucune marque de
personne : c''est précisément ce qui le rend impersonnel.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 28', 9, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Combien de personnes l''impératif possède-t-il ?",
      "choix": [
        "Six, comme les autres modes",
        "Trois : 2e du singulier, 1re et 2e du pluriel",
        "Deux",
        "Une seule"
      ],
      "bonne": 1,
      "explication": "Mange, mangeons, mangez. Pour donner un ordre à quelqu''un dont on parle, le français passe par le subjonctif : qu''il parte."
    },
    {
      "question": "Pourquoi écrit-on « mange » sans -s mais « manges-en » avec un -s ?",
      "choix": [
        "Par hasard",
        "Le -s tombe au singulier pour les verbes du 1er groupe, mais il revient devant les pronoms « en » et « y » pour la liaison",
        "Parce que « en » est un nom",
        "Parce que l''impératif est irrégulier"
      ],
      "bonne": 1,
      "explication": "Dis « mange-en » à voix haute : la bouche refuse. C''est l''oreille qui commande cette règle. Même chose pour « vas-y » et « aies-en »."
    },
    {
      "question": "Quels sont les quatre verbes à impératif irrégulier ?",
      "choix": [
        "Aller, venir, faire, dire",
        "Être, avoir, savoir, vouloir",
        "Prendre, mettre, partir, sortir",
        "Manger, finir, vendre, recevoir"
      ],
      "bonne": 1,
      "explication": "Sois / aie / sache / veuille. « Veuillez » est le plus utile des quatre : c''est la formule des lettres officielles."
    },
    {
      "question": "« Donne-le-moi. » Mis à la forme négative, cela donne :",
      "choix": [
        "Ne donne-le-moi pas",
        "Ne me le donne pas",
        "Ne le me donne pas",
        "Ne donne pas le moi"
      ],
      "bonne": 1,
      "explication": "Trois choses bougent en même temps : les pronoms passent devant le verbe, « moi » redevient « me », et l''ordre se remet à l''endroit — COI puis COD. C''est pour cela que le BEPC choisit cette transformation."
    },
    {
      "question": "« Prendre un comprimé matin et soir. » Quel est le mode de ce verbe ?",
      "choix": [
        "L''impératif",
        "L''infinitif, avec une valeur injonctive",
        "Le subjonctif",
        "Le participe"
      ],
      "bonne": 1,
      "explication": "La notice emploie l''infinitif, pas l''impératif. Il a la même valeur d''ordre, mais ce n''est pas le même mode : si l''examen demande le mode, réponds infinitif et précise sa valeur."
    },
    {
      "question": "Qu''est-ce qui distingue « mange » de « tu manges » au premier coup d''œil ?",
      "choix": [
        "La longueur du mot",
        "L''absence de sujet exprimé : l''impératif n''en a jamais",
        "L''accent",
        "Le temps"
      ],
      "bonne": 1,
      "explication": "C''est le premier indice, et le plus sûr. Le -s en est un second pour les verbes du 1er groupe, mais il ne vaut rien pour « prends » ou « finis »."
    },
    {
      "question": "Quel mode choisir pour un règlement intérieur d''établissement ?",
      "choix": [
        "L''impératif, qui s''adresse directement à l''élève",
        "Le futur, qui énonce comme un fait ce qui est un ordre : « les élèves se présenteront à sept heures »",
        "Le subjonctif",
        "Le conditionnel"
      ],
      "bonne": 1,
      "explication": "Chaque mode a son effet : l''impératif interpelle, l''infinitif est impersonnel et convient à la notice, le futur est solennel et convient au règlement, le subjonctif rejette l''ordre sur une nécessité extérieure."
    },
    {
      "question": "« Lave-toi les mains. » Pourquoi « toi » et non « te » ?",
      "choix": [
        "Par politesse",
        "Parce qu''à l''impératif affirmatif, « me » et « te » deviennent « moi » et « toi »",
        "Parce que le verbe est pronominal",
        "Parce que c''est le pluriel"
      ],
      "bonne": 1,
      "explication": "Et la transformation s''inverse à la forme négative : « ne te lave pas les mains ». C''est l''une des trois choses qui bougent d''un coup."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 28, Le mode impératif.';
END $fr3$;
