// Smoke test: the app boots against a seeded in-memory database and shows
// the Home screen with its catalog count loaded.

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aamaal_nama/app/app.dart';
import 'package:aamaal_nama/data/local/database/app_database.dart';
import 'package:aamaal_nama/data/local/database/database_provider.dart';
import 'package:aamaal_nama/data/local/seed/database_seeder.dart';
import 'package:aamaal_nama/data/local/seed/ibadah_catalog_seed.dart';

void main() {
  testWidgets('Home screen shows the seeded catalog count', (
    WidgetTester tester,
  ) async {
    final database = AppDatabase.withExecutor(NativeDatabase.memory());
    addTearDown(database.close);
    await DatabaseSeeder(database).seedIfEmpty();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const AamaalNamaApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Today'), findsOneWidget);
    expect(
      find.text('${ibadahItemsSeed.length} ibadaat loaded from the catalog'),
      findsOneWidget,
    );
  });
}
