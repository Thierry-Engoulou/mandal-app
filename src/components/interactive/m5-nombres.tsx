import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème, module 5 : arithmétique, fractions, nombres relatifs. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

function pgcd(a: number, b: number): number {
  return b === 0 ? a : pgcd(b, a % b);
}

function premiersJusqua(n: number): ReadonlyArray<number> {
  const crible = Array.from({ length: n + 1 }, () => true);
  const sortie: number[] = [];
  for (let i = 2; i <= n; i += 1) {
    if (crible[i] === true) {
      sortie.push(i);
      for (let j = i * i; j <= n; j += i) crible[j] = false;
    }
  }
  return sortie;
}

/* ================================================================== */
/* Chapitre 1 : l'arithmétique                                        */
/* ================================================================== */

export function DivisionEuclidiennePasAPas() {
  const [a, setA] = useState(253);
  const [b, setB] = useState(7);
  const [montre, setMontre] = useState(false);

  const q = Math.floor(a / b);
  const r = a - b * q;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="font-mono text-2xl font-bold text-foreground">
          {a} = {b} × {montre ? q : "?"} + {montre ? r : "?"}
        </span>
      </div>

      <Ctrl
        label="dividende a"
        value={a}
        min={10}
        max={999}
        step={1}
        onChange={(v) => {
          setA(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="diviseur b"
        value={b}
        min={2}
        max={30}
        step={1}
        onChange={(v) => {
          setB(v);
          setMontre(false);
        }}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Poser la division
        </button>
      ) : (
        <div className="space-y-2">
          <div className="grid gap-2 sm:grid-cols-3">
            <Stat label="quotient q" value={String(q)} />
            <Stat label="reste r" value={String(r)} />
            <Stat label="r est-il plus petit que b ?" value={r < b ? "oui" : "non"} />
          </div>
          <Verdict tone="ok">
            {b} × {q} = {b * q}, et il manque {r} pour atteindre {a}. Le reste {r} est bien plus
            petit que le diviseur {b} : le couple est le bon.
          </Verdict>
          {r === 0 ? (
            <Verdict tone="warn">
              Le reste est nul : {a} est divisible par {b}. On dit aussi que {b} est un diviseur de{" "}
              {a}, ou que {a} est un multiple de {b}. Trois façons de dire la même chose.
            </Verdict>
          ) : null}
          <button type="button" onClick={() => setMontre(false)} className={BTN}>
            Cacher
          </button>
        </div>
      )}
    </div>
  );
}

export function PuissancesMachine() {
  const [base, setBase] = useState(2);
  const [exposant, setExposant] = useState(5);
  const [second, setSecond] = useState(3);

  const valeur = base ** exposant;
  const produit = base ** (exposant + second);

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="font-mono text-xl text-muted-foreground">
          {Array.from({ length: Math.min(exposant, 9) }, () => base).join(" × ")}
          {exposant > 9 ? " × ..." : ""}
        </span>
        <div className="mt-2 font-mono text-2xl font-bold text-foreground">
          {base}
          <sup>{exposant}</sup> = {valeur.toLocaleString("fr-FR")}
        </div>
      </div>

      <Ctrl label="base a" value={base} min={2} max={10} step={1} onChange={setBase} />
      <Ctrl label="exposant n" value={exposant} min={1} max={12} step={1} onChange={setExposant} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={`${base} puissance ${exposant}`} value={valeur.toLocaleString("fr-FR")} />
        <Stat label={`${base} × ${exposant}`} value={String(base * exposant)} />
      </div>

      <Verdict tone="warn">
        Ne confonds jamais les deux. {base}
        <sup>{exposant}</sup> vaut {valeur.toLocaleString("fr-FR")}, alors que {base} × {exposant}{" "}
        ne vaut que {base * exposant}. L'écart grandit très vite.
      </Verdict>

      <Ctrl
        label="second exposant m"
        value={second}
        min={1}
        max={6}
        step={1}
        onChange={setSecond}
      />

      <Verdict tone="ok">
        {base}
        <sup>{exposant}</sup> × {base}
        <sup>{second}</sup> = {base}
        <sup>{exposant + second}</sup> = {produit.toLocaleString("fr-FR")}. On additionne les
        exposants, parce qu'on met bout à bout {exposant} facteurs et {second} facteurs, soit{" "}
        {exposant + second} en tout.
      </Verdict>
    </div>
  );
}

