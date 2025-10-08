class WeightSummary {
  final double averageWeightKg;
  final int recordCount;

  const WeightSummary({
    required this.averageWeightKg,
    required this.recordCount,
  });

  factory WeightSummary.fromJson(Map<String, dynamic> json) {
    final avg = json['averageWeightKg'];
    final count = json['recordCount'];
    return WeightSummary(
      averageWeightKg:
          avg is num ? avg.toDouble() : double.tryParse('$avg') ?? 0.0,
      recordCount: count is int ? count : int.tryParse('$count') ?? 0,
    );
  }
}
