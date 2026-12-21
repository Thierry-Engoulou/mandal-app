import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème, priorités, calcul littéral, proportionnalité. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */
/* 1. Les priorités opératoires                                        */
/* ------------------------------------------------------------------ */

type Calcul = {
  expr: string;
  etapes: ReadonlyArray<string>;
  juste: number;
  piege: number;
  remarque: string;
};

const CALCULS: ReadonlyArray<Calcul> = [
  {
    expr: "5 + 3 × 4",
    etapes: ["3 × 4 = 12", "5 + 12 = 17"],
    juste: 17,
    piege: 32,
    remarque:
      "De gauche à droite on trouverait 8 × 4 = 32. La multiplication passe avant l'addition.",
  },
  {
    expr: "(5 + 3) × 4",
    etapes: ["5 + 3 = 8", "8 × 4 = 32"],
    juste: 32,
    piege: 17,
    remarque: "Les parenthèses renversent l'ordre : elles passent avant tout.",
  },
  {
    expr: "20 − 6 ÷ 3",
    etapes: ["6 ÷ 3 = 2", "20 − 2 = 18"],
    juste: 18,
    piege: 4.67,
    remarque: "La division passe avant la soustraction, comme la multiplication avant l'addition.",
  },
  {
    expr: "12 − 5 + 3",
    etapes: ["12 − 5 = 7", "7 + 3 = 10"],
    juste: 10,
    piege: 4,
    remarque:
      "Addition et soustraction ont la MÊME priorité : on va de gauche à droite. Faire 5 + 3 d'abord donnerait 4, et ce serait faux.",
  },
  {
    expr: "2 × (7 − 3) + 6 ÷ 2",
    etapes: ["7 − 3 = 4", "2 × 4 = 8", "6 ÷ 2 = 3", "8 + 3 = 11"],
    juste: 11,
    piege: 7,
    remarque: "On traite les parenthèses, puis tous les produits et quotients, puis les sommes.",
  },
  {
    expr: "36 ÷ 6 × 2",
    etapes: ["36 ÷ 6 = 6", "6 × 2 = 12"],
    juste: 12,
    piege: 3,
    remarque:
      "Multiplication et division ont aussi la même priorité : gauche à droite. Faire 6 × 2 d'abord donnerait 3.",
  },
];

const CALCUL_VIDE: Calcul = CALCULS[0] ?? {
  expr: "",
  etapes: [],
  juste: 0,
  piege: 0,
  remarque: "",
};

export function PrioritesOperations() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState<number | null>(null);
  const [etape, setEtape] = useState(0);

  const c = CALCULS[rang] ?? CALCUL_VIDE;
  const correct = choix === c.juste;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-2xl font-bold text-foreground">{c.expr}</span>
      </div>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setChoix(c.juste)}
          className={choix === c.juste ? BTN_ON : BTN}
        >
          {fr(c.juste)}
        </button>
        <button
          type="button"
          onClick={() => setChoix(c.piege)}
          className={choix === c.piege ? BTN_ON : BTN}
        >
          {fr(c.piege)}
        </button>
      </div>

      {choix !== null ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? `Juste : ${fr(c.juste)}.` : `Non : le résultat est ${fr(c.juste)}.`}{" "}
            {c.remarque}
          </Verdict>

          <button
            type="button"
            disabled={etape >= c.etapes.length}
            onClick={() => setEtape((e) => e + 1)}
            className={BTN}
          >
            Dérouler le calcul, étape par étape
          </button>

          {etape > 0 ? (
            <div className="space-y-1 rounded-lg border border-border p-3 font-mono text-sm text-foreground">
              {c.etapes.slice(0, etape).map((s) => (
                <div key={s}>{s}</div>
              ))}
            </div>
          ) : null}

          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % CALCULS.length);
              setChoix(null);
              setEtape(0);
            }}
            className={BTN}
          >
            Calcul suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 2. Une expression littérale                                         */
/* ------------------------------------------------------------------ */

type Modele = "perimetre" | "achat" | "age" | "salle";

const MODELES: Record<
  Modele,
  { enonce: string; formule: string; calc: (x: number) => number; unite: string }
> = {
  perimetre: {
    enonce: "Un carré de côté c. Quel est son périmètre ?",
    formule: "P = 4 × c",
    calc: (c) => 4 * c,
    unite: "cm",
  },
  achat: {
    enonce:
      "Un cahier coûte 350 F. J'en achète n, et je paie 200 F de transport. Combien en tout ?",
    formule: "T = 350 × n + 200",
    calc: (n) => 350 * n + 200,
    unite: "F",
  },
  age: {
    enonce: "Awa a 3 ans de plus que Bela. Si Bela a b ans, quel est l'âge d'Awa ?",
    formule: "A = b + 3",
    calc: (b) => b + 3,
    unite: "ans",
  },
  salle: {
    enonce: "Une salle a r rangées de 12 places. Combien de places ?",
    formule: "N = 12 × r",
    calc: (r) => 12 * r,
    unite: "places",
  },
};

