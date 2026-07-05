import 'package:flutter/widgets.dart';

/// The three locales Aamaal Nama ships with, in the order they should
/// appear in any language picker.
abstract final class AppLocales {
  static const english = Locale('en');
  static const urdu = Locale('ur');
  static const arabic = Locale('ar');

  static const supported = [english, urdu, arabic];

  /// Urdu and Arabic both read right-to-left.
  static bool isRtl(Locale locale) => locale == urdu || locale == arabic;
}
