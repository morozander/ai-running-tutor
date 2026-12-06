---
name: frontend-data
description: Apollo Client 4 + GraphQL Codegen — typed inline documents, api hooks per resource, link chain, cache invalidation
globs: ["frontend/src/graphql/**/*", "frontend/src/features/**/hooks/**/*", "frontend/src/features/**/api/**/*"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# Frontend Data Layer

## Stack

- **Apollo Client 4** — all GraphQL operations
- **graphql-codegen** with the `client` preset (`TypedDocumentNode`, no generated hooks, fragment masking off) — `gql.ts`, `graphql.ts`, `index.ts` output to `src/graphql/generated/`, committed

## Apollo client setup — auth is owned by Amplify

Auth in this app is AWS Amplify (Cognito). **Never hand-roll token storage or refresh** (no localStorage tokens, no manual refresh queue) — `fetchAuthSession` caches tokens and refreshes expired ones internally; the link chain just asks it for the current token.

The real client (e.g. (THIS repo): `src/graphql/client.ts`):

```ts
// src/graphql/client.ts
import { InMemoryCache } from '@apollo/client/cache';
import { ApolloClient } from '@apollo/client/core';
import { CombinedGraphQLErrors } from '@apollo/client/errors';
import { ApolloLink } from '@apollo/client/link';
import { SetContextLink } from '@apollo/client/link/context';
import { ErrorLink } from '@apollo/client/link/error';
import { HttpLink } from '@apollo/client/link/http';
import { fetchAuthSession } from 'aws-amplify/auth';
import { from, of } from 'rxjs';
import { mergeMap, tap } from 'rxjs/operators';

// Proactive: attach the current ID token. Amplify serves it from cache and
// transparently refreshes when expired — no manual expiry checks here.
const authLink = new SetContextLink(async prevContext => {
  const session = await fetchAuthSession();
  const token = session.tokens?.idToken?.toString();
  // ...set `Authorization: Bearer ${token}` when present
});

// Reactive: TOKEN_EXPIRED gets one forced refresh + replay; any other auth code
// (and a failed refresh or replay) signs out. Network errors are left alone.
const errorLink = new ErrorLink(({ error, result, forward, operation }) => {
  if (!CombinedGraphQLErrors.is(error)) return;
  // ...see the file for the full handler
});

const client = new ApolloClient({
  link: ApolloLink.from([errorLink, authLink, httpLink]),
  cache: new InMemoryCache(),
});

export default client;
```

Decision signals:

- **WHEN attaching tokens per request** → plain `fetchAuthSession()` (cached). `forceRefresh: true` belongs ONLY in the reactive 401 path — per-request force-refresh defeats Amplify's token cache and adds a Cognito round-trip to every operation.
- **WHEN a request fails with `extensions.code = TOKEN_EXPIRED`** → force one refresh, replay the operation once (the `ErrorLink` + rxjs pattern above). `TOKEN_INVALID` / `TOKEN_NOT_PROVIDED` → sign out, no refresh. A network error is never treated as unauthenticated. Don't build a manual `isRefreshing`/pending-queue — Amplify already serializes refreshes.
- **WHEN working in a non-Amplify project** → a shared-module refresh queue is the equivalent pattern, but in THIS repo it would contradict the Cognito setup; don't introduce one.
- **WHEN a non-auth operation error reaches the link chain** → the `ErrorLink` also owns the default user-facing toast: sanitized message for any operation that hasn't claimed its own error UX, silenced per operation via `context: { skipGlobalErrorToast: true }` — see the centralized error surface in [ux.md](./ux.md). Copy-pasted `toast.error` in every mutation `onError` is the violation signal.

### Auth header contract

The backend `AuthGuard` accepts **exactly** `Authorization: Bearer <id token>` (it splits on the space and rejects any other format). Access tokens are rejected: only the id token carries the `email` claim. Rejection codes are listed in [backend/auth.md](../backend/auth.md).

Note Apollo 4 entry points: core classes from `@apollo/client`/deep entry points, errors from `@apollo/client/errors`, links from `@apollo/client/link/*` — and React hooks from `@apollo/client/react` (see below).

## Operations live in feature `api/` hooks

**Components never call `useQuery` / `useMutation` directly.** Each operation is written inline, with the generated `graphql()` function, in a thin hook file inside its feature. Types come from the document, so **no generics are passed** (untyped Apollo calls and `gql` strings are forbidden).

```
features/<feature>/api/<resource>/
├── queries/use-get-<thing>.ts     # GET_<THING> = graphql(`query ...`) + useGet<Thing>
├── mutations/use-<action>.ts      # <ACTION> = graphql(`mutation ...`) + use<Action>
└── index.ts                       # <resource>Api = { hooks }, <RESOURCE>_QUERIES = { documents }
```

```ts
// src/features/user/api/me/queries/use-get-me.ts
import { useQuery } from '@apollo/client/react'; // Apollo 4: hooks live in /react, not the root entry
import { graphql } from '@/graphql/generated';
import type { MeQuery, MeQueryVariables } from '@/graphql/generated/graphql';

export const GET_ME = graphql(`
  query Me {
    me { id onboarding { ...OnboardingFields } }
  }
`);

export const useGetMe = (options?: useQuery.Options<MeQuery, MeQueryVariables>) => useQuery(GET_ME, options);

// src/features/user/api/me/index.ts
export const ME_QUERIES = { GET_ME };   // raw documents: client.query, cache work
export const meApi = { useGetMe };      // hooks: what feature logic hooks call
```

- Query hooks accept the Apollo options (`skip`, `fetchPolicy`, `variables`) and return the `useQuery` result; mutation hooks return the `useMutation` tuple. Keep them thin — no business logic.
- The `<resource>Api` object and the `<RESOURCE>_QUERIES` object are the only things the rest of the feature (and other features, through the feature barrel) import. Only export a document that something uses.
- Feature **logic hooks** (`use-<component>.ts`, `hooks/use-*.ts`) call `meApi.useGetMe(...)` / `onboardingApi.useSaveGoal()`, derive the values the component needs, and own error handling. Components call those logic hooks.
- **Shared fragments** live in `src/graphql/fragments/<domain>.ts` as ``graphql(`fragment ...`)``. Operations spread them by name (`...OnboardingFields`) without importing them; codegen resolves spreads across all documents. Because nothing imports a fragment file, `frontend/knip.json` ignores that folder.
- Operation names are PascalCase and unique across the app (`Me`, `SaveGoal`); document constants are SCREAMING_SNAKE; hook files are kebab-case.

## Refetch without flashing — `previousData`

WHEN a watched query refetches because its variables changed (page, filter, debounced search) → render `data ?? previousData` so the list keeps its rows during the refetch; reserve the skeleton for the true first load:

```ts
const { data, previousData, loading } = adminsApi.useGetAllAdmins({
  variables: { input: { page, pageSize } },
});

return {
  admins: (data ?? previousData)?.getAllAdmins.admins ?? [],
  isLoading: loading && !previousData, // skeleton only before the first result
};
```

A table that collapses to a skeleton on every page/filter change is the violation signal.

## Non-GraphQL APIs — keep them out of Apollo

WHEN a feature must call an external REST API (third-party service, non-GraphQL endpoint) → give it a real data layer with caching/retry/dedup behind a feature hook, exactly like the GraphQL side. Never fetch-in-`useEffect` with hand-rolled loading flags, and never tunnel REST through Apollo link hacks. The feature-hook boundary is identical on both sides — components can't tell which client served them. (THIS repo) is pure GraphQL today — add nothing until the first real REST integration lands; when it does, the company's credible REST projects converge on TanStack Query with one shared `QueryClient` at the app root (a tagged example, not a mandate — pick what fits the integration).

## Shared GraphQL folder

```
src/graphql/
├── client.ts, provider.tsx   # Apollo client (link chain, cache) and its React provider
├── fragments/                # shared fragments, one file per domain
└── generated/                # codegen output (graphql.ts, gql.ts, index.ts) — committed, never edit
```

Operations are not kept here: they sit next to the hooks that use them, in `features/<feature>/api/`.

## Cache invalidation — prefer `cache.evict`

After a mutation, evict the affected fields and let dependent queries refetch on their own. **Avoid `refetchQueries`** — it silently fails when the query is unmounted or variables don't match.

```ts
// in a feature logic hook
const [createAdmin] = adminsApi.useCreateAdmin();

await createAdmin({
  variables: { input },
  update: (cache) => {
    cache.evict({ fieldName: 'getAllAdmins' });
    cache.evict({ fieldName: 'getAdminStats' });
    cache.gc();
  },
});
```

For pagination (`fetchMore`), define `merge` on the type policy in `InMemoryCache` rather than evicting:

```ts
new InMemoryCache({
  typePolicies: {
    Query: {
      fields: {
        findAllLecture: {
          keyArgs: ['query', ['where']],
          merge(existing, incoming, { args }) {
            if (args?.query?.skip > 0 && existing) {
              return { ...incoming, items: [...existing.items, ...incoming.items] };
            }
            return incoming;
          },
        },
      },
    },
  },
});
```

## Codegen

Run the codegen script after backend schema changes **or whenever an inline `graphql()` document changes** — the script name is owned by `frontend/package.json` (e.g. (THIS repo): `pnpm codegen`, which runs `graphql-codegen --config codegen.ts`). Codegen reads the schema from `backend/schema.graphql` and the documents from every `src/**/*.{ts,tsx}` file except `src/graphql/generated/`. Output lands in `src/graphql/generated/`; CI fails if it is stale, so commit it.

**Never hand-write a type that codegen produces.** If a type is missing, write the operation in a feature `api/` hook (or the fragment in `src/graphql/fragments/`) and regenerate. Import result and variable types from `@/graphql/generated/graphql` (`MeQuery`, `SaveGoalMutationVariables`, `OnboardingFieldsFragment`) — the document's own type already covers the hook call.

## Hard rules

- ❌ Components never call `useQuery` / `useMutation` directly
- ❌ Never write `gql` template literals — use the generated `graphql()` function, inline in an `api/` hook (or `src/graphql/fragments/`)
- ❌ Never pass `<TData, TVariables>` generics to Apollo hooks — the typed document carries them
- ❌ Never edit files in `src/graphql/generated/`; regenerate them
- ❌ Never use `refetchQueries` — use `cache.evict` + `cache.gc()`
- ❌ Never store server data in `useState` — Apollo cache is the source of truth
