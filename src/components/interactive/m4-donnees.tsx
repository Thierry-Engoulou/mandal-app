import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : proportionnalite et statistiques. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

export function ProduitEnCroix() {
  const [a, setA] = useState(3);
  const [b, setB] = useState(1500);
  const [c, setC] = useState(7);
  const [montre, setMontre] = useState(false);

  const d = a === 0 ? 0 : (b * c) / a;

  return (
    <div className="space-y-3">
      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <tbody>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-left text-xs text-muted-foreground">kilos</td>
              <td className="px-4 py-3 text-lg font-semibold text-foreground">{a}</td>
              <td className="px-4 py-3 text-lg font-semibold text-foreground">{c}</td>
            </tr>
            <tr>
              <td className="px-3 py-2 text-left text-xs text-muted-foreground">prix en F</td>
              <td className="px-4 py-3 text-lg text-foreground">{b}</td>
              <td className="px-4 py-3 text-lg font-bold text-primary">{montre ? fr(d) : "x"}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <svg viewBox="0 0 300 70" width="100%" height="70" xmlns="http://www.w3.org/2000/svg">
        <line
          x1="60"
          y1="18"
          x2="230"
          y2="52"
          stroke="#b91c1c"
          strokeWidth="1.8"
          strokeDasharray="5 3"
        />
        <line
          x1="230"
          y1="18"
          x2="60"
          y2="52"
          stroke="#15803d"
          strokeWidth="1.8"
          strokeDasharray="5 3"
        />
        <text x="150" y="14" textAnchor="middle" fontSize="10" fill="#475569">
          les deux diagonales donnent le même produit
        </text>
        <text x="150" y="66" textAnchor="middle" fontSize="10" fill="#475569">
          {a} × x = {c} × {b}
        </text>
      </svg>

      <Ctrl
        label="première quantité"
        value={a}
        min={1}
        max={20}
        step={1}
        onChange={(v) => {
          setA(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="son prix"
        value={b}
        min={100}
        max={10000}
        step={100}
        onChange={(v) => {
          setB(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="quantité cherchée"
        value={c}
        min={1}
        max={30}
        step={1}
        onChange={(v) => {
          setC(v);
          setMontre(false);
        }}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Croiser et isoler x
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">
            {a} × x = {c} × {b} = {c * b}, donc x = {c * b} ÷ {a} = {fr(d)} F.
          </Verdict>
          <Verdict tone="warn">
            Avant de croiser, vérifie que les grandeurs de même nature sont bien sur la même ligne.
            Mélanger des kilos et des francs sur une ligne fausse tout le calcul.
          </Verdict>
          <Stat label="coefficient de proportionnalité" value={`${fr(b / a)} F par kilo`} />
        </div>
      )}
    </div>
  );
}

export function LineariteTableau() {
  const [base, setBase] = useState({ x: 5, y: 1750 });
  const [colonnes, setColonnes] = useState<
    ReadonlyArray<{ x: number; y: number; origine: string }>
  >([]);
  const [facteur, setFacteur] = useState(2);
  const [choix, setChoix] = useState<ReadonlyArray<number>>([]);

  const toutes = [{ x: base.x, y: base.y, origine: "donnée de départ" }, ...colonnes];

  function multiplier() {
    const i = choix[0];
    if (i === undefined) return;
    const c = toutes[i];
    if (!c) return;
    setColonnes((k) => [
      ...k,
      { x: c.x * facteur, y: c.y * facteur, origine: `${c.x} × ${facteur}` },
    ]);
    setChoix([]);
  }

  function additionner() {
    const [i, j] = choix;
    if (i === undefined || j === undefined) return;
    const u = toutes[i];
    const v = toutes[j];
    if (!u || !v) return;
    setColonnes((k) => [...k, { x: u.x + v.x, y: u.y + v.y, origine: `${u.x} + ${v.x}` }]);
    setChoix([]);
  }

  function basculer(i: number) {
    setChoix((c) => (c.includes(i) ? c.filter((k) => k !== i) : [...c, i].slice(-2)));
  }

  return (
    <div className="space-y-3">
      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <tbody>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">cahiers</td>
              {toutes.map((c, i) => (
                <td
                  key={i}
                  onClick={() => basculer(i)}
                  className={
                    choix.includes(i)
                      ? "cursor-pointer bg-primary/15 px-3 py-2 font-semibold text-foreground"
                      : "cursor-pointer px-3 py-2 font-semibold text-foreground"
                  }
                >
                  {c.x}
                </td>
              ))}
            </tr>
            <tr>
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">prix en F</td>
              {toutes.map((c, i) => (
                <td
                  key={i}
                  onClick={() => basculer(i)}
                  className={
                    choix.includes(i)
                      ? "cursor-pointer bg-primary/15 px-3 py-2 text-foreground"
                      : "cursor-pointer px-3 py-2 text-foreground"
                  }
                >
                  {c.y}
                </td>
              ))}
            </tr>
          </tbody>
        </table>
      </div>

      <p className="text-xs text-muted-foreground">
        Clique une ou deux colonnes, puis choisis l'opération.
      </p>

      <Ctrl
        label="facteur multiplicateur"
        value={facteur}
        min={2}
        max={6}
        step={1}
        onChange={setFacteur}
      />

      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={choix.length !== 1} onClick={multiplier} className={BTN}>
          multiplier par {facteur}
        </button>
        <button type="button" disabled={choix.length !== 2} onClick={additionner} className={BTN}>
          additionner les deux colonnes
        </button>
        <button
          type="button"
          onClick={() => {
            setColonnes([]);
            setChoix([]);
          }}
          className={BTN}
        >
          Recommencer
        </button>
      </div>

      <Verdict tone="ok">
        Dans un tableau de proportionnalité, on peut multiplier une colonne par un nombre, ou
        additionner deux colonnes. Le coefficient reste le même : ici {fr(base.y / base.x)} F par
        cahier.
      </Verdict>

      <Verdict tone="warn">
        Ces gestes ne valent que pour la proportionnalité. Avec des frais fixes, additionner deux
        colonnes compterait les frais deux fois, et le résultat serait faux.
      </Verdict>
    </div>
  );
}

const NOTES = [5, 6, 7, 8, 9, 10] as const;

export function FrequencesMode() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([3, 4, 6, 4, 2, 1]);

  const total = effectifs.reduce((s, v) => s + v, 0);
  const maxi = Math.max(...effectifs);
  const modes = NOTES.filter((_, i) => effectifs[i] === maxi);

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
              {NOTES.map((n) => (
                <th key={n} className="px-2 py-2 text-foreground">
                  {n}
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
            <tr>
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
          </tbody>
        </table>
      </div>

      {NOTES.map((n, i) => (
        <Ctrl
          key={n}
          label={`effectif de la note ${n}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={15}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <Stat label={modes.length > 1 ? "modes" : "mode"} value={modes.join(" et ")} />

      <Verdict tone={modes.length > 1 ? "warn" : "ok"}>
        {modes.length > 1
          ? `Deux modalités sont à égalité au sommet : la série est bimodale, et ses modes sont ${modes.join(" et ")}.`
          : `Le plus grand effectif est ${maxi}, atteint pour la note ${modes[0]}. Le mode est donc ${modes[0]}, et non ${maxi}.`}
      </Verdict>

      <Verdict tone="warn">
        Le total des pourcentages doit toujours tomber sur 100. C'est le contrôle à faire avant de
        conclure quoi que ce soit.
      </Verdict>
    </div>
  );
}

export function MoyennePonderee() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([3, 4, 6, 4, 2, 1]);
  const [montreNaive, setMontreNaive] = useState(false);

  const total = effectifs.reduce((s, v) => s + v, 0);
  const somme = NOTES.reduce((s, n, i) => s + n * (effectifs[i] ?? 0), 0);
  const moyenne = total === 0 ? 0 : somme / total;
  const naive = NOTES.reduce((s, n) => s + n, 0) / NOTES.length;

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <tbody>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">note</td>
              {NOTES.map((n) => (
                <td key={n} className="px-2 py-2 font-semibold text-foreground">
                  {n}
                </td>
              ))}
            </tr>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">effectif</td>
              {effectifs.map((e, i) => (
                <td key={i} className="px-2 py-2 text-foreground">
                  {e}
                </td>
              ))}
            </tr>
            <tr>
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">produit</td>
              {NOTES.map((n, i) => (
                <td key={n} className="px-2 py-2 text-xs text-primary">
                  {n * (effectifs[i] ?? 0)}
                </td>
              ))}
            </tr>
          </tbody>
        </table>
      </div>

      {NOTES.map((n, i) => (
        <Ctrl
          key={n}
          label={`effectif de ${n}`}
          value={effectifs[i] ?? 0}
          min={0}
          max={15}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="somme des produits" value={String(somme)} />
        <Stat label="effectif total" value={String(total)} />
        <Stat label="moyenne" value={fr(moyenne)} />
      </div>

      <Verdict tone="ok">
        Moyenne = somme des produits divisée par l'effectif total = {somme} ÷ {total} ={" "}
        {fr(moyenne)}.
      </Verdict>

      <button type="button" onClick={() => setMontreNaive((m) => !m)} className={BTN}>
        {montreNaive ? "Cacher" : "Et si j'oubliais les effectifs ?"}
      </button>

      {montreNaive ? (
        <Verdict tone="bad">
          En faisant la moyenne des six notes sans tenir compte des effectifs, on obtiendrait{" "}
          {fr(naive)}, ce qui supposerait qu'un seul élève a eu chaque note. L'écart avec{" "}
          {fr(moyenne)} montre à quel point les effectifs comptent.
        </Verdict>
      ) : null}
    </div>
  );
}

const MODALITES = ["à pied", "moto-taxi", "bus", "voiture"] as const;

export function DiagrammeBatonsBandes() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([22, 15, 9, 4]);
  const [type, setType] = useState<"batons" | "bandes">("batons");
  const [tronque, setTronque] = useState(false);

  const maxi = Math.max(...effectifs, 1);
  const bas = tronque ? Math.min(...effectifs) - 1 : 0;
  const amplitude = Math.max(maxi - bas, 1);
  const teintes = ["#93c5fd", "#86efac", "#fcd34d", "#fca5a5"];
  const bords = ["#1e3a8a", "#14532d", "#92400e", "#7f1d1d"];

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <line x1="55" y1="175" x2="365" y2="175" stroke="#334155" strokeWidth="1.8" />
        <line x1="55" y1="175" x2="55" y2="20" stroke="#334155" strokeWidth="1.8" />
        <text x="35" y="179" fontSize="9" fill="#475569">
          {bas}
        </text>
        <text x="30" y="26" fontSize="9" fill="#475569">
          {maxi}
        </text>
        {effectifs.map((e, i) => {
          const h = Math.max(((e - bas) / amplitude) * 150, 0);
          return type === "batons" ? (
            <g key={i}>
              <line
                x1={95 + i * 72}
                y1={175}
                x2={95 + i * 72}
                y2={175 - h}
                stroke={bords[i]}
                strokeWidth="5"
              />
              <circle cx={95 + i * 72} cy={175 - h} r="4" fill={bords[i]} />
              <text x={95 + i * 72} y={170 - h} textAnchor="middle" fontSize="10" fill={bords[i]}>
                {e}
              </text>
            </g>
          ) : (
            <g key={i}>
              <rect
                x={75 + i * 72}
                y={175 - h}
                width="40"
                height={h}
                fill={teintes[i]}
                stroke={bords[i]}
                strokeWidth="1.3"
              />
              <text x={95 + i * 72} y={170 - h} textAnchor="middle" fontSize="10" fill={bords[i]}>
                {e}
              </text>
            </g>
          );
        })}
        {MODALITES.map((m, i) => (
          <text key={m} x={95 + i * 72} y="192" textAnchor="middle" fontSize="9" fill="#0f172a">
            {m}
          </text>
        ))}
      </svg>

      <Choice<"batons" | "bandes">
        label="Type de diagramme"
        value={type}
        onChange={setType}
        options={[
          { value: "batons", label: "à bâtons" },
          { value: "bandes", label: "à bandes" },
        ]}
      />

      {MODALITES.map((m, i) => (
        <Ctrl
          key={m}
          label={`effectif de "${m}"`}
          value={effectifs[i] ?? 0}
          min={0}
          max={40}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <button
        type="button"
        onClick={() => setTronque((t) => !t)}
        className={tronque ? BTN_ON : BTN}
      >
        {tronque ? "Remettre l'axe à zéro" : "Tronquer l'axe vertical"}
      </button>

      <Verdict tone={tronque ? "bad" : "ok"}>
        {tronque
          ? "L'axe ne part plus de zéro : les écarts paraissent énormes alors que les effectifs n'ont pas changé. C'est une façon courante de tromper le lecteur."
          : "L'axe part de zéro, donc les hauteurs sont proportionnelles aux effectifs. C'est la seule lecture honnête."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Premier réflexe devant un diagramme : regarder l'échelle de l'axe vertical, et vérifier s'il
        représente des effectifs ou des fréquences.
      </p>
    </div>
  );
}
