// Pages du volet Éducation : sommaire (rubriques dépliantes) et page d'une
// classe ou d'une filière. Les adresses sont /education, /education/<rubrique>
// et /education/classe/<classe>.
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { ArrowRight, ExternalLink, Search } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { AuthRequiredModal } from "@/components/auth-required-modal";
import { RubriquesDepliantes } from "@/components/site/volet";
import { ListeOpportunites } from "@/components/site/liste-opportunites";
import { PageBanniere } from "@/components/site/page-banniere";
import { FilAriane } from "@/components/site/fil-ariane";
import { Partager } from "@/components/site/partager";
import { BANNIERES } from "@/lib/bannieres";
import { supabase } from "@/integrations/supabase/client";
import {
  ANNEES_SUJETS,
  CONCOURS,
  ENSEIGNEMENT_GENERAL,
  PREPARATIONS_CONCOURS,
  EXAMENS_GENERAL,
  EXAMENS_TECHNIQUE,
  TECHNIQUE_COMMERCIAL,
  TECHNIQUE_INDUSTRIEL,
  TOUS_LES_PARCOURS,
  type Concours,
  type LienSujets,
  type Parcours,
  type Section,
} from "@/lib/education-structure";
import { BOURSES, CONCOURS_NATIONAUX, UNIVERSITES, type Universite } from "@/lib/mandal-sup";

function useConnecte() {
  const [connecte, setConnecte] = useState(false);
  useEffect(() => {
    void supabase.auth.getSession().then(({ data }) => setConnecte(Boolean(data.session)));
  }, []);
  return connecte;
}

// --------------------------------------------------------------- Sommaire
export type GroupeAcademie = "education" | "examens" | "orientation";

const GROUPES: Record<
  GroupeAcademie,
  { titre: string; sousTitre: string; rubriques: string[]; chemin: string }
> = {
  education: {
    titre: "Académie Éducation",
    sousTitre:
      "Enseignement général et technique : choisis ta classe ou ta filière pour voir ses matières et ses chapitres.",
    rubriques: ["general", "technique"],
    chemin: "/education",
  },
  examens: {
    titre: "Examens & Concours",
    sousTitre:
      "Anciens sujets et corrigés, concours des grandes écoles, préparation et entraînement en conditions d'examen.",
    rubriques: ["examens", "concours", "calendrier", "preparation", "entrainement"],
    chemin: "/examens-concours",
  },
  orientation: {
    titre: "Orientation & Bourses",
    sousTitre:
      "Universités et grandes écoles du Cameroun, concours nationaux, bourses d'études et fiches métiers.",
    rubriques: ["superieur", "concours-nationaux", "bourses", "orientation"],
    chemin: "/orientation-bourses",
  },
};

