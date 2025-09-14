import 'dart:convert';

/// -------------------- JSON Helpers --------------------
Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));
String welcomeToJson(Welcome data) => json.encode(data.toJson());

/// -------------------- Response Wrapper --------------------
class Welcome {
  Comment? comment;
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
      return Welcome(
        comment: Comment.fromJson(json["comment"]),
        commentCount: json["commentCount"],
      );
    } else {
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
  int depth;
  bool liked;
  int likeCount;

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
    this.depth = 0,
    this.liked = false,
    this.likeCount = 0,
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
    depth: json["depth"] ?? 0,
    liked: json["liked"] ?? false,
    likeCount: json["like_count"] ?? 0,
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
    "depth": depth,
    "liked": liked,
    "like_count": likeCount,
  };

  Comment copyWith({
    String? id,
    String? content,
    String? userId,
    String? postId,
    String? parentId,
    DateTime? createdAt,
    DateTime? updatedAt,
    User? user,
    List<Comment>? replies,
    int? depth,
    bool? liked,
    int? likeCount,
  }) {
    return Comment(
      id: id ?? this.id,
      content: content ?? this.content,
      userId: userId ?? this.userId,
      postId: postId ?? this.postId,
      parentId: parentId ?? this.parentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      user: user ?? this.user,
      replies: replies ?? this.replies,
      depth: depth ?? this.depth,
      liked: liked ?? this.liked,
      likeCount: likeCount ?? this.likeCount,
    );
  }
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
