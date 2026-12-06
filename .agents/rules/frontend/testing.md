---
name: frontend-testing
description: Vitest + React Testing Library patterns
globs: ["frontend/src/**/*.test.ts", "frontend/src/**/*.test.tsx", "frontend/src/**/*.spec.ts", "frontend/src/**/*.spec.tsx"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Frontend Testing

**Test runner:** Vitest 3+
**Component testing:** `@testing-library/react`, `@testing-library/user-event`
**Environment:** jsdom (`environment: 'jsdom'` in `vitest.config.ts`)

## File placement

Co-locate tests next to the source file:

```
features/admins/components/admin-list/
├── admin-list.tsx
├── admin-list.test.tsx
├── use-admin-list.ts
└── use-admin-list.test.ts
```

## What to test

| Layer | Test |
|---|---|
| Hooks (data, logic) | Behavior — what the hook returns under each input/state |
| Components | Rendering + user interactions (click, type, submit) |
| Form schemas (Zod) | Validation errors for invalid inputs, success for valid |
| Utilities | Pure function I/O |
| Pages | Smoke test — page renders without throwing |

**Skip testing:**

- shadcn / Radix primitives (already tested upstream)
- Direct Apollo / RHF calls (already tested upstream)
- Pure styling (Tailwind classes)

## Test shape

```ts
import { describe, it, expect, vi, beforeEach } from 'vitest';
import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { AdminList } from './admin-list';
import { useAdminList } from './use-admin-list';

vi.mock('./use-admin-list');

describe('AdminList', () => {
  beforeEach(() => {
    vi.mocked(useAdminList).mockReturnValue({
      admins: [{ id: '1', email: 'a@example.com' }],
      isLoading: false,
      showEmptyState: false,
      onCreate: vi.fn(),
    });
  });

  it('renders the admin rows', () => {
    render(<AdminList />);
    expect(screen.getByText('a@example.com')).toBeInTheDocument();
  });

  it('shows the loader when loading', () => {
    vi.mocked(useAdminList).mockReturnValue({ admins: [], isLoading: true, showEmptyState: false, onCreate: vi.fn() });
    render(<AdminList />);
    expect(screen.getByRole('status')).toBeInTheDocument();
  });

  it('shows the empty state when no admins', () => {
    vi.mocked(useAdminList).mockReturnValue({ admins: [], isLoading: false, showEmptyState: true, onCreate: vi.fn() });
    render(<AdminList />);
    expect(screen.getByText(/no admins yet/i)).toBeInTheDocument();
  });

  it('calls onCreate when the invite button is clicked', async () => {
    const onCreate = vi.fn();
    vi.mocked(useAdminList).mockReturnValue({ admins: [], isLoading: false, showEmptyState: true, onCreate });
    render(<AdminList />);

    await userEvent.click(screen.getByRole('button', { name: /invite admin/i }));
    expect(onCreate).toHaveBeenCalled();
  });
});
```

## One shared render — providers wired once

Tests import `render` from the shared test-utils module (e.g. (THIS repo): `src/tests/render.tsx`), which wraps the providers every test needs and re-exports RTL. **Never compose providers ad hoc per test** — when a new provider lands (theme, auth), it's added here once and every existing test inherits it.

Tests that go through GraphQL use the **real Apollo client and link chain** (`src/graphql/client.ts`), with `fetch` stubbed. `renderApp(path)` (`src/tests/render-app.tsx`) clears the client store, then renders the real routes behind the real `AuthProvider` and `GraphQLProvider`:

```tsx
import renderApp from '@/tests/render-app';

await renderApp('/dashboard');
```

## Mocking GraphQL — stub `fetch`, route on `operationName`

Do not mock `useQuery` or the `api/` hooks, and do not use `MockedProvider`: stub the network edge instead, so the document, the cache, the link chain and the hook are all exercised. Answer each request by the operation name in the request body; fail loudly on an operation the test did not expect:

```tsx
import { graphqlResponse, meData } from '@/tests/onboarding-fixtures';

const fetchMock = vi.fn<typeof fetch>();
fetchMock.mockImplementation((_url, init) => {
  const { operationName, variables } = JSON.parse(String(init?.body)) as { operationName: string; variables: unknown };
  if (operationName === 'Me') return graphqlResponse({ data: meData(onboarding) });
  throw new Error(`Unexpected ${operationName}`);
});
vi.stubGlobal('fetch', fetchMock);
```

- Response bodies and fixtures live in `src/tests/*-fixtures.ts` (`graphqlResponse`, `meData`, …); add to them rather than inlining large payloads.
- Operation names are unique across the app (see [data.md](./data.md)), which is what makes routing on `operationName` safe.
- Assert on what was sent (`variables`) and on what the user sees — not on which hook ran.
- The auth SDK is mocked at its module boundary (`vi.mock('aws-amplify/auth', ...)`), never the Apollo client.

## Mocking the router

```ts
import { render } from '@/tests/render';

render(<AdminsPage />, { route: '/admins' });
```

## Global test setup

`src/test-setup.ts`:

```ts
import '@testing-library/jest-dom/vitest';
import { cleanup } from '@testing-library/react';
import { afterEach, vi } from 'vitest';

afterEach(() => cleanup());

vi.mock('sonner', () => ({
  toast: {
    success: vi.fn(),
    error: vi.fn(),
  },
  Toaster: () => null,
}));
```

`vitest.config.ts`:

```ts
import { defineConfig } from 'vitest/config';
import react from '@vitejs/plugin-react';
import tsconfigPaths from 'vite-tsconfig-paths';

export default defineConfig({
  plugins: [react(), tsconfigPaths()],
  test: {
    environment: 'jsdom',
    setupFiles: ['./src/test-setup.ts'],
    globals: true,
  },
});
```

## Query priorities

Per RTL guidance:

1. `getByRole` — accessible, mirrors how users navigate
2. `getByLabelText` — for form fields
3. `getByPlaceholderText` — last resort for inputs
4. `getByText` — for non-interactive content
5. `getByTestId` — last resort

Never query by class name. Never query by Tailwind utility.

## WHEN the repo gains e2e

(THIS repo) has no e2e suite today — don't add one unprompted. WHEN that decision lands (Playwright is the default choice) → the layering is the rule, not the tool:

- Three layers: **spec** (assertions only) → **flow** (reusable user journey) → **page object** (selectors + navigation). Selector churn touches page objects only, never specs.
- Test-management case IDs (TestRail or equivalent) go in test names when the org tracks them.
- Configure `testIdAttribute: 'data-testid'` once; `data-testid` is an e2e hook — in unit tests, role-first queries still rule.

## Hard rules

- ❌ `getByTestId` when `getByRole` works
- ❌ Snapshot tests (brittle, no signal)
- ❌ Testing implementation details (state, internal functions)
- ❌ `act()` — RTL's user-event already wraps it
- ❌ Mocking `useMemo` / `useCallback` — they're implementation details
