import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde A : calcul dans R, calcul litteral, equations. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 3): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

function plusGrandCarre(n: number): number {
  let best = 1;
  for (let k = 2; k * k <= n; k += 1) {
    if (n % (k * k) === 0) best = k;
  }
  return best;
}

/* ------------------------------------------------------------------ */

const SOUS_RADICAL: ReadonlyArray<number> = [50, 72, 98, 45, 200, 147];

export function RadicauxConjugue() {
  const [rang, setRang] = useState(0);
  const [a, setA] = useState(5);
  const [b, setB] = useState(2);
  const [etape, setEtape] = useState(0);

  const n = SOUS_RADICAL[rang] ?? 50;
  const k = plusGrandCarre(n);
  const reste = n / (k * k);

  const denom = a - b;
  const possible = denom !== 0;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <div className="font-mono text-xl font-bold text-foreground">
          √{n} = {k > 1 ? `${k}√${reste}` : `√${n}`}
        </div>
        <p className="mt-1 text-xs text-muted-foreground">
          {k > 1
            ? `on extrait le plus grand carré parfait, ${k * k}`
            : "aucun carré parfait ne divise ce nombre, il est déjà simplifié"}
        </p>
      </div>

      <button
        type="button"
        onClick={() => setRang((r) => (r + 1) % SOUS_RADICAL.length)}
        className={BTN}
      >
        Radical suivant
      </button>

      <div className="h-px bg-border" />

      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <div className="font-mono text-lg text-foreground">
          3 / (√{a} − √{b})
        </div>
        {etape >= 1 ? (
          <div className="mt-2 font-mono text-sm text-muted-foreground">
            on multiplie haut et bas par √{a} + √{b}
          </div>
        ) : null}
        {etape >= 2 && possible ? (
          <div className="mt-2 font-mono text-lg text-primary">
            = 3(√{a} + √{b}) / ({a} − {b}) = 3(√{a} + √{b}) / {denom}
          </div>
        ) : null}
      </div>

      <Ctrl
        label="valeur de a"
        value={a}
        min={2}
        max={12}
        step={1}
        onChange={(v) => {
          setA(v);
          setEtape(0);
        }}
      />
      <Ctrl
        label="valeur de b"
        value={b}
        min={1}
        max={11}
        step={1}
        onChange={(v) => {
          setB(v);
          setEtape(0);
        }}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={etape >= 2}
          onClick={() => setEtape((e) => e + 1)}
          className={BTN}
        >
          Étape suivante
        </button>
        <button type="button" onClick={() => setEtape(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      <Verdict tone={possible ? "ok" : "bad"}>
        {possible
          ? `L'expression conjuguée fait disparaître les racines du dénominateur, grâce à l'identité (x + y)(x − y) = x² − y². Il reste ${a} − ${b} = ${denom}.`
          : "Avec a égal à b, le dénominateur devient nul : l'expression n'existe pas."}
      </Verdict>

      <Verdict tone="warn">
        Rappel du piège : il n'existe aucune règle pour la racine d'une somme. √(9 + 16) vaut 5, et
        non 3 + 4.
      </Verdict>
    </div>
  );
}

type Intervalle = { texte: string; min: number; max: number; ouvertG: boolean; ouvertD: boolean };

const INTERVALLES: ReadonlyArray<Intervalle> = [
  { texte: "[−2 ; 3]", min: -2, max: 3, ouvertG: false, ouvertD: false },
  { texte: "]−2 ; 3[", min: -2, max: 3, ouvertG: true, ouvertD: true },
  { texte: "]−∞ ; 1]", min: -9, max: 1, ouvertG: true, ouvertD: false },
  { texte: "[0 ; +∞[", min: 0, max: 9, ouvertG: false, ouvertD: true },
  { texte: "]1 ; 5]", min: 1, max: 5, ouvertG: true, ouvertD: false },
];

const INTERVALLE_VIDE: Intervalle = { texte: "", min: 0, max: 0, ouvertG: false, ouvertD: false };

export function ValeurAbsolueIntervalles() {
  const [x, setX] = useState(-3.5);
  const [rang, setRang] = useState(0);

  const i = INTERVALLES[rang] ?? INTERVALLE_VIDE;
  const dedans = (i.ouvertG ? x > i.min : x >= i.min) && (i.ouvertD ? x < i.max : x <= i.max);

  const px = (v: number) => 30 + ((v + 10) / 20) * 320;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <rect
          x={px(i.min)}
          y="54"
          width={px(i.max) - px(i.min)}
          height="12"
          fill="#86efac"
          opacity="0.7"
        />
        <line x1="20" y1="60" x2="370" y2="60" stroke="#334155" strokeWidth="1.8" />
        {Array.from({ length: 11 }, (_, k) => -10 + k * 2).map((c) => (
          <g key={c}>
            <line
              x1={px(c)}
              y1={c === 0 ? 52 : 56}
              x2={px(c)}
              y2={c === 0 ? 68 : 64}
              stroke="#334155"
              strokeWidth="1"
            />
            <text x={px(c)} y="82" textAnchor="middle" fontSize="9" fill="#475569">
              {c}
            </text>
          </g>
        ))}
        <circle
          cx={px(i.min)}
          cy="60"
          r="5"
          fill={i.ouvertG ? "#ffffff" : "#15803d"}
          stroke="#15803d"
          strokeWidth="2"
        />
        <circle
          cx={px(i.max)}
          cy="60"
          r="5"
          fill={i.ouvertD ? "#ffffff" : "#15803d"}
          stroke="#15803d"
          strokeWidth="2"
        />
        <line x1={px(0)} y1="100" x2={px(x)} y2="100" stroke="#b91c1c" strokeWidth="3" />
        <circle cx={px(x)} cy="100" r="5" fill="#b91c1c" />
        <text x={(px(0) + px(x)) / 2} y="118" textAnchor="middle" fontSize="10" fill="#7f1d1d">
          distance à zéro : {fr(Math.abs(x), 1)}
        </text>
        <text x={px(x)} y="134" textAnchor="middle" fontSize="10" fontWeight="700" fill="#7f1d1d">
          x = {fr(x, 1)}
        </text>
      </svg>

      <Ctrl label="valeur de x" value={x} min={-9} max={9} step={0.5} onChange={setX} />

      <Choice<string>
        label="Intervalle affiché"
        value={i.texte}
        onChange={(v) => setRang(INTERVALLES.findIndex((t) => t.texte === v))}
        options={INTERVALLES.slice(0, 3).map((t) => ({ value: t.texte, label: t.texte }))}
      />
      <Choice<string>
        label="Ou bien"
        value={i.texte}
        onChange={(v) => setRang(INTERVALLES.findIndex((t) => t.texte === v))}
        options={INTERVALLES.slice(3).map((t) => ({ value: t.texte, label: t.texte }))}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="valeur absolue de x" value={fr(Math.abs(x), 1)} />
        <Stat label={`x appartient à ${i.texte}`} value={dedans ? "oui" : "non"} />
      </div>

      <Verdict tone={x < 0 ? "warn" : "ok"}>
        {x < 0
          ? `x est négatif, donc sa valeur absolue est son opposé : ${fr(-x, 1)}. C'est pour cela que √(x²) vaut la valeur absolue de x, et non x.`
          : `x est positif ou nul, donc sa valeur absolue vaut x lui-même.`}
      </Verdict>

      <Verdict tone="ok">
        Le crochet plein inclut la borne, le crochet vide l'exclut. Devant l'infini, le crochet est
        toujours ouvert, puisque l'infini n'est pas un nombre.
      </Verdict>
    </div>
  );
}

