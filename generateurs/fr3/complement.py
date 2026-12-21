#!/usr/bin/env python3
"""Fabrique le script SQL qui pose les 25 simulations du module 4 de français.

Les huit chapitres existent déjà en base avec leurs leçons de texte, leurs
figures et leurs quiz. Ce script ne vient qu'ajouter les simulations qui
manquaient, chacune à la place qui lui était réservée.

La garde est posée leçon par leçon et non chapitre par chapitre : les
chapitres ont déjà du contenu, donc une garde au niveau du chapitre
bloquerait tout. Chaque leçon n'est écrite que si son titre n'est pas déjà
présent dans le chapitre, ce qui rend le script relançable autant de fois
qu'on veut.
"""
import os

SORTIE = "/home/claude/fr3/sql"

# Les deux orthographes du programme. Le cadratin de la seconde est le seul
# de tout le fichier : il doit rester, sinon le script ne retrouverait pas
# un programme renommé à l'ancienne.
PROGRAMME_VIRGULE = "Français, 3ème"
PROGRAMME_CADRATIN = "Français \u2014 3ème"

CHAPITRES = {
    25: "Les niveaux de langue",
    26: "Les figures de style",
    27: "L'accord du participe passé des verbes pronominaux",
    28: "Le mode impératif",
    29: "La formation des mots",
    30: "Lecture méthodique : le texte explicatif et injonctif",
    31: "Introduire et conclure une argumentation, raconter pour argumenter",
    32: "Commenter une image et introduire une citation à l'oral",
}

