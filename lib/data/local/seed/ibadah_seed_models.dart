import '../database/enums.dart';

/// Plain data description of an [IbadahCategories] row, kept separate from
/// Drift's generated companion classes so the catalog itself (see
/// `ibadah_catalog_seed.dart`) reads as plain data, not database code.
class SeedCategory {
  const SeedCategory({required this.code, required this.sortOrder});

  final String code;
  final int sortOrder;
}

/// Plain data description of one catalog item and its English translation.
///
/// Urdu/Arabic titles are intentionally left out of the seed for now — the
/// product spec (docs/aamaal-nama-plan-and-requirements.md, section 9)
/// requires religious content to be translated by native speakers and
/// signed off by a scholar, never machine-translated. [arabicText] is the
/// exception: it's only ever the authentic Arabic wording already quoted
/// in the spec (e.g. "أستغفر الله"), never a translation produced here.
class SeedItem {
  const SeedItem({
    required this.code,
    required this.categoryCode,
    required this.inputType,
    required this.scheduleType,
    required this.title,
    this.description,
    this.arabicText,
    this.defaultTarget,
    this.defaultOn = false,
    this.hijriMonth,
    this.hijriDayFrom,
    this.hijriDayTo,
  });

  final String code;
  final String categoryCode;
  final IbadahInputType inputType;
  final ScheduleType scheduleType;
  final String title;
  final String? description;
  final String? arabicText;
  final int? defaultTarget;
  final bool defaultOn;
  final int? hijriMonth;
  final int? hijriDayFrom;
  final int? hijriDayTo;
}
