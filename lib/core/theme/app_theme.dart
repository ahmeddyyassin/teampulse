import 'package:material_ui/material_ui.dart';

/// Shared file: changes need team approval.
///
/// The app's light and dark themes (Material 3). Both are made from one seed
/// colour, so they always match. In widgets, use the theme's colours
/// (`Theme.of(context).colorScheme`) instead of fixed colours, so every
/// screen works in light and dark mode.
class AppTheme {
  AppTheme._(); // only static members

  /// The brand colour every other colour is calculated from.
  static const seedColor = Color(0xFF3F51B5); // indigo

  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colors = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: colors,
      useMaterial3: true,
      appBarTheme: const AppBarTheme(centerTitle: false),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
      cardTheme: const CardThemeData(margin: EdgeInsets.zero),
    );
  }
}
