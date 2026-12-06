# Mobile Package — AI Context

<!-- Read via the mobile/CLAUDE.md and mobile/AGENTS.md symlinks: relative links resolve from mobile/. -->

Flutter app (iOS + Android), package `running_tutor`, app id `com.airunningtutor.app`. The Flutter project root is `mobile/` itself. Web stays in `frontend/`.

## Stack

- **Flutter 3.50 / Dart 3.14** (pinned in `mise.toml`)
- **Riverpod 3** (`flutter_riverpod`) — state and DI
- **ferry + ferry_generator + build_runner** — typed GraphQL client generated from `backend/schema.graphql`
- **amplify_flutter + amplify_auth_cognito** — Cognito auth; Amplify owns token storage
- **go_router** — navigation with an auth redirect
- **flutter_lints**; widget tests with `flutter_test`

## Layout

```
mobile/
├── lib/{main.dart, app/, core/{config,auth,graphql}, features/<feature>/{data,model,presentation}}
├── test/
├── build.yaml               # ferry_generator config
├── .env.example.json        # copy to .env.json (gitignored), pass via --dart-define-from-file
└── android/, ios/           # Flutter-generated hosts
```

## Commands

```bash
cp .env.example.json .env.json                      # then fill in values
flutter run --dart-define-from-file=.env.json
mise run mobile:codegen                             # after changing a .graphql document or the backend schema
mise run mobile:test                                # flutter analyze + flutter test
dart format lib test
```

## Key conventions

- Feature-first folders; widgets are Riverpod `Consumer*` widgets; data flows through providers over generated ferry requests.
- `__generated__/` is committed and never hand-edited; never hand-write API types.
- Env only through `core/config/env.dart`. Tokens only in Amplify — never SharedPreferences.
- Dart files are `snake_case`. Rules: `.agents/rules/mobile/`.
