import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème — nombres : entiers, décimaux, fractions, relatifs. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON =
  "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

/* ------------------------------------------------------------------ */
/* 1. Le chiffre et le nombre d'un rang                                */
/* ------------------------------------------------------------------ */

const RANGS = ["unités", "dizaines", "centaines", "milliers"] as const;
type Rang = (typeof RANGS)[number];

const NOMBRES_RANG = [8562, 47318, 6405, 30207, 91840, 70003] as const;
const NOMBRE_RANG_VIDE = 0;

export function ChiffreOuNombre() {
  const [rang, setRang] = useState(0);
  const [cible, setCible] = useState<Rang>("dizaines");
  const [mode, setMode] = useState<"chiffre" | "nombre">("chiffre");
  const [saisie, setSaisie] = useState("");
  const [verifie, setVerifie] = useState(false);
  const [justes, setJustes] = useState(0);
  const [essais, setEssais] = useState(0);

  const n = NOMBRES_RANG[rang] ?? NOMBRE_RANG_VIDE;
  const position = RANGS.indexOf(cible);
  const puissance = 10 ** position;
  const chiffres = String(n).split("");
  const attendu = mode === "chiffre"
    ? Math.floor(n / puissance) % 10
    : Math.floor(n / puissance);
  const correct = saisie.trim() !== "" && Number(saisie) === attendu;

  // Indices des chiffres à surligner, comptés depuis la gauche.
  const debutSurlignage = mode === "chiffre"
    ? chiffres.length - 1 - position
    : 0;
  const finSurlignage = chiffres.length - 1 - position;

  return (
    <div className="space-y-3">
      <p className="text-xs text-muted-foreground">
        Nombre {rang + 1} sur {NOMBRES_RANG.length} — {essais > 0 ? `${justes} / ${essais}` : "aucune réponse encore"}
      </p>

      <div className="flex justify-center gap-1 rounded-lg border border-border bg-secondary/40 p-4">
        {chiffres.map((c, i) => {
          const dedans = verifie && i >= debutSurlignage && i <= finSurlignage;
          return (
            <span
              key={`${i}-${c}`}
              className={
                dedans
                  ? "rounded border-2 border-primary bg-primary/15 px-2 py-1 text-2xl font-bold text-foreground"
                  : "rounded border border-transparent px-2 py-1 text-2xl font-bold text-muted-foreground"
              }
            >
              {c}
            </span>
          );
        })}
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Choice<Rang>
          label="Quel rang ?"
          value={cible}
          onChange={(v) => {
            setCible(v);
            setVerifie(false);
            setSaisie("");
          }}
          options={RANGS.map((r) => ({ value: r, label: r }))}
        />
        <Choice<"chiffre" | "nombre">
          label="On demande"
          value={mode}
          onChange={(v) => {
            setMode(v);
            setVerifie(false);
            setSaisie("");
          }}
          options={[
            { value: "chiffre", label: "le CHIFFRE" },
            { value: "nombre", label: "le NOMBRE" },
          ]}
        />
      </div>

      <input
        value={saisie}
        onChange={(e) => setSaisie(e.target.value.replace(/\D/g, ""))}
        placeholder="ta réponse"
        className="w-full rounded border border-border bg-background px-2 py-1 text-sm"
        aria-label="réponse"
      />

      {!verifie ? (
        <button
          type="button"
          disabled={saisie.trim() === ""}
          onClick={() => {
            setVerifie(true);
            setEssais((e) => e + 1);
            if (Number(saisie) === attendu) setJustes((j) => j + 1);
          }}
          className={BTN}
        >
          Vérifier
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : la réponse est ${attendu}.`}{" "}
            {mode === "chiffre"
              ? "Le chiffre, c'est une seule case."
              : `Le nombre, c'est tout le bloc de gauche : ${attendu} × ${puissance} = ${attendu * puissance}, et il reste ${n - attendu * puissance}.`}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % NOMBRES_RANG.length);
              setVerifie(false);
              setSaisie("");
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

/* ------------------------------------------------------------------ */
/* 2. Comparer deux entiers                                            */
/* ------------------------------------------------------------------ */

const PAIRES_ENTIERS: ReadonlyArray<readonly [number, number]> = [
  [10011, 9113],
  [43621, 43618],
  [70801, 70810],
  [999, 1000],
  [5280, 5208],
  [64000, 64000],
];
const PAIRE_VIDE: readonly [number, number] = [0, 0];

export function ComparerEntiers() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState(0);
  const [reponse, setReponse] = useState<"<" | ">" | "=" | "">("");

  const paire = PAIRES_ENTIERS[rang] ?? PAIRE_VIDE;
  const a = paire[0];
  const b = paire[1];
  const sa = String(a);
  const sb = String(b);
  const memeLongueur = sa.length === sb.length;

  // Position du premier chiffre qui diffère, si les longueurs sont égales.
  let decisif = -1;
  if (memeLongueur) {
    for (let i = 0; i < sa.length; i += 1) {
      if (sa[i] !== sb[i]) {
        decisif = i;
        break;
      }
    }
  }
  const vraie = a < b ? "<" : a > b ? ">" : "=";
  const correct = reponse === vraie;

  return (
    <div className="space-y-3">
      <p className="text-xs text-muted-foreground">
        Paire {rang + 1} sur {PAIRES_ENTIERS.length}
      </p>

      <div className="space-y-1 rounded-lg border border-border bg-secondary/40 p-4 text-center font-mono text-2xl">
        <div>
          {sa.split("").map((c, i) => (
            <span
              key={`a${i}`}
              className={
                etape >= 2 && memeLongueur && i <= decisif && decisif >= 0
                  ? i === decisif
                    ? "text-primary underline"
                    : "text-muted-foreground"
                  : "text-foreground"
              }
            >
              {c}
            </span>
          ))}
        </div>
        <div className="text-base text-muted-foreground">
          {reponse === "" ? "?" : reponse}
        </div>
        <div>
          {sb.split("").map((c, i) => (
            <span
              key={`b${i}`}
              className={
                etape >= 2 && memeLongueur && i <= decisif && decisif >= 0
                  ? i === decisif
                    ? "text-primary underline"
                    : "text-muted-foreground"
                  : "text-foreground"
              }
            >
              {c}
            </span>
          ))}
        </div>
      </div>

      {etape === 0 ? (
        <button type="button" onClick={() => setEtape(1)} className={BTN}>
          Règle 1 : compter les chiffres
        </button>
      ) : null}

      {etape >= 1 ? (
        <Verdict tone={memeLongueur ? "warn" : "ok"}>
          {sa.length} chiffres contre {sb.length}.{" "}
          {memeLongueur
            ? "Autant de chiffres : la règle 1 ne tranche pas, il faut comparer rang par rang."
            : `La règle 1 suffit : ${sa.length > sb.length ? a : b} est le plus grand, sans regarder un seul chiffre.`}
        </Verdict>
      ) : null}

      {etape === 1 && memeLongueur ? (
        <button type="button" onClick={() => setEtape(2)} className={BTN}>
          Règle 2 : comparer de gauche à droite
        </button>
      ) : null}

      {etape >= 2 && memeLongueur ? (
        <Verdict tone="ok">
          {decisif < 0
            ? "Aucun chiffre ne diffère : les deux nombres sont égaux."
            : `Les ${decisif} premiers chiffres sont égaux. Au rang suivant, ${sa[decisif]} contre ${sb[decisif]} : c'est décidé, inutile de lire la suite.`}
        </Verdict>
      ) : null}

      {etape >= 1 ? (
        <div className="flex gap-2">
          {(["<", "=", ">"] as const).map((s) => (
            <button
              key={s}
              type="button"
              onClick={() => setReponse(s)}
              className={reponse === s ? BTN_ON : BTN}
            >
              {s}
            </button>
          ))}
        </div>
      ) : null}

      {reponse !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : ${a} ${vraie} ${b}.`} La pointe du signe
            est toujours du côté du plus petit.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PAIRES_ENTIERS.length);
              setEtape(0);
              setReponse("");
            }}
            className={BTN}
          >
            Paire suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. Les critères de divisibilité                                     */
/* ------------------------------------------------------------------ */

const DIVISEURS = [2, 3, 5, 9, 10] as const;
const NOMBRES_DIV = [4230, 126, 735, 729, 128, 1035, 2468, 5050] as const;

function critere(n: number, d: number): string {
  const unites = n % 10;
  const somme = String(n)
    .split("")
    .reduce((s, c) => s + Number(c), 0);
  if (d === 2) return `le chiffre des unités est ${unites}, ${unites % 2 === 0 ? "pair" : "impair"}`;
  if (d === 5) return `le chiffre des unités est ${unites}`;
  if (d === 10) return `le nombre ${unites === 0 ? "se termine" : "ne se termine pas"} par 0`;
  return `la somme des chiffres vaut ${somme}, ${somme % d === 0 ? "multiple" : "non multiple"} de ${d}`;
}

export function CriteresDivisibilite() {
  const [rang, setRang] = useState(0);
  const [paris, setParis] = useState<Record<number, boolean>>({});
  const [verifie, setVerifie] = useState(false);

  const n = NOMBRES_DIV[rang] ?? 0;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="text-3xl font-bold tracking-wide text-foreground">{n}</span>
      </div>

      <p className="text-sm text-muted-foreground">
        Par lesquels est-il divisible ? Clique sur ceux que tu paries.
      </p>

      <div className="flex flex-wrap gap-2">
        {DIVISEURS.map((d) => (
          <button
            key={d}
            type="button"
            disabled={verifie}
            onClick={() => setParis((p) => ({ ...p, [d]: !p[d] }))}
            className={paris[d] ? BTN_ON : BTN}
          >
            {d}
          </button>
        ))}
      </div>

      {!verifie ? (
        <button type="button" onClick={() => setVerifie(true)} className={BTN}>
          Appliquer les critères
        </button>
      ) : (
        <div className="space-y-2">
          {DIVISEURS.map((d) => {
            const vrai = n % d === 0;
            const parie = paris[d] === true;
            return (
              <div
                key={d}
                className={
                  parie === vrai
                    ? "rounded border border-emerald-500/30 bg-emerald-500/5 p-2 text-xs"
                    : "rounded border border-rose-500/30 bg-rose-500/5 p-2 text-xs"
                }
              >
                <span className="font-semibold">Par {d} : {vrai ? "oui" : "non"}</span>{" "}
                — {critere(n, d)}.
                {vrai ? ` Et en effet, ${n} ÷ ${d} = ${n / d}.` : ""}
              </div>
            );
          })}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % NOMBRES_DIV.length);
              setParis({});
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

/* ------------------------------------------------------------------ */
/* 4. Comparer deux décimaux                                           */
/* ------------------------------------------------------------------ */

const PAIRES_DEC: ReadonlyArray<readonly [string, string]> = [
  ["2,001", "2,01"],
  ["4,37", "3,36"],
  ["5,7", "5,07"],
  ["0,9", "0,89"],
  ["12,4", "12,40"],
  ["7,105", "7,15"],
];
const PAIRE_DEC_VIDE: readonly [string, string] = ["0", "0"];

function complete(a: string, b: string): [string, string] {
  const [ea, da = ""] = a.split(",");
  const [eb, db = ""] = b.split(",");
  const n = Math.max(da.length, db.length);
  return [
    `${ea ?? "0"},${da.padEnd(n, "0")}`,
    `${eb ?? "0"},${db.padEnd(n, "0")}`,
  ];
}

export function ComparerDecimaux() {
  const [rang, setRang] = useState(0);
  const [aligne, setAligne] = useState(false);
  const [reponse, setReponse] = useState<"<" | ">" | "=" | "">("");

  const paire = PAIRES_DEC[rang] ?? PAIRE_DEC_VIDE;
  const brut = [paire[0], paire[1]] as const;
  const [ca, cb] = complete(brut[0], brut[1]);
  const va = Number(brut[0].replace(",", "."));
  const vb = Number(brut[1].replace(",", "."));
  const vraie = va < vb ? "<" : va > vb ? ">" : "=";
  const correct = reponse === vraie;
  const affichage = aligne ? [ca, cb] : [brut[0], brut[1]];

  return (
    <div className="space-y-3">
      <p className="text-xs text-muted-foreground">
        Paire {rang + 1} sur {PAIRES_DEC.length}
      </p>

      <div className="space-y-1 rounded-lg border border-border bg-secondary/40 p-4 text-center font-mono text-2xl text-foreground">
        <div>{affichage[0]}</div>
        <div className="text-base text-muted-foreground">
          {reponse === "" ? "?" : reponse}
        </div>
        <div>{affichage[1]}</div>
      </div>

      {!aligne ? (
        <button type="button" onClick={() => setAligne(true)} className={BTN}>
          Compléter par des zéros
        </button>
      ) : (
        <Verdict tone="ok">
          Les deux écritures ont maintenant autant de décimales. Avoir plus de
          chiffres après la virgule ne rend pas un nombre plus grand.
        </Verdict>
      )}

      <div className="flex gap-2">
        {(["<", "=", ">"] as const).map((s) => (
          <button
            key={s}
            type="button"
            onClick={() => setReponse(s)}
            className={reponse === s ? BTN_ON : BTN}
          >
            {s}
          </button>
        ))}
      </div>

      {reponse !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : ${brut[0]} ${vraie} ${brut[1]}.`}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PAIRES_DEC.length);
              setAligne(false);
              setReponse("");
            }}
            className={BTN}
          >
            Paire suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. La virgule qui se déplace                                        */
/* ------------------------------------------------------------------ */

export function VirguleDecalage() {
  const [valeur, setValeur] = useState(3.45);
  const [journal, setJournal] = useState<ReadonlyArray<string>>([]);

  function appliquer(facteur: number, nom: string) {
    const v = Number((valeur * facteur).toPrecision(12));
    setJournal((j) => [`${valeur} ${nom} = ${v}`, ...j].slice(0, 5));
    setValeur(v);
  }

  const grand = valeur >= 100;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-3xl font-bold text-foreground">
          {String(valeur).replace(".", ",")}
        </span>
      </div>

      <div className="flex flex-wrap gap-2">
        <button type="button" onClick={() => appliquer(10, "× 10")} className={BTN}>
          × 10
        </button>
        <button type="button" onClick={() => appliquer(100, "× 100")} className={BTN}>
          × 100
        </button>
        <button type="button" onClick={() => appliquer(0.1, "÷ 10")} className={BTN}>
          ÷ 10
        </button>
        <button type="button" onClick={() => appliquer(0.01, "÷ 100")} className={BTN}>
          ÷ 100
        </button>
        <button
          type="button"
          onClick={() => {
            setValeur(3.45);
            setJournal([]);
          }}
          className={BTN}
        >
          Revenir à 3,45
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="le nombre est" value={grand ? "grand" : valeur < 1 ? "petit" : "moyen"} />
        <Stat label="rangs déplacés depuis 3,45" value={String(Math.round(Math.log10(valeur / 3.45)))} />
      </div>

      <Verdict tone="warn">
        Avant de bouger la virgule, demande-toi si le résultat doit être plus
        grand ou plus petit. C'est plus sûr que d'apprendre le sens par cœur.
      </Verdict>

      {journal.length > 0 ? (
        <div className="rounded-lg border border-border p-2 text-xs text-muted-foreground">
          {journal.map((l) => (
            <div key={l}>{l}</div>
          ))}
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 6. Comparer des fractions                                           */
/* ------------------------------------------------------------------ */

function Barre({ num, den, teinte }: { num: number; den: number; teinte: string }) {
  const parts = Array.from({ length: den }, (_, i) => i);
  return (
    <svg viewBox="0 0 300 36" width="100%" height="36" xmlns="http://www.w3.org/2000/svg">
      <rect x="0" y="2" width="300" height="32" fill="#ffffff" stroke="#64748b" strokeWidth="1.4" />
      {parts.map((i) => (
        <rect
          key={i}
          x={(300 / den) * i}
          y={2}
          width={300 / den}
          height={32}
          fill={i < num ? teinte : "#ffffff"}
          stroke="#94a3b8"
          strokeWidth="0.8"
        />
      ))}
    </svg>
  );
}

const PAIRES_FRAC: ReadonlyArray<readonly [number, number, number, number]> = [
  [3, 7, 5, 7],
  [3, 5, 3, 8],
  [1, 4, 2, 8],
  [2, 3, 3, 4],
  [1, 2, 5, 8],
  [4, 9, 4, 5],
];
const PAIRE_FRAC_VIDE: readonly [number, number, number, number] = [1, 2, 1, 2];

export function FractionsComparer() {
  const [rang, setRang] = useState(0);
  const [reponse, setReponse] = useState<"<" | ">" | "=" | "">("");

  const f = PAIRES_FRAC[rang] ?? PAIRE_FRAC_VIDE;
  const [n1, d1, n2, d2] = [f[0], f[1], f[2], f[3]];
  const v1 = n1 / d1;
  const v2 = n2 / d2;
  const vraie = v1 < v2 ? "<" : v1 > v2 ? ">" : "=";
  const correct = reponse === vraie;
  const memeDen = d1 === d2;
  const memeNum = n1 === n2;

  return (
    <div className="space-y-3">
      <p className="text-xs text-muted-foreground">
        Paire {rang + 1} sur {PAIRES_FRAC.length}
      </p>

      <div className="space-y-2">
        <p className="text-center text-lg font-semibold text-foreground">
          {n1}/{d1}
        </p>
        <Barre num={n1} den={d1} teinte="#bfdbfe" />
        <p className="text-center text-lg font-semibold text-foreground">
          {n2}/{d2}
        </p>
        <Barre num={n2} den={d2} teinte="#bbf7d0" />
      </div>

      <div className="flex gap-2">
        {(["<", "=", ">"] as const).map((s) => (
          <button
            key={s}
            type="button"
            onClick={() => setReponse(s)}
            className={reponse === s ? BTN_ON : BTN}
          >
            {s}
          </button>
        ))}
      </div>

      {reponse !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : ${n1}/${d1} ${vraie} ${n2}/${d2}.`}{" "}
            {memeDen
              ? "Même dénominateur : c'est le plus grand numérateur qui gagne."
              : memeNum
                ? "Même numérateur : c'est le PLUS PETIT dénominateur qui gagne — plus on partage, plus les parts rapetissent."
                : "Ni l'un ni l'autre en commun : il faut regarder les barres, ou réduire au même dénominateur."}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PAIRES_FRAC.length);
              setReponse("");
            }}
            className={BTN}
          >
            Paire suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 7. Additionner des fractions                                        */
/* ------------------------------------------------------------------ */

function pgcd(a: number, b: number): number {
  return b === 0 ? a : pgcd(b, a % b);
}

const SOMMES: ReadonlyArray<readonly [number, number, number, number]> = [
  [2, 7, 3, 7],
  [1, 2, 1, 3],
  [1, 4, 1, 4],
  [1, 2, 1, 2],
  [3, 8, 1, 4],
  [2, 5, 3, 10],
];
const SOMME_VIDE: readonly [number, number, number, number] = [1, 2, 1, 2];

export function FractionsOperations() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState<0 | 1 | 2>(0);
  const [faute, setFaute] = useState(false);

  const s = SOMMES[rang] ?? SOMME_VIDE;
  const [n1, d1, n2, d2] = [s[0], s[1], s[2], s[3]];
  const den = (d1 * d2) / pgcd(d1, d2);
  const a1 = n1 * (den / d1);
  const a2 = n2 * (den / d2);
  const sn = a1 + a2;
  const g = pgcd(sn, den);

  return (
    <div className="space-y-3">
      <p className="text-center text-xl font-semibold text-foreground">
        {n1}/{d1} + {n2}/{d2}
      </p>

      {d1 === d2 ? (
        <Verdict tone="ok">
          Les dénominateurs sont déjà les mêmes : on additionne les numérateurs
          et on garde le dénominateur.
        </Verdict>
      ) : etape === 0 ? (
        <Verdict tone="warn">
          Les dénominateurs diffèrent : les parts n'ont pas la même taille, elles
          ne s'empilent pas. Il faut d'abord les redécouper.
        </Verdict>
      ) : (
        <Verdict tone="ok">
          Au même dénominateur : {a1}/{den} + {a2}/{den}. Maintenant les parts
          s'empilent.
        </Verdict>
      )}

      <div className="space-y-2">
        <Barre num={etape === 0 ? n1 : a1} den={etape === 0 ? d1 : den} teinte="#bfdbfe" />
        <Barre num={etape === 0 ? n2 : a2} den={etape === 0 ? d2 : den} teinte="#bbf7d0" />
      </div>

      <div className="flex flex-wrap gap-2">
        {d1 !== d2 && etape === 0 ? (
          <button type="button" onClick={() => setEtape(1)} className={BTN}>
            Réduire au même dénominateur
          </button>
        ) : null}
        {etape < 2 ? (
          <button type="button" onClick={() => setEtape(2)} className={BTN}>
            Additionner
          </button>
        ) : null}
        <button
          type="button"
          onClick={() => setFaute((f) => !f)}
          className={BTN}
        >
          {faute ? "Cacher" : "Et si j'additionnais les dénominateurs ?"}
        </button>
      </div>

      {etape === 2 ? (
        <Verdict tone="ok">
          {n1}/{d1} + {n2}/{d2} = {sn}/{den}
          {g > 1 ? ` = ${sn / g}/${den / g} après simplification` : ""}.
          {sn === den ? " C'est-à-dire 1 : le tout." : ""}
        </Verdict>
      ) : null}

      {faute ? (
        <Verdict tone="bad">
          En additionnant les dénominateurs, on obtiendrait {n1 + n2}/{d1 + d2},
          soit environ {((n1 + n2) / (d1 + d2)).toFixed(2).replace(".", ",")}. Or
          la vraie somme vaut environ {(sn / den).toFixed(2).replace(".", ",")}.
          Le dénominateur est le NOM de la part : il ne s'additionne pas, comme
          on n'additionne pas le mot « mangue » quand on compte des mangues.
        </Verdict>
      ) : null}

      <button
        type="button"
        onClick={() => {
          setRang((r) => (r + 1) % SOMMES.length);
          setEtape(0);
          setFaute(false);
        }}
        className={BTN}
      >
        Somme suivante
      </button>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 8. La droite graduée des relatifs                                   */
/* ------------------------------------------------------------------ */

function DroiteGraduee({
  points,
}: {
  points: ReadonlyArray<{ x: number; nom: string; teinte: string }>;
}) {
  const min = -6;
  const max = 6;
  const px = (x: number) => 30 + ((x - min) / (max - min)) * 520;
  const crans = Array.from({ length: max - min + 1 }, (_, i) => min + i);
  return (
    <svg viewBox="0 0 580 110" width="100%" height="110" xmlns="http://www.w3.org/2000/svg">
      <line x1="20" y1="60" x2="565" y2="60" stroke="#334155" strokeWidth="2" />
      {crans.map((c) => (
        <g key={c}>
          <line
            x1={px(c)}
            y1={c === 0 ? 50 : 54}
            x2={px(c)}
            y2={c === 0 ? 70 : 66}
            stroke="#334155"
            strokeWidth="1.2"
          />
          <text x={px(c)} y={86} textAnchor="middle" fontSize="10" fill="#475569">
            {c}
          </text>
        </g>
      ))}
      {points.map((p) => (
        <g key={p.nom}>
          <circle cx={px(p.x)} cy={60} r={5} fill={p.teinte} />
          <text
            x={px(p.x)}
            y={40}
            textAnchor="middle"
            fontSize="11"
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

export function RelatifsDroiteGraduee() {
  const [a, setA] = useState(-2);
  const [b, setB] = useState(3);

  const distance = Math.abs(b - a);
  const milieu = (a + b) / 2;

  return (
    <div className="space-y-3">
      <DroiteGraduee
        points={[
          { x: a, nom: `A(${a})`, teinte: "#b91c1c" },
          { x: b, nom: `B(${b})`, teinte: "#15803d" },
          { x: -a, nom: `opposé de A(${-a})`, teinte: "#7c3aed" },
        ]}
      />

      <Ctrl label="abscisse de A" value={a} min={-6} max={6} step={1} onChange={setA} />
      <Ctrl label="abscisse de B" value={b} min={-6} max={6} step={1} onChange={setB} />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="distance à zéro de A" value={String(Math.abs(a))} />
        <Stat label="distance AB" value={String(distance)} />
        <Stat label="milieu de [AB]" value={String(milieu)} />
      </div>

      <Verdict tone={a < b ? "ok" : a > b ? "warn" : "warn"}>
        {a === b
          ? "A et B sont confondus."
          : a < b
            ? `A est à gauche de B, donc ${a} < ${b}.`
            : `A est à droite de B, donc ${a} > ${b}. Attention : entre deux négatifs, c'est celui qui a la plus petite distance à zéro qui est le plus grand.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        La distance AB se calcule « grande abscisse moins petite abscisse » :{" "}
        {Math.max(a, b)} − ({Math.min(a, b)}) = {distance}. Elle est toujours
        positive.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 9. Additionner des relatifs                                         */
/* ------------------------------------------------------------------ */

const ADDITIONS: ReadonlyArray<readonly [number, number]> = [
  [-8, -5],
  [12, -7],
  [-4, 9],
  [-6, 6],
  [-28, 20],
  [15, 3],
];
const ADDITION_VIDE: readonly [number, number] = [0, 0];

export function AdditionnerRelatifs() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"+" | "−" | "0" | "">("");
  const [montre, setMontre] = useState(false);

  const op = ADDITIONS[rang] ?? ADDITION_VIDE;
  const a = op[0];
  const b = op[1];
  const somme = a + b;
  const signeVrai = somme > 0 ? "+" : somme < 0 ? "−" : "0";
  const bonPari = pari === signeVrai;
  const memeSigne = (a < 0 && b < 0) || (a > 0 && b > 0);

  return (
    <div className="space-y-3">
      <p className="text-center text-xl font-semibold text-foreground">
        ({a}) + ({b})
      </p>

      <p className="text-sm text-muted-foreground">
        Avant de calculer : quel sera le signe du résultat ?
      </p>

      <div className="flex gap-2">
        {(["+", "−", "0"] as const).map((s) => (
          <button
            key={s}
            type="button"
            disabled={montre}
            onClick={() => setPari(s)}
            className={pari === s ? BTN_ON : BTN}
          >
            {s === "+" ? "positif" : s === "−" ? "négatif" : "nul"}
          </button>
        ))}
      </div>

      {pari !== "" && !montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Calculer
        </button>
      ) : null}

      {montre ? (
        <div className="space-y-2">
          <Verdict tone={bonPari ? "ok" : "bad"}>
            {bonPari
              ? "Signe bien prévu."
              : `Le résultat est ${signeVrai === "0" ? "nul" : signeVrai === "+" ? "positif" : "négatif"}.`}{" "}
            {memeSigne
              ? `Mêmes signes : on garde le signe et on additionne les distances à zéro — ${Math.abs(a)} + ${Math.abs(b)} = ${Math.abs(somme)}.`
              : somme === 0
                ? "Ce sont deux opposés : leur somme est nulle."
                : `Signes contraires : on prend le signe du plus fort (${Math.abs(a) > Math.abs(b) ? a : b}) et on soustrait — ${Math.max(Math.abs(a), Math.abs(b))} − ${Math.min(Math.abs(a), Math.abs(b))} = ${Math.abs(somme)}.`}
          </Verdict>
          <p className="text-center text-xl font-bold text-foreground">
            ({a}) + ({b}) = {somme}
          </p>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % ADDITIONS.length);
              setPari("");
              setMontre(false);
            }}
            className={BTN}
          >
            Addition suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}