export function CribleEratosthene() {
  const [barres, setBarres] = useState<ReadonlyArray<number>>([]);
  const nombres = Array.from({ length: 99 }, (_, i) => i + 2);
  const premiers = premiersJusqua(100);

  function barrerLesMultiples(p: number) {
    const nouveaux = nombres.filter((n) => n % p === 0 && n !== p);
    setBarres((b) => Array.from(new Set([...b, ...nouveaux])));
  }

  const restants = nombres.filter((n) => !barres.includes(n));
  const fini = restants.length === premiers.length;

  return (
    <div className="space-y-3">
      <div className="grid grid-cols-10 gap-1">
        {nombres.map((n) => {
          const barre = barres.includes(n);
          return (
            <div
              key={n}
              className={
                barre
                  ? "rounded border border-border px-1 py-1 text-center text-[10px] text-muted-foreground line-through"
                  : "rounded border border-primary bg-primary/10 px-1 py-1 text-center text-[10px] font-bold text-foreground"
              }
            >
              {n}
            </div>
          );
        })}
      </div>

      <div className="flex flex-wrap gap-2">
        {[2, 3, 5, 7].map((p) => (
          <button key={p} type="button" onClick={() => barrerLesMultiples(p)} className={BTN}>
            Barrer les multiples de {p}
          </button>
        ))}
        <button type="button" onClick={() => setBarres([])} className={BTN}>
          Tout effacer
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="nombres encore debout" value={String(restants.length)} />
        <Stat label="nombres premiers jusqu'à 100" value={String(premiers.length)} />
      </div>

      <Verdict tone={fini ? "ok" : "warn"}>
        {fini
          ? "Il reste exactement les 25 nombres premiers inférieurs à 100. Barrer les multiples de 2, 3, 5 et 7 a suffi, parce que 11 × 11 dépasse déjà 100."
          : "Barre les multiples de 2, puis de 3, puis de 5, puis de 7. Ce qui reste debout, ce sont les nombres premiers. Remarque que le nombre 1 ne figure pas dans la grille : il n'est pas premier."}
      </Verdict>
    </div>
  );
}

const A_DECOMPOSER: ReadonlyArray<number> = [180, 504, 360, 735, 1000, 294];

export function DecompositionFacteursPremiers() {
  const [rang, setRang] = useState(0);
  const [etapes, setEtapes] = useState<ReadonlyArray<readonly [number, number]>>([]);

  const depart = A_DECOMPOSER[rang] ?? 180;
  const courant = etapes.reduce((n, e) => n / e[1], depart);
  const fini = courant === 1;

  function diviserPar(p: number) {
    if (courant % p === 0) setEtapes((e) => [...e, [courant, p] as const]);
  }

  const facteurs: Record<number, number> = {};
  etapes.forEach((e) => {
    facteurs[e[1]] = (facteurs[e[1]] ?? 0) + 1;
  });
  const ecriture = Object.keys(facteurs)
    .map(Number)
    .sort((x, y) => x - y)
    .map((p) => (facteurs[p] === 1 ? `${p}` : `${p}^${facteurs[p]}`))
    .join(" × ");

  const possibles = [2, 3, 5, 7, 11, 13].filter((p) => courant % p === 0);

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4">
        <table className="w-full text-center font-mono text-sm">
          <tbody>
            {etapes.map((e, i) => (
              <tr key={i}>
                <td className="py-0.5 text-foreground">{e[0]}</td>
                <td className="border-l border-border py-0.5 pl-3 text-primary">{e[1]}</td>
              </tr>
            ))}
            <tr>
              <td className="py-0.5 font-bold text-foreground">{courant}</td>
              <td className="border-l border-border py-0.5 pl-3 text-muted-foreground">
                {fini ? "" : "?"}
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <p className="text-sm text-muted-foreground">
        Divise {courant} par le plus petit nombre premier possible.
      </p>

      <div className="flex flex-wrap gap-2">
        {[2, 3, 5, 7, 11, 13].map((p) => (
          <button
            key={p}
            type="button"
            disabled={fini}
            onClick={() => diviserPar(p)}
            className={possibles[0] === p ? BTN_ON : BTN}
          >
            ÷ {p}
          </button>
        ))}
      </div>

      {fini ? (
        <div className="space-y-2">
          <Verdict tone="ok">
            {depart} = {ecriture}. Cette écriture est unique : c'est la carte d'identité du nombre.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % A_DECOMPOSER.length);
              setEtapes([]);
            }}
            className={BTN}
          >
            Nombre suivant
          </button>
        </div>
      ) : (
        <Verdict tone="warn">
          Prends toujours le plus petit diviseur premier possible, et recommence avec le quotient.
          Tu t'arrêtes quand tu tombes sur 1.
        </Verdict>
      )}
    </div>
  );
}

