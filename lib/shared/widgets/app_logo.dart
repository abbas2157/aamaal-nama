import 'package:flutter/widgets.dart';

/// The Aamaal Nama logo — reused on Home, splash and onboarding screens.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/logo.png', width: size, height: size);
  }
}
