import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Builds the app's light and dark [ThemeData].
///
/// The app is brand-first (navy + gold + green from the logo) rather than
/// a plain Material seed color, so both themes are defined explicitly
/// instead of generated with [ColorScheme.fromSeed].
abstract final class AppTheme {
  static ThemeData get light => _build(_lightScheme);

  static ThemeData get dark => _build(_darkScheme);

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.goldDark,
    onPrimary: AppColors.white,
    secondary: AppColors.green,
    onSecondary: AppColors.navy,
    error: AppColors.error,
    onError: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.navy,
  );

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.gold,
    onPrimary: AppColors.navy,
    secondary: AppColors.green,
    onSecondary: AppColors.navy,
    error: AppColors.error,
    onError: AppColors.white,
    surface: AppColors.navyLight,
    onSurface: AppColors.white,
  );

  static ThemeData _build(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.brightness == Brightness.dark
          ? AppColors.navy
          : const Color(0xFFF7F7F5),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.brightness == Brightness.dark
            ? AppColors.navy
            : AppColors.white,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? AppColors.green : null,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.green,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.primary.withValues(alpha: 0.15)),
        ),
      ),
    );
  }
}
