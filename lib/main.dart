import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'data/local/database/app_database.dart';
import 'data/local/database/database_provider.dart';
import 'data/local/seed/database_seeder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Open and seed the database before the widget tree is built, so the app
  // never has to show a "loading the catalog" state on first launch.
  final database = AppDatabase();
  await DatabaseSeeder(database).seedIfEmpty();

  runApp(
    ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
      child: const AamaalNamaApp(),
    ),
  );
}
