import 'package:drift/drift.dart';

import '../enums.dart';
import 'hijri_events_table.dart';

/// Per-locale title and "what to do this month/day" guide text for a
/// [HijriEvents] row.
class HijriEventTranslations extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get eventId =>
      integer().references(HijriEvents, #id, onDelete: KeyAction.cascade)();

  TextColumn get locale => textEnum<AppLocaleCode>()();

  TextColumn get title => text().withLength(min: 1, max: 150)();
  TextColumn get guideText => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {eventId, locale},
  ];
}
