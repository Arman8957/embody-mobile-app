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
    total: json["total"],
    count: json["count"],
    users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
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
  Name name;
  Name displayName;
  Role role;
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
    id: json["id"],
    email: json["email"],
    name: nameValues.map[json["name"]]!,
    displayName: nameValues.map[json["displayName"]]!,
    role: roleValues.map[json["role"]]!,
    isPremium: json["is_premium"],
    posts: List<Post>.from(json["posts"].map((x) => Post.fromJson(x))),
    lastLoginAt: DateTime.parse(json["last_login_at"]),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": nameValues.reverse[name],
    "displayName": nameValues.reverse[displayName],
    "role": roleValues.reverse[role],
    "is_premium": isPremium,
    "posts": List<dynamic>.from(posts.map((x) => x.toJson())),
    "last_login_at": lastLoginAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}

enum Name { MUGDHO, SOLIM1234 }

final nameValues = EnumValues({
  "Mugdho": Name.MUGDHO,
  "@solim1234": Name.SOLIM1234,
});

class Post {
  String id;
  String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) =>
      Post(id: json["id"], title: json["title"]);

  Map<String, dynamic> toJson() => {"id": id, "title": title};
}

enum Role { USER }

final roleValues = EnumValues({"user": Role.USER});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