export function PgdcPpmc() {
  const [a, setA] = useState(18);
  const [b, setB] = useState(24);

  const divA = Array.from({ length: a }, (_, i) => i + 1).filter((d) => a % d === 0);
  const divB = Array.from({ length: b }, (_, i) => i + 1).filter((d) => b % d === 0);
  const g = pgcd(a, b);
  const p = (a * b) / g;
  const multA = Array.from({ length: 8 }, (_, i) => a * (i + 1));
  const multB = Array.from({ length: 8 }, (_, i) => b * (i + 1));

  function Liste({
    items,
    communs,
    teinte,
  }: {
    items: ReadonlyArray<number>;
    communs: ReadonlyArray<number>;
    teinte: string;
  }) {
    return (
      <div className="flex flex-wrap gap-1">
        {items.map((n) => (
          <span
            key={n}
            className={
              communs.includes(n)
                ? `rounded px-1.5 py-0.5 text-[11px] font-bold ${teinte}`
                : "rounded px-1.5 py-0.5 text-[11px] text-muted-foreground"
            }
          >
            {n}
          </span>
        ))}
      </div>
    );
  }

  const divCommuns = divA.filter((d) => divB.includes(d));
  const multCommuns = multA.filter((m) => multB.includes(m));

  return (
    <div className="space-y-3">
      <Ctrl label="premier nombre" value={a} min={2} max={60} step={1} onChange={setA} />
      <Ctrl label="second nombre" value={b} min={2} max={60} step={1} onChange={setB} />

      <div className="space-y-2 rounded-lg border border-border p-3">
        <p className="text-xs font-semibold text-foreground">Diviseurs de {a}</p>
        <Liste items={divA} communs={divCommuns} teinte="bg-blue-500/15 text-foreground" />
        <p className="text-xs font-semibold text-foreground">Diviseurs de {b}</p>
        <Liste items={divB} communs={divCommuns} teinte="bg-blue-500/15 text-foreground" />
      </div>

      <div className="space-y-2 rounded-lg border border-border p-3">
        <p className="text-xs font-semibold text-foreground">Multiples de {a}</p>
        <Liste items={multA} communs={multCommuns} teinte="bg-emerald-500/15 text-foreground" />
        <p className="text-xs font-semibold text-foreground">Multiples de {b}</p>
        <Liste items={multB} communs={multCommuns} teinte="bg-emerald-500/15 text-foreground" />
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={`PGDC(${a} ; ${b})`} value={String(g)} />
        <Stat label={`PPMC(${a} ; ${b})`} value={String(p)} />
      </div>

      <Verdict tone="ok">
        Le PGDC est le plus grand nombre surligné dans les diviseurs, le PPMC est le plus petit
        surligné dans les multiples. Contrôle utile : PGDC × PPMC = {g} × {p} = {g * p}, et {a} ×{" "}
        {b} = {a * b}. Les deux produits sont toujours égaux.
      </Verdict>
    </div>
  );
}

const NOMBRES_425: ReadonlyArray<number> = [316, 1375, 2348, 5150, 9018, 7700, 1234];