export function SommaireAcademie({
  groupe,
  ouverte,
}: {
  groupe: GroupeAcademie;
  ouverte?: string | undefined;
}) {
  const navigate = useNavigate();
  const ouvrirParcours = (id: string) => {
    void navigate({ to: "/education/classe/$classe", params: { classe: id } });
    window.scrollTo({ top: 0 });
  };

  const rubriques = [
    {
      id: "general",
      titre: "Enseignement général",
      resume: "Du premier cycle à la Terminale : choisis ta classe pour voir ses matières.",
      contenu: <SousRubriquesSections sections={ENSEIGNEMENT_GENERAL} onOuvrir={ouvrirParcours} />,
    },
    {
      id: "technique",
      titre: "Enseignement technique",
      resume: "Filières industrielles et commerciales, leurs spécialités et leurs matières.",
      contenu: (
        <RubriquesDepliantes
          imbriquee
          rubriques={[
            {
              id: "technique-industriel",
              titre: "Enseignement technique industriel",
              contenu: (
                <SousRubriquesSections sections={TECHNIQUE_INDUSTRIEL} onOuvrir={ouvrirParcours} />
              ),
            },
            {
              id: "technique-commercial",
              titre: "Enseignement technique commercial",
              contenu: (
                <SousRubriquesSections sections={TECHNIQUE_COMMERCIAL} onOuvrir={ouvrirParcours} />
              ),
            },
          ]}
        />
      ),
    },
    {
      id: "examens",
      titre: "Banque d'épreuves et anciens sujets",
      resume: `BEPC, CAP, Probatoire, Baccalauréat et concours, de ${ANNEES_SUJETS[ANNEES_SUJETS.length - 1]} à ${ANNEES_SUJETS[0]}, avec leurs corrigés.`,
      contenu: (
        <div className="space-y-4">
          <Button asChild className="rounded-xl font-semibold">
            <Link to="/banque-epreuves">Ouvrir la banque d'épreuves</Link>
          </Button>
          <p className="text-muted-foreground">Ou choisis directement un examen et une année :</p>
          <RubriquesDepliantes
            imbriquee
            rubriques={[
              {
                id: "examens-general",
                titre: "Enseignement général",
                contenu: <BlocExamens examens={EXAMENS_GENERAL} />,
              },
              {
                id: "examens-technique",
                titre: "Enseignement technique",
                contenu: <BlocExamens examens={EXAMENS_TECHNIQUE} />,
              },
            ]}
          />
        </div>
      ),
    },
    {
      id: "concours",
      titre: "Concours des grandes écoles",
      resume:
        "Polytechniques, médecine, grandes écoles et IUT : anciennes épreuves et préparation.",
      contenu: (
        <RubriquesDepliantes
          imbriquee
          rubriques={CONCOURS.map((c) => ({
            id: `concours-${c.sigle}`,
            titre: c.sigle,
            resume: c.nom,
            contenu: <DetailConcours concours={c} onPreparer={ouvrirParcours} />,
          }))}
        />
      ),
    },
    {
      id: "superieur",
      titre: "Universités et grandes écoles (M'Andal'Sup)",
      resume: "Universités d'État par région, leurs grandes écoles et les concours nationaux.",
      contenu: (
        <RubriquesDepliantes
          imbriquee
          rubriques={[
            ...UNIVERSITES.map((u) => ({
              id: `universite-${u.nom}`,
              titre: u.nom,
              resume: u.region,
              contenu: <DetailUniversite universite={u} />,
            })),
          ]}
        />
      ),
    },
    {
      id: "concours-nationaux",
      titre: "Concours nationaux et interministériels",
      resume:
        "Concours d'entrée dans les écoles de la fonction publique, par ministère de tutelle.",
      contenu: (
        <ul className="space-y-3">
          {CONCOURS_NATIONAUX.map((c) => (
            <li key={c.tutelle}>
              <p className="font-semibold text-foreground">{c.tutelle}</p>
              <p className="text-muted-foreground">{c.contenu}</p>
            </li>
          ))}
        </ul>
      ),
    },
    {
      id: "calendrier",
      titre: "Calendrier des concours",
      resume:
        "Dates limites et dates des épreuves, avec la source officielle et la date de vérification.",
      contenu: (
        <ListeOpportunites
          type="concours"
          vide="Aucune date de concours confirmée pour le moment : elles sont ajoutées après vérification sur les sources officielles."
          repli={
            <p className="text-muted-foreground">
              Le calendrier des concours sera publié prochainement.
            </p>
          }
        />
      ),
    },
    {
      id: "preparation",
      titre: "Préparation aux concours",
      resume: "Programmes détaillés pour préparer les concours de l'ENSPD et des IUT.",
      contenu: <GrilleParcours parcours={PREPARATIONS_CONCOURS} onOuvrir={ouvrirParcours} />,
    },
    {
      id: "entrainement",
      titre: "S'entraîner en conditions d'examen",
      resume: "Épreuves blanches et correction de copie avec Mandal IA, dans ton espace.",
      contenu: (
        <div className="space-y-3 text-muted-foreground">
          <p>
            Avec un compte gratuit, tu peux composer des épreuves blanches rédigées sur le modèle
            des vraies épreuves, puis photographier ta copie pour la faire corriger. Ces outils
            utilisent Mandal IA (service Gemini de Google), réservé aux 18 ans et plus ; les plus
            jeunes peuvent s'entraîner avec la banque d'épreuves et leurs corrigés.
          </p>
          <Button asChild className="rounded-xl font-semibold">
            <Link to="/inscription">Créer mon compte gratuit</Link>
          </Button>
        </div>
      ),
    },
    {
      id: "orientation",
      titre: "Fiches métiers et filières",
      resume: "Trouver sa voie après le BEPC, le Probatoire ou le Baccalauréat.",
      contenu: (
        <div className="space-y-3 text-muted-foreground">
          <p>
            Dans ton espace, les fiches d'orientation présentent les séries du secondaire, les
            filières de l'université et des grandes écoles, les BTS et HND et les métiers auxquels
            ils mènent. Un conseiller IA peut aussi t'aider à faire le point.
          </p>
          <Button asChild className="rounded-xl font-semibold">
            <Link to="/inscription">Créer mon compte gratuit</Link>
          </Button>
        </div>
      ),
    },
    {
      id: "bourses",
      titre: "Bourses d'études",
      resume: "Programmes de bourses pour étudier à l'étranger.",
      contenu: (
        <ListeOpportunites
          type="bourse"
          vide="Aucune bourse publiée pour le moment."
          repli={
            <div className="space-y-4">
              <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
                {BOURSES.map((b) => (
                  <div key={b.pays} className="rounded-xl bg-secondary/60 p-4">
                    <p className="font-semibold text-foreground">{b.pays}</p>
                    <ul className="mt-2 space-y-1.5">
                      {b.programmes.map((p) => (
                        <li key={p.lien}>
                          <a
                            href={p.lien}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="inline-flex items-start gap-1.5 text-primary hover:underline"
                          >
                            <ExternalLink className="mt-0.5 size-3.5 shrink-0" /> {p.nom}
                          </a>
                        </li>
                      ))}
                    </ul>
                  </div>
                ))}
              </div>
              <p className="text-xs text-muted-foreground">
                Les conditions, montants et dates limites changent chaque année : vérifie toujours
                sur le site officiel du programme avant de constituer ton dossier.
              </p>
            </div>
          }
        />
      ),
    },
  ];

  const g = GROUPES[groupe];
  const visibles = g.rubriques.flatMap((id) => rubriques.filter((r) => r.id === id));

  return (
    <>
      <PageBanniere
        banniere={
          BANNIERES[
            groupe === "orientation" ? "orientation" : groupe === "examens" ? "banque" : "education"
          ]
        }
        titre={g.titre}
        sousTitre={g.sousTitre}
        fil={[{ label: g.titre }]}
      />
      <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
        <RubriquesDepliantes rubriques={visibles} ouverte={ouverte} />
      </main>
    </>
  );
}

