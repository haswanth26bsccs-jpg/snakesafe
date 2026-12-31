import 'package:shared_preferences/shared_preferences.dart';

import '../models/snake_sighting.dart';

class SightingService {
  static const _storageKey = 'snakesafe_sightings_v1';

  Future<List<SnakeSighting>> loadSightings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      return SnakeSighting.decodeList(raw);
    } catch (_) {
      return [];
    }
  }

  Future<void> saveSightings(List<SnakeSighting> sightings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, SnakeSighting.encodeList(sightings));
  }
}
