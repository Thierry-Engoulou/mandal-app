-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 29 : La formation des mots
-- Module 4 : Bien-être et santé — 8 leçons
--
-- Version allégée : 5 leçons sur 8. Les 3 simulations de ce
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
  WHERE programme_id = v_programme_id AND ordre = 29;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La formation des mots', 29, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 29 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 29 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les trois façons de fabriquer un mot', 1, 'texte', '
Voici le chapitre de vocabulaire du module, et c''est l''un des plus rentables de
toute l''année : la **formation des mots** est explicitement nommée dans la
**question 3** de la partie II du BEPC — *nature et fonction, ou formation des
mots*. Deux points, à chaque session.

Mais l''intérêt dépasse l''examen. Savoir découper un mot, c''est pouvoir
comprendre un mot qu''on n''a jamais vu. Et dans un texte de santé, tu en
rencontreras beaucoup.

### Premier procédé : la dérivation

On part d''un mot, le **radical**, et on lui ajoute quelque chose.

> devant, un **préfixe** : *in-*, *re-*, *dé-*, *anti-*, *pré-*
> derrière, un **suffixe** : *-able*, *-tion*, *-eur*, *-ment*, *-iste*

> *soigner* → *soignant*, *soigneur*, *soigneusement*
> *guérir* → *guérison*, *guérisseur*, *inguérissable*

Et la différence entre les deux est capitale :

> **le préfixe change le SENS** et laisse la classe grammaticale intacte :
> *possible* et *impossible* sont tous deux des adjectifs ;
> **le suffixe change souvent la CLASSE** : *guérir* est un verbe,
> *guérison* est un nom, *guérissable* est un adjectif.

C''est exactement ce que la question 3 veut te faire dire.

### Deuxième procédé : la composition

On soude deux mots qui existent déjà, chacun de son côté.

> *porte* + *feuille* → **portefeuille** — soudés
> *chou* + *fleur* → **chou-fleur** — trait d''union
> *pomme* + *de* + *terre* → **pomme de terre** — séparés

Trois orthographes pour un seul procédé. Ce qui compte n''est pas la soudure,
c''est que le mot obtenu ait **un seul sens**, différent de la somme des deux.
Un *portefeuille* n''est pas une porte, et un *garde-malade* ne garde pas comme
un gardien.

Il existe aussi une composition **savante**, à partir de racines grecques ou
latines qui n''existent pas seules en français :

> *cardio-* + *-logie* → **cardiologie** — l''étude du cœur
> *gastro-* + *-ite* → **gastrite** — l''inflammation de l''estomac

### Troisième procédé : l''emprunt et l''abrègement

Le français prend des mots ailleurs et les garde :

> à l''anglais : *football, week-end, parking*
> à l''arabe : *algèbre, chiffre, sucre*
> aux langues africaines : *djembé, ndolé, makossa*

Et il raccourcit ce qui est trop long :

> *photographie* → **photo** · *automobile* → **auto** · *métropolitain* →
> **métro**

Enfin, il fabrique des **sigles**, avec les initiales :

> **SIDA**, **ONU**, **MINSANTE**, **BEPC**

Un sigle qui se prononce comme un mot ordinaire s''appelle un **acronyme** :
*SIDA* se lit « sida », pas « S-I-D-A ».

---

### Exercice corrigé

*Indique par quel procédé chacun de ces mots a été formé, et décompose-le s''il
y a lieu.*

> 1. **antipaludique** — 2. **moustiquaire** — 3. **ONU** — 4. **garde-malade**
> — 5. **télé** — 6. **ensoleillement**

**Corrigé.**

**1. antipaludique** — dérivation. Préfixe *anti-* (« contre ») + radical
*palud-* (du latin *palus*, le marais) + suffixe *-ique* (qui forme des
adjectifs). Sens : qui lutte contre le paludisme.

