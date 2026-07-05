# Aamaal Nama — Step-by-Step Build Plan

**Companion to:** `aamaal-nama-plan-and-requirements.md` (product spec) and `aamaal-nama-backend-laravel-mysql.md` (backend spec).

---

## Confirmed Architecture Decisions

- **State management:** Riverpod
- **Local database:** Drift (SQLite) — schema mirrors the MySQL schema in the backend doc so sync stays simple
- **Backend:** Laravel 11 + MySQL 8 + Sanctum, built and deployed as a **separate repository** from this Flutter app
- **Calendar/prayer engines:** `hijri` package + `adhan_dart`, computed on-device
- **Brand colors (from logo):** deep navy background, gold accent/borders, green for progress/success states — used as the Material theme seed

---

## Phase 0 — Foundations

1. Clean the scaffold — replace the default counter `main.dart`; set up folder structure:
   ```
   lib/
     app/            (MaterialApp, theming, routing)
     core/           (constants, extensions, utils)
     l10n/           (.arb files: en, ur, ar)
     data/
       local/        (Drift database, DAOs, tables)
       models/
     features/
       onboarding/
       home/
       tasbeeh/
       hijri_calendar/
       seasonal/
       reports/
       settings/
     shared/         (widgets, theming)
   ```
2. Add core packages: `flutter_riverpod`, `drift` + `drift_dev`/`sqlite3_flutter_libs`, `hijri`, `adhan_dart`, `flutter_localizations`, `intl`, `flutter_local_notifications`, `fl_chart`, `pdf`/`printing`, `go_router`.
3. Theming + branding — extract palette from the logo, build `ThemeData` (light/dark), add the app icon (`flutter_launcher_icons`), splash screen.
4. Localization scaffolding — wire `.arb` files for en/ur/ar, verify RTL renders correctly with a placeholder screen.
5. Drift schema v1 — translate section 2 of the backend doc into local Drift tables: `ibadah_categories`, `ibadah_items`, `ibadah_item_translations`, `user_items`, `daily_entries`, `hijri_events`, `hijri_event_translations`.
6. Seed data — hardcode the v1 ibadah catalog (from the plan doc's tables) as a local seeder/migration so the app is usable before any backend exists.

## Phase 1 — Core MVP (offline, no backend)

1. Onboarding flow: language → location (for prayer times) → notification permission → select ibadaat (with ✅/⭕ defaults from the catalog).
2. Home/Today screen: Hijri+Gregorian date header, next-prayer countdown, grouped checklist (Salah/Zikr/Quran/Deeds/Sunnah), completion ring.
3. Checklist engine: Riverpod providers reading/writing Drift `daily_entries`, tap-to-toggle checkbox/status/counter inputs, <100ms response.
4. Tasbeeh counter screen with targets + vibration.
5. Hijri calendar engine: `hijri` package + manual ±1–2 day offset setting, calendar view with marked events (static data for now).
6. Prayer time engine: `adhan_dart`, method + Asr madhab settings.
7. Notifications: prayer times, morning/evening azkar, end-of-day reminder.

## Phase 2 — Seasonal Engine

1. Data-driven schedule resolver: given today's Hijri date, compute which `schedule_type` items are active (`daily`, `friday`, `mon_thu`, `ayyam_beez`, `hijri_date`, `hijri_range`, `ramadan`, `last_10_nights`, `tashreeq`, `eid_fitr`, `eid_adha`).
2. Jumu'ah auto-checklist, Ayyam-e-Beez detection, Muharram/Ashura, Sha'ban prep, Ramadan mode (Suhoor/Iftar countdowns, Taraweeh, Khatm planner, Last-10-Nights, I'tikaf, Zakat, Fitrana), Shawwal 6 fasts, Dhul-Hijjah first-10-days + Eid checklists + Takbeer-e-Tashreeq.
3. Month guide content screens ("What to do this month") in all 3 languages.

## Phase 3 — Reports & Polish

1. Daily/weekly/monthly views via `fl_chart` (completion ring, bar chart, heat-map).
2. Streak calculation service (per-item + overall).
3. Ramadan/Dhul-Hijjah/Yearly report screens.
4. PDF/image export via `pdf`/`printing`.

## Phase 4 — Backend (separate Laravel repo)

Built in parallel once Phase 1 stabilizes, following the backend doc's own build order:

1. `laravel new aamaal-nama-backend`, migrations/seeders for the full catalog in 3 languages.
2. Sanctum + `/auth/google`, `/auth/apple` (server-side ID-token verification) + `/me`.
3. `/catalog` + `/hijri-events` with version-based delta fetch.
4. `/sync` endpoint (push/pull, last-write-wins, tombstones) — with feature tests.
5. Reports endpoints + PDF, then Filament admin panel for scholar-reviewed content editing.
6. Backups, rate limiting, GDPR export/delete endpoints.
7. Wire the Flutter app's sync layer against it last — guest mode must keep working with zero backend the whole time.

## Phase 5 — Testing & Release

Native-speaker QA (EN/UR/AR), scholar sign-off on religious text, RTL device testing, store submission — target launch 2–3 months before Ramadan per the product doc.

---

## Immediate Next Action

Start with **Phase 0, steps 1–3**: restructure `lib/`, add the core packages to `pubspec.yaml`, and build the themed shell with the logo as the app icon.
