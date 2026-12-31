import '../models/snake_sighting.dart';
import '../services/sighting_service.dart';

/// Repository layer isolating sighting persistence from state management and UI.
class SightingRepository {
  SightingRepository({SightingService? service})
      : _service = service ?? SightingService();

  final SightingService _service;

  Future<List<SnakeSighting>> fetchAll() => _service.loadSightings();

  Future<void> saveAll(List<SnakeSighting> sightings) =>
      _service.saveSightings(sightings);
}