type Identite = { nom: string; gauche: string; droite: string; aide: string };

const IDENTITES: ReadonlyArray<Identite> = [
  {
    nom: "carré d'une somme",
    gauche: "(a + b)²",
    droite: "a² + 2ab + b²",
    aide: "Le double produit 2ab est ce qu'on oublie le plus souvent.",
  },
  {
    nom: "carré d'une différence",
    gauche: "(a − b)²",
    droite: "a² − 2ab + b²",
    aide: "Seul le double produit change de signe, pas le b carré.",
  },
  {
    nom: "produit conjugué",
    gauche: "(a + b)(a − b)",
    droite: "a² − b²",
    aide: "Les deux doubles produits se compensent, il n'en reste aucun.",
  },
  {
    nom: "cube d'une somme",
    gauche: "(a + b)³",
    droite: "a³ + 3a²b + 3ab² + b³",
    aide: "Les coefficients suivent le rythme 1, 3, 3, 1.",
  },
  {
    nom: "cube d'une différence",
    gauche: "(a − b)³",
    droite: "a³ − 3a²b + 3ab² − b³",
    aide: "Les signes alternent, en commençant par un plus.",
  },
  {
    nom: "différence de deux cubes",
    gauche: "a³ − b³",
    droite: "(a − b)(a² + ab + b²)",
    aide: "Le second facteur ne se factorise pas davantage.",
  },
];

