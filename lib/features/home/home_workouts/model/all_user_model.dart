// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  int total;
  int count;
  List<User> users;

  Welcome({required this.total, required this.count, required this.users});

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    total: json["total"] ?? 0,
    count: json["count"] ?? 0,
    users: List<User>.from(json["users"]?.map((x) => User.fromJson(x)) ?? []),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "count": count,
    "users": List<dynamic>.from(users.map((x) => x.toJson())),
  };
}

class User {
  String id;
  String email;
  String name;
  String displayName;
  String role;
  bool isPremium;
  List<Post> posts;
  DateTime lastLoginAt;
  DateTime createdAt;
  DateTime updatedAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.role,
    required this.isPremium,
    required this.posts,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] ?? "",
    email: json["email"] ?? "",
    name: json["name"] ?? "Unknown",
    displayName: json["displayName"] ?? "Unknown",
    role: json["role"] ?? "user",
    isPremium: json["is_premium"] ?? false,
    posts: List<Post>.from(json["posts"]?.map((x) => Post.fromJson(x)) ?? []),
    lastLoginAt: DateTime.parse(
      json["last_login_at"] ?? DateTime.now().toIso8601String(),
    ),
    createdAt: DateTime.parse(
      json["createdAt"] ?? DateTime.now().toIso8601String(),
    ),
    updatedAt: DateTime.parse(
      json["updatedAt"] ?? DateTime.now().toIso8601String(),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "displayName": displayName,
    "role": role,
    "is_premium": isPremium,
    "posts": List<dynamic>.from(posts.map((x) => x.toJson())),
    "last_login_at": lastLoginAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}

class Post {
  String id;
  String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) =>
      Post(id: json["id"] ?? "", title: json["title"] ?? "");

  Map<String, dynamic> toJson() => {"id": id, "title": title};
}
