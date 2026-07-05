import 'package:drift/drift.dart';

import '../enums.dart';
import 'user_items_table.dart';

/// One row per user-item per day — the actual "book of deeds" data.
///
/// No `user_id` here either, for the same reason as [UserItems]: this
/// database belongs to exactly one local user.
class DailyEntries extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get userItemId =>
      integer().references(UserItems, #id, onDelete: KeyAction.cascade)();

  /// Gregorian date — canonical, used for all range queries.
  DateTimeColumn get entryDate => dateTime()();

  /// Hijri date snapshot at the time of entry, as 'YYYY-MM-DD', so a later
  /// change to the moon-sighting offset doesn't rewrite past history.
  TextColumn get hijriDate => text().nullable()();

  TextColumn get status => textEnum<EntryStatus>().nullable()();

  /// Tasbeeh count / Quran pages / any other numeric value.
  IntColumn get countValue => integer().nullable()();

  TextColumn get note => text().withLength(max: 255).nullable()();

  TextColumn get clientUuid => text().unique()();

  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userItemId, entryDate},
  ];
}
