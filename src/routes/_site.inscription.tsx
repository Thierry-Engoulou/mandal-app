import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { useState, useEffect } from "react";
import { z } from "zod";
import { supabase } from "@/integrations/supabase/client";
import {
  GOOGLE_SIGNUP_CLASSE_KEY,
  GOOGLE_SIGNUP_FICHE_KEY,
  GOOGLE_SIGNUP_ROLE_KEY,
} from "@/lib/role-home";
import { ageDepuis } from "@/lib/appareil";
import { ChampTelephone } from "@/components/champ-telephone";
import { INDICATIF_DEFAUT, joindreTelephone, numeroValide } from "@/lib/indicatifs";
import { GoogleIcon } from "@/components/google-icon";
import { useAppMobile } from "@/lib/app-mobile";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { toast } from "sonner";
import { Eye, EyeOff, LoaderCircle } from "lucide-react";
import { cn } from "@/lib/utils";
import { GROUPES_CLASSES } from "@/lib/classes-inscription";

const signupSearchSchema = z.object({
  level: z.string().optional(),
});

export const Route = createFileRoute("/_site/inscription")({
  validateSearch: (search) => signupSearchSchema.parse(search),
  component: SignupPage,
  head: () =>
    enTetePage({
      titre: "Créer un compte",
      description: "Créez votre compte M'Andal et rejoignez la plateforme en quelques secondes.",
      chemin: "/inscription",
    }),
});

