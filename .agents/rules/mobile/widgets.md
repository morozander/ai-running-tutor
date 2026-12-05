---
name: mobile-widgets
description: "Widget, theming, accessibility and UX rules for Flutter screens"
globs: ["mobile/**/*.dart"]
alwaysApply: false
applies_to: [cursor, claude]
priority: normal
---

# Mobile Widgets, Theming & A11y

- Import `package:material_ui/material_ui.dart` (not the deprecated `package:flutter/material.dart`).
- Colors, text styles and shapes come from `Theme.of(context)` (`ColorScheme`, `TextTheme`) — no raw hex or inline `TextStyle(fontSize: …)` in screens. Tokens live in `app/theme`.
- Prefer `const` constructors; split widgets into classes, not helper methods returning `Widget`.
- Lists use `ListView.builder` for anything unbounded; never `.map()` into a `Column` for long lists.
- **Accessibility:** icon-only buttons need `tooltip`/`Semantics(label:)`; text inputs need a visible `labelText` and `autofillHints`; tap targets ≥ 48×48 dp; never convey state by color alone.
- **Async UI:** every async screen handles loading, error and data. Never show raw exception text to users — map to a message (the current login screen still shows `$e`; replace it when real error mapping lands).
