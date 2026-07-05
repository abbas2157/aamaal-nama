import 'package:drift/drift.dart';

/// Groups ibadah items on the checklist UI (Salah, Zikr, Quran, Deeds, ...).
class IbadahCategories extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Stable code used in code and seed data, e.g. 'salah', 'zikr'.
  TextColumn get code => text().unique()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
