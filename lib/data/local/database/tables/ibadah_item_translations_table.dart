import 'package:drift/drift.dart';

import '../enums.dart';
import 'ibadah_items_table.dart';

/// Per-locale display text for an [IbadahItems] row — title, description,
/// and (for azkar/duas) the Arabic text with transliteration.
class IbadahItemTranslations extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get itemId =>
      integer().references(IbadahItems, #id, onDelete: KeyAction.cascade)();

  TextColumn get locale => textEnum<AppLocaleCode>()();

  TextColumn get title => text().withLength(min: 1, max: 150)();
  TextColumn get description => text().nullable()();

  /// The zikr/dua/ayah itself, in Arabic script.
  TextColumn get arabicText => text().nullable()();
  TextColumn get transliteration => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {itemId, locale},
  ];
}
