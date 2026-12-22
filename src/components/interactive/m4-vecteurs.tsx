import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : vecteurs, translation et reperage. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 1): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

function Fleche({
  x1,
  y1,
  x2,
  y2,
  teinte,
  nom,
  epaisseur = 2.2,
}: {
  x1: number;
  y1: number;
  x2: number;
  y2: number;
  teinte: string;
  nom?: string;
  epaisseur?: number;
}) {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const l = Math.hypot(dx, dy) || 1;
  const ux = dx / l;
  const uy = dy / l;
  const p1x = x2 - ux * 10 - uy * 5;
  const p1y = y2 - uy * 10 + ux * 5;
  const p2x = x2 - ux * 10 + uy * 5;
  const p2y = y2 - uy * 10 - ux * 5;
  return (
    <g>
      <line x1={x1} y1={y1} x2={x2} y2={y2} stroke={teinte} strokeWidth={epaisseur} />
      <polygon points={`${x2},${y2} ${p1x},${p1y} ${p2x},${p2y}`} fill={teinte} />
      {nom ? (
        <text
          x={(x1 + x2) / 2 + 6}
          y={(y1 + y2) / 2 - 6}
          fontSize="11"
          fontWeight="700"
          fill={teinte}
        >
          {nom}
        </text>
      ) : null}
    </g>
  );
}

/* ------------------------------------------------------------------ */

