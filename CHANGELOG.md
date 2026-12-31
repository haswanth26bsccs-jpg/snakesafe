# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [f7d5112] - 2026-12-31 15:46:52 IST

- **Progression**: `2f53d66` --> `ee1abaf` --> `f7d5112`
- **Old Commit Hash**: `2f53d66`
- **New Commit Hash**: `f7d5112`
- **Timestamp (IST)**: `2026-12-31 15:46:52 IST`
- **Commit Message**: `Species Information and Venom Classification`

### Progression Summary
Replaced the catalog's binary venom flag with medically significant, venomous-with-uncertain-human-significance, and non-venomous classifications.
Added WHO, field-guide, and taxonomic references to species details and updated the interface to distinguish these classifications.
Clarified that photo matches and model scores cannot confirm species identity, venom risk, harmlessness, or safe approach; added focused classification and safety tests.

### Keylogger Report
The newest log records earlier repository-analysis and git-add activity, including the previous `Snake Identification Service` message.
Its staged portion does not describe the species-classification changes; the latest appended git-add keystroke remains unstaged.
The staged catalog, UI, documentation, and tests align with this commit's classification and photo-safety scope.

---

## [2f53d66] - 2026-12-31 15:24:19 IST

- **Progression**: `af85067` --> `2e9bf45` --> `2f53d66`
- **Old Commit Hash**: `af85067`
- **New Commit Hash**: `2f53d66`
- **Timestamp (IST)**: `2026-12-31 15:24:19 IST`
- **Commit Message**: `Snake Identification Service`

### Progression Summary
Added an injectable `SnakeIdentificationService` and an authorized HTTPS API adapter with a timeout and catalog/confidence validation.
Connected service injection to the app and documented configuration; absent a model or API, uploaded photos remain unidentified and demonstrations stay fixed and clearly labelled.
Added mocked tests for fallback behavior, HTTPS configuration, recognized results, API errors, and unusable responses.

### Keylogger Report
The newest log records the repository analysis request and `git add .`.
Its staged version ends at `git_add_.`; later commit-message keystrokes remain as an unstaged worktree tail and were not committed.
The logged `Snake Identification Service` message matches this primary commit and its staged service, UI, tests, docs, and dependency updates.

---

## [af85067] - 2026-12-31 14:48:46 IST

- **Progression**: `b105785` --> `7f334bc` --> `af85067`
- **Old Commit Hash**: `b105785`
- **New Commit Hash**: `af85067`
- **Timestamp (IST)**: `2026-12-31 14:48:46 IST`
- **Commit Message**: `camera and Gallery Integration`

### Progression Summary
Implemented the 5-tab bottom navigation system (`Home`, `Identify`, `Rescue`, `Encyclopedia`, `Settings`) in `Source-Code/lib/app.dart` and added `Source-Code/lib/screens/settings_screen.dart` with theme switching and links to First Aid and History.
Updated `Source-Code/lib/screens/home_screen.dart` to route all dashboard actions with proper back navigation.
Enhanced `Source-Code/lib/screens/photo_identify_screen.dart` with image size optimization, format/size validation, replace/remove controls, permission error handling, and safety reminders.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-19-40.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the navigation integration and camera/gallery enhancements for SnakeSafe.

---

## [b105785] - 2026-12-31 14:43:23 IST

- **Progression**: `036841c` --> `5df6371` --> `b105785`
- **Old Commit Hash**: `036841c`
- **New Commit Hash**: `b105785`
- **Timestamp (IST)**: `2026-12-31 14:43:23 IST`
- **Commit Message**: `Snake identification user interface`

### Progression Summary
Upgraded `Source-Code/lib/screens/photo_identify_screen.dart` with real camera and gallery selection via `image_picker` and live image preview.
Added ranked identification results displaying possible species, potential venom classification (`RiskBadge`), confidence percentages, uncertainty warnings, and recommended safety precautions.
Linked candidate species to `SnakeDetailScreen` and emergency guidance to `FirstAidScreen`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-19-40.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the complete snake photo identification interface.

