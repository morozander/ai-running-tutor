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
- **WHEN a response carries `UNAUTHENTICATED`** → `authLink` forces one token refresh and replays the request once. Do not add other retry loops.
- **Pending owner decision:** the id token is sent (it carries the `email` claim the guard maps; access tokens do not). The web client sends the access token. Do not switch token type unilaterally — see [frontend/data.md](../frontend/data.md).
- Local dev points Amplify at cognito-local via `COGNITO_ENDPOINT`; the auth flow itself stays env-agnostic.
