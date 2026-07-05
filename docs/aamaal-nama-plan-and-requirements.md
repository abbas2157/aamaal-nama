# Aamaal Nama — App Plan & Requirements (v2 — Expanded)

**App Name:**
- English: Aamaal Nama
- Urdu: اعمال نامہ
- Arabic: سِجِلُّ الأعمال (Sijill al-A'maal — "Record of Deeds")

**Tagline:** "Your daily book of deeds" / آپ کا روزانہ اعمال نامہ / سجلّ أعمالك اليومي

---

## 1. Vision & Purpose

Aamaal Nama is a complete ibadah (worship) companion that tracks **daily, weekly (Jumu'ah), monthly, and Islamic-calendar-based** acts of worship. The user checks off each ibadah as they complete it, and the app generates reports — a personal "book of deeds." The app is fully aware of the **Hijri calendar**, so it automatically shows the right checklist for Ramadan, Eid, Muharram, Dhul-Hijjah, and every Islamic month.

**Languages:** English, Urdu, Arabic (full RTL support).

---

## 2. THE IBADAH CATALOG (Complete Trackable Items)

Every item below is a checkbox (some with counters/targets). Users can enable/disable any item in Settings so the checklist never feels overwhelming. Defaults marked ✅ are on for new users; the rest are optional (⭕).

### 2.1 Daily — Salah (Namaz)

| Item | Type | Notes |
|---|---|---|
| Fajr ✅ | Checkbox + status | On time / Late (Qaza) / With Jamaat |
| Zuhr ✅ | Checkbox + status | Same |
| Asr ✅ | Checkbox + status | Same |
| Maghrib ✅ | Checkbox + status | Same |
| Isha ✅ | Checkbox + status | Same |
| Witr ✅ | Checkbox | After Isha |
| Sunnah Mu'akkadah ⭕ | Checkbox per prayer | 2 Fajr, 4+2 Zuhr, 2 Maghrib, 2 Isha |
| Tahajjud ⭕ | Checkbox | Night prayer |
| Ishraq ⭕ | Checkbox | After sunrise |
| Chasht / Duha ⭕ | Checkbox | Mid-morning |
| Awwabin ⭕ | Checkbox | After Maghrib |
| Salat-ut-Tasbeeh ⭕ | Checkbox | Weekly/occasional |
| Qaza prayers made up ⭕ | Counter | For missed-prayer recovery plan |

### 2.2 Daily — Zikr & Azkar

| Item | Type | Notes |
|---|---|---|
| Morning Azkar ✅ | Checkbox | أذكار الصباح — after Fajr |
| Evening Azkar ✅ | Checkbox | أذكار المساء — after Asr/Maghrib |
| Tasbeeh Fatimi after each Salah ✅ | Checkbox | SubhanAllah 33, Alhamdulillah 33, Allahu Akbar 34 |
| Istighfar ✅ | Counter (target 100) | أستغفر الله |
| Darood Sharif ✅ | Counter (target 100) | Extra target on Friday |
| Kalima Tayyibah ⭕ | Counter | لا إله إلا الله |
| SubhanAllahi wa bihamdihi ⭕ | Counter (target 100) | Hadith: sins forgiven even if like sea foam |
| La hawla wa la quwwata illa billah ⭕ | Counter | Treasure of Paradise |
| Ayat-ul-Kursi after each Salah ⭕ | Checkbox | |
| Custom Zikr ⭕ | User-defined counter | Any zikr + any target |

### 2.3 Daily — Quran

| Item | Type | Notes |
|---|---|---|
| Quran recitation ✅ | Checkbox + pages/ruku/juz count | Optional khatm goal (e.g. 30 days) |
| Quran translation / Tafseer reading ⭕ | Checkbox | Understanding the Quran |
| Hifz revision (Manzil) ⭕ | Checkbox | For Huffaz |
| Ayat-ul-Kursi before sleep ⭕ | Checkbox | |
| Last 2 Ayahs of Surah Baqarah ⭕ | Checkbox | At night |
| Surah Mulk before sleep ⭕ | Checkbox | Protection from grave punishment |
| Surah Sajdah + Mulk at night ⭕ | Checkbox | Sunnah before sleeping |
| Surah Yaseen (morning) ⭕ | Checkbox | |
| Surah Waqi'ah (evening) ⭕ | Checkbox | |

### 2.4 Daily — Sadaqah & Good Deeds

| Item | Type | Notes |
|---|---|---|
| Sadaqah ✅ | Checkbox + optional amount (private) | Any charity, even small |
| Helped someone / act of kindness ⭕ | Checkbox | Smile, help, remove harm from path |
| Fed someone / gave water ⭕ | Checkbox | |
| Dua for parents ✅ | Checkbox | رَبِّ ارْحَمْهُمَا |
| Visited the sick / kept ties (Silah Rahmi) ⭕ | Checkbox | |
| Spread Salam ⭕ | Checkbox | |

### 2.5 Daily — Sunnah Lifestyle & Self-Accountability

| Item | Type | Notes |
|---|---|---|
| Miswak ⭕ | Checkbox | |
| Slept with Wudu ⭕ | Checkbox | |
| Daily Masnoon Duas ⭕ | Checkbox | Eating, entering home, sleeping, waking |
| Islamic learning (Hadith / Seerah / Fiqh) ⭕ | Checkbox | "Hadith of the day" shown in-app |
| Guarded tongue (no backbiting/lying) ⭕ | Checkbox | Self-accountability (Muhasabah) |
| Lowered gaze / avoided sin ⭕ | Checkbox | Private self-check |
| Night Muhasabah (self-review before sleep) ⭕ | Checkbox | |

### 2.6 Weekly — Jumu'ah (Friday) Checklist ✅

The app **automatically shows a special Friday section** every Jumu'ah:

- Ghusl (Friday bath)
- Clean/best clothes + perfume (attar)
- Cutting nails
- Going early to the Masjid
- Jumu'ah prayer in congregation
- Listening to the Khutbah attentively
- **Surah Kahf** recitation
- **Abundant Darood** (higher counter target, e.g. 300–1000)
- Dua in the last hour before Maghrib (hour of acceptance)

### 2.7 Weekly / Monthly — Sunnah Fasting

- Monday fast ⭕
- Thursday fast ⭕
- **Ayyam-e-Beez** (13, 14, 15 of every Hijri month) ⭕ — app auto-detects these dates from the Hijri calendar and reminds the user

---

## 3. ISLAMIC MONTHS — Hijri Calendar Awareness (Key Feature)

The app tracks the **Hijri date continuously** and automatically activates the right seasonal checklist. Each month shows a short "What to do this month" guide (in all 3 languages).

### 3.1 Month-by-Month Ibadah Map

**1. Muharram (محرم)** — Sacred month
- Fasting on **9th & 10th (Ashura)** — dedicated checkboxes with reminders
- Extra Sadaqah on Ashura
- Increased Nafl fasting (best fasting after Ramadan)
- Note in app: sanctity of sacred months, avoid sins

**2. Safar (صفر)**
- Normal daily tracking; app dispels superstitions with an educational note

**3. Rabi' al-Awwal (ربيع الأول)**
- Increased **Darood Sharif** (raised target suggestion)
- **Seerah study checklist** (read about the life of the Prophet ﷺ)

**4–6. Rabi' al-Thani, Jumada al-Ula, Jumada al-Akhirah**
- Standard tracking; consistency reminders ("deeds most beloved are consistent ones")

**7. Rajab (رجب)** — Sacred month
- Extra Istighfar & Nafl fasting
- Sacred-month sanctity reminder

**8. Sha'ban (شعبان)**
- **Frequent Sunnah fasting** (the Prophet ﷺ fasted most in Sha'ban) — fasting tracker highlighted
- **15th Sha'ban** night worship checkbox
- "Prepare for Ramadan" checklist: Qaza fasts of last Ramadan completed, Quran goal set, Ramadan planner opened

**9. RAMADAN (رمضان) — Full Ramadan Mode 🌙**
The entire app switches to Ramadan mode:
- **Fasting tracker** — checkbox per day + Qaza/exemption marking (travel, illness, etc.)
- **Suhoor** eaten (Sunnah) + Suhoor time countdown
- **Iftar dua** + Iftar time countdown
- **Taraweeh** — checkbox per night (8/20 tracked as user prefers)
- **Quran Khatm planner** — auto-divides remaining Quran across remaining days
- Feeding a fasting person (Iftar to others) ⭕
- Extra Sadaqah daily ⭕
- **Last 10 Nights mode:** Laylatul-Qadr dua (اللهم إنك عفو…), odd-night extra worship, night ibadah checklist
- **I'tikaf** tracking (intention, days completed)
- **Zakat** payment reminder & checkbox (many pay in Ramadan)
- **Sadaqat-ul-Fitr (Fitrana)** — must-do checkbox before Eid prayer
- **Ramadan Report:** fasts completed, Taraweeh nights, Quran progress, khatm achieved

**10. Shawwal (شوال)**
- **Eid-ul-Fitr checklist** (see 3.2)
- **6 Fasts of Shawwal** — tracker with counter (0/6), flexible dates, reward note ("like fasting the whole year")

**11. Dhul-Qa'dah (ذو القعدة)** — Sacred month
- Sanctity reminder; Hajj preparation notes for intending pilgrims

**12. Dhul-Hijjah (ذو الحجة)** — Sacred month
- **First 10 Days mode** (best days of the year):
  - Daily fasting checkboxes (1st–9th) ⭕
  - **Day of Arafah fast (9th)** ✅ — highlighted, "wipes sins of two years"
  - Increased Takbeer, Tahleel, Tahmeed counters
  - Not cutting hair/nails for the one intending Qurbani (reminder from 1st Dhul-Hijjah)
- **Eid-ul-Adha checklist** (see 3.2)
- **Qurbani (Udhiyah)** — checkbox + notes
- **Takbeer-e-Tashreeq** after every Fard prayer from Fajr of 9th to Asr of 13th — auto-appears on those days ✅
- **Hajj mode ⭕** (for pilgrims): step-by-step Hajj day checklists (Ihram, Mina, Arafah, Muzdalifah, Rami, Tawaf, Sa'i)

### 3.2 Eid Checklists (auto-shown on Eid days)

**Eid-ul-Fitr (1 Shawwal):**
- Sadaqat-ul-Fitr paid before Eid prayer (carried over from Ramadan mode if unchecked)
- Ghusl
- Best clothes + perfume
- Eating dates (odd number) **before** leaving for prayer
- Takbeerat on the way
- Eid prayer + Khutbah
- Taking a different route home
- Eid greetings & keeping family ties

**Eid-ul-Adha (10 Dhul-Hijjah):**
- Ghusl, best clothes
- **Not eating before Eid prayer** (Sunnah: eat first from Qurbani after)
- Takbeerat loudly on the way
- Eid prayer + Khutbah
- **Qurbani** performed / arranged
- Distributing Qurbani meat (family / relatives / poor)
- Takbeer-e-Tashreeq continues

### 3.3 Hijri Calendar Features

- **Dual calendar everywhere:** Hijri + Gregorian date on every screen, localized in EN/UR/AR
- **Full Hijri calendar view** with important dates pre-marked (Ashura, 15 Sha'ban, Ramadan, Laylatul-Qadr nights, both Eids, Arafah, Ayyam-e-Beez of every month, sacred months shaded)
- **Moon-sighting adjustment:** user can shift Hijri date ±1–2 days to match local moon sighting / local announcement (critical for Pakistan, India, Saudi differences)
- **New month notification:** "Muharram has begun 🌙 — here's what to do this month"
- **Sacred months indicator** (Muharram, Rajab, Dhul-Qa'dah, Dhul-Hijjah)
- **Annual Islamic events reminder timeline**

---

## 4. Reports & Statistics

- **Daily:** completion % ring (e.g. 12/15 items)
- **Weekly:** bar chart per day; Jumu'ah checklist completion highlighted
- **Monthly:** calendar heat-map (Hijri or Gregorian view toggle)
- **Ramadan Report:** fasts, Taraweeh, Quran khatm, last-10-nights performance — shareable summary card
- **Dhul-Hijjah Report:** first-10-days performance
- **Yearly Aamaal Nama:** total prayers (on time / jamaat), total Darood & Istighfar counts, Quran khatms, fasts kept, Sadaqah days — the user's annual "book of deeds"
- **Streaks:** per item (e.g. Fajr 40 days) + overall streak
- Export any report as **PDF / image**

---

## 5. Reminders & Notifications

- 5 prayer times (location-based, method selectable: Karachi, Umm al-Qura, MWL, ISNA; Hanafi/Shafi Asr)
- Morning & Evening Azkar
- Friday: Ghusl, Surah Kahf, Darood, last-hour dua
- Monday/Thursday & Ayyam-e-Beez fasting (night-before reminder for Suhoor)
- Ramadan: Suhoor ending, Iftar, Taraweeh, last-10-nights
- Islamic date events: Ashura, 15 Sha'ban, 1 Ramadan, Arafah, Eids, Takbeer-e-Tashreeq days
- End-of-day: "3 items remaining in today's Aamaal Nama"

---

## 6. Languages & Localization

- Full UI in **English, Urdu, Arabic** with complete **RTL layouts** for Urdu/Arabic
- Fonts: Noto Nastaliq Urdu, Amiri/Noto Naskh Arabic, clean Latin font
- All Azkar shown as: **Arabic text + transliteration + translation** (UR/EN)
- Hijri month names localized (محرم / Muharram / محرّم) and numerals per locale

---

## 7. Screen Map

1. **Onboarding** — language → location → notifications → select ibadaat (with sensible defaults)
2. **Home / Today** — Hijri+Gregorian date, next prayer countdown, today's checklist grouped (Salah / Zikr / Quran / Deeds / Seasonal), completion ring
3. **Tasbeeh Counter** — full-screen counter, targets, vibration
4. **Hijri Calendar** — month view, marked events, tap a date to view/edit
5. **Seasonal Hub** — current month's guide + special checklists (Ramadan mode, Dhul-Hijjah mode, Eid day, Jumu'ah)
6. **Reports** — Week / Month / Ramadan / Year tabs, streaks, PDF export
7. **Azkar Library** — morning/evening azkar & duas with audio (v2)
8. **Settings** — language, prayer method, Hijri adjustment, manage items, backup, privacy

---

## 8. Technical Requirements

- **Framework:** Flutter (best single-codebase RTL + localization support)
- **Local DB:** SQLite (Drift/Isar) — offline-first; worship data is private
- **Prayer times:** adhan-dart (local calculation)
- **Hijri:** hijri package + manual offset setting (moon-sighting)
- **Notifications:** flutter_local_notifications + exact alarms + timezone
- **Charts:** fl_chart; **PDF export:** pdf package
- **Optional sync:** Firebase/Supabase (email/Google/Apple sign-in)
- **Localization:** .arb files (en, ur, ar)
- Android 8+, iOS 14+; app size ≤ ~45 MB; checklist tap response < 100 ms

**Data model additions for v2:**
- `IbadahItem.schedule`: daily | friday | mon_thu | ayyam_beez | hijri_month(n) | hijri_date(m,d) | date_range(hijri) | eid_fitr | eid_adha | ramadan | last_10_nights | tashreeq_days
- `HijriEvent` table: eventId, hijriMonth, hijriDay(s), localized name, linked checklist
- This makes the seasonal engine data-driven — new events can be added without app updates

---

## 9. Religious Accuracy Requirements

- All Arabic texts verified letter-by-letter by qualified scholars before release
- Fiqh-sensitive items (Taraweeh count, Witr method, fast timings) kept **neutral and configurable** — the app tracks, it does not rule
- Urdu/Arabic translations by native speakers; no raw machine translation for religious content
- Encouraging tone always — missed items shown neutrally, never shaming
- Educational notes referenced from authentic sources (Quran & Sahih Hadith), reviewed by a scholar

---

## 10. Development Plan

**Phase 0 — Design (3 weeks):** wireframes for all 3 languages (RTL-first), ibadah catalog finalized with scholar review, branding

**Phase 1 — Core MVP (7–9 weeks):** checklist engine + local DB, prayer times & notifications, Tasbeeh counter, Hijri calendar engine with adjustment, localization

**Phase 2 — Seasonal Engine (4–5 weeks):** Jumu'ah auto-checklist, Ayyam-e-Beez detection, Ramadan mode, Dhul-Hijjah/Eid/Muharram checklists, month guides

**Phase 3 — Reports & Polish (3–4 weeks):** charts, heat-maps, streaks, Ramadan report, PDF export

**Phase 4 — Testing & Release (3 weeks):** native-speaker testing (EN/UR/AR), scholar content review, store submission — **ideally launch 2–3 months before Ramadan** for maximum adoption

**Post-launch:** Azkar library with audio, widgets, Hajj mode, cloud sync, Apple Watch

**Total MVP estimate: ~4.5–5.5 months** (1 developer + 1 designer)

---

## 11. Monetization & Success

- Recommended: free core forever (Sadaqah Jariyah spirit) + optional one-time "Supporter" unlock (themes, widgets, PDF export); **no ads**
- Key metrics: D7/D30 retention, average checklist completion, 7-day streak %, Ramadan-season growth, ≥4.5 rating in all 3 language markets

---

## 12. Risks & Mitigations

| Risk | Mitigation |
|---|---|
| Hijri date mismatch with local moon sighting | Manual ±1–2 day adjustment + regional presets |
| Checklist feels overwhelming | Smart defaults, everything else opt-in, grouped UI |
| Fiqh differences (Taraweeh 8/20, Witr, fast times) | Configurable, neutral wording, no rulings |
| Religious text errors | Mandatory scholar sign-off each release |
| RTL bugs in Urdu/Arabic | RTL-first design + native-speaker device testing |
| Notification failures (Android battery savers) | Exact alarms + user guidance to whitelist |
