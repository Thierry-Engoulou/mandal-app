import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde C : statistiques, series groupees et dispersion. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

const CLASSES: ReadonlyArray<readonly [number, number]> = [
  [150, 160],
  [160, 170],
  [170, 180],
  [180, 190],
];

/* ------------------------------------------------------------------ */

export function SeriesGroupeesCumuls() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([6, 14, 15, 5]);
  const [sens, setSens] = useState<"croissant" | "decroissant">("croissant");

  const total = effectifs.reduce((s, v) => s + v, 0);
  const centres = CLASSES.map((c) => (c[0] + c[1]) / 2);

  const cumulCroissant: number[] = [];
  effectifs.reduce((acc, e) => {
    const v = acc + e;
    cumulCroissant.push(v);
    return v;
  }, 0);

  const cumulDecroissant = effectifs.map((_, i) => effectifs.slice(i).reduce((s, v) => s + v, 0));

  const cumuls = sens === "croissant" ? cumulCroissant : cumulDecroissant;
  const dernier = cumuls[cumuls.length - 1] ?? 0;
  const attendu = sens === "croissant" ? total : (effectifs[effectifs.length - 1] ?? 0);

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  const maxi = Math.max(...effectifs, 1);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 170" width="100%" height="170" xmlns="http://www.w3.org/2000/svg">
        <line x1="45" y1="140" x2="360" y2="140" stroke="#334155" strokeWidth="1.6" />
        <line x1="45" y1="140" x2="45" y2="20" stroke="#334155" strokeWidth="1.6" />
        {effectifs.map((e, i) => (
          <g key={i}>
            <rect
              x={50 + i * 76}
              y={140 - (e / maxi) * 110}
              width="76"
              height={(e / maxi) * 110}
              fill="#93c5fd"
              stroke="#1e3a8a"
              strokeWidth="1.3"
            />
            <text
              x={88 + i * 76}
              y={134 - (e / maxi) * 110}
              textAnchor="middle"
              fontSize="10"
              fill="#1e3a8a"
            >
              {e}
            </text>
          </g>
        ))}
        {CLASSES.map((c, i) => (
          <text key={i} x={88 + i * 76} y="156" textAnchor="middle" fontSize="8" fill="#475569">
            {c[0]} à {c[1]}
          </text>
        ))}
        <text x="200" y="14" textAnchor="middle" fontSize="10" fontWeight="700" fill="#0f172a">
          histogramme, rectangles accolés
        </text>
      </svg>

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-xs">
          <thead>
            <tr className="border-b border-border">
              <th className="px-2 py-2 text-left text-muted-foreground">classe</th>
              {CLASSES.map((c, i) => (
                <th key={i} className="px-2 py-2 text-foreground">
                  {c[0]} à {c[1]}
                </th>
              ))}
            </tr>
          </thead>
          <tbody>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-muted-foreground">centre</td>
              {centres.map((c, i) => (
                <td key={i} className="px-2 py-2 text-foreground">
                  {c}
                </td>
              ))}
            </tr>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-muted-foreground">effectif</td>
              {effectifs.map((e, i) => (
                <td key={i} className="px-2 py-2 text-foreground">
                  {e}
                </td>
              ))}
            </tr>
            <tr>
              <td className="px-2 py-2 text-left text-muted-foreground">cumul {sens}</td>
              {cumuls.map((c, i) => (
                <td key={i} className="px-2 py-2 font-semibold text-primary">
                  {c}
                </td>
              ))}
            </tr>
          </tbody>
        </table>
      </div>

      {CLASSES.map((c, i) => (
        <Ctrl
          key={i}
          label={`effectif de ${c[0]} à ${c[1]}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={30}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <Choice<"croissant" | "decroissant">
        label="Cumul"
        value={sens}
        onChange={setSens}
        options={[
          { value: "croissant", label: "croissant" },
          { value: "decroissant", label: "décroissant" },
        ]}
      />

      <Verdict tone={dernier === attendu ? "ok" : "warn"}>
        {sens === "croissant"
          ? `Le dernier cumul croissant vaut ${dernier}, et il doit égaler l'effectif total ${total}. C'est le contrôle.`
          : `Le dernier cumul décroissant vaut ${dernier}, et il doit égaler l'effectif de la dernière classe, soit ${attendu}.`}
      </Verdict>

      <Verdict tone="warn">
        Le centre de classe représente toute la classe dans les calculs. Et les rectangles de
        l'histogramme sont accolés, sans espace, parce que les classes sont continues. C'est ce qui
        le distingue du diagramme à bâtons.
      </Verdict>
    </div>
  );
}

export function PositionStatistique2c() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([6, 14, 15, 5]);
  const [extreme, setExtreme] = useState(false);

  const centres = CLASSES.map((c) => (c[0] + c[1]) / 2);
  const effs = extreme ? [...effectifs, 1] : [...effectifs];
  const vals = extreme ? [...centres, 260] : [...centres];
  const total = effs.reduce((s, v) => s + v, 0);
  const somme = vals.reduce((s, v, i) => s + v * (effs[i] ?? 0), 0);
  const moyenne = total === 0 ? 0 : somme / total;

  const maxi = Math.max(...effectifs);
  const classeModale = CLASSES[effectifs.indexOf(maxi)] ?? [0, 0];

  let cumul = 0;
  let mediane = 0;
  for (let i = 0; i < effs.length; i += 1) {
    const avant = cumul;
    cumul += effs[i] ?? 0;
    if (avant < total / 2 && cumul >= total / 2) {
      const c = CLASSES[i];
      mediane = c ? c[1] : (vals[i] ?? 0);
      break;
    }
  }

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="classe modale" value={`${classeModale[0]} à ${classeModale[1]}`} />
        <Stat label="moyenne" value={fr(moyenne)} />
        <Stat label="médiane" value={fr(mediane)} />
      </div>

      {CLASSES.map((c, i) => (
        <Ctrl
          key={i}
          label={`effectif de ${c[0]} à ${c[1]}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={30}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <button
        type="button"
        onClick={() => setExtreme((e) => !e)}
        className={extreme ? BTN_ON : BTN}
      >
        {extreme ? "Retirer la valeur extrême" : "Ajouter un individu de 260"}
      </button>

      <Verdict tone={extreme ? "bad" : "ok"}>
        {extreme
          ? `Un seul individu très éloigné fait grimper la moyenne à ${fr(moyenne)}, alors que la médiane reste à ${fr(mediane)}. La moyenne est sensible aux valeurs extrêmes, la médiane ne l'est pas.`
          : "La moyenne se calcule avec les centres de classes. La médiane correspond à l'effectif cumulé égal à la moitié du total."}
      </Verdict>

      <Verdict tone="warn">
        Dans un village où une personne gagne mille fois plus que les autres, la moyenne des revenus
        est trompeuse, alors que la médiane reste représentative. C'est exactement ce que montre le
        bouton.
      </Verdict>
    </div>
  );
}

export function DispersionEcartType() {
  const [serieA, setSerieA] = useState<ReadonlyArray<number>>([9, 10, 10, 10, 11]);
  const [serieB, setSerieB] = useState<ReadonlyArray<number>>([2, 6, 10, 14, 18]);
  const [laquelle, setLaquelle] = useState<"A" | "B">("A");

  const serie = laquelle === "A" ? serieA : serieB;
  const n = serie.length;
  const moyenne = serie.reduce((s, v) => s + v, 0) / n;
  const moyenneCarres = serie.reduce((s, v) => s + v * v, 0) / n;
  const variance = moyenneCarres - moyenne * moyenne;
  const ecartType = Math.sqrt(Math.max(variance, 0));
  const ecartMoyen = serie.reduce((s, v) => s + Math.abs(v - moyenne), 0) / n;

  const moyenneA = serieA.reduce((s, v) => s + v, 0) / serieA.length;
  const moyenneB = serieB.reduce((s, v) => s + v, 0) / serieB.length;
  const sigmaA = Math.sqrt(
    Math.max(serieA.reduce((s, v) => s + v * v, 0) / serieA.length - moyenneA * moyenneA, 0),
  );
  const sigmaB = Math.sqrt(
    Math.max(serieB.reduce((s, v) => s + v * v, 0) / serieB.length - moyenneB * moyenneB, 0),
  );

  function regler(i: number, v: number) {
    if (laquelle === "A") setSerieA((s) => s.map((x, j) => (j === i ? v : x)));
    else setSerieB((s) => s.map((x, j) => (j === i ? v : x)));
  }

  const px = (v: number) => 30 + (v / 22) * 320;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 140" width="100%" height="140" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="45" x2="370" y2="45" stroke="#334155" strokeWidth="1.3" />
        {serieA.map((v, i) => (
          <circle key={`a${i}`} cx={px(v)} cy="45" r="5" fill="#2563eb" opacity="0.8" />
        ))}
        <line
          x1={px(moyenneA)}
          y1="30"
          x2={px(moyenneA)}
          y2="60"
          stroke="#b91c1c"
          strokeWidth="2"
        />
        <text x="20" y="26" fontSize="10" fill="#1e3a8a">
          série A, écart-type {fr(sigmaA)}
        </text>

        <line x1="20" y1="105" x2="370" y2="105" stroke="#334155" strokeWidth="1.3" />
        {serieB.map((v, i) => (
          <circle key={`b${i}`} cx={px(v)} cy="105" r="5" fill="#15803d" opacity="0.8" />
        ))}
        <line
          x1={px(moyenneB)}
          y1="90"
          x2={px(moyenneB)}
          y2="120"
          stroke="#b91c1c"
          strokeWidth="2"
        />
        <text x="20" y="86" fontSize="10" fill="#14532d">
          série B, écart-type {fr(sigmaB)}
        </text>
        <text x="20" y="134" fontSize="9" fill="#64748b">
          le trait rouge marque la moyenne
        </text>
      </svg>

      <Choice<"A" | "B">
        label="Série à régler"
        value={laquelle}
        onChange={setLaquelle}
        options={[
          { value: "A", label: "série A" },
          { value: "B", label: "série B" },
        ]}
      />

      {serie.map((v, i) => (
        <Ctrl
          key={i}
          label={`valeur ${i + 1}`}
          value={v}
          min={0}
          max={20}
          step={1}
          onChange={(x) => regler(i, x)}
        />
      ))}

      <div className="grid gap-2 sm:grid-cols-4">
        <Stat label="moyenne" value={fr(moyenne)} />
        <Stat label="écart moyen" value={fr(ecartMoyen)} />
        <Stat label="variance" value={fr(variance)} />
        <Stat label="écart-type" value={fr(ecartType)} />
      </div>

      <Verdict tone="ok">
        Variance = moyenne des carrés moins carré de la moyenne = {fr(moyenneCarres)} −{" "}
        {fr(moyenne * moyenne)} = {fr(variance)}. L'écart-type en est la racine, soit{" "}
        {fr(ecartType)}.
      </Verdict>

      <Verdict tone="warn">
        Les deux séries peuvent avoir la même moyenne et des dispersions très différentes.
        L'écart-type les distingue, et comme il s'exprime dans la même unité que les données, il
        s'interprète directement, contrairement à la variance qui est en unité au carré.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Contrôle de bon sens : la variance est toujours positive, car la moyenne des carrés dépasse
        toujours le carré de la moyenne. Une variance négative signale une erreur de calcul.
      </p>
    </div>
  );
}
