const EMAIL = /[\p{L}\p{N}._%+'-]+@[\p{L}\p{N}.-]+\.\p{L}{2,}/gu;

/** Error text with every email address masked, safe to log or to answer with. */
export function redactEmails(text: string): string {
  return text.replace(EMAIL, '[email]');
}