export function Criteres4Et25() {
  const [rang, setRang] = useState(0);
  const [pari4, setPari4] = useState<boolean | null>(null);
  const [pari25, setPari25] = useState<boolean | null>(null);
  const [verifie, setVerifie] = useState(false);

  const n = NOMBRES_425[rang] ?? 0;
  const texte = String(n);
  const deux = Number(texte.slice(-2));
  const div4 = n % 4 === 0;
  const div25 = n % 25 === 0;

  return (
    <div className="space-y-3">
      <div className="flex justify-center gap-1 rounded-lg border border-border bg-secondary/40 p-5">
        {texte.split("").map((c, i) => (
          <span
            key={`${i}-${c}`}
            className={
              i >= texte.length - 2
                ? "rounded border-2 border-primary bg-primary/15 px-2 py-1 text-2xl font-bold text-foreground"
                : "px-2 py-1 text-2xl font-bold text-muted-foreground"
            }
          >
            {c}
          </span>
        ))}
      </div>

      <p className="text-sm text-muted-foreground">
        Seuls les deux derniers chiffres comptent, parce que 100 est divisible par 4 et par 25.
      </p>

      <div className="grid gap-2 sm:grid-cols-2">
        <Choice<"oui" | "non">
          label="divisible par 4 ?"
          value={pari4 === null ? "non" : pari4 ? "oui" : "non"}
          onChange={(v) => setPari4(v === "oui")}
          options={[
            { value: "oui", label: "oui" },
            { value: "non", label: "non" },
          ]}
        />
        <Choice<"oui" | "non">
          label="divisible par 25 ?"
          value={pari25 === null ? "non" : pari25 ? "oui" : "non"}
          onChange={(v) => setPari25(v === "oui")}
          options={[
            { value: "oui", label: "oui" },
            { value: "non", label: "non" },
          ]}
        />
      </div>

      {!verifie ? (
        <button type="button" onClick={() => setVerifie(true)} className={BTN}>
          Appliquer les critères
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={pari4 === div4 ? "ok" : "bad"}>
            Par 4 : les deux derniers chiffres forment {deux}, {div4 ? "" : "qui n'est pas "}
            divisible par 4. Donc {n} {div4 ? "est" : "n'est pas"} divisible par 4
            {div4 ? `, et ${n} ÷ 4 = ${n / 4}` : ""}.
          </Verdict>
          <Verdict tone={pari25 === div25 ? "ok" : "bad"}>
            Par 25 : le nombre se termine par {texte.slice(-2)},{" "}
            {div25 ? "qui figure" : "qui ne figure pas"} dans la liste 00, 25, 50, 75. Donc {n}{" "}
            {div25 ? "est" : "n'est pas"} divisible par 25
            {div25 ? `, et ${n} ÷ 25 = ${n / 25}` : ""}.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % NOMBRES_425.length);
              setPari4(null);
              setPari25(null);
              setVerifie(false);
            }}
            className={BTN}
          >
            Nombre suivant
          </button>
        </div>
      )}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 2 : les fractions                                         */
/* ================================================================== */

const A_SIMPLIFIER: ReadonlyArray<readonly [number, number]> = [
  [84, 126],
  [36, 48],
  [45, 60],
  [91, 143],
  [72, 96],
];

export function FractionIrreductible5() {
  const [rang, setRang] = useState(0);
  const [n, setN] = useState(84);
  const [d, setD] = useState(126);

  const g = pgcd(n, d);
  const irreductible = g === 1;
  const diviseurs = [2, 3, 5, 7, 11, 13].filter((p) => n % p === 0 && d % p === 0);

  function charger(i: number) {
    const f = A_SIMPLIFIER[i] ?? [1, 1];
    setN(f[0]);
    setD(f[1]);
  }

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="text-3xl font-bold text-foreground">{n}</div>
        <div className="mx-auto my-1 h-0.5 w-16 bg-foreground" />
        <div className="text-3xl font-bold text-foreground">{d}</div>
      </div>

      <p className="text-sm text-muted-foreground">
        Divise le haut et le bas par un même nombre. La valeur ne change pas, seule l'écriture
        change.
      </p>

      <div className="flex flex-wrap gap-2">
        {[2, 3, 5, 7, 11, 13].map((p) => (
          <button
            key={p}
            type="button"
            disabled={!diviseurs.includes(p)}
            onClick={() => {
              setN(n / p);
              setD(d / p);
            }}
            className={diviseurs.includes(p) ? BTN_ON : BTN}
          >
            ÷ {p}
          </button>
        ))}
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="PGDC du haut et du bas" value={String(g)} />
        <Stat label="irréductible ?" value={irreductible ? "oui" : "pas encore"} />
      </div>

      <Verdict tone={irreductible ? "ok" : "warn"}>
        {irreductible
          ? `${n} et ${d} n'ont plus que 1 comme diviseur commun : la fraction est irréductible. C'est sous cette forme qu'on présente un résultat.`
          : `Il reste un diviseur commun, le PGDC vaut ${g}. Tu peux continuer pas à pas, ou diviser d'un coup par ${g}.`}
      </Verdict>

      <button
        type="button"
        onClick={() => {
          const i = (rang + 1) % A_SIMPLIFIER.length;
          setRang(i);
          charger(i);
        }}
        className={BTN}
      >
        Fraction suivante
      </button>
    </div>
  );
}