const IDENTITE_VIDE: Identite = { nom: "", gauche: "", droite: "", aide: "" };

export function ProduitsRemarquablesDegre3() {
  const [rang, setRang] = useState(0);
  const [a, setA] = useState(2);
  const [b, setB] = useState(3);
  const [montre, setMontre] = useState(false);

  const id = IDENTITES[rang] ?? IDENTITE_VIDE;

  const valeurs: Record<string, [number, number]> = {
    "(a + b)²": [(a + b) ** 2, a * a + 2 * a * b + b * b],
    "(a − b)²": [(a - b) ** 2, a * a - 2 * a * b + b * b],
    "(a + b)(a − b)": [(a + b) * (a - b), a * a - b * b],
    "(a + b)³": [(a + b) ** 3, a ** 3 + 3 * a * a * b + 3 * a * b * b + b ** 3],
    "(a − b)³": [(a - b) ** 3, a ** 3 - 3 * a * a * b + 3 * a * b * b - b ** 3],
    "a³ − b³": [a ** 3 - b ** 3, (a - b) * (a * a + a * b + b * b)],
  };
  const paire = valeurs[id.gauche] ?? [0, 0];

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="font-mono text-xl font-bold text-foreground">{id.gauche}</div>
        {montre ? <div className="mt-2 font-mono text-lg text-primary">= {id.droite}</div> : null}
      </div>

      <div className="flex flex-wrap gap-2">
        {IDENTITES.map((t, i) => (
          <button
            key={t.nom}
            type="button"
            onClick={() => {
              setRang(i);
              setMontre(false);
            }}
            className={i === rang ? BTN_ON : BTN}
          >
            {t.nom}
          </button>
        ))}
      </div>

      <Ctrl label="valeur de a" value={a} min={1} max={9} step={1} onChange={setA} />
      <Ctrl label="valeur de b" value={b} min={1} max={9} step={1} onChange={setB} />

      <button type="button" onClick={() => setMontre((m) => !m)} className={BTN}>
        {montre ? "Cacher la formule" : "Voir la formule"}
      </button>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="membre de gauche" value={String(paire[0])} />
        <Stat label="membre de droite" value={String(paire[1])} />
      </div>

      <Verdict tone={paire[0] === paire[1] ? "ok" : "bad"}>
        Les deux membres donnent {paire[0]} pour a = {a} et b = {b}. L'égalité tient pour toutes les
        valeurs, c'est ce qui en fait une identité.
      </Verdict>

      <Verdict tone="warn">{id.aide}</Verdict>
    </div>
  );
}

type Fraction = {
  expression: string;
  numerateur: string;
  denominateur: string;
  interdit: string;
  resultat: string;
};

const FRACTIONS: ReadonlyArray<Fraction> = [
  {
    expression: "(x² − 9) / (x² + 6x + 9)",
    numerateur: "(x − 3)(x + 3)",
    denominateur: "(x + 3)²",
    interdit: "x ≠ −3",
    resultat: "(x − 3) / (x + 3)",
  },
  {
    expression: "(x² − 4) / (x − 2)",
    numerateur: "(x − 2)(x + 2)",
    denominateur: "(x − 2)",
    interdit: "x ≠ 2",
    resultat: "x + 2",
  },
  {
    expression: "(4x² − 1) / (2x + 1)",
    numerateur: "(2x − 1)(2x + 1)",
    denominateur: "(2x + 1)",
    interdit: "x ≠ −0,5",
    resultat: "2x − 1",
  },
  {
    expression: "(x² + 4x + 4) / (x² − 4)",
    numerateur: "(x + 2)²",
    denominateur: "(x − 2)(x + 2)",
    interdit: "x ≠ 2 et x ≠ −2",
    resultat: "(x + 2) / (x − 2)",
  },
];

const FRACTION_VIDE: Fraction = {
  expression: "",
  numerateur: "",
  denominateur: "",
  interdit: "",
  resultat: "",
};

