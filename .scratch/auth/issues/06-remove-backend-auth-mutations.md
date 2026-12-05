# 06: Remove the backend auth mutations

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** The API stops offering its own sign-in and registration; clients only use Cognito directly. The schema matches the one auth path.

**Blocked by:** 02

**Status:** resolved

- [ ] `login`, `refreshToken`, `registerUser`, `confirmRegistration` and `resendVerificationCode` and the Cognito SDK code behind them are deleted.
- [ ] Schema and both client codegens are regenerated; web and mobile still build and pass tests.
- [ ] The old registration end-to-end test is removed; a schema test asserts the mutations are absent.
- [ ] The backend package doc's known gap about `USER_PASSWORD_AUTH` is closed.

## Comments

Merged. The SendGrid welcome email had no other caller and is no longer sent; SendGrid code is kept pending an owner decision.
