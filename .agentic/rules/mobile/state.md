---
name: mobile-state
description: "Riverpod 3 conventions: providers, notifiers, async state, overrides"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Mobile State (Riverpod)

- `flutter_riverpod` is the only state/DI mechanism. No `setState` for shared state, no singletons, no service locator.
- **WHEN state is server data** → `FutureProvider`/`StreamProvider` over the ferry request (see `meProvider`). Use `.autoDispose` unless the data must survive leaving the screen.
- **WHEN state has mutations or is read across screens** → `AsyncNotifier` (see `AuthStateNotifier`). Update via `state =`; never mutate in place.
- **WHEN reading in `build`** → `ref.watch`. In callbacks → `ref.read`. Never `ref.read` in `build`.
- Widgets are `ConsumerWidget`/`ConsumerStatefulWidget`. `setState` is for ephemeral UI only (a busy flag, a text controller).
- Every external dependency (auth, client) is a provider so tests can `overrides:` it. Do not construct dependencies inside widgets.
- Riverpod 3: `AsyncValue.value` (not `valueOrNull`); wildcard params as `_`.