function Barre({ num, den, teinte }: { num: number; den: number; teinte: string }) {
  const parts = Array.from({ length: Math.min(den, 36) }, (_, i) => i);
  return (
    <svg viewBox="0 0 300 30" width="100%" height="30" xmlns="http://www.w3.org/2000/svg">
      <rect x="0" y="2" width="300" height="26" fill="#ffffff" stroke="#64748b" strokeWidth="1.3" />
      {parts.map((i) => (
        <rect
          key={i}
          x={(300 / Math.min(den, 36)) * i}
          y={2}
          width={300 / Math.min(den, 36)}
          height={26}
          fill={i < num ? teinte : "#ffffff"}
          stroke="#94a3b8"
          strokeWidth="0.7"
        />
      ))}
    </svg>
  );
}

export function FractionsMemeDenominateur() {
  const [n1, setN1] = useState(5);
  const [d1, setD1] = useState(6);
  const [n2, setN2] = useState(7);
  const [d2, setD2] = useState(9);
  const [reduit, setReduit] = useState(false);

  const den = (d1 * d2) / pgcd(d1, d2);
  const a1 = n1 * (den / d1);
  const a2 = n2 * (den / d2);
  const vraie = a1 < a2 ? "<" : a1 > a2 ? ">" : "=";

  return (
    <div className="space-y-3">
      <p className="text-center text-lg font-semibold text-foreground">
        {reduit ? `${a1}/${den}` : `${n1}/${d1}`} {vraie === "=" ? "=" : "?"}{" "}
        {reduit ? `${a2}/${den}` : `${n2}/${d2}`}
      </p>

      <Barre num={reduit ? a1 : n1} den={reduit ? den : d1} teinte="#bfdbfe" />
      <Barre num={reduit ? a2 : n2} den={reduit ? den : d2} teinte="#bbf7d0" />

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl
          label="numérateur de la première"
          value={n1}
          min={1}
          max={11}
          step={1}
          onChange={(v) => {
            setN1(v);
            setReduit(false);
          }}
        />
        <Ctrl
          label="dénominateur de la première"
          value={d1}
          min={2}
          max={12}
          step={1}
          onChange={(v) => {
            setD1(v);
            setReduit(false);
          }}
        />
        <Ctrl
          label="numérateur de la seconde"
          value={n2}
          min={1}
          max={11}
          step={1}
          onChange={(v) => {
            setN2(v);
            setReduit(false);
          }}
        />
        <Ctrl
          label="dénominateur de la seconde"
          value={d2}
          min={2}
          max={12}
          step={1}
          onChange={(v) => {
            setD2(v);
            setReduit(false);
          }}
        />
      </div>

      {!reduit ? (
        <button type="button" onClick={() => setReduit(true)} className={BTN}>
          Réduire au même dénominateur
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">
            Le PPMC de {d1} et {d2} vaut {den}. Les deux barres sont maintenant découpées pareil,
            donc comparables case par case : {a1}/{den} {vraie} {a2}/{den}, autrement dit {n1}/{d1}{" "}
            {vraie} {n2}/{d2}.
          </Verdict>
          <button type="button" onClick={() => setReduit(false)} className={BTN}>
            Revenir aux fractions de départ
          </button>
        </div>
      )}
    </div>
  );
}

