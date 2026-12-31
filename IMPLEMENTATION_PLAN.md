# SnakeSafe — Complete Flutter Development Plan

## 1. Purpose & Problem Statement
**SnakeSafe** is an offline-first Android safety companion built with Flutter and Dart to help rural residents, farmers, and hikers during snake encounters and bites:
- **Identify snakes** quickly through a searchable offline species guide and photo-comparison workflow.
- **Understand venom risk** with clear Venomous / Non-Venomous badges, venom types, and urgency guidance.
- **Find authorized rescuers** and emergency helplines (108, 112, National Poison Info Centre `1800-116-117`, Forest Rescue `1926`).
- **Follow safety instructions** to avoid cornering, handling, or killing snakes.
- **Access reliable snakebite first aid** with an interactive Do's checklist and Don'ts myth-buster guide.

---

## 2. Architecture
Layered, offline-first Flutter architecture inside `Source-Code/lib/`:

- **Presentation Layer (`screens/`, `widgets/`, `theme/`)** — Material 3 UI (light & dark modes), responsive layouts, bottom navigation shell (`IndexedStack` preserving tab state).
- **State Layer (`providers/`)** — Lightweight `ChangeNotifier` state management (`SightingProvider`, expandable to `RescuerProvider` and `GuideProvider`).
- **Domain / Models Layer (`models/`, `core/`)** — Immutable Dart data classes (`SnakeSpecies`, `SnakeSighting`, `Rescuer`, `FirstAidStep`, `EmergencyContact`) and bundled offline datasets.
- **Data / Services Layer (`services/`)** — Local persistence via `shared_preferences` (`SightingService`), keeping the app fully usable without network access.

```text
Source-Code/lib/
├── main.dart                     # App bootstrap
├── app.dart                      # MaterialApp, ThemeMode, NavigationBar shell
├── core/
│   └── snake_data.dart           # Bundled species, first-aid, emergency & rescuer data
├── models/
│   ├── snake_species.dart        # Species metadata & venom risk
│   └── snake_sighting.dart       # Sighting record + JSON serialization
├── services/
│   └── sighting_service.dart     # shared_preferences persistence
├── providers/
│   └── sighting_provider.dart    # ChangeNotifier for sightings state
├── theme/
│   └── app_theme.dart            # Material 3 light & dark themes
├── widgets/
│   └── risk_badge.dart           # Reusable Venomous / Non-Venomous badge
└── screens/
    ├── home_screen.dart          # Emergency banner, stats, quick actions, recent log
    ├── guide_screen.dart         # Search & filter snake identification guide
    ├── snake_detail_screen.dart  # Full species profile & emergency guidance
    ├── first_aid_screen.dart     # Interactive Do's checklist & Don'ts list
    ├── sightings_screen.dart     # Offline sighting log (add/delete)
    └── emergency_screen.dart     # Emergency helplines & hospital prep checklist
```

---

## 3. Modules
1. **Home & Triage Dashboard (`home_screen.dart`)** — Immediate snakebite warning banner, navigation shortcuts, live stats, and recent sightings.
2. **Snake Identification Module (`guide_screen.dart`, `snake_detail_screen.dart`)** — Search by common/scientific name or habitat, filter by risk (`All`, `Venomous`, `Non-Venomous`), and view detailed identifying traits.
3. **Photo Comparison Module (Planned Enhancement)** — Pick or capture a photo safely from a distance, compare against species traits, and show clear non-diagnostic safety disclaimers.
4. **First Aid Module (`first_aid_screen.dart`)** — Interactive step-by-step Do's checklist with completion strike-through and prominent Don'ts myth warnings.
5. **Sighting Log Module (`sightings_screen.dart`, `sighting_provider.dart`, `sighting_service.dart`)** — Create, list, and delete offline snake sighting records persisted in `shared_preferences`.
6. **Emergency & Rescuer Module (`emergency_screen.dart`)** — One-tap reference to authorized wildlife rescue and medical helplines plus pre-hospital checklist.

---

## 4. Required Packages
### Currently Installed (`Source-Code/pubspec.yaml`)
| Package | Version | Purpose |
|---|---|---|
| `flutter` | SDK | Core UI framework |
| `material_ui` | `^1.14.0` | Template Material 3 components |
| `shared_preferences` | `^2.5.3` | Offline JSON persistence for sighting logs |
| `flutter_test` | SDK (dev) | Unit & widget testing |
| `flutter_lints` | `^6.0.0` (dev) | Static analysis rules |
| `flutter_launcher_icons` | `^0.14.3` (dev) | Optional Android app icon generator |

### Optional Packages for Next Enhancements
| Package | Purpose |
|---|---|
| `image_picker` | Capture/select snake photos for comparison & sighting logs |
| `url_launcher` | Direct `tel:` dialing for 108 / 112 / rescue helplines |
| `geolocator` | Attach GPS coordinates to sighting logs or SOS shares |

---

## 5. Development Milestones, Testing & Completion Criteria

| Milestone | Scope | Testing Criteria | Completion Criteria |
|---|---|---|---|
| **M1 — Foundation & Audit** | Template audit, `AppTheme`, models (`SnakeSpecies`, `SnakeSighting`), static `SnakeData` | JSON round-trip unit test; `flutter analyze` | 0 analyzer errors; models & static data complete |
| **M2 — Persistence & State** | `SightingService` (`shared_preferences`) & `SightingProvider` (`ChangeNotifier`) | Unit tests for add/load/delete persistence | Sightings survive app restart offline |
| **M3 — App Shell & Home** | `SnakeSafeApp` bottom navigation (`IndexedStack`) & `HomeScreen` dashboard | Widget test verifying nav tabs & emergency banner | All 5 tabs render smoothly in light & dark modes |
| **M4 — Identification Guide** | `GuideScreen` (search + filter chips) & `SnakeDetailScreen` | Verify filtering for `Venomous` / `Non-Venomous` & search query | Every species opens its full detail & emergency note |
| **M5 — First Aid, Sightings & SOS** | `FirstAidScreen` checklist, `SightingsScreen` modal form/delete, `EmergencyScreen` | Widget test for checklist toggle & sighting CRUD | Offline logging & emergency info work end-to-end |
| **M6 — QA & Release APK** | Final `flutter analyze`, `flutter test`, `flutter build apk --release` | Zero errors in analyze & all tests green | Release APK copied to `apk/SnakeSafe-1.0.0.apk` |
| **M7 — Post-v1 Enhancements** | Photo picker (`image_picker`), `tel:` dialing (`url_launcher`), district rescuer directory | Manual device test for permissions & offline fallback | Verified on physical Android device |
