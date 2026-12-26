# SAFELY — Know Your Rights. Stay Safe.

SAFELY is a complete, **offline-first Flutter Android app** that helps people in India learn about their safety and legal rights in **English and Tamil**. It combines practical topic guides, bookmarks, progress tracking, quizzes and official emergency helplines in one calm, accessible Material 3 experience.

> **SAFELY is an educational awareness app, not a law firm, not legal advice and not an emergency response service.** In an immediate emergency, call **112** directly. For legal advice about your situation, consult a qualified lawyer or your District Legal Services Authority (DLSA).

---

## 1. What is included

| Area | Details |
| --- | --- |
| App name / tagline | **SAFELY** / “Know Your Rights. Stay Safe.” |
| Stack | Flutter 3.50+, Dart 3.14+, Material 3, Provider, SQLite via `sqflite`, `shared_preferences` |
| Languages | English (`en`) and Tamil (`ta`) throughout the UI and all learning content |
| Connectivity | Fully offline learning. No backend, login, cloud sync, analytics or ads |
| Database | `safely.db`, schema version `1`, 7 required tables + `app_meta` seed version |
| Content | **10 categories**, **40 bilingual topics**, **60 bilingual quiz questions**, **12 bilingual safety tips** |
| Content review date | **23 December 2026** (`2026-12-23`), displayed on every topic |
| Themes | Light and dark Material 3 themes with brand colours Navy `#123B65`, Sky `#2196F3`, background `#F7F9FC` |
| Branding | Custom SAFELY shield-with-checkmark logo, Android launcher icons and notification icon |
| Target platform | Android (minSdk from Flutter defaults, compileSdk 37). A generic `web/` scaffold is present but is not part of the delivered offline product. |

### Screens

1. **Splash** — branded launch screen that opens the local database and seeds content if needed.
2. **Onboarding** — 3 pages with **Skip** on every page, **Next**, and **Get Started** on the final page.
3. **Home dashboard** — greeting, search bar, progress card, quiz and emergency shortcuts, daily safety tip, featured topic, continue/start learning card, all category tiles and bottom navigation.
4. **Safety Categories** — searchable category list with per-category progress.
5. **Category Topics** — category description + progress + all topics in that category.
6. **Topic Details** — title, introduction, meaning, important rights, real-life example, recommended actions, lawful next steps, safety precautions, official references, last-reviewed date, bookmark button, completion button, disclaimer and a quiz shortcut.
7. **Quiz** — category selection, 6 shuffled questions per attempt, four options, instant correct/incorrect feedback, explanation after every answer, score percentage, retake, back to quiz, answer review and recent attempt history.
8. **Emergency Help** — prominent **112** card plus **181**, **1098**, **1930**, additional official helplines, call confirmation dialog and a clear notice that SAFELY is not an emergency response service.
9. **Search** — offline search across English/Tamil titles, category names and keywords.
10. **Bookmarks** — saved topics, persisted in SQLite.
11. **Settings** — language, appearance/theme, daily notification reminder, learning progress, About, Privacy Policy, Disclaimer and app version.
12. **Learning Progress** — completed topics, percentage, quiz attempts, best score and progress links into topics.

### Bottom navigation

`Home` · `Learn` · `Quiz` · `Saved` · `Emergency`

Settings and Learning Progress are reachable from the header shortcuts on the primary screens.

### Emergency helplines shown

| Number | Service | Purpose |
| --- | --- | --- |
| **112** | ERSS Emergency Response | Police, fire, ambulance and immediate emergencies across India |
| **181** | Women Helpline | Support for women facing violence, harassment or distress |
| **1098** | Child Helpline | Care and protection for children in danger or need |
| **1930** | Cyber Fraud Helpline | Report online financial fraud quickly |
| 15100 | NALSA / legal aid | Free legal aid information (additional) |
| 14567 | Elder Line | Support for senior citizens (additional) |
| 1915 | National Consumer Helpline | Consumer grievances (additional) |
| 14416 | Tele-MANAS | Mental health support (additional) |

Every call is **explicitly confirmed in a dialog** before the phone dialer is opened. SAFELY never places a call automatically, never sends your location and never contacts anyone on your behalf. Helpline numbers and services can change; verify current details with official government sources.

---

## 2. Content and legal care

- All 10 categories, 40 topics, 60 quiz questions and 12 tips are stored as bilingual seed data and loaded into SQLite on first launch.
- Content is **India-specific**, referencing the Constitution of India, NALSA, the Ministry of Women and Child Development, Cyber Crime Portal, Consumer Helpline, ERSS 112, Motor Vehicles Act, BNS/BNSS where relevant, and other official sources.
- Each topic stores **official reference names and root-level official URLs**. References are shown as selectable text for transparency and offline reading.
- Each topic distinguishes **rights**, **practical advice**, **lawful procedures**, **safety precautions** and **legal disclaimers**.
- Every topic stores `last_reviewed = 2026-12-23`; the date is visible in the topic header and footer.
- The app repeatedly states that content is **general awareness only**, may change, and is not a substitute for advice from a qualified lawyer.
- Laws, schemes and helpline numbers change over time. Before relying on the app for a real situation, verify with an official source or a lawyer.

