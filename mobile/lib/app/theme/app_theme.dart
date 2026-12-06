import 'package:material_ui/material_ui.dart';

const _teal = Color(0xFF0F766E);
const _onTeal = Color(0xFFF0FDFA);
const _tealSoft = Color(0xFFF0FDFA);
const _onTealSoft = Color(0xFF134E4A);
const _ink = Color(0xFF09090B);
const _muted = Color(0xFF5F5F68);
const _line = Color(0xFFE4E4E7);

const _radius = BorderRadius.all(Radius.circular(8));

final _scheme = ColorScheme.fromSeed(seedColor: _teal).copyWith(
  primary: _teal,
  onPrimary: _onTeal,
  primaryContainer: _tealSoft,
  onPrimaryContainer: _onTealSoft,
  onSurface: _ink,
  onSurfaceVariant: _muted,
  outline: _line,
  outlineVariant: _line,
);

/// The app's look: teal, with plain grey lines. Screens take colours and shapes
/// from here and never set their own.
final appTheme = ThemeData(
  colorScheme: _scheme,
  useMaterial3: true,
  scaffoldBackgroundColor: _scheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: _scheme.surface,
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: const RoundedRectangleBorder(borderRadius: _radius),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      foregroundColor: _scheme.onSurface,
      side: BorderSide(color: _scheme.outline),
      shape: const RoundedRectangleBorder(borderRadius: _radius),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: _radius,
      borderSide: BorderSide(color: _scheme.outline),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: _radius,
      borderSide: BorderSide(color: _scheme.outline),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: _radius,
      borderSide: BorderSide(color: _scheme.primary, width: 2),
    ),
  ),
);
