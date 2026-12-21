import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème, droites, segments, médiatrice, repérage. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

/* ------------------------------------------------------------------ */
/* 1. La bonne notation                                                */
/* ------------------------------------------------------------------ */

type Objet = "droite" | "demi" | "segment" | "longueur";

const DEMANDES: ReadonlyArray<{ objet: Objet; enonce: string; bonne: string; pourquoi: string }> = [
  {
    objet: "droite",
    enonce: "la droite qui passe par A et B",
    bonne: "(AB)",
    pourquoi: "Deux parenthèses : l'objet est illimité des deux côtés.",
  },
  {
    objet: "segment",
    enonce: "le segment d'extrémités A et B",
    bonne: "[AB]",
    pourquoi: "Deux crochets : l'objet est arrêté des deux côtés.",
  },
  {
    objet: "demi",
    enonce: "la demi-droite d'origine A passant par B",
    bonne: "[AB)",
    pourquoi: "Crochet du côté fermé (l'origine) et parenthèse du côté qui continue.",
  },
  {
    objet: "longueur",
    enonce: "la longueur du segment [AB]",
    bonne: "AB",
    pourquoi: "Ni crochet ni parenthèse : c'est un nombre, et on peut écrire AB = 5 cm.",
  },
  {
    objet: "demi",
    enonce: "la demi-droite d'origine B passant par A",
    bonne: "[BA)",
    pourquoi: "L'origine se écrit en premier, et c'est elle qui porte le crochet.",
  },
  {
    objet: "droite",
    enonce: "la droite qui porte le segment [AB]",
    bonne: "(AB)",
    pourquoi: "Le support d'un segment est la droite qui le prolonge des deux côtés.",
  },
];

const DEMANDE_VIDE = DEMANDES[0] ?? {
  objet: "droite" as Objet,
  enonce: "",
  bonne: "",
  pourquoi: "",
};

const NOTATIONS = ["(AB)", "[AB]", "[AB)", "AB", "[BA)", "(BA)"] as const;

function FigureNotation({ objet }: { objet: Objet | null }) {
  return (
    <svg viewBox="0 0 320 70" width="100%" height="70" xmlns="http://www.w3.org/2000/svg">
      <line x1="20" y1="35" x2="300" y2="35" stroke="#e2e8f0" strokeWidth="2" />
      {objet === "droite" ? (
        <line x1="20" y1="35" x2="300" y2="35" stroke="#2563eb" strokeWidth="3" />
      ) : null}
      {objet === "demi" ? (
        <line x1="110" y1="35" x2="300" y2="35" stroke="#15803d" strokeWidth="3" />
      ) : null}
      {objet === "segment" || objet === "longueur" ? (
        <line x1="110" y1="35" x2="210" y2="35" stroke="#ca8a04" strokeWidth="4" />
      ) : null}
      <circle cx="110" cy="35" r="4" fill="#0f172a" />
      <circle cx="210" cy="35" r="4" fill="#0f172a" />
      <text x="106" y="24" fontSize="12" fontWeight="700" fill="#0f172a">
        A
      </text>
      <text x="206" y="24" fontSize="12" fontWeight="700" fill="#0f172a">
        B
      </text>
      {objet === "longueur" ? (
        <text x="160" y="58" textAnchor="middle" fontSize="11" fill="#78350f">
          un nombre de centimètres
        </text>
      ) : null}
    </svg>
  );
}

