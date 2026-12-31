import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/core/snake_data.dart';
import 'package:rainwater_calculator/models/snake_species.dart';
import 'package:rainwater_calculator/repositories/species_repository.dart';
import 'package:rainwater_calculator/screens/photo_identify_screen.dart';
import 'package:rainwater_calculator/screens/snake_detail_screen.dart';
import 'package:rainwater_calculator/services/snake_identification_service.dart';

void main() {
  test(
    'catalog separates medically significant, uncertain, and non-venomous',
    () {
      final medicallySignificant = SnakeData.species
          .where(
            (species) =>
                species.venomClassification ==
                SnakeVenomClassification.medicallySignificantVenomous,
          )
          .map((species) => species.id)
          .toSet();
      expect(medicallySignificant, {
        'indian-cobra',
        'russells-viper',
        'common-krait',
        'saw-scaled-viper',
      });

      final vineSnake = SnakeData.species.singleWhere(
        (species) => species.id == 'green-vine-snake',
      );
      expect(
        vineSnake.venomClassification,
        SnakeVenomClassification.venomousClinicalSignificanceUncertain,
      );
      expect(vineSnake.isVenomous, isTrue);
      expect(
        const SpeciesRepository()
            .filterSpecies(riskFilter: 'Venomous')
            .map((species) => species.id),
        contains('green-vine-snake'),
      );

      final nonVenomous = SnakeData.species
          .where(
            (species) =>
                species.venomClassification ==
                SnakeVenomClassification.nonVenomous,
          )
          .toList();
      expect(nonVenomous.map((species) => species.id), [
        'rat-snake',
        'common-wolf-snake',
      ]);
      expect(
        SnakeData.species
            .where(
              (species) =>
                  species.venomClassification ==
                  SnakeVenomClassification.medicallySignificantVenomous,
            )
            .every((species) => species.classificationSourceUrl != null),
        isTrue,
      );
    },
  );

  testWidgets('species detail shows evidence and photo safety limits', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: SnakeDetailScreen(species: SnakeData.species.first)),
    );

    expect(find.text('Venom classification'), findsOneWidget);
    expect(find.textContaining('WHO South-East Asia'), findsOneWidget);
    expect(find.textContaining('Reptile Database'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    expect(find.textContaining('A photograph cannot prove'), findsOneWidget);
  });

  testWidgets('photo identification warns that a match is uncertain', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PhotoIdentifyScreen(
          identificationService: NoAiSnakeIdentificationService(),
        ),
      ),
    );

    expect(find.textContaining('Image matches can be wrong'), findsOneWidget);
    expect(find.textContaining('harmless or safe to approach'), findsOneWidget);
  });
}
