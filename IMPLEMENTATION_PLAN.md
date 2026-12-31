# SnakeSafe — Implementation Plan

## Goal
- **App Name:** SnakeSafe
- **Statement:** An offline-first Android field companion for rural residents, hikers, and farmers to quickly identify local snakes, access emergency snakebite first-aid steps, log sightings, and view emergency contacts.
- **Outcome:** A polished Material 3 (light + dark mode) Flutter app inside `Source-Code/` with bottom navigation, searchable snake species guide, step-by-step first-aid instructions, persistent sighting log, emergency contacts hub, passing `flutter analyze` & `flutter test`, and a release APK in `apk/`.

## Screens & Bottom Navigation
1. **Home / Dashboard (`HomeScreen`)** — Quick emergency alert banner, risk status summary, quick action cards (First Aid, Identify Snake, Log Sighting), and recent sightings preview.
2. **Snake Guide (`GuideScreen`)** — Searchable & filterable offline catalog of common venomous and non-venomous snakes with risk badges, habitat, key identifying traits, and detail view.
3. **First Aid (`FirstAidScreen`)** — Clear Do's and Don'ts emergency snakebite checklist with interactive step progress and warning callouts.
4. **Sightings (`SightingsScreen`)** — Offline-first sighting log persisted via `shared_preferences` with add/delete support, date/time, location note, species, and risk level.
5. **Emergency (`EmergencyScreen`)** — One-tap emergency helpline numbers (108 / 112 / National Poison Info), hospital preparation checklist, and safety tips.

## Data Model & Local Persistence
- **Models:** `SnakeSpecies` (id, commonName, scientificName, isVenomous, riskLevel, description, habitat, traits, emergencyNote) and `SnakeSighting` (id, speciesName, location, notes, isVenomous, timestamp).
- **Persistence:** Offline-first using `shared_preferences` (`SightingService`) storing JSON-encoded list of `SnakeSighting` entries. Species catalog and first-aid protocols are bundled locally for instant offline access.

## Theme & Folder Structure (`Source-Code/lib/`)
- **Theme:** Material 3 with emerald/forest green primary (`#1B5E20`) and safety amber/crimson accents, supporting both Light and Dark modes (`theme/app_theme.dart`).
- **Structure:**
  - `lib/main.dart`, `lib/app.dart`
  - `lib/core/` — constants and static snake/first-aid data
  - `lib/models/` — `SnakeSpecies`, `SnakeSighting`
  - `lib/services/` — `SightingService` (`shared_preferences`)
  - `lib/providers/` — `SightingProvider` (`ChangeNotifier`)
  - `lib/theme/` — `app_theme.dart`
  - `lib/screens/` — `home_screen.dart`, `guide_screen.dart`, `snake_detail_screen.dart`, `first_aid_screen.dart`, `sightings_screen.dart`, `emergency_screen.dart`, `main_shell.dart`
  - `lib/widgets/` — reusable cards and badges

## Milestones
| Milestone | Deliverable | Verification |
|---|---|---|
| M1 | Project config (`pubspec.yaml`), `AppTheme`, models, static species/first-aid data | `flutter analyze` |
| M2 | `SightingService` (`shared_preferences`) & `SightingProvider` | `flutter analyze` |
| M3 | `MainShell` with bottom navigation & `HomeScreen` dashboard | `flutter analyze` |
| M4 | `GuideScreen` (search + filter) & `SnakeDetailScreen` | `flutter analyze` |
| M5 | `FirstAidScreen`, `SightingsScreen` (add/delete persisted), `EmergencyScreen` | `flutter analyze` + `flutter test` |
| M6 | Widget/unit tests, `flutter build apk --release`, copy APK to `apk/SnakeSafe-1.0.0.apk` | `flutter analyze` + `flutter test` + APK build |

## Risks / Notes
- Existing `Source-Code/pubspec.yaml` uses package name `rainwater_calculator` — we will keep imports consistent or update cleanly to `snakesafe`.
- `assets/icon.png` is optional; default Flutter launcher icon remains intact if absent.
- Commit checkpoints follow the repository `commit-progression-changelog-builder` workflow after user approval.
