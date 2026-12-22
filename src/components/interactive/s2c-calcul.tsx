import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde C : calcul dans R, equations, fonctions, groupe. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

export function EncadrementDifference2c() {
  const [a, setA] = useState(2);
  const [b, setB] = useState(3);
  const [c, setC] = useState(5);
  const [d, setD] = useState(7);
  const [montreFaute, setMontreFaute] = useState(false);

  const bas = a - d;
  const haut = b - c;
  const fauxBas = a - c;
  const fauxHaut = b - d;
  const px = (v: number) => 30 + ((v + 12) / 24) * 320;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 160" width="100%" height="160" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="40" x2="370" y2="40" stroke="#334155" strokeWidth="1.4" />
        <line x1={px(a)} y1="40" x2={px(b)} y2="40" stroke="#2563eb" strokeWidth="5" />
        <text x={(px(a) + px(b)) / 2} y="30" textAnchor="middle" fontSize="10" fill="#1e3a8a">
          x
        </text>
        <line x1="20" y1="75" x2="370" y2="75" stroke="#334155" strokeWidth="1.4" />
        <line x1={px(c)} y1="75" x2={px(d)} y2="75" stroke="#15803d" strokeWidth="5" />
        <text x={(px(c) + px(d)) / 2} y="65" textAnchor="middle" fontSize="10" fill="#14532d">
          y
        </text>
        <line x1="20" y1="115" x2="370" y2="115" stroke="#334155" strokeWidth="1.4" />
        <line x1={px(bas)} y1="115" x2={px(haut)} y2="115" stroke="#b91c1c" strokeWidth="5" />
        <text x={(px(bas) + px(haut)) / 2} y="105" textAnchor="middle" fontSize="10" fill="#7f1d1d">
          x − y
        </text>
        {montreFaute ? (
          <line
            x1={px(Math.min(fauxBas, fauxHaut))}
            y1="134"
            x2={px(Math.max(fauxBas, fauxHaut))}
            y2="134"
            stroke="#ca8a04"
            strokeWidth="4"
            strokeDasharray="5 3"
          />
        ) : null}
        <text x="22" y="152" fontSize="9" fill="#64748b">
          -12
        </text>
        <text x="352" y="152" fontSize="9" fill="#64748b">
          12
        </text>
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="borne basse de x" value={a} min={-8} max={8} step={1} onChange={setA} />
        <Ctrl label="borne haute de x" value={b} min={-8} max={8} step={1} onChange={setB} />
        <Ctrl label="borne basse de y" value={c} min={-8} max={8} step={1} onChange={setC} />
        <Ctrl label="borne haute de y" value={d} min={-8} max={8} step={1} onChange={setD} />
      </div>

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-sm text-foreground">
        {fr(bas, 0)} ≤ x − y ≤ {fr(haut, 0)}
      </div>

      <Verdict tone="ok">
        On écrit x − y comme x plus l'opposé de y. De {c} ≤ y ≤ {d}, on tire {-d} ≤ −y ≤ {-c}, en
        inversant. Puis on additionne les bornes correspondantes : {a} + {-d} = {bas} et {b} + {-c}{" "}
        = {haut}.
      </Verdict>

      <button type="button" onClick={() => setMontreFaute((m) => !m)} className={BTN}>
        {montreFaute ? "Cacher" : "Montrer l'erreur classique"}
      </button>

      {montreFaute ? (
        <Verdict tone="bad">
          En soustrayant les bornes à leur place, on écrirait {fauxBas} ≤ x − y ≤ {fauxHaut}
          {fauxBas > fauxHaut
            ? ", un encadrement absurde puisque la borne de gauche dépasse celle de droite."
            : ", un encadrement trop étroit qui exclut des valeurs possibles."}
        </Verdict>
      ) : null}
    </div>
  );
}