export function FractionRationnelle2a() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState(0);

  const f = FRACTIONS[rang] ?? FRACTION_VIDE;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="font-mono text-lg font-bold text-foreground">{f.expression}</div>
        {etape >= 1 ? (
          <div className="mt-2 font-mono text-sm text-muted-foreground">
            = {f.numerateur} / {f.denominateur}
          </div>
        ) : null}
        {etape >= 3 ? (
          <div className="mt-2 font-mono text-lg text-primary">= {f.resultat}</div>
        ) : null}
      </div>

      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={etape !== 0} onClick={() => setEtape(1)} className={BTN}>
          1. Factoriser
        </button>
        <button type="button" disabled={etape !== 1} onClick={() => setEtape(2)} className={BTN}>
          2. Chercher les valeurs interdites
        </button>
        <button type="button" disabled={etape !== 2} onClick={() => setEtape(3)} className={BTN}>
          3. Simplifier
        </button>
      </div>

      {etape >= 2 ? (
        <Verdict tone="bad">
          Condition d'existence : {f.interdit}. Sans elle, la simplification est fausse, car le
          membre de gauche n'existe pas pour cette valeur alors que celui de droite si.
        </Verdict>
      ) : null}

      {etape >= 3 ? (
        <div className="space-y-2">
          <Verdict tone="ok">
            Pour {f.interdit}, l'expression se simplifie en {f.resultat}.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % FRACTIONS.length);
              setEtape(0);
            }}
            className={BTN}
          >
            Expression suivante
          </button>
        </div>
      ) : (
        <Verdict tone="warn">
          L'ordre compte : on factorise d'abord, car les valeurs interdites se lisent sur le
          dénominateur factorisé.
        </Verdict>
      )}
    </div>
  );
}

type Forme = "produit" | "absolue" | "quotient";

export function EquationsFormes2a() {
  const [forme, setForme] = useState<Forme>("produit");
  const [c, setC] = useState(5);
  const [montre, setMontre] = useState(false);

  const titres: Record<Forme, string> = {
    produit: "(2x − 6)(x + 4) = 0",
    absolue: `|3x − 1| = ${c}`,
    quotient: "(2x − 6) / (x + 1) = 0",
  };

  const solutions: Record<Forme, string> = {
    produit: "x = 3 ou x = −4",
    absolue: c >= 0 ? `x = ${fr((1 + c) / 3, 2)} ou x = ${fr((1 - c) / 3, 2)}` : "aucune solution",
    quotient: "x = 3, acceptable car différent de −1",
  };

  const explications: Record<Forme, string> = {
    produit:
      "Un produit est nul si et seulement si l'un de ses facteurs l'est. On résout donc deux équations du premier degré.",
    absolue:
      c >= 0
        ? "Comme le second membre est positif, l'expression intérieure peut valoir c ou son opposé. D'où deux solutions."
        : "Une valeur absolue est toujours positive ou nulle : elle ne peut jamais égaler un nombre négatif.",
    quotient:
      "Un quotient est nul quand son numérateur l'est, jamais son dénominateur. On écarte d'abord la valeur interdite, ici −1, puis on vérifie que la solution ne tombe pas dessus.",
  };

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="font-mono text-xl font-bold text-foreground">{titres[forme]}</div>
        {montre ? (
          <div className="mt-2 font-mono text-lg text-primary">{solutions[forme]}</div>
        ) : null}
      </div>

      <Choice<Forme>
        label="Forme de l'équation"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setMontre(false);
        }}
        options={[
          { value: "produit", label: "produit nul" },
          { value: "absolue", label: "valeur absolue" },
          { value: "quotient", label: "quotient nul" },
        ]}
      />

      {forme === "absolue" ? (
        <Ctrl
          label="second membre c"
          value={c}
          min={-4}
          max={10}
          step={1}
          onChange={(v) => {
            setC(v);
            setMontre(false);
          }}
        />
      ) : null}

      <button type="button" onClick={() => setMontre(true)} className={BTN}>
        Résoudre
      </button>

      {montre ? (
        <Verdict tone={forme === "absolue" && c < 0 ? "bad" : "ok"}>{explications[forme]}</Verdict>
      ) : (
        <Verdict tone="warn">
          Avant de résoudre, repère la forme. Chacune a sa méthode, et les valeurs interdites se
          cherchent toujours en premier dans un quotient.
        </Verdict>
      )}
    </div>
  );
}

