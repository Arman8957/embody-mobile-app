import 'package:get/get.dart';
import 'set_model.dart';

class Exercise {
  final String id;
  final String workoutId;
  final String name;
  final dynamic type;
  final bool timerActive;
  final DateTime createdAt;
  final RxList<ExerciseSet> sets;

  Exercise({
    required this.id,
    required this.workoutId,
    required this.name,
    required this.type,
    required this.timerActive,
    required this.createdAt,
    required this.sets,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        id: json["id"],
        workoutId: json["workout_id"],
        name: json["name"],
        type: json["type"],
        timerActive: json["timer_active"],
        createdAt: DateTime.parse(json["created_at"]),
        sets: RxList<ExerciseSet>.from(
            json["sets"].map((x) => ExerciseSet.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "workout_id": workoutId,
        "name": name,
        "type": type,
        "timer_active": timerActive,
        "created_at": createdAt.toIso8601String(),
        "sets": List<dynamic>.from(sets.map((x) => x.toJson())),
      };
}
