# 01: Seeded web sign-in reaches a guarded query locally

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** A developer runs cognito-local, signs in on the web as the seeded test account, and the dashboard's guarded API call succeeds. The web sends the id token; the API verifies it against a configurable issuer and rejects with a distinct code per cause; the web refreshes only when the token expired.

**Blocked by:** None (can start immediately)

**Status:** resolved

- [ ] Local pool password rules match the deployed pool (8+, upper, lower, number; no symbol), and cognito-local's issuer is `http://localhost:9229` after `mise run cognito-up`.
- [ ] The web's sign-in flow type comes from an optional env value, set to `USER_PASSWORD_AUTH` only in the cognito-local env file; unset keeps the SRP default.
- [ ] The web sends the id token as the Bearer token.
- [ ] The API verifies signature, issuer, `token_use = id` and audience = client id; the issuer defaults to the AWS one and is overridable by an optional backend env value.
- [ ] Rejections carry `UNAUTHENTICATED` with `TOKEN_NOT_PROVIDED`, `TOKEN_EXPIRED` or `TOKEN_INVALID` in `extensions.code`.
- [ ] The web refreshes and replays only on `TOKEN_EXPIRED`, signs out on other auth codes, and never treats a network error as unauthenticated.
- [ ] Backend whole-app GraphQL test with an in-test key pair covers valid token, each rejection code, wrong audience, wrong `token_use`, wrong issuer.
- [ ] Verifier libraries replaced by `aws-jwt-verify`; local-auth notes in the setup guide updated (no real pool needed; confirmation codes in cognito-local logs).
- [ ] Confirm whether cognito-local supports SRP and record the answer in the env file comment.

## Comments

Merged. An expired token was checked in automated tests only. cognito-local has no SRP and does not enforce the password policy.
