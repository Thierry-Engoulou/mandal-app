import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde A : fonctions, proportionnalite, statistiques, denombrement. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

type Modele = "affine" | "carre" | "inverse" | "racine" | "absolue";

const DEFINITION: Record<Modele, (x: number, a: number, b: number) => number | null> = {
  affine: (x, a, b) => a * x + b,
  carre: (x, a) => a * x * x,
  inverse: (x, a) => (x === 0 ? null : a / x),
  racine: (x, a) => (a * x < 0 ? null : Math.sqrt(a * x)),
  absolue: (x, a, b) => Math.abs(a * x + b),
};

const NOM_COURBE: Record<Modele, string> = {
  affine: "une droite",
  carre: "une parabole",
  inverse: "une hyperbole en deux branches",
  racine: "une demi-branche partant de l'origine",
  absolue: "un V",
};

export function FonctionsUsuelles2a() {
  const [modele, setModele] = useState<Modele>("absolue");
  const [a, setA] = useState(2);
  const [b, setB] = useState(-4);

  const px = (x: number) => 190 + x * 32;
  const py = (y: number) => 110 - y * 18;

  const points: string[] = [];
  let morceau: string[] = [];
  for (let k = -200; k <= 200; k += 1) {
    const x = k / 40;
    const y = DEFINITION[modele](x, a, b);
    if (y === null || !Number.isFinite(y) || Math.abs(y) > 7) {
      if (morceau.length > 1) points.push(morceau.join(" "));
      morceau = [];
      continue;
    }
    morceau.push(`${morceau.length === 0 ? "M" : "L"} ${px(x).toFixed(1)} ${py(y).toFixed(1)}`);
  }
  if (morceau.length > 1) points.push(morceau.join(" "));

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <g stroke="#e2e8f0" strokeWidth="1">
          {Array.from({ length: 11 }, (_, i) => i - 5).map((i) => (
            <line key={`v${i}`} x1={px(i)} y1="12" x2={px(i)} y2="205" />
          ))}
          {Array.from({ length: 13 }, (_, i) => i - 6).map((i) => (
            <line key={`h${i}`} x1="25" y1={py(i)} x2="355" y2={py(i)} />
          ))}
        </g>
        <line x1="25" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.6" />
        <line x1={px(0)} y1="10" x2={px(0)} y2="208" stroke="#334155" strokeWidth="1.6" />
        {points.map((d, i) => (
          <path key={i} d={d} fill="none" stroke="#2563eb" strokeWidth="2.4" />
        ))}
      </svg>

      <Choice<Modele>
        label="Fonction"
        value={modele}
        onChange={setModele}
        options={[
          { value: "affine", label: "ax + b" },
          { value: "absolue", label: "|ax + b|" },
          { value: "carre", label: "ax²" },
          { value: "inverse", label: "a / x" },
        ]}
      />
      <Choice<Modele>
        label="Ou bien"
        value={modele}
        onChange={setModele}
        options={[{ value: "racine", label: "racine de ax" }]}
      />

      <Ctrl
        label="coefficient a"
        value={a}
        min={-4}
        max={4}
        step={0.5}
        onChange={(v) => setA(v === 0 ? 1 : v)}
      />
      {modele === "affine" || modele === "absolue" ? (
        <Ctrl label="coefficient b" value={b} min={-6} max={6} step={1} onChange={setB} />
      ) : null}

      <Stat label="allure de la courbe" value={NOM_COURBE[modele]} />

      <Verdict tone="ok">
        {modele === "affine"
          ? `Le coefficient a donne la pente : la fonction ${a > 0 ? "croît" : "décroît"}. Le coefficient b est l'ordonnée à l'origine, ici ${b}.`
          : modele === "absolue"
            ? `La pointe du V se trouve là où l'expression intérieure s'annule, soit en x = ${fr(-b / a)}. De part et d'autre, les pentes sont opposées.`
            : modele === "carre"
              ? `La parabole est tournée vers ${a > 0 ? "le haut" : "le bas"}, et son sommet est à l'origine.`
              : modele === "inverse"
                ? "L'hyperbole a deux branches et n'est pas définie en zéro. On ne divise jamais par zéro."
                : `La fonction n'existe que là où ${a > 0 ? "x est positif" : "x est négatif"}, puisqu'on ne prend pas la racine d'un nombre négatif.`}
      </Verdict>
    </div>
  );
}

