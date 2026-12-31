# SnakeSafe

> **Chest No:** `<Chest Number>`  
> **Platform:** Android (Flutter)  
> **Latest Release:** `v1.0.0` — `apk/SnakeSafe-1.0.0.apk`  
> **Status:** `In Progress (Code Complete — Pending Final APK & Verification)`

---

## Description

SnakeSafe is an offline-first Android field companion built with Flutter to help rural residents, hikers, and farmers quickly respond to snake encounters and bites. It provides an instant, searchable snake species guide covering major venomous and non-venomous snakes with risk badges and key identifying traits. A step-by-step first-aid screen separates life-saving Do's from dangerous myths with an interactive checklist. Users can also log offline snake sightings stored locally with `shared_preferences` and access emergency helpline numbers (108, 112, National Poison Information Centre, and Forest Department Rescue) without needing an internet connection. The UI follows Material 3 guidelines with clean light and dark themes for readability in outdoor and low-light conditions.

---

## Outcome

- **User Impact:** Fast, offline access to snake identification, first-aid steps, and emergency numbers during critical situations.
- **Functional Deliverable:** Complete Flutter app with 5 core screens (Home, Guide, First Aid, Sightings, SOS), local persistence via `shared_preferences`, and unit/widget tests.
- **Quality & Reliability:** Structured around Material 3 and verified with `flutter analyze`, `flutter test`, and release APK build steps.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`, light/dark themes) |
| **State Management** | `ChangeNotifier` (`SightingProvider`) |
| **Local Storage / DB** | `shared_preferences` (JSON-encoded sighting log) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Key Features

- **Home Dashboard:** Emergency snakebite banner, quick stats (species count & sightings logged), quick actions grid, and recent sightings preview.
- **Snake Identification Guide:** Searchable and filterable (`All`, `Venomous`, `Non-Venomous`) offline catalog with detailed species pages.
- **Interactive First Aid:** Clear Do's checklist and Don'ts myth-buster list for immediate snakebite response.
- **Offline Sighting Log:** Add, view, and delete snake sightings persisted locally with `shared_preferences`.
- **Emergency SOS Hub:** Quick reference to 108, 112, 1800-116-117, and 1926 along with a hospital preparation checklist.

---

## Project Structure

```text
.
├── Source-Code/        # Flutter application (lib/, android/, web/, test/, pubspec.yaml)
├── apk/                # Compiled release APK build output
├── assets/
│   └── screenshots/    # App screenshots
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Setup scripts & workflow instructions
├── CHANGELOG.md        # Two-commit progression log & release history
├── IMPLEMENTATION_PLAN.md
└── README.md           # Project overview & release documentation
```

---

## Getting Started (How to Run)

```bash
cd Source-Code
flutter pub get
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
Copy `Source-Code/build/app/outputs/flutter-apk/app-release.apk` to `apk/SnakeSafe-1.0.0.apk`.

---

## Changelog

Every milestone is tracked using a two-commit progression workflow in [CHANGELOG.md](CHANGELOG.md).