export function ExpressionsLitterales() {
  const [modele, setModele] = useState<Modele>("perimetre");
  const [x, setX] = useState(5);

  const m = MODELES[modele];

  return (
    <div className="space-y-3">
      <Choice<Modele>
        label="Situation"
        value={modele}
        onChange={setModele}
        options={[
          { value: "perimetre", label: "périmètre du carré" },
          { value: "achat", label: "achat de cahiers" },
          { value: "age", label: "âges" },
          { value: "salle", label: "places de la salle" },
        ]}
      />

      <p className="text-sm text-foreground">{m.enonce}</p>

      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="font-mono text-xl font-bold text-foreground">{m.formule}</span>
      </div>

      <Ctrl label="valeur de la lettre" value={x} min={0} max={20} step={1} onChange={setX} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="la lettre vaut" value={String(x)} />
        <Stat label="résultat" value={`${m.calc(x)} ${m.unite}`} />
      </div>

      <Verdict tone="ok">
        La formule ne change pas ; seule la lettre change de valeur. C'est tout l'intérêt : une
        seule écriture répond à une infinité de cas.
      </Verdict>

      <Verdict tone="warn">
        On écrit 4c plutôt que 4 × c, mais jamais c4. Et 4c ne veut pas dire « quarante-quelque
        chose » : le signe × est seulement sous-entendu.
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. Le tableau de proportionnalité                                   */
/* ------------------------------------------------------------------ */

const TABLEAUX: ReadonlyArray<{
  titre: string;
  x: ReadonlyArray<number>;
  y: ReadonlyArray<number>;
  propo: boolean;
  mot: string;
}> = [
  {
    titre: "Kilos d'arachides et prix payé",
    x: [1, 2, 5, 8],
    y: [600, 1200, 3000, 4800],
    propo: true,
    mot: "Chaque prix est 600 fois le poids : le coefficient est 600 F par kilo.",
  },
  {
    titre: "Âge et taille d'un enfant",
    x: [2, 4, 8, 12],
    y: [85, 100, 128, 150],
    propo: false,
    mot: "85 ÷ 2 = 42,5 mais 100 ÷ 4 = 25 : les quotients diffèrent. On ne grandit pas proportionnellement à son âge, sinon un homme de 40 ans mesurerait 17 mètres.",
  },
  {
    titre: "Durée de marche et distance, à vitesse constante",
    x: [1, 3, 4, 6],
    y: [5, 15, 20, 30],
    propo: true,
    mot: "Le coefficient est 5 km par heure. Doubler la durée double la distance.",
  },
  {
    titre: "Nombre de cahiers et prix avec 200 F de transport",
    x: [1, 2, 4, 10],
    y: [550, 900, 1600, 3700],
    propo: false,
    mot: "550 ÷ 1 = 550 mais 900 ÷ 2 = 450. Le transport fixe casse la proportionnalité : zéro cahier coûterait quand même 200 F.",
  },
];

const TABLEAU_VIDE = TABLEAUX[0] ?? { titre: "", x: [], y: [], propo: true, mot: "" };

export function TableauProportionnalite() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");
  const [quotients, setQuotients] = useState(false);

  const t = TABLEAUX[rang] ?? TABLEAU_VIDE;
  const correct = (pari === "oui") === t.propo && pari !== "";

  return (
    <div className="space-y-3">
      <p className="text-sm font-semibold text-foreground">{t.titre}</p>

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <tbody>
            <tr className="border-b border-border">
              {t.x.map((v) => (
                <td key={`x${v}`} className="px-3 py-2 font-semibold text-foreground">
                  {v}
                </td>
              ))}
            </tr>
            <tr className={quotients ? "border-b border-border" : undefined}>
              {t.y.map((v, i) => (
                <td key={`y${i}`} className="px-3 py-2 text-foreground">
                  {v}
                </td>
              ))}
            </tr>
            {quotients ? (
              <tr>
                {t.y.map((v, i) => (
                  <td key={`q${i}`} className="px-3 py-2 text-xs text-muted-foreground">
                    {fr(v / (t.x[i] ?? 1))}
                  </td>
                ))}
              </tr>
            ) : null}
          </tbody>
        </table>
      </div>

      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setPari("oui")}
          className={pari === "oui" ? BTN_ON : BTN}
        >
          proportionnel
        </button>
        <button
          type="button"
          onClick={() => setPari("non")}
          className={pari === "non" ? BTN_ON : BTN}
        >
          pas proportionnel
        </button>
        <button type="button" onClick={() => setQuotients((q) => !q)} className={BTN}>
          {quotients ? "Cacher les quotients" : "Calculer les quotients"}
        </button>
      </div>

      {pari !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {t.propo ? "C'est un tableau de proportionnalité. " : "Ce n'en est pas un. "}
            {t.mot}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % TABLEAUX.length);
              setPari("");
              setQuotients(false);
            }}
            className={BTN}
          >
            Tableau suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 4. Les pourcentages                                                 */
/* ------------------------------------------------------------------ */

