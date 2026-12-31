import '../core/snake_data.dart';
import '../models/snake_species.dart';

/// Repository providing offline access to bundled snake species,
/// first-aid instructions, and emergency helpline contacts.
class SpeciesRepository {
  const SpeciesRepository();

  List<SnakeSpecies> getAllSpecies() => SnakeData.species;

  List<SnakeSpecies> filterSpecies({String query = '', String riskFilter = 'All'}) {
    final q = query.trim().toLowerCase();
    return SnakeData.species.where((s) {
      final matchesFilter = switch (riskFilter) {
        'Venomous' => s.isVenomous,
        'Non-Venomous' => !s.isVenomous,
        _ => true,
      };
      final matchesQuery = q.isEmpty ||
          s.commonName.toLowerCase().contains(q) ||
          s.scientificName.toLowerCase().contains(q) ||
          s.habitat.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  List<FirstAidStep> getFirstAidSteps() => SnakeData.firstAidSteps;

  List<EmergencyContact> getEmergencyContacts() => SnakeData.emergencyContacts;
}
