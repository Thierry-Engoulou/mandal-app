import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : arithmetique et nombres rationnels. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

function decomposer(n: number): Record<number, number> {
  const f: Record<number, number> = {};
  let m = n;
  for (let p = 2; p * p <= m; p += 1) {
    while (m % p === 0) {
      f[p] = (f[p] ?? 0) + 1;
      m /= p;
    }
  }
  if (m > 1) f[m] = (f[m] ?? 0) + 1;
  return f;
}

function ecrire(f: Record<number, number>): string {
  const cles = Object.keys(f)
    .map(Number)
    .sort((a, b) => a - b);
  if (cles.length === 0) return "1";
  return cles.map((p) => (f[p] === 1 ? `${p}` : `${p}^${f[p]}`)).join(" × ");
}

function pgcd(a: number, b: number): number {
  return b === 0 ? a : pgcd(b, a % b);
}

/* ------------------------------------------------------------------ */

export function PgdcPpmcDecomposition() {
  const [a, setA] = useState(180);
  const [b, setB] = useState(168);
  const [montre, setMontre] = useState(false);

  const fa = decomposer(a);
  const fb = decomposer(b);
  const premiers = Array.from(new Set([...Object.keys(fa), ...Object.keys(fb)].map(Number))).sort(
    (x, y) => x - y,
  );
  const g = pgcd(a, b);
  const p = (a * b) / g;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center font-mono text-sm">
        <div className="text-foreground">
          {a} = {ecrire(fa)}
        </div>
        <div className="text-foreground">
          {b} = {ecrire(fb)}
        </div>
      </div>

      <Ctrl
        label="premier nombre"
        value={a}
        min={4}
        max={400}
        step={1}
        onChange={(v) => {
          setA(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="second nombre"
        value={b}
        min={4}
        max={400}
        step={1}
        onChange={(v) => {
          setB(v);
          setMontre(false);
        }}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Comparer les exposants
        </button>
      ) : (
        <div className="space-y-2">
          <div className="overflow-x-auto rounded-lg border border-border">
            <table className="w-full text-center text-xs">
              <thead>
                <tr className="border-b border-border">
                  <th className="px-2 py-2 text-left text-muted-foreground">facteur premier</th>
                  {premiers.map((q) => (
                    <th key={q} className="px-2 py-2 text-foreground">
                      {q}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                <tr className="border-b border-border">
                  <td className="px-2 py-2 text-left text-muted-foreground">dans {a}</td>
                  {premiers.map((q) => (
                    <td key={q} className="px-2 py-2 text-foreground">
                      {fa[q] ?? 0}
                    </td>
                  ))}
                </tr>
                <tr className="border-b border-border">
                  <td className="px-2 py-2 text-left text-muted-foreground">dans {b}</td>
                  {premiers.map((q) => (
                    <td key={q} className="px-2 py-2 text-foreground">
                      {fb[q] ?? 0}
                    </td>
                  ))}
                </tr>
                <tr className="border-b border-border">
                  <td className="px-2 py-2 text-left text-xs text-primary">PGDC, plus petit</td>
                  {premiers.map((q) => (
                    <td key={q} className="px-2 py-2 font-semibold text-primary">
                      {Math.min(fa[q] ?? 0, fb[q] ?? 0)}
                    </td>
                  ))}
                </tr>
                <tr>
                  <td className="px-2 py-2 text-left text-xs text-emerald-600">PPMC, plus grand</td>
                  {premiers.map((q) => (
                    <td key={q} className="px-2 py-2 font-semibold text-emerald-600">
                      {Math.max(fa[q] ?? 0, fb[q] ?? 0)}
                    </td>
                  ))}
                </tr>
              </tbody>
            </table>
          </div>

          <div className="grid gap-2 sm:grid-cols-2">
            <Stat label="PGDC" value={String(g)} />
            <Stat label="PPMC" value={String(p)} />
          </div>

          <Verdict tone="ok">
            Pour le PGDC, on garde les facteurs communs avec leur plus petit exposant. Pour le PPMC,
            tous les facteurs avec leur plus grand exposant. Un exposant nul signifie que le facteur
            est absent, donc qu'il ne peut pas entrer dans le PGDC.
          </Verdict>

          <Verdict tone="warn">
            Contrôle gratuit : PGDC × PPMC = {g} × {p} = {g * p}, et {a} × {b} = {a * b}. Les deux
            produits sont toujours égaux.
          </Verdict>
        </div>
      )}
    </div>
  );
}

type Probleme = { enonce: string; outil: "pgdc" | "ppmc"; mot: string; calcul: string };

const PROBLEMES: ReadonlyArray<Probleme> = [
  {
    enonce:
      "Deux cars quittent la gare de Douala, l'un toutes les 18 minutes, l'autre toutes les 24 minutes. Quand repartiront-ils ensemble ?",
    outil: "ppmc",
    mot: "Des événements qui se répètent et finissent par coïncider : on cherche un multiple commun, le plus petit.",
    calcul: "PPMC(18 ; 24) = 72 minutes, soit 1 h 12 min.",
  },
  {
    enonce:
      "Un commerçant veut ranger 48 savons et 36 boîtes d'allumettes dans des cartons identiques, sans mélanger et sans reste. Combien de cartons au maximum ?",
    outil: "pgdc",
    mot: "Le nombre de cartons doit diviser les deux quantités : on cherche un diviseur commun, le plus grand.",
    calcul: "PGDC(48 ; 36) = 12 cartons, de 4 savons et 3 boîtes chacun.",
  },
  {
    enonce:
      "On veut carreler une pièce de 240 cm sur 180 cm avec des carreaux carrés identiques, sans découpe. Quelle est la plus grande taille possible ?",
    outil: "pgdc",
    mot: "Le côté du carreau doit diviser les deux dimensions, et on le veut le plus grand.",
    calcul: "PGDC(240 ; 180) = 60 cm de côté.",
  },
  {
    enonce:
      "Deux phares clignotent, l'un toutes les 15 secondes, l'autre toutes les 20 secondes. Au bout de combien de temps clignotent-ils ensemble ?",
    outil: "ppmc",
    mot: "Deux cycles qui se synchronisent : c'est un multiple commun.",
    calcul: "PPMC(15 ; 20) = 60 secondes.",
  },
];

const PROBLEME_VIDE: Probleme = { enonce: "", outil: "pgdc", mot: "", calcul: "" };

export function ChoisirPgdcOuPpmc() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState<"pgdc" | "ppmc" | "">("");

  const p = PROBLEMES[rang] ?? PROBLEME_VIDE;
  const correct = choix === p.outil;

  return (
    <div className="space-y-3">
      <p className="rounded-lg border border-border bg-secondary/40 p-4 text-sm text-foreground">
        {p.enonce}
      </p>

      <p className="text-sm text-muted-foreground">Quel outil faut-il utiliser ?</p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setChoix("pgdc")}
          className={choix === "pgdc" ? BTN_ON : BTN}
        >
          le PGDC
        </button>
        <button
          type="button"
          onClick={() => setChoix("ppmc")}
          className={choix === "ppmc" ? BTN_ON : BTN}
        >
          le PPMC
        </button>
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            C'est le {p.outil === "pgdc" ? "PGDC" : "PPMC"}. {p.mot} {p.calcul}
          </Verdict>
          <Verdict tone="warn">
            Repère sûr : le PGDC est toujours plus petit que les nombres de départ, le PPMC toujours
            plus grand. Si ton résultat ne va pas dans ce sens, tu t'es trompé d'outil.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PROBLEMES.length);
              setChoix("");
            }}
            className={BTN}
          >
            Problème suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