export function PourcentagesConcrets() {
  const [total, setTotal] = useState(4000);
  const [taux, setTaux] = useState(15);
  const [sens, setSens] = useState<"remise" | "part" | "hausse">("remise");

  const part = (total * taux) / 100;
  const resultat = sens === "remise" ? total - part : sens === "hausse" ? total + part : part;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 70" width="100%" height="70" xmlns="http://www.w3.org/2000/svg">
        <rect
          x="10"
          y="20"
          width="300"
          height="30"
          fill="#f1f5f9"
          stroke="#64748b"
          strokeWidth="1.2"
        />
        <rect x="10" y="20" width={(300 * taux) / 100} height="30" fill="#93c5fd" />
        <text x="160" y="40" textAnchor="middle" fontSize="12" fontWeight="700" fill="#0f172a">
          {taux} %
        </text>
      </svg>

      <Ctrl
        label="montant de départ (F)"
        value={total}
        min={500}
        max={20000}
        step={500}
        onChange={setTotal}
      />
      <Ctrl label="pourcentage" value={taux} min={1} max={100} step={1} onChange={setTaux} />

      <Choice<"remise" | "part" | "hausse">
        label="La question"
        value={sens}
        onChange={setSens}
        options={[
          { value: "part", label: "combien font x % ?" },
          { value: "remise", label: "prix après remise" },
          { value: "hausse", label: "prix après hausse" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={`${taux} % de ${total}`} value={`${fr(part)} F`} />
        <Stat
          label={sens === "part" ? "la part" : sens === "remise" ? "à payer" : "nouveau prix"}
          value={`${fr(resultat)} F`}
        />
      </div>

      <Verdict tone="ok">
        {taux} % de {total} = ({total} × {taux}) ÷ 100 = {fr(part)} F.
        {sens === "remise"
          ? ` On paie donc ${total} − ${fr(part)} = ${fr(resultat)} F, soit ${100 - taux} % du prix de départ.`
          : sens === "hausse"
            ? ` Le nouveau prix est ${total} + ${fr(part)} = ${fr(resultat)} F, soit ${100 + taux} % du prix de départ.`
            : ""}
      </Verdict>

      <Verdict tone="warn">
        Un pourcentage n'est rien d'autre qu'une fraction de dénominateur 100 : {taux} % = {taux}
        /100. Et 50 % c'est la moitié, 25 % le quart, 10 % c'est diviser par dix, à connaître de
        tête pour vérifier ses calculs au marché.
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. Les échelles                                                     */
/* ------------------------------------------------------------------ */

export function Echelles() {
  const [denominateur, setDenominateur] = useState(100);
  const [surPlan, setSurPlan] = useState(6);
  const [sens, setSens] = useState<"vers-reel" | "vers-plan">("vers-reel");

  const reelCm = surPlan * denominateur;
  const reelM = reelCm / 100;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 130" width="100%" height="130" xmlns="http://www.w3.org/2000/svg">
        <rect
          x="20"
          y="25"
          width={surPlan * 9}
          height={surPlan * 5}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="1.6"
        />
        <text x="20" y="20" fontSize="10" fill="#1e3a8a">
          sur le plan : {surPlan} cm
        </text>
        <rect
          x="200"
          y="25"
          width={Math.min(reelM * 10, 160)}
          height={Math.min(reelM * 6, 90)}
          fill="#dcfce7"
          stroke="#15803d"
          strokeWidth="1.6"
        />
        <text x="200" y="20" fontSize="10" fill="#14532d">
          en vrai : {reelM < 1 ? `${reelCm} cm` : `${reelM} m`}
        </text>
      </svg>

      <Ctrl
        label="échelle 1 / …"
        value={denominateur}
        min={10}
        max={2000}
        step={10}
        onChange={setDenominateur}
      />
      <Ctrl
        label="mesure sur le plan (cm)"
        value={surPlan}
        min={1}
        max={14}
        step={1}
        onChange={setSurPlan}
      />

      <Choice<"vers-reel" | "vers-plan">
        label="On cherche"
        value={sens}
        onChange={setSens}
        options={[
          { value: "vers-reel", label: "la mesure réelle" },
          { value: "vers-plan", label: "la mesure sur le plan" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="échelle" value={`1 / ${denominateur}`} />
        <Stat
          label={sens === "vers-reel" ? "mesure réelle" : "mesure sur le plan"}
          value={
            sens === "vers-reel" ? (reelM < 1 ? `${reelCm} cm` : `${fr(reelM)} m`) : `${surPlan} cm`
          }
        />
      </div>

      <Verdict tone="ok">
        À l'échelle 1 / {denominateur}, 1 cm du plan représente {denominateur} cm en vrai. Donc{" "}
        {surPlan} cm du plan valent {surPlan} × {denominateur} = {reelCm} cm, soit {fr(reelM)} m.
        Pour revenir au plan, on divise par {denominateur}.
      </Verdict>

      <Verdict tone="warn">
        Plus le dénominateur est grand, plus le dessin est petit : une carte au 1 / 1 000 est bien
        plus réduite qu'un plan au 1 / 50. Et l'échelle est un tableau de proportionnalité : son
        coefficient est {denominateur}.
      </Verdict>
    </div>
  );
}