**2. moustiquaire** — dérivation. Radical *moustique* + suffixe *-aire*. Le
suffixe désigne ici l''objet qui sert à. Le mot est un nom féminin, ce que
beaucoup ignorent : *une* moustiquaire.

**3. ONU** — sigle, formé des initiales d''*Organisation des Nations unies*.
C''est un acronyme, puisqu''on le prononce comme un mot.

**4. garde-malade** — composition, avec trait d''union. *Garder* + *malade*. Et
remarque que le premier élément est un verbe : les composés verbe + nom sont
fréquents — *porte-monnaie*, *tire-bouchon*, *ouvre-boîte*.

**5. télé** — abrègement de *télévision*. Remarque que *télévision* est lui-même
un composé savant : *télé-* (« loin ») + *vision*.

**6. ensoleillement** — dérivation double. Préfixe *en-* + radical *soleil* +
suffixe *-ement*. Le radical a changé de forme au passage — *soleil* devient
*soleill-* — et c''est normal : le radical peut se déformer un peu.
', NULL, 15),
    (v_chapitre_id, 'La formation des mots, et les racines de la santé', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 350" width="580" height="350">
<rect width="580" height="350" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La formation des mots : trois procédés, et un mot découpé</text>

<rect x="20" y="38" width="540" height="78" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.3"/>
<text x="290" y="58" text-anchor="middle" font-size="11" font-weight="700" fill="#0f172a">DÉCOUPER UN MOT : préfixe + radical + suffixe</text>
<rect x="128" y="66" width="86" height="30" rx="4" fill="#dbeafe" stroke="#2563eb" stroke-width="1.3"/>
<text x="171" y="86" text-anchor="middle" font-size="12" font-weight="700" fill="#1e3a8a">in-</text>
<rect x="214" y="66" width="104" height="30" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="266" y="86" text-anchor="middle" font-size="12" font-weight="700" fill="#14532d">guéri</text>
<rect x="318" y="66" width="104" height="30" rx="4" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="370" y="86" text-anchor="middle" font-size="12" font-weight="700" fill="#78350f">-ssable</text>
<text x="171" y="110" text-anchor="middle" font-size="8" fill="#1e40af">préfixe : « ne pas »</text>
<text x="266" y="110" text-anchor="middle" font-size="8" fill="#166534">radical : le sens</text>
<text x="370" y="110" text-anchor="middle" font-size="8" fill="#92400e">suffixe : « que l&apos;on peut »</text>

<rect x="20" y="126" width="176" height="104" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.3"/>
<text x="34" y="146" font-size="10" font-weight="700" fill="#1e3a8a">1. LA DÉRIVATION</text>
<text x="34" y="162" font-size="8.5" fill="#1e40af">on ajoute un préfixe,</text>
<text x="34" y="175" font-size="8.5" fill="#1e40af">un suffixe, ou les deux</text>
<text x="34" y="194" font-size="8" font-style="italic" fill="#475569">soigner → soignant</text>
<text x="34" y="207" font-size="8" font-style="italic" fill="#475569">soigner → insoignable</text>
<text x="34" y="222" font-size="8" font-weight="700" fill="#2563eb">le préfixe change le SENS</text>

<rect x="202" y="126" width="176" height="104" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="216" y="146" font-size="10" font-weight="700" fill="#14532d">2. LA COMPOSITION</text>
<text x="216" y="162" font-size="8.5" fill="#166534">on soude deux mots qui</text>
<text x="216" y="175" font-size="8.5" fill="#166534">existent déjà</text>
<text x="216" y="194" font-size="8" font-style="italic" fill="#475569">porte + feuille → portefeuille</text>
<text x="216" y="207" font-size="8" font-style="italic" fill="#475569">chou-fleur · pomme de terre</text>
<text x="216" y="222" font-size="8" font-weight="700" fill="#15803d">soudé, trait d&apos;union, ou séparé</text>

<rect x="384" y="126" width="176" height="104" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="398" y="146" font-size="10" font-weight="700" fill="#78350f">3. L&apos;EMPRUNT ET L&apos;ABRÈGEMENT</text>
<text x="398" y="162" font-size="8.5" fill="#92400e">on prend ailleurs, ou</text>
<text x="398" y="175" font-size="8.5" fill="#92400e">on raccourcit</text>
<text x="398" y="194" font-size="8" font-style="italic" fill="#475569">football, djembé, taxi</text>
<text x="398" y="207" font-size="8" font-style="italic" fill="#475569">photographie → photo</text>
<text x="398" y="222" font-size="8" font-weight="700" fill="#ca8a04">sigles : SIDA, ONU, MINSANTE</text>

<rect x="20" y="240" width="540" height="100" rx="6" fill="#1e293b"/>
<text x="290" y="260" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">LES RACINES GRECQUES ET LATINES DE LA SANTÉ</text>
<text x="44" y="280" font-size="9" fill="#cbd5e1">-logie : étude de</text>
<text x="208" y="280" font-size="9" fill="#cbd5e1">-ite : inflammation</text>
<text x="380" y="280" font-size="9" fill="#cbd5e1">anti- : contre</text>
<text x="44" y="296" font-size="9" fill="#cbd5e1">-algie : douleur</text>
<text x="208" y="296" font-size="9" fill="#cbd5e1">hypo- : en dessous</text>
<text x="380" y="296" font-size="9" fill="#cbd5e1">hyper- : au-dessus</text>
<text x="44" y="312" font-size="9" fill="#cbd5e1">cardio- : cœur</text>
<text x="208" y="312" font-size="9" fill="#cbd5e1">gastro- : estomac</text>
<text x="380" y="312" font-size="9" fill="#cbd5e1">derm- : peau</text>
<text x="290" y="332" text-anchor="middle" font-size="8.5" font-style="italic" fill="#94a3b8">Avec neuf racines, tu devines « cardiologie », « gastrite », « hypertension » et « antipaludique » sans dictionnaire.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Les familles de mots, et les fausses familles', 4, 'texte', '
Les mots qui partagent un même radical forment une **famille**. Les reconnaître
permet d''orthographier un mot qu''on n''a jamais écrit, et de comprendre un mot
qu''on n''a jamais lu.

### À quoi sert une famille

**Pour l''orthographe.** Pourquoi un *t* à la fin de *lait* ? Parce que la
famille le garde : *laitier, laiterie, allaiter*. Pourquoi un *d* à *grand* ?
Parce qu''il y a *grandeur, grandir, agrandissement*.

> Tu hésites sur la lettre finale d''un mot ? Cherche un mot de sa famille où
> cette lettre s''entend.

**Pour le sens.** Tu lis *hypoglycémie* sans l''avoir jamais rencontré. Tu
connais *hypertension*, donc *hyper-* veut dire « au-dessus ». Tu en déduis que
*hypo-* dit le contraire : en dessous. Et *-émie* se retrouve dans *anémie*,
*leucémie* : cela a à voir avec le sang. Tu as deviné : le sucre est trop bas
dans le sang.

Tu n''avais pas le mot. Tu avais la famille.

### Les fausses familles

Attention : la ressemblance ne suffit pas. Deux mots peuvent commencer pareil
sans aucun lien.

> *dent, dentiste, dentition, dentaire* — vraie famille.
> *dentelle* — faux ami. Le tissu n''a rien à voir avec les dents, même si le
> mot vient bien d''une image de petites dents.

> *terre, terrain, atterrir, souterrain* — vraie famille.
> *terrible, terreur* — faux. Ces deux-là viennent de *terrere*, « effrayer ».

> *long, longueur, allonger, longtemps* — vraie famille.
> *longer* — vrai aussi. Mais *plonger* ? Non : *plomb*.

Le test est simple, et c''est un test de **sens** : si tu ne peux pas expliquer
le mot par l''idée du radical, ce n''est pas la même famille.

### Les préfixes à connaître

Une vingtaine suffisent à couvrir presque tout.

> **le contraire** : *in-* (*impossible*), *dé-* (*défaire*), *mal-*
> (*malheureux*), *a-* (*anormal*)
> **la répétition** : *re-*, *ré-* (*refaire*, *réécrire*)
> **l''opposition** : *anti-* (*antipaludique*), *contre-* (*contre-attaque*)
> **le moment** : *pré-* (*prévenir*), *post-* (*postopératoire*)
> **la quantité** : *hyper-*, *hypo-*, *poly-*, *mono-*, *bi-*, *tri-*
> **la position** : *sous-*, *sur-*, *trans-*, *inter-*

### Les suffixes, et ce qu''ils fabriquent

> **des noms d''action** : *-tion*, *-age*, *-ment* — *vaccination, dépistage,
> traitement*
> **des noms de personne** : *-eur*, *-iste*, *-ien* — *soigneur, dentiste,
> pharmacien*
> **des adjectifs** : *-able*, *-ible*, *-eux*, *-if* — *guérissable, nuisible,
> contagieux, préventif*
> **des adverbes** : *-ment* — *rapidement*

Attention à *-ment*, qui fait deux choses : dans *traitement*, c''est un nom ;
dans *rapidement*, c''est un adverbe. C''est le mot de départ qui décide : un
verbe donne un nom, un adjectif donne un adverbe.

---

### Exercice corrigé

*Dans chaque série, un mot n''appartient pas à la famille. Trouve-le et
explique.*

> 1. porter · portable · portier · portefeuille · portrait
> 2. soin · soigner · soigneux · soixante · soignant
> 3. vivre · vivant · vivace · vivier · vitrine
> 4. sang · sanguin · sanglot · ensanglanter · saignement

**Corrigé.**

**1. portrait.** Il vient de *portraire*, « tracer les traits », et non de
*porter*. Les quatre autres contiennent bien l''idée de porter : *portier*
porte les clés, *portefeuille* porte les feuilles — c''est-à-dire les billets.

**2. soixante.** Simple ressemblance sonore : le mot vient du latin *sexaginta*.
Rien à voir avec le soin.

**3. vitrine.** Elle vient de *vitre*, donc du verre. Les autres viennent tous
de *vivre* : un *vivier* est un bassin où les poissons restent vivants.

**4. sanglot.** Il vient du latin *singultus*, le hoquet. Le *g* et le *l* sont
trompeurs. Les trois autres viennent bien de *sang*, et remarque au passage
l''alternance *sang / saign-* : elle explique pourquoi on écrit *saignement*
avec un *ai*.

Dans les quatre cas, le test est le même : peux-tu expliquer le mot par l''idée
du radical ? Si tu dois forcer, c''est une fausse famille.
', NULL, 15),
    (v_chapitre_id, 'Deviner un mot de santé sans dictionnaire', 6, 'texte', '
Mettons tout cela au travail sur le vocabulaire qui nous occupe ce module :
celui du corps, de la maladie et du soin.

### Neuf racines, et des centaines de mots

La médecine a emprunté ses mots au grec et au latin. Ces racines ne vivent pas
seules en français, mais elles reviennent sans cesse.

> **cardio-** le cœur → *cardiologue, cardiaque, électrocardiogramme*
> **gastro-** l''estomac → *gastrite, gastro-entérite, gastronomie*
> **derm-** la peau → *dermatologue, épiderme, dermatose*
> **pneum-** le poumon, le souffle → *pneumonie, pneumologue*
> **hémo-, -émie** le sang → *hémorragie, hémoglobine, anémie, leucémie*
> **-algie** la douleur → *névralgie, céphalée, lombalgie*
> **-ite** l''inflammation → *hépatite, méningite, otite, appendicite*
> **-logie** l''étude de → *biologie, pathologie, épidémiologie*
> **-thérapie** le traitement → *chimiothérapie, kinésithérapie*

### La méthode, en trois questions

Devant un mot inconnu, tu poses trois questions, toujours les mêmes.

> **Quel est le radical ?** C''est lui qui porte le sens principal.
> **Y a-t-il un préfixe ?** Il modifie ce sens : contraire, répétition,
> quantité, position.
> **Que fabrique le suffixe ?** Un nom, un adjectif, une action, une personne ?

Essayons sur un mot que tu n''as sans doute jamais lu : **antipyrétique**.

> *anti-* : contre. *pyr-* : le feu — tu le connais par *pyromane*. *-ique* :
> adjectif.
> Un médicament antipyrétique lutte contre le feu du corps, c''est-à-dire
> **contre la fièvre**.

Et un deuxième : **hépatomégalie**.

> *hépat-* : le foie, comme dans *hépatite*. *méga-* : grand, comme dans
> *mégaphone*. *-ie* : nom désignant un état.
> C''est l''**augmentation du volume du foie**.

Tu n''as ouvert aucun dictionnaire.

### Ce que le BEPC demande exactement

La question 3 prend deux formes, et il faut reconnaître laquelle on te pose.

**Forme A — « Donnez la formation du mot souligné. »** On attend le procédé
nommé, puis le découpage, puis le sens des éléments.

> *Réponse type :* « *Antipaludique* est formé par dérivation : préfixe
> *anti-*, qui signifie "contre", radical *palud-*, qui renvoie au paludisme, et
> suffixe *-ique*, qui forme un adjectif. »

**Forme B — « Donnez la nature et la fonction du mot souligné. »** Là, on ne
parle plus de formation : on demande la classe grammaticale et le rôle dans la
phrase.

> *Réponse type :* « *Antipaludique* est un adjectif qualificatif, épithète du
> nom *traitement*. »

Les deux questions se ressemblent, et chaque année des élèves répondent à
l''une en croyant répondre à l''autre. Lis le verbe de la consigne : *former* ou
*être* ?

---

### Exercice corrigé

*Devine le sens de ces mots sans dictionnaire, en montrant ton raisonnement.*

> 1. **néphrologie** (sachant que *néphr-* désigne le rein)
> 2. **polyarthrite** (sachant que *arthr-* désigne l''articulation)
> 3. **hypotension**
> 4. **désinfecter**

**Corrigé.**

**1. néphrologie.** *néphr-* le rein + *-logie* l''étude de. C''est l''étude et la
médecine du rein. Et donc le médecin est un *néphrologue*, formé avec *-logue*,
qui désigne celui qui étudie.

**2. polyarthrite.** *poly-* plusieurs + *arthr-* l''articulation + *-ite*
l''inflammation. C''est une inflammation de plusieurs articulations à la fois.
Le découpage donne le sens exactement, mot pour mot.

**3. hypotension.** *hypo-* en dessous + *tension*. C''est une tension
artérielle trop basse, le contraire de l''*hypertension*. Le couple
*hyper- / hypo-* est l''un des plus rentables : il revient dans *hyperglycémie*
et *hypoglycémie*, *hyperthermie* et *hypothermie*.

**4. désinfecter.** *dés-* le contraire + *infecter*. C''est détruire ce qui
infecte. Remarque l''orthographe du préfixe : il s''écrit *dé-* devant consonne
(*défaire*) et *dés-* devant voyelle (*désinfecter*, *désodoriser*). C''est une
question de prononciation, pas une exception à retenir.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 29', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Quels sont les trois grands procédés de formation des mots ?",
      "choix": [
        "La conjugaison, l''accord, la déclinaison",
        "La dérivation, la composition, l''emprunt et l''abrègement",
        "Le préfixe, le radical, le suffixe",
        "Le nom, le verbe, l''adjectif"
      ],
      "bonne": 1,
      "explication": "Préfixe, radical et suffixe ne sont pas des procédés : ce sont les morceaux que la dérivation manipule."
    },
    {
      "question": "Quelle est la différence d''effet entre un préfixe et un suffixe ?",
      "choix": [
        "Aucune",
        "Le préfixe change le sens et laisse la classe grammaticale ; le suffixe change souvent la classe",
        "Le préfixe est toujours latin",
        "Le suffixe est toujours court"
      ],
      "bonne": 1,
      "explication": "« possible » et « impossible » sont deux adjectifs. Mais « guérir » est un verbe, « guérison » un nom et « guérissable » un adjectif : c''est le suffixe qui a tout fait."
    },
    {
      "question": "Que signifie le suffixe « -ite » dans « hépatite », « méningite », « otite » ?",
      "choix": [
        "Le traitement",
        "L''inflammation",
        "L''étude",
        "La douleur"
      ],
      "bonne": 1,
      "explication": "Inflammation du foie, des méninges, de l''oreille. Et « -algie » dit la douleur, « -logie » l''étude, « -thérapie » le traitement."
    },
    {
      "question": "« Portrait » appartient-il à la famille de « porter » ?",
      "choix": [
        "Oui, puisqu''il commence pareil",
        "Non : il vient de « portraire », tracer les traits — la ressemblance est trompeuse",
        "Oui, parce qu''on porte un portrait",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Le test est un test de sens : si tu ne peux pas expliquer le mot par l''idée du radical sans forcer, c''est une fausse famille. Comme « dentelle » et « dent », ou « sanglot » et « sang »."
    },
    {
      "question": "Comment la famille d''un mot aide-t-elle à l''orthographe ?",
      "choix": [
        "Elle ne sert qu''au sens",
        "Elle fait entendre la lettre muette : le « t » de « lait » s''entend dans « laitier »",
        "Elle donne le genre du mot",
        "Elle indique la conjugaison"
      ],
      "bonne": 1,
      "explication": "Même chose pour le « d » de « grand », qu''on entend dans « grandeur » et « grandir ». C''est le réflexe le plus utile quand on hésite sur une finale."
    },
    {
      "question": "« Antipyrétique » : que signifie ce mot, et comment le devine-t-on ?",
      "choix": [
        "Contre la douleur, de « pyr- » = douleur",
        "Contre la fièvre : « anti- » contre, « pyr- » le feu comme dans pyromane, « -ique » adjectif",
        "Contre l''infection",
        "Un type de pansement"
      ],
      "bonne": 1,
      "explication": "Trois questions suffisent devant un mot inconnu : quel radical, quel préfixe, que fabrique le suffixe. Aucun dictionnaire n''est nécessaire."
    },
    {
      "question": "« Garde-malade » est formé par quel procédé ?",
      "choix": [
        "Dérivation",
        "Composition : deux mots existants soudés par un trait d''union",
        "Emprunt",
        "Abrègement"
      ],
      "bonne": 1,
      "explication": "Et le premier élément est un verbe, ce qui est fréquent : porte-monnaie, tire-bouchon, ouvre-boîte. Ce qui compte n''est pas la soudure mais le sens unique du mot obtenu."
    },
    {
      "question": "Au BEPC, « Donnez la formation du mot souligné » et « Donnez la nature et la fonction » demandent-ils la même chose ?",
      "choix": [
        "Oui, c''est la même question",
        "Non : la première attend le procédé et le découpage, la seconde la classe grammaticale et le rôle dans la phrase",
        "Oui, mais avec un barème différent",
        "Non, la seconde n''existe pas"
      ],
      "bonne": 1,
      "explication": "La question 3 prend ces deux formes selon les sessions. Lis le verbe de la consigne — former ou être — avant de commencer à répondre."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 29, La formation des mots.';
END $fr3$;
