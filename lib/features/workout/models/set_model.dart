class ExerciseSet {
  final String id;
  final String exerciseId;
  final int setNumber;
  final bool timerActive;
  final int weight;
  final int reps;
  final int distanceKm;
  final String duration;
  final DateTime createdAt;

  ExerciseSet({
    required this.id,
    required this.exerciseId,
    required this.setNumber,
    required this.timerActive,
    required this.weight,
    required this.reps,
    required this.distanceKm,
    required this.duration,
    required this.createdAt,
  });

  ExerciseSet copyWith({
    String? id,
    String? exerciseId,
    int? setNumber,
    bool? timerActive,
    int? weight,
    int? reps,
    int? distanceKm,
    String? duration,
    DateTime? createdAt,
  }) {
    return ExerciseSet(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      setNumber: setNumber ?? this.setNumber,
      timerActive: timerActive ?? this.timerActive,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      distanceKm: distanceKm ?? this.distanceKm,
      duration: duration ?? this.duration,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory ExerciseSet.fromJson(Map<String, dynamic> json) => ExerciseSet(
        id: json["id"],
        exerciseId: json["exercise_id"],
        setNumber: json["set_number"],
        timerActive: json["timer_active"],
        weight: json["weight"],
        reps: json["reps"],
        distanceKm: json["distance_km"],
        duration: json["duration"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "exercise_id": exerciseId,
        "set_number": setNumber,
        "timer_active": timerActive,
        "weight": weight,
        "reps": reps,
        "distance_km": distanceKm,
        "duration": duration,
        "created_at": createdAt.toIso8601String(),
      };
}
