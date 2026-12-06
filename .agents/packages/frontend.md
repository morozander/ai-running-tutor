# Frontend Package — AI Context

<!-- Read via the frontend/CLAUDE.md and frontend/AGENTS.md symlinks: relative links resolve from frontend/. -->

## Stack

- **React 19** functional components
- **Vite 7** build tool
- **React Router v7** with `createBrowserRouter` (object config)
- **Apollo Client 4** for GraphQL
- **GraphQL Codegen** with `client` preset
- **Tailwind CSS 4** with design tokens via `@theme inline`
- **React Hook Form 7** + **Zod 4** for forms
- **Biome** for lint/format
- **Stylelint** for CSS
- **Vitest** for tests
- **pnpm 9** package manager

## Folder layout

Current layout (THIS repo):

```
frontend/src/
├── main.tsx, app.tsx     # Bootstrap
├── aws-exports.js        # Amplify config (Cognito)
├── router/router.tsx     # createBrowserRouter config
├── context/              # auth-provider/, theme-provider/
├── components/           # Shared components (ui/, form/, icons/)
├── lib/                  # cn(), pure utilities
├── shared/config/        # env.ts (Zod-validated VITE_* env, only place that reads import.meta.env), routes.ts (ROUTES)
├── features/<X>/         # auth/ (forms, schemas, route guards), user/; GraphQL operations wrapped in hooks (e.g. features/user/hooks/use-me.ts)
├── pages/                # Route components (layout/ owns its header/); private children nest under components/
├── graphql/
│   ├── client.ts         # ApolloClient w/ link chain
│   ├── queries/, mutations/
│   └── generated/        # codegen output (never edit)
├── tests/                # Test helpers (render.tsx)
└── assets/
```

The frontend rules describe the target layout (`app/`, `shared/{config,hooks,lib,types,ui}`, `features/<X>/`). Put new code there; existing code moves over as it is touched.

## Path alias

`@/` → `frontend/src/`

## Key conventions

- All GraphQL operations **wrapped in custom hooks** — never call `useQuery`/`useMutation` in components
- All routes via the `ROUTES` const in `src/shared/config/routes.ts` — no magic strings. The router config lives at `src/router/router.tsx`
- Forms via RHF + Zod, schemas co-located in `features/<X>/schemas/`
- Use `cn()` for className composition, never template literals
- Apollo `cache.evict` for invalidation, never `refetchQueries`

## Commands

```bash
cd frontend
pnpm install
pnpm dev              # Vite dev server
pnpm build            # production build
pnpm test             # Vitest
pnpm test:watch       # watch mode
pnpm lint             # Biome lint + format check
pnpm lint:fix         # auto-fix
pnpm codegen          # regenerate GraphQL types from ../backend/schema.graphql (run `pnpm schema:generate` in backend/ first)
```

## Relevant rule files

- [Architecture](../.agents/rules/frontend/architecture.md)
- [Routing](../.agents/rules/frontend/routing.md)
- [Data layer (Apollo)](../.agents/rules/frontend/data.md)
- [Forms](../.agents/rules/frontend/forms.md)
- [Styling](../.agents/rules/frontend/styling.md)
- [Components](../.agents/rules/frontend/components.md)
- [State](../.agents/rules/frontend/state.md)
- [UX patterns](../.agents/rules/frontend/ux.md)
- [Testing](../.agents/rules/frontend/testing.md)