type Nombre = { texte: string; ensemble: "N" | "Z" | "D" | "Q"; mot: string };

const NOMBRES: ReadonlyArray<Nombre> = [
  { texte: "5", ensemble: "N", mot: "Entier positif, donc déjà dans le plus petit ensemble." },
  { texte: "−7", ensemble: "Z", mot: "Entier, mais négatif, donc pas dans N." },
  { texte: "0,25", ensemble: "D", mot: "Écriture décimale finie, et ce n'est pas un entier." },
  {
    texte: "2/3",
    ensemble: "Q",
    mot: "Son écriture décimale est illimitée : 0,666… Il est rationnel sans être décimal.",
  },
  {
    texte: "−4/5",
    ensemble: "D",
    mot: "Il vaut −0,8, une écriture décimale finie, donc il est décimal.",
  },
  {
    texte: "12/4",
    ensemble: "N",
    mot: "Il vaut 3 : il faut toujours simplifier avant de conclure.",
  },
  { texte: "−9/3", ensemble: "Z", mot: "Il vaut −3, un entier relatif." },
  {
    texte: "5/7",
    ensemble: "Q",
    mot: "Le dénominateur contient un 7, donc l'écriture décimale est illimitée.",
  },
];

const NOMBRE_VIDE: Nombre = { texte: "", ensemble: "N", mot: "" };
const ORDRE_ENS = ["N", "Z", "D", "Q"] as const;

