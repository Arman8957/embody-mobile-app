// This model uses two classes: ProgressModel for the overall user data,
// and ProgressSummary for the nested time-based statistics (daily, weekly, etc.).

class ProgressSummary {
  final int totalWorkouts;
  final int totalWeightLifted;
  final double totalRunningDistance;

  ProgressSummary({
    required this.totalWorkouts,
    required this.totalWeightLifted,
    required this.totalRunningDistance,
  });

  factory ProgressSummary.fromJson(Map<String, dynamic> json) {
    return ProgressSummary(
      totalWorkouts: json['totalWorkouts'] as int? ?? 0,
      totalWeightLifted: json['totalWeightLifted'] as int? ?? 0,
      // Ensure running distance is treated as a double, defaulting to 0.0
      totalRunningDistance: (json['totalRunningDistance'] as num? ?? 0).toDouble(),
    );
  }
}

class ProgressModel {
  final String id;
  final String displayName;
  final String userImageUrl;
  final bool hasWorkoutToday;
  final int streak;

  // Time period summaries
  final ProgressSummary daily;
  final ProgressSummary weekly;
  final ProgressSummary monthly;
  final ProgressSummary yearly;

  // Custom range summaries (converted to camelCase for Dart conventions)
  final ProgressSummary oneWeek;
  final ProgressSummary twoWeeks;
  final ProgressSummary threeWeeks;
  final ProgressSummary oneMonth;
  final ProgressSummary sixMonths;
  final ProgressSummary oneYear;

  ProgressModel({
    required this.id,
    required this.displayName,
    required this.userImageUrl,
    required this.hasWorkoutToday,
    required this.streak,
    required this.daily,
    required this.weekly,
    required this.monthly,
    required this.yearly,
    required this.oneWeek,
    required this.twoWeeks,
    required this.threeWeeks,
    required this.oneMonth,
    required this.sixMonths,
    required this.oneYear,
  });

  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    // The top-level data object is at response['data']
    final data = json['data'] as Map<String, dynamic>;

    // Helper function to safely parse a nested summary map
    ProgressSummary parseSummary(String key) {
      final summaryJson = data[key] as Map<String, dynamic>?;
      return summaryJson != null
          ? ProgressSummary.fromJson(summaryJson)
          : ProgressSummary(
              totalWorkouts: 0, totalWeightLifted: 0, totalRunningDistance: 0);
    }

    return ProgressModel(
      id: data['id'] as String? ?? 'N/A',
      displayName: data['displayName'] as String? ?? 'User',
      userImageUrl: data['userImageUrl'] as String? ?? '',
      hasWorkoutToday: data['hasWorkoutToday'] as bool? ?? false,
      streak: data['streak'] as int? ?? 0,
      
      // Standard periods
      daily: parseSummary('daily'),
      weekly: parseSummary('weekly'),
      monthly: parseSummary('monthly'),
      yearly: parseSummary('yearly'),

      // Custom periods (mapping the API keys to camelCase fields)
      oneWeek: parseSummary('1week'),
      twoWeeks: parseSummary('2weeks'),
      threeWeeks: parseSummary('3weeks'),
      oneMonth: parseSummary('1month'),
      sixMonths: parseSummary('6months'),
      oneYear: parseSummary('1year'),
    );
  }
}