export function FractionsSommeDifference() {
  const [n1, setN1] = useState(2);
  const [d1, setD1] = useState(5);
  const [n2, setN2] = useState(1);
  const [d2, setD2] = useState(3);
  const [op, setOp] = useState<"plus" | "moins">("plus");
  const [faute, setFaute] = useState(false);

  const den = (d1 * d2) / pgcd(d1, d2);
  const a1 = n1 * (den / d1);
  const a2 = n2 * (den / d2);
  const sn = op === "plus" ? a1 + a2 : a1 - a2;
  const g = pgcd(Math.abs(sn), den) || 1;

  return (
    <div className="space-y-3">
      <p className="text-center text-xl font-semibold text-foreground">
        {n1}/{d1} {op === "plus" ? "+" : "−"} {n2}/{d2} = {sn}/{den}
        {g > 1 ? ` = ${sn / g}/${den / g}` : ""}
      </p>

      <Barre num={a1} den={den} teinte="#bfdbfe" />
      <Barre num={Math.max(a2, 0)} den={den} teinte="#bbf7d0" />

      <Choice<"plus" | "moins">
        label="Opération"
        value={op}
        onChange={setOp}
        options={[
          { value: "plus", label: "addition" },
          { value: "moins", label: "soustraction" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="numérateur 1" value={n1} min={1} max={9} step={1} onChange={setN1} />
        <Ctrl label="dénominateur 1" value={d1} min={2} max={10} step={1} onChange={setD1} />
        <Ctrl label="numérateur 2" value={n2} min={1} max={9} step={1} onChange={setN2} />
        <Ctrl label="dénominateur 2" value={d2} min={2} max={10} step={1} onChange={setD2} />
      </div>

      <Verdict tone="ok">
        Au dénominateur commun {den}, les deux fractions deviennent {a1}/{den} et {a2}/{den}. On{" "}
        {op === "plus" ? "additionne" : "soustrait"} alors les numérateurs, et on garde le
        dénominateur.
      </Verdict>

      <button type="button" onClick={() => setFaute((f) => !f)} className={BTN}>
        {faute ? "Cacher" : "Et si j'additionnais aussi les dénominateurs ?"}
      </button>

      {faute ? (
        <Verdict tone="bad">
          On obtiendrait {n1 + n2}/{d1 + d2}, soit environ {fr((n1 + n2) / (d1 + d2))}, alors que la
          vraie réponse vaut environ {fr(sn / den)}. Le dénominateur est le nom de la part, pas une
          quantité : on n'additionne pas le mot "cinquième" comme on additionne des objets.
        </Verdict>
      ) : null}
    </div>
  );
}

export function FractionsQuatreOperations() {
  const [n1, setN1] = useState(3);
  const [d1, setD1] = useState(4);
  const [n2, setN2] = useState(9);
  const [d2, setD2] = useState(8);
  const [op, setOp] = useState<"+" | "−" | "×" | "÷">("÷");

  const den = (d1 * d2) / pgcd(d1, d2);
  let num = 0;
  let denom = 1;
  if (op === "+") {
    num = n1 * (den / d1) + n2 * (den / d2);
    denom = den;
  } else if (op === "−") {
    num = n1 * (den / d1) - n2 * (den / d2);
    denom = den;
  } else if (op === "×") {
    num = n1 * n2;
    denom = d1 * d2;
  } else {
    num = n1 * d2;
    denom = d1 * n2;
  }
  const g = pgcd(Math.abs(num), denom) || 1;

  const etape =
    op === "+" || op === "−"
      ? `On réduit au même dénominateur ${den}, puis on ${op === "+" ? "additionne" : "soustrait"} les numérateurs.`
      : op === "×"
        ? "On multiplie les numérateurs entre eux et les dénominateurs entre eux. Aucun dénominateur commun n'est nécessaire."
        : `On multiplie par l'inverse : ${n1}/${d1} × ${d2}/${n2}.`;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="text-xl font-semibold text-foreground">
          {n1}/{d1} {op} {n2}/{d2} = {num}/{denom}
          {g > 1 ? ` = ${num / g}/${denom / g}` : ""}
        </span>
      </div>

      <Choice<"+" | "−" | "×" | "÷">
        label="Opération"
        value={op}
        onChange={setOp}
        options={[
          { value: "+", label: "+" },
          { value: "−", label: "−" },
          { value: "×", label: "×" },
          { value: "÷", label: "÷" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="numérateur 1" value={n1} min={1} max={9} step={1} onChange={setN1} />
        <Ctrl label="dénominateur 1" value={d1} min={2} max={10} step={1} onChange={setD1} />
        <Ctrl label="numérateur 2" value={n2} min={1} max={9} step={1} onChange={setN2} />
        <Ctrl label="dénominateur 2" value={d2} min={2} max={10} step={1} onChange={setD2} />
      </div>

      <Verdict tone="ok">{etape}</Verdict>

      {g > 1 ? (
        <Verdict tone="warn">
          Le résultat se simplifie par {g}. Un devoir rendu avec une fraction non simplifiée perd
          des points, même quand le calcul est juste.
        </Verdict>
      ) : null}

      {op === "×" ? (
        <p className="text-xs text-muted-foreground">
          Astuce : simplifie avant de multiplier, en croix si besoin. C'est bien plus court que de
          simplifier un gros produit à la fin.
        </p>
      ) : null}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 3 : les nombres décimaux relatifs                          */
/* ================================================================== */

function DroiteRelatifs({
  points,
  min = -8,
  max = 8,
}: {
  points: ReadonlyArray<{ x: number; nom: string; teinte: string }>;
  min?: number;
  max?: number;
}) {
  const px = (x: number) => 25 + ((x - min) / (max - min)) * 330;
  const crans = Array.from({ length: max - min + 1 }, (_, i) => min + i);
  return (
    <svg viewBox="0 0 380 100" width="100%" height="100" xmlns="http://www.w3.org/2000/svg">
      <line x1="15" y1="55" x2="370" y2="55" stroke="#334155" strokeWidth="2" />
      {crans.map((c) => (
        <g key={c}>
          <line
            x1={px(c)}
            y1={c === 0 ? 46 : 50}
            x2={px(c)}
            y2={c === 0 ? 64 : 60}
            stroke="#334155"
            strokeWidth="1"
          />
          <text x={px(c)} y={78} textAnchor="middle" fontSize="9" fill="#475569">
            {c}
          </text>
        </g>
      ))}
      {points.map((p) => (
        <g key={p.nom}>
          <circle cx={px(p.x)} cy={55} r={5} fill={p.teinte} />
          <text
            x={px(p.x)}
            y={36}
            textAnchor="middle"
            fontSize="10"
            fontWeight="700"
            fill={p.teinte}
          >
            {p.nom}
          </text>
        </g>
      ))}
    </svg>
  );
}

const A_RANGER: ReadonlyArray<ReadonlyArray<number>> = [
  [-2.5, 3, -7, 0, -2.05],
  [-1.8, 0.3, -0.9, 2, -2.1],
  [4, -4, 1.5, -1.5, 0],
  [-6.2, -6.02, -6.5, -5.9, -6],
];

export function RangerRelatifs5() {
  const [rang, setRang] = useState(0);
  const [montre, setMontre] = useState(false);

  const serie = A_RANGER[rang] ?? [];
  const triee = [...serie].sort((a, b) => a - b);
  const teintes = ["#b91c1c", "#15803d", "#2563eb", "#ca8a04", "#7c3aed"];

  return (
    <div className="space-y-3">
      <p className="text-center text-base font-semibold text-foreground">
        {serie.map((x) => fr(x)).join("  ;  ")}
      </p>

      <DroiteRelatifs
        points={serie.map((x, i) => ({
          x,
          nom: fr(x),
          teinte: teintes[i % teintes.length] ?? "#334155",
        }))}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Ranger dans l'ordre croissant
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">{triee.map((x) => fr(x)).join(" < ")}</Verdict>
          <Verdict tone="warn">
            Il suffit de lire la droite de gauche à droite. Le plus à gauche est toujours le plus
            petit, même quand sa distance à zéro est la plus grande.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % A_RANGER.length);
              setMontre(false);
            }}
            className={BTN}
          >
            Série suivante
          </button>
        </div>
      )}
    </div>
  );
}

export function SommeRelatifsFlechee() {
  const [a, setA] = useState(-8);
  const [b, setB] = useState(5);

  const somme = a + b;
  const memeSigne = (a < 0 && b < 0) || (a > 0 && b > 0);
  const px = (x: number) => 25 + ((x + 16) / 32) * 330;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <line x1="15" y1="105" x2="370" y2="105" stroke="#334155" strokeWidth="2" />
        {Array.from({ length: 17 }, (_, i) => -16 + i * 2).map((c) => (
          <g key={c}>
            <line
              x1={px(c)}
              y1={c === 0 ? 96 : 100}
              x2={px(c)}
              y2={c === 0 ? 114 : 110}
              stroke="#334155"
              strokeWidth="1"
            />
            <text x={px(c)} y={128} textAnchor="middle" fontSize="8" fill="#475569">
              {c}
            </text>
          </g>
        ))}
        <line x1={px(0)} y1="72" x2={px(a)} y2="72" stroke="#2563eb" strokeWidth="3" />
        <circle cx={px(a)} cy="72" r="4" fill="#2563eb" />
        <text
          x={(px(0) + px(a)) / 2}
          y="64"
          textAnchor="middle"
          fontSize="10"
          fontWeight="700"
          fill="#1e3a8a"
        >
          {a}
        </text>
        <line x1={px(a)} y1="46" x2={px(somme)} y2="46" stroke="#15803d" strokeWidth="3" />
        <circle cx={px(somme)} cy="46" r="4" fill="#15803d" />
        <text
          x={(px(a) + px(somme)) / 2}
          y="38"
          textAnchor="middle"
          fontSize="10"
          fontWeight="700"
          fill="#14532d"
        >
          {b > 0 ? `+${b}` : b}
        </text>
        <circle cx={px(somme)} cy="105" r="5.5" fill="#b91c1c" />
        <text
          x={px(somme)}
          y="146"
          textAnchor="middle"
          fontSize="11"
          fontWeight="700"
          fill="#7f1d1d"
        >
          {somme}
        </text>
      </svg>

      <Ctrl label="premier nombre" value={a} min={-15} max={15} step={1} onChange={setA} />
      <Ctrl label="second nombre" value={b} min={-15} max={15} step={1} onChange={setB} />

      <Stat label={`(${a}) + (${b})`} value={String(somme)} />

      <Verdict tone="ok">
        {memeSigne
          ? `Mêmes signes : les deux flèches vont dans le même sens. On garde le signe et on additionne les distances à zéro, ${Math.abs(a)} + ${Math.abs(b)} = ${Math.abs(somme)}.`
          : somme === 0
            ? "Les deux flèches ont la même longueur et des sens opposés : elles se compensent exactement, et la somme est nulle. Ce sont deux opposés."
            : `Signes contraires : les flèches s'opposent. On prend le signe de la plus longue et on soustrait, ${Math.max(Math.abs(a), Math.abs(b))} − ${Math.min(Math.abs(a), Math.abs(b))} = ${Math.abs(somme)}.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Pour une soustraction, transforme d'abord : a − b revient à a + (−b). Tu n'auras plus qu'une
        seule règle à appliquer.
      </p>
    </div>
  );
}

export function RegleDesSignes() {
  const [a, setA] = useState(-4);
  const [b, setB] = useState(-3);
  const [op, setOp] = useState<"×" | "÷">("×");
  const [pari, setPari] = useState<"+" | "−" | "">("");

  const resultat = op === "×" ? a * b : b === 0 ? 0 : a / b;
  const signeVrai = resultat > 0 ? "+" : resultat < 0 ? "−" : "+";
  const memeSigne = a * b > 0;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="font-mono text-2xl font-bold text-foreground">
          ({a}) {op} ({b}) = {pari === "" ? "?" : fr(resultat)}
        </span>
      </div>

      <Ctrl
        label="premier nombre"
        value={a}
        min={-12}
        max={12}
        step={1}
        onChange={(v) => {
          setA(v === 0 ? 1 : v);
          setPari("");
        }}
      />
      <Ctrl
        label="second nombre"
        value={b}
        min={-12}
        max={12}
        step={1}
        onChange={(v) => {
          setB(v === 0 ? 1 : v);
          setPari("");
        }}
      />

      <Choice<"×" | "÷">
        label="Opération"
        value={op}
        onChange={(v) => {
          setOp(v);
          setPari("");
        }}
        options={[
          { value: "×", label: "multiplication" },
          { value: "÷", label: "division" },
        ]}
      />

      <p className="text-sm text-muted-foreground">
        Prévois le signe du résultat avant de le dévoiler.
      </p>

      <div className="flex gap-2">
        <button type="button" onClick={() => setPari("+")} className={pari === "+" ? BTN_ON : BTN}>
          positif
        </button>
        <button type="button" onClick={() => setPari("−")} className={pari === "−" ? BTN_ON : BTN}>
          négatif
        </button>
      </div>

      {pari !== "" ? (
        <Verdict tone={pari === signeVrai ? "ok" : "bad"}>
          {memeSigne
            ? "Deux nombres de même signe : le résultat est positif."
            : "Deux nombres de signes contraires : le résultat est négatif."}{" "}
          La règle est la même pour la multiplication et pour la division.
        </Verdict>
      ) : null}

      <Verdict tone="warn">
        Avec plusieurs facteurs, compte simplement les signes moins. Un nombre pair de moins donne
        un résultat positif, un nombre impair donne un résultat négatif. C'est pour cela que (−2)
        puissance 4 vaut +16, alors que (−2) puissance 3 vaut −8.
      </Verdict>
    </div>
  );
}
