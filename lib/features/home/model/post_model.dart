import 'dart:convert';
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';

Post postFromJson(String str) => Post.fromJson(json.decode(str));

String postToJson(Post data) => json.encode(data.toJson());

class Post {
  final String id;
  final String title;
  final String content;
  final String caption;
  final String? fileUrl; // Image or video URL from API
  final String userId;
  final String workoutId;
  final Workout? workout; // Associated workout
  final String createdAt;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.caption,
    this.fileUrl,
    required this.userId,
    required this.workoutId,
    this.workout,
    required this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      caption: json['caption'] ?? '',
      fileUrl: json['file'] ?? json['file_url'],
      userId: json['user_id'] ?? '',
      workoutId: json['workout_id'] ?? '',
      workout: json['workout'] != null
          ? Workout.fromJson(json['workout'])
          : null,
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'caption': caption,
    'file': fileUrl,
    'user_id': userId,
    'workout_id': workoutId,
    'workout': workout?.toJson(),
    'created_at': createdAt,
  };
}
