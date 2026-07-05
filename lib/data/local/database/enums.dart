/// Enums shared by the Drift tables.
///
/// Stored as text in SQLite (via `textEnum`) rather than integers, so the
/// database stays human-readable when inspected directly.
library;

/// How a single ibadah item is logged by the user.
enum IbadahInputType {
  /// Simple done / not-done toggle.
  checkbox,

  /// Done, but with a status (on time / late / with jamaat) — used for Salah.
  status,

  /// A running count against a target, e.g. Istighfar 100x.
  counter,

  /// A free numeric value, e.g. Quran pages read.
  countValue,
}

/// When an ibadah item should appear on the checklist.
///
/// Mirrors `ibadah_items.schedule_type` in the backend spec — this is what
/// makes the seasonal engine (Ramadan mode, Jumu'ah, Eid, ...) data-driven.
enum ScheduleType {
  daily,
  friday,
  monThu,
  ayyamBeez,
  hijriDate,
  hijriRange,
  ramadan,
  last10Nights,
  tashreeq,
  eidFitr,
  eidAdha,
}

/// Result recorded for a single day's entry of a Salah-type item.
enum EntryStatus { done, late, jamaat, missed, exempt }

/// Type of a fully user-defined (custom) item.
enum CustomItemType { checkbox, counter }

/// The three languages Aamaal Nama ships with.
enum AppLocaleCode { en, ur, ar }
