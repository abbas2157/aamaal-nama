import 'package:drift/drift.dart';

/// A named Hijri-calendar occasion — Ashura, 15 Sha'ban, both Eids, Arafah,
/// Ayyam-e-Beez, etc. — used to mark the Hijri calendar and drive the
/// "seasonal hub" month guides.
class HijriEvents extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Stable code, e.g. 'ashura', 'eid_fitr', 'arafah'.
  TextColumn get code => text().unique()();

  IntColumn get hijriMonth => integer()();
  IntColumn get hijriDayFrom => integer()();
  IntColumn get hijriDayTo => integer()();

  /// True for Muharram, Rajab, Dhul-Qa'dah, Dhul-Hijjah.
  BoolColumn get isSacredMonth =>
      boolean().withDefault(const Constant(false))();

  IntColumn get version => integer().withDefault(const Constant(1))();
}
