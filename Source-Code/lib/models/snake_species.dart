enum SnakeVenomClassification {
  medicallySignificantVenomous(
    label: 'Medically significant venom',
    badgeLabel: 'Venomous',
    explanation: 'This species is recognized as medically significant in regional snakebite guidance. A photo match is not a diagnosis.',
  ),
  venomousClinicalSignificanceUncertain(
    label: 'Venomous; human medical significance uncertain',
    badgeLabel: 'Venomous (uncertain)',
    explanation: 'Venom is present, but this guide does not establish the medical outcome of a bite. Do not treat this snake as harmless.',
  ),
  nonVenomous(
    label: 'Non-venomous',
    badgeLabel: 'Non-venomous',
    explanation: 'This species is classified as non-venomous in the reference catalog. That does not make an unidentified snake safe to approach or handle.',
  );

  const SnakeVenomClassification({
    required this.label,
    required this.badgeLabel,
    required this.explanation,
  });

  final String label;
  final String badgeLabel;
  final String explanation;

  bool get isVenomous => this != SnakeVenomClassification.nonVenomous;
}

class SnakeSpecies {
  const SnakeSpecies({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required this.venomClassification,
    required this.classificationSource,
    required this.classificationSourceUrl,
    required this.taxonomySourceUrl,
    required this.habitat,
    required this.length,
    required this.description,
    required this.traits,
    required this.emergencyNote,
  });

  final String id;
  final String commonName;
  final String scientificName;
  final SnakeVenomClassification venomClassification;
  final String classificationSource;
  final String? classificationSourceUrl;
  final String taxonomySourceUrl;
  final String habitat;
  final String length;
  final String description;
  final List<String> traits;
  final String emergencyNote;

  bool get isVenomous => venomClassification.isVenomous;
}
