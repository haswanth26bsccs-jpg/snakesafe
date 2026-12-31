import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:rainwater_calculator/core/snake_data.dart';
import 'package:rainwater_calculator/services/snake_identification_service.dart';

void main() {
  group('Snake identification service', () {
    test(
      'uses safe unavailable fallback when no AI/API is configured',
      () async {
        final service = createSnakeIdentificationService();

        expect(service.isConfigured, isFalse);
        expect(service, isA<NoAiSnakeIdentificationService>());

        final result = await service.identify(XFile('dummy.jpg'));

        expect(result.status, SnakeIdStatus.unavailable);
        expect(result.isSuccess, isFalse);
        expect(result.isSample, isFalse);
        expect(result.candidates, isEmpty);
        expect(result.message.toLowerCase(), contains('no validated ai model'));
        expect(
          result.message.toLowerCase(),
          contains('not automatically identified'),
        );
      },
    );

    test(
      'sample demonstrations are fixed, labelled, and never tied to a photo',
      () {
        final a = sampleIdentificationDemonstrations();
        final b = sampleIdentificationDemonstrations();

        expect(a, isNotEmpty);
        expect(a.length, b.length);
        for (var i = 0; i < a.length; i++) {
          expect(a[i].species.id, b[i].species.id);
          expect(a[i].confidence, b[i].confidence);
        }
        // Fixed known demo values (not random, not photo-derived)
        expect(a[0].species.id, SnakeData.species[0].id);
        expect(a[0].confidence, 0.82);
      },
    );

    test('API service is not configured when URL is missing', () {
      final service = ApiSnakeIdentificationService(
        config: const SnakeIdApiConfig(
          baseUrl: '',
          apiKey: '',
          providerName: 'X',
        ),
      );
      expect(service.isConfigured, isFalse);
    });

    test('only HTTPS endpoints are accepted', () {
      expect(
        const SnakeIdApiConfig(
          baseUrl: 'http://api.example.test/identify',
          apiKey: '',
          providerName: 'Test API',
        ).isValid,
        isFalse,
      );
      expect(
        const SnakeIdApiConfig(
          baseUrl: 'https://api.example.test/identify',
          apiKey: '',
          providerName: 'Test API',
        ).isValid,
        isTrue,
      );
    });

    test(
      'uploads the photo and parses recognized species from API results',
      () async {
        final client = _FakeClient((request) async {
          expect(request.method, 'POST');
          expect(request.url, Uri.parse('https://api.example.test/identify'));
          expect(request.headers['Authorization'], 'Bearer restricted-key');
          final body = await request.finalize().toBytes();
          expect(
            String.fromCharCodes(body),
            contains('content-disposition: form-data; name="image"'),
          );
          return _jsonResponse(
            200,
            jsonEncode({
              'candidates': [
                {'speciesId': 'rat-snake', 'confidence': 54},
                {
                  'scientificName': 'Naja naja',
                  'confidence': 0.82,
                  'notes': 'Verify with an expert',
                },
              ],
            }),
          );
        });
        final service = ApiSnakeIdentificationService(
          config: const SnakeIdApiConfig(
            baseUrl: 'https://api.example.test/identify',
            apiKey: 'restricted-key',
            providerName: 'Test API',
          ),
          client: client,
        );

        final result = await service.identify(
          XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'snake.jpg'),
        );

        expect(result.status, SnakeIdStatus.success, reason: result.message);
        expect(result.isSample, isFalse);
        expect(result.providerName, 'Test API');
        expect(result.candidates.map((c) => c.species.id), [
          'indian-cobra',
          'rat-snake',
        ]);
        expect(result.candidates.first.confidence, 0.82);
        expect(result.candidates.first.notes, 'Verify with an expert');
      },
    );

    test('does not turn API errors or unusable results into matches', () async {
      final serverError = ApiSnakeIdentificationService(
        config: const SnakeIdApiConfig(
          baseUrl: 'https://api.example.test/identify',
          apiKey: '',
          providerName: 'Test API',
        ),
        client: _FakeClient(
          (_) async => _jsonResponse(503, '{"error":"unavailable"}'),
        ),
      );
      final failedResponse = await serverError.identify(
        XFile.fromData(Uint8List.fromList([1]), name: 'snake.jpg'),
      );
      expect(failedResponse.status, SnakeIdStatus.failure);
      expect(failedResponse.candidates, isEmpty);

      final unusableResults = ApiSnakeIdentificationService(
        config: const SnakeIdApiConfig(
          baseUrl: 'https://api.example.test/identify',
          apiKey: '',
          providerName: 'Test API',
        ),
        client: _FakeClient(
          (_) async => _jsonResponse(
            200,
            jsonEncode({
              'candidates': [
                {'speciesId': 'not-in-catalog', 'confidence': 0.99},
                {'speciesId': 'rat-snake', 'confidence': 101},
              ],
            }),
          ),
        ),
      );
      final unusableResponse = await unusableResults.identify(
        XFile.fromData(Uint8List.fromList([1]), name: 'snake.jpg'),
      );
      expect(unusableResponse.status, SnakeIdStatus.failure);
      expect(unusableResponse.candidates, isEmpty);
      expect(
        unusableResponse.message,
        contains('No identification was generated'),
      );
    });
  });
}

class _FakeClient extends http.BaseClient {
  _FakeClient(this.onSend);

  final Future<http.StreamedResponse> Function(http.BaseRequest request) onSend;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      onSend(request);
}

http.StreamedResponse _jsonResponse(int statusCode, String body) {
  return http.StreamedResponse(
    Stream<List<int>>.value(utf8.encode(body)),
    statusCode,
    headers: const {'content-type': 'application/json'},
  );
}
