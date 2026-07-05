import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// `main.dart` opens and seeds the real [AppDatabase] before `runApp` and
/// overrides this provider with that instance. The default body below only
/// matters for widget tests that don't set up that override.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

/// Number of catalog items currently seeded — a quick smoke test that the
/// database opened and the seeder ran, surfaced on the Home screen for now.
final ibadahItemCountProvider = FutureProvider<int>((ref) async {
  final database = ref.watch(appDatabaseProvider);
  final items = await database.select(database.ibadahItems).get();
  return items.length;
});
