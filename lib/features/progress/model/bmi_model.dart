
/// New: simple BMI entry model used by create/get endpoints
class BmiEntry {
  final double bmi;
  final double weightKg;
  final double heightCm;
  final double? fatPercentage;
  final double? vo2Max;
  final DateTime recordedAt;

  BmiEntry({
    required this.bmi,
    required this.weightKg,
    required this.heightCm,
    this.fatPercentage,
    this.vo2Max,
    required this.recordedAt,
  });

  factory BmiEntry.fromJson(Map<String, dynamic> json) {
    return BmiEntry(
      bmi: (json['bmi'] as num).toDouble(),
      weightKg: (json['weight_kg'] as num).toDouble(),
      heightCm: (json['height_cm'] as num).toDouble(),
      fatPercentage:
          json['fat_percentage'] != null ? (json['fat_percentage'] as num).toDouble() : null,
      vo2Max: json['vo2_max'] != null ? (json['vo2_max'] as num).toDouble() : null,
      recordedAt: DateTime.parse(json['recorded_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bmi': bmi,
      'weight_kg': weightKg,
      'height_cm': heightCm,
      'fat_percentage': fatPercentage,
      'vo2_max': vo2Max,
      'recorded_at': recordedAt.toIso8601String(),
    };
  }
}