### Editing content safely

- Categories: `lib/database/seed_data/categories_seed.dart`
- Topics: `lib/database/seed_data/topics_*.dart`
- Quiz rows: `lib/database/seed_data/quiz_seed.dart`
- Tips: `lib/database/seed_data/tips_seed.dart`
- Review date and seed version: `lib/utils/constants.dart`
- UI/localized strings: `lib/localization/app_en.arb` and `lib/localization/app_ta.arb`

After changing content, bump `AppConstants.seedVersion`. The seeder updates rows in place and never uses `INSERT OR REPLACE`, so bookmarks, learning progress and quiz history are preserved across content updates. Keep IDs stable when editing existing rows.

---

## 3. Offline architecture

```text
lib/
  main.dart                      App bootstrap, providers, MaterialApp locales/themes
  database/
    database_helper.dart         Schema, FK pragma, queries, search, progress, quiz history
    database_seeder.dart         Versioned, transactional, idempotent seed/upsert
    seed_data/                   Bilingual categories, topics, quizzes, tips
  localization/
    app_en.arb / app_ta.arb      Source ARB files
    generated/                   Generated AppLocalizations (do not edit by hand)
  models/                        Category, Topic, QuizQuestion, QuizResult, SafetyTip, LearningStats
  providers/
    preferences_provider.dart    Language, theme, onboarding, notification preference
    content_provider.dart        Cached offline content, bookmarks, completion, stats, history
    quiz_provider.dart           One quiz attempt, answer state, score saving
  screens/                       All screens listed above
  services/
    launcher_service.dart        Opens tel: and https: external intents
    notification_service.dart    Local 9:00 AM daily reminder
  theme/app_theme.dart           Light/dark Material 3 themes
  utils/                         Constants, brand tokens, formatters
  widgets/                       Logo, reusable cards, banners, topic cards, empty states
test/
  database_helper_test.dart      7 database/content/search/progress tests
  widget_test.dart               7 end-to-end UI and persistence tests
android/
  app/src/main/AndroidManifest.xml
  app/src/main/res/drawable/ic_notification.xml
  app/build.gradle.kts           compileSdk 37, desugaring, release signing
tool/generate_brand_assets.py    Regenerates logo and icon assets from vector design
```

### Database (`safely.db`, version 1)

Required tables: `categories`, `topics`, `bookmarks`, `quiz_questions`, `quiz_results`, `learning_progress`, `safety_tips`. An additional `app_meta` table stores the seed version.

- Foreign keys are enabled on every connection in `onConfigure`.
- All user text is passed through bind parameters.
- Category/topic relationships and user progress use foreign keys with cascade where appropriate.
- `DatabaseSeeder` runs inside a transaction and upserts by primary key.
- Helper methods back category/topic lookups, bookmark toggling, completion, progress aggregation, quiz score saving, quiz history, daily-tip rotation and safe `LIKE` search with wildcard escaping.
- `topic_id`/`category_id` etc. are validated; results join category names in both languages.

### Preferences (`shared_preferences`)

Stored locally on the device:

- `safely_language` — `en` or `ta`
- `safely_theme_mode` — `system`, `light`, `dark`
- `safely_onboarding_complete` — boolean
- `safely_notifications_enabled` — boolean

These are loaded by `PreferencesProvider` on launch and applied immediately to the UI.

### Quiz design

- Each category has 6 bilingual questions (60 total), each with 4 options, a correct index and an explanation.
- Question order is shuffled per attempt; option order stays fixed so `correct_answer` remains valid.
- One question is shown at a time; an option is locked once selected. Correct/incorrect styling and the explanation appear immediately.
- Finishing saves one row in `quiz_results` through `ContentProvider.recordQuizResult`, with `category_id` referencing `categories.id`.
- Because results are linked to a real category, quizzes are **per category**. This keeps history and best scores meaningful and respects the foreign key. Topic Details opens a standalone quiz with a fresh `QuizProvider`, while still saving the attempt to history.
- Percentage is rounded to two decimals in storage and displayed as a rounded integer percentage.

### Daily reminder notifications

- Settings → Notifications toggles a **daily 9:00 AM local reminder** via `flutter_local_notifications` 23.2.0.
- Uses `AndroidScheduleMode.inexactAllowWhileIdle` (no exact-alarm permission required) and repeats daily at 9:00 AM local time.
- On Android 13+, the notification permission is requested when enabling. If permission is denied or scheduling fails, the toggle reverts to off and a localized message is shown.
- A boot receiver reschedules notifications after reboot/update.
- The notification icon is `@drawable/ic_notification`.
- Nonexact alarms may be delayed by Android battery optimizations/Doze. Notifications are entirely local; nothing is sent to a server.

