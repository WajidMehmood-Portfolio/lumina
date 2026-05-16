import 'aura_mode.dart';

class AuraEntry {
  final AuraMode mode;
  final int energyLevel;
  final String oneWord;
  final DateTime timestamp;

  AuraEntry({
    required this.mode,
    required this.energyLevel,
    required this.oneWord,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'mode': mode.index,
      'energyLevel': energyLevel,
      'oneWord': oneWord,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory AuraEntry.fromJson(Map<String, dynamic> json) {
    return AuraEntry(
      mode: AuraMode.values[json['mode']],
      energyLevel: json['energyLevel'],
      oneWord: json['oneWord'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
