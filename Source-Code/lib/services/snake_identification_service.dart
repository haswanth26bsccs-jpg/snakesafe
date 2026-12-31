import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../core/snake_data.dart';
import '../models/snake_species.dart';

enum SnakeIdStatus { success, unavailable, failure }

class SnakeIdCandidate {
  const SnakeIdCandidate({
    required this.species,
    required this.confidence,
    this.notes,
  });

  final SnakeSpecies species;
  final double confidence; // 0.0 - 1.0
  final String? notes;
}

class SnakeIdResult {
  const SnakeIdResult._({
    required this.status,
    required this.candidates,
    required this.message,
    required this.isSample,
    required this.providerName,
  });

  const SnakeIdResult.success({
    required List<SnakeIdCandidate> candidates,
    required String providerName,
    String message = 'Identification completed.',
  }) : this._(
         status: SnakeIdStatus.success,
         candidates: candidates,
         message: message,
         isSample: false,
         providerName: providerName,
       );

  const SnakeIdResult.unavailable({
    required String message,
    String providerName = 'No verified AI/API configured',
  }) : this._(
         status: SnakeIdStatus.unavailable,
         candidates: const [],
         message: message,
         isSample: false,
         providerName: providerName,
       );

  const SnakeIdResult.failure({
    required String message,
    required String providerName,
  }) : this._(
         status: SnakeIdStatus.failure,
         candidates: const [],
         message: message,
         isSample: false,
         providerName: providerName,
       );

  final SnakeIdStatus status;
  final List<SnakeIdCandidate> candidates;
  final String message;
  final bool isSample;
  final String providerName;

  bool get isSuccess => status == SnakeIdStatus.success;
  bool get isUnavailable => status == SnakeIdStatus.unavailable;
}

/// Extensible contract for snake identification backends.
/// Implementations may connect to a validated on-device AI model or an
/// authorized identification API. Implementations MUST NOT fabricate results.
abstract class SnakeIdentificationService {
  String get providerName;
  bool get isConfigured;

  Future<SnakeIdResult> identify(XFile image);
}

/// Fallback used when no genuine AI model / authorized API is configured.
/// It never inspects the photo and never generates identification results.
class NoAiSnakeIdentificationService implements SnakeIdentificationService {
  const NoAiSnakeIdentificationService();

  @override
  String get providerName => 'No verified AI/API configured';

  @override
  bool get isConfigured => false;

  @override
  Future<SnakeIdResult> identify(XFile image) async {
    return const SnakeIdResult.unavailable(
      message:
          'No validated AI model or authorized identification API is configured. '
          'Uploaded photos are not automatically identified. '
          'A clearly labelled sample demonstration is shown below for learning only.',
    );
  }
}

/// Configuration for an authorized snake-identification API.
/// Provide values via --dart-define:
///   --dart-define=SNAKE_ID_API_URL=https://example.com/identify
///   --dart-define=SNAKE_ID_API_KEY=...
///   --dart-define=SNAKE_ID_PROVIDER=MyAuthorizedProvider
/// Client-side keys are extractable from a distributed app. Use only a
/// restricted public key here; keep privileged credentials on a backend.
class SnakeIdApiConfig {
  const SnakeIdApiConfig({
    required this.baseUrl,
    required this.apiKey,
    required this.providerName,
  });

  final String baseUrl;
  final String apiKey;
  final String providerName;

  bool get isValid {
    final uri = Uri.tryParse(baseUrl.trim());
    return uri != null &&
        uri.scheme.toLowerCase() == 'https' &&
        uri.host.isNotEmpty &&
        uri.userInfo.isEmpty;
  }

  static const SnakeIdApiConfig fromEnvironment = SnakeIdApiConfig(
    baseUrl: String.fromEnvironment('SNAKE_ID_API_URL'),
    apiKey: String.fromEnvironment('SNAKE_ID_API_KEY'),
    providerName: String.fromEnvironment(
      'SNAKE_ID_PROVIDER',
      defaultValue: 'Authorized identification API',
    ),
  );
}

/// Connects to an authorized identification API when configured.
///
/// Expected JSON response (flexible / defensive):
/// {
///   "candidates": [
///     {"speciesId": "indian-cobra", "confidence": 0.82, "notes": "..."}
///   ]
/// }
/// - speciesId may be the app species id; alternatively "scientificName"/"commonName" may be provided.
/// - confidence may be 0-1 or 0-100.
class ApiSnakeIdentificationService implements SnakeIdentificationService {
  ApiSnakeIdentificationService({required this.config, http.Client? client})
    : _client = client ?? http.Client();

  final SnakeIdApiConfig config;
  final http.Client _client;

  @override
  String get providerName => config.providerName;

  @override
  bool get isConfigured => config.isValid;

  @override
  Future<SnakeIdResult> identify(XFile image) async {
    if (!isConfigured) {
      return const NoAiSnakeIdentificationService().identify(image);
    }

    try {
      final bytes = await image.readAsBytes();
      final uri = Uri.parse(config.baseUrl.trim());
      final request = http.MultipartRequest('POST', uri);
      if (config.apiKey.trim().isNotEmpty) {
        request.headers['Authorization'] = 'Bearer ${config.apiKey.trim()}';
      }
      request.headers['Accept'] = 'application/json';
      request.files.add(
        http.MultipartFile.fromBytes(
          'image',
          bytes,
          filename: image.name.isEmpty ? 'snake_photo.jpg' : image.name,
        ),
      );

      final response = await _client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(const Duration(seconds: 30));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return SnakeIdResult.failure(
          providerName: providerName,
          message:
              'Identification service returned an error (${response.statusCode}). '
              'No identification was generated.',
        );
      }

      final decoded = jsonDecode(response.body);
      final candidates = _parseCandidates(decoded);
      if (candidates.isEmpty) {
        return SnakeIdResult.failure(
          providerName: providerName,
          message:
              'The identification service returned no usable match. '
              'No identification was generated.',
        );
      }

      return SnakeIdResult.success(
        candidates: candidates,
        providerName: providerName,
        message: 'Results from $providerName. Verify with a local expert.',
      );
    } on Exception catch (e) {
      return SnakeIdResult.failure(
        providerName: providerName,
        message:
            'Could not reach the identification service. No identification was generated. ($e)',
      );
    }
  }

  List<SnakeIdCandidate> _parseCandidates(Object? decoded) {
    final rawList = _extractCandidateList(decoded);
    if (rawList == null) return const [];

    final byId = {for (final s in SnakeData.species) s.id: s};
    final byScientific = {
      for (final s in SnakeData.species) s.scientificName.toLowerCase(): s,
    };
    final byCommon = {
      for (final s in SnakeData.species) s.commonName.toLowerCase(): s,
    };

    final out = <SnakeIdCandidate>[];
    for (final item in rawList) {
      if (item is! Map) continue;
      final map = Map<String, dynamic>.from(item);
      final species = _matchSpecies(map, byId, byScientific, byCommon);
      if (species == null) continue;
      final confidence = _parseConfidence(map['confidence'] ?? map['score']);
      if (confidence == null) continue;
      final notes = map['notes'];
      out.add(
        SnakeIdCandidate(
          species: species,
          confidence: confidence.clamp(0.0, 1.0),
          notes: notes is String && notes.trim().isNotEmpty ? notes : null,
        ),
      );
    }
    out.sort((a, b) => b.confidence.compareTo(a.confidence));
    return out;
  }

  List<dynamic>? _extractCandidateList(Object? decoded) {
    if (decoded is List) return decoded;
    if (decoded is Map) {
      final map = Map<String, dynamic>.from(decoded);
      for (final key in const [
        'candidates',
        'predictions',
        'results',
        'matches',
      ]) {
        final value = map[key];
        if (value is List) return value;
      }
    }
    return null;
  }

  SnakeSpecies? _matchSpecies(
    Map<String, dynamic> map,
    Map<String, SnakeSpecies> byId,
    Map<String, SnakeSpecies> byScientific,
    Map<String, SnakeSpecies> byCommon,
  ) {
    final id = (map['speciesId'] ?? map['id'])?.toString();
    if (id != null && byId.containsKey(id)) return byId[id];

    final scientific = (map['scientificName'] ?? map['scientific_name'])
        ?.toString()
        .toLowerCase();
    if (scientific != null && byScientific.containsKey(scientific)) {
      return byScientific[scientific];
    }

    final common = (map['commonName'] ?? map['common_name'] ?? map['label'])
        ?.toString()
        .toLowerCase();
    if (common != null && byCommon.containsKey(common)) return byCommon[common];
    return null;
  }

  double? _parseConfidence(Object? value) {
    if (value is num) {
      final n = value.toDouble();
      if (!n.isFinite || n < 0 || n > 100) return null;
      if (n > 1) return (n / 100).clamp(0.0, 1.0);
      return n;
    }
    if (value is String) return _parseConfidence(double.tryParse(value));
    return null;
  }
}

/// Creates the identification service for the app.
/// Uses an authorized API when configured via --dart-define; otherwise returns a
/// safe fallback that does not fabricate results.
SnakeIdentificationService createSnakeIdentificationService() {
  const config = SnakeIdApiConfig.fromEnvironment;
  if (config.isValid) {
    return ApiSnakeIdentificationService(config: config);
  }
  return const NoAiSnakeIdentificationService();
}

/// Fixed, clearly-labelled sample demonstrations for education only.
/// These are NEVER presented as results for an uploaded photo.
List<SnakeIdCandidate> sampleIdentificationDemonstrations() {
  return [
    SnakeIdCandidate(
      species: SnakeData.species[0],
      confidence: 0.82,
    ), // Indian Cobra
    SnakeIdCandidate(
      species: SnakeData.species[4],
      confidence: 0.54,
    ), // Rat Snake
    SnakeIdCandidate(
      species: SnakeData.species[2],
      confidence: 0.31,
    ), // Common Krait
  ];
}
