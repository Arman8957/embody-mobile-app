// ...existing code...
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

import 'exercise_model.dart';

class Data {
  final String id;
  final String title;
  final dynamic templateId;
  final String description;
  final bool isPublic;
  final bool timerActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic userId;
  final dynamic postId;
  final List<Exercise> exercises;

  Data({
    required this.id,
    required this.title,
    required this.templateId,
    required this.description,
    required this.isPublic,
    required this.timerActive,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.postId,
    required this.exercises,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    // safe helper to parse DateTime
    DateTime parseDate(dynamic v) {
      try {
        if (v == null) return DateTime.now();
        if (v is DateTime) return v;
        return DateTime.parse(v.toString());
      } catch (_) {
        return DateTime.now();
      }
    }

    final exRaw = json["exercises"];
    final List<Exercise> exList = (exRaw is List)
        ? exRaw
            .where((e) => e != null)
            .map<Exercise>((x) {
              try {
                return Exercise.fromJson(Map<String, dynamic>.from(x));
              } catch (_) {
                // If Exercise.fromJson fails, return a minimal placeholder
                return Exercise(
                  id: x?['id']?.toString() ?? '',
                  workoutId: x?['workout_id']?.toString() ?? '',
                  name: x?['name']?.toString() ?? '',
                  type: x?['type']?.toString() ?? '',
                  timerActive: x?['timer_active'] ?? false,
                  createdAt: DateTime.now(),
                  sets: RxList<ExerciseSet>(),
                );
              }
            })
            .toList()
        : <Exercise>[];

    return Data(
      id: (json["id"] ?? '').toString(),
      title: (json["title"] ?? '').toString(),
      templateId: json["template_id"],
      description: (json["description"] ?? '').toString(),
      isPublic: json["is_public"] ?? false,
      timerActive: json["timer_active"] ?? false,
      createdAt: parseDate(json["created_at"]),
      updatedAt: parseDate(json["updated_at"]),
      userId: json["user_id"],
      postId: json["post_id"],
      exercises: exList,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "template_id": templateId,
        "description": description,
        "is_public": isPublic,
        "timer_active": timerActive,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "user_id": userId,
        "post_id": postId,
        "exercises": List<dynamic>.from(exercises.map((x) => x.toJson())),
      };
}