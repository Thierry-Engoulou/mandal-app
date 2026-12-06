import { Link } from "@tanstack/react-router";
import { RubriquesDepliantes } from "@/components/site/volet";
import { FAQ, type QuestionFaq } from "@/lib/faq";

/** Questions fréquentes en menu dépliant. */
export function ListeFaq({ questions = FAQ }: { questions?: QuestionFaq[] }) {
  return (
    <RubriquesDepliantes
      imbriquee
      rubriques={questions.map((q) => ({
        id: `faq-${q.id}`,
        titre: q.question,
        contenu: (
          <div className="space-y-2 text-muted-foreground">
            <p className="leading-relaxed">{q.reponse}</p>
            {q.lien ? (
              <Link to={q.lien.to} className="font-semibold text-primary hover:underline">
                {q.lien.libelle}
              </Link>
            ) : null}
          </div>
        ),
      }))}
    />
  );
}
