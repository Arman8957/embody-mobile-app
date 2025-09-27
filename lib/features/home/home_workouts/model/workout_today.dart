class WorkoutToday {
  final String id;
  final String displayName;
  final String? userImageUrl;
  final bool hasWorkoutToday;

  WorkoutToday({
    required this.id,
    required this.displayName,
    this.userImageUrl,
    required this.hasWorkoutToday,
  });

  factory WorkoutToday.fromJson(Map<String, dynamic> json) {
    return WorkoutToday(
      id: json['id'],
      displayName: json['displayName'],
      userImageUrl: json['userImageUrl'],
      hasWorkoutToday: json['hasWorkoutToday'],
    );
  }
}
