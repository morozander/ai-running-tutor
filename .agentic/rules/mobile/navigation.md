---
name: mobile-navigation
description: "go_router setup, auth redirect, route constants"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Mobile Navigation

- `go_router` only, defined in `app/router.dart` via `routerProvider`. Paths are constants in `Routes` — no magic strings in widgets (`context.go(Routes.home)`).
- **Auth gating lives in the router `redirect`**, driven by `authStateProvider` through `refreshListenable`. Screens never check "am I signed in" themselves.
- `redirect` returns `null` while auth is loading — no flash of the login screen.
- Prefer `context.go` for navigation between top-level destinations, `context.push` for drill-downs.