---

## [036841c] - 2026-12-31 14:37:08 IST

- **Progression**: `14d7822` --> `0aeb421` --> `036841c`
- **Old Commit Hash**: `14d7822`
- **New Commit Hash**: `036841c`
- **Timestamp (IST)**: `2026-12-31 14:37:08 IST`
- **Commit Message**: `Home Dashboard Development`

### Progression Summary
Upgraded `Source-Code/lib/screens/home_screen.dart` to use the reusable `SnakeSafeLogo` and `EmergencyBanner` widgets with consistent Material 3 theme tokens.
Connected all six quick action tiles (Identify Snake, Upload Photo, Nearby Rescuers, First Aid, Encyclopedia, Emergency SOS) and recent identification history to working screens.
Created `Source-Code/lib/screens/photo_identify_screen.dart` with safety guidance, camera/gallery triggers, and direct navigation to the Snake Encyclopedia.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-19-40.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the SnakeSafe Home Dashboard and photo identification screen milestone.

---

## [14d7822] - 2026-12-31 14:34:12 IST

- **Progression**: `c58129e` --> `1872a3b` --> `14d7822`
- **Old Commit Hash**: `c58129e`
- **New Commit Hash**: `14d7822`
- **Timestamp (IST)**: `2026-12-31 14:34:12 IST`
- **Commit Message**: `Logo , Splash Screen and Onboarding`

### Progression Summary
Added the original vector SnakeSafe logo widget in `Source-Code/lib/widgets/snakesafe_logo.dart` using `CustomPaint`.
Created the animated `SplashScreen` (`splash_screen.dart`) and the 3-page `OnboardingScreen` (`onboarding_screen.dart`) introducing core features, photo ID limitations, and no-account access.
Wired `Source-Code/lib/app.dart` to persist onboarding completion in `shared_preferences` and transition smoothly to the Home shell.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-19-40.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the SnakeSafe branding, splash screen, and onboarding flow.

---

## [c58129e] - 2026-12-31 14:29:05 IST

- **Progression**: `62cb481` --> `362b82b` --> `c58129e`
- **Old Commit Hash**: `62cb481`
- **New Commit Hash**: `c58129e`
- **Timestamp (IST)**: `2026-12-31 14:29:05 IST`
- **Commit Message**: `UI Design and Theme Development`

### Progression Summary
Upgraded `Source-Code/lib/theme/app_theme.dart` to a full Material 3 design system with forest green, soft white, amber, and emergency red semantic colors.
Added shared spacing and radius tokens, consistent typography hierarchy, and themed AppBar, Card, FilledButton, OutlinedButton, InputDecoration, and NavigationBar styles.
Balanced both light and dark themes for readability in outdoor and low-light environments.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-19-40.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the SnakeSafe Material 3 UI design and theme update.

---

## [62cb481] - 2026-12-31 14:26:48 IST

- **Progression**: `6c80f06` --> `ef7db7c` --> `62cb481`
- **Old Commit Hash**: `6c80f06`
- **New Commit Hash**: `62cb481`
- **Timestamp (IST)**: `2026-12-31 14:26:48 IST`
- **Commit Message**: `Flutter Project Architecture`

### Progression Summary
Added the repository abstraction layer with `sighting_repository.dart` and `species_repository.dart`, and updated `SightingProvider` to use `SightingRepository`.
Added reusable UI widgets `emergency_banner.dart` and `empty_state_view.dart` under `Source-Code/lib/widgets/`.
Created `Source-Code/assets/images/` and `Source-Code/assets/icons/` placeholder directories while preserving the original `snakesafe` layout.

### Keylogger Report
Two log files were staged in this commit: `setup/keylogger/Windows/logs/2026-12-31__13-04-08.log` and `setup/keylogger/Windows/logs/2026-12-31__14-19-40.log`.
Their contents were not read in this workflow step per repository safety rules.
This commit records the scalable Flutter architecture refactoring for SnakeSafe.

---

## [6c80f06] - 2026-12-31 13:19:28 IST

