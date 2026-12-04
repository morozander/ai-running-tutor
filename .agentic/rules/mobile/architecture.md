---
name: mobile-architecture
description: "Flutter app layout, feature-first folders, env config, codegen outputs"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# Mobile Architecture

Flutter app (iOS + Android) at `mobile/` — the Flutter project root, package `running_tutor`, app id `com.airunningtutor.app`. Web stays the React `frontend/`.

## Folder structure

```
mobile/lib/
├── main.dart            # Env.validate → Amplify configure → ProviderScope → App
├── app/                 # app.dart, router.dart, theme
├── core/                # cross-feature: config/env.dart, auth/, graphql/
└── features/<feature>/  # data/ (.graphql documents), presentation/ (screens, widgets, providers)
```

- **WHEN code is used by one feature** → it lives in that feature. Promote to `core/` only when a second feature needs it.
- **WHEN a screen needs data** → a Riverpod provider in the feature calls the generated ferry request. Widgets never build requests inline.
- Features never import another feature's `presentation/`.

## Env config

Values come from `flutter run --dart-define-from-file=.env.json` (template: `mobile/.env.example.json`; `.env.json` is gitignored). Read them only through `core/config/env.dart`, which fails the boot with the variable's name when one is missing. Never scatter `String.fromEnvironment` through feature code, and never hardcode an env-dependent value to make local runs pass (local Cognito = `COGNITO_ENDPOINT`).

## Generated code

`**/__generated__/` (ferry, built_value) is committed, excluded from analysis, and never hand-edited. Regenerate with `mise run mobile:codegen`; CI fails on drift.

## Naming

Dart files and directories are `snake_case` (enforced by the `file_names` lint) — the exception to kebab-case in [kebab-case.md](../_shared/kebab-case.md). `android/` and `ios/` are Flutter-generated; keep their platform names.