export function ValeurAbsolueDistance() {
  const [a, setA] = useState(3);
  const [r, setR] = useState(2);
  const [x, setX] = useState(6);

  const distance = Math.abs(x - a);
  const dedans = distance <= r;
  const px = (v: number) => 30 + ((v + 10) / 20) * 320;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <rect
          x={px(a - r)}
          y="54"
          width={px(a + r) - px(a - r)}
          height="12"
          fill="#86efac"
          opacity="0.7"
        />
        <line x1="20" y1="60" x2="370" y2="60" stroke="#334155" strokeWidth="1.6" />
        {Array.from({ length: 11 }, (_, k) => -10 + k * 2).map((c) => (
          <g key={c}>
            <line x1={px(c)} y1="55" x2={px(c)} y2="65" stroke="#334155" strokeWidth="1" />
            <text x={px(c)} y="80" textAnchor="middle" fontSize="9" fill="#475569">
              {c}
            </text>
          </g>
        ))}
        <circle cx={px(a)} cy="60" r="5" fill="#2563eb" />
        <text x={px(a)} y="46" textAnchor="middle" fontSize="10" fontWeight="700" fill="#1e3a8a">
          a = {a}
        </text>
        <circle cx={px(x)} cy="60" r="5.5" fill={dedans ? "#15803d" : "#b91c1c"} />
        <text
          x={px(x)}
          y="104"
          textAnchor="middle"
          fontSize="10"
          fontWeight="700"
          fill={dedans ? "#14532d" : "#7f1d1d"}
        >
          x = {x}
        </text>
        <line
          x1={px(a)}
          y1="92"
          x2={px(x)}
          y2="92"
          stroke={dedans ? "#15803d" : "#b91c1c"}
          strokeWidth="2.4"
        />
        <text x={(px(a) + px(x)) / 2} y="124" textAnchor="middle" fontSize="10" fill="#475569">
          distance : {distance}
        </text>
      </svg>

      <Ctrl label="centre a" value={a} min={-8} max={8} step={1} onChange={setA} />
      <Ctrl label="rayon r" value={r} min={0} max={8} step={1} onChange={setR} />
      <Ctrl label="valeur de x" value={x} min={-10} max={10} step={1} onChange={setX} />

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-sm text-foreground">
        |x − {a}| ≤ {r} équivaut à {a - r} ≤ x ≤ {a + r}
      </div>

      <Verdict tone={dedans ? "ok" : "warn"}>
        {dedans
          ? `La distance entre x et a vaut ${distance}, donc au plus ${r} : x appartient à l'intervalle vert.`
          : `La distance vaut ${distance}, ce qui dépasse ${r} : x est en dehors de l'intervalle.`}
      </Verdict>

      <Verdict tone="warn">
        Lire une valeur absolue comme une distance évite d'avoir à discuter les signes. Une
        inégalité devient alors directement un intervalle centré sur a, de rayon r.
      </Verdict>
    </div>
  );
}

type Forme = "produit" | "absolue" | "quotient";

export function EquationsFormes2c() {
  const [forme, setForme] = useState<Forme>("quotient");
  const [c, setC] = useState(5);
  const [etape, setEtape] = useState(0);

  const contenu: Record<Forme, { titre: string; etapes: ReadonlyArray<string> }> = {
    produit: {
      titre: "(2x − 6)(x + 4) = 0",
      etapes: [
        "un produit est nul quand un facteur l'est",
        "2x − 6 = 0 ou x + 4 = 0",
        "S = {3 ; −4}",
      ],
    },
    absolue: {
      titre: `|3x − 1| = ${c}`,
      etapes:
        c >= 0
          ? [
              `le second membre ${c} est positif, donc deux cas`,
              `3x − 1 = ${c} ou 3x − 1 = ${-c}`,
              `S = {${fr((1 + c) / 3)} ; ${fr((1 - c) / 3)}}`,
            ]
          : ["une valeur absolue ne peut pas être négative", "S = ensemble vide"],
    },
    quotient: {
      titre: "(2x − 6) / (x + 1) = 0",
      etapes: [
        "valeur interdite : x + 1 = 0, donc x différent de −1",
        "un quotient est nul quand son numérateur l'est : 2x − 6 = 0",
        "x = 3, et 3 est différent de −1, donc S = {3}",
      ],
    },
  };

  const f = contenu[forme];
  const fini = etape >= f.etapes.length;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-xl font-bold text-foreground">{f.titre}</span>
      </div>

      <div className="space-y-1 rounded-lg border border-border p-3 text-sm">
        {f.etapes.slice(0, etape).map((e, i) => (
          <div
            key={i}
            className={i === f.etapes.length - 1 ? "font-semibold text-primary" : "text-foreground"}
          >
            {e}
          </div>
        ))}
        {etape === 0 ? (
          <p className="text-muted-foreground">Déroule la méthode étape par étape.</p>
        ) : null}
      </div>

      <Choice<Forme>
        label="Forme"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setEtape(0);
        }}
        options={[
          { value: "produit", label: "produit nul" },
          { value: "absolue", label: "valeur absolue" },
          { value: "quotient", label: "quotient nul" },
        ]}
      />

      {forme === "absolue" ? (
        <Ctrl
          label="second membre"
          value={c}
          min={-4}
          max={10}
          step={1}
          onChange={(v) => {
            setC(v);
            setEtape(0);
          }}
        />
      ) : null}

      <div className="flex gap-2">
        <button
          type="button"
          disabled={fini}
          onClick={() => setEtape((e) => e + 1)}
          className={BTN}
        >
          Étape suivante
        </button>
        <button type="button" onClick={() => setEtape(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      <Verdict tone={forme === "quotient" ? "warn" : "ok"}>
        {forme === "quotient"
          ? "Dans un quotient, la valeur interdite se cherche avant tout, et il faut vérifier à la fin que la solution ne tombe pas dessus. Si c'était le cas, il faudrait la rejeter."
          : forme === "absolue" && c < 0
            ? "Aucune solution, et c'est une réponse complète. Il ne faut surtout pas écrire deux cas."
            : "Un produit nul donne autant d'équations simples que de facteurs."}
      </Verdict>
    </div>
  );
}

