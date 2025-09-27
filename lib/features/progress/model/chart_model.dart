

/// Represents a single day's metrics within the week.
class WeeklyMetricsData {
  final String day;
  final double duration; // in minutes
  final double volume;
  final int reps;

  WeeklyMetricsData({
    required this.day,
    required this.duration,
    required this.volume,
    required this.reps,
  });

  factory WeeklyMetricsData.fromJson(Map<String, dynamic> json) {
    return WeeklyMetricsData(
      day: json['day'] as String,
      // Ensure all numeric fields are treated as doubles or ints as appropriate
      duration: (json['duration'] as num).toDouble(), 
      volume: (json['volume'] as num).toDouble(),
      reps: json['reps'] as int,
    );
  }
}

/// Represents the overall weekly metrics response.
class WeeklyMetricsModel {
  final double totalHoursThisWeek;
  final int totalReps;
  final double totalVolume;
  final double totalDurationMinutes;
  final List<WeeklyMetricsData> weeklyMetrics;

  WeeklyMetricsModel({
    required this.totalHoursThisWeek,
    required this.totalReps,
    required this.totalVolume,
    required this.totalDurationMinutes,
    required this.weeklyMetrics,
  });

  factory WeeklyMetricsModel.fromJson(Map<String, dynamic> json) {
    // The top level has a "data" key holding the metrics
    final data = json['data'] as Map<String, dynamic>;
    
    // Parse the weeklyMetrics list
    final List<dynamic> metricsList = data['weeklyMetrics'] as List<dynamic>;
    final weeklyMetrics = metricsList
        .map((item) => WeeklyMetricsData.fromJson(item as Map<String, dynamic>))
        .toList();

    return WeeklyMetricsModel(
      totalHoursThisWeek: (data['totalHoursThisWeek'] as num).toDouble(),
      totalReps: data['totalReps'] as int,
      totalVolume: (data['totalVolume'] as num).toDouble(),
      totalDurationMinutes: (data['totalDurationMinutes'] as num).toDouble(),
      weeklyMetrics: weeklyMetrics,
    );
  }
}
