-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 27 : L'accord du participe passé des verbes pronominaux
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
  WHERE programme_id = v_programme_id AND ordre = 27;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'L''accord du participe passé des verbes pronominaux', 27, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 27 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 27 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les quatre sortes de verbes pronominaux', 1, 'texte', '
Nous abordons la rubrique d''orthographe du module, et c''est la règle qui coûte
le plus de points à l''écrit : **l''accord du participe passé des verbes
pronominaux**.

Elle prépare la **question 4** de la partie II du BEPC, et elle se joue aussi
dans toute ta rédaction : à chaque fois que tu écris *elle s''est levée*, tu
appliques cette règle, bien ou mal.

### Ce qu''est un verbe pronominal

C''est un verbe qui se conjugue avec un **pronom réfléchi** de la même personne
que le sujet : *je me lave, tu te laves, il se lave, nous nous lavons*.

Trois choses sont vraies de tous, sans exception :

> ils se conjuguent **toujours avec l''auxiliaire être** aux temps composés ;
> le pronom **ne disparaît jamais** : *je me suis lavé*, et non *j''ai me lavé* ;
> et c''est ce pronom, justement, qui décide de l''accord.

### Les quatre sortes, et pourquoi il faut les distinguer

Si tous les pronominaux suivaient la même règle, ce chapitre tiendrait en trois
lignes. Le problème est qu''ils n''en suivent pas une seule. Il faut donc savoir
les reconnaître.

**1. LES ESSENTIELLEMENT PRONOMINAUX.** Le verbe n''existe pas sans son pronom.

> *se souvenir, s''enfuir, s''évanouir, se méfier, s''absenter, s''écrier,
> se moquer, s''emparer, se repentir, s''abstenir*

Essaie de dire « souvenir » tout seul comme verbe : impossible. On peut dire
*un souvenir*, qui est un nom, mais pas *je souviens*.

**2. LES PRONOMINAUX RÉFLÉCHIS.** Le sujet agit sur lui-même.

> *elle se lave* — elle lave qui ? elle-même.

**3. LES PRONOMINAUX RÉCIPROQUES.** Plusieurs sujets agissent l''un sur l''autre.

> *ils se sont battus* — chacun a battu l''autre.

**4. LES PRONOMINAUX DE SENS PASSIF.** Le sujet subit, et personne n''agit.

> *ces médicaments se vendent en pharmacie* — ils ne se vendent pas eux-mêmes :
> on les vend.

### Pourquoi cela compte

Parce que l''accord n''est pas le même :

> **essentiellement pronominal et sens passif** → accord avec le **sujet**,
> toujours, sans se poser de question ;
> **réfléchi et réciproque** → cela dépend, et c''est l''objet de la leçon
> suivante.

### Le piège du sens

Deux verbes se ressemblent et ne sont pas de la même famille.

> *elle s''est **aperçue** de son erreur* — ici « s''apercevoir de » signifie
> « se rendre compte ». Le verbe « apercevoir » existe seul, mais pas avec ce
> sens-là. On le traite comme essentiellement pronominal : **accord**.
> *elle s''est **aperçue** dans le miroir* — ici « apercevoir » garde son sens
> ordinaire, et le pronom est bien COD : **accord** aussi, mais pour une autre
> raison.

Les deux s''accordent, heureusement. Mais la raison n''est pas la même, et le
correcteur qui demande de justifier attend la bonne.

---

### Exercice corrigé

*Classe ces six verbes dans l''une des quatre familles, et dis si l''accord se
fait avec le sujet.*

> 1. Les deux sœurs **se sont téléphoné** hier soir.
> 2. La malade **s''est évanouie** dans la cour de l''hôpital.
> 3. Ces comprimés **se sont bien vendus** au marché.
> 4. Elles **se sont regardées** sans rien dire.
> 5. Il **s''est souvenu** de son rendez-vous.
> 6. Nous **nous sommes lavé** les mains avant de manger.

**Corrigé.**

**1. Réciproque.** Elles ont téléphoné **à** qui ? l''une à l''autre. Le pronom
est COI, pas COD : **pas d''accord**. *téléphoné*.

**2. Essentiellement pronominal.** « évanouir » seul n''existe pas. **Accord
avec le sujet** : *évanouie*, féminin singulier.

**3. Sens passif.** Les comprimés ne se vendent pas eux-mêmes. **Accord avec le
sujet** : *vendus*, masculin pluriel.

**4. Réfléchi, ou plutôt réciproque.** Elles ont regardé qui ? l''une l''autre.
COD placé avant : **accord**. *regardées*.

