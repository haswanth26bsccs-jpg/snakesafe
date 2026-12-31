import 'package:flutter/foundation.dart';

import '../models/snake_sighting.dart';
import '../repositories/sighting_repository.dart';

class SightingProvider extends ChangeNotifier {
  SightingProvider({SightingRepository? repository})
      : _repository = repository ?? SightingRepository();

  final SightingRepository _repository;
  final List<SnakeSighting> _sightings = [];
  bool _loaded = false;

  List<SnakeSighting> get sightings => List.unmodifiable(_sightings);
  bool get isLoaded => _loaded;
  int get totalCount => _sightings.length;
  int get venomousCount => _sightings.where((s) => s.isVenomous).length;

  Future<void> load() async {
    final items = await _repository.fetchAll();
    _sightings
      ..clear()
      ..addAll(items);
    _loaded = true;
    notifyListeners();
  }

  Future<void> addSighting({
    required String speciesName,
    required String location,
    required String notes,
    required bool isVenomous,
  }) async {
    final entry = SnakeSighting(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      speciesName: speciesName.trim(),
      location: location.trim().isEmpty ? 'Unspecified location' : location.trim(),
      notes: notes.trim(),
      isVenomous: isVenomous,
      timestamp: DateTime.now(),
    );
    _sightings.insert(0, entry);
    await _repository.saveAll(_sightings);
    notifyListeners();
  }

  Future<void> removeSighting(String id) async {
    _sightings.removeWhere((s) => s.id == id);
    await _repository.saveAll(_sightings);
    notifyListeners();
  }
}
