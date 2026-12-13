import 'package:flutter/material.dart';

/// One complete set of GuiaGo colors. There are two: [dark] (navy
/// blue with electric blue and emerald) and [light].
///
/// Widgets never read a palette directly: they use the stable role
/// names of `AppColors`, which resolve to [current]. `PaletteScope`
/// switches [current] when the theme changes and rebuilds the app.
///
/// The light palette keeps every text role at WCAG AA contrast or
/// better on its surfaces (checked by `app_palette_test`).
class AppPalette {
  const AppPalette({
    required this.brightness,
    required this.primary,
    required this.primaryVariant,
    required this.accent,
    required this.backgroundVoid,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textOnPrimary,
    required this.success,
    required this.warning,
    required this.error,
    required this.border,
    required this.borderSoft,
  });

  static const AppPalette dark = AppPalette(
    brightness: Brightness.dark,
    primary: Color(0xFF16D6A0),
    primaryVariant: Color(0xFF00A978),
    accent: Color(0xFFFFBD36),
    backgroundVoid: Color(0xFF030B19),
    background: Color(0xFF061126),
    surface: Color(0xFF0D1D38),
    surfaceMuted: Color(0xFF132B4D),
    textPrimary: Color(0xFFF4F8FF),
    textSecondary: Color(0xFFA3B5CE),
    textTertiary: Color(0xFF6C80A0),
    textOnPrimary: Color(0xFF042033),
    success: Color(0xFF16D6A0),
    warning: Color(0xFFFFBD36),
    error: Color(0xFFFF626C),
    border: Color(0xFF1F3A5F),
    borderSoft: Color(0xFF152B49),
  );

  static const AppPalette light = AppPalette(
    brightness: Brightness.light,
    primary: Color(0xFF167B52),
    primaryVariant: Color(0xFF0F5F3E),
    accent: Color(0xFF9A5B00),
    backgroundVoid: Color(0xFFE9EEEB),
    background: Color(0xFFF5F8F6),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFEBF0ED),
    textPrimary: Color(0xFF0F1713),
    textSecondary: Color(0xFF4A5B52),
    textTertiary: Color(0xFF8A9A91),
    textOnPrimary: Color(0xFFFFFFFF),
    success: Color(0xFF167B52),
    warning: Color(0xFF9A5B00),
    error: Color(0xFFC0392F),
    border: Color(0xFFD3DDD8),
    borderSoft: Color(0xFFE4EBE7),
  );

  /// The palette every `AppColors` role resolves to right now.
  static AppPalette current = dark;

  static void use(Brightness brightness) {
    current = brightness == Brightness.dark ? dark : light;
  }

  final Brightness brightness;
  final Color primary;
  final Color primaryVariant;
  final Color accent;
  final Color backgroundVoid;
  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textOnPrimary;
  final Color success;
  final Color warning;
  final Color error;
  final Color border;
  final Color borderSoft;
}
