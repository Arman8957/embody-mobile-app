import 'dart:convert';
import 'data_model.dart';

WorkoutModel workoutModelFromJson(String str) =>
    WorkoutModel.fromJson(json.decode(str));

String workoutModelToJson(WorkoutModel data) =>
    json.encode(data.toJson());

class WorkoutModel {
  final int status;
  final Data data;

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
