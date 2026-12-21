import { useEffect, useState } from "react";
import type { RealtimeChannel } from "@supabase/supabase-js";
import { supabase } from "@/integrations/supabase/client";
import { compterVisites, identifiantVisiteur } from "@/lib/site-analytics";
import { enregistrerConnexion } from "@/lib/inscrits.functions";

/**
 * Personnes en ligne en temps réel (Supabase Realtime « presence »).
 * Chaque navigateur ouvert sur le site rejoint le même canal avec un identifiant
 * anonyme et indique seulement s'il est connecté à un compte. Rien n'est écrit
 * en base : le décompte disparaît dès que la page est fermée.
 */
const CANAL = "mandal-en-ligne";

export type EnLigne = { total: number; connectes: number; visiteurs: number };

let canal: RealtimeChannel | null = null;
let etat = { connecte: false };
const abonnes = new Set<(e: EnLigne) => void>();
let dernier: EnLigne = { total: 0, connectes: 0, visiteurs: 0 };

function cleAnonyme(): string {
  if (compterVisites()) return identifiantVisiteur();
  // Comptage refusé par la personne : identifiant propre à cet onglet, jamais gardé.
  return `onglet-${Math.random().toString(36).slice(2)}`;
}

function calculer(): EnLigne {
  if (!canal) return dernier;
  const presences = canal.presenceState<{ connecte?: boolean }>();
  let connectes = 0;
  const cles = Object.keys(presences);
  for (const cle of cles) {
    if (presences[cle]?.some((p) => p.connecte)) connectes += 1;
  }
  return { total: cles.length, connectes, visiteurs: cles.length - connectes };
}

function rejoindre() {
  if (canal || typeof window === "undefined") return;
  canal = supabase.channel(CANAL, { config: { presence: { key: cleAnonyme() } } });
  canal
    .on("presence", { event: "sync" }, () => {
      dernier = calculer();
      for (const f of abonnes) f(dernier);
    })
    .subscribe((statut) => {
      if (statut === "SUBSCRIBED") void canal?.track(etat);
    });
}

function signalerConnecte(connecte: boolean) {
  if (etat.connecte === connecte) return;
  etat = { connecte };
  if (canal) void canal.track(etat);
}

/** Une fois par session de navigation et par compte : ville et appareil de connexion. */
function noterConnexion(userId: string) {
  const cle = `mandal_connexion_${userId}`;
  try {
    if (sessionStorage.getItem(cle)) return;
    sessionStorage.setItem(cle, "1");
  } catch {
    // stockage indisponible : on note quand même
  }
  enregistrerConnexion().catch((e: unknown) =>
    console.debug("[Connexion] non enregistrée :", e instanceof Error ? e.message : e),
  );
}

/** À placer une seule fois, à la racine du site. */
export function useSuiviPresence() {
  useEffect(() => {
    rejoindre();
    void supabase.auth.getSession().then(({ data }) => {
      const id = data.session?.user.id;
      signalerConnecte(Boolean(id));
      if (id) noterConnexion(id);
    });
    const { data } = supabase.auth.onAuthStateChange((_evt, session) => {
      signalerConnecte(Boolean(session));
      if (session) noterConnexion(session.user.id);
    });
    return () => data.subscription.unsubscribe();
  }, []);
}

/** Nombre de personnes en ligne, mis à jour en direct (tableau de bord). */
export function usePersonnesEnLigne(): EnLigne {
  const [valeur, setValeur] = useState<EnLigne>(dernier);
  useEffect(() => {
    rejoindre();
    abonnes.add(setValeur);
    setValeur(calculer());
    return () => {
      abonnes.delete(setValeur);
    };
  }, []);
  return valeur;
}
