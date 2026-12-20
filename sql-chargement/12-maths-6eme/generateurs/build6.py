# -*- coding: utf-8 -*-
"""Fabrique les fichiers SQL des chapitres de mathématiques de 6ème.

Un fichier par chapitre, autonome, relançable sans rien dupliquer.
Convention de nommage des programmes : « Mathématiques, 6ème », avec une
virgule — c'est ainsi que la base les écrit depuis décembre.
"""
import json
import os
import re

OUT = "/home/claude/m6/sql"
TAG = "m6"
PROGRAMME = "Mathématiques, 6ème"
CLASSE = "6ème"
MATIERE = "Mathématiques"
DESCRIPTION = (
    "Programme officiel de mathématiques, classe de 6ème (MINESEC, Cameroun) — "
    "4 modules, 17 chapitres, 100 heures."
)

M1 = "Module 1 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions"
M2 = "Module 2 : Organisation et gestion des données"
M3 = "Module 3 : Configurations et transformations élémentaires du plan"
M4 = "Module 4 : Solides de l'espace"

TITRES = {
    1: "L'ensemble ℕ des nombres entiers naturels",
    2: "Les droites du plan",
    3: "Les nombres décimaux arithmétiques",
    4: "Les segments",
    5: "Les cercles",
    6: "Les fractions",
    7: "Les angles",
    8: "Les triangles",
    9: "Les nombres décimaux relatifs",
    10: "Les figures symétriques par rapport à un point",
    11: "La symétrie orthogonale",
    12: "Les parallélogrammes",
    13: "Le cube et le pavé droit",
    14: "Le cylindre de révolution",
    15: "Le repérage d'un point sur une droite",
    16: "Le calcul littéral",
    17: "La proportionnalité",
}

MODULE = {
    1: M1, 3: M1, 6: M1, 9: M1, 16: M1,
    17: M2,
    2: M3, 4: M3, 5: M3, 7: M3, 8: M3, 10: M3, 11: M3, 12: M3, 15: M3,
    13: M4, 14: M4,
}


# --------------------------------------------------------------- les leçons

def _q(s):
    """Met une chaîne au format SQL : apostrophes doublées."""
    return "'" + s.replace("'", "''") + "'"


def texte(titre, corps, duree=12):
    return {"titre": titre, "type": "texte", "contenu": corps.strip("\n"), "duree": duree}


def figure(titre, svg, duree=6):
    assert 'xmlns="http://www.w3.org/2000/svg"' in svg, f"{titre} : xmlns manquant"
    nu = re.sub(r"&(apos|amp|quot|lt|gt|#\d+);", "", svg)
    assert "&" not in nu, f"{titre} : esperluette non échappée dans le SVG"
    return {"titre": titre, "type": "figure", "contenu": svg.strip(), "duree": duree}


def interactif(titre, widget, consigne, duree=10):
    assert re.fullmatch(r"[a-z0-9-]+", widget), f"{titre} : nom de widget invalide"
    return {
        "titre": titre,
        "type": "interactif",
        "contenu": json.dumps(
            {"widget": widget, "consigne": consigne}, ensure_ascii=False, indent=2
        ),
        "duree": duree,
    }


def quiz(titre, questions, duree=8):
    for i, q in enumerate(questions, 1):
        assert 0 <= q["bonne"] < len(q["choix"]), f"{titre} q{i} : bonne réponse hors liste"
        assert len(set(q["choix"])) == len(q["choix"]), f"{titre} q{i} : choix en double"
        assert q.get("explication"), f"{titre} q{i} : explication manquante"
    return {
        "titre": titre,
        "type": "quiz",
        "contenu": json.dumps(
            {"titre": titre, "questions": questions}, ensure_ascii=False, indent=2
        ),
        "duree": duree,
    }


# ------------------------------------------------------------ l'écriture

ENTETE = """-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre {num} : {titre}
-- {module} — {n} leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO ${tag}$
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
  INSERT INTO public.matieres (nom) VALUES ({matiere}) ON CONFLICT (nom) DO NOTHING;
  SELECT id INTO v_matiere_id FROM public.matieres WHERE nom = {matiere};

  -- L'établissement, on le retrouve à partir des classes déjà en base.
  SELECT count(DISTINCT etablissement_id) INTO v_nb_etabs FROM public.classes;
  IF v_nb_etabs <> 1 THEN
    RAISE EXCEPTION 'Je ne sais pas à quel établissement rattacher cette classe : j''en trouve % dans la table des classes, et il m''en faudrait exactement un.', v_nb_etabs;
  END IF;
  SELECT etablissement_id INTO v_etab_id FROM public.classes LIMIT 1;

  -- La classe de 6ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = {classe} OR nom ILIKE '6%me' OR nom = '6e' OR nom ILIKE 'Sixi%me')
  ORDER BY (nom = {classe}) DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, {classe}, {classe}, NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 6ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ({programme}, {programme_tiret});

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, {programme}, {description})
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 6ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = {num};

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, {titre_sql}, {num}, {module_sql})
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre {num} créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre {num} a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
"""


def ecrire(num, concepts):
    """Écrit le fichier SQL d'un chapitre. Le quiz passe toujours en dernier."""
    quizzes = [c for c in concepts if c["type"] == "quiz"]
    autres = [c for c in concepts if c["type"] != "quiz"]
    concepts = autres + quizzes

    # Une simulation par leçon de cours : on compte et on prévient.
    cours = [c for c in concepts if c["type"] == "texte"]
    sims = [c for c in concepts if c["type"] == "interactif"]
    if len(sims) < len(cours):
        print(
            f"  ⚠ chapitre {num} : {len(cours)} leçons de cours pour seulement "
            f"{len(sims)} simulations"
        )

    titre = TITRES[num]
    module = MODULE[num]
    corps = ENTETE.format(
        num=num,
        titre=titre,
        module=module,
        n=len(concepts),
        tag=TAG,
        matiere=_q(MATIERE),
        classe=_q(CLASSE),
        programme=_q(PROGRAMME),
        programme_tiret=_q(PROGRAMME.replace(", ", " — ")),
        description=_q(DESCRIPTION),
        titre_sql=_q(titre),
        module_sql=_q(module),
    )

    lignes = []
    for i, c in enumerate(concepts, 1):
        lignes.append(
            "    (v_chapitre_id, {t}, {o}, {ty}, {c}, NULL, {d})".format(
                t=_q(c["titre"]),
                o=i,
                ty=_q(c["type"]),
                c=_q(c["contenu"]),
                d=c["duree"],
            )
        )
    corps += ",\n".join(lignes) + ";\n\n"
    corps += (
        f"  RAISE NOTICE '{len(concepts)} leçons ajoutées au chapitre {num}, "
        f"{titre.replace(chr(39), chr(39) * 2)}.';\n"
        f"END ${TAG}$;\n"
    )

    assert corps.count(f"${TAG}$") == 2, f"chapitre {num} : balise de bloc abîmée"
    assert "@@" not in corps, f"chapitre {num} : marqueur oublié"

    os.makedirs(OUT, exist_ok=True)
    chemin = os.path.join(OUT, f"seed-m6-ch{num:02d}.sql")
    with open(chemin, "w", encoding="utf-8") as f:
        f.write(corps)
    print(
        f"ch{num:02d} {titre[:44]:46s} {len(concepts)} leçons "
        f"({len(cours)} cours, {len(sims)} sim) — {os.path.getsize(chemin) // 1024} Ko"
    )
    return chemin
