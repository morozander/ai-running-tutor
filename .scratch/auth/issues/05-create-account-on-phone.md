# 05: Create an account on the phone

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** A person signs up on the phone with email and password, confirms with the emailed code (or a new one), and lands on home.

**Blocked by:** 04

**Status:** ready-for-human

- [ ] Sign-up asks for email and password only, with the same password rule as the pool and the web.
- [ ] Confirm step takes the code; resend works; wrong or expired codes show a clear message.
- [ ] Confirming signs the person in, calls `me`, and lands on home.
- [ ] Signing in to an unconfirmed account goes to confirm.
- [ ] Each screen has its own async controller; fields are labelled with autofill hints.
- [ ] App-level widget tests with a fake auth repository cover sign-up → confirm → home and unconfirmed sign-in.
- [ ] Manual check on the emulator against cognito-local.

## Comments

Code merged, tests pass. Sign-up flow ran against cognito-local through a temporary host test only. The emulator manual check is still open.