# chapitre -> [(ordre, titre, widget, consigne)]
LECONS = {
    25: [
        (3, "Simulation : trier par niveau de langue", "trier-niveaux-langue",
         "Neuf phrases disent trois choses, chacune de trois façons. Range chaque phrase dans son niveau, et compare les trios."),
        (5, "Simulation : le niveau que la situation demande", "niveau-selon-situation",
         "Cinq situations de la vie scolaire. Choisis le niveau qui convient, et vois pourquoi le plus élevé n'est pas toujours le bon."),
        (7, "Simulation : faire monter ou descendre une phrase", "traduire-niveau-langue",
         "Change le niveau d'une phrase sans toucher à son sens. Tu n'écris que le mot demandé, la simulation corrige et explique."),
    ],
    26: [
        (3, "Simulation : les quatre familles de figures", "familles-figures",
         "Douze figures de style à ranger dans leur famille. Si tu hésites, lis l'aide de la famille avant de choisir."),
        (5, "Simulation : nommer la figure", "nommer-la-figure",
         "Huit phrases, huit figures à reconnaître. La simulation insiste sur les deux confusions qui reviennent toujours."),
        (7, "Simulation : le moule de réponse en quatre mouvements", "effet-de-la-figure",
         "Remets dans l'ordre les quatre mouvements d'une bonne réponse. C'est le moule qui sert pour toutes les figures."),
    ],
    27: [
        (3, "Simulation : les quatre sortes de pronominaux", "sortes-pronominaux",
         "Range neuf phrases selon la sorte de verbe pronominal. Ce tri n'est pas décoratif, c'est lui qui commande l'accord."),
        (5, "Simulation : le test qui décide, COD ou COI", "test-cod-coi",
         "Suis le test en cinq étapes sur deux phrases qui ne diffèrent que par deux mots, et vois l'accord changer."),
        (7, "Simulation : accorder le participe passé", "accorder-pronominal",
         "Dix phrases rangées par paires. Compare chaque paire avant de répondre, c'est là que tout se joue."),
    ],
    28: [
        (3, "Simulation : fabriquer l'impératif", "former-imperatif",
         "Huit verbes à mettre à l'impératif. Le s qui tombe, le s qui revient devant y et en, et les quatre irréguliers."),
        (5, "Simulation : la place des pronoms", "pronoms-imperatif",
         "Six questions sur les pronoms compléments. Tout se joue entre la forme affirmative et la forme négative."),
        (7, "Simulation : passer un ordre à la forme négative", "imperatif-negatif",
         "Cinq ordres à retourner. Écris la phrase entière, la simulation te dit précisément ce qui a bougé."),
        (8, "Simulation : ce que l'impératif veut dire", "valeurs-imperatif",
         "Ordre, conseil, interdiction ou prière. Range huit phrases selon ce qu'elles font vraiment, pas selon leur forme."),
    ],
    29: [
        (3, "Simulation : les trois façons de fabriquer un mot", "fabriquer-un-mot",
         "Dérivation, composition, emprunt. Neuf mots à ranger, et un test simple pour ne plus confondre les deux premiers."),
        (5, "Simulation : les racines savantes de la santé", "racines-sante",
         "Six mots médicaux à décoder sans dictionnaire. Tu n'as pas besoin de les connaître, seulement de les découper."),
        (7, "Simulation : vraies et fausses familles", "familles-de-mots",
         "Huit paires de mots qui se ressemblent. Dis lesquelles sont de la même famille, et méfie-toi de ton œil."),
    ],
    30: [
        (3, "Simulation : explicatif ou injonctif", "explicatif-ou-injonctif",
         "Huit extraits d'une même brochure de santé. Range chacun dans son type, et regarde comment les deux s'alternent."),
        (5, "Simulation : nommer les procédés d'explication", "procedes-explicatifs",
         "Six phrases, six procédés. Repère le connecteur avant de nommer, c'est lui qui donne la réponse."),
        (7, "Simulation : la méthode, dans l'ordre", "methode-etude-texte",
         "Remets dans l'ordre les six gestes de la lecture méthodique, tels qu'ils se font le jour de l'examen."),
    ],
    31: [
        (3, "Simulation : monter une introduction", "monter-introduction",
         "Les trois morceaux d'une introduction, mélangés. Remets-les dans l'ordre, et vois ce qu'une bonne amorce remplace."),
        (5, "Simulation : monter une conclusion", "monter-conclusion",
         "Bilan, réponse, ouverture. Même travail sur la conclusion du même devoir, avec les deux fautes qui reviennent."),
        (7, "Simulation : raconter pour argumenter", "recit-qui-argumente",
         "Quatre questions sur le récit qui sert une thèse. Longueur, temps, et la phrase que tout le monde oublie."),
    ],
    32: [
        (3, "Simulation : commenter une image en quatre étapes", "lire-une-image",
         "Huit phrases d'un commentaire d'affiche. Range chacune dans son étape, et vois pourquoi l'ordre compte autant."),
        (5, "Simulation : introduire une citation", "introduire-citation",
         "Quatre questions sur l'art de citer, à l'écrit comme à l'oral. Le quatrième temps est celui qui rapporte."),
        (7, "Simulation : tenir une minute devant un jury", "minute-devant-jury",
         "Cinq moments, soixante secondes. Remets-les dans l'ordre et note le temps donné à chacun."),
    ],
}


def q(texte):
    """Une chaîne SQL : les apostrophes se doublent."""
    return texte.replace("'", "''")


def bloc_lecon(ordre, titre, widget, consigne):
    return """
  -- Ordre %d : %s
  SELECT count(*) INTO v_existe FROM public.concepts
  WHERE chapitre_id = v_chapitre_id AND titre = '%s';
  IF v_existe = 0 THEN
    INSERT INTO public.concepts
      (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes)
    VALUES (v_chapitre_id, '%s', %d, 'interactif', '{
  "widget": "%s",
  "consigne": "%s"
}', NULL, 10);
    v_posees := v_posees + 1;
  END IF;
""" % (ordre, titre, q(titre), q(titre), ordre, widget, q(consigne).replace('"', '\\"'))


def bloc_chapitre(num):
    titre = CHAPITRES[num]
    corps = "".join(bloc_lecon(*l) for l in LECONS[num])
    return """
  -- =====================================================================
  -- Chapitre %d : %s
  -- =====================================================================
  SELECT c.id INTO v_chapitre_id
  FROM public.chapitres c
  WHERE c.programme_id = v_programme_id AND c.ordre = %d;

  IF v_chapitre_id IS NULL THEN
    RAISE NOTICE 'Le chapitre %d est introuvable. Lancez d''abord seed-fr3-ch%d.sql, puis revenez ici.';
  ELSE%s  END IF;
""" % (num, q(titre), num, num, num, corps)


