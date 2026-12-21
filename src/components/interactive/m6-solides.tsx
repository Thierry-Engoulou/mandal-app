import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème, cube, pavé droit, cylindre : patrons et volumes. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

const PI = 3.14;

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */
/* 1. Le patron du pavé droit                                          */
/* ------------------------------------------------------------------ */

export function PatronPave() {
  const [L, setL] = useState(6);
  const [l, setLa] = useState(4);
  const [h, setH] = useState(3);
  const [plie, setPlie] = useState(false);

  const e = 13;
  const total = 2 * (L * l + L * h + l * h);

  return (
    <div className="space-y-3">
      {!plie ? (
        <svg viewBox="0 0 380 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
          <g transform="translate(40,25)">
            <rect
              x={h * e}
              y="0"
              width={L * e}
              height={h * e}
              fill="#fde68a"
              stroke="#92400e"
              strokeWidth="1.4"
            />
            <rect
              x="0"
              y={h * e}
              width={h * e}
              height={l * e}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <rect
              x={h * e}
              y={h * e}
              width={L * e}
              height={l * e}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.4"
            />
            <rect
              x={h * e + L * e}
              y={h * e}
              width={h * e}
              height={l * e}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <rect
              x={h * e}
              y={h * e + l * e}
              width={L * e}
              height={h * e}
              fill="#fde68a"
              stroke="#92400e"
              strokeWidth="1.4"
            />
            <rect
              x={h * e}
              y={2 * h * e + l * e}
              width={L * e}
              height={l * e}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.4"
            />
            <text
              x={h * e + (L * e) / 2}
              y={h * e + (l * e) / 2}
              textAnchor="middle"
              fontSize="10"
              fill="#14532d"
            >
              L × l
            </text>
          </g>
        </svg>
      ) : (
        <svg viewBox="0 0 380 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
          <g transform="translate(90,40)">
            <polygon
              points={`0,${h * e} ${L * e},${h * e} ${L * e},${h * e + l * e} 0,${h * e + l * e}`}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.6"
            />
            <polygon
              points={`0,${h * e} ${L * e},${h * e} ${L * e + 40},${h * e - 28} 40,${h * e - 28}`}
              fill="#fde68a"
              stroke="#92400e"
              strokeWidth="1.6"
            />
            <polygon
              points={`${L * e},${h * e} ${L * e + 40},${h * e - 28} ${L * e + 40},${h * e + l * e - 28} ${L * e},${h * e + l * e}`}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.6"
            />
          </g>
        </svg>
      )}

      <Ctrl label="longueur L (cm)" value={L} min={2} max={9} step={1} onChange={setL} />
      <Ctrl label="largeur l (cm)" value={l} min={2} max={7} step={1} onChange={setLa} />
      <Ctrl label="hauteur h (cm)" value={h} min={1} max={6} step={1} onChange={setH} />

      <button type="button" onClick={() => setPlie((p) => !p)} className={BTN}>
        {plie ? "Déplier le patron" : "Plier le patron"}
      </button>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="aire totale" value={`${total} cm²`} />
        <Stat label="volume" value={`${L * l * h} cm³`} />
      </div>

      <Verdict tone="ok">
        Six faces, égales deux à deux : deux de {L} × {l}, deux de {L} × {h}, deux de {l} × {h}.
        Aire totale = 2 × ({L * l} + {L * h} + {l * h}) = {total} cm². Les faces de même couleur
        sont celles qui se retrouvent face à face une fois plié.
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 2. Le volume du pavé                                                */
/* ------------------------------------------------------------------ */

export function VolumePave() {
  const [L, setL] = useState(4);
  const [l, setLa] = useState(3);
  const [h, setH] = useState(2);
  const [rempli, setRempli] = useState(0);

  const v = L * l * h;
  const couches = Math.min(rempli, h);
  const cubes = L * l * couches;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(70,30)">
          {Array.from({ length: couches }, (_, k) => k).map((k) =>
            Array.from({ length: l }, (_, j) => j).map((j) =>
              Array.from({ length: L }, (_, i) => i).map((i) => (
                <rect
                  key={`${k}-${j}-${i}`}
                  x={i * 20 + j * 10}
                  y={150 - k * 20 - j * 10}
                  width="20"
                  height="20"
                  fill="#93c5fd"
                  stroke="#1e3a8a"
                  strokeWidth="0.8"
                  opacity="0.85"
                />
              )),
            ),
          )}
          <polygon
            points={`0,170 ${L * 20},170 ${L * 20 + l * 10},${170 - l * 10} ${l * 10},${170 - l * 10}`}
            fill="none"
            stroke="#334155"
            strokeWidth="1.6"
          />
        </g>
      </svg>

      <Ctrl
        label="longueur (cubes)"
        value={L}
        min={1}
        max={8}
        step={1}
        onChange={(x) => {
          setL(x);
          setRempli(0);
        }}
      />
      <Ctrl
        label="largeur (cubes)"
        value={l}
        min={1}
        max={6}
        step={1}
        onChange={(x) => {
          setLa(x);
          setRempli(0);
        }}
      />
      <Ctrl
        label="hauteur (cubes)"
        value={h}
        min={1}
        max={6}
        step={1}
        onChange={(x) => {
          setH(x);
          setRempli(0);
        }}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={rempli >= h}
          onClick={() => setRempli((r) => r + 1)}
          className={BTN}
        >
          Poser une couche
        </button>
        <button type="button" onClick={() => setRempli(0)} className={BTN}>
          Vider
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="cubes par couche" value={String(L * l)} />
        <Stat label="couches posées" value={`${couches} / ${h}`} />
        <Stat label="cubes posés" value={String(cubes)} />
      </div>

      <Verdict tone={couches === h ? "ok" : "warn"}>
        {couches === h
          ? `Le pavé est plein : ${L * l} cubes par couche, ${h} couches, soit ${L} × ${l} × ${h} = ${v} cm³. La formule n'est que le comptage des cubes, écrit court.`
          : `Chaque couche contient ${L} × ${l} = ${L * l} cubes. Continue de poser des couches jusqu'à la hauteur ${h}.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        1 cm³ est le volume d'un cube de 1 cm d'arête. Pour un cube d'arête a, le volume est a × a ×
        a.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. Est-ce un patron ?                                               */
/* ------------------------------------------------------------------ */

type Cas = {
  nom: string;
  cases: ReadonlyArray<readonly [number, number]>;
  ok: boolean;
  pourquoi: string;
};

const CAS_PATRONS: ReadonlyArray<Cas> = [
  {
    nom: "la croix latine",
    cases: [
      [1, 0],
      [0, 1],
      [1, 1],
      [2, 1],
      [1, 2],
      [1, 3],
    ],
    ok: true,
    pourquoi:
      "C'est le patron le plus connu du cube : une bande de quatre, plus une face de chaque côté.",
  },
  {
    nom: "la bande de six",
    cases: [
      [0, 1],
      [1, 1],
      [2, 1],
      [3, 1],
      [4, 1],
      [5, 1],
    ],
    ok: false,
    pourquoi:
      "En pliant une bande de six, les deux bouts se recouvrent et il manque les deux faces du dessus et du dessous. Six carrés ne suffisent pas : il faut qu'ils soient bien placés.",
  },
  {
    nom: "l'escalier",
    cases: [
      [0, 0],
      [0, 1],
      [1, 1],
      [1, 2],
      [2, 2],
      [2, 3],
    ],
    ok: true,
    pourquoi:
      "Un escalier de six carrés se referme bien : chaque virage fait tourner d'un quart de tour.",
  },
  {
    nom: "le T renversé",
    cases: [
      [0, 2],
      [1, 2],
      [2, 2],
      [3, 2],
      [1, 0],
      [1, 1],
    ],
    ok: true,
    pourquoi: "Bande de quatre plus deux carrés empilés sur un même côté : cela se referme.",
  },
  {
    nom: "le carré 2 × 3",
    cases: [
      [0, 0],
      [1, 0],
      [2, 0],
      [0, 1],
      [1, 1],
      [2, 1],
    ],
    ok: false,
    pourquoi:
      "Un rectangle plein de six carrés ne se plie pas en cube : deux faces se superposent et deux manquent.",
  },
  {
    nom: "la croix avec un bras écarté",
    cases: [
      [1, 0],
      [0, 1],
      [1, 1],
      [2, 1],
      [1, 2],
      [3, 2],
    ],
    ok: false,
    pourquoi:
      "Le dernier carré n'est pas accroché du bon côté : en pliant, il vient se poser sur une face déjà occupée.",
  },
];

const CAS_VIDE: Cas = CAS_PATRONS[0] ?? { nom: "", cases: [], ok: true, pourquoi: "" };

export function ReconnaitrePatron() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");

  const cas = CAS_PATRONS[rang] ?? CAS_VIDE;
  const correct = (pari === "oui") === cas.ok && pari !== "";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 190" width="100%" height="190" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(60,15)">
          {cas.cases.map(([c, r]) => (
            <rect
              key={`${c}-${r}`}
              x={c * 40}
              y={r * 40}
              width="40"
              height="40"
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="1.6"
            />
          ))}
        </g>
      </svg>

      <p className="text-sm font-semibold text-foreground">
        Assemblage {rang + 1} sur {CAS_PATRONS.length}, {cas.nom}. Est-ce un patron de cube ?
      </p>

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
          <Verdict tone={correct ? "ok" : "bad"}>
            {cas.ok ? "C'en est un. " : "Ce n'en est pas un. "}
            {cas.pourquoi}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % CAS_PATRONS.length);
              setPari("");
            }}
            className={BTN}
          >
            Assemblage suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 4. Le patron du cylindre                                            */
/* ------------------------------------------------------------------ */

export function PatronCylindre() {
  const [r, setR] = useState(3);
  const [h, setH] = useState(6);
  const [deroule, setDeroule] = useState(100);

  const circonference = 2 * PI * r;
  const aireLat = circonference * h;
  const aireDisques = 2 * PI * r * r;
  const e = 13;
  const t = deroule / 100;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(40,25)">
          <ellipse
            cx={r * e}
            cy={14}
            rx={r * e}
            ry={10}
            fill="#bbf7d0"
            stroke="#14532d"
            strokeWidth="1.4"
          />
          <rect
            x={0}
            y={30}
            width={Math.max(circonference * e * t, r * e * 2 * (1 - t) + 4)}
            height={h * e}
            fill="#bfdbfe"
            stroke="#1e3a8a"
            strokeWidth="1.4"
          />
          <ellipse
            cx={r * e}
            cy={40 + h * e}
            rx={r * e}
            ry={10}
            fill="#bbf7d0"
            stroke="#14532d"
            strokeWidth="1.4"
          />
          <text x={6} y={30 + (h * e) / 2} fontSize="10" fill="#1e3a8a">
            {deroule > 50 ? "rectangle déroulé" : "enroulé"}
          </text>
        </g>
      </svg>

      <Ctrl label="rayon (cm)" value={r} min={1} max={6} step={1} onChange={setR} />
      <Ctrl label="hauteur (cm)" value={h} min={2} max={10} step={1} onChange={setH} />
      <Ctrl
        label="dérouler la face latérale (%)"
        value={deroule}
        min={0}
        max={100}
        step={5}
        onChange={setDeroule}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="largeur du rectangle" value={`${fr(circonference)} cm`} />
        <Stat label="aire latérale" value={`${fr(aireLat)} cm²`} />
        <Stat label="les deux disques" value={`${fr(aireDisques)} cm²`} />
      </div>

      <Verdict tone="ok">
        La largeur du rectangle n'est pas le diamètre : c'est le PÉRIMÈTRE du disque, 2 × π × {r} ={" "}
        {fr(circonference)} cm. C'est la longueur qu'il faut pour faire le tour. Aire totale du
        patron : {fr(aireLat + aireDisques)} cm².
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. Le volume du cylindre                                            */
/* ------------------------------------------------------------------ */

export function VolumeCylindre() {
  const [r, setR] = useState(3);
  const [h, setH] = useState(8);
  const [unite, setUnite] = useState<"cm3" | "litres">("cm3");

  const base = PI * r * r;
  const v = base * h;
  const affiche = unite === "cm3" ? `${fr(v)} cm³` : `${fr(v / 1000, 3)} L`;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(120,20)">
          <ellipse
            cx={r * 12}
            cy={170 - h * 13}
            rx={r * 12}
            ry={9}
            fill="#bfdbfe"
            stroke="#1e3a8a"
            strokeWidth="1.4"
          />
          <rect
            x={0}
            y={170 - h * 13}
            width={r * 24}
            height={h * 13}
            fill="#dbeafe"
            stroke="#1e3a8a"
            strokeWidth="1.4"
          />
          <ellipse
            cx={r * 12}
            cy={170}
            rx={r * 12}
            ry={9}
            fill="#93c5fd"
            stroke="#1e3a8a"
            strokeWidth="1.4"
          />
          <line x1={r * 12} y1={170} x2={r * 24} y2={170} stroke="#b91c1c" strokeWidth="1.6" />
          <text x={r * 12 + 6} y={186} fontSize="10" fill="#7f1d1d">
            r = {r}
          </text>
          <line
            x1={r * 24 + 14}
            y1={170 - h * 13}
            x2={r * 24 + 14}
            y2={170}
            stroke="#15803d"
            strokeWidth="1.6"
          />
          <text x={r * 24 + 18} y={170 - (h * 13) / 2} fontSize="10" fill="#14532d">
            h = {h}
          </text>
        </g>
      </svg>

      <Ctrl label="rayon (cm)" value={r} min={1} max={6} step={1} onChange={setR} />
      <Ctrl label="hauteur (cm)" value={h} min={2} max={11} step={1} onChange={setH} />

      <Choice<"cm3" | "litres">
        label="Unité"
        value={unite}
        onChange={setUnite}
        options={[
          { value: "cm3", label: "cm³" },
          { value: "litres", label: "litres" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="aire de la base" value={`${fr(base)} cm²`} />
        <Stat label="volume" value={affiche} />
      </div>

      <Verdict tone="ok">
        Volume = aire de la base × hauteur = {fr(base)} × {h} = {fr(v)} cm³. Le raisonnement est le
        même que pour le pavé : on empile des tranches identiques.
      </Verdict>

      <Verdict tone="warn">
        1 litre = 1 000 cm³, donc ce récipient contient {fr(v / 1000, 3)} L. C'est la conversion qui
        tombe dans tous les problèmes de seau, de citerne et de bidon.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Double le rayon et regarde : le volume est multiplié par quatre, pas par deux, parce que
        c'est l'aire de la base qui quadruple.
      </p>
    </div>
  );
}
