import { useRef, useState } from "react";

/** Protection légère des formulaires publics contre les robots :
 *  - un champ piège, invisible pour les personnes, que les robots remplissent ;
 *  - un délai minimal entre l'affichage du formulaire et l'envoi.
 *  Les limites d'envoi côté base (migration 20261204090000) complètent le dispositif. */
export function useAntiRobot(delaiMinimalMs = 3000) {
  const [piege, setPiege] = useState("");
  const affiche = useRef(Date.now());

  const champPiege = (
    <div aria-hidden="true" className="absolute -left-[9999px] h-px w-px overflow-hidden">
      <label>
        Ne pas remplir
        <input
          type="text"
          name="site_web"
          tabIndex={-1}
          autoComplete="off"
          value={piege}
          onChange={(e) => setPiege(e.target.value)}
        />
      </label>
    </div>
  );

  /** Vrai si l'envoi ressemble à celui d'un robot. */
  const estRobot = () => piege !== "" || Date.now() - affiche.current < delaiMinimalMs;

  return { champPiege, estRobot };
}
