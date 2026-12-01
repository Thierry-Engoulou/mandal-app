import { Link } from "@tanstack/react-router";
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
} from "@/components/ui/dialog";
import { Button } from "@/components/ui/button";

interface AuthRequiredModalProps {
  isOpen: boolean;
  onClose: () => void;
  title?: string;
  category?: "education" | "citoyennete" | "culture";
  levelId?: string;
}

const VOLET: Record<NonNullable<AuthRequiredModalProps["category"]>, string> = {
  education: "Volet Éducation",
  citoyennete: "Volet Citoyenneté",
  culture: "Volet Culture",
};

export function AuthRequiredModal({
  isOpen,
  onClose,
  title = "ce contenu pédagogique",
  category = "education",
  levelId,
}: AuthRequiredModalProps) {
  return (
    <Dialog open={isOpen} onOpenChange={(open) => !open && onClose()}>
      <DialogContent className="max-w-md rounded-2xl bg-white p-6 sm:p-8">
        <DialogHeader className="text-center sm:text-center">
          <p className="text-xs font-bold uppercase tracking-wider text-primary">
            {VOLET[category]}
          </p>
          <DialogTitle className="mt-2 font-display text-xl font-bold text-navy sm:text-2xl">
            Inscription requise pour ouvrir ce contenu
          </DialogTitle>
          <DialogDescription className="mt-2 text-sm leading-relaxed text-muted-foreground">
            Pour accéder à <strong className="text-foreground">« {title} »</strong>, aux leçons
            complètes, aux simulations et aux quiz, crée ton compte gratuit ou connecte-toi.
          </DialogDescription>
        </DialogHeader>

        <div className="mt-6 flex flex-col gap-3">
          <Button asChild className="w-full rounded-xl py-5 font-semibold">
            <Link to="/inscription" search={levelId ? { level: levelId } : {}} onClick={onClose}>
              Créer mon compte (gratuit)
            </Link>
          </Button>
          <Button asChild variant="outline" className="w-full rounded-xl py-5 font-semibold">
            <Link to="/auth" onClick={onClose}>
              J'ai déjà un compte : se connecter
            </Link>
          </Button>
        </div>
      </DialogContent>
    </Dialog>
  );
}
