import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/enums.dart';
import 'ibadah_catalog_seed.dart';

/// Populates a freshly-created database with the v1 ibadah catalog.
///
/// Safe to call on every app start — it's a no-op once the catalog has
/// already been seeded.
class DatabaseSeeder {
  const DatabaseSeeder(this._db);

  final AppDatabase _db;

  Future<void> seedIfEmpty() async {
    final alreadySeeded = await (_db.select(
      _db.ibadahItems,
    )..limit(1)).getSingleOrNull();
    if (alreadySeeded != null) return;

    await _db.transaction(() async {
      final categoryIds = await _insertCategories();
      await _insertItems(categoryIds);
    });
  }

  Future<Map<String, int>> _insertCategories() async {
    final categoryIds = <String, int>{};
    for (final category in ibadahCategoriesSeed) {
      final id = await _db
          .into(_db.ibadahCategories)
          .insert(
            IbadahCategoriesCompanion.insert(
              code: category.code,
              sortOrder: Value(category.sortOrder),
            ),
          );
      categoryIds[category.code] = id;
    }
    return categoryIds;
  }

  Future<void> _insertItems(Map<String, int> categoryIds) async {
    final nextSortOrder = <String, int>{};

    for (final item in ibadahItemsSeed) {
      final categoryId = categoryIds[item.categoryCode];
      assert(
        categoryId != null,
        'Unknown category code "${item.categoryCode}" for item "${item.code}". '
        'Add it to ibadahCategoriesSeed first.',
      );

      final sortOrder = nextSortOrder.update(
        item.categoryCode,
        (order) => order + 1,
        ifAbsent: () => 0,
      );

      final itemId = await _db
          .into(_db.ibadahItems)
          .insert(
            IbadahItemsCompanion.insert(
              code: item.code,
              categoryId: categoryId!,
              inputType: item.inputType,
              scheduleType: item.scheduleType,
              defaultTarget: Value(item.defaultTarget),
              defaultOn: Value(item.defaultOn),
              hijriMonth: Value(item.hijriMonth),
              hijriDayFrom: Value(item.hijriDayFrom),
              hijriDayTo: Value(item.hijriDayTo),
              sortOrder: Value(sortOrder),
            ),
          );

      await _db
          .into(_db.ibadahItemTranslations)
          .insert(
            IbadahItemTranslationsCompanion.insert(
              itemId: itemId,
              locale: AppLocaleCode.en,
              title: item.title,
              description: Value(item.description),
              arabicText: Value(item.arabicText),
            ),
          );
    }
  }
}
