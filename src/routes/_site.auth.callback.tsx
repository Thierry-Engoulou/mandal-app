import { createFileRoute, useNavigate } from "@tanstack/react-router";
import { useEffect, useState, useRef } from "react";
import type { Session } from "@supabase/supabase-js";
import { TriangleAlert } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import {
  GOOGLE_SIGNUP_CLASSE_KEY,
  GOOGLE_SIGNUP_FICHE_KEY,
  GOOGLE_SIGNUP_ROLE_KEY,
  homeForRole,
} from "@/lib/role-home";

export const Route = createFileRoute("/_site/auth/callback")({
  ssr: false,
  component: AuthCallback,
});

function AuthCallback() {
  const navigate = useNavigate();
  const [errorMsg, setErrorMsg] = useState<string | null>(null);
  const [statusText, setStatusText] = useState("Authentification Google en cours…");
  const processedRef = useRef(false);

  useEffect(() => {
    let isMounted = true;

    async function handleAuth() {
      if (processedRef.current) return;

      try {
        setStatusText("Vérification des accès Google…");

        // 1. Vérifier si un code PKCE est présent dans l'URL (?code=...)
        const searchParams = new URLSearchParams(window.location.search);
        const code = searchParams.get("code");
        const error = searchParams.get("error");
        const errorDescription = searchParams.get("error_description");

        if (error) {
          throw new Error(errorDescription || error);
        }

        if (code) {
          setStatusText("Validation de votre jeton sécurisé…");
          const { data, error: exchangeError } = await supabase.auth.exchangeCodeForSession(code);

          if (!exchangeError && data?.session) {
            processedRef.current = true;
            await syncProfileAndRedirect(data.session);
            return;
          }
          // Si exchangeCodeForSession a échoué (ex: déjà consommé par auto-détection Supabase),
          // on continue vers la vérification de session existante
          console.warn("exchangeCodeForSession notice:", exchangeError?.message);
        }

        // 2. Vérifier si des tokens sont dans le hash (#access_token=...)
        const hash = window.location.hash.startsWith("#")
          ? window.location.hash.substring(1)
          : window.location.hash;
        if (hash) {
          const hashParams = new URLSearchParams(hash);
          const accessToken = hashParams.get("access_token");
          const refreshToken = hashParams.get("refresh_token");

          if (accessToken && refreshToken) {
            setStatusText("Initialisation de la session…");
            const { data: sessionData, error: setSessionErr } = await supabase.auth.setSession({
              access_token: accessToken,
              refresh_token: refreshToken,
            });

            if (!setSessionErr && sessionData?.session) {
              processedRef.current = true;
              await syncProfileAndRedirect(sessionData.session);
              return;
            }
          }
        }

        // 3. Vérifier si une session Supabase active est déjà présente
        const {
          data: { session },
        } = await supabase.auth.getSession();
        if (session) {
          processedRef.current = true;
          await syncProfileAndRedirect(session);
          return;
        }

        // 4. Écouter l'événement auth state change pendant 4 secondes max
        const {
          data: { subscription },
        } = supabase.auth.onAuthStateChange(async (event, currentSession) => {
          if (currentSession && !processedRef.current) {
            processedRef.current = true;
            subscription.unsubscribe();
            await syncProfileAndRedirect(currentSession);
          }
        });

        // 5. Fallback après 3.5 secondes
        setTimeout(async () => {
          if (!isMounted || processedRef.current) return;
          const {
            data: { session: fallbackSession },
          } = await supabase.auth.getSession();
          if (fallbackSession) {
            processedRef.current = true;
            await syncProfileAndRedirect(fallbackSession);
          } else {
            console.warn("No active OAuth session found, redirecting to /auth");
            navigate({ to: "/auth", replace: true });
          }
        }, 3500);
      } catch (err) {
        console.error("Auth callback error:", err);
        if (isMounted) {
          setErrorMsg(
            (err instanceof Error && err.message) || "Impossible de finaliser la connexion Google.",
          );
        }
      }
    }

    async function syncProfileAndRedirect(session: Session | null) {
      if (!session?.user) {
        navigate({ to: "/auth", replace: true });
        return;
      }

      setStatusText("Préparation de votre espace personnel…");
      const user = session.user;
      const meta = user.user_metadata || {};

      try {
        // Vérifier le profil existant
        const { data: existingProfile } = await supabase
          .from("profiles")
          .select("id, role, full_name, niveau")
          .eq("id", user.id)
          .maybeSingle();

        let role = existingProfile?.role || "student";

        if (!existingProfile) {
          const fullName =
            meta["full_name"] || meta["name"] || user.email?.split("@")[0] || "Étudiant";
          const givenName = meta["given_name"] || meta["first_name"] || null;
          const familyName = meta["family_name"] || meta["last_name"] || null;
          const avatar = meta["avatar_url"] || meta["picture"] || null;

          // Upsert sécurisé avec les champs par défaut
          await supabase.from("profiles").upsert(
            {
              id: user.id,
              role: "student",
              full_name: fullName,
              nom: familyName,
              prenom: givenName,
              avatar_url: avatar,
              niveau: "Terminale",
              statut_validation: "approuve",
              xp_total: 0,
            },
            { onConflict: "id" },
          );
        }

        // Inscription « enseignant » via Google : convertit le profil élève tout neuf.
        let wantedRole: string | null = null;
        let wantedClasse: string | null = null;
        let fiche: Record<string, string> | null = null;
        try {
          wantedRole = localStorage.getItem(GOOGLE_SIGNUP_ROLE_KEY);
          wantedClasse = localStorage.getItem(GOOGLE_SIGNUP_CLASSE_KEY);
          const brut = localStorage.getItem(GOOGLE_SIGNUP_FICHE_KEY);
          fiche = brut ? (JSON.parse(brut) as Record<string, string>) : null;
          localStorage.removeItem(GOOGLE_SIGNUP_ROLE_KEY);
          localStorage.removeItem(GOOGLE_SIGNUP_CLASSE_KEY);
          localStorage.removeItem(GOOGLE_SIGNUP_FICHE_KEY);
        } catch {
          // stockage indisponible (navigation privée) : on garde le rôle actuel
        }
        if (wantedRole === "teacher" && role === "student") {
          const { error: roleError } = await supabase.rpc("devenir_enseignant");
          if (roleError) {
            setErrorMsg(roleError.message);
            return;
          }
          role = "teacher";
        }
        // Classe ou concours choisi à l'inscription (élève) : gardé dans le compte.
        if (wantedClasse && role === "student") {
          await supabase.auth.updateUser({ data: { classe_id: wantedClasse } });
        }

        // Fiche saisie sur la page d'inscription (sexe, naissance, téléphone, localité…).
        if (fiche) await enregistrerFiche(user.id, fiche);

        navigate({ to: homeForRole(role), replace: true });
      } catch (e) {
        console.error("Profile sync exception:", e);
        // Même en cas d'erreur de profil, on dirige vers l'espace étudiant
        navigate({ to: "/etudiant", replace: true });
      }
    }

    handleAuth();

    return () => {
      isMounted = false;
    };
  }, [navigate]);

  return (
    <div className="flex min-h-[60vh] items-center justify-center bg-white px-4">
      <div className="w-full max-w-sm rounded-2xl border border-border bg-white p-8 text-center shadow-sm">
        {errorMsg ? (
          <div>
            <div className="mx-auto flex size-12 items-center justify-center rounded-2xl bg-destructive/10 text-destructive">
              <TriangleAlert className="size-6" aria-hidden="true" />
            </div>
            <h2 className="mt-4 font-display text-lg font-bold text-navy">Connexion interrompue</h2>
            <p className="mt-2 text-xs text-destructive leading-relaxed">{errorMsg}</p>
            <button
              onClick={() => navigate({ to: "/auth", replace: true })}
              className="mt-6 w-full rounded-xl bg-primary py-3 text-xs font-bold text-white transition hover:bg-primary/90"
            >
              Retour à la page de connexion
            </button>
          </div>
        ) : (
          <div>
            <div className="mx-auto size-12 animate-spin rounded-full border-3 border-primary border-t-transparent" />
            <h2 className="mt-5 font-display text-lg font-bold text-navy">Connexion avec Google</h2>
            <p className="mt-2 text-xs text-muted-foreground">{statusText}</p>
          </div>
        )}
      </div>
    </div>
  );
}

