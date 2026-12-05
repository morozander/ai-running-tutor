# 04: A seeded account signs in on the phone

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** A developer runs the app on the Android emulator against cognito-local, signs in as the seeded test account, and sees home showing the account from `me`; signing out returns to sign-in.

**Blocked by:** 02

**Status:** ready-for-human

- [ ] The phone's sign-in flow type comes from an optional env value, set only for cognito-local; unset keeps SRP.
- [ ] The example env points the emulator at the host for both API and cognito-local.
- [ ] Cleartext access to the emulator host is allowed in debug builds only (Android), with a local-networking exception for iOS debug builds; release builds are unaffected.
- [ ] Sign-in calls `me` after success; home shows the account.
- [ ] GraphQL client refreshes only on `TOKEN_EXPIRED` and signs out on other auth codes.
- [ ] Routes are named sign-in (and placeholders for sign-up and confirm); signed out, only those are reachable.
- [ ] Errors never show raw exception text.
- [ ] App-level widget test with only a fake auth repository: signed out shows sign-in; sign-in leads home; sign-out returns to sign-in.

## Comments

Code merged, tests pass. Not verified on a device or emulator: no APK could be built (Android SDK lacks NDK/CMake). iOS build phase unverified (no Mac). Left open for that check.