def main():
    os.makedirs(SORTIE, exist_ok=True)
    chapitres = "".join(bloc_chapitre(n) for n in sorted(CHAPITRES))
    total = sum(len(v) for v in LECONS.values())

    sql = """-- ---------------------------------------------------------------------------
-- M'Andal, Français de 3ème, module 4 : les 25 simulations
--
-- Les huit chapitres du module 4 sont déjà en base avec leurs leçons de
-- texte, leurs figures et leurs quiz. Il leur manquait les simulations, qui
-- attendaient que leurs composants React soient réécrits. C'est fait, et ce
-- script vient les poser à la place qui leur était réservée.
--
-- La garde est posée leçon par leçon, et non chapitre par chapitre. Les
-- chapitres ayant déjà du contenu, une garde au niveau du chapitre
-- bloquerait tout le script. Ici chaque leçon regarde si son titre existe
-- déjà, et ne s'écrit que s'il manque.
--
-- Vous pouvez donc le lancer autant de fois que vous voulez : la deuxième
-- fois, il n'ajoute rien et vous le dit.
--
-- Si un chapitre manque en base, le script ne s'arrête pas pour autant. Il
-- vous signale lequel et continue avec les autres.
-- ---------------------------------------------------------------------------
DO $fr3comp$
DECLARE
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_existe int;
  v_combien int;
  v_posees int := 0;
BEGIN
  -- Le programme a été renommé en cours de route : il s'appelle aujourd'hui
  -- « %s » mais s'écrivait autrefois avec un tiret long. On accepte les deux,
  -- faute de quoi on risquerait d'en créer un second.
  SELECT count(*) INTO v_combien FROM public.programmes p
  WHERE p.titre IN ('%s', '%s');

  IF v_combien = 0 THEN
    RAISE EXCEPTION 'Je ne retrouve pas le programme de Français de 3ème. Lancez d''abord les scripts du module 4, dans le dossier 11-francais-3eme-module4.';
  END IF;

  -- Deux programmes portant les deux orthographes, ce serait le signe que le
  -- renommage a laissé un doublon derrière lui. Mieux vaut s'arrêter que de
  -- poser les leçons dans le mauvais.
  IF v_combien > 1 THEN
    RAISE EXCEPTION 'Attention : je trouve %% programmes de Français de 3ème en base, sous les deux orthographes. Il faut fusionner les doublons avant de charger quoi que ce soit, sinon les leçons iront dans le mauvais.', v_combien;
  END IF;

  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('%s', '%s');
%s
  -- ---------------------------------------------------------------------
  -- Le mot de la fin
  -- ---------------------------------------------------------------------
  IF v_posees = 0 THEN
    RAISE NOTICE 'Rien à faire : les %d simulations étaient déjà en place. Le script n''a rien ajouté.';
  ELSE
    RAISE NOTICE 'C''est fait : %% simulations posées sur les %d attendues.', v_posees;
  END IF;
END $fr3comp$;
""" % (PROGRAMME_VIRGULE, q(PROGRAMME_VIRGULE), q(PROGRAMME_CADRATIN), q(PROGRAMME_VIRGULE), q(PROGRAMME_CADRATIN), chapitres, total, total)

    # Deux contrôles avant d'écrire, pour ne pas livrer un fichier cassé.
    assert sql.count("DO $fr3comp$") == 1, "le marqueur d'ouverture doit être unique"
    assert sql.count("$fr3comp$") == 2, "le bloc s'ouvre et se ferme, donc deux marqueurs"
    assert sql.count("\u2014") == 2, "deux cadratins, ceux de l'ancien titre du programme"
    assert sql.count("'interactif'") == total, "il manque des simulations"

    chemin = os.path.join(SORTIE, "complement-fr3-module4-simulations.sql")
    open(chemin, "w", encoding="utf-8").write(sql)
    print("Écrit : %s" % chemin)
    print("%d simulations, %d octets." % (total, len(sql.encode("utf-8"))))
    for n in sorted(LECONS):
        print("  chapitre %d : %d simulations, aux ordres %s"
              % (n, len(LECONS[n]), ", ".join(str(l[0]) for l in LECONS[n])))


if __name__ == "__main__":
    main()