type Courbe = { nom: string; f: (x: number) => number; domaine: readonly [number, number] };

const COURBES: ReadonlyArray<Courbe> = [
  { nom: "une parabole", f: (x) => 0.4 * x * x - 2, domaine: [-4, 4] },
  { nom: "une droite", f: (x) => 1.2 * x - 1, domaine: [-4, 4] },
  { nom: "un V", f: (x) => Math.abs(1.5 * x - 2) - 3, domaine: [-4, 4] },
];

const COURBE_VIDE: Courbe = { nom: "", f: () => 0, domaine: [0, 0] };

export function ImageAntecedentCourbe() {
  const [rang, setRang] = useState(0);
  const [x, setX] = useState(2);
  const [cible, setCible] = useState(1);
  const [mode, setMode] = useState<"image" | "antecedent">("image");

  const c = COURBES[rang] ?? COURBE_VIDE;
  const px = (v: number) => 190 + v * 38;
  const py = (v: number) => 110 - v * 20;

  const trace: string[] = [];
  for (let k = -160; k <= 160; k += 1) {
    const v = k / 40;
    const y = c.f(v);
    if (Math.abs(y) > 5.2) continue;
    trace.push(`${trace.length === 0 ? "M" : "L"} ${px(v).toFixed(1)} ${py(y).toFixed(1)}`);
  }

  const image = c.f(x);
  const antecedents: number[] = [];
  for (let k = -160; k < 160; k += 1) {
    const v1 = k / 40;
    const v2 = (k + 1) / 40;
    const y1 = c.f(v1) - cible;
    const y2 = c.f(v2) - cible;
    if (y1 === 0 || (y1 < 0 && y2 > 0) || (y1 > 0 && y2 < 0))
      antecedents.push(Math.round(v1 * 20) / 20);
  }

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <line x1="25" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.5" />
        <line x1={px(0)} y1="10" x2={px(0)} y2="208" stroke="#334155" strokeWidth="1.5" />
        <path d={trace.join(" ")} fill="none" stroke="#2563eb" strokeWidth="2.4" />
        {mode === "image" ? (
          <g>
            <line
              x1={px(x)}
              y1={py(0)}
              x2={px(x)}
              y2={py(image)}
              stroke="#b91c1c"
              strokeWidth="1.4"
              strokeDasharray="4 3"
            />
            <line
              x1={px(0)}
              y1={py(image)}
              x2={px(x)}
              y2={py(image)}
              stroke="#b91c1c"
              strokeWidth="1.4"
              strokeDasharray="4 3"
            />
            <circle cx={px(x)} cy={py(image)} r="5" fill="#b91c1c" />
          </g>
        ) : (
          <g>
            <line
              x1="25"
              y1={py(cible)}
              x2="358"
              y2={py(cible)}
              stroke="#15803d"
              strokeWidth="1.6"
              strokeDasharray="5 3"
            />
            {antecedents.map((v, i) => (
              <g key={i}>
                <circle cx={px(v)} cy={py(cible)} r="5" fill="#15803d" />
                <line
                  x1={px(v)}
                  y1={py(cible)}
                  x2={px(v)}
                  y2={py(0)}
                  stroke="#15803d"
                  strokeWidth="1.2"
                  strokeDasharray="3 2"
                />
              </g>
            ))}
          </g>
        )}
      </svg>

      <Choice<"image" | "antecedent">
        label="Lecture"
        value={mode}
        onChange={setMode}
        options={[
          { value: "image", label: "une image" },
          { value: "antecedent", label: "des antécédents" },
        ]}
      />

      {mode === "image" ? (
        <Ctrl label="valeur de x" value={x} min={-4} max={4} step={0.25} onChange={setX} />
      ) : (
        <Ctrl label="valeur cible" value={cible} min={-5} max={5} step={0.25} onChange={setCible} />
      )}

      <Stat
        label={mode === "image" ? `image de ${fr(x)}` : `antécédents de ${fr(cible)}`}
        value={
          mode === "image"
            ? fr(image)
            : antecedents.length === 0
              ? "aucun"
              : antecedents.map((v) => fr(v)).join(" et ")
        }
      />

      <Verdict tone="ok">
        {mode === "image"
          ? "Pour une image, on part de l'axe horizontal, on monte jusqu'à la courbe, puis on lit sur l'axe vertical. Un nombre a au plus une image."
          : antecedents.length > 1
            ? `Cette valeur a ${antecedents.length} antécédents. Un nombre peut en avoir plusieurs, et c'est ce qui distingue les deux lectures.`
            : antecedents.length === 0
              ? "Cette valeur n'a aucun antécédent : la droite horizontale ne rencontre pas la courbe."
              : "Pour un antécédent, on part de l'axe vertical, on rejoint la courbe, puis on lit sur l'axe horizontal."}
      </Verdict>

      <button
        type="button"
        onClick={() => setRang((r) => (r + 1) % COURBES.length)}
        className={BTN}
      >
        Courbe suivante
      </button>
    </div>
  );
}

