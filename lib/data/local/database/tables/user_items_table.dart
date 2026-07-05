import 'package:drift/drift.dart';

import '../enums.dart';
import 'ibadah_items_table.dart';

/// Which catalog items this device's user has enabled, plus any fully
/// custom items they created themselves.
///
/// There is no `user_id` column here (unlike the backend's `user_items`
/// table) — the local database only ever holds one person's data, so the
/// user is implicit. `user_id` is attached server-side during sync.
class UserItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Null when this is a fully custom item (see [customTitle]).
  IntColumn get itemId => integer().nullable().references(IbadahItems, #id)();

  TextColumn get customTitle => text().nullable()();
  TextColumn get customInputType => textEnum<CustomItemType>().nullable()();

  /// User's override of the catalog default, e.g. raising Darood to 300.
  IntColumn get target => integer().nullable()();

  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Generated on-device; the stable identity used for sync (upsert key).
  TextColumn get clientUuid => text().unique()();

  DateTimeColumn get updatedAt => dateTime()();

  /// Soft-delete marker synced as a tombstone; never hard-delete locally.
  DateTimeColumn get deletedAt => dateTime().nullable()();
}