---

## 4. Setup for beginners

### Prerequisites

- **Flutter SDK** compatible with Dart `^3.14.3` (verified with Flutter 3.50.3 / Dart 3.14.3).
- **Android Studio** with Android SDK Platform **37** installed and accepted licenses.
  - `compileSdk = 37` is required by `flutter_local_notifications` 23.
  - JDK 17 is used by the project; Android Studio's bundled JDK works.
- An Android device with USB debugging or an Android emulator.
- No Node.js, backend, database server, API keys or internet connection is needed at runtime.

Check your tools:

```powershell
flutter doctor
flutter --version
adb devices
```

### Get dependencies and run

Run all commands from `D:\ajay_mobileapp\Common-Template-main\Source-Code`:

```powershell
cd D:\ajay_mobileapp\Common-Template-main\Source-Code
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter run
```

- `flutter run` deploys to the connected Android device/emulator.
- The app opens Splash → Onboarding on first launch. After Get Started or Skip, Home opens directly on later launches.
- To clear app data during testing: Android Settings → Apps → SAFELY → Storage → Clear data (or uninstall the app). This resets onboarding, preferences, bookmarks, progress and history.

### Regenerating localization

Edit **both** ARB files together, then run:

```powershell
flutter gen-l10n
```

Generated files live in `lib/localization/generated/`. Do not edit them manually. `l10n.yaml` uses `AppLocalizations` with non-null getters.

---

## 5. Testing

```powershell
flutter analyze
flutter test
```

Individual suites:

```powershell
flutter test test\database_helper_test.dart
flutter test test\widget_test.dart
```

Verified in this workspace:

- `flutter analyze` → **No issues found**
- `flutter test` → **All tests passed (14 tests)**
  - 7 database tests: schema/FK enforcement, seed counts, bilingual content integrity, category distribution, search escaping/bilingual search, bookmarks/completion/quiz aggregates, daily-tip rotation and idempotent reseed preserving user data.
  - 7 widget tests (390×844 mobile viewport): onboarding Next/Get Started, onboarding Skip + persist, Home sections/shortcuts, Search → Topic Details → bookmark/completion → Saved tab, full 6-question quiz/score/history/retake, Emergency helplines + call confirmation dialog, Settings theme + Tamil + notification-preference persistence + legal/version display.

### Why tests work offline

`sqflite_common_ffi` is a dev dependency used by the Dart VM test runner. Its `sqlite3` hook is configured in `pubspec.yaml` with:

```yaml
hooks:
  user_defines:
    sqlite3:
      source: system
      name:
        windows: winsqlite3
        default: sqlite3
```

This tells the test runner to use the operating system's SQLite library instead of downloading prebuilt binaries. It does **not** affect the Android app, which uses Android's platform SQLite through `sqflite`.

No emulator or physical device was attached in the build environment, so runtime verification used Flutter widget/integration tests and a compiled release APK rather than a hardware UI run.

---

## 6. Build the release APK

```powershell
cd D:\ajay_mobileapp\Common-Template-main\Source-Code
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release
```

The APK is written to:

```text
build\app\outputs\flutter-apk\app-release.apk
```

A copy of the built APK is placed in the sibling deliverable folder:

```text
D:\ajay_mobileapp\Common-Template-main\apk\SAFELY-1.0.0.apk
```

Install it on a connected Android device:

```powershell
adb install -r ..\apk\SAFELY-1.0.0.apk
```

Or copy the APK to your phone and open it after allowing installation from that file manager.

### Release signing

`android/app/build.gradle.kts` reads signing details from `android/key.properties` when present and uses the release keystore `android/app/safely-release.jks`; otherwise it falls back to the debug signing config so a fresh checkout can still build.

The workspace includes a generated local release keystore (`android/app/safely-release.jks`) and `android/key.properties` (alias `safely`) so the delivered APK is signed consistently and can be installed. **Treat these files as secrets.**

For your own production/Play Store release:

1. Create your own keystore and back it up safely:

   ```powershell
   keytool -genkeypair -v -keystore android\app\safely-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias safely
   ```

