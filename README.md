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
- **Photo Identification:** Uses an injected validated model or configured authorized HTTPS API. Without one, uploaded photos are not identified; fixed sample demonstrations are visibly labelled and never presented as photo results.
- **Interactive First Aid:** Clear Do's checklist and Don'ts myth-buster list for immediate snakebite response.
- **Offline Sighting Log:** Add, view, and delete snake sightings persisted locally with `shared_preferences`.
- **Emergency SOS Hub:** Quick reference to 108, 112, 1800-116-117, and 1926 along with a hospital preparation checklist.

### Photo identification service

The app does not bundle a snake-recognition model or default API. An authorized API can be configured at build time:

```text
--dart-define=SNAKE_ID_API_URL=https://your-authorized-service.example/identify
--dart-define=SNAKE_ID_PROVIDER=ProviderName
```

The API accepts a multipart `image` upload and should return recognized catalog species with confidence scores. `SnakeSafeApp` also accepts a `SnakeIdentificationService` implementation so a validated on-device model can be supplied. API credentials compiled into a client app can be extracted; use a restricted public key or put privileged credentials behind a backend. Photo suggestions are educational only and must not be used to rule out venom or delay medical care.

The local species catalog distinguishes medically significant venom, venom with uncertain human medical significance, and non-venomous species. The medically significant classifications follow the [WHO South-East Asia snakebite guideline](https://www.who.int/publications/i/item/9789290225300); taxonomic names link to [The Reptile Database](https://reptile-database.reptarium.cz/). Other catalog classifications cite Whitaker and Captain's *Snakes of India: The Field Guide* (2004). A photo match or a non-venomous catalog label does not prove that the snake in front of you is harmless or safe to approach. Never approach or handle a wild snake.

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