- **Progression**: `c2ea497` --> `c6dd568` --> `6c80f06`
- **Old Commit Hash**: `c2ea497`
- **New Commit Hash**: `6c80f06`
- **Timestamp (IST)**: `2026-12-31 13:19:28 IST`
- **Commit Message**: `Development Environment setup`

### Progression Summary
Verified the local toolchain (Flutter, Dart, Android SDK, JDK 17 `JAVA_HOME`, Git, OpenCode) and flagged that `PATH` resolves `java` to IBM SPSS JRE 1.8 and `Source-Code/android/gradlew.bat` is not yet generated.
Updated `Source-Code/pubspec.yaml` with `image_picker`, `geolocator`, `flutter_local_notifications`, and `http` alongside the existing `shared_preferences`.
Included the staged session log update under `setup/keylogger/Windows/logs/`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__13-04-08.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the environment check and dependency setup for SnakeSafe.

---

## [c2ea497] - 2026-12-31 13:14:49 IST

- **Progression**: `ea76b8e` --> `db82021` --> `c2ea497`
- **Old Commit Hash**: `ea76b8e`
- **New Commit Hash**: `c2ea497`
- **Timestamp (IST)**: `2026-12-31 13:14:49 IST`
- **Commit Message**: `Application Planning and Development  strategy`

### Progression Summary
Expanded `IMPLEMENTATION_PLAN.md` into a complete Flutter and Dart development plan for SnakeSafe.
Documented the layered offline-first architecture, six manageable app modules, and current plus optional future packages.
Added milestones M1 through M7 with clear testing and completion criteria.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__13-04-08.log` was staged and included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit records the updated SnakeSafe architecture and development strategy.

---

## [ea76b8e] - 2026-12-31 13:09:03 IST

- **Progression**: `76e34fb` --> `7409959` --> `ea76b8e`
- **Old Commit Hash**: `76e34fb`
- **New Commit Hash**: `ea76b8e`
- **Timestamp (IST)**: `2026-12-31 13:09:03 IST`
- **Commit Message**: `Understanding the SnakeSafe Application`

### Progression Summary
Completed the product purpose and problem-definition analysis for SnakeSafe covering photo identification, venom risk clarity, authorized rescuer access, safe encounter guidance, and reliable snakebite first aid.
Mapped those real-world problems to the existing offline-first Flutter modules inside `Source-Code/` and outlined recommended next milestones.
Committed the staged session log updates under `setup/keylogger/Windows/logs/`.

### Keylogger Report
Two log files were staged in this commit: `setup/keylogger/Windows/logs/2026-12-31__12-34-14.log` and `setup/keylogger/Windows/logs/2026-12-31__13-04-08.log`.
Their contents were not read in this workflow step per repository safety rules.
This commit captures the SnakeSafe problem-definition milestone and associated session logs.

---

## [76e34fb] - 2026-12-31 12:59:20 IST

- **Progression**: `128541d` --> `76e34fb`
- **Old Commit Hash**: `128541d`
- **New Commit Hash**: `76e34fb`
- **Timestamp (IST)**: `2026-12-31 12:59:20 IST`
- **Commit Message**: `Repository Analysis and Initial Inspection`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` and updated `README.md` with the SnakeSafe app overview and structure.
Implemented the complete SnakeSafe Flutter app inside `Source-Code/lib/` (models, static data, `SightingService`, `SightingProvider`, Material 3 theme, and Home/Guide/Detail/First Aid/Sightings/Emergency screens).
Removed unused template screens (`calculator_screen.dart`, `dashboard_screen.dart`, `history_screen.dart`) and added unit/widget tests in `Source-Code/test/widget_test.dart`.
Also staged and committed the session log file `setup/keylogger/Windows/logs/2026-12-31__12-34-14.log`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-34-14.log` (2,320 bytes) exists in the repository and was included in this commit.
Its contents were not read in this workflow step per repository safety rules.
This commit captures the repository analysis and SnakeSafe application scaffolding completed during the session.
All staged changes were committed cleanly before recording this changelog entry.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