export function TauxAccroissement2a() {
  const [x1, setX1] = useState(-3);
  const [x2, setX2] = useState(-1);

  const f = (x: number) => 0.5 * x * x - 1;
  const px = (v: number) => 190 + v * 38;
  const py = (v: number) => 150 - v * 24;

  const trace: string[] = [];
  for (let k = -160; k <= 160; k += 1) {
    const v = k / 40;
    const y = f(v);
    if (y > 5.5) continue;
    trace.push(`${trace.length === 0 ? "M" : "L"} ${px(v).toFixed(1)} ${py(y).toFixed(1)}`);
  }

  const y1 = f(x1);
  const y2 = f(x2);
  const taux = x1 === x2 ? 0 : (y2 - y1) / (x2 - x1);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <line x1="25" y1={py(0)} x2="358" y2={py(0)} stroke="#334155" strokeWidth="1.5" />
        <line x1={px(0)} y1="10" x2={px(0)} y2="208" stroke="#334155" strokeWidth="1.5" />
        <path d={trace.join(" ")} fill="none" stroke="#2563eb" strokeWidth="2.4" />
        <line x1={px(x1)} y1={py(y1)} x2={px(x2)} y2={py(y2)} stroke="#b91c1c" strokeWidth="2.4" />
        <circle cx={px(x1)} cy={py(y1)} r="5" fill="#b91c1c" />
        <circle cx={px(x2)} cy={py(y2)} r="5" fill="#b91c1c" />
        <text x="28" y="26" fontSize="10" fill="#7f1d1d">
          pente du segment : {fr(taux)}
        </text>
      </svg>

      <Ctrl label="première abscisse" value={x1} min={-4} max={4} step={0.25} onChange={setX1} />
      <Ctrl
        label="seconde abscisse"
        value={x2}
        min={-4}
        max={4}
        step={0.25}
        onChange={(v) => setX2(v === x1 ? v + 0.25 : v)}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="variation des images" value={fr(y2 - y1)} />
        <Stat label="variation des abscisses" value={fr(x2 - x1)} />
        <Stat label="taux d'accroissement" value={fr(taux)} />
      </div>

      <Verdict tone={taux >= 0 ? "ok" : "warn"}>
        {taux >= 0
          ? "Le taux est positif, donc la fonction croît entre ces deux abscisses : le segment monte."
          : "Le taux est négatif, donc la fonction décroît entre ces deux abscisses : le segment descend."}
      </Verdict>

      <Verdict tone="warn">
        Place les deux points de part et d'autre du sommet : le taux change de signe. C'est pourquoi
        on ne dit jamais qu'une fonction est croissante sans préciser sur quel intervalle.
      </Verdict>
    </div>
  );
}

