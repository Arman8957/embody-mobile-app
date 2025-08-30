// lib/features/home/home_workouts/model/comment.dart
import 'dart:convert';

Comment commentFromJson(String str) => Comment.fromJson(json.decode(str));

String commentToJson(Comment data) => json.encode(data.toJson());

class Comment {
  String id;
  String content;
  String userId;
  String postId;
  String? parentId;
  DateTime createdAt;
  DateTime updatedAt;
  User user;
  List<Comment> replies;

  Comment({
    required this.id,
    required this.content,
    required this.userId,
    required this.postId,
    this.parentId,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
    required this.replies,
  });

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: json["id"],
        content: json["content"],
        userId: json["user_id"],
        postId: json["post_id"],
        parentId: json["parent_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        user: User.fromJson(json["user"]),
        replies: ((json["replies"] as List<dynamic>?)
                ?.map((x) => Comment.fromJson(x))
                .toList() ?? [])
              ..sort((a, b) => a.createdAt.compareTo(b.createdAt)), // Sort replies oldest first
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "content": content,
        "user_id": userId,
        "post_id": postId,
        "parent_id": parentId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "user": user.toJson(),
        "replies": replies.map((x) => x.toJson()).toList(),
      };
}

class User {
  String id;
  String displayName;

  User({
    required this.id,
    required this.displayName,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        displayName: json["displayName"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "displayName": displayName,
      };
}
