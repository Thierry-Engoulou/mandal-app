// Guide de Mandal IA pour les visiteurs : un bouton toujours visible sur le site
// public ouvre une petite fenêtre qui répond aux questions pratiques (« comment
// accéder aux cours ? »…) avec les liens vers les bonnes pages. Les réponses
// viennent du guide du site : elles sont immédiates et ne consomment pas d'IA.
import { useEffect, useRef, useState } from "react";
import { Bot, Send, X } from "lucide-react";
import { MathText } from "@/components/math-text";
import { GUIDE_SITE, OUVRIR_GUIDE, chercherGuide, type EntreeGuide } from "@/lib/guide-site";
import { supabase } from "@/integrations/supabase/client";

type Bulle = { de: "visiteur" | "guide"; texte: string };

const ACCUEIL =
  "Bonjour ! Je suis **Mandal IA**. Je t'aide à trouver ton chemin sur M'ANDAL. Choisis une question ou écris la tienne.";

const SANS_REPONSE =
  "Je n'ai pas encore de réponse toute prête à cette question. Tu peux :\n- regarder les [Questions fréquentes](/faq) ;\n- écrire à l'équipe depuis la page [Contact](/contact) ;\n- pour une question de cours ou d'exercice, [créer ton compte](/inscription) puis la poser à [Mandal IA](/etudiant/mandal-ia).";

const QUESTIONS_RAPIDES = GUIDE_SITE.slice(0, 8);

function repondre(trouves: EntreeGuide[]): string {
  if (trouves.length === 0) return SANS_REPONSE;
  return trouves.map((e) => `**${e.question}**\n${e.reponse}`).join("\n\n");
}

/** Garde la question dans le journal de l'équipe (avec le compte si la personne est
 *  connectée) : les questions sans réponse montrent ce qu'il faut ajouter au guide. */
function journaliser(question: string, trouves: EntreeGuide[]) {
  void supabase
    .from("journal_questions")
    .insert({
      source: "guide",
      question: question.slice(0, 300),
      reponses_guide: trouves.length ? trouves.map((e) => e.id).join(",") : null,
      dans_charte: trouves.length ? true : null,
      page: window.location.pathname.slice(0, 300),
    })
    .then(({ error }) => {
      if (error) console.warn("[Guide] question non enregistrée :", error.message);
    });
}

export function GuideAccueil() {
  const [ouvert, setOuvert] = useState(false);
  const [bulles, setBulles] = useState<Bulle[]>([]);
  const [saisie, setSaisie] = useState("");
  const basRef = useRef<HTMLDivElement>(null);

  const poser = (question: string) => {
    const q = question.trim();
    if (!q) return;
    const trouves = chercherGuide(q, 2);
    journaliser(q, trouves);
    setBulles((b) => [
      ...b,
      { de: "visiteur", texte: q },
      { de: "guide", texte: repondre(trouves) },
    ]);
    setSaisie("");
  };

  useEffect(() => {
    const ecouter = (e: Event) => {
      setOuvert(true);
      const question = (e as CustomEvent<string | undefined>).detail;
      if (question) poser(question);
    };
    window.addEventListener(OUVRIR_GUIDE, ecouter);
    return () => window.removeEventListener(OUVRIR_GUIDE, ecouter);
  }, []);

  useEffect(() => {
    basRef.current?.scrollIntoView({ block: "end" });
  }, [bulles, ouvert]);

  if (!ouvert) {
    return (
      <button
        type="button"
        onClick={() => setOuvert(true)}
        className="fixed bottom-4 right-4 z-50 flex items-center gap-2 rounded-full bg-primary px-4 py-3 text-sm font-semibold text-white shadow-lg transition hover:bg-primary/90 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring"
      >
        <Bot className="size-5" aria-hidden="true" />
        Besoin d'aide ?
      </button>
    );
  }

  return (
    <section
      aria-label="Mandal IA, guide du site"
      className="fixed inset-x-2 bottom-2 z-50 flex max-h-[80vh] flex-col overflow-hidden rounded-2xl border border-border bg-card shadow-2xl sm:inset-x-auto sm:right-4 sm:bottom-4 sm:w-[24rem]"
    >
      <header className="flex items-center gap-2 bg-primary px-4 py-3 text-white">
        <Bot className="size-5" aria-hidden="true" />
        <p className="flex-1 font-semibold">Mandal IA · Guide du site</p>
        <button
          type="button"
          onClick={() => setOuvert(false)}
          aria-label="Fermer le guide"
          className="rounded-full p-1 hover:bg-white/15"
        >
          <X className="size-5" aria-hidden="true" />
        </button>
      </header>

      <div className="flex-1 space-y-3 overflow-y-auto p-4 text-sm">
        <div className="rounded-2xl bg-secondary/60 p-3">
          <MathText text={ACCUEIL} />
        </div>
        <div className="flex flex-wrap gap-2">
          {QUESTIONS_RAPIDES.map((e) => (
            <button
              key={e.id}
              type="button"
              onClick={() => poser(e.question)}
              className="rounded-full border border-primary/40 px-3 py-1 text-left text-xs font-medium text-primary hover:bg-primary/10"
            >
              {e.question}
            </button>
          ))}
        </div>
        {bulles.map((b, i) =>
          b.de === "visiteur" ? (
            <p key={i} className="ml-8 rounded-2xl bg-primary px-3 py-2 text-white">
              {b.texte}
            </p>
          ) : (
            <div key={i} className="mr-4 rounded-2xl bg-secondary/60 p-3">
              <MathText text={b.texte} />
            </div>
          ),
        )}
        <div ref={basRef} />
      </div>

      <form
        className="flex items-end gap-2 border-t border-border p-3"
        onSubmit={(e) => {
          e.preventDefault();
          poser(saisie);
        }}
      >
        <label htmlFor="guide-question" className="sr-only">
          Ta question
        </label>
        <input
          id="guide-question"
          value={saisie}
          onChange={(e) => setSaisie(e.target.value)}
          maxLength={300}
          placeholder="Ex. : comment avoir accès aux cours ?"
          className="min-w-0 flex-1 rounded-xl border border-input bg-background px-3 py-2 text-sm"
        />
        <button
          type="submit"
          aria-label="Envoyer"
          className="grid size-9 place-items-center rounded-xl bg-primary text-white hover:bg-primary/90"
        >
          <Send className="size-4" aria-hidden="true" />
        </button>
      </form>
    </section>
  );
}
