import 'package:drift/drift.dart';

import '../enums.dart';
import 'ibadah_categories_table.dart';

/// The full ibadah catalog (Fajr, Istighfar, Surah Kahf, ...).
///
/// This table is seeded locally on first launch (see
/// `lib/data/local/seed/ibadah_catalog_seed.dart`) and later kept in sync
/// with the server-managed catalog described in the backend spec, so a
/// typo fix or a new item can ship without an app update.
class IbadahItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Stable code used across app + backend, e.g. 'fajr', 'surah_kahf'.
  TextColumn get code => text().unique()();

  IntColumn get categoryId => integer().references(IbadahCategories, #id)();

  TextColumn get inputType => textEnum<IbadahInputType>()();

  /// e.g. 100 for Istighfar, 300 for Friday Darood. Null for plain checkboxes.
  IntColumn get defaultTarget => integer().nullable()();

  /// Whether this item is pre-enabled (✅) for new users, vs. opt-in (⭕).
  BoolColumn get defaultOn => boolean().withDefault(const Constant(false))();

  TextColumn get scheduleType => textEnum<ScheduleType>()();

  /// Only set when [scheduleType] is hijriDate / hijriRange / ramadan / etc.
  IntColumn get hijriMonth => integer().nullable()();
  IntColumn get hijriDayFrom => integer().nullable()();
  IntColumn get hijriDayTo => integer().nullable()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  /// Bumped by the backend when the item's content changes, so the client
  /// knows to re-fetch translations for it.
  IntColumn get version => integer().withDefault(const Constant(1))();
}