type Situation = "partage" | "pourcentage" | "variation" | "echelle";

export function ProportionnaliteSituations2a() {
  const [situation, setSituation] = useState<Situation>("partage");
  const [total, setTotal] = useState(180000);
  const [taux, setTaux] = useState(15);
  const [v1, setV1] = useState(2000);
  const [v2, setV2] = useState(2500);
  const [echelle, setEchelle] = useState(200);
  const [plan, setPlan] = useState(4.5);

  const apports = [200000, 300000, 400000];
  const sommeApports = apports.reduce((s, v) => s + v, 0);
  const coefficient = total / sommeApports;
  const part = (total * taux) / 100;
  const variation = v1 === 0 ? 0 : ((v2 - v1) / v1) * 100;
  const reel = plan * echelle;

  return (
    <div className="space-y-3">
      <Choice<Situation>
        label="Situation"
        value={situation}
        onChange={setSituation}
        options={[
          { value: "partage", label: "partage proportionnel" },
          { value: "pourcentage", label: "pourcentage" },
          { value: "variation", label: "taux de variation" },
          { value: "echelle", label: "échelle" },
        ]}
      />

      {situation === "partage" ? (
        <div className="space-y-3">
          <Ctrl
            label="somme à partager (F)"
            value={total}
            min={30000}
            max={500000}
            step={10000}
            onChange={setTotal}
          />
          <div className="overflow-x-auto rounded-lg border border-border">
            <table className="w-full text-center text-sm">
              <tbody>
                <tr className="border-b border-border">
                  <td className="px-2 py-2 text-left text-xs text-muted-foreground">apport</td>
                  {apports.map((a) => (
                    <td key={a} className="px-3 py-2 text-foreground">
                      {a}
                    </td>
                  ))}
                </tr>
                <tr>
                  <td className="px-2 py-2 text-left text-xs text-muted-foreground">part reçue</td>
                  {apports.map((a) => (
                    <td key={a} className="px-3 py-2 font-semibold text-primary">
                      {fr(a * coefficient, 0)}
                    </td>
                  ))}
                </tr>
              </tbody>
            </table>
          </div>
          <Verdict tone="ok">
            Le coefficient vaut {total} divisé par {sommeApports}, soit {fr(coefficient, 4)}. Chaque
            part s'obtient en multipliant l'apport par ce coefficient, et la somme des parts redonne
            bien {total} F.
          </Verdict>
        </div>
      ) : null}

      {situation === "pourcentage" ? (
        <div className="space-y-3">
          <Ctrl
            label="montant de départ (F)"
            value={total}
            min={1000}
            max={100000}
            step={1000}
            onChange={setTotal}
          />
          <Ctrl label="pourcentage" value={taux} min={1} max={100} step={1} onChange={setTaux} />
          <div className="grid gap-2 sm:grid-cols-3">
            <Stat label={`${taux} % du montant`} value={`${fr(part, 0)} F`} />
            <Stat label="après remise" value={`${fr(total - part, 0)} F`} />
            <Stat label="après hausse" value={`${fr(total + part, 0)} F`} />
          </div>
          <Verdict tone="ok">
            Appliquer {taux} % revient à multiplier par {fr(taux / 100, 3)}. Une remise laisse{" "}
            {100 - taux} % du prix, une hausse en donne {100 + taux} %.
          </Verdict>
        </div>
      ) : null}

      {situation === "variation" ? (
        <div className="space-y-3">
          <Ctrl
            label="valeur de départ"
            value={v1}
            min={100}
            max={10000}
            step={100}
            onChange={setV1}
          />
          <Ctrl
            label="valeur d'arrivée"
            value={v2}
            min={100}
            max={10000}
            step={100}
            onChange={setV2}
          />
          <Stat label="taux de variation" value={`${fr(variation, 2)} %`} />
          <Verdict tone={variation >= 0 ? "ok" : "warn"}>
            {variation >= 0
              ? `Hausse de ${fr(variation, 2)} %. On rapporte la variation ${v2 - v1} à la valeur de départ ${v1}.`
              : `Baisse de ${fr(-variation, 2)} %. Un taux négatif signale toujours une diminution.`}
          </Verdict>
        </div>
      ) : null}

      {situation === "echelle" ? (
        <div className="space-y-3">
          <Ctrl
            label="échelle 1 sur"
            value={echelle}
            min={10}
            max={2000}
            step={10}
            onChange={setEchelle}
          />
          <Ctrl
            label="mesure sur le plan (cm)"
            value={plan}
            min={0.5}
            max={20}
            step={0.5}
            onChange={setPlan}
          />
          <div className="grid gap-2 sm:grid-cols-2">
            <Stat label="mesure réelle en cm" value={fr(reel, 0)} />
            <Stat label="mesure réelle en m" value={fr(reel / 100)} />
          </div>
          <Verdict tone="ok">
            Chaque centimètre du plan vaut {echelle} cm en vrai, donc {fr(plan)} × {echelle} ={" "}
            {fr(reel, 0)} cm, soit {fr(reel / 100)} m.
          </Verdict>
        </div>
      ) : null}

      <Verdict tone="warn">
        Les quatre situations cachent la même idée : un coefficient unique entre deux grandeurs.
        Reconnaître lequel, c'est avoir résolu le problème.
      </Verdict>
    </div>
  );
}