export function EnsemblesNombres() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState<"N" | "Z" | "D" | "Q" | "">("");

  const n = NOMBRES[rang] ?? NOMBRE_VIDE;
  const correct = choix === n.ensemble;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <rect
          x="10"
          y="12"
          width="320"
          height="126"
          rx="14"
          fill="#f1f5f9"
          stroke="#334155"
          strokeWidth="1.4"
        />
        <rect
          x="28"
          y="26"
          width="284"
          height="98"
          rx="12"
          fill="#e0e7ff"
          stroke="#4338ca"
          strokeWidth="1.4"
        />
        <rect
          x="46"
          y="40"
          width="248"
          height="70"
          rx="10"
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="1.4"
        />
        <rect
          x="64"
          y="54"
          width="212"
          height="42"
          rx="8"
          fill="#bbf7d0"
          stroke="#14532d"
          strokeWidth="1.4"
        />
        <text x="320" y="26" textAnchor="end" fontSize="11" fontWeight="700" fill="#334155">
          Q
        </text>
        <text x="302" y="40" textAnchor="end" fontSize="11" fontWeight="700" fill="#4338ca">
          D
        </text>
        <text x="284" y="54" textAnchor="end" fontSize="11" fontWeight="700" fill="#2563eb">
          Z
        </text>
        <text x="266" y="70" textAnchor="end" fontSize="11" fontWeight="700" fill="#14532d">
          N
        </text>
        <text x="150" y="82" textAnchor="middle" fontSize="18" fontWeight="700" fill="#0f172a">
          {n.texte}
        </text>
      </svg>

      <p className="text-sm text-muted-foreground">
        Quel est le plus petit ensemble qui contient ce nombre ?
      </p>

      <div className="flex gap-2">
        {ORDRE_ENS.map((e) => (
          <button
            key={e}
            type="button"
            onClick={() => setChoix(e)}
            className={choix === e ? BTN_ON : BTN}
          >
            {e}
          </button>
        ))}
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            Le plus petit ensemble est {n.ensemble}. {n.mot}
          </Verdict>
          <Verdict tone="warn">
            Les ensembles s'emboîtent : N dans Z, Z dans D, D dans Q. Ce nombre appartient donc
            aussi à tous les ensembles qui contiennent {n.ensemble}.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % NOMBRES.length);
              setChoix("");
            }}
            className={BTN}
          >
            Nombre suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

const FRACTIONS: ReadonlyArray<readonly [number, number]> = [
  [7, 40],
  [5, 12],
  [9, 15],
  [3, 8],
  [11, 30],
  [21, 35],
];

export function CritereDecimalite() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");

  const f = FRACTIONS[rang] ?? [1, 1];
  const n0 = f[0];
  const d0 = f[1];
  const g = pgcd(n0, d0);
  const n = n0 / g;
  const d = d0 / g;
  const fd = decomposer(d);
  const autres = Object.keys(fd)
    .map(Number)
    .filter((p) => p !== 2 && p !== 5);
  const decimal = autres.length === 0;
  const correct = (pari === "oui") === decimal && pari !== "";

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="text-2xl font-bold text-foreground">{n0}</div>
        <div className="mx-auto my-1 h-0.5 w-14 bg-foreground" />
        <div className="text-2xl font-bold text-foreground">{d0}</div>
        {etape >= 1 && g > 1 ? (
          <p className="mt-2 text-sm text-primary">
            irréductible : {n} / {d}
          </p>
        ) : null}
        {etape >= 2 ? (
          <p className="mt-1 font-mono text-sm text-muted-foreground">
            {d} = {ecrire(fd)}
          </p>
        ) : null}
      </div>

      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={etape >= 1} onClick={() => setEtape(1)} className={BTN}>
          1. Rendre irréductible
        </button>
        <button
          type="button"
          disabled={etape < 1 || etape >= 2}
          onClick={() => setEtape(2)}
          className={BTN}
        >
          2. Décomposer le dénominateur
        </button>
      </div>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setPari("oui")}
          className={pari === "oui" ? BTN_ON : BTN}
        >
          décimale
        </button>
        <button
          type="button"
          onClick={() => setPari("non")}
          className={pari === "non" ? BTN_ON : BTN}
        >
          pas décimale
        </button>
      </div>

      {pari !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {decimal
              ? `Le dénominateur ne contient que des 2 et des 5, donc la fraction est décimale. Elle vaut ${fr(n / d, 6)}.`
              : `Le dénominateur contient le facteur ${autres[0]}, qui interdit l'écriture décimale finie. Elle vaut environ ${fr(n / d, 6)} et ne s'arrête jamais.`}
          </Verdict>
          {g > 1 ? (
            <Verdict tone="warn">
              Attention, la fraction de départ n'était pas irréductible. Appliquer le critère sur{" "}
              {d0} au lieu de {d} aurait pu donner une réponse fausse.
            </Verdict>
          ) : null}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % FRACTIONS.length);
              setEtape(0);
              setPari("");
            }}
            className={BTN}
          >
            Fraction suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

