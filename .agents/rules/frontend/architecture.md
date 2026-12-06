---
name: frontend-architecture
description: Frontend folder structure, path alias, barrel exports, feature isolation
globs: ["frontend/src/**/*.ts", "frontend/src/**/*.tsx"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# Frontend Architecture

## Folder structure

```
frontend/src/
├── app/                       # Bootstrap only: app.tsx, providers.tsx, router.tsx
├── shared/
│   ├── config/                # Routes, env, role-permissions, label maps
│   ├── hooks/                 # Cross-feature hooks (use-user-role, use-mobile, ...)
│   ├── lib/                   # Pure utilities (cn(), jwt, file-utils)
│   ├── types/                 # Domain types (user.ts, ...)
│   └── ui/                    # Design-system primitives (button, dialog, input, ...)
├── components/                # Composite shared components built from shared/ui
│   ├── data-table/
│   ├── error-boundary/
│   ├── form/                  # FormProvider wrappers + FormField/FormItem/FormLabel
│   └── ...
├── features/                  # One folder per domain feature, fully self-contained
│   ├── auth/
│   │   ├── api/<resource>/    # GraphQL: queries/, mutations/ (inline typed documents + thin hooks), index.ts
│   │   ├── components/        # nested: a component owns its private children (see below)
│   │   ├── hooks/
│   │   ├── model/             # pure, React-free logic
│   │   ├── schemas/
│   │   └── index.ts           # Public API — named re-exports only
│   └── ...
├── pages/                     # Thin route components importing from features/
│   ├── classes/classes.tsx
│   ├── auth/sign-in/sign-in.tsx
│   └── layout/layout.tsx      # + components/header/ (layout is the header's only user)
├── graphql/
│   ├── client.ts              # ApolloClient factory (link chain)
│   ├── provider.tsx           # ApolloProvider
│   ├── fragments/             # Shared fragments, one file per domain (graphql() from generated)
│   └── generated/             # codegen output: graphql.ts, gql.ts, index.ts (committed)
└── assets/
```

## Layering rules

| Layer | Imports allowed from |
|---|---|
| `app/` | `shared/`, `pages/`, `graphql/` |
| `pages/` | `features/`, `components/`, `shared/`, `graphql/` |
| `features/<X>/` | `shared/`, `components/`, `graphql/`. **Never** from another feature directly — import via barrel. |
| `components/` | `shared/`, `graphql/` |
| `shared/ui/` | nothing project-internal (must be self-contained) |
| `shared/lib/`, `shared/hooks/`, `shared/types/` | each other, never features |

## Feature isolation

Each feature exposes its public API through `features/<name>/index.ts`. **Other modules import only from this barrel:**

```ts
// ✅ src/pages/classes/classes.tsx
import { ClassesList, useClasses } from '@/features/classes';

// ❌ Reaching into internals
import { useClasses } from '@/features/classes/hooks/use-classes';
```

The barrel is the only stable surface; everything else is implementation detail.

## GraphQL in features

Operations are written inline, with the generated `graphql()` function, in thin hook files under `features/<name>/api/<resource>/{queries,mutations}/`; the resource `index.ts` exports a `<resource>Api` object of hooks and a `<RESOURCE>_QUERIES` object of documents. Logic hooks call `<resource>Api.useX()`; components call the logic hooks. Shared fragments live in `graphql/fragments/`. Details and examples: [data.md](./data.md).

```
features/user/api/me/
├── queries/use-get-me.ts   # GET_ME = graphql(`query Me {...}`) + useGetMe
└── index.ts                # meApi = { useGetMe }, ME_QUERIES = { GET_ME }
```

## Path alias

`@/` resolves to `frontend/src/`. Configured in `vite.config.ts` and `tsconfig.json`.

```ts
// ✅
import { Button } from '@/shared/ui/button';

// ❌ Cross-folder relative imports
import { Button } from '../../../shared/ui/button';
```

Same-folder relative imports (`./helpers`, `../schemas`) are fine.

## Pages are thin

A page component wires features together. **No business logic.** No data hooks beyond reading what a feature exposes.

```tsx
// ✅
export function ClassesPage() {
  return <ClassesList />;
}

// ❌ — data fetching belongs in the feature hook
export function ClassesPage() {
  const { data } = useQuery(GET_CLASSES);
  // ...
}
```

## Private child components — nest them

A component that has children no other component uses owns them in a nested `components/` folder. The tree then shows who uses what.

**Placement test — ask "who imports it?":**

| Importers | The component lives in |
|---|---|
| One component | That component's `components/` folder — at any depth |
| Two or more components inside one parent | The lowest common parent's `components/` folder |
| Two or more top-level components of a feature | `features/<x>/components/` |
| Two or more features | `src/components/` |

**Shape:**

- A component with no private children and no co-located files is one flat file.
- A component with private children or a `use-<name>.ts` hook gets a folder named after it. The file and the folder share a name; there is no per-folder `index.ts` (the feature barrel is the only public surface).
- Design-system primitives (`components/ui/`, `components/icons/`) stay where they are, whatever their importer count.

```
features/onboarding/components/
├── onboarding-gate.tsx
├── about-you-form/                  # used by step-content and under-18-screen → feature level
│   ├── about-you-form.tsx
│   └── use-about-you-form.ts
└── wizard-step/
    ├── wizard-step.tsx
    └── components/step-content/
        ├── step-content.tsx
        └── components/
            ├── select-field.tsx     # used by several forms inside step-content → lifted here
            └── extras-form/
                ├── extras-form.tsx
                ├── use-extras-form.ts
                └── components/heart-rate-fields.tsx
```

**Usage changes, the folder follows:** when a second component starts using a child, lift it to the lowest common parent's `components/`; when the last outside user goes away, push it down into its only user. Move with `git mv` and update imports in the same change.

## Co-located logic hooks

Logic that's specific to one component but non-trivial lives in `use-<component>.ts` next to the component file, inside that component's folder:

```
features/classes/components/class-card/
├── class-card.tsx
└── use-class-card.ts        # all hooks, data, handlers, derived values
```

The component file becomes purely declarative. The hook returns named values for destructuring.

## Pure model functions — extract React-free logic

WHEN feature logic is non-trivial and touches no React API (payload builders, derived computations, validators, state machines) → extract it as pure exported functions in `features/<name>/model/`; the `use-<x>` hook stays as thin glue wiring them to React state. The signal: a hook past ~100 lines where half the lines never touch a React API. The payoff: pure model functions unit-test without renderers or provider mocks — plain input/output assertions.

```
features/classes/
├── model/
│   ├── build-schedule-payload.ts   # pure: (values) => CreateScheduleInput
│   └── validate-slot-overlap.ts    # pure: (slots) => SlotConflict[]
└── components/class-schedule/
    ├── class-schedule.tsx
    └── use-class-schedule.ts       # glue: form state + model calls + handlers
```

## Hard limits

- One component per file — splitting saves more than it costs
- No private child sitting flat beside its parent when only that parent uses it — nest it under the parent's `components/`
- 500 lines max per component file — past that, extract sub-components or hooks
- Constants outside component bodies — never define a `LABELS` object inside a function (re-created every render)
