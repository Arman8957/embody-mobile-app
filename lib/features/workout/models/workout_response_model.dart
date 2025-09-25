// workout_response_model.dart

import 'dart:convert';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

WorkoutResponse workoutResponseFromJson(String str) =>
    WorkoutResponse.fromJson(json.decode(str));

class WorkoutResponse {
  final int status;
  final _ResponseData data;

  WorkoutResponse({
    required this.status,
    required this.data,
  });

  factory WorkoutResponse.fromJson(Map<String, dynamic> json) =>
      WorkoutResponse(
        status: json["status"],
        data: _ResponseData.fromJson(json["data"]),
      );
}

class _ResponseData {
  final String message;
  final _InnerData data;

  _ResponseData({
    required this.message,
    required this.data,
  });

  factory _ResponseData.fromJson(Map<String, dynamic> json) => _ResponseData(
        message: json["message"],
        data: _InnerData.fromJson(json["data"]),
      );
}

class _InnerData {
  final Workout workout;

  _InnerData({
    required this.workout,
  });

  factory _InnerData.fromJson(Map<String, dynamic> json) => _InnerData(
        workout: Workout.fromJson(json["workout"]),
      );
}