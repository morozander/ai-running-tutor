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
└── features/<feature>/  # data/ (.graphql documents), model/ (pure Dart), presentation/ (screens, widgets, providers)
```

- **WHEN code is used by one feature** → it lives in that feature. Promote to `core/` only when a second feature needs it.
- **WHEN a screen needs data** → a Riverpod provider in the feature calls the generated ferry request. Widgets never build requests inline.
- Features never import another feature's `presentation/`.
- **`model/`** holds pure Dart: value types, validators, error mapping. It imports no Flutter or Riverpod. Code that needs `BuildContext`, a provider or the router stays in `presentation/`.

## Private child widgets — nest them

Same rule as the web ([frontend architecture](../frontend/architecture.md#private-child-components--nest-them)): a widget whose children no other widget uses owns them in a nested `components/` folder.

| Importers | The file lives in |
|---|---|
| One widget | That widget's `components/` folder — at any depth |
| Two or more widgets inside one parent | The lowest common parent's `components/` folder |
| Two or more screens of a feature | `presentation/` root |
| Two or more features | `core/widgets/` |

- A widget with no private children is one flat file. One with children or a controller gets a folder named after it: `<name>.dart` + `<name>_controller.dart` + `components/`.
- No barrel files — import the file directly with a relative path.
- When a second user appears, lift the file to the lowest common parent; when the last outside user goes, push it down.

```
features/onboarding/presentation/
├── onboarding_save_controller.dart, step_form.dart, onboarding_scaffold.dart   # shared by several screens
├── stop_screen.dart, under_18_screen.dart
└── wizard_step_screen/
    ├── wizard_step_screen.dart
    └── components/step_content/
        ├── step_content.dart
        └── components/
            ├── choice_field.dart                 # used by several forms → lifted
            └── health_form/
                ├── health_form.dart
                └── components/injury_list.dart
```

## Env config

Values come from `flutter run --dart-define-from-file=.env.json` (template: `mobile/.env.example.json`; `.env.json` is gitignored). Read them only through `core/config/env.dart`, which fails the boot with the variable's name when one is missing. Never scatter `String.fromEnvironment` through feature code, and never hardcode an env-dependent value to make local runs pass (local Cognito = `COGNITO_ENDPOINT`).

## Generated code

`**/__generated__/` (ferry, built_value) is committed, excluded from analysis, and never hand-edited. Regenerate with `mise run mobile:codegen`; CI fails on drift.

## Naming

Dart files and directories are `snake_case` (enforced by the `file_names` lint) — the exception to kebab-case in [kebab-case.md](../_shared/kebab-case.md). `android/` and `ios/` are Flutter-generated; keep their platform names.