export function FormeCanonique2c() {
  const [b, setB] = useState(-6);
  const [c, setC] = useState(5);
  const [etape, setEtape] = useState(0);

  const alpha = -b / 2;
  const reste = c - alpha * alpha;
  const sousRadical = -reste;
  const deuxRacines = sousRadical > 0;
  const racineDouble = Math.abs(sousRadical) < 1e-9;
  const rac = deuxRacines ? Math.sqrt(sousRadical) : 0;
  const x1 = alpha - rac;
  const x2 = alpha + rac;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="font-mono text-xl font-bold text-foreground">
          x² {b >= 0 ? "+" : "−"} {Math.abs(b)}x {c >= 0 ? "+" : "−"} {Math.abs(c)}
        </div>
        {etape >= 1 ? (
          <div className="mt-2 font-mono text-sm text-muted-foreground">
            = (x {alpha >= 0 ? "−" : "+"} {Math.abs(alpha)})² {reste >= 0 ? "+" : "−"}{" "}
            {fr(Math.abs(reste))}
          </div>
        ) : null}
        {etape >= 2 && deuxRacines ? (
          <div className="mt-2 font-mono text-lg text-primary">
            = (x − {fr(x1)})(x − {fr(x2)})
          </div>
        ) : null}
      </div>

      <Ctrl
        label="coefficient de x"
        value={b}
        min={-10}
        max={10}
        step={1}
        onChange={(v) => {
          setB(v);
          setEtape(0);
        }}
      />
      <Ctrl
        label="terme constant"
        value={c}
        min={-12}
        max={16}
        step={1}
        onChange={(v) => {
          setC(v);
          setEtape(0);
        }}
      />

      <div className="flex gap-2">
        <button type="button" disabled={etape !== 0} onClick={() => setEtape(1)} className={BTN}>
          1. Compléter le carré
        </button>
        <button type="button" disabled={etape !== 1} onClick={() => setEtape(2)} className={BTN}>
          2. Factoriser
        </button>
        <button type="button" onClick={() => setEtape(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      <Verdict tone={deuxRacines ? "ok" : racineDouble ? "warn" : "bad"}>
        {deuxRacines
          ? `La quantité retranchée vaut ${fr(sousRadical)}, qui est positive : on reconnaît A² − B² et la factorisation donne deux racines, ${fr(x1)} et ${fr(x2)}.`
          : racineDouble
            ? `La quantité retranchée est nulle : le trinôme est un carré parfait, et il y a une racine double en ${fr(alpha)}.`
            : `La quantité retranchée vaut ${fr(sousRadical)}, qui est négative : le carré ne se factorise pas et le trinôme n'a aucune racine réelle. Il garde alors un signe constant.`}
      </Verdict>

      <Verdict tone="warn">
        Le discriminant est hors programme, mais la forme canonique donne la même information : le
        signe de la quantité retranchée décide du nombre de racines.
      </Verdict>
    </div>
  );
}

const SOMMETS: ReadonlyArray<readonly [number, number]> = [
  [0, 0],
  [0, 4],
  [3, 3],
  [5, 0],
];

export function ProgrammationLineaire2c() {
  const [cx, setCx] = useState(2);
  const [cy, setCy] = useState(3);
  const [sens, setSens] = useState<"max" | "min">("max");

  const valeurs = SOMMETS.map((s) => cx * s[0] + cy * s[1]);
  const extremum = sens === "max" ? Math.max(...valeurs) : Math.min(...valeurs);
  const indice = valeurs.indexOf(extremum);
  const optimal = SOMMETS[indice] ?? [0, 0];

  const px = (v: number) => 50 + v * 52;
  const py = (v: number) => 175 - v * 36;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={SOMMETS.map((s) => `${px(s[0])},${py(s[1])}`).join(" ")}
          fill="#dbeafe"
          fillOpacity="0.6"
          stroke="#2563eb"
          strokeWidth="1.8"
        />
        <line x1="40" y1={py(0)} x2="360" y2={py(0)} stroke="#334155" strokeWidth="1.5" />
        <line x1={px(0)} y1="18" x2={px(0)} y2="190" stroke="#334155" strokeWidth="1.5" />
        {SOMMETS.map((s, i) => (
          <g key={i}>
            <circle
              cx={px(s[0])}
              cy={py(s[1])}
              r={i === indice ? 7 : 4.5}
              fill={i === indice ? "#b91c1c" : "#1e3a8a"}
            />
            <text
              x={px(s[0]) + 9}
              y={py(s[1]) - 7}
              fontSize="10"
              fontWeight={i === indice ? "700" : "400"}
              fill={i === indice ? "#7f1d1d" : "#475569"}
            >
              ({s[0]} ; {s[1]}) → {valeurs[i]}
            </text>
          </g>
        ))}
        <text x="300" y="196" fontSize="9" fill="#475569">
          polygone des contraintes
        </text>
      </svg>

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-sm text-foreground">
        B = {cx}x + {cy}y
      </div>

      <Ctrl label="coefficient de x" value={cx} min={-4} max={8} step={1} onChange={setCx} />
      <Ctrl label="coefficient de y" value={cy} min={-4} max={8} step={1} onChange={setCy} />

      <Choice<"max" | "min">
        label="On cherche"
        value={sens}
        onChange={setSens}
        options={[
          { value: "max", label: "le maximum" },
          { value: "min", label: "le minimum" },
        ]}
      />

      <Stat
        label={sens === "max" ? "maximum" : "minimum"}
        value={`${extremum} au sommet (${optimal[0]} ; ${optimal[1]})`}
      />

      <Verdict tone="ok">
        L'optimum est toujours atteint en un sommet du polygone des contraintes. Il suffit donc de
        calculer la valeur en chacun des {SOMMETS.length} sommets et de comparer. On n'explore
        jamais l'intérieur.
      </Verdict>

      <Verdict tone="warn">
        Change les coefficients et regarde le sommet gagnant se déplacer. C'est la direction de
        l'objectif qui décide, pas la forme du polygone.
      </Verdict>
    </div>
  );
}

