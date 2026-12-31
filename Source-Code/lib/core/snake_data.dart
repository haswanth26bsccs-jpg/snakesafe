import '../models/snake_species.dart';

class FirstAidStep {
  const FirstAidStep({
    required this.title,
    required this.detail,
    required this.isDo,
  });

  final String title;
  final String detail;
  final bool isDo;
}

class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.number,
    required this.description,
  });

  final String name;
  final String number;
  final String description;
}

abstract final class SnakeData {
  static const _whoSnakebiteGuideline =
      'WHO South-East Asia, Guidelines for the management of snakebites, 2nd ed. (2016)';
  static const _indiaFieldGuide =
      'Whitaker & Captain, Snakes of India: The Field Guide (2004)';
  static const _whoSnakebiteGuidelineUrl =
      'https://www.who.int/publications/i/item/9789290225300';

  static const List<SnakeSpecies> species = [
    SnakeSpecies(
      id: 'indian-cobra',
      commonName: 'Indian Cobra',
      scientificName: 'Naja naja',
      venomClassification:
          SnakeVenomClassification.medicallySignificantVenomous,
      classificationSource: _whoSnakebiteGuideline,
      classificationSourceUrl: _whoSnakebiteGuidelineUrl,
      taxonomySourceUrl: 'https://reptile-database.reptarium.cz/Naja/naja',
      habitat: 'Farmlands, fields, near human settlements, termite mounds',
      length: '1.0 – 1.8 m',
      description: 'One of the "Big Four" venomous snakes in India. Known for raising its front body and flaring a hood marked with spectacle-like rings when threatened.',
      traits: [
        'Broad hood with spectacle pattern on the back',
        'Smooth scales, color varies from tan to dark brown/black',
        'Active mostly at dusk and night',
      ],
      emergencyNote: 'Neurotoxic venom. Keep the person calm and still; rush immediately to a hospital with anti-venom.',
    ),
    SnakeSpecies(
      id: 'russells-viper',
      commonName: 'Russell\'s Viper',
      scientificName: 'Daboia russelii',
      venomClassification:
          SnakeVenomClassification.medicallySignificantVenomous,
      classificationSource: _whoSnakebiteGuideline,
      classificationSourceUrl: _whoSnakebiteGuidelineUrl,
      taxonomySourceUrl:
          'https://reptile-database.reptarium.cz/Daboia/russelii',
      habitat: 'Grasslands, scrub jungles, paddy fields, rocky terrain',
      length: '1.0 – 1.6 m',
      description: 'A heavy-bodied ambush predator responsible for many bites in rural areas. Produces a very loud, pressurized hiss when disturbed.',
      traits: [
        'Three rows of dark oval spots with pale rims',
        'Triangular, distinct head with keeled scales',
        'Stout, thick body and loud hissing warning',
      ],
      emergencyNote: 'Hemotoxic venom causes severe swelling and bleeding. Immobilize the limb and seek urgent hospital care.',
    ),
    SnakeSpecies(
      id: 'common-krait',
      commonName: 'Common Krait',
      scientificName: 'Bungarus caeruleus',
      venomClassification:
          SnakeVenomClassification.medicallySignificantVenomous,
      classificationSource: _whoSnakebiteGuideline,
      classificationSourceUrl: _whoSnakebiteGuidelineUrl,
      taxonomySourceUrl:
          'https://reptile-database.reptarium.cz/Bungarus/caeruleus',
      habitat: 'Near water, fields, brick piles, and rural homes at night',
      length: '0.9 – 1.5 m',
      description: 'Highly venomous nocturnal snake that is usually shy during the day. Bites often occur at night to people sleeping on the floor.',
      traits: [
        'Glossy black or bluish-black body with thin white paired crossbars',
        'Hexagonal enlarged scales along the spine',
        'Bite may be nearly painless with little swelling',
      ],
      emergencyNote: 'Potent neurotoxin. Even without pain or swelling, go to the nearest hospital immediately.',
    ),
    SnakeSpecies(
      id: 'saw-scaled-viper',
      commonName: 'Saw-Scaled Viper',
      scientificName: 'Echis carinatus',
      venomClassification:
          SnakeVenomClassification.medicallySignificantVenomous,
      classificationSource: _whoSnakebiteGuideline,
      classificationSourceUrl: _whoSnakebiteGuidelineUrl,
      taxonomySourceUrl:
          'https://reptile-database.reptarium.cz/Echis/carinatus',
      habitat: 'Dry rocky areas, sandy soil, arid scrubland',
      length: '0.4 – 0.8 m',
      description: 'Small but fast and defensive viper. Rubs its serrated side scales together to create a distinctive sizzling warning sound.',
      traits: [
        'Small size with wavy pale dorsal pattern',
        'Cross or arrow-like pale mark on top of head',
        'Sizzling sound made by coiling body scales',
      ],
      emergencyNote: 'Hemotoxic venom. Keep the victim completely still and transport to a medical facility urgently.',
    ),
    SnakeSpecies(
      id: 'rat-snake',
      commonName: 'Oriental Rat Snake',
      scientificName: 'Ptyas mucosa',
      venomClassification: SnakeVenomClassification.nonVenomous,
      classificationSource: _indiaFieldGuide,
      classificationSourceUrl: null,
      taxonomySourceUrl: 'https://reptile-database.reptarium.cz/Ptyas/mucosa',
      habitat: 'Agricultural fields, gardens, urban outskirts, trees',
      length: '1.5 – 2.5 m',
      description: 'Fast, slender non-venomous snake that helps farmers by controlling rodent populations. Often mistaken for cobras.',
      traits: [
        'Long, slender olive-brown or yellow body',
        'No hood; distinct dark bars on lip scales',
        'Very quick movement and prefers to flee',
      ],
      emergencyNote: 'This reference classifies the species as non-venomous. A photo cannot confirm an identification; seek medical care after any suspected bite.',
    ),
    SnakeSpecies(
      id: 'common-wolf-snake',
      commonName: 'Common Wolf Snake',
      scientificName: 'Lycodon aulicus',
      venomClassification: SnakeVenomClassification.nonVenomous,
      classificationSource: _indiaFieldGuide,
      classificationSourceUrl: null,
      taxonomySourceUrl:
          'https://reptile-database.reptarium.cz/Lycodon/aulicus',
      habitat: 'Houses, garden walls, piles of wood or stones',
      length: '0.3 – 0.7 m',
      description: 'Nocturnal climber that feeds on geckos and lizards. Frequently confused with the venomous Common Krait.',
      traits: [
        'Brown to greyish body with uneven white/yellow bands starting behind the neck',
        'Flatter, broader head with no hexagonal spine scales',
        'May use a defensive posture when disturbed',
      ],
      emergencyNote: 'This reference classifies the species as non-venomous. A photo cannot confirm an identification; seek medical care after any suspected bite.',
    ),
    SnakeSpecies(
      id: 'green-vine-snake',
      commonName: 'Green Vine Snake',
      scientificName: 'Ahaetulla nasuta',
      venomClassification:
          SnakeVenomClassification.venomousClinicalSignificanceUncertain,
      classificationSource: _indiaFieldGuide,
      classificationSourceUrl: null,
      taxonomySourceUrl:
          'https://reptile-database.reptarium.cz/Ahaetulla/nasuta',
      habitat: 'Bushes, shrubs, forest edges, gardens',
      length: '0.9 – 1.5 m',
      description: 'Slender, bright-green tree snake with a pointed snout. It is rear-fanged and venomous; do not assume a bite is harmless.',
      traits: [
        'Bright leaf-green, whip-like thin body',
        'Long pointed snout and horizontal slit pupils',
        'Camouflages among branches during the day',
      ],
      emergencyNote: 'Human medical significance is not established by this guide. Do not handle it; seek medical advice after a bite.',
    ),
  ];

