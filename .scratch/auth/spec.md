# Spec: Account sign-up and sign-in

**Status:** ready-for-agent

Decisions: [ADR 0001: create the user row on first use](../../docs/adr/0001-create-user-on-first-use.md). Tickets: [issues/](issues/) (7 vertical slices).

## Problem Statement

A runner has no working way to get an account. On the web, sign-up asks for a username the pool doesn't use, and the pages ignore the project's form and routing rules. The phone has sign-in only. Locally, nothing works end to end: the API rejects every token cognito-local issues, and a new account never gets a user row, so the first authenticated request fails. When deployed, accounts are confirmed automatically without proving the email, although the Preview and the subscription both belong to the account. Two auth paths exist side by side (Amplify on the clients and backend auth mutations), and one of them can't work in deployed environments.

## Solution

A person creates an account on the phone or the desktop with an email and a password, confirms the email with a code, and is signed in. They stay signed in across reloads and app restarts until they sign out. Guarded pages and screens send them to sign-in and return them afterwards. The same flow works against cognito-local on a laptop and against real Cognito when deployed. The clients talk to Cognito; the API only checks the id token and creates the user row the first time the account asks who it is.

## User Stories

1. As a person new to Running Tutor, I want to create an account with just my email and a password, so that I can start without filling in a long form.
2. As a person signing up, I want to see the password rules before I submit, so that I don't guess at them.
3. As a person signing up, I want a weak password rejected with the same rules on the phone and the desktop, so that I'm never told "OK" by the app and "no" by the server.
4. As a person signing up, I want a clear message when my email already has an account, so that I sign in instead.
5. As a person signing up, I want to receive a confirmation code by email, so that I can prove the email is mine.
6. As a person confirming, I want to enter the code on the next screen without retyping my email, so that confirming is quick.
7. As a person confirming, I want to request a new code, so that I can finish when the first code is lost or expired.
8. As a person confirming, I want a clear message for a wrong or expired code, so that I know to retry or resend.
9. As a person who just confirmed, I want to be signed in, so that I don't have to type my password again.
10. As an account holder, I want to sign in with my email and password, so that I can reach my training.
11. As an account holder, I want a single "email or password is wrong" message for bad credentials, so that the app doesn't reveal which emails have accounts.
12. As an account holder who never confirmed, I want sign-in to take me to the confirm step with a resend option, so that I'm not stuck on an error.
13. As an account holder, I want to stay signed in after reloading the page or restarting the app, so that I don't sign in every time.
14. As an account holder, I want my session refreshed silently when it expires, so that a request doesn't fail mid-use.
15. As an account holder whose session can't be refreshed, I want to be signed out and sent to sign-in, so that I'm not left on a broken page.
16. As an account holder, I want to sign out on any device, so that my account isn't left open on a shared computer.
17. As a signed-out person opening a guarded page on the desktop, I want to be sent to sign-in and brought back to that page afterwards, so that I don't lose my place.
18. As a signed-out person on the phone, I want only the sign-in, sign-up and confirm screens reachable, so that I never see a half-loaded screen.
19. As a signed-in person, I want sign-in and sign-up pages to send me onward, so that I don't sign in twice.
20. As a signed-in runner, I want my account to be known to the API from my first request, so that onboarding and the Preview can be tied to it.
21. As a runner, I want the same account on the phone and the desktop, so that my training follows me.
22. As a person using a password manager, I want the fields marked as email and new or current password, so that autofill works.
23. As a person using a screen reader, I want every field labelled and every error announced, so that I can complete the flow.
24. As a person on a slow connection, I want the submit button to show progress and not resubmit, so that I don't create duplicate requests.
25. As a person who mistypes, I want field errors next to the field and only after I submit, so that I'm not scolded while typing.
26. As a person, I want error messages written for me and never raw system text, so that I understand what happened.
27. As a developer, I want sign-up, confirm and sign-in to work against cognito-local with one setup command, so that I can build without AWS.
28. As a developer, I want to read the confirmation code from the cognito-local logs, so that I can finish sign-up locally.
29. As a developer, I want the local pool's password rules to match the deployed pool's, so that local behaviour predicts production.
30. As a developer, I want the sign-in flow type to come from env config, with the local override explicit and production on SRP by default, so that a local setting can't leak into production.
31. As a developer, I want the API to accept cognito-local tokens when configured with its issuer, so that guarded queries work locally.
32. As a developer, I want each rejection reason to carry its own code, so that clients refresh only when the token expired.
33. As a developer running the phone on an Android emulator, I want the local endpoints reachable over plain HTTP in debug builds only, so that release builds stay HTTPS-only.
34. As an operator, I want accounts to stop being confirmed automatically, so that nobody can claim someone else's email.
35. As an operator, I want the old webhook path kept until first-use creation is proven on dev, so that rollback is a redeploy.