export function ImagesDirecteReciproque() {
  const [a, setA] = useState(-1);
  const [b, setB] = useState(2);
  const [mode, setMode] = useState<"directe" | "reciproque">("directe");

  const f = (x: number) => 0.5 * x * x - 1;
  const px = (v: number) => 190 + v * 40;
  const py = (v: number) => 150 - v * 24;

  const trace: string[] = [];
  for (let k = -160; k <= 160; k += 1) {
    const v = k / 40;
    const y = f(v);
    if (y > 5.5) continue;
    trace.push(
      `${trace.length === 0 ? "M" : "L"} ${px(v).toFixed(1)} ${py(v === v ? y : 0).toFixed(1)}`,
    );
  }

  const bas = Math.min(a, b);
  const haut = Math.max(a, b);
  const echantillon = Array.from({ length: 81 }, (_, i) => bas + ((haut - bas) * i) / 80).map(f);
  const imgMin = Math.min(...echantillon);
  const imgMax = Math.max(...echantillon);

  const antecedents: number[] = [];
  for (let k = -160; k < 160; k += 1) {
    const v1 = k / 40;
    const v2 = (k + 1) / 40;
    const d1 = f(v1);
    const d2 = f(v2);
    if ((d1 >= bas && d1 <= haut) !== (d2 >= bas && d2 <= haut))
      antecedents.push(Math.round(v1 * 20) / 20);
  }

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <line x1="25" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.4" />
        <line x1={px(0)} y1="12" x2={px(0)} y2="198" stroke="#334155" strokeWidth="1.4" />
        {mode === "directe" ? (
          <g>
            <rect
              x={px(bas)}
              y={py(0) - 5}
              width={px(haut) - px(bas)}
              height="10"
              fill="#93c5fd"
              opacity="0.8"
            />
            <rect
              x={px(0) - 5}
              y={py(imgMax)}
              width="10"
              height={py(imgMin) - py(imgMax)}
              fill="#86efac"
              opacity="0.8"
            />
          </g>
        ) : (
          <g>
            <rect
              x={px(0) - 5}
              y={py(haut)}
              width="10"
              height={py(bas) - py(haut)}
              fill="#86efac"
              opacity="0.8"
            />
            {antecedents.map((v, i) => (
              <circle key={i} cx={px(v)} cy={py(0)} r="4.5" fill="#93c5fd" />
            ))}
          </g>
        )}
        <path d={trace.join(" ")} fill="none" stroke="#2563eb" strokeWidth="2.4" />
      </svg>

      <Choice<"directe" | "reciproque">
        label="Lecture"
        value={mode}
        onChange={setMode}
        options={[
          { value: "directe", label: "image directe" },
          { value: "reciproque", label: "image réciproque" },
        ]}
      />

      <Ctrl
        label="borne basse de l'intervalle"
        value={a}
        min={-4}
        max={4}
        step={0.5}
        onChange={setA}
      />
      <Ctrl
        label="borne haute de l'intervalle"
        value={b}
        min={-4}
        max={4}
        step={0.5}
        onChange={setB}
      />

      <Stat
        label={
          mode === "directe"
            ? `image directe de [${fr(bas, 1)} ; ${fr(haut, 1)}]`
            : `antécédents de [${fr(bas, 1)} ; ${fr(haut, 1)}]`
        }
        value={
          mode === "directe"
            ? `[${fr(imgMin)} ; ${fr(imgMax)}]`
            : antecedents.length === 0
              ? "aucun"
              : antecedents.map((v) => fr(v, 1)).join(" et ")
        }
      />

      <Verdict tone="ok">
        {mode === "directe"
          ? "L'image directe se lit de l'axe horizontal vers l'axe vertical : on prend toutes les images des x de l'intervalle bleu."
          : "L'image réciproque se lit en sens inverse : on cherche tous les x dont l'image tombe dans l'intervalle vert."}
      </Verdict>

      <Verdict tone="warn">
        Place l'intervalle de part et d'autre du sommet de la parabole : l'image directe n'est pas
        simplement l'intervalle des images des bornes. Il faut tenir compte du minimum atteint à
        l'intérieur.
      </Verdict>
    </div>
  );
}

