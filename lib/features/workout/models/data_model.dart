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
        exercises: List<Exercise>.from(
            json["exercises"].map((x) => Exercise.fromJson(x))),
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
