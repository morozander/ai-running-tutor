# Backend Package — AI Context

<!-- Read via the backend/CLAUDE.md and backend/AGENTS.md symlinks: relative links resolve from backend/. -->

## Stack

- **NestJS 11** with `@nestjs/graphql` (code-first)
- **TypeScript** strict mode
- **MikroORM v6** + PostgreSQL 17
- **Apollo Server** under the hood (via `@nestjs/apollo`)
- **AWS Lambda** runtime (deployed via ECR)
- **OpenTelemetry** via `nestjs-otel`
- **Jest** for unit + e2e tests
- **Biome** for lint/format
- **Lefthook** for git hooks
- **pnpm 9** package manager

## Folder layout

```
backend/src/
├── core/              # Infra: db, auth, aws, logging, telemetry, sendgrid
├── modules/
│   ├── domain/        # Read-only services per business concept
│   └── features/      # Mutations + resolvers per use case
├── crons/             # Scheduled Lambda handlers
├── queue-workers/     # SQS/SNS workers
├── shared/            # BaseEntity, shared utilities
├── config/            # Config loaders
├── lambda.ts          # Lambda entry
└── main.ts            # Local entry (non-Lambda)
```

## Architectural rules

| Layer | Allowed | Forbidden |
|---|---|---|
| `domain/<X>/services/` | Reads only — `findOne`, `find`, `count` | `persist`, `flush`, mutations |
| `domain/<X>/entities/` | Business logic, factory methods, validation | Service injection |
| `features/<X>/services/` | All mutations, external service orchestration | (none — broad permission) |
| `features/<X>/resolvers/` | Wire DTO ↔ service, apply guards | Business logic |

See [.agents/rules/backend/architecture.md](../.agents/rules/backend/architecture.md) for details.

## Path aliases

| Alias | Maps to |
|---|---|
| `@core/*` | `backend/src/core/*` |
| `@modules/*` | `backend/src/modules/*` |
| `@shared/*` | `backend/src/shared/*` |
| `@config/*` | `backend/src/config/*` |

## Commands

```bash
cd backend
pnpm install
pnpm start:dev        # local dev (auto-reload)
pnpm build            # production build
pnpm test             # unit tests
pnpm test:e2e         # integration tests (needs `docker compose up -d db-test`)
pnpm check            # Biome lint + format check
pnpm check:fix        # auto-fix
pnpm db:migrate:create # generate new migration from entity diff (see backend/package.json for the full db:* script set)
pnpm db:migrate:up     # apply pending migrations
pnpm schema:generate   # rewrite backend/schema.graphql from resolvers (no DB needed); commit it — CI fails on a stale schema
```

After changing any resolver/DTO/`@ObjectType`, run `mise run codegen` from the repo root: it regenerates `backend/schema.graphql`, then the frontend and mobile clients from that file.

## Known gaps

- The `login` mutation uses `USER_PASSWORD_AUTH`, but the deployed Cognito app clients don't enable `ALLOW_USER_PASSWORD_AUTH`, so Cognito rejects it (`refreshToken` is unaffected). Clients sign in through Amplify (SRP). This is kept on purpose: enable the flow on the app client before building on this mutation.

## Relevant rule files

- [Architecture](../.agents/rules/backend/architecture.md)
- [Adding modules](../.agents/rules/backend/adding-modules.md)
- [Domain services](../.agents/rules/backend/domain-services.md)
- [Feature modules](../.agents/rules/backend/feature-modules.md)
- [Entities](../.agents/rules/backend/entities.md)
- [MikroORM](../.agents/rules/backend/mikroorm.md)
- [GraphQL](../.agents/rules/backend/graphql.md)
- [Auth (Cognito)](../.agents/rules/backend/auth.md)
- [Exceptions](../.agents/rules/backend/exceptions.md)
- [Testing](../.agents/rules/backend/testing.md)
- [Lambda optimization](../.agents/rules/backend/lambda.md)
- [OpenTelemetry](../.agents/rules/backend/opentelemetry.md)
- [Naming](../.agents/rules/backend/naming.md)
- [Code style](../.agents/rules/backend/code-style.md)