**5. Essentiellement pronominal.** « souvenir » comme verbe n''existe pas seul.
**Accord avec le sujet** : *souvenu*, masculin singulier.

**6. Réfléchi, mais avec un COD après.** Nous avons lavé **quoi** ? les mains.
Le COD est *les mains*, il est placé après : **pas d''accord**. *lavé*.

Le numéro 6 est celui que tout le monde rate. Retiens-le : dès qu''un nom suit
le participe, c''est lui le COD, et le participe ne bouge plus.
', NULL, 15),
    (v_chapitre_id, 'Les verbes pronominaux : l''arbre de décision', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 350" width="580" height="350">
<rect width="580" height="350" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le participe passé des verbes pronominaux : un seul arbre de décision</text>
<text x="290" y="42" text-anchor="middle" font-size="10" fill="#64748b">On ne retient pas quatre règles. On pose deux questions, dans l&apos;ordre.</text>

<rect x="150" y="56" width="280" height="38" rx="6" fill="#1e293b"/>
<text x="290" y="80" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">Le verbe existe-t-il SANS le pronom ?</text>

<line x1="220" y1="94" x2="130" y2="118" stroke="#475569" stroke-width="1.5"/>
<line x1="360" y1="94" x2="450" y2="118" stroke="#475569" stroke-width="1.5"/>
<text x="166" y="110" font-size="9" font-weight="700" fill="#b91c1c">NON</text>
<text x="408" y="110" font-size="9" font-weight="700" fill="#15803d">OUI</text>

<rect x="20" y="118" width="232" height="92" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.4"/>
<text x="36" y="138" font-size="10" font-weight="700" fill="#7f1d1d">ESSENTIELLEMENT PRONOMINAL</text>
<text x="36" y="154" font-size="8.5" fill="#991b1b">se souvenir, s&apos;enfuir, s&apos;évanouir, se méfier</text>
<text x="36" y="168" font-size="8.5" fill="#991b1b">« souvenir » tout seul n&apos;est pas un verbe.</text>
<text x="36" y="188" font-size="9.5" font-weight="700" fill="#b91c1c">ACCORD AVEC LE SUJET, toujours</text>
<text x="36" y="202" font-size="8" font-style="italic" fill="#475569">elle s&apos;est évanouie · ils se sont enfuis</text>

<rect x="300" y="118" width="260" height="38" rx="6" fill="#1e293b"/>
<text x="430" y="135" text-anchor="middle" font-size="10" font-weight="700" fill="#ffffff">Le pronom est-il COD ?</text>
<text x="430" y="149" text-anchor="middle" font-size="8.5" fill="#cbd5e1">« elle a lavé QUI ? » — et non « QUOI ? »</text>

<line x1="350" y1="156" x2="310" y2="180" stroke="#475569" stroke-width="1.5"/>
<line x1="500" y1="156" x2="520" y2="180" stroke="#475569" stroke-width="1.5"/>
<text x="318" y="172" font-size="9" font-weight="700" fill="#15803d">OUI</text>
<text x="500" y="172" font-size="9" font-weight="700" fill="#b91c1c">NON</text>

<rect x="268" y="180" width="150" height="90" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.4"/>
<text x="282" y="198" font-size="9.5" font-weight="700" fill="#14532d">ACCORD AVEC LE SUJET</text>
<text x="282" y="216" font-size="8" font-style="italic" fill="#166534">elle s&apos;est lavée</text>
<text x="282" y="230" font-size="8" font-style="italic" fill="#166534">ils se sont battus</text>
<text x="282" y="244" font-size="8" font-style="italic" fill="#166534">elles se sont rencontrées</text>
<text x="282" y="260" font-size="7.5" fill="#475569">lavé qui ? se = elle. COD avant.</text>

<rect x="430" y="180" width="130" height="90" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.4"/>
<text x="444" y="198" font-size="9.5" font-weight="700" fill="#78350f">AUCUN ACCORD</text>
<text x="444" y="216" font-size="8" font-style="italic" fill="#92400e">elle s&apos;est lavé les mains</text>
<text x="444" y="230" font-size="8" font-style="italic" fill="#92400e">ils se sont parlé</text>
<text x="444" y="244" font-size="8" font-style="italic" fill="#92400e">elles se sont souri</text>
<text x="444" y="260" font-size="7.5" fill="#475569">lavé quoi ? les mains. se = COI.</text>

<rect x="20" y="284" width="540" height="56" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="290" y="302" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">LE PIÈGE QUI COÛTE LE PLUS DE POINTS</text>
<text x="290" y="318" text-anchor="middle" font-size="9" fill="#1e40af">« elle s&apos;est lavée » et « elle s&apos;est lavé les mains » : même verbe, même sujet, accord différent.</text>
<text x="290" y="332" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">Dès qu&apos;un complément d&apos;objet suit le participe, le pronom n&apos;est plus COD — et le participe ne bouge plus.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Le seul test qui décide : COD ou COI ?', 4, 'texte', '
Pour les réfléchis et les réciproques, tout tient à une question, et elle est
toujours la même.

### Le test, en trois gestes

**GESTE 1 — remplace l''auxiliaire *être* par *avoir*.**

> elle s''est lavée → elle **a** lavé…

Ce n''est pas du français correct, et peu importe : c''est un brouillon mental.
Le but est de retrouver la construction ordinaire du participe passé.

**GESTE 2 — pose la question *qui ?* ou *quoi ?* juste après le participe.**

> elle a lavé **qui** ? — se, c''est-à-dire elle-même.

**GESTE 3 — regarde ce que tu as trouvé.**

> Tu as trouvé le **pronom** : le pronom est COD, il est placé avant le
> participe → **accord**.
> Tu as trouvé **autre chose**, un nom placé après : c''est ce nom le COD, il
> est placé après → **pas d''accord**.
> Tu n''as rien trouvé parce que le verbe se construit avec **à** : le pronom
> est COI → **pas d''accord**.

### Les trois cas, côte à côte

> *Elle s''est **lavée**.*
> lavé qui ? se = elle. COD avant. **Accord.**

> *Elle s''est **lavé** les mains.*
> lavé quoi ? les mains. COD après. **Pas d''accord.** Et le pronom *se*, alors ?
> Il est COI : elle a lavé les mains **à elle-même**.

> *Elles se sont **parlé**.*
> On parle **à** quelqu''un. Le pronom est COI. **Pas d''accord.**

### La liste qu''il faut connaître

Certains verbes se construisent avec **à**, donc leur pronom est toujours COI,
donc leur participe ne s''accorde **jamais**. Ils reviennent sans cesse :

> *se parler, se téléphoner, s''écrire, se plaire, se déplaire, se mentir,
> se nuire, se succéder, se ressembler, se sourire, se suffire, se rire*

> *Elles se sont **téléphoné**.* — on téléphone à quelqu''un.
> *Ils se sont **souri**.* — on sourit à quelqu''un.
> *Les années se sont **succédé**.* — on succède à quelque chose.

Douze verbes. Apprends-les, et tu auras réglé un tiers des pièges.

### Le cas qui se corse : le pronom relatif *que*

> *Les médicaments **qu''**elle s''est **procurés** coûtent cher.*

Deux candidats au rôle de COD : le pronom *se*, et le relatif *que*. Lequel ?
Procuré **quoi** ? — *que*, mis pour *les médicaments*. C''est donc *que* le COD,
il est placé avant le participe : **accord avec son antécédent**, masculin
pluriel. *procurés*.

Le pronom *se*, lui, est COI : elle s''est procuré les médicaments **à
elle-même**.

---

### Exercice corrigé

*Écris la terminaison du participe, et justifie en une ligne.*

> 1. Elle s''est coupé… le doigt en préparant le repas.
> 2. Elles se sont écrit… pendant deux ans.
> 3. La fillette s''est brûlé… avec de l''eau chaude.
> 4. Les deux équipes se sont affronté… samedi.
> 5. Les lettres qu''elles se sont envoyé… ont disparu.
> 6. Elle s''est rendu… compte de son erreur.

**Corrigé.**

**1. coupé.** Coupé quoi ? *le doigt*, placé après. Pas d''accord.

**2. écrit.** On écrit **à** quelqu''un. Le pronom est COI. Pas d''accord.

**3. brûlée.** Brûlé qui ? *se*, c''est-à-dire la fillette. COD avant. Accord au
féminin singulier. Compare avec *elle s''est brûlé la main* : là, pas d''accord.

**4. affrontées.** Affronté qui ? *se*, l''une l''autre. COD avant. Accord au
féminin pluriel.

**5. envoyées.** Envoyé quoi ? *que*, mis pour *les lettres*, placé avant.
Accord avec l''antécédent, féminin pluriel. Le pronom *se* est COI.

**6. rendu.** *Se rendre compte* est une locution figée : *compte* est le COD et
il suit. Pas d''accord. On écrit *elle s''est rendu compte*, jamais *rendue*.
', NULL, 15),
    (v_chapitre_id, 'Dix phrases pour ne plus se tromper', 6, 'texte', '
La règle est comprise. Ce qui reste, c''est la vitesse : au BEPC, tu ne peux pas
dérouler trois gestes pour chaque participe. Il faut que certains cas soient
devenus automatiques.

### Les dix phrases à retenir par cœur

Ce ne sont pas dix règles. Ce sont dix phrases-types, et chaque piège du BEPC
ressemble à l''une d''elles.

> 1. *Elle s''est **lavée**.* — réfléchi sans complément : accord.
> 2. *Elle s''est **lavé** les mains.* — un nom suit : pas d''accord.
> 3. *Elles se sont **parlé**.* — verbe en « à » : pas d''accord.
> 4. *Ils se sont **battus**.* — réciproque direct : accord.
> 5. *Elle s''est **évanouie**.* — essentiellement pronominal : accord.
> 6. *Ces livres se sont bien **vendus**.* — sens passif : accord.
> 7. *Elle s''est **rendu** compte.* — locution figée : jamais d''accord.
> 8. *Les lettres qu''elles se sont **écrites**…* — attention : *écrire une
>    lettre* est direct ici, le relatif *que* est COD, donc accord. Mais
>    *elles se sont **écrit*** sans complément reste invariable.
> 9. *Elle s''est **permis** de partir.* — *permis quoi ?* de partir, après :
>    pas d''accord.
> 10. *Elles se sont **succédé** au pouvoir.* — succéder **à** : pas d''accord.

La huitième mérite qu''on s''y arrête, parce qu''elle a l''air de contredire la
troisième. *S''écrire* est dans la liste des verbes en « à » : *elles se sont
écrit* ne s''accorde pas. Mais si l''on précise **quoi**, et que ce quoi est
placé avant sous la forme d''un relatif, alors ce relatif est COD et il commande
l''accord. Le pronom *se*, lui, reste COI dans les deux cas.

### Ce que le correcteur regarde

Dans la question 4 du BEPC, on te demande souvent la **nature et la fonction**
d''un mot souligné, ou une **réécriture** qui change le genre ou le nombre du
sujet. Les deux font tomber la règle des pronominaux.

> *Pierre s''est blessé au genou.* → réécris avec « Marie ».
> Réponse attendue : *Marie s''est blessée au genou.* Blessé qui ? *se*. COD
> avant. Accord. Et attention : *au genou* n''est pas un COD, c''est un
> complément circonstanciel de lieu. Il ne bloque rien.

C''est le piège exact : un complément après le participe ne bloque l''accord que
s''il est **COD**. *Elle s''est lavé les mains* — bloqué. *Elle s''est blessée au
genou* — pas bloqué.

### Le réflexe de relecture

Quand tu te relis, cherche les *s''est* et les *se sont*. Pour chacun, une
seconde de vérification :

> y a-t-il un nom juste après le participe ? Si oui, est-il COD ?
> le verbe se construit-il avec « à » ?

Si la réponse est non aux deux, accorde avec le sujet. Tu auras raison neuf
fois sur dix.

---

### Exercice corrigé

*Réécris les phrases en remplaçant le sujet par celui qui est indiqué.*

> 1. *Il s''est coupé en cuisinant.* → avec « elle »
> 2. *Marie s''est lavé les cheveux.* → avec « Marie et Fatou »
> 3. *Paul s''est souvenu de la date.* → avec « les infirmières »
> 4. *Le garçon s''est brûlé la main.* → avec « la fille »
> 5. *Ils se sont écrit souvent.* → avec « les deux amies »

**Corrigé.**

**1.** *Elle s''est **coupée** en cuisinant.* Coupé qui ? *se*. COD avant,
accord au féminin singulier.

**2.** *Marie et Fatou se sont **lavé** les cheveux.* Le COD est *les cheveux*,
placé après. Rien ne change, malgré le sujet au pluriel. C''est le piège : on a
envie d''écrire *lavées*.

**3.** *Les infirmières se sont **souvenues** de la date.* Essentiellement
pronominal : accord avec le sujet, féminin pluriel.

**4.** *La fille s''est **brûlé** la main.* Encore un COD après. Pas d''accord.

**5.** *Les deux amies se sont **écrit** souvent.* On écrit **à** quelqu''un,
et aucun complément d''objet direct n''apparaît. Pas d''accord.

Trois phrases sur cinq ne bougent pas. C''est exactement la proportion des
copies qui les accordent quand même.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 27', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Avec quel auxiliaire se conjuguent tous les verbes pronominaux aux temps composés ?",
      "choix": [
        "Avoir",
        "Être",
        "L''un ou l''autre selon le sens",
        "Aller"
      ],
      "bonne": 1,
      "explication": "Sans exception : je me suis lavé, elle s''est enfuie, nous nous sommes parlé. Le pronom, lui, ne disparaît jamais."
    },
    {
      "question": "« Elle s''est lavé les mains. » Pourquoi le participe ne s''accorde-t-il pas ?",
      "choix": [
        "Parce que « se laver » est essentiellement pronominal",
        "Parce que le COD est « les mains » et qu''il est placé après le participe",
        "Parce que le sujet est au singulier",
        "Parce qu''il n''y a pas de COD"
      ],
      "bonne": 1,
      "explication": "Lavé quoi ? les mains. C''est donc « les mains » le COD, et il suit le participe. Le pronom « se » n''est plus que COI : elle a lavé les mains à elle-même."
    },
    {
      "question": "Comment reconnaît-on un verbe essentiellement pronominal ?",
      "choix": [
        "Son pronom est toujours COD",
        "Le verbe n''existe pas sans son pronom : « souvenir » ou « évanouir » seuls ne sont pas des verbes",
        "Il se conjugue avec avoir",
        "Il est toujours au pluriel"
      ],
      "bonne": 1,
      "explication": "Se souvenir, s''enfuir, s''évanouir, se méfier, s''absenter. Leur participe s''accorde toujours avec le sujet, sans qu''il y ait de test à faire."
    },
    {
      "question": "« Elles se sont téléphoné. » Pourquoi « téléphoné » reste-t-il invariable ?",
      "choix": [
        "Parce que le verbe est au passé",
        "Parce qu''on téléphone À quelqu''un : le pronom est COI, jamais COD",
        "Parce que le sujet est féminin",
        "Parce que c''est un verbe du 1er groupe"
      ],
      "bonne": 1,
      "explication": "Douze verbes se construisent ainsi et ne s''accordent jamais : se parler, se téléphoner, s''écrire, se plaire, se mentir, se nuire, se succéder, se ressembler, se sourire, se suffire, se rire, se déplaire."
    },
    {
      "question": "Quelle est la première chose à faire pour appliquer le test du COD ?",
      "choix": [
        "Compter les syllabes",
        "Remplacer l''auxiliaire être par avoir, puis poser la question « qui ? » ou « quoi ? » après le participe",
        "Chercher le sujet",
        "Mettre la phrase au présent"
      ],
      "bonne": 1,
      "explication": "« Elle s''est lavée » devient « elle a lavé… » — ce n''est pas du français correct, c''est un brouillon mental qui fait réapparaître la construction ordinaire du participe passé."
    },
    {
      "question": "« Elle s''est blessée au genou. » L''accord se fait-il, et pourquoi ?",
      "choix": [
        "Non : « au genou » suit le participe",
        "Oui : « au genou » est un complément circonstanciel de lieu, pas un COD — il ne bloque donc rien",
        "Non : le verbe est pronominal",
        "Oui : tous les pronominaux s''accordent"
      ],
      "bonne": 1,
      "explication": "Un complément placé après le participe ne bloque l''accord que s''il est COD. Compare : « elle s''est lavé les mains » est bloqué, « elle s''est blessée au genou » ne l''est pas."
    },
    {
      "question": "« Elle s''est rendu compte de son erreur. » Pourquoi pas « rendue » ?",
      "choix": [
        "Parce que le sujet est singulier",
        "Parce que « se rendre compte » est une locution figée dont « compte » est le COD, placé après",
        "Parce que « rendre » est irrégulier",
        "Parce qu''il y a « de » dans la phrase"
      ],
      "bonne": 1,
      "explication": "« Compte » est le complément d''objet direct de la locution, et il suit le participe. On écrit donc toujours « elle s''est rendu compte », jamais « rendue »."
    },
    {
      "question": "« Les lettres qu''elles se sont envoyées. » Qu''est-ce qui commande l''accord ?",
      "choix": [
        "Le pronom « se »",
        "Le pronom relatif « que », mis pour « les lettres », placé avant le participe",
        "Le sujet « elles »",
        "Rien, le participe est invariable"
      ],
      "bonne": 1,
      "explication": "Envoyé quoi ? « que », mis pour « les lettres ». C''est lui le COD, il est placé avant, donc accord avec son antécédent : féminin pluriel. Le pronom « se » reste COI."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 27, L''accord du participe passé des verbes pronominaux.';
END $fr3$;