function SousRubriquesSections({
  sections,
  onOuvrir,
}: {
  sections: Section[];
  onOuvrir: (id: string) => void;
}) {
  return (
    <RubriquesDepliantes
      imbriquee
      rubriques={sections.map((s) => ({
        id: `section-${s.titre}`,
        titre: s.titre,
        resume: s.sousTitre,
        contenu: <GrilleParcours parcours={s.parcours} onOuvrir={onOuvrir} />,
      }))}
    />
  );
}

function GrilleParcours({
  parcours,
  onOuvrir,
}: {
  parcours: Parcours[];
  onOuvrir: (id: string) => void;
}) {
  return (
    <div className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-3">
      {parcours.map((p) => (
        <button
          key={p.id}
          type="button"
          onClick={() => onOuvrir(p.id)}
          className="group flex items-center justify-between gap-3 rounded-xl border border-border bg-white p-4 text-left transition hover:border-primary"
        >
          <span className="min-w-0">
            <span className="block font-semibold text-foreground group-hover:text-primary">
              {p.nom}
            </span>
            <span className="block text-xs text-muted-foreground">{p.sousTitre}</span>
          </span>
          <ArrowRight className="size-4 shrink-0 text-muted-foreground group-hover:text-primary" />
        </button>
      ))}
    </div>
  );
}

function AnneesSujets({ lien }: { lien: LienSujets }) {
  return (
    <div className="flex flex-wrap gap-1.5">
      {ANNEES_SUJETS.map((annee) => (
        <Link
          key={annee}
          to="/banque-epreuves"
          search={{ type: lien.type, ...(lien.q ? { q: lien.q } : {}), annee }}
          className="rounded-lg border border-border bg-white px-2.5 py-1 text-xs font-semibold text-foreground transition hover:border-primary hover:text-primary"
        >
          {annee}
        </Link>
      ))}
    </div>
  );
}