2. Update `android/key.properties`:

   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=safely
   storeFile=safely-release.jks
   ```

3. Never commit `key.properties` or `*.jks` (they are ignored by `.gitignore`). Losing the keystore means you cannot sign updates for the same app ID unless Play App Signing key reset is available.

To build an Android App Bundle for Play Console instead:

```powershell
flutter build appbundle --release
```

### Android configuration notes

- Application ID / namespace: `com.safely.safely`.
- `compileSdk = 37` for `flutter_local_notifications` 23.
- `kotlin.incremental=false` in `android/gradle.properties` avoids a Kotlin 2.4 cache failure when the project (`D:`) and the pub cache (`C:`) are on different Windows drives.
- Core library desugaring enabled with `com.android.tools:desugar_jdk_libs:2.1.4`.
- Manifest permissions: `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED`.
- Manifest `<queries>` for `tel:` dialing and `https:` browser links.
- Scheduled notification receiver and boot receiver are declared in `AndroidManifest.xml`.
- `android:allowBackup="false"` keeps bookmarks/progress local to the device.

---

## 7. Privacy and safety summary

- **No account, no network calls, no ads, no analytics.** Everything works without internet after installation.
- Content and quiz questions are compiled into the app and seeded into a local SQLite database (`safely.db`).
- Preferences are stored in Android `SharedPreferences`; learning data stays in the app's private SQLite database.
- Clearing app data or uninstalling removes all local data.
- External links and phone calls only launch through the device's browser/dialer after user action (calls require explicit confirmation).
- SAFELY does not determine whether a situation is an emergency, does not provide legal representation, does not guarantee any legal outcome, and does not replace official helplines, police, courts, lawyers or medical services.
- For immediate danger call **112**. For free legal aid information call **15100** or contact your District Legal Services Authority.

---

## 8. Troubleshooting

| Problem | Fix |
| --- | --- |
| Gradle says plugin requires Android SDK 37 | Install Android SDK Platform 37 in Android Studio SDK Manager; keep `compileSdk = 37` in `android/app/build.gradle.kts`. |
| `flutter doctor` shows Android licenses missing | Run `flutter doctor --android-licenses` and accept. |
| JDK/Gradle version errors | Use Android Studio's bundled JDK (JDK 17+) or set `JAVA_HOME` to a JDK 17+ installation; do not use very old Java. |
| `Could not close incremental caches` / `different roots` in Kotlin compile | Caused by the pub cache and project living on different Windows drives. Keep `kotlin.incremental=false` in `android/gradle.properties`; do not remove it. |\n| Build cache/offline dependency issues | Run `flutter pub get`, then retry; Gradle dependencies may need one online download if not cached. |
| Notification toggle turns off immediately | On Android 13+ allow notification permission when prompted. If permanently denied, enable notifications for SAFELY in Android Settings → Apps → SAFELY → Notifications. Battery saver/Doze may delay the 9:00 AM reminder. |
| Notification not visible | Check the app's notification channel “Daily safety tips” is enabled, and that the device is not in silent mode. |
| App data looks stale after editing seed content | Increase `AppConstants.seedVersion` in `lib/utils/constants.dart`, rebuild/reinstall, or clear app data. Existing user bookmarks/progress are preserved by in-place upserts. |
| Search returns nothing | Search works on localized titles, category names and topic keywords; try a shorter word or switch language. |
| APK install fails with signature conflict | Uninstall any older SAFELY build (`adb uninstall com.safely.safely`) before installing the new APK. |
| `flutter test` tries to download native sqlite3 binaries | Ensure the `hooks.user_defines.sqlite3` block remains in `pubspec.yaml`; tests are configured to use the system SQLite library. |
| Tamil appears as boxes | Use a device with Tamil font support or keep the bundled `NotoSansTamil` font assets in `assets/fonts/`; do not remove the font entry in `pubspec.yaml`. |
| No Android device found | Enable Developer Options → USB debugging, accept the RSA prompt, run `adb devices`; or create/boot an Android emulator in Android Studio. |

---

## 9. Verified build and deliverables

- Flutter analyze: clean
- Automated tests: 14 passing (7 database + 7 widget)
- Release APK: `..\apk\SAFELY-1.0.0.apk`
  - Package: `com.safely.safely`
  - Version: `1.0.0` (version code `1`)
  - Size: 60,630,012 bytes (~57.8 MB)
  - compileSdk 37, targetSdk 36
  - Signed with `android/app/safely-release.jks` via `android/key.properties`
  - Verified with `apksigner`: APK Signature Scheme v2 valid; signer `CN=SAFELY, OU=Mobile, O=SAFELY, L=Chennai, ST=Tamil Nadu, C=IN`; certificate SHA-256 `cb11532d6530662927119128b5c2a97589590f10c21eac5ff20c431b14c54f60`
  - SHA-256 of APK file: `8CF970C16BD5A1BFFA21AFE485B8A92D8212C344B3EB07FBAD3C9F8B2CCA1AE2`
- Brand assets: `assets/images/safely_app_icon.png`, `assets/images/safely_shield.png`, `assets/images/safely_shield.svg`, generated Android/icons
- Original scaffold notes: `README.template.md`

**Reminder:** SAFELY is an awareness and education tool. It is not an emergency responder, law firm or substitute for professional legal advice. In an emergency, call 112.
