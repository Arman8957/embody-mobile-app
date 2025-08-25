import 'dart:convert';

import 'package:get/get.dart';
WorkoutModel workoutModelFromJson(String str) => WorkoutModel.fromJson(json.decode(str));
String workoutModelToJson(WorkoutModel data) => json.encode(data.toJson());
class WorkoutModel {
    int status;
    Data data;

    WorkoutModel({
        required this.status,
        required this.data,
    });

    factory WorkoutModel.fromJson(Map<String, dynamic> json) => WorkoutModel(
        status: json["status"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": data.toJson(),
    };
}

class Data {
    String id;
    String title;
    dynamic templateId;
    String description;
    bool isPublic;
    bool timerActive;
    DateTime createdAt;
    DateTime updatedAt;
    dynamic userId;
    dynamic postId;
    List<Exercise> exercises;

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

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        title: json["title"],
        templateId: json["template_id"],
        description: json["description"],
        isPublic: json["is_public"],
        timerActive: json["timer_active"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        userId: json["user_id"],
        postId: json["post_id"],
        exercises: List<Exercise>.from(json["exercises"].map((x) => Exercise.fromJson(x))),
    );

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

class Exercise {
    String id;
    String workoutId;
    String name;
    dynamic type;
    bool timerActive;
    DateTime createdAt;
    RxList<Set> sets;
    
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
        sets: RxList<Set>.from(json["sets"].map((x) => Set.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "workout_id": workoutId,
        "name": name,
        "type": type,
        "timer_active": timerActive,
        "created_at": createdAt.toIso8601String(),
        "sets": RxList<dynamic>.from(sets.map((x) => x.toJson())),
    };
}

class Set {
    String id;
    String exerciseId;
    int setNumber;
    bool timerActive;
    dynamic weight;
    dynamic reps;
    int distanceKm;
    String duration;
    DateTime createdAt;

    Set({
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
     // 🔄 Add copyWith method
  Set copyWith({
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
    return Set(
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

    factory Set.fromJson(Map<String, dynamic> json) => Set(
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