## Implementation Decisions

**Ownership**
- Amplify on web and mobile makes every Cognito call: sign-up, confirm, resend code, sign-in, refresh and sign-out. The backend makes none.
- The backend auth mutations (`login`, `refreshToken`, `registerUser`, `confirmRegistration`, `resendVerificationCode`) and the Cognito SDK code behind them are removed, and the schema is regenerated.

**Token contract**
- Both clients send the Cognito **id token** as a Bearer token.
- The backend verifies the signature (RS256, keys from the issuer's JWKS), the issuer, `token_use = id` and `aud = client id`, using `aws-jwt-verify`. That replaces `jsonwebtoken` and `jwk-to-pem`.
- The issuer is derived from region and pool id by default, and overridable by an optional backend env value (`COGNITO_ISSUER`) for cognito-local.
- cognito-local is configured so its issuer domain is `http://localhost:9229`. The issuer then matches the address the keys are fetched from.

**Rejections**
- The guard maps every failure to `UNAUTHENTICATED` with a distinct `extensions.code`: `TOKEN_NOT_PROVIDED`, `TOKEN_EXPIRED` or `TOKEN_INVALID`.
- Clients force a refresh and replay only on `TOKEN_EXPIRED`. On any other auth code they sign out.
- Network errors are never treated as unauthenticated.

**User row creation** (ADR 0001)
- The authenticated `me` query finds the user by `sub`, or creates it from the normalized `CurrentUserPayload` (`userId = sub`, `email`).
- Creation is idempotent: a unique-key race re-reads and returns the existing row. `me` also records the login time.
- Clients call `me` right after every sign-in.
- `me` moves into its own feature module, separate from the deleted registration feature.
- The PostConfirmation webhook stays until creation through `me` is proven on dev. Both writers are idempotent on `sub`.

**User entity**
- `firstName` and `lastName` become nullable, and creating a user needs only id and email. Full name handles missing names.
- An additive migration relaxes the two columns. Existing rows are unchanged, and the down migration restores NOT NULL only when no nulls exist.

**Account confirmation**
- An emailed code is required in every environment, and the auto-confirm pre-sign-up trigger is removed.
- When sign-in returns the "confirm sign-up" next step, the client routes to the confirm step instead of showing an error.

**Password policy**
- Minimum 8 characters, with uppercase, lowercase and a number. No symbol is required.
- The local seed pool matches the deployed pool, and the web schema and the mobile validator enforce exactly this rule.

**Sign-in flow type**
- An optional `AUTH_FLOW_TYPE` setting exists on web and mobile. It is set to `USER_PASSWORD_AUTH` only in the cognito-local env files.
- When it is unset, Amplify's SRP default applies (per the env-config rule).

**Web**
- Auth forms (sign-in, sign-up, confirm with resend) live in an auth feature module with its own schemas.
- They follow the form rules: submit-time validation then on-change revalidation, native validation off, submitting state from the form, field errors via `setError`, sanitized toasts.
- Routes come from a single `ROUTES` constant: `/sign-in`, `/sign-up`, and confirm as a step of sign-up.
- Sign-in and sign-up sit in a guest layout. An auth guard passes the original location as a `redirect` in the navigation state.
- After sign-in the user returns to that location, or to the dashboard if there is none. The old `/login` route and the username field are removed.

**Mobile**
- The auth repository gains sign-up, confirm and resend. Sign-in returns the next step instead of throwing for the confirm case.
- The sign-in, sign-up and confirm screens each have a Riverpod `AsyncNotifier` controller.
- The router's signed-out allowlist holds the sign-in, sign-up and confirm routes; signed in, the user lands on home.
- Debug builds only: cleartext access to the emulator host is allowed on Android, plus a local-networking exception on iOS.

**Infrastructure (last, after dev proof)**
- The pre-sign-up and post-confirmation triggers are unwired, and their Lambdas, the webhook controller and the webhook config are removed.
- The custom-message trigger stays for the future forgot-password flow.

## Testing Decisions

- **Good tests** drive the system from its outermost seam and assert only what a caller can observe: responses, error codes, stored rows and rendered screens. They never assert internal calls or private state. Exactly one seam per surface.
- **Backend seam: a GraphQL HTTP request.**
  - Supertest runs against the whole application, backed by the `db-test` Postgres.
  - Tokens are id tokens signed by an RSA key pair made in the test. The verifier is given the matching public key directly, so no network is needed.
  - Cases:
    - `me` creates the user on first call, and returns the same row on the second call.
    - Concurrent first calls produce one row.
    - Each rejection returns `TOKEN_NOT_PROVIDED`, `TOKEN_EXPIRED` or `TOKEN_INVALID`.
    - Wrong audience, wrong `token_use` and wrong issuer are rejected.
    - The removed mutations are absent from the schema.
  - Prior art: `backend/test/registration.e2e-spec.ts` (whole-app supertest; it is replaced) and `backend/test/setup.ts` (db-test wiring).
- **Web seam: the real router plus `AuthProvider`.**
  - Rendered with Vitest and Testing Library. Only Amplify's auth module is mocked.
  - Cases:
    - Sign-up leads to confirm, then to signed in.
    - Resend works.
    - Unconfirmed sign-in goes to the confirm step.
    - A guarded route redirects to sign-in and returns afterwards.
    - Bad credentials show one generic message.
    - Password rule errors appear.
    - Signed-in users are sent away from the guest pages.
    - The Apollo link refreshes only on `TOKEN_EXPIRED`.
  - Prior art: `frontend/src/pages/form-demo/form-demo.test.tsx`.
- **Mobile seam: the whole `App` widget.**
  - Only the auth repository is faked; this replaces today's lower `authStateProvider` override.
  - Cases:
    - Signed out shows sign-in.
    - Sign-up leads to confirm, then to home.
    - Unconfirmed sign-in goes to confirm.
    - Sign-out returns to sign-in.
    - Errors are shown without raw exception text.
  - Prior art: `mobile/test/login_redirect_test.dart`.
- **Manual end to end:** against cognito-local, one checklist per surface (see the tickets). cognito-local does not run in CI.

## Out of Scope

- Forgot and reset password
- Google and other federated sign-in (cognito-local can't emulate them)
- MFA
- Changing email or password, deleting an account, and the step-up auth those would need
- Onboarding and the runner profile (spec issue 01); this spec only guarantees a signed-in account with a user row
- Subscription and Preview entitlement
- Running cognito-local in CI
- Separate Cognito app clients for web and mobile
- Admin roles beyond the existing group-to-role mapping

## Further Notes

- **Already in place** from planning:
  - the **Account** glossary term
  - ADR 0001
  - the auth rule updated to the id-token, first-use model
  - the local seed pool's symbol requirement dropped
  - the cognito-local issuer config file, plus its copy step in `mise run cognito-up`
- **Unverified:** cognito-local's support for SRP. The local flow assumes `USER_PASSWORD_AUTH`; confirm this when building ticket 01.
- **Webhook rule examples:** several backend rules use the Cognito webhook as their example (architecture, background-work, feature-modules, exceptions). When ticket 05 removes it, those examples need new references.
- **Ticket order:** 01 → 02 → 03, 04 and 06 in parallel → 05 after 04 → 07 after 03, 05 and the dev proof.