/** Enregistre la fiche privée et le nom saisi ; une erreur ne bloque pas la connexion. */
async function enregistrerFiche(userId: string, f: Record<string, string>) {
  const vide = (v: string | undefined) => (v && v.trim() ? v.trim() : null);
  // Copie de secours dans le compte : rien n'est perdu si la table manque.
  await supabase.auth.updateUser({
    data: {
      statut: vide(f["statut"]),
      sexe: vide(f["sexe"]),
      date_naissance: vide(f["date_naissance"]),
      telephone: vide(f["telephone"]),
      localite: vide(f["localite"]),
      etablissement_nom: vide(f["etablissement_nom"]),
    },
  });
  const { error } = await supabase.from("profils_prives").upsert(
    {
      id: userId,
      statut: vide(f["statut"]),
      sexe: vide(f["sexe"]),
      date_naissance: vide(f["date_naissance"]),
      telephone: vide(f["telephone"]),
      localite: vide(f["localite"]),
      etablissement_nom: vide(f["etablissement_nom"]),
    },
    { onConflict: "id" },
  );
  if (error) console.warn("[Inscription] fiche non enregistrée :", error.message);
  const nom = vide(f["nom"]);
  const prenom = vide(f["prenom"]);
  if (nom && prenom) {
    await supabase
      .from("profiles")
      .update({ nom, prenom, full_name: `${prenom} ${nom}` })
      .eq("id", userId);
  }
}