export function TableauSignes2a() {
  const [r1, setR1] = useState(-3);
  const [r2, setR2] = useState(2);
  const [sens, setSens] = useState<"negatif" | "positif">("negatif");

  const petit = Math.min(r1, r2);
  const grand = Math.max(r1, r2);
  const px = (v: number) => 40 + ((v + 8) / 16) * 300;

  const solution =
    sens === "negatif"
      ? `S = [${fr(petit, 0)} ; ${fr(grand, 0)}]`
      : `S = ]−∞ ; ${fr(petit, 0)}] ∪ [${fr(grand, 0)} ; +∞[`;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center font-mono text-lg font-bold text-foreground">
        (x − {fr(r1, 0)})(x − {fr(r2, 0)}) {sens === "negatif" ? "≤" : "≥"} 0
      </div>

      <svg viewBox="0 0 380 170" width="100%" height="170" xmlns="http://www.w3.org/2000/svg">
        <text x="20" y="30" fontSize="10" fill="#475569">
          x
        </text>
        <line x1="40" y1="38" x2="350" y2="38" stroke="#334155" strokeWidth="1.2" />
        <text x={px(petit)} y="30" textAnchor="middle" fontSize="10" fill="#0f172a">
          {fr(petit, 0)}
        </text>
        <text x={px(grand)} y="30" textAnchor="middle" fontSize="10" fill="#0f172a">
          {fr(grand, 0)}
        </text>
        <line x1={px(petit)} y1="38" x2={px(petit)} y2="150" stroke="#cbd5e1" strokeWidth="1" />
        <line x1={px(grand)} y1="38" x2={px(grand)} y2="150" stroke="#cbd5e1" strokeWidth="1" />

        <text x="8" y="62" fontSize="10" fill="#1e3a8a">
          x − {fr(petit, 0)}
        </text>
        <text x={(40 + px(petit)) / 2} y="62" textAnchor="middle" fontSize="13" fill="#b91c1c">
          −
        </text>
        <text
          x={(px(petit) + px(grand)) / 2}
          y="62"
          textAnchor="middle"
          fontSize="13"
          fill="#15803d"
        >
          +
        </text>
        <text x={(px(grand) + 350) / 2} y="62" textAnchor="middle" fontSize="13" fill="#15803d">
          +
        </text>

        <text x="8" y="92" fontSize="10" fill="#1e3a8a">
          x − {fr(grand, 0)}
        </text>
        <text x={(40 + px(petit)) / 2} y="92" textAnchor="middle" fontSize="13" fill="#b91c1c">
          −
        </text>
        <text
          x={(px(petit) + px(grand)) / 2}
          y="92"
          textAnchor="middle"
          fontSize="13"
          fill="#b91c1c"
        >
          −
        </text>
        <text x={(px(grand) + 350) / 2} y="92" textAnchor="middle" fontSize="13" fill="#15803d">
          +
        </text>

        <line x1="40" y1="106" x2="350" y2="106" stroke="#334155" strokeWidth="1.2" />
        <text x="8" y="128" fontSize="10" fontWeight="700" fill="#0f172a">
          produit
        </text>
        <text
          x={(40 + px(petit)) / 2}
          y="128"
          textAnchor="middle"
          fontSize="14"
          fontWeight="700"
          fill="#15803d"
        >
          +
        </text>
        <text
          x={(px(petit) + px(grand)) / 2}
          y="128"
          textAnchor="middle"
          fontSize="14"
          fontWeight="700"
          fill="#b91c1c"
        >
          −
        </text>
        <text
          x={(px(grand) + 350) / 2}
          y="128"
          textAnchor="middle"
          fontSize="14"
          fontWeight="700"
          fill="#15803d"
        >
          +
        </text>

        <rect
          x={sens === "negatif" ? px(petit) : 40}
          y="140"
          width={sens === "negatif" ? px(grand) - px(petit) : px(petit) - 40}
          height="10"
          fill="#86efac"
          opacity="0.8"
        />
        {sens === "positif" ? (
          <rect
            x={px(grand)}
            y="140"
            width={350 - px(grand)}
            height="10"
            fill="#86efac"
            opacity="0.8"
          />
        ) : null}
      </svg>

      <Ctrl label="première racine" value={r1} min={-7} max={7} step={1} onChange={setR1} />
      <Ctrl label="seconde racine" value={r2} min={-7} max={7} step={1} onChange={setR2} />

      <Choice<"negatif" | "positif">
        label="On cherche où le produit est"
        value={sens}
        onChange={setSens}
        options={[
          { value: "negatif", label: "négatif ou nul" },
          { value: "positif", label: "positif ou nul" },
        ]}
      />

      <Stat label="solution" value={solution} />

      <Verdict tone="ok">
        Le produit de deux facteurs du premier degré change de signe à chaque racine. Il est négatif
        entre les deux racines, et positif à l'extérieur.
      </Verdict>

      <Verdict tone="warn">
        Les crochets sont fermés parce que l'inégalité est large, et que les racines annulent le
        produit. Avec une inégalité stricte, ils seraient ouverts.
      </Verdict>
    </div>
  );
}

