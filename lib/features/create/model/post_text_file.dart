import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  String id;
  String title;
  String content;
  String caption;
  bool isPublic;
  bool isFeatured;
  String imageUrl;
  dynamic imagePublicId;
  dynamic videoUrl;
  dynamic videoPublicId;
  DateTime createdAt;
  DateTime updatedAt;
  int likeCount;
  int commentCount;
  String userId;
  dynamic adminId;
  dynamic workoutId;

  Welcome({
    required this.id,
    required this.title,
    required this.content,
    required this.caption,
    required this.isPublic,
    required this.isFeatured,
    required this.imageUrl,
    required this.imagePublicId,
    required this.videoUrl,
    required this.videoPublicId,
    required this.createdAt,
    required this.updatedAt,
    required this.likeCount,
    required this.commentCount,
    required this.userId,
    required this.adminId,
    required this.workoutId,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    id: json["id"],
    title: json["title"],
    content: json["content"],
    caption: json["caption"],
    isPublic: json["is_public"],
    isFeatured: json["is_featured"],
    imageUrl: json["image_url"],
    imagePublicId: json["image_publicId"],
    videoUrl: json["video_url"],
    videoPublicId: json["video_publicId"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    likeCount: json["like_count"],
    commentCount: json["comment_count"],
    userId: json["user_id"],
    adminId: json["admin_id"],
    workoutId: json["workout_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "content": content,
    "caption": caption,
    "is_public": isPublic,
    "is_featured": isFeatured,
    "image_url": imageUrl,
    "image_publicId": imagePublicId,
    "video_url": videoUrl,
    "video_publicId": videoPublicId,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "like_count": likeCount,
    "comment_count": commentCount,
    "user_id": userId,
    "admin_id": adminId,
    "workout_id": workoutId,
  };
}