  static const List<FirstAidStep> firstAidSteps = [
    FirstAidStep(
      title: 'Stay calm and reassure the victim',
      detail: 'Panic increases heart rate, which speeds up venom spread. Move the person away from the snake safely.',
      isDo: true,
    ),
    FirstAidStep(
      title: 'Immobilize the bitten limb',
      detail: 'Use a splint or sling to keep the limb still and at or slightly below heart level. Do not let the person walk.',
      isDo: true,
    ),
    FirstAidStep(
      title: 'Remove tight jewelry and clothing',
      detail: 'Take off rings, watches, bangles, and tight shoes before swelling begins.',
      isDo: true,
    ),
    FirstAidStep(
      title: 'Transport to the nearest hospital immediately',
      detail: 'Call 108 / 112. Anti-venom administered at a hospital is the only proven cure for venomous snakebites.',
      isDo: true,
    ),
    FirstAidStep(
      title: 'Note the time and snake features',
      detail: 'Record when the bite occurred and describe color, size, or pattern if seen safely from a distance.',
      isDo: true,
    ),
    FirstAidStep(
      title: 'DO NOT tie a tight tourniquet',
      detail: 'Cutting off blood flow can cause severe tissue damage and limb loss.',
      isDo: false,
    ),
    FirstAidStep(
      title: 'DO NOT cut the wound or suck venom',
      detail: 'Cutting increases bleeding and infection risk; sucking venom out does not work.',
      isDo: false,
    ),
    FirstAidStep(
      title: 'DO NOT apply ice, herbs, or electric shocks',
      detail:
          'Home remedies and ice worsen tissue injury and waste critical time.',
      isDo: false,
    ),
    FirstAidStep(
      title: 'DO NOT try to catch or kill the snake',
      detail: 'Attempting to capture the snake puts you and others at high risk of a second bite.',
      isDo: false,
    ),
  ];

  static const List<EmergencyContact> emergencyContacts = [
    EmergencyContact(
      name: 'Ambulance / Medical Emergency',
      number: '108',
      description: '24/7 free emergency ambulance service across India.',
    ),
    EmergencyContact(
      name: 'National Emergency Helpline',
      number: '112',
      description: 'Unified emergency response (medical, police, fire).',
    ),
    EmergencyContact(
      name: 'National Poison Information Centre',
      number: '1800-116-117',
      description: 'Toll-free poison and venom guidance (AIIMS New Delhi).',
    ),
    EmergencyContact(
      name: 'Forest Department / Rescue',
      number: '1926',
      description: 'Wildlife rescue helpline for safe snake relocation.',
    ),
  ];
}