export function SystemesDeuxMethodes() {
  const [a1, setA1] = useState(2);
  const [b1, setB1] = useState(1);
  const [c1, setC1] = useState(7);
  const [a2, setA2] = useState(3);
  const [b2, setB2] = useState(-1);
  const [c2, setC2] = useState(8);

  const det = a1 * b2 - a2 * b1;
  const x = det === 0 ? 0 : (c1 * b2 - c2 * b1) / det;
  const y = det === 0 ? 0 : (a1 * c2 - a2 * c1) / det;

  const px = (v: number) => 40 + ((v + 2) / 10) * 300;
  const py = (v: number) => 170 - ((v + 2) / 10) * 150;

  function droite(a: number, b: number, c: number): string {
    if (b === 0) return a === 0 ? "" : `M ${px(c / a)} ${py(-2)} L ${px(c / a)} ${py(8)}`;
    const yg = (c - a * -2) / b;
    const yd = (c - a * 8) / b;
    return `M ${px(-2)} ${py(yg)} L ${px(8)} ${py(yd)}`;
  }

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center font-mono text-sm text-foreground">
        <div>
          {a1}x {b1 >= 0 ? "+" : "−"} {Math.abs(b1)}y = {c1}
        </div>
        <div>
          {a2}x {b2 >= 0 ? "+" : "−"} {Math.abs(b2)}y = {c2}
        </div>
      </div>

      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <line x1="30" y1={py(0)} x2="355" y2={py(0)} stroke="#cbd5e1" strokeWidth="1.2" />
        <line x1={px(0)} y1="15" x2={px(0)} y2="190" stroke="#cbd5e1" strokeWidth="1.2" />
        <path d={droite(a1, b1, c1)} fill="none" stroke="#2563eb" strokeWidth="2" />
        <path d={droite(a2, b2, c2)} fill="none" stroke="#15803d" strokeWidth="2" />
        {det !== 0 && x >= -2 && x <= 8 && y >= -2 && y <= 8 ? (
          <g>
            <circle cx={px(x)} cy={py(y)} r="5.5" fill="#b91c1c" />
            <text x={px(x) + 8} y={py(y) - 7} fontSize="11" fontWeight="700" fill="#7f1d1d">
              ({fr(x, 2)} ; {fr(y, 2)})
            </text>
          </g>
        ) : null}
      </svg>

      <div className="grid gap-2 sm:grid-cols-3">
        <Ctrl
          label="coefficient de x, ligne 1"
          value={a1}
          min={-5}
          max={5}
          step={1}
          onChange={setA1}
        />
        <Ctrl
          label="coefficient de y, ligne 1"
          value={b1}
          min={-5}
          max={5}
          step={1}
          onChange={setB1}
        />
        <Ctrl
          label="second membre, ligne 1"
          value={c1}
          min={-10}
          max={15}
          step={1}
          onChange={setC1}
        />
        <Ctrl
          label="coefficient de x, ligne 2"
          value={a2}
          min={-5}
          max={5}
          step={1}
          onChange={setA2}
        />
        <Ctrl
          label="coefficient de y, ligne 2"
          value={b2}
          min={-5}
          max={5}
          step={1}
          onChange={setB2}
        />
        <Ctrl
          label="second membre, ligne 2"
          value={c2}
          min={-10}
          max={15}
          step={1}
          onChange={setC2}
        />
      </div>

      <Verdict tone={det !== 0 ? "ok" : "bad"}>
        {det !== 0
          ? `Les deux droites se coupent en un seul point : la solution unique est le couple (${fr(x, 2)} ; ${fr(y, 2)}).`
          : "Les deux droites sont parallèles ou confondues : le système n'a aucune solution, ou bien une infinité."}
      </Verdict>

      <Verdict tone="warn">
        Pour résoudre à la main, choisis la méthode selon les coefficients. Un coefficient égal à 1
        appelle la substitution. Des coefficients opposés appellent la combinaison, en additionnant
        simplement les deux lignes.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Vérifie toujours dans l'équation qui n'a pas servi au report final : c'est le seul contrôle
        qui attrape une erreur de report.
      </p>
    </div>
  );
}