function BlocExamens({ examens }: { examens: { examen: string; liens: LienSujets[] }[] }) {
  return (
    <div className="space-y-4">
      {examens.map((e) => (
        <div key={e.examen} className="space-y-2">
          <p className="font-semibold text-foreground">{e.examen}</p>
          {e.liens.map((lien) => (
            <div key={lien.libelle} className="space-y-1">
              {e.liens.length > 1 ? (
                <p className="text-xs text-muted-foreground">{lien.libelle}</p>
              ) : null}
              <AnneesSujets lien={lien} />
            </div>
          ))}
        </div>
      ))}
    </div>
  );
}

function DetailConcours({
  concours,
  onPreparer,
}: {
  concours: Concours;
  onPreparer: (id: string) => void;
}) {
  return (
    <div className="space-y-4">
      <p className="text-xs font-semibold uppercase tracking-wide text-muted-foreground">
        {concours.categorie}
      </p>
      {concours.filieres ? (
        <div className="grid gap-3 sm:grid-cols-2">
          {concours.filieres.map((f) => (
            <div key={f.mention} className="rounded-xl bg-secondary/60 p-3">
              <p className="font-semibold text-foreground">{f.mention}</p>
              <ul className="mt-1 list-disc space-y-0.5 pl-5 text-muted-foreground">
                {f.liste.map((l) => (
                  <li key={l}>{l}</li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      ) : null}
      <div className="space-y-1.5">
        <p className="text-xs text-muted-foreground">Anciennes épreuves :</p>
        <AnneesSujets lien={{ libelle: concours.sigle, type: "Concours", q: concours.q }} />
      </div>
      {concours.preparation ? (
        <Button
          type="button"
          size="sm"
          className="rounded-xl font-semibold"
          onClick={() => onPreparer(concours.preparation!)}
        >
          Préparer ce concours
        </Button>
      ) : null}
    </div>
  );
}

function DetailUniversite({ universite: u }: { universite: Universite }) {
  return (
    <div className="space-y-4">
      <div>
        <p className="leading-relaxed text-muted-foreground">{u.presentation}</p>
        {u.site ? (
          <a
            href={u.site}
            target="_blank"
            rel="noopener noreferrer"
            className="mt-2 inline-flex items-center gap-1.5 font-semibold text-primary hover:underline"
          >
            <ExternalLink className="size-3.5" /> Site officiel
          </a>
        ) : null}
      </div>
      <div>
        <p className="font-semibold text-foreground">Grandes écoles</p>
        <ul className="mt-2 space-y-1.5">
          {u.ecoles.map((e) => (
            <li key={`${e.sigle}-${e.nom}`}>
              <span className="font-semibold">{e.sigle}</span>
              {e.sigle !== e.nom ? <span>, {e.nom}</span> : null}
              {e.precision ? <span className="text-muted-foreground"> ({e.precision})</span> : null}
              {e.lien ? (
                <a
                  href={e.lien}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="ml-1.5 inline-flex items-center gap-1 text-xs font-semibold text-primary hover:underline"
                >
                  <ExternalLink className="size-3" /> Présentation
                </a>
              ) : null}
            </li>
          ))}
        </ul>
      </div>
    </div>
  );
}

// ---------------------------------------------------- Page d'une classe
export function PageParcours({ parcours: p }: { parcours: Parcours }) {
  const connecte = useConnecte();
  const [module, setModule] = useState<string | null>(null);
  const [filtre, setFiltre] = useState("");

  const ouvrir = (titre: string) => {
    if (connecte) window.open("/etudiant/cours", "_blank", "noopener");
    else setModule(titre);
  };

  const q = filtre.trim().toLowerCase();
  const matieres = p.matieres.filter(
    (m) =>
      !q ||
      m.matiere.toLowerCase().includes(q) ||
      m.chapitres.some((c) => c.toLowerCase().includes(q)),
  );
  const categorie =
    p.type === "concours"
      ? "Concours"
      : p.type === "technique"
        ? "Enseignement technique"
        : "Enseignement général";
  const rubriqueParcours =
    p.type === "concours" ? "preparation" : p.type === "technique" ? "technique" : "general";

  return (
    <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
      <AuthRequiredModal
        isOpen={module !== null}
        onClose={() => setModule(null)}
        title={module ?? p.nom}
        levelId={p.niveauInscription}
        category="education"
      />

      <FilAriane
        etapes={[
          rubriqueParcours === "preparation"
            ? { label: "Examens & Concours", to: "/examens-concours" }
            : { label: "Académie Éducation", to: "/education" },
          rubriqueParcours === "preparation"
            ? { label: "Préparation aux concours", to: "/examens-concours/preparation" }
            : { label: categorie, to: `/education/${rubriqueParcours}` },
          { label: p.nom },
        ]}
      />

      <div className="mt-5 border-b border-border pb-6">
        <p className="text-xs font-bold uppercase tracking-wider text-primary">
          {categorie}
          {p.badge ? ` · ${p.badge}` : ""}
        </p>
        <h1 className="mt-1 font-display text-3xl font-bold tracking-tight text-navy sm:text-4xl">
          {p.nom}
        </h1>
        <p className="mt-2 text-muted-foreground">{p.sousTitre}</p>
        {p.specialites ? (
          <p className="mt-2 text-sm text-muted-foreground">
            <span className="font-semibold text-foreground">Spécialités : </span>
            {p.specialites.join(", ")}
          </p>
        ) : null}
        <Partager
          titre={`${p.nom}, M'ANDAL`}
          chemin={`/education/classe/${p.id}`}
          className="mt-4"
        />
        <div className="mt-5 flex flex-wrap gap-3">
          {connecte ? (
            <Button className="rounded-xl font-semibold" onClick={() => ouvrir(p.nom)}>
              Ouvrir mes cours
            </Button>
          ) : (
            <>
              <Button asChild className="rounded-xl font-semibold">
                <Link to="/inscription" search={{ level: p.niveauInscription }}>
                  Créer mon compte gratuit
                </Link>
              </Button>
              <Button asChild variant="outline" className="rounded-xl font-semibold">
                <Link to="/auth">Se connecter</Link>
              </Button>
            </>
          )}
        </div>
      </div>

      <div className="mt-8 flex flex-col justify-between gap-3 sm:flex-row sm:items-center">
        <h2 className="font-display text-xl font-bold text-navy">Matières</h2>
        <div className="relative w-full sm:w-72">
          <Search className="absolute left-3 top-1/2 size-4 -translate-y-1/2 text-muted-foreground" />
          <Input
            placeholder="Filtrer par matière ou chapitre"
            value={filtre}
            onChange={(e) => setFiltre(e.target.value)}
            className="rounded-xl pl-9"
          />
        </div>
      </div>

      <div className="mt-4">
        {matieres.length === 0 ? (
          <p className="text-sm text-muted-foreground">Aucune matière ne correspond.</p>
        ) : (
          <RubriquesDepliantes
            rubriques={matieres.map((m) => ({
              id: `matiere-${m.matiere}`,
              titre: m.matiere,
              resume: m.chapitres.length
                ? `${m.chapitres.length} chapitres`
                : "Programme détaillé en cours de rédaction",
              contenu: (
                <div className="space-y-3">
                  {m.description ? <p className="text-muted-foreground">{m.description}</p> : null}
                  {m.chapitres.length ? (
                    <ul className="space-y-1">
                      {m.chapitres.map((c) => (
                        <li key={c}>
                          <button
                            type="button"
                            onClick={() => ouvrir(`${m.matiere} : ${c}`)}
                            className="w-full rounded-lg px-3 py-2 text-left text-foreground transition hover:bg-secondary hover:text-primary"
                          >
                            {c}
                          </button>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <p className="text-muted-foreground">
                      Ouvre le cours depuis ton espace pour suivre les leçons déjà publiées.
                    </p>
                  )}
                </div>
              ),
            }))}
          />
        )}
      </div>
    </main>
  );
}