export function TauxVariations2c() {
  const [x1, setX1] = useState(1);
  const [x2, setX2] = useState(3);

  const f = (x: number) => (x === 0 ? 0 : 4 / x);
  const px = (v: number) => 60 + v * 56;
  const py = (v: number) => 170 - v * 26;

  const branche: string[] = [];
  for (let k = 20; k <= 220; k += 1) {
    const v = k / 40;
    const y = f(v);
    if (y > 6) continue;
    branche.push(`${branche.length === 0 ? "M" : "L"} ${px(v).toFixed(1)} ${py(y).toFixed(1)}`);
  }

  const y1 = f(x1);
  const y2 = f(x2);
  const taux = x1 === x2 ? 0 : (y2 - y1) / (x2 - x1);
  const formule = -1 / (x1 * x2);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <line x1="40" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.4" />
        <line x1={px(0)} y1="12" x2={px(0)} y2="190" stroke="#334155" strokeWidth="1.4" />
        <path d={branche.join(" ")} fill="none" stroke="#2563eb" strokeWidth="2.4" />
        <line x1={px(x1)} y1={py(y1)} x2={px(x2)} y2={py(y2)} stroke="#b91c1c" strokeWidth="2.4" />
        <circle cx={px(x1)} cy={py(y1)} r="5" fill="#b91c1c" />
        <circle cx={px(x2)} cy={py(y2)} r="5" fill="#b91c1c" />
      </svg>

      <Ctrl label="première abscisse" value={x1} min={0.5} max={5} step={0.25} onChange={setX1} />
      <Ctrl
        label="seconde abscisse"
        value={x2}
        min={0.5}
        max={5}
        step={0.25}
        onChange={(v) => setX2(v === x1 ? v + 0.25 : v)}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="taux calculé" value={fr(taux, 4)} />
        <Stat label="valeur de −1 / (x1 x2)" value={fr(formule, 4)} />
      </div>

      <Verdict tone="ok">
        Les deux valeurs coïncident : après simplification, le taux d'accroissement de la fonction
        inverse vaut exactement l'opposé de l'inverse du produit des deux abscisses.
      </Verdict>

      <Verdict tone="warn">
        Sur cet intervalle, les deux abscisses sont positives, donc le taux est toujours négatif :
        la fonction décroît. Mais elle ne décroît pas sur la réunion des deux branches, puisque
        entre −1 et 1 elle passe de −4 à 4.
      </Verdict>
    </div>
  );
}

