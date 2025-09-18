import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/workout/models/data_model.dart';

PostWorkoutModel workoutModelFromJson(String str) =>
    PostWorkoutModel.fromJson(json.decode(str));

String workoutModelToJson(PostWorkoutModel data) => json.encode(data.toJson());

class PostWorkoutModel {
  final int status;
  final Data data;

  PostWorkoutModel({required this.status, required this.data});

  factory PostWorkoutModel.fromJson(Map<String, dynamic> json) =>
      PostWorkoutModel(
        status: json["status"],
        data: Data.fromJson(json["data"]),
      );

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
    final idValue = json['_id'] ?? json['id'] ?? '';
    if (idValue.isEmpty) {
      debugPrint('⚠️ Warning: Empty ID in workout JSON: $json');
    }
    return Workout(
      id: idValue,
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
    final idValue = json['_id'] ?? json['id'] ?? '';
    return Exercise(
      id: idValue,
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      sets: (json['sets'] as List<dynamic>? ?? [])
          .map((s) => WorkoutSet.fromJson(s))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type,
    'sets': sets.map((s) => s.toJson()).toList(),
  };
}

class WorkoutSet {
  final int reps;
  final int weight;
  final String duration;

  WorkoutSet({
    required this.reps,
    required this.weight,
    required this.duration,
  });

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      reps: json['reps'] ?? 0,
      weight: json['weight'] ?? 0,
      duration: json['duration']?.toString() ?? "0",
    );
  }

  Map<String, dynamic> toJson() => {
    'reps': reps,
    'weight': weight,
    'duration': duration,
  };
}

class User {
  final String id;
  final String displayName;

  User({required this.id, required this.displayName});

  factory User.fromJson(Map<String, dynamic> json) {
    final idValue = json['_id'] ?? json['id'] ?? '';
    return User(id: idValue, displayName: json['displayName'] ?? 'Unknown');
  }

  Map<String, dynamic> toJson() => {'id': id, 'displayName': displayName};
}
