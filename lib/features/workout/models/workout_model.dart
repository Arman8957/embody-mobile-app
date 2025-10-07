import 'dart:convert';

import 'data_model.dart';

WorkoutModel workoutModelFromJson(String str) =>
    WorkoutModel.fromJson(json.decode(str));

String workoutModelToJson(WorkoutModel data) => json.encode(data.toJson());

class WorkoutModel {
  final int status;
  final Data data;

  WorkoutModel({required this.status, required this.data});

  factory WorkoutModel.fromJson(Map<String, dynamic> json) =>
      WorkoutModel(status: json["status"], data: Data.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"status": status, "data": data.toJson()};
}

class Workout {
  final String id;
  final String title;
  final String description;
  final bool isPublic;
  final bool timerActive;
  final String createdAt;
  final List<Exercise> exercises;
  final User user;

  Workout({
    required this.id,
    required this.title,
    this.createdAt = '',
    required this.description,
    required this.isPublic,
    required this.timerActive,
    required this.exercises,
    required this.user,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      createdAt: json['created_at'] ?? '',
      description: json['description'] ?? '',
      isPublic: json['is_public'] ?? false,
      timerActive: json['timer_active'] ?? false,
      exercises: (json['exercises'] as List<dynamic>? ?? [])
          .map((e) => Exercise.fromJson(e))
          .toList(),
      user: User.fromJson(json['user'] ?? {}),
    );
  }
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'created_at': createdAt,
        'description': description,
        'is_public': isPublic,
        'timer_active': timerActive,
        'exercises': exercises.map((e) => e.toJson()).toList(),
        'user': user.toJson(),
      };
}

class Exercise {
  final String id;
  final String name;
  final String type;
  final List<WorkoutSet> sets;

  Exercise({
    required this.id,
    required this.name,
    required this.type,
    required this.sets,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      sets: (json['sets'] as List<dynamic>? ?? [])
          .map((s) => WorkoutSet.fromJson(s))
          .toList(),
    );
  }
  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'type': type,
        'sets': sets.map((s) => s.toJson()).toList(),
      };
}

class WorkoutSet {
  final int reps;
  final int weight;
  final String duration;
  final int? distanceKm;

  WorkoutSet({
    required this.reps,
    required this.weight,
    required this.duration,
    this.distanceKm ,
  });

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      reps: json['reps'] ?? 0,
      weight: json['weight'] ?? 0,
      duration: json['duration']?.toString() ?? "0",
      distanceKm: json['distance_km'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() => {
        'reps': reps,
        'weight': weight,
        'distance_km': distanceKm,
        'duration': duration,
      };
}

class User {
  final String id;
  final String displayName;

  User({required this.id, required this.displayName});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      displayName: json['displayName'] ?? 'Unknown',
    );
  }
  Map<String, dynamic> toJson() => {
        '_id': id,
        'displayName': displayName,
      };
}



