import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/core/snake_data.dart';
import 'package:rainwater_calculator/models/snake_sighting.dart';

void main() {
  test('SnakeSighting JSON round-trip works', () {
    final original = SnakeSighting(
      id: '1',
      speciesName: 'Indian Cobra',
      location: 'North field',
      notes: 'Seen near pond',
      isVenomous: true,
      timestamp: DateTime(2026, 12, 31, 12, 0),
    );
    final encoded = SnakeSighting.encodeList([original]);
    final decoded = SnakeSighting.decodeList(encoded);
    expect(decoded.length, 1);
    expect(decoded.first.speciesName, 'Indian Cobra');
    expect(decoded.first.isVenomous, isTrue);
  });

  test('Static SnakeData contains venomous and non-venomous species', () {
    expect(SnakeData.species.any((s) => s.isVenomous), isTrue);
    expect(SnakeData.species.any((s) => !s.isVenomous), isTrue);
    expect(SnakeData.firstAidSteps.isNotEmpty, isTrue);
    expect(SnakeData.emergencyContacts.isNotEmpty, isTrue);
  });

  testWidgets('SnakeSafeApp renders home dashboard and navigation', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const SnakeSafeApp());
    await tester.pumpAndSettle();

    expect(find.text('SnakeSafe'), findsOneWidget);
    expect(find.text('Snakebite Emergency?'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
    expect(find.text('First Aid'), findsOneWidget);
    expect(find.text('Sightings'), findsOneWidget);
    expect(find.text('SOS'), findsOneWidget);
  });
}
