import 'package:flutter/material.dart';

/// Brand palette sampled directly from the Aamaal Nama logo
/// (assets/images/logo.png), so the app UI always matches the app icon.
abstract final class AppColors {
  /// Deep navy — the logo background.
  static const navy = Color(0xFF011126);

  /// A slightly lighter navy, used for cards/surfaces on the dark theme.
  static const navyLight = Color(0xFF0B1F3D);

  /// Gold — the crescent, book outline and lettering.
  static const gold = Color(0xFFF1C051);

  /// Deeper gold, used for pressed states / gradients.
  static const goldDark = Color(0xFFAB6E2B);

  /// Green — the three dots in the logo; used for progress and success.
  static const green = Color(0xFF19F170);

  static const white = Color(0xFFFFFFFF);
  static const error = Color(0xFFE5484D);
}
