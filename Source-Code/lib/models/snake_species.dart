class SnakeSpecies {
  const SnakeSpecies({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required this.isVenomous,
    required this.riskLevel,
    required this.habitat,
    required this.length,
    required this.description,
    required this.traits,
    required this.emergencyNote,
  });

  final String id;
  final String commonName;
  final String scientificName;
  final bool isVenomous;
  final String riskLevel; // 'High', 'Moderate', 'Low'
  final String habitat;
  final String length;
  final String description;
  final List<String> traits;
  final String emergencyNote;
}
