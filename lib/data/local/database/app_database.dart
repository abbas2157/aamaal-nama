import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'enums.dart';
import 'tables/daily_entries_table.dart';
import 'tables/hijri_event_translations_table.dart';
import 'tables/hijri_events_table.dart';
import 'tables/ibadah_categories_table.dart';
import 'tables/ibadah_item_translations_table.dart';
import 'tables/ibadah_items_table.dart';
import 'tables/user_items_table.dart';

part 'app_database.g.dart';

/// The app's single offline-first SQLite database.
///
/// This is the source of truth for all worship data — the Laravel backend
/// (see docs/aamaal-nama-backend-laravel-mysql.md) only ever mirrors it for
/// backup/sync, and the app must work fully with this database alone.
@DriftDatabase(
  tables: [
    IbadahCategories,
    IbadahItems,
    IbadahItemTranslations,
    HijriEvents,
    HijriEventTranslations,
    UserItems,
    DailyEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// For tests: pass an in-memory executor instead of opening a real file.
  AppDatabase.withExecutor(super.executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'aamaal_nama.sqlite'));

    return NativeDatabase.createInBackground(
      file,
      setup: (database) => database.execute('PRAGMA foreign_keys = ON;'),
    );
  });
}
