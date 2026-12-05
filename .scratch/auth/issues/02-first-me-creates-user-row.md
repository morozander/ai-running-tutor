# 02: The first `me` creates the account's user row

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** After signing in, the web asks the API who the account is, and the API creates the user row the first time (ADR 0001). A new account works on its first authenticated request without any trigger.

**Blocked by:** 01

**Status:** resolved

- [ ] `me` returns the user for the token's `sub`, creating it from the normalized payload (id = `sub`, email) when absent, and records the login time.
- [ ] Repeat and concurrent first calls produce exactly one row (unique race re-reads).
- [ ] First and last name are optional; creating a user needs only id and email; full name handles missing names.
- [ ] An additive migration relaxes the two name columns; its down step only restores NOT NULL when no nulls exist.
- [ ] `me` lives in its own feature module.
- [ ] The web calls `me` right after every sign-in.
- [ ] Backend whole-app test: first call creates, second returns the same row, concurrent calls make one row.

## Comments

Merged. Run `mise run db-up` on the local dev database. Not exercised against real AWS.