export function NotationsDroite() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState("");
  const [verifie, setVerifie] = useState(false);

  const d = DEMANDES[rang] ?? DEMANDE_VIDE;
  const correct = choix === d.bonne;

  return (
    <div className="space-y-3">
      <p className="text-xs text-muted-foreground">
        Question {rang + 1} sur {DEMANDES.length}
      </p>

      <FigureNotation objet={verifie ? d.objet : null} />

      <p className="text-sm font-semibold text-foreground">Comment note-t-on {d.enonce} ?</p>

      <div className="flex flex-wrap gap-2">
        {NOTATIONS.map((n) => (
          <button
            key={n}
            type="button"
            disabled={verifie}
            onClick={() => setChoix(n)}
            className={choix === n ? BTN_ON : BTN}
          >
            {n}
          </button>
        ))}
      </div>

      {!verifie ? (
        <button
          type="button"
          disabled={choix === ""}
          onClick={() => setVerifie(true)}
          className={BTN}
        >
          Vérifier
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : c'est ${d.bonne}.`} {d.pourquoi}
          </Verdict>
          {choix === "[AB]" && d.objet === "longueur" ? (
            <Verdict tone="warn">
              Écrire « [AB] = 5 cm » n'a pas de sens : [AB] est un ensemble de points, et un
              ensemble de points ne vaut pas 5 centimètres. C'est comme dire qu'une route est égale
              à trois kilomètres.
            </Verdict>
          ) : null}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % DEMANDES.length);
              setChoix("");
              setVerifie(false);
            }}
            className={BTN}
          >
            Suivante
          </button>
        </div>
      )}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 2. La perpendiculaire est unique                                    */
/* ------------------------------------------------------------------ */