type Reference = "affine" | "carre" | "racine" | "inverse" | "cube";

export function FonctionsReference2c() {
  const [ref, setRef] = useState<Reference>("cube");
  const [a, setA] = useState(1);
  const [comparer, setComparer] = useState(false);

  const calc: Record<Reference, (x: number) => number | null> = {
    affine: (x) => a * x + 1,
    carre: (x) => a * x * x,
    racine: (x) => (a * x < 0 ? null : Math.sqrt(a * x)),
    inverse: (x) => (x === 0 ? null : a / x),
    cube: (x) => a * x * x * x,
  };

  const px = (v: number) => 190 + v * 44;
  const py = (v: number) => 105 - v * 20;

  function tracer(f: (x: number) => number | null): ReadonlyArray<string> {
    const out: string[] = [];
    let bout: string[] = [];
    for (let k = -180; k <= 180; k += 1) {
      const x = k / 45;
      const y = f(x);
      if (y === null || !Number.isFinite(y) || Math.abs(y) > 5) {
        if (bout.length > 1) out.push(bout.join(" "));
        bout = [];
        continue;
      }
      bout.push(`${bout.length === 0 ? "M" : "L"} ${px(x).toFixed(1)} ${py(y).toFixed(1)}`);
    }
    if (bout.length > 1) out.push(bout.join(" "));
    return out;
  }

  const principal = tracer(calc[ref]);
  const secondaire = comparer ? tracer(calc[ref === "cube" ? "carre" : "cube"]) : [];

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <line x1="25" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.4" />
        <line x1={px(0)} y1="10" x2={px(0)} y2="192" stroke="#334155" strokeWidth="1.4" />
        {secondaire.map((d, i) => (
          <path
            key={`s${i}`}
            d={d}
            fill="none"
            stroke="#94a3b8"
            strokeWidth="1.8"
            strokeDasharray="5 3"
          />
        ))}
        {principal.map((d, i) => (
          <path key={`p${i}`} d={d} fill="none" stroke="#2563eb" strokeWidth="2.4" />
        ))}
      </svg>

      <Choice<Reference>
        label="Fonction de référence"
        value={ref}
        onChange={setRef}
        options={[
          { value: "affine", label: "ax + b" },
          { value: "carre", label: "ax²" },
          { value: "cube", label: "ax³" },
          { value: "inverse", label: "a / x" },
        ]}
      />
      <Choice<Reference>
        label="Ou bien"
        value={ref}
        onChange={setRef}
        options={[{ value: "racine", label: "racine de ax" }]}
      />

      <Ctrl
        label="coefficient a"
        value={a}
        min={-3}
        max={3}
        step={0.5}
        onChange={(v) => setA(v === 0 ? 1 : v)}
      />

      {ref === "cube" || ref === "carre" ? (
        <button
          type="button"
          onClick={() => setComparer((c) => !c)}
          className={comparer ? BTN_ON : BTN}
        >
          {comparer
            ? "Cacher la comparaison"
            : `Comparer avec ${ref === "cube" ? "le carré" : "le cube"}`}
        </button>
      ) : null}

      <Verdict tone="ok">
        {ref === "cube"
          ? "La cubique garde le signe de x : elle traverse l'origine et continue de monter. Elle est symétrique par rapport à l'origine."
          : ref === "carre"
            ? "La parabole est toujours du même signe que a, et elle remonte des deux côtés. Elle est symétrique par rapport à l'axe vertical."
            : ref === "inverse"
              ? "L'hyperbole a deux branches séparées, et n'est pas définie en zéro."
              : ref === "racine"
                ? "La fonction racine n'existe que d'un côté, et sa courbe monte de plus en plus lentement."
                : "La fonction affine a pour courbe une droite, de pente a."}
      </Verdict>

      {comparer ? (
        <Verdict tone="warn">
          La différence saute aux yeux : le carré reste positif pour x négatif, alors que le cube
          devient négatif. C'est pourquoi le carré n'est monotone sur aucun intervalle contenant
          zéro, contrairement au cube.
        </Verdict>
      ) : null}
    </div>
  );
}

