// lib/features/home/home_workouts/model/comment.dart
import 'dart:convert';

/// -------------------- JSON Helpers --------------------
Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));
String welcomeToJson(Welcome data) => json.encode(data.toJson());

/// -------------------- Response Wrapper --------------------
class Welcome {
  /// For single comment response
  Comment? comment;

  /// For multiple comments response
  List<Comment> comments;

  int? totalComments;
  int commentCount;

  Welcome({
    this.comment,
    this.comments = const [],
    this.totalComments,
    required this.commentCount,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) {
    if (json.containsKey("comment")) {
      // Single comment response
      return Welcome(
        comment: Comment.fromJson(json["comment"]),
        commentCount: json["commentCount"],
      );
    } else {
      // Multiple comments response
      return Welcome(
        comments: List<Comment>.from(
          json["comments"].map((x) => Comment.fromJson(x)),
        ),
        totalComments: json["totalComments"],
        commentCount: json["commentCount"],
      );
    }
  }

  Map<String, dynamic> toJson() {
    if (comment != null) {
      return {"comment": comment!.toJson(), "commentCount": commentCount};
    } else {
      return {
        "comments": comments.map((x) => x.toJson()).toList(),
        "totalComments": totalComments,
        "commentCount": commentCount,
      };
    }
  }
}

/// -------------------- Comment Model --------------------
class Comment {
  String id;
  String content;
  String userId;
  String postId;
  String? parentId;
  DateTime createdAt;
  DateTime updatedAt;
  User? user;
  List<Comment> replies;

  Comment({
    required this.id,
    required this.content,
    required this.userId,
    required this.postId,
    this.parentId,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.replies = const [],
  });

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    id: json["id"],
    content: json["content"],
    userId: json["user_id"],
    postId: json["post_id"],
    parentId: json["parent_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    user: json["user"] != null ? User.fromJson(json["user"]) : null,
    replies:
        (json["replies"] as List<dynamic>?)
            ?.map((x) => Comment.fromJson(x))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "content": content,
    "user_id": userId,
    "post_id": postId,
    "parent_id": parentId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    if (user != null) "user": user!.toJson(),
    "replies": replies.map((x) => x.toJson()).toList(),
  };
}

/// -------------------- User Model --------------------
class User {
  String id;
  String displayName;

  User({required this.id, required this.displayName});

  factory User.fromJson(Map<String, dynamic> json) =>
      User(id: json["id"], displayName: json["displayName"]);

  Map<String, dynamic> toJson() => {"id": id, "displayName": displayName};
}