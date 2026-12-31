import 'dart:convert';

class SnakeSighting {
  const SnakeSighting({
    required this.id,
    required this.speciesName,
    required this.location,
    required this.notes,
    required this.isVenomous,
    required this.timestamp,
  });

  final String id;
  final String speciesName;
  final String location;
  final String notes;
  final bool isVenomous;
  final DateTime timestamp;

  Map<String, dynamic> toMap() => {
        'id': id,
        'speciesName': speciesName,
        'location': location,
        'notes': notes,
        'isVenomous': isVenomous,
        'timestamp': timestamp.toIso8601String(),
      };

  factory SnakeSighting.fromMap(Map<String, dynamic> map) => SnakeSighting(
        id: map['id'] as String,
        speciesName: map['speciesName'] as String,
        location: map['location'] as String? ?? 'Unknown location',
        notes: map['notes'] as String? ?? '',
        isVenomous: map['isVenomous'] as bool? ?? false,
        timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ??
            DateTime.now(),
      );

  static String encodeList(List<SnakeSighting> items) =>
      jsonEncode(items.map((e) => e.toMap()).toList());

  static List<SnakeSighting> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => SnakeSighting.fromMap(e as Map<String, dynamic>))
        .toList();
  }
}