export function PerpendiculaireUnique() {
  const [angle, setAngle] = useState(40);
  const [posees, setPosees] = useState<ReadonlyArray<number>>([]);

  const bonne = Math.abs(angle - 90) < 3;
  const ax = 190;
  const ay = 60;
  const rad = (angle * Math.PI) / 180;
  const dx = Math.cos(rad) * 120;
  const dy = Math.sin(rad) * 120;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="150" x2="360" y2="150" stroke="#334155" strokeWidth="2" />
        <text x="330" y="168" fontSize="11" fill="#475569">
          (d)
        </text>
        <circle cx={ax} cy={ay} r="4.5" fill="#b91c1c" />
        <text x={ax + 8} y={ay - 4} fontSize="12" fontWeight="700" fill="#7f1d1d">
          A
        </text>

        {posees.map((p) => {
          const r = (p * Math.PI) / 180;
          return (
            <line
              key={p}
              x1={ax - Math.cos(r) * 120}
              y1={ay - Math.sin(r) * 120}
              x2={ax + Math.cos(r) * 120}
              y2={ay + Math.sin(r) * 120}
              stroke="#94a3b8"
              strokeWidth="1.2"
              strokeDasharray="4 3"
            />
          );
        })}

        <line
          x1={ax - dx}
          y1={ay - dy}
          x2={ax + dx}
          y2={ay + dy}
          stroke={bonne ? "#15803d" : "#2563eb"}
          strokeWidth="2.4"
        />
        {bonne ? (
          <rect
            x={ax - 5}
            y={141}
            width="10"
            height="10"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.4"
          />
        ) : null}
      </svg>

      <Ctrl
        label="inclinaison de ta droite (degrés)"
        value={angle}
        min={10}
        max={170}
        step={1}
        onChange={setAngle}
      />

      <Verdict tone={bonne ? "ok" : "warn"}>
        {bonne
          ? "Angle droit : c'est LA perpendiculaire à (d) passant par A. Essaie d'en poser une seconde."
          : `Angle de ${angle}° avec (d) : ce n'est pas une perpendiculaire.`}
      </Verdict>

      <div className="flex gap-2">
        <button
          type="button"
          disabled={!bonne}
          onClick={() => setPosees((p) => [...p, angle])}
          className={BTN}
        >
          Poser cette perpendiculaire
        </button>
        <button type="button" onClick={() => setPosees([])} className={BTN}>
          Effacer
        </button>
      </div>

      {posees.length >= 2 ? (
        <Verdict tone="ok">
          Tu en as posé {posees.length}, et elles se superposent toutes. C'est l'unicité : par un
          point donné, il ne passe qu'une seule perpendiculaire à une droite donnée.
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. Le parallélisme se transmet                                      */
/* ------------------------------------------------------------------ */

const POSITIONS = ["parallèles", "perpendiculaires", "sécantes"] as const;
type Position = (typeof POSITIONS)[number];

function relation(a: number, b: number): Position {
  const d = Math.abs(((a - b) % 180) + 180) % 180;
  if (d < 4 || d > 176) return "parallèles";
  if (Math.abs(d - 90) < 4) return "perpendiculaires";
  return "sécantes";
}

export function ParalleleTransitivite() {
  const [d1, setD1] = useState(0);
  const [d2, setD2] = useState(90);
  const [d3, setD3] = useState(30);

  const angles = [d1, d2, d3];
  const noms = ["(d1)", "(d2)", "(d3)"];
  const couleurs = ["#2563eb", "#15803d", "#ca8a04"];
  const paires: ReadonlyArray<readonly [number, number]> = [
    [0, 1],
    [0, 2],
    [1, 2],
  ];

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        {angles.map((a, i) => {
          const r = (a * Math.PI) / 180;
          const cx = 90 + i * 100;
          const cy = 100;
          return (
            <g key={noms[i]}>
              <line
                x1={cx - Math.cos(r) * 85}
                y1={cy - Math.sin(r) * 85}
                x2={cx + Math.cos(r) * 85}
                y2={cy + Math.sin(r) * 85}
                stroke={couleurs[i]}
                strokeWidth="2.4"
              />
              <text x={cx - 12} y={192} fontSize="11" fontWeight="700" fill={couleurs[i]}>
                {noms[i]}
              </text>
            </g>
          );
        })}
      </svg>

      <Ctrl label="inclinaison de (d1)" value={d1} min={0} max={179} step={1} onChange={setD1} />
      <Ctrl label="inclinaison de (d2)" value={d2} min={0} max={179} step={1} onChange={setD2} />
      <Ctrl label="inclinaison de (d3)" value={d3} min={0} max={179} step={1} onChange={setD3} />

      <div className="grid gap-2 sm:grid-cols-3">
        {paires.map(([i, j]) => (
          <Stat
            key={`${i}${j}`}
            label={`${noms[i]} et ${noms[j]}`}
            value={relation(angles[i] ?? 0, angles[j] ?? 0)}
          />
        ))}
      </div>

      {relation(d1, d3) === "perpendiculaires" && relation(d2, d3) === "perpendiculaires" ? (
        <Verdict tone="ok">
          (d1) et (d2) sont toutes deux perpendiculaires à (d3). Elles sont donc parallèles entre
          elles, et le tableau le confirme tout seul. C'est la propriété qui sert à tracer une
          parallèle à l'équerre.
        </Verdict>
      ) : (
        <Verdict tone="warn">
          Rends (d1) et (d2) toutes deux perpendiculaires à (d3), et regarde ce qui arrive à leur
          relation l'une avec l'autre.
        </Verdict>
      )}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 4. Comparer deux segments au compas                                 */
/* ------------------------------------------------------------------ */

export function ComparerSegmentsCompas() {
  const [ab, setAb] = useState(90);
  const [cd, setCd] = useState(130);
  const [ecart, setEcart] = useState(0);
  const [reponse, setReponse] = useState<"<" | ">" | "=" | "">("");

  const pris = ecart > 0;
  const vraie = ab < cd ? "<" : ab > cd ? ">" : "=";
  const correct = reponse === vraie;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 170" width="100%" height="170" xmlns="http://www.w3.org/2000/svg">
        <line x1="30" y1="45" x2={30 + ab} y2="45" stroke="#2563eb" strokeWidth="4" />
        <circle cx="30" cy="45" r="4" fill="#0f172a" />
        <circle cx={30 + ab} cy="45" r="4" fill="#0f172a" />
        <text x="24" y="34" fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={26 + ab} y="34" fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>

        <line x1="30" y1="110" x2={30 + cd} y2="110" stroke="#15803d" strokeWidth="4" />
        <circle cx="30" cy="110" r="4" fill="#0f172a" />
        <circle cx={30 + cd} cy="110" r="4" fill="#0f172a" />
        <text x="24" y="99" fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
        <text x={26 + cd} y="99" fontSize="11" fontWeight="700" fill="#0f172a">
          D
        </text>

        {pris ? (
          <g>
            <line
              x1="30"
              y1="110"
              x2={30 + ecart}
              y2="110"
              stroke="#b91c1c"
              strokeWidth="2"
              strokeDasharray="5 3"
            />
            <line
              x1={30 + ecart}
              y1="100"
              x2={30 + ecart}
              y2="120"
              stroke="#b91c1c"
              strokeWidth="2"
            />
            <text x={30 + ecart} y="140" textAnchor="middle" fontSize="10" fill="#7f1d1d">
              écartement reporté
            </text>
          </g>
        ) : null}
      </svg>

      <Ctrl
        label="longueur de [AB]"
        value={ab}
        min={40}
        max={180}
        step={5}
        onChange={(v) => {
          setAb(v);
          setEcart(0);
          setReponse("");
        }}
      />
      <Ctrl
        label="longueur de [CD]"
        value={cd}
        min={40}
        max={180}
        step={5}
        onChange={(v) => {
          setCd(v);
          setEcart(0);
          setReponse("");
        }}
      />

      <div className="flex flex-wrap gap-2">
        <button type="button" onClick={() => setEcart(ab)} className={BTN}>
          Prendre AB au compas
        </button>
        <button type="button" onClick={() => setEcart(0)} className={BTN}>
          Refermer le compas
        </button>
      </div>

      {pris ? (
        <Verdict tone="ok">
          L'écartement garde la longueur AB pendant le déplacement. Reporté depuis C, il tombe{" "}
          {ecart < cd ? "avant" : ecart > cd ? "après" : "exactement sur"} D.
        </Verdict>
      ) : null}

      <div className="flex gap-2">
        {(["<", "=", ">"] as const).map((s) => (
          <button
            key={s}
            type="button"
            onClick={() => setReponse(s)}
            className={reponse === s ? BTN_ON : BTN}
          >
            AB {s} CD
          </button>
        ))}
      </div>

      {reponse !== "" ? (
        <Verdict tone={correct ? "ok" : "bad"}>
          {correct ? "Juste." : `Non : AB ${vraie} CD.`}{" "}
          {vraie === "="
            ? "Les deux segments sont superposables."
            : "Le compas ne mesure pas : il reporte. C'est plus précis qu'une règle graduée."}
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. Où est le milieu ?                                               */
/* ------------------------------------------------------------------ */

export function MilieuSegment() {
  const [pos, setPos] = useState(70);

  const xa = 60;
  const xb = 300;
  const surSegment = pos >= xa && pos <= xb;
  const ia = Math.abs(pos - xa);
  const ib = Math.abs(xb - pos);
  const egales = Math.abs(ia - ib) < 4;
  const estMilieu = surSegment && egales;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="60" x2="360" y2="60" stroke="#e2e8f0" strokeWidth="1.5" />
        <line x1={xa} y1="60" x2={xb} y2="60" stroke="#334155" strokeWidth="4" />
        <circle cx={xa} cy="60" r="4.5" fill="#0f172a" />
        <circle cx={xb} cy="60" r="4.5" fill="#0f172a" />
        <text x={xa - 6} y="48" fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={xb - 4} y="48" fontSize="12" fontWeight="700" fill="#0f172a">
          B
        </text>

        <circle cx={pos} cy="60" r="5.5" fill={estMilieu ? "#15803d" : "#b91c1c"} />
        <text
          x={pos - 3}
          y="44"
          fontSize="12"
          fontWeight="700"
          fill={estMilieu ? "#15803d" : "#b91c1c"}
        >
          I
        </text>

        <line x1={xa} y1="86" x2={pos} y2="86" stroke="#2563eb" strokeWidth="1.6" />
        <line x1={pos} y1="100" x2={xb} y2="100" stroke="#ca8a04" strokeWidth="1.6" />
        <text x={(xa + pos) / 2} y="80" textAnchor="middle" fontSize="10" fill="#1e3a8a">
          IA
        </text>
        <text x={(pos + xb) / 2} y="116" textAnchor="middle" fontSize="10" fill="#78350f">
          IB
        </text>
      </svg>

      <Ctrl label="position de I" value={pos} min={10} max={360} step={2} onChange={setPos} />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="IA" value={String(Math.round((ia / 24) * 10) / 10)} />
        <Stat label="IB" value={String(Math.round((ib / 24) * 10) / 10)} />
        <Stat label="I est sur [AB]" value={surSegment ? "oui" : "non"} />
      </div>

      <Verdict tone={estMilieu ? "ok" : "warn"}>
        {estMilieu
          ? "Les deux conditions sont réunies : I appartient à [AB] et IA = IB. C'est le milieu."
          : !surSegment && egales
            ? "Les distances sont presque égales, mais I n'est PAS sur le segment. Ce n'est donc pas le milieu, il faut les deux conditions."
            : surSegment
              ? "I est bien sur le segment, mais IA et IB diffèrent encore."
              : "I n'est ni sur le segment, ni à égale distance."}
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 6. La médiatrice au compas                                          */
/* ------------------------------------------------------------------ */

export function MediatriceEquidistance() {
  const [ouverture, setOuverture] = useState(70);
  const [m, setM] = useState(60);

  const xa = 110;
  const xb = 270;
  const cy = 110;
  const demi = (xb - xa) / 2;
  const assez = ouverture > demi;
  const h = assez ? Math.sqrt(ouverture * ouverture - demi * demi) : 0;
  const cx = (xa + xb) / 2;
  const my = cy - ((m - 50) / 50) * 70;
  const ma = Math.hypot(cx - xa, my - cy);
  const mb = Math.hypot(cx - xb, my - cy);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <line x1={xa} y1={cy} x2={xb} y2={cy} stroke="#334155" strokeWidth="3" />
        <circle cx={xa} cy={cy} r="4.5" fill="#0f172a" />
        <circle cx={xb} cy={cy} r="4.5" fill="#0f172a" />
        <text x={xa - 12} y={cy + 4} fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={xb + 6} y={cy + 4} fontSize="12" fontWeight="700" fill="#0f172a">
          B
        </text>

        <circle
          cx={xa}
          cy={cy}
          r={ouverture}
          fill="none"
          stroke="#2563eb"
          strokeWidth="1"
          strokeDasharray="4 3"
        />
        <circle
          cx={xb}
          cy={cy}
          r={ouverture}
          fill="none"
          stroke="#15803d"
          strokeWidth="1"
          strokeDasharray="4 3"
        />

        {assez ? (
          <g>
            <line
              x1={cx}
              y1={cy - h - 12}
              x2={cx}
              y2={cy + h + 12}
              stroke="#b91c1c"
              strokeWidth="2.4"
            />
            <circle cx={cx} cy={cy - h} r="3.5" fill="#b91c1c" />
            <circle cx={cx} cy={cy + h} r="3.5" fill="#b91c1c" />
            <rect
              x={cx}
              y={cy - 10}
              width="10"
              height="10"
              fill="none"
              stroke="#b91c1c"
              strokeWidth="1.2"
            />
            <circle cx={cx} cy={my} r="5" fill="#7c3aed" />
            <text x={cx + 8} y={my - 4} fontSize="11" fontWeight="700" fill="#5b21b6">
              M
            </text>
            <line
              x1={xa}
              y1={cy}
              x2={cx}
              y2={my}
              stroke="#7c3aed"
              strokeWidth="1"
              strokeDasharray="3 2"
            />
            <line
              x1={xb}
              y1={cy}
              x2={cx}
              y2={my}
              stroke="#7c3aed"
              strokeWidth="1"
              strokeDasharray="3 2"
            />
          </g>
        ) : (
          <text x="190" y="40" textAnchor="middle" fontSize="11" fontWeight="700" fill="#b91c1c">
            les arcs ne se croisent pas
          </text>
        )}
      </svg>

      <Ctrl
        label="écartement du compas"
        value={ouverture}
        min={40}
        max={130}
        step={2}
        onChange={setOuverture}
      />
      {assez ? (
        <Ctrl
          label="position de M sur la médiatrice"
          value={m}
          min={0}
          max={100}
          step={1}
          onChange={setM}
        />
      ) : null}

      {assez ? (
        <div className="grid gap-2 sm:grid-cols-2">
          <Stat label="MA" value={String(Math.round(ma))} />
          <Stat label="MB" value={String(Math.round(mb))} />
        </div>
      ) : null}

      <Verdict tone={assez ? "ok" : "bad"}>
        {assez
          ? "Où que tu places M sur cette droite, MA et MB restent égaux. La médiatrice est exactement l'ensemble des points à égale distance de A et de B."
          : `L'écartement (${ouverture}) ne dépasse pas la moitié de AB (${demi}) : les arcs restent chacun de leur côté et ne se rencontrent jamais. Sans point d'intersection, aucune droite à tracer.`}
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 7. Repérage sur une droite graduée                                  */
/* ------------------------------------------------------------------ */

export function ReperageDroite() {
  const [a, setA] = useState(-4);
  const [b, setB] = useState(2);
  const [cible, setCible] = useState<"distance" | "milieu">("distance");
  const [saisie, setSaisie] = useState("");
  const [verifie, setVerifie] = useState(false);

  const distance = Math.abs(b - a);
  const milieu = (a + b) / 2;
  const attendu = cible === "distance" ? distance : milieu;
  const correct = saisie.trim() !== "" && Number(saisie.replace(",", ".")) === attendu;

  const min = -8;
  const max = 8;
  const px = (x: number) => 25 + ((x - min) / (max - min)) * 330;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 110" width="100%" height="110" xmlns="http://www.w3.org/2000/svg">
        <line x1="15" y1="55" x2="370" y2="55" stroke="#334155" strokeWidth="2" />
        {Array.from({ length: max - min + 1 }, (_, i) => min + i).map((c) => (
          <g key={c}>
            <line
              x1={px(c)}
              y1={c === 0 ? 46 : 50}
              x2={px(c)}
              y2={c === 0 ? 64 : 60}
              stroke="#334155"
              strokeWidth="1"
            />
            <text x={px(c)} y={80} textAnchor="middle" fontSize="9" fill="#475569">
              {c}
            </text>
          </g>
        ))}
        <circle cx={px(a)} cy="55" r="5" fill="#b91c1c" />
        <circle cx={px(b)} cy="55" r="5" fill="#15803d" />
        <text x={px(a)} y="36" textAnchor="middle" fontSize="11" fontWeight="700" fill="#7f1d1d">
          A
        </text>
        <text x={px(b)} y="36" textAnchor="middle" fontSize="11" fontWeight="700" fill="#14532d">
          B
        </text>
        {verifie ? <circle cx={px(milieu)} cy="55" r="4" fill="#7c3aed" /> : null}
      </svg>

      <Ctrl
        label="abscisse de A"
        value={a}
        min={-8}
        max={8}
        step={1}
        onChange={(v) => {
          setA(v);
          setVerifie(false);
          setSaisie("");
        }}
      />
      <Ctrl
        label="abscisse de B"
        value={b}
        min={-8}
        max={8}
        step={1}
        onChange={(v) => {
          setB(v);
          setVerifie(false);
          setSaisie("");
        }}
      />

      <Choice<"distance" | "milieu">
        label="On cherche"
        value={cible}
        onChange={(v) => {
          setCible(v);
          setVerifie(false);
          setSaisie("");
        }}
        options={[
          { value: "distance", label: "la distance AB" },
          { value: "milieu", label: "l'abscisse du milieu" },
        ]}
      />

      <input
        value={saisie}
        onChange={(e) => setSaisie(e.target.value)}
        placeholder="ta réponse"
        className="w-full rounded border border-border bg-background px-2 py-1 text-sm"
        aria-label="réponse"
      />

      {!verifie ? (
        <button
          type="button"
          disabled={saisie.trim() === ""}
          onClick={() => setVerifie(true)}
          className={BTN}
        >
          Vérifier
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct ? "Juste." : `Non : ${attendu}.`}{" "}
            {cible === "distance"
              ? `AB = grande abscisse − petite abscisse = ${Math.max(a, b)} − (${Math.min(a, b)}) = ${distance}. Une distance est toujours positive.`
              : `Le milieu est la demi-somme : (${a} + ${b}) / 2 = ${a + b} / 2 = ${milieu}.`}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setVerifie(false);
              setSaisie("");
            }}
            className={BTN}
          >
            Recommencer
          </button>
        </div>
      )}
    </div>
  );
}