type Loi = {
  nom: string;
  calc: (x: number, y: number) => number;
  neutre: number | null;
  associative: boolean;
  commutative: boolean;
  mot: string;
};

const LOIS: ReadonlyArray<Loi> = [
  {
    nom: "x + y − 3",
    calc: (x, y) => x + y - 3,
    neutre: 3,
    associative: true,
    commutative: true,
    mot: "L'élément neutre est 3, et non 0. C'est le piège classique de ce type de loi.",
  },
  {
    nom: "x + y",
    calc: (x, y) => x + y,
    neutre: 0,
    associative: true,
    commutative: true,
    mot: "L'addition usuelle, dont le neutre est 0 et le symétrique de x est son opposé.",
  },
  {
    nom: "x − y",
    calc: (x, y) => x - y,
    neutre: null,
    associative: false,
    commutative: false,
    mot: "La soustraction n'est ni associative ni commutative, et elle n'a pas d'élément neutre des deux côtés.",
  },
  {
    nom: "x × y",
    calc: (x, y) => x * y,
    neutre: 1,
    associative: true,
    commutative: true,
    mot: "La multiplication, dont le neutre est 1. Mais zéro n'a pas de symétrique, ce qui empêche R tout entier d'être un groupe.",
  },
];

const LOI_VIDE: Loi = {
  nom: "",
  calc: () => 0,
  neutre: null,
  associative: false,
  commutative: false,
  mot: "",
};

export function LoiCompositionInterne() {
  const [rang, setRang] = useState(0);
  const [x, setX] = useState(4);
  const [y, setY] = useState(7);
  const [z, setZ] = useState(2);

  const l = LOIS[rang] ?? LOI_VIDE;
  const xy = l.calc(x, y);
  const yx = l.calc(y, x);
  const gauche = l.calc(l.calc(x, y), z);
  const droite = l.calc(x, l.calc(y, z));

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="font-mono text-lg font-bold text-foreground">x * y = {l.nom}</span>
      </div>

      <div className="flex flex-wrap gap-2">
        {LOIS.map((t, i) => (
          <button
            key={t.nom}
            type="button"
            onClick={() => setRang(i)}
            className={i === rang ? BTN_ON : BTN}
          >
            {t.nom}
          </button>
        ))}
      </div>

      <Ctrl label="valeur de x" value={x} min={-6} max={10} step={1} onChange={setX} />
      <Ctrl label="valeur de y" value={y} min={-6} max={10} step={1} onChange={setY} />
      <Ctrl label="valeur de z" value={z} min={-6} max={10} step={1} onChange={setZ} />

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-left text-xs">
          <tbody>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-muted-foreground">commutativité</td>
              <td className="px-3 py-2 font-mono text-foreground">
                x * y = {fr(xy)}, y * x = {fr(yx)}
              </td>
              <td className="px-3 py-2 font-semibold">
                {xy === yx ? "vérifiée ici" : "mise en défaut"}
              </td>
            </tr>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-muted-foreground">associativité</td>
              <td className="px-3 py-2 font-mono text-foreground">
                {fr(gauche)} contre {fr(droite)}
              </td>
              <td className="px-3 py-2 font-semibold">
                {gauche === droite ? "vérifiée ici" : "mise en défaut"}
              </td>
            </tr>
            <tr>
              <td className="px-3 py-2 text-muted-foreground">élément neutre</td>
              <td className="px-3 py-2 font-mono text-foreground">
                {l.neutre === null ? "aucun" : `e = ${l.neutre}`}
              </td>
              <td className="px-3 py-2 font-semibold">{l.neutre === null ? "absent" : "existe"}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <Verdict tone={l.associative && l.commutative && l.neutre !== null ? "ok" : "warn"}>
        {l.mot}
      </Verdict>

      <Verdict tone="bad">
        Un exemple qui marche ne prouve rien : il faut que la propriété tienne pour toutes les
        valeurs. En revanche, un seul contre-exemple suffit à la rejeter. Change x, y et z pour en
        chercher un.
      </Verdict>
    </div>
  );
}