const MODALITES = ["8", "10", "12", "14", "16"] as const;

export function TableauStatistique2a() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([5, 12, 14, 6, 3]);

  const valeurs = MODALITES.map(Number);
  const total = effectifs.reduce((s, v) => s + v, 0);
  const somme = valeurs.reduce((s, v, i) => s + v * (effectifs[i] ?? 0), 0);
  const moyenne = total === 0 ? 0 : somme / total;
  const maxi = Math.max(...effectifs);
  const modes = valeurs.filter((_, i) => effectifs[i] === maxi);

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <thead>
            <tr className="border-b border-border">
              <th className="px-2 py-2 text-left text-xs text-muted-foreground">note</th>
              {MODALITES.map((m) => (
                <th key={m} className="px-2 py-2 text-foreground">
                  {m}
                </th>
              ))}
              <th className="px-2 py-2 text-xs text-muted-foreground">total</th>
            </tr>
          </thead>
          <tbody>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">effectif</td>
              {effectifs.map((e, i) => (
                <td
                  key={i}
                  className={
                    e === maxi ? "px-2 py-2 font-bold text-primary" : "px-2 py-2 text-foreground"
                  }
                >
                  {e}
                </td>
              ))}
              <td className="px-2 py-2 font-semibold text-foreground">{total}</td>
            </tr>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">fréquence</td>
              {effectifs.map((e, i) => (
                <td key={i} className="px-2 py-2 text-xs text-foreground">
                  {total === 0 ? "0" : fr((e / total) * 100, 1)} %
                </td>
              ))}
              <td className="px-2 py-2 text-xs font-semibold text-primary">
                {total === 0
                  ? "0"
                  : fr(
                      effectifs.reduce((s, e) => s + (e / total) * 100, 0),
                      1,
                    )}{" "}
                %
              </td>
            </tr>
            <tr>
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">produit</td>
              {valeurs.map((v, i) => (
                <td key={v} className="px-2 py-2 text-xs text-muted-foreground">
                  {v * (effectifs[i] ?? 0)}
                </td>
              ))}
              <td className="px-2 py-2 text-xs font-semibold text-foreground">{somme}</td>
            </tr>
          </tbody>
        </table>
      </div>

      {MODALITES.map((m, i) => (
        <Ctrl
          key={m}
          label={`effectif de ${m}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={25}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={modes.length > 1 ? "modes" : "mode"} value={modes.join(" et ")} />
        <Stat label="moyenne" value={fr(moyenne)} />
      </div>

      <Verdict tone="ok">
        Moyenne = {somme} ÷ {total} = {fr(moyenne)}. Le mode est la modalité de plus grand effectif,
        ici {modes.join(" et ")}, et non son effectif qui vaut {maxi}.
      </Verdict>

      <Verdict tone="warn">
        Trois contrôles gratuits : la somme des effectifs vaut le total, la somme des pourcentages
        vaut 100, et la moyenne tombe entre la plus petite et la plus grande modalité.
      </Verdict>
    </div>
  );
}

const SPORTS = ["football", "handball", "basket", "athlétisme"] as const;

export function DiagrammeCirculaire2a() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([16, 12, 8, 4]);
  const [demi, setDemi] = useState(false);

  const total = effectifs.reduce((s, v) => s + v, 0);
  const tour = demi ? 180 : 360;
  const angles = effectifs.map((e) => (total === 0 ? 0 : (e / total) * tour));
  const teintes = ["#93c5fd", "#86efac", "#fcd34d", "#fca5a5"];
  const bords = ["#1e3a8a", "#14532d", "#92400e", "#7f1d1d"];

  const cx = 110;
  const cy = demi ? 170 : 110;
  const r = 80;
  let courant = demi ? 180 : 0;

  const secteurs = angles.map((a, i) => {
    const debut = (courant * Math.PI) / 180;
    courant -= a;
    const fin = (courant * Math.PI) / 180;
    const grand = a > 180 ? 1 : 0;
    const d = `M ${cx} ${cy} L ${cx + Math.cos(debut) * r} ${cy - Math.sin(debut) * r} A ${r} ${r} 0 ${grand} 1 ${cx + Math.cos(fin) * r} ${cy - Math.sin(fin) * r} Z`;
    return { d, teinte: teintes[i] ?? "#cbd5e1", bord: bords[i] ?? "#334155", angle: a };
  });

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        {secteurs.map((s, i) => (
          <path key={i} d={s.d} fill={s.teinte} stroke={s.bord} strokeWidth="1.4" />
        ))}
        {SPORTS.map((m, i) => (
          <g key={m}>
            <rect
              x="225"
              y={45 + i * 26}
              width="13"
              height="13"
              fill={teintes[i]}
              stroke={bords[i]}
              strokeWidth="1"
            />
            <text x="245" y={56 + i * 26} fontSize="10" fill="#0f172a">
              {m}, {fr(angles[i] ?? 0, 1)}°
            </text>
          </g>
        ))}
        <text x="225" y="160" fontSize="10" fontWeight="700" fill="#475569">
          total :{" "}
          {fr(
            angles.reduce((s, a) => s + a, 0),
            1,
          )}
          °
        </text>
      </svg>

      <Choice<"circulaire" | "semi">
        label="Type"
        value={demi ? "semi" : "circulaire"}
        onChange={(v) => setDemi(v === "semi")}
        options={[
          { value: "circulaire", label: "circulaire, 360°" },
          { value: "semi", label: "semi-circulaire, 180°" },
        ]}
      />

      {SPORTS.map((m, i) => (
        <Ctrl
          key={m}
          label={`effectif de ${m}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={40}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <Verdict tone="ok">
        Chaque angle vaut la fréquence multipliée par {tour} degrés. Pour le football :{" "}
        {effectifs[0]} ÷ {total} = {total === 0 ? "0" : fr((effectifs[0] ?? 0) / total, 3)}, puis
        multiplié par {tour} donne {fr(angles[0] ?? 0, 1)} degrés.
      </Verdict>

      <Verdict tone="warn">
        Le contrôle est immédiat : la somme des angles doit tomber exactement sur {tour} degrés. Si
        ce n'est pas le cas, une fréquence est fausse.
      </Verdict>
    </div>
  );
}

export function DiagrammeVenn() {
  const [n, setN] = useState(50);
  const [a, setA] = useState(30);
  const [b, setB] = useState(25);
  const [inter, setInter] = useState(12);

  const aSeul = a - inter;
  const bSeul = b - inter;
  const union = a + b - inter;
  const aucun = n - union;
  const coherent = aSeul >= 0 && bSeul >= 0 && aucun >= 0;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <rect
          x="15"
          y="15"
          width="350"
          height="170"
          rx="10"
          fill="#f8fafc"
          stroke="#334155"
          strokeWidth="1.4"
        />
        <text x="26" y="33" fontSize="10" fill="#475569">
          population : {n}
        </text>
        <circle
          cx="150"
          cy="105"
          r="72"
          fill="#bfdbfe"
          fillOpacity="0.55"
          stroke="#1e3a8a"
          strokeWidth="1.6"
        />
        <circle
          cx="235"
          cy="105"
          r="72"
          fill="#bbf7d0"
          fillOpacity="0.55"
          stroke="#14532d"
          strokeWidth="1.6"
        />
        <text x="105" y="110" textAnchor="middle" fontSize="16" fontWeight="700" fill="#1e3a8a">
          {aSeul}
        </text>
        <text x="192" y="110" textAnchor="middle" fontSize="16" fontWeight="700" fill="#0f172a">
          {inter}
        </text>
        <text x="282" y="110" textAnchor="middle" fontSize="16" fontWeight="700" fill="#14532d">
          {bSeul}
        </text>
        <text x="330" y="175" textAnchor="middle" fontSize="14" fontWeight="700" fill="#7f1d1d">
          {aucun}
        </text>
        <text x="110" y="48" textAnchor="middle" fontSize="11" fontWeight="700" fill="#1e3a8a">
          anglais
        </text>
        <text x="282" y="48" textAnchor="middle" fontSize="11" fontWeight="700" fill="#14532d">
          espagnol
        </text>
      </svg>

      <Ctrl label="effectif total" value={n} min={10} max={120} step={1} onChange={setN} />
      <Ctrl label="font de l'anglais" value={a} min={0} max={100} step={1} onChange={setA} />
      <Ctrl label="font de l'espagnol" value={b} min={0} max={100} step={1} onChange={setB} />
      <Ctrl label="font les deux" value={inter} min={0} max={60} step={1} onChange={setInter} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="au moins une langue" value={String(union)} />
        <Stat label="aucune des deux" value={String(aucun)} />
      </div>

      <Verdict tone={coherent ? "ok" : "bad"}>
        {coherent
          ? `Card(A ∪ B) = ${a} + ${b} − ${inter} = ${union}. On retire l'intersection parce que ses éléments ont été comptés deux fois. Il reste ${aucun} personnes sans aucune langue.`
          : "Les données sont incohérentes : l'intersection dépasse l'un des ensembles, ou le total ne suffit pas. Vérifie les effectifs."}
      </Verdict>

      <Verdict tone="warn">
        Méthode : remplis toujours l'intersection en premier, puis complète chaque zone par
        soustraction. En partant des bords, on se trompe presque à coup sûr. Contrôle final :{" "}
        {aSeul} + {inter} + {bSeul} + {aucun} = {aSeul + inter + bSeul + aucun}.
      </Verdict>
    </div>
  );
}

export function ArbresDenombrement() {
  const [e1, setE1] = useState(3);
  const [e2, setE2] = useState(4);
  const [e3, setE3] = useState(2);
  const [mode, setMode] = useState<"choix" | "parties">("choix");
  const [n, setN] = useState(5);

  const total = e1 * e2 * e3;
  const parties = 2 ** n;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        {mode === "choix" ? (
          <g>
            <circle cx="35" cy="100" r="5" fill="#0f172a" />
            {Array.from({ length: e1 }, (_, i) => i).map((i) => {
              const y1 = 100 + (i - (e1 - 1) / 2) * (150 / Math.max(e1, 1));
              return (
                <g key={i}>
                  <line x1="35" y1="100" x2="130" y2={y1} stroke="#2563eb" strokeWidth="1.4" />
                  <circle cx="130" cy={y1} r="4" fill="#2563eb" />
                  {Array.from({ length: Math.min(e2, 4) }, (_, j) => j).map((j) => {
                    const y2 =
                      y1 + (j - (Math.min(e2, 4) - 1) / 2) * (120 / (e1 * Math.min(e2, 4)));
                    return (
                      <g key={j}>
                        <line x1="130" y1={y1} x2="245" y2={y2} stroke="#15803d" strokeWidth="1" />
                        <circle cx="245" cy={y2} r="3" fill="#15803d" />
                      </g>
                    );
                  })}
                </g>
              );
            })}
            <text x="30" y="188" fontSize="10" fill="#475569">
              départ
            </text>
            <text x="112" y="188" fontSize="10" fill="#1e3a8a">
              étape 1 : {e1}
            </text>
            <text x="228" y="188" fontSize="10" fill="#14532d">
              étape 2 : {e2}
            </text>
            <text x="310" y="100" fontSize="12" fontWeight="700" fill="#7f1d1d">
              × {e3}
            </text>
          </g>
        ) : (
          <g>
            {Array.from({ length: Math.min(n, 5) }, (_, i) => i).map((i) => (
              <g key={i}>
                <text x="30" y={40 + i * 28} fontSize="11" fill="#0f172a">
                  élément {i + 1}
                </text>
                <rect
                  x="120"
                  y={28 + i * 28}
                  width="50"
                  height="18"
                  rx="4"
                  fill="#bbf7d0"
                  stroke="#14532d"
                  strokeWidth="1"
                />
                <text x="145" y={41 + i * 28} textAnchor="middle" fontSize="9" fill="#14532d">
                  je prends
                </text>
                <rect
                  x="185"
                  y={28 + i * 28}
                  width="60"
                  height="18"
                  rx="4"
                  fill="#fecaca"
                  stroke="#7f1d1d"
                  strokeWidth="1"
                />
                <text x="215" y={41 + i * 28} textAnchor="middle" fontSize="9" fill="#7f1d1d">
                  je laisse
                </text>
                <text x="262" y={41 + i * 28} fontSize="11" fontWeight="700" fill="#475569">
                  2 choix
                </text>
              </g>
            ))}
          </g>
        )}
      </svg>

      <Choice<"choix" | "parties">
        label="Outil"
        value={mode}
        onChange={setMode}
        options={[
          { value: "choix", label: "arbre de choix" },
          { value: "parties", label: "arbre des parties" },
        ]}
      />

      {mode === "choix" ? (
        <div className="space-y-3">
          <Ctrl
            label="possibilités à l'étape 1"
            value={e1}
            min={1}
            max={6}
            step={1}
            onChange={setE1}
          />
          <Ctrl
            label="possibilités à l'étape 2"
            value={e2}
            min={1}
            max={6}
            step={1}
            onChange={setE2}
          />
          <Ctrl
            label="possibilités à l'étape 3"
            value={e3}
            min={1}
            max={6}
            step={1}
            onChange={setE3}
          />
          <Stat label="nombre total d'issues" value={String(total)} />
          <Verdict tone="ok">
            On multiplie les possibilités de chaque étape : {e1} × {e2} × {e3} = {total}. Trois
            étapes au maximum au programme.
          </Verdict>
        </div>
      ) : (
        <div className="space-y-3">
          <Ctrl label="nombre d'éléments" value={n} min={1} max={10} step={1} onChange={setN} />
          <Stat label="nombre de parties" value={String(parties)} />
          <Verdict tone="ok">
            Pour chaque élément, deux possibilités : le prendre ou le laisser. D'où 2 puissance {n}{" "}
            = {parties} parties.
          </Verdict>
          <Verdict tone="warn">
            N'oublie pas que l'ensemble vide et l'ensemble entier comptent parmi ces parties. C'est
            l'oubli le plus fréquent.
          </Verdict>
        </div>
      )}
    </div>
  );
}
