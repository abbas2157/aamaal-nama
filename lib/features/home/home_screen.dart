import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

import '../../data/local/database/database_provider.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/app_logo.dart';

/// Placeholder Home/Today screen for Phase 0.
///
/// It exists to prove the foundations work end-to-end — theme, l10n, the
/// logo asset, and the seeded local database — before Phase 1 replaces the
/// body with the real checklist engine.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final itemCount = ref.watch(ibadahItemCountProvider);
    final hijriToday = HijriCalendar.now();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppLogo(size: 96),
              const SizedBox(height: 24),
              Text(
                DateFormat.yMMMMd(
                  Localizations.localeOf(context).toString(),
                ).format(DateTime.now()),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                hijriToday.toFormat('dd MMMM yyyy'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Text(l10n.homeComingSoon, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              itemCount.when(
                data: (count) => Text('$count ibadaat loaded from the catalog'),
                loading: () => const CircularProgressIndicator(),
                error: (error, stackTrace) => Text('Error: $error'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
