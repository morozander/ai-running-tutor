# 03: Create an account on the web

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** A person signs up on the desktop with email and password, enters the emailed code (or requests a new one), and is signed in. Guarded pages send signed-out people to sign-in and back afterwards.

**Blocked by:** 02

**Status:** resolved

- [ ] Sign-up asks for email and password only; the password rule is shown and enforced client-side exactly as the pool enforces it.
- [ ] After sign-up the confirm step takes the code without retyping email; resend works; wrong or expired codes show a clear message.
- [ ] Confirming signs the person in and `me` is called.
- [ ] Signing in to an unconfirmed account goes to the confirm step instead of an error.
- [ ] Bad credentials show one generic message; an existing email on sign-up shows a sign-in hint; no raw system text is shown.
- [ ] Routes are `/sign-in` and `/sign-up` from one routes constant; the old `/login` route and the username field are gone.
- [ ] Guest pages redirect signed-in people onward; a guarded route sends signed-out people to sign-in and returns them to the original page, else the dashboard.
- [ ] Forms follow the form rules (submit-time validation, on-change revalidation, no native validation, form-owned submitting state, field errors via `setError`, labelled fields, autofill hints).
- [ ] Router-plus-AuthProvider tests with only Amplify's auth module mocked cover the flows above.
- [ ] Manual check against cognito-local: new email → code from logs → signed in → user row exists.

## Comments

Merged. Manual check passed on cognito-local. Resend success and expired codes are covered by tests only (cognito-local does not support resend); prove on dev.
