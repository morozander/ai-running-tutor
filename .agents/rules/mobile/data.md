---
name: mobile-data
description: "GraphQL via ferry codegen, auth link, Amplify tokens, Bearer header contract"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# Mobile Data & Auth

## GraphQL

- Documents are `.graphql` files in `features/<f>/data/`. `lib/core/graphql/schema.graphql` is a copy of `backend/schema.graphql` — never edit it by hand; `mise run mobile:codegen` refreshes the copy and regenerates `__generated__/`.
- **Never hand-write API types.** Use the generated `G<Op>Req`, `G<Op>Data`, `G<Op>Vars`.
- One `Client` (`graphqlClientProvider` in `core/graphql/client.dart`): link chain `authLink → HttpLink`, in-memory `Cache`.
- **WHEN a backend query's arguments or return shape change** → update the `.graphql` document and regenerate in the same diff.

## Auth

- Amplify (Cognito) owns sign-in, token storage (Keychain/Keystore) and refresh. **Never** persist tokens in SharedPreferences or files, and never hand-roll refresh.
- The backend `AuthGuard` accepts exactly `Authorization: Bearer <token>`. `authLink` attaches it from `AuthRepository.idToken()`.
- Both clients send the Cognito **id token** (it carries the `email` claim the guard maps; access tokens do not).
- **WHEN a response's `extensions.code` is `TOKEN_EXPIRED`** → `authLink` forces one token refresh and replays the request once. Any other auth code, an empty refresh or a rejected replay signs out. Network errors never do. Do not add other retry loops.
- `AuthRepository.idToken()` returns null only when the session is over; a refresh that could not be attempted throws.
- **WHEN an account has just been confirmed** → sign in with the password it was created with (held in memory by `pendingAccountProvider`). Not Amplify's auto sign-in: it uses `USER_AUTH`, which cognito-local lacks.
- **WHEN a request must reflect the current account** (`me`) → `FetchPolicy.NetworkOnly`; the in-memory cache outlives a sign-out.
- Local dev points Amplify at cognito-local via `COGNITO_ENDPOINT` and `AUTH_FLOW_TYPE=USER_PASSWORD_AUTH` (it has no SRP). Leave both empty elsewhere: unset keeps Amplify's SRP default.
