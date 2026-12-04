---
name: branch-conventions
description: Branch naming and GitFlow conventions
globs: ["**/*"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Branch naming conventions

See [GITFLOW.md](../../../GITFLOW.md) for the full pipeline. This rule covers naming only.

## Working branches

Pattern: `<type>/<short-kebab-name>`

```
feat/stop-sequence-button
fix/token-refresh-race
refactor/extract-themed-text
chore/bump-pnpm
docs/update-setup
```

### Types match commit types

`feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `style`, `ci`, `perf`, `build` — same set as commit message types.

### Short name

- Kebab-case
- ≤4 words
- Describes the change, not the issue title verbatim

## Long-lived branches

| Branch | Purpose |
|---|---|
| `main` | Trunk. Always deployable. Direct commits forbidden — use MRs. |
| `release/vX.Y.Z` | Pre-release stabilization. Cut from `main`, deploys to staging. |

## Tags

Production deploys are triggered by semver tags on `release/*` branches:

```
v1.2.0       → production deploy
v1.2.0-rc.1  → RC environment (if configured)
```

## What NOT to do

- ❌ `my-feature` — no type
- ❌ `feature/long-descriptive-branch-name-that-explains-everything` — keep it short
- ❌ `feat/stop_sequence` — snake_case, use kebab
- ❌ Committing to `main` directly
- ❌ Reusing a branch name after merge — start fresh
