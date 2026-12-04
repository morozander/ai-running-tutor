---
name: mobile-testing
description: "Flutter test conventions: widget tests with ProviderScope overrides, analyze, format"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Mobile Testing

- `flutter test` for unit/widget tests under `mobile/test/`, mirroring `lib/` paths, files `*_test.dart`.
- **Widget tests** pump `ProviderScope(overrides: [...], child: App())` and fake the boundary (`authStateProvider`, `graphqlClientProvider`) — never hit the network or Amplify.
- Test behavior (what the user sees/can do), not provider internals.
- Gate before every PR: `dart format --set-exit-if-changed lib test`, `flutter analyze`, `flutter test` — `mise run mobile:test` + format. CI runs the same plus a codegen drift check.