function SignupPage() {
  const navigate = useNavigate();
  const [nom, setNom] = useState("");
  const [prenom, setPrenom] = useState("");
  const [sexe, setSexe] = useState<"F" | "M" | "">("");
  const [dateNaissance, setDateNaissance] = useState("");
  const [identifier, setIdentifier] = useState("");
  const [telephone, setTelephone] = useState("");
  const [indicatif, setIndicatif] = useState(INDICATIF_DEFAUT);
  const [localite, setLocalite] = useState("");
  const [etablissementNom, setEtablissementNom] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  // Aucun choix par défaut : l'élève choisit lui-même son profil et sa classe.
  const [statut, setStatut] = useState<Statut | null>(null);
  const role = statut === null ? null : statut === "enseignant" ? "teacher" : "student";
  const scolarise = statut === "eleve" || statut === "etudiant";
  const [selectedClassId, setSelectedClassId] = useState("");
  const [dbClasses, setDbClasses] = useState<
    Array<{ id: string; nom: string; niveau?: string | null }>
  >([]);
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirm, setShowConfirm] = useState(false);
  const [loading, setLoading] = useState(false);
  const [googleLoading, setGoogleLoading] = useState(false);
  const appMobile = useAppMobile();
  const [created, setCreated] = useState(false);
  const [accepte, setAccepte] = useState(false);

  // Charger les classes depuis la base Supabase
  useEffect(() => {
    supabase
      .from("classes")
      .select("id, nom, niveau, filiere")
      .then(({ data }) => {
        if (data && data.length > 0) {
          setDbClasses(data);
        }
      });
  }, []);

  // Inscription avec Google : le rôle choisi est mémorisé le temps de l'aller-retour
  // chez Google, puis appliqué par /auth/callback.
  /** Profil et classe (pour un élève) sont obligatoires. */
  const choixIncomplet = () => {
    if (!nom.trim() || !prenom.trim()) return "Indique ton nom et ton prénom.";
    if (!sexe) return "Indique ton sexe.";
    if (!dateNaissance) return "Indique ta date de naissance.";
    const age = ageDepuis(dateNaissance);
    if (age === null || age < 5) return "Vérifie ta date de naissance.";
    if (!numeroValide(indicatif, telephone))
      return indicatif === "+237"
        ? "Indique un numéro camerounais valide : 9 chiffres, ex. 6XXXXXXXX."
        : "Indique un numéro de téléphone valide.";
    if (!localite.trim()) return "Indique ta ville ou ta localité.";
    if (!statut) return "Choisis ton statut : élève, étudiant, enseignant ou parent.";
    if (scolarise && !etablissementNom.trim()) return "Indique ton établissement.";
    if (scolarise && !selectedClassId) return "Choisis ta classe ou ton concours.";
    return null;
  };

  /** Fiche transmise à la base (table profils_prives). */
  const fiche = () => ({
    statut: statut ?? "",
    sexe,
    date_naissance: dateNaissance,
    telephone: joindreTelephone(indicatif, telephone),
    localite: localite.trim(),
    etablissement_nom: scolarise ? etablissementNom.trim() : "",
    nom: nom.trim(),
    prenom: prenom.trim(),
  });

  const handleGoogleSignup = async () => {
    const manque = choixIncomplet();
    if (manque) {
      toast.error(manque);
      return;
    }
    if (!accepte) {
      toast.error("Coche la case pour accepter les conditions d'utilisation.");
      return;
    }
    setGoogleLoading(true);
    try {
      localStorage.setItem(GOOGLE_SIGNUP_ROLE_KEY, role ?? "student");
      if (scolarise) localStorage.setItem(GOOGLE_SIGNUP_CLASSE_KEY, selectedClassId);
      localStorage.setItem(GOOGLE_SIGNUP_FICHE_KEY, JSON.stringify(fiche()));
    } catch {
      // stockage indisponible : le compte sera créé en élève
    }
    const { error } = await supabase.auth.signInWithOAuth({
      provider: "google",
      options: { redirectTo: `${window.location.origin}/auth/callback` },
    });
    if (error) {
      setGoogleLoading(false);
      toast.error(error.message);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    const manque = choixIncomplet();
    if (manque) {
      toast.error(manque);
      return;
    }
    if (!accepte) {
      toast.error("Coche la case pour accepter les conditions d'utilisation.");
      return;
    }
    if (password !== confirmPassword) {
      toast.error("Les mots de passe ne correspondent pas.");
      return;
    }
    if (password.length < 8) {
      toast.error("Le mot de passe doit contenir au moins 8 caractères.");
      return;
    }

    const value = identifier.trim();
    const isEmail = value.includes("@");
    if (!isEmail) {
      toast.error("Merci d'utiliser une adresse e-mail pour créer votre compte.");
      return;
    }

    setLoading(true);
    const { data, error } = await supabase.auth.signUp({
      email: value,
      password,
      options: {
        data: {
          full_name: `${prenom.trim()} ${nom.trim()}`,
          role: role ?? "student",
          classe_id: scolarise ? selectedClassId : undefined,
          ...fiche(),
        },
        emailRedirectTo: `${window.location.origin}/auth/callback`,
      },
    });

    if (error) {
      setLoading(false);
      toast.error(error.message);
      return;
    }

    // Le profil (rôle limité à élève/enseignant) et l'inscription dans la classe
    // choisie sont créés côté base par le trigger handle_new_user.

    setLoading(false);
    toast.success("Compte créé avec succès ! Vos cours sont prêts.");

    if (data.session) {
      navigate({ to: role === "teacher" ? "/enseignant" : "/etudiant/cours" });
      return;
    }
    setCreated(true);
  };

  return (
    <div className="flex items-center justify-center bg-white px-4 py-12">
      <div className="w-full max-w-[500px]">
        <div className="rounded-2xl border border-border bg-white p-6 shadow-sm sm:p-8">
          <div className="mb-6 flex flex-col items-center text-center">
            <h1 className="font-display text-2xl font-bold text-navy">Créer un compte M'ANDAL</h1>
            <p className="mt-2 text-sm text-muted-foreground">
              Gratuit, pour les élèves, les étudiants, les enseignants et les parents. Les champs
              marqués <span className="text-destructive">*</span> sont obligatoires.
            </p>
          </div>

          {created ? (
            <div className="rounded-xl bg-success/10 p-6 text-center">
              <h2 className="font-display text-lg font-semibold text-success">
                Compte créé avec succès !
              </h2>
              <p className="mt-2 text-sm text-muted-foreground">
                Un e-mail de confirmation a été envoyé à <strong>{identifier}</strong>. Activez
                votre compte puis connectez-vous pour retrouver l'intégralité des cours de votre
                classe.
              </p>
              <Button asChild className="mt-6 w-full rounded-xl">
                <Link to="/auth">Se connecter</Link>
              </Button>
            </div>
          ) : (
            <form onSubmit={handleSubmit} className="space-y-4">
              <div className="grid gap-4 sm:grid-cols-2">
                <Champ
                  id="nom"
                  label="Nom"
                  value={nom}
                  onChange={setNom}
                  placeholder="Ex. : Ngo Mbappe"
                  autoComplete="family-name"
                />
                <Champ
                  id="prenom"
                  label="Prénom"
                  value={prenom}
                  onChange={setPrenom}
                  placeholder="Ex. : Awa"
                  autoComplete="given-name"
                />
              </div>

              <div className="grid gap-4 sm:grid-cols-2">
                <div className="space-y-2">
                  <Label>
                    Sexe <span className="text-destructive">*</span>
                  </Label>
                  <div className="grid grid-cols-2 gap-2">
                    {(
                      [
                        ["F", "Féminin"],
                        ["M", "Masculin"],
                      ] as const
                    ).map(([v, l]) => (
                      <Choix key={v} actif={sexe === v} onClick={() => setSexe(v)}>
                        {l}
                      </Choix>
                    ))}
                  </div>
                </div>
                <div className="space-y-2">
                  <Label htmlFor="dateNaissance">
                    Date de naissance <span className="text-destructive">*</span>
                  </Label>
                  <Input
                    id="dateNaissance"
                    type="date"
                    value={dateNaissance}
                    onChange={(e) => setDateNaissance(e.target.value)}
                    max={new Date().toISOString().slice(0, 10)}
                    required
                    autoComplete="bday"
                    className="rounded-xl"
                  />
                </div>
              </div>

              <Champ
                id="identifier"
                label="Adresse e-mail"
                type="email"
                value={identifier}
                onChange={setIdentifier}
                placeholder="email@exemple.com"
                autoComplete="email"
              />

              <div className="grid gap-4">
                <div className="space-y-2">
                  <Label htmlFor="telephone">
                    Téléphone <span className="text-destructive">*</span>
                  </Label>
                  <ChampTelephone
                    id="telephone"
                    indicatif={indicatif}
                    numero={telephone}
                    onIndicatif={setIndicatif}
                    onNumero={setTelephone}
                  />
                </div>
                <Champ
                  id="localite"
                  label="Ville ou localité"
                  value={localite}
                  onChange={setLocalite}
                  placeholder="Ex. : Méri, Ngambè, Douala"
                  autoComplete="address-level2"
                />
              </div>

              <div className="space-y-2">
                <Label htmlFor="password">Mot de passe</Label>
                <div className="relative">
                  <Input
                    id="password"
                    type={showPassword ? "text" : "password"}
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    required
                    placeholder="••••••••"
                    className="rounded-xl pr-10"
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword((v) => !v)}
                    className="absolute inset-y-0 right-0 flex items-center px-3 text-muted-foreground hover:text-foreground"
                    aria-label={
                      showPassword ? "Masquer le mot de passe" : "Afficher le mot de passe"
                    }
                  >
                    {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                  </button>
                </div>
              </div>

              <div className="space-y-2">
                <Label htmlFor="confirmPassword">Confirmer le mot de passe</Label>
                <div className="relative">
                  <Input
                    id="confirmPassword"
                    type={showConfirm ? "text" : "password"}
                    value={confirmPassword}
                    onChange={(e) => setConfirmPassword(e.target.value)}
                    required
                    placeholder="••••••••"
                    className="rounded-xl pr-10"
                  />
                  <button
                    type="button"
                    onClick={() => setShowConfirm((v) => !v)}
                    className="absolute inset-y-0 right-0 flex items-center px-3 text-muted-foreground hover:text-foreground"
                    aria-label={
                      showConfirm ? "Masquer le mot de passe" : "Afficher le mot de passe"
                    }
                  >
                    {showConfirm ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                  </button>
                </div>
              </div>

              <div className="space-y-2">
                <Label>
                  Je suis <span className="text-destructive">*</span>
                </Label>
                <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
                  {STATUTS.map(([v, l]) => (
                    <Choix key={v} actif={statut === v} onClick={() => setStatut(v)}>
                      {l}
                    </Choix>
                  ))}
                </div>
                {statut === "enseignant" ? (
                  <p className="text-xs text-muted-foreground">
                    Les comptes enseignants sont validés par l'équipe M'ANDAL avant de pouvoir
                    publier.
                  </p>
                ) : null}
              </div>

              {scolarise ? (
                <Champ
                  id="etablissement"
                  label="Établissement fréquenté"
                  value={etablissementNom}
                  onChange={setEtablissementNom}
                  placeholder="Ex. : Lycée bilingue de Ngambè"
                  autoComplete="organization"
                />
              ) : null}

              {/* Sélecteur de Classe / Niveau pour l'élève */}
              {scolarise && (
                <div className="space-y-2">
                  <Label htmlFor="classeSelect">
                    Classe ou concours <span className="text-destructive">*</span>
                  </Label>
                  <select
                    id="classeSelect"
                    value={selectedClassId}
                    onChange={(e) => setSelectedClassId(e.target.value)}
                    required
                    className="w-full rounded-xl border border-border bg-white px-3 py-2.5 text-sm text-foreground focus:outline-none focus:ring-2 focus:ring-primary"
                  >
                    <option value="" disabled>
                      Choisis ta classe ou ton concours
                    </option>
                    {GROUPES_CLASSES.map((g) => (
                      <optgroup key={g.groupe} label={g.groupe}>
                        {g.options.map((o) => (
                          <option key={o.valeur} value={o.valeur}>
                            {o.libelle}
                          </option>
                        ))}
                      </optgroup>
                    ))}
                    {dbClasses.length > 0 && (
                      <optgroup label="Classes de l'établissement">
                        {dbClasses.map((c) => (
                          <option key={c.id} value={c.id}>
                            {c.nom} {c.niveau ? `(${c.niveau})` : ""}
                          </option>
                        ))}
                      </optgroup>
                    )}
                  </select>
                </div>
              )}

              <label className="flex items-start gap-2 text-xs text-muted-foreground">
                <input
                  type="checkbox"
                  checked={accepte}
                  onChange={(e) => setAccepte(e.target.checked)}
                  className="mt-0.5 size-4 shrink-0 accent-primary"
                  required
                />
                <span>
                  J'accepte les{" "}
                  <Link
                    to="/conditions-utilisation"
                    target="_blank"
                    className="text-primary underline"
                  >
                    conditions d'utilisation
                  </Link>{" "}
                  et j'ai lu la{" "}
                  <Link to="/confidentialite" target="_blank" className="text-primary underline">
                    politique de confidentialité
                  </Link>
                  . Si j'ai moins de 15 ans, un parent est d'accord.
                </span>
              </label>

              <Button
                type="submit"
                className="w-full rounded-xl py-5 text-base font-semibold"
                disabled={loading || googleLoading}
              >
                {loading ? "Création en cours…" : "Créer mon compte & Accéder aux cours"}
              </Button>

              {appMobile ? null : (
                <>
                  <div className="flex items-center gap-3 text-xs text-muted-foreground">
                    <span className="h-px flex-1 bg-border" /> ou{" "}
                    <span className="h-px flex-1 bg-border" />
                  </div>

                  <Button
                    type="button"
                    variant="outline"
                    onClick={handleGoogleSignup}
                    disabled={loading || googleLoading}
                    className="flex h-12 w-full items-center justify-center gap-2 rounded-xl font-semibold"
                  >
                    {googleLoading ? (
                      <LoaderCircle className="size-5 animate-spin text-primary" />
                    ) : (
                      <GoogleIcon />
                    )}
                    {role === "teacher"
                      ? "S'inscrire avec Google comme enseignant"
                      : "S'inscrire avec Google"}
                  </Button>
                </>
              )}

              <p className="text-center text-sm text-muted-foreground">
                Déjà un compte ?{" "}
                <Link to="/auth" className="font-medium text-primary hover:underline">
                  Se connecter
                </Link>
              </p>
            </form>
          )}
        </div>
      </div>
    </div>
  );
}

type Statut = "eleve" | "etudiant" | "enseignant" | "parent";

const STATUTS: [Statut, string][] = [
  ["eleve", "Élève"],
  ["etudiant", "Étudiant"],
  ["enseignant", "Enseignant"],
  ["parent", "Parent"],
];

function Choix({
  actif,
  onClick,
  children,
}: {
  actif: boolean;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-pressed={actif}
      className={cn(
        "flex items-center justify-center rounded-xl border px-3 py-2.5 text-sm font-medium transition-colors",
        actif
          ? "border-primary bg-primary/10 font-bold text-primary"
          : "border-border bg-card text-muted-foreground hover:bg-secondary",
      )}
    >
      {children}
    </button>
  );
}

function Champ({
  id,
  label,
  value,
  onChange,
  placeholder,
  type = "text",
  autoComplete,
}: {
  id: string;
  label: string;
  value: string;
  onChange: (v: string) => void;
  placeholder: string;
  type?: string;
  autoComplete?: string;
}) {
  return (
    <div className="space-y-2">
      <Label htmlFor={id}>
        {label} <span className="text-destructive">*</span>
      </Label>
      <Input
        id={id}
        type={type}
        value={value}
        onChange={(e) => onChange(e.target.value)}
        required
        placeholder={placeholder}
        autoComplete={autoComplete}
        className="rounded-xl"
      />
    </div>
  );
}
