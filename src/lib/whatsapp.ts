/** Encode un texte pour une adresse web, y compris les caractères que
 *  encodeURIComponent laisse tels quels (apostrophe de « M'ANDAL », parenthèses…),
 *  pour un affichage correct sur tous les téléphones. */
export function encoderPourUrl(texte: string) {
  return encodeURIComponent(texte).replace(
    /[!'()*]/g,
    (c) => `%${c.charCodeAt(0).toString(16).toUpperCase()}`,
  );
}

/** Lien WhatsApp avec un message pré-rempli (vers un numéro, ou au choix de l'utilisateur). */
export function lienWhatsApp(texte: string, numero?: string) {
  return `https://wa.me/${numero ?? ""}?text=${encoderPourUrl(texte)}`;
}