export function PuissancesRelatives4() {
  const [mantisse, setMantisse] = useState(4.2);
  const [exposant, setExposant] = useState(-4);
  const [base, setBase] = useState(2);
  const [n, setN] = useState(-3);

  const valeur = mantisse * 10 ** exposant;
  const puissance = base ** n;
  const rangs = Math.abs(exposant);

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <div className="font-mono text-xl font-bold text-foreground">
          {fr(mantisse, 3)} × 10<sup>{exposant}</sup> ={" "}
          {valeur < 0.001 || valeur > 100000 ? valeur.toExponential(4) : fr(valeur, 8)}
        </div>
        <p className="mt-2 text-xs text-muted-foreground">
          la virgule se déplace de {rangs} rang{rangs > 1 ? "s" : ""} vers{" "}
          {exposant >= 0 ? "la droite" : "la gauche"}
        </p>
      </div>

      <Ctrl
        label="mantisse (entre 1 et 10)"
        value={mantisse}
        min={1}
        max={9.9}
        step={0.1}
        onChange={setMantisse}
      />
      <Ctrl
        label="exposant de 10"
        value={exposant}
        min={-8}
        max={8}
        step={1}
        onChange={setExposant}
      />

      <Verdict tone={mantisse >= 1 && mantisse < 10 ? "ok" : "bad"}>
        {mantisse >= 1 && mantisse < 10
          ? "La mantisse est bien comprise entre 1 inclus et 10 exclu : l'écriture est scientifique."
          : "La mantisse doit rester entre 1 inclus et 10 exclu, sinon l'écriture n'est pas scientifique."}
      </Verdict>

      <div className="h-px bg-border" />

      <Ctrl label="base a" value={base} min={2} max={10} step={1} onChange={setBase} />
      <Ctrl label="exposant n" value={n} min={-6} max={6} step={1} onChange={setN} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={`${base} puissance ${n}`} value={fr(puissance, 6)} />
        <Stat label="signe du résultat" value={puissance > 0 ? "positif" : "négatif"} />
      </div>

      <Verdict tone="warn">
        {n < 0
          ? `Un exposant négatif renvoie au dénominateur : ${base} puissance ${n} vaut 1 divisé par ${base} puissance ${-n}, soit ${fr(puissance, 6)}. Le résultat reste positif.`
          : n === 0
            ? "Tout nombre non nul élevé à la puissance zéro vaut 1."
            : `Exposant positif : on multiplie ${base} par lui-même ${n} fois.`}
      </Verdict>
    </div>
  );
}

export function EncadrementMultiplication() {
  const [a, setA] = useState(2.3);
  const [b, setB] = useState(2.4);
  const [k, setK] = useState(5);

  const g1 = k * a;
  const g2 = k * b;
  const bas = Math.min(g1, g2);
  const haut = Math.max(g1, g2);
  const inverse = k < 0;

  const px = (v: number) => 30 + ((v + 15) / 30) * 320;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 130" width="100%" height="130" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="50" x2="370" y2="50" stroke="#334155" strokeWidth="1.6" />
        <line x1={px(a)} y1="44" x2={px(b)} y2="44" stroke="#2563eb" strokeWidth="5" />
        <text x={(px(a) + px(b)) / 2} y="34" textAnchor="middle" fontSize="10" fill="#1e3a8a">
          x
        </text>
        <line x1="20" y1="100" x2="370" y2="100" stroke="#334155" strokeWidth="1.6" />
        <line x1={px(bas)} y1="94" x2={px(haut)} y2="94" stroke="#15803d" strokeWidth="5" />
        <text x={(px(bas) + px(haut)) / 2} y="84" textAnchor="middle" fontSize="10" fill="#14532d">
          {k} fois x
        </text>
        <text x="22" y="118" fontSize="9" fill="#64748b">
          -15
        </text>
        <text x="352" y="118" fontSize="9" fill="#64748b">
          15
        </text>
      </svg>

      <Ctrl label="borne inférieure de x" value={a} min={-5} max={5} step={0.1} onChange={setA} />
      <Ctrl label="borne supérieure de x" value={b} min={-5} max={5} step={0.1} onChange={setB} />
      <Ctrl label="coefficient k" value={k} min={-5} max={5} step={1} onChange={setK} />

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-sm text-foreground">
        {fr(bas)} ≤ {k}x ≤ {fr(haut)}
      </div>

      <Verdict tone={inverse ? "warn" : "ok"}>
        {k === 0
          ? "Avec un coefficient nul, l'encadrement se réduit à un seul nombre : zéro."
          : inverse
            ? `Le coefficient est négatif, donc le sens des inégalités s'inverse. ${fr(k * b)} devient la borne de gauche, et ${fr(k * a)} celle de droite.`
            : "Le coefficient est positif, donc le sens est conservé : chaque borne se multiplie à sa place."}
      </Verdict>

      <Verdict tone="bad">
        Contrôle à ne jamais oublier : la borne de gauche doit rester inférieure à celle de droite.
        Un encadrement où la gauche dépasse la droite signale une inversion oubliée.
      </Verdict>
    </div>
  );
}
