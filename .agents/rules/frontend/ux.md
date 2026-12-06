---
name: frontend-ux
description: Pending and failure feedback for every request; loading, empty and error states — Loader, Button isLoading, EmptyState, toast
globs: ["frontend/src/**/*.tsx"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Frontend UX Patterns

## Every request: pending and failure

**Every request the UI sends needs two things the user can see: a pending state while it runs, and a failure when it does not work.** A silent request, or one that fails silently, is a bug even when the code "works" on the happy path. Check each request against this table when you add or change it:

| Request kind | Pending (while it runs) | Failure (when it does not work) |
|---|---|---|
| Form submit / step save | `<Button isLoading={isSubmitting}>` plus the label swap (`"Saving..."`) | Field error via `setError` (server `extensions.field`), else a sanitized toast. Reuse `useStepSave` + `useSaveFailure` (`features/onboarding/hooks/`) |
| Action button (sign out, report, resend) | `isLoading` on that button, label swap, via `useTransition` or the mutation's `loading` | `toast.error` with copy that says what to do next, and the button is enabled again |
| Data a screen needs (query) | `<Loader />` (or a skeleton when the layout is predictable) | An inline `role="alert"` message **with a retry button**, never the empty state — see `OnboardingGate` |
| Redirect hand-offs (OAuth, callback) | A busy button, or a `role="status"` message while the page waits | A toast on the failure event (`signInWithRedirect_failure`), then move on |
| Session ended without the user asking | — | A toast saying why (`notifySessionEnded`): the user must never land on sign-in unexplained |

- **No bare `.catch(() => {})`, no un-awaited rejecting promise.** The one exception is a fire-and-forget request whose failure another surface already reports; the comment must name that surface (see `use-me-on-sign-in.ts`).
- **A trigger is busy, not just disabled.** Disabling alone leaves the user guessing; `isLoading` also marks `aria-busy` and shows a spinner. Never leave a trigger clickable while its request runs (double submit).
- **Failure copy comes from `getErrorMessage` / `getAuthErrorMessage`**, never `error.message` (see "never show raw error messages" below), and the failed trigger becomes usable again so the user can retry.
- A test per request kind asserts both states: the pending button (`aria-busy`, label) using a held `fetch` promise, and the failure text — see `src/tests/request-feedback.test.tsx`.

## Loading states

Two primitives exist; add a third only when a screen needs it.

| Primitive | Use case |
|---|---|
| `<Loader />` (`components/ui/loader.tsx`) | A whole route or section is loading and no skeleton fits. Announces itself (`role="status"`, `aria-live="polite"`) |
| `<Button isLoading>` (`components/ui/button.tsx`) | A request started by this button is running: sets `disabled` and `aria-busy`, shows a spinner |

```tsx
<Button type="submit" isLoading={isSubmitting}>
  {isSubmitting ? 'Saving...' : 'Continue'}
</Button>
```

Keep the label swap beside `isLoading`: it is the accessible name the user and the tests hear while the request runs. `isLoading` is not available with `asChild`.

WHEN a list or card layout is predictable, prefer a skeleton (`animate-pulse` blocks shaped like the loaded content) over `<Loader />`; skip skeletons for arbitrary content. Add a shared `Skeleton` component when the first one lands, not before.

## Empty states

Composable primitive:

```tsx
// shared/ui/empty-state/empty-state.tsx
type EmptyStateProps = {
  icon?: ReactNode;
  title: string;
  description?: string;
  action?: ReactNode;
};

export function EmptyState({ icon, title, description, action }: EmptyStateProps) {
  return (
    <div className="flex flex-col items-center gap-3 py-12">
      {icon && <div className="text-text-description">{icon}</div>}
      <h3 className="text-base font-semibold">{title}</h3>
      {description && <p className="text-sm text-text-description">{description}</p>}
      {action}
    </div>
  );
}
```

**Empty ≠ errored — never render the empty state on a FAILED fetch.** The single most common fail-open bug: a list shows "No items yet" when its query actually *errored*, so during an outage the user believes their data is gone. A data surface has FOUR outcomes, not two — gate the empty state on a *successful* fetch, and give the error its own branch:

```tsx
if (loading) return <Loader />;
if (error)   return <ErrorState onRetry={refetch} />;   // distinct from empty — never fall through to it
if (items.length === 0) return <EmptyState ... />;       // only reached when the fetch SUCCEEDED with zero rows
```

A bare `items.length === 0` check (where `items` defaults to `[]` on error) is the violation signal — it collapses "couldn't load" into "nothing here." runtime-smoke probes this by faulting the fetch and reloading.

Use distinct empty states for:

1. **No items yet** (fresh account) — friendly, includes a CTA to create the first item
2. **No items match filter** — short message, suggests clearing filters
3. **Permissions** — explains the user lacks access

```tsx
{!isLoading && !hasFilters && items.length === 0 && (
  <EmptyState
    icon={<UsersIcon />}
    title="No admins yet"
    description="Get started by inviting your first admin."
    action={<Button onClick={openCreateDialog}>Invite admin</Button>}
  />
)}

{!isLoading && hasFilters && items.length === 0 && (
  <EmptyState title="No admins match your filters" description="Try clearing search or filters." />
)}
```

WHEN the repo gains a shared list/table primitive → it owns the four render states (loading skeleton, empty-initial with CTA, empty-no-results with clear-filters, error with retry) as PROPS with per-callsite copy overrides — (THIS repo) has no shared DataTable today, so until one exists each list page owns the four states explicitly via the conditional chains above. The violation signal either way: the same `{!isLoading && !hasFilters && ...}` branching copy-pasted across list pages — that's the moment to extract the shared primitive and push the states into it.

## Error UX

Three layers:

1. **Inline form errors** — `FormMessage` / `helperText` from RHF (see [forms.md](./forms.md))
2. **Mutation and action errors** — `toast.error()` from `sonner`, raised from the feature hook that owns the request
3. **Uncaught render errors** — `<ErrorBoundary>` with a recovery page (use `react-error-boundary`)

### Toasts

```tsx
import { toast } from 'sonner';

await createAdmin({ variables: { input } })
  .then(() => toast.success('Admin created'))
  .catch(() => toast.error('Could not create admin'));
```

Mount `<Toaster />` once at the app root:

```tsx
// app/providers.tsx
import { Toaster } from 'sonner';
<Toaster position="bottom-right" richColors />
```

### Who owns a request's failure UX

The Apollo `ErrorLink` (`graphql/client.ts`) handles **auth only**: it refreshes an expired token, and when the session must end it calls `notifySessionEnded()` (a toast) before signing out. It shows no other toast; **the caller owns the failure of its own request**:

- Step saves and other mutations: a feature hook (`useStepSave` → `useSaveFailure`) maps the error to a field message or a toast.
- Queries a screen depends on: the screen renders the alert-and-retry state (`OnboardingGate`).
- Auth calls: `getAuthErrorMessage(error, fallback)` for the copy, then a field error or toast in the form hook.

WHEN 3+ mutations carry the same `toast.error(getErrorMessage(...))` body → move that default into a shared hook like `useSaveFailure`, not into every callsite and not into the link. Match on `extensions.code`, never on message text — copy edits break the match silently.

### Error boundary

```tsx
// components/error-boundary/error-boundary.tsx
import { ErrorBoundary as ReactErrorBoundary } from 'react-error-boundary';

export function ErrorBoundary({ children }: { children: ReactNode }) {
  return (
    <ReactErrorBoundary
      FallbackComponent={ErrorFallback}
      onReset={() => window.location.reload()}
    >
      {children}
    </ReactErrorBoundary>
  );
}
```

WHEN the project has an error-monitoring DSN provisioned (Sentry or equivalent) → the boundary must report what it catches (`onError` → `captureException`); init is env-driven, so no DSN configured = silent no-op — the correct prod-posture default. (THIS repo) has no monitoring today; provisioning it is an owner decision — the reporting hook in the boundary is the part this rule owns.

Auto-reload on chunk-load failures (common after deploys): Vite signals a failed dynamic-import preload via the `vite:preloadError` window event — register a handler once at app bootstrap:

```ts
// app/app.tsx (bootstrap)
window.addEventListener('vite:preloadError', () => {
  window.location.reload();
});
```

(`error.name === 'ChunkLoadError'` is a webpack error name — it never fires under Vite, so checking it in the fallback is dead code.)

## Optimistic vs pessimistic mutations

The signal: *can you cheaply render the guaranteed end state?*

- **WHEN the interaction should feel instant and the server state is trivially reversible** (toggle, like, reorder, rename) → `optimisticResponse` + cache update; roll back on error with a toast.
- **WHEN the mutation is destructive, server-validated, or touches multiple entities** (delete, payment, role change, anything whose result you can't predict locally) → stay pessimistic: `isLoading` on the trigger, update on response.

## Web copy & i18n — a decision is pending, surface it

(THIS repo) web has **no i18n configured** and neither does mobile. Multilingual support is a PRODUCT decision not yet made — not an oversight to "fix" unprompted. WHEN the product needs multiple languages → add i18n to web and mobile together; until then English literals are acceptable. Surface, don't assume.

## Rule: never show raw error messages

Always sanitize:

```ts
import { CombinedGraphQLErrors } from '@apollo/client/errors';

function getErrorMessage(error: unknown, fallback: string): string {
  if (!navigator.onLine) return 'You appear to be offline — check your connection.';
  if (CombinedGraphQLErrors.is(error)) {
    const code = error.errors[0]?.extensions?.code;
    return code === 'VALIDATION_ERROR' ? error.message : fallback;
  }
  return fallback;
}

toast.error(getErrorMessage(error, 'Could not save changes'));
```

(Apollo 4 removed `ApolloError` — GraphQL errors arrive as `CombinedGraphQLErrors`; use the `.is()` guard and read `.errors`, not the old `.graphQLErrors`.)

Two refinements the helper owes users:

- **Network state gets its own copy** — offline (`!navigator.onLine`) and timeout are user-fixable situations; "Could not save changes" for a dead connection sends them hunting for a bug that isn't there.
- **An unexpected response shape or client-side parse failure is OUR bug, not the user's** — log it loudly (`console.error` with the operation name), toast the generic fallback. Never surface a parser/shape error raw.

## Hard rules

- ❌ A request with no visible pending state, or no visible failure
- ❌ Never raw API error messages — sanitize first
- ❌ Never `alert()` for user feedback — use toast
- ❌ Never leave a trigger enabled while its request runs — use `isLoading` on it
- ❌ Never `.catch(() => {})` without a comment naming who reports the failure
- ❌ Never the empty state on a failed fetch
- ❌ Skeletons that look nothing like the loaded content — feels worse than a spinner