export function VecteurTroisCaracteres() {
  const [angle, setAngle] = useState(0);
  const [longueur, setLongueur] = useState(90);
  const [sens, setSens] = useState<"meme" | "contraire">("meme");

  const bx = 90;
  const by = 70;
  const r = (angle * Math.PI) / 180;
  const refL = 90;
  const memeDirection = Math.abs(angle % 180) < 3 || Math.abs((angle % 180) - 180) < 3;
  const memeLongueur = Math.abs(longueur - refL) < 4;
  const memeSens = sens === "meme";
  const egaux = memeDirection && memeLongueur && memeSens;

  const dx = Math.cos(r) * longueur * (memeSens ? 1 : -1);
  const dy = -Math.sin(r) * longueur * (memeSens ? 1 : -1);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <Fleche x1={bx} y1={by} x2={bx + refL} y2={by} teinte="#2563eb" nom="référence" />
        <Fleche
          x1={bx}
          y1={by + 80}
          x2={bx + dx}
          y2={by + 80 + dy}
          teinte={egaux ? "#15803d" : "#b91c1c"}
          nom="le tien"
        />
        <circle cx={bx} cy={by} r="3.5" fill="#1e3a8a" />
        <circle cx={bx} cy={by + 80} r="3.5" fill={egaux ? "#14532d" : "#7f1d1d"} />
      </svg>

      <Ctrl
        label="direction (degrés)"
        value={angle}
        min={0}
        max={179}
        step={1}
        onChange={setAngle}
      />
      <Ctrl label="longueur" value={longueur} min={30} max={160} step={2} onChange={setLongueur} />

      <Choice<"meme" | "contraire">
        label="Sens"
        value={sens}
        onChange={setSens}
        options={[
          { value: "meme", label: "même sens" },
          { value: "contraire", label: "sens contraire" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="même direction" value={memeDirection ? "oui" : "non"} />
        <Stat label="même sens" value={memeSens ? "oui" : "non"} />
        <Stat label="même longueur" value={memeLongueur ? "oui" : "non"} />
      </div>

      <Verdict tone={egaux ? "ok" : "warn"}>
        {egaux
          ? "Les trois caractéristiques coïncident : les deux vecteurs sont égaux."
          : "Il faut les trois à la fois. Tant qu'une seule diffère, les vecteurs ne sont pas égaux."}
      </Verdict>

      <Verdict tone="warn">
        {memeDirection && memeLongueur && !memeSens
          ? "Même direction, même longueur, sens contraires : les deux vecteurs sont opposés. On écrit que l'un est l'opposé de l'autre, et leur somme est nulle."
          : "Ne confonds pas direction et sens. Deux vecteurs qui pointent en sens opposés ont la même direction, celle de la droite qui les porte."}
      </Verdict>
    </div>
  );
}

export function VecteursParallelogramme() {
  const [dx, setDx] = useState(130);
  const [dy, setDy] = useState(100);

  const ax = 70;
  const ay = 60;
  const bx = ax + 120;
  const by = ay + 20;
  const px = ax + dx;
  const py = ay + dy;
  const qx = px + (bx - ax);
  const qy = py + (by - ay);

  const ferme = true;
  const aplati = Math.abs((bx - ax) * dy - (by - ay) * dx) < 400;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${qx},${qy} ${px},${py}`}
          fill={aplati ? "#fee2e2" : "#dbeafe"}
          fillOpacity="0.6"
          stroke={aplati ? "#b91c1c" : "#2563eb"}
          strokeWidth="1.4"
        />
        <Fleche x1={ax} y1={ay} x2={bx} y2={by} teinte="#2563eb" nom="AB" />
        <Fleche x1={px} y1={py} x2={qx} y2={qy} teinte="#15803d" nom="DC" />
        <circle cx={ax} cy={ay} r="4" fill="#0f172a" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={px} cy={py} r="4" fill="#0f172a" />
        <circle cx={qx} cy={qy} r="4" fill="#0f172a" />
        <text x={ax - 14} y={ay} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx + 6} y={by} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={px - 14} y={py + 10} fontSize="11" fontWeight="700" fill="#0f172a">
          D
        </text>
        <text x={qx + 6} y={qy + 10} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
      </svg>

      <Ctrl
        label="décalage horizontal de D"
        value={dx}
        min={-60}
        max={200}
        step={2}
        onChange={setDx}
      />
      <Ctrl
        label="décalage vertical de D"
        value={dy}
        min={-40}
        max={130}
        step={2}
        onChange={setDy}
      />

      <Verdict tone={aplati ? "warn" : "ok"}>
        {aplati
          ? "Les quatre points sont presque alignés : le parallélogramme est aplati. L'égalité vectorielle reste vraie, mais la figure n'a plus d'épaisseur."
          : "Les deux vecteurs AB et DC sont égaux, donc ABCD est un parallélogramme. C'est vrai quelle que soit la position de D."}
      </Verdict>

      <Verdict tone="warn">
        Attention à l'ordre des lettres. L'égalité qui donne le parallélogramme ABCD est AB égale
        DC, et non AB égale CD. Avec CD, on décrirait un quadrilatère croisé.
      </Verdict>

      {ferme ? (
        <p className="text-xs text-muted-foreground">
          Autre conséquence utile : pour tout point M, il existe un unique point N tel que le
          vecteur MN égale AB. Un vecteur se reporte n'importe où, et une seule fois depuis chaque
          origine.
        </p>
      ) : null}
    </div>
  );
}

export function RelationChasles() {
  const [bx, setBx] = useState(200);
  const [by, setBy] = useState(55);
  const [montreSomme, setMontreSomme] = useState(false);

  const ax = 60;
  const ay = 160;
  const cx = 320;
  const cy = 150;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <Fleche x1={ax} y1={ay} x2={bx} y2={by} teinte="#2563eb" nom="AB" />
        <Fleche x1={bx} y1={by} x2={cx} y2={cy} teinte="#15803d" nom="BC" />
        {montreSomme ? (
          <Fleche x1={ax} y1={ay} x2={cx} y2={cy} teinte="#b91c1c" nom="AC" epaisseur={3} />
        ) : null}
        <circle cx={ax} cy={ay} r="4.5" fill="#0f172a" />
        <circle cx={bx} cy={by} r="4.5" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4.5" fill="#0f172a" />
        <text x={ax - 14} y={ay + 6} fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 4} y={by - 10} fontSize="12" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 7} y={cy + 6} fontSize="12" fontWeight="700" fill="#0f172a">
          C
        </text>
      </svg>

      <Ctrl
        label="position horizontale de B"
        value={bx}
        min={30}
        max={350}
        step={2}
        onChange={setBx}
      />
      <Ctrl
        label="position verticale de B"
        value={by}
        min={20}
        max={190}
        step={2}
        onChange={setBy}
      />

      <button
        type="button"
        onClick={() => setMontreSomme((m) => !m)}
        className={montreSomme ? BTN_ON : BTN}
      >
        {montreSomme ? "Cacher la somme" : "Tracer le vecteur somme"}
      </button>

      <Verdict tone="ok">
        Où que tu places B, le vecteur somme reste le même : il va toujours de A à C. On va de A à
        B, puis de B à C, et au total on est allé de A à C. Le point intermédiaire disparaît.
      </Verdict>

      <Verdict tone="warn">
        Piège classique : la somme des vecteurs AB et CB ne se simplifie pas directement, car le
        point d'arrivée du premier n'est pas l'origine du second. Il faut d'abord écrire que CB est
        l'opposé de BC.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Usage courant : insérer un point pour faire apparaître des vecteurs connus. C'est ce qui
        rend la relation si puissante en démonstration.
      </p>
    </div>
  );
}

export function TranslationVecteur() {
  const [ux, setUx] = useState(120);
  const [uy, setUy] = useState(40);
  const [comparer, setComparer] = useState<"translation" | "symetrie">("translation");

  const forme: ReadonlyArray<readonly [number, number]> = [
    [60, 60],
    [120, 50],
    [130, 105],
    [70, 115],
  ];

  const image = forme.map((p) =>
    comparer === "translation"
      ? ([p[0] + ux, p[1] + uy] as const)
      : ([2 * 190 - p[0], p[1] + uy] as const),
  );

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        {comparer === "symetrie" ? (
          <line
            x1="190"
            y1="10"
            x2="190"
            y2="200"
            stroke="#b91c1c"
            strokeWidth="1.6"
            strokeDasharray="5 3"
          />
        ) : null}
        <polygon
          points={forme.map((p) => `${p[0]},${p[1]}`).join(" ")}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="2"
        />
        <polygon
          points={image.map((p) => `${p[0]},${p[1]}`).join(" ")}
          fill="#dcfce7"
          stroke="#15803d"
          strokeWidth="2"
        />
        {comparer === "translation"
          ? forme.map((p, i) => {
              const q = image[i] ?? p;
              return (
                <Fleche
                  key={i}
                  x1={p[0]}
                  y1={p[1]}
                  x2={q[0]}
                  y2={q[1]}
                  teinte="#94a3b8"
                  epaisseur={1.1}
                />
              );
            })
          : null}
        <text x="20" y="200" fontSize="10" fill="#1e3a8a">
          1
        </text>
        <text
          x={(forme[0] ?? [0, 0])[0] - 4}
          y={(forme[0] ?? [0, 0])[1] - 8}
          fontSize="10"
          fontWeight="700"
          fill="#1e3a8a"
        >
          1
        </text>
        <text
          x={(image[0] ?? [0, 0])[0] - 4}
          y={(image[0] ?? [0, 0])[1] - 8}
          fontSize="10"
          fontWeight="700"
          fill="#14532d"
        >
          1
        </text>
      </svg>

      <Ctrl
        label="composante horizontale du vecteur"
        value={ux}
        min={-80}
        max={200}
        step={2}
        onChange={setUx}
      />
      <Ctrl
        label="composante verticale du vecteur"
        value={uy}
        min={-40}
        max={80}
        step={2}
        onChange={setUy}
      />

      <Choice<"translation" | "symetrie">
        label="Transformation"
        value={comparer}
        onChange={setComparer}
        options={[
          { value: "translation", label: "translation" },
          { value: "symetrie", label: "symétrie orthogonale" },
        ]}
      />

      <Verdict tone="ok">
        {comparer === "translation"
          ? "Tous les points sont déplacés de la même façon : même direction, même sens, même longueur. Les flèches grises sont toutes identiques, et le sens de parcours des sommets est conservé."
          : "La symétrie orthogonale retourne la figure comme un miroir. Repère le sommet numéroté : il passe de l'autre côté, et le sens de parcours s'inverse."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        L'image de M par la translation de vecteur u est le point M tel que le vecteur MM égale u.
        Avec le vecteur nul, tous les points restent en place.
      </p>
    </div>
  );
}

export function TranslationConservation() {
  const [ux, setUx] = useState(130);
  const [uy, setUy] = useState(30);
  const [mesure, setMesure] = useState<"longueurs" | "angles" | "cercle">("longueurs");

  const ax = 60;
  const ay = 70;
  const bx = 120;
  const by = 140;
  const r = 34;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        {mesure === "cercle" ? (
          <g>
            <circle cx={ax + 40} cy="100" r={r} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
            <circle
              cx={ax + 40 + ux}
              cy={100 + uy}
              r={r}
              fill="#dcfce7"
              stroke="#15803d"
              strokeWidth="2"
            />
            <line
              x1={ax + 40}
              y1="100"
              x2={ax + 40 + r}
              y2="100"
              stroke="#1e3a8a"
              strokeWidth="1.6"
            />
            <line
              x1={ax + 40 + ux}
              y1={100 + uy}
              x2={ax + 40 + ux + r}
              y2={100 + uy}
              stroke="#14532d"
              strokeWidth="1.6"
            />
          </g>
        ) : (
          <g>
            <polygon
              points={`${ax},${ay} ${bx},${by} ${ax + 10},${by}`}
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="2"
            />
            <polygon
              points={`${ax + ux},${ay + uy} ${bx + ux},${by + uy} ${ax + 10 + ux},${by + uy}`}
              fill="#dcfce7"
              stroke="#15803d"
              strokeWidth="2"
            />
          </g>
        )}
      </svg>

      <Ctrl
        label="composante horizontale"
        value={ux}
        min={-40}
        max={200}
        step={2}
        onChange={setUx}
      />
      <Ctrl label="composante verticale" value={uy} min={-50} max={60} step={2} onChange={setUy} />

      <Choice<"longueurs" | "angles" | "cercle">
        label="Ce qu'on observe"
        value={mesure}
        onChange={setMesure}
        options={[
          { value: "longueurs", label: "longueurs" },
          { value: "angles", label: "angles" },
          { value: "cercle", label: "cercles" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat
          label={mesure === "cercle" ? "rayon de départ" : "mesure de départ"}
          value={
            mesure === "cercle"
              ? String(r)
              : mesure === "angles"
                ? "identique"
                : fr(Math.hypot(bx - ax, by - ay))
          }
        />
        <Stat
          label={mesure === "cercle" ? "rayon de l'image" : "mesure de l'image"}
          value={
            mesure === "cercle"
              ? String(r)
              : mesure === "angles"
                ? "identique"
                : fr(Math.hypot(bx - ax, by - ay))
          }
        />
      </div>

      <Verdict tone="ok">
        {mesure === "cercle"
          ? "L'image d'un cercle est un cercle de même rayon, dont le centre est l'image du centre. Seule la position change."
          : mesure === "angles"
            ? "Les mesures d'angles sont conservées, donc la figure image est superposable à la figure de départ."
            : "Les longueurs sont conservées point par point. C'est la propriété de base de toute isométrie."}
      </Verdict>

      <Verdict tone="warn">
        La translation conserve aussi l'alignement et le parallélisme. Mieux encore, une droite et
        son image sont parallèles entre elles, ce qui n'est pas le cas de la symétrie orthogonale.
      </Verdict>
    </div>
  );
}

export function TypesDeReperes() {
  const [angle, setAngle] = useState(90);
  const [uniteY, setUniteY] = useState(1);

  const orthogonal = Math.abs(angle - 90) < 3;
  const orthonorme = orthogonal && Math.abs(uniteY - 1) < 0.08;
  const nom = orthonorme ? "orthonormé" : orthogonal ? "orthogonal" : "quelconque";

  const ox = 90;
  const oy = 165;
  const r = (angle * Math.PI) / 180;
  const u = 34;

  const pts = Array.from({ length: 24 }, (_, k) => {
    const t = (k / 24) * 2 * Math.PI;
    const cx = Math.cos(t);
    const cy = Math.sin(t);
    const x = ox + cx * u * 2 + Math.cos(r) * cy * u * 2 * uniteY;
    const y = oy - Math.sin(r) * cy * u * 2 * uniteY;
    return `${x.toFixed(1)},${y.toFixed(1)}`;
  }).join(" ");

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <line x1={ox - 30} y1={oy} x2={ox + 200} y2={oy} stroke="#334155" strokeWidth="1.8" />
        <line
          x1={ox - Math.cos(r) * 30}
          y1={oy + Math.sin(r) * 30}
          x2={ox + Math.cos(r) * 160}
          y2={oy - Math.sin(r) * 160}
          stroke="#334155"
          strokeWidth="1.8"
        />
        <circle cx={ox} cy={oy} r="3.5" fill="#0f172a" />
        <text x={ox - 14} y={oy + 14} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>
        <circle cx={ox + u} cy={oy} r="4" fill="#2563eb" />
        <text x={ox + u - 3} y={oy + 16} fontSize="10" fontWeight="700" fill="#1e3a8a">
          I
        </text>
        <circle
          cx={ox + Math.cos(r) * u * uniteY}
          cy={oy - Math.sin(r) * u * uniteY}
          r="4"
          fill="#15803d"
        />
        <text
          x={ox + Math.cos(r) * u * uniteY - 14}
          y={oy - Math.sin(r) * u * uniteY}
          fontSize="10"
          fontWeight="700"
          fill="#14532d"
        >
          J
        </text>
        <polygon points={pts} fill="none" stroke="#b91c1c" strokeWidth="1.6" />
        {orthogonal ? (
          <rect
            x={ox}
            y={oy - 12}
            width="12"
            height="12"
            fill="none"
            stroke="#334155"
            strokeWidth="1"
          />
        ) : null}
        <text x="300" y="30" fontSize="13" fontWeight="700" fill="#0f172a">
          {nom}
        </text>
      </svg>

      <Ctrl
        label="angle entre les axes (degrés)"
        value={angle}
        min={30}
        max={150}
        step={1}
        onChange={setAngle}
      />
      <Ctrl
        label="unité de l'axe vertical"
        value={uniteY}
        min={0.4}
        max={2.2}
        step={0.1}
        onChange={setUniteY}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="axes perpendiculaires" value={orthogonal ? "oui" : "non"} />
        <Stat label="mêmes unités" value={Math.abs(uniteY - 1) < 0.08 ? "oui" : "non"} />
        <Stat label="type de repère" value={nom} />
      </div>

      <Verdict tone={orthonorme ? "ok" : "warn"}>
        {orthonorme
          ? "Axes perpendiculaires et unités égales : le repère est orthonormé, et le cercle rouge apparaît rond. C'est le seul cas où l'on peut lire correctement distances et angles."
          : orthogonal
            ? "Les axes sont perpendiculaires, donc le repère est orthogonal. Mais les unités diffèrent, et le cercle apparaît ovale."
            : "Les axes ne sont pas perpendiculaires : le repère est seulement quelconque, et la figure est déformée."}
      </Verdict>
    </div>
  );
}

export function CoordonneesPlan4() {
  const [x, setX] = useState(3);
  const [y, setY] = useState(2);

  const quart =
    x === 0 && y === 0
      ? "l'origine"
      : x === 0
        ? "l'axe des ordonnées"
        : y === 0
          ? "l'axe des abscisses"
          : x > 0 && y > 0
            ? "le quart en haut à droite"
            : x < 0 && y > 0
              ? "le quart en haut à gauche"
              : x < 0 && y < 0
                ? "le quart en bas à gauche"
                : "le quart en bas à droite";

  const px = (v: number) => 190 + v * 32;
  const py = (v: number) => 110 - v * 26;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <g stroke="#e2e8f0" strokeWidth="1">
          {Array.from({ length: 9 }, (_, i) => i - 4).map((i) => (
            <line key={`h${i}`} x1="30" y1={py(i)} x2="350" y2={py(i)} />
          ))}
          {Array.from({ length: 11 }, (_, i) => i - 5).map((i) => (
            <line key={`v${i}`} x1={px(i)} y1="15" x2={px(i)} y2="205" />
          ))}
        </g>
        <line x1="25" y1={py(0)} x2="355" y2={py(0)} stroke="#334155" strokeWidth="1.8" />
        <line x1={px(0)} y1="12" x2={px(0)} y2="208" stroke="#334155" strokeWidth="1.8" />
        <text x={px(0) - 12} y={py(0) + 14} fontSize="10" fill="#475569">
          O
        </text>
        <line
          x1={px(0)}
          y1={py(y)}
          x2={px(x)}
          y2={py(y)}
          stroke="#b91c1c"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <line
          x1={px(x)}
          y1={py(0)}
          x2={px(x)}
          y2={py(y)}
          stroke="#b91c1c"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <circle cx={px(x)} cy={py(y)} r="5.5" fill="#b91c1c" />
        <text x={px(x) + 8} y={py(y) - 7} fontSize="11" fontWeight="700" fill="#7f1d1d">
          M({x} ; {y})
        </text>
      </svg>

      <Ctrl label="abscisse x" value={x} min={-5} max={5} step={1} onChange={setX} />
      <Ctrl label="ordonnée y" value={y} min={-4} max={4} step={1} onChange={setY} />

      <Stat label="position" value={quart} />

      <Verdict tone="ok">
        On avance de {x} sur l'axe horizontal, puis on monte de {y}. L'abscisse se lit toujours en
        premier.
      </Verdict>

      <Verdict tone={x === 0 || y === 0 ? "warn" : "ok"}>
        {x === 0 || y === 0
          ? "Une coordonnée nulle place le point sur un axe, et non dans un quart. C'est le cas que les copies oublient le plus souvent."
          : `Les signes décident du quart : ${x > 0 ? "x positif, donc à droite" : "x négatif, donc à gauche"}, et ${y > 0 ? "y positif, donc en haut" : "y négatif, donc en bas"}.`}
      </Verdict>
    </div>
  );
}
