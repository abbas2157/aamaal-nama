import 'package:flutter/material.dart';

import '../core/constants/app_locales.dart';
import '../l10n/generated/app_localizations.dart';
import 'router.dart';
import 'theme/app_theme.dart';

/// Root widget: wires theming, localization (with full RTL support for
/// Urdu/Arabic) and navigation together.
class AamaalNamaApp extends StatelessWidget {
  const AamaalNamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocales.supported,
      routerConfig: appRouter,
    );
  }
}