type Ensemble = {
  nom: string;
  loi: string;
  interne: boolean;
  associative: boolean;
  neutre: string;
  symetrique: boolean;
  groupe: boolean;
  mot: string;
};

const ENSEMBLES: ReadonlyArray<Ensemble> = [
  {
    nom: "R",
    loi: "+",
    interne: true,
    associative: true,
    neutre: "0",
    symetrique: true,
    groupe: true,
    mot: "Groupe commutatif : le symétrique de x est son opposé.",
  },
  {
    nom: "R",
    loi: "×",
    interne: true,
    associative: true,
    neutre: "1",
    symetrique: false,
    groupe: false,
    mot: "Zéro n'a pas d'inverse : aucun réel multiplié par 0 ne donne 1. La quatrième condition échoue.",
  },
  {
    nom: "R privé de 0",
    loi: "×",
    interne: true,
    associative: true,
    neutre: "1",
    symetrique: true,
    groupe: true,
    mot: "En retirant zéro, tout élément admet un inverse : c'est bien un groupe commutatif.",
  },
  {
    nom: "N",
    loi: "+",
    interne: true,
    associative: true,
    neutre: "0",
    symetrique: false,
    groupe: false,
    mot: "L'opposé d'un entier naturel non nul sort de N : il n'y a pas de symétrique dans l'ensemble.",
  },
  {
    nom: "N",
    loi: "−",
    interne: false,
    associative: false,
    neutre: "aucun",
    symetrique: false,
    groupe: false,
    mot: "La soustraction n'est même pas interne sur N : 3 − 5 en sort. On s'arrête là.",
  },
];

const ENSEMBLE_VIDE: Ensemble = {
  nom: "",
  loi: "",
  interne: false,
  associative: false,
  neutre: "",
  symetrique: false,
  groupe: false,
  mot: "",
};

export function StructureGroupe() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");

  const e = ENSEMBLES[rang] ?? ENSEMBLE_VIDE;
  const correct = (pari === "oui") === e.groupe && pari !== "";

  const lignes: ReadonlyArray<readonly [string, boolean, string]> = [
    ["loi interne", e.interne, e.interne ? "oui" : "non"],
    ["associativité", e.associative, e.associative ? "oui" : "non"],
    ["élément neutre", e.neutre !== "aucun", e.neutre],
    ["tout élément a un symétrique", e.symetrique, e.symetrique ? "oui" : "non"],
  ];

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-xl font-bold text-foreground">
          ({e.nom} , {e.loi})
        </span>
      </div>

      <div className="flex flex-wrap gap-2">
        {ENSEMBLES.map((t, i) => (
          <button
            key={`${t.nom}${t.loi}`}
            type="button"
            onClick={() => {
              setRang(i);
              setPari("");
            }}
            className={i === rang ? BTN_ON : BTN}
          >
            ({t.nom} , {t.loi})
          </button>
        ))}
      </div>

      <p className="text-sm text-muted-foreground">Est-ce un groupe ?</p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setPari("oui")}
          className={pari === "oui" ? BTN_ON : BTN}
        >
          oui
        </button>
        <button
          type="button"
          onClick={() => setPari("non")}
          className={pari === "non" ? BTN_ON : BTN}
        >
          non
        </button>
      </div>

      {pari !== "" ? (
        <div className="space-y-2">
          <div className="overflow-x-auto rounded-lg border border-border">
            <table className="w-full text-left text-xs">
              <tbody>
                {lignes.map((l) => (
                  <tr key={l[0]} className="border-b border-border last:border-0">
                    <td className="px-3 py-2 text-muted-foreground">{l[0]}</td>
                    <td
                      className={
                        l[1]
                          ? "px-3 py-2 font-semibold text-emerald-600"
                          : "px-3 py-2 font-semibold text-rose-600"
                      }
                    >
                      {l[2]}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <Verdict tone={correct ? "ok" : "bad"}>
            {e.groupe ? "C'est un groupe. " : "Ce n'en est pas un. "}
            {e.mot}
          </Verdict>
          <Verdict tone="warn">
            Les quatre conditions se vérifient dans l'ordre : interne, puis associative, puis
            neutre, puis symétrique. Le symétrique n'a de sens que si le neutre existe.
          </Verdict>
        </div>
      ) : null}
    </div>
  );
}
