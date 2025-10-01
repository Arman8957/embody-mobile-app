class PhysicalInterval {
  final double avgBmi;
  final double avgWeightKg;
  final double avgHeightCm;
  final double avgFatPercentage;
  final double avgVo2Max;
  final double minBmi;
  final double maxBmi;
  final dynamic bmiTrend;

  PhysicalInterval({
    required this.avgBmi,
    required this.avgWeightKg,
    required this.avgHeightCm,
    required this.avgFatPercentage,
    required this.avgVo2Max,
    required this.minBmi,
    required this.maxBmi,
    this.bmiTrend,
  });

  factory PhysicalInterval.fromJson(Map<String, dynamic> json) {
    double _toDouble(dynamic v) => (v == null) ? 0.0 : (v as num).toDouble();

    return PhysicalInterval(
      avgBmi: _toDouble(json['avgBmi']),
      avgWeightKg: _toDouble(json['avgWeightKg']),
      avgHeightCm: _toDouble(json['avgHeightCm']),
      avgFatPercentage: _toDouble(json['avgFatPercentage']),
      avgVo2Max: _toDouble(json['avgVo2Max']),
      minBmi: _toDouble(json['minBmi']),
      maxBmi: _toDouble(json['maxBmi']),
      bmiTrend: json['bmiTrend'],
    );
  }
}