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
  String userImageUrl;
  String userImageBackurl;
  String bio;
  String role;
  bool isPremium;
  bool? isFollowing;
  List<Post> posts;
  DateTime lastLoginAt;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime? birthdate;
  String? gender;
  int? heightCm;
  int? weightKg;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.userImageUrl,
    required this.userImageBackurl,
    required this.bio,
    required this.role,
    required this.isPremium,
    this.isFollowing,
    required this.posts,
    required this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
    this.birthdate,
    this.gender,
    this.heightCm,
    this.weightKg,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] ?? '',
    email: json["email"] ?? '',
    name: json["name"] ?? '',
    displayName: json["displayName"] ?? '',
    userImageUrl: json["userImageUrl"] ?? '',
    userImageBackurl: json["userImageBackurl"] ?? '',
    bio: json["bio"] ?? '',
    role: json["role"] ?? '',
    isPremium: json["is_premium"] ?? false,
    isFollowing: json["isFollowing"],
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
    birthdate: json["birthdate"] != null
        ? DateTime.parse(json["birthdate"])
        : null,
    gender: json["gender"],
    heightCm: json["height_cm"],
    weightKg: json["weight_kg"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "displayName": displayName,
    "userImageUrl": userImageUrl,
    "userImageBackurl": userImageBackurl,
    "bio": bio,
    "role": role,
    "is_premium": isPremium,
    "isFollowing": isFollowing,
    "posts": List<dynamic>.from(posts.map((x) => x.toJson())),
    "last_login_at": lastLoginAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "birthdate": birthdate?.toIso8601String(),
    "gender": gender,
    "height_cm": heightCm,
    "weight_kg": weightKg,
  };

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? displayName,
    String? userImageUrl,
    String? userImageBackurl,
    String? bio,
    String? role,
    bool? isPremium,
    bool? isFollowing,
    List<Post>? posts,
    DateTime? lastLoginAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? birthdate,
    String? gender,
    int? heightCm,
    int? weightKg,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      displayName: displayName ?? this.displayName,
      userImageUrl: userImageUrl ?? this.userImageUrl,
      userImageBackurl: userImageBackurl ?? this.userImageBackurl,
      bio: bio ?? this.bio,
      role: role ?? this.role,
      isPremium: isPremium ?? this.isPremium,
      isFollowing: isFollowing ?? this.isFollowing,
      posts: posts ?? this.posts,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
    );
  }
}

class Post {
  String id;
  String title;

  Post({required this.id, required this.title});

  factory Post.fromJson(Map<String, dynamic> json) =>
      Post(id: json["id"] ?? '', title: json["title"] ?? '');

  Map<String, dynamic> toJson() => {"id": id, "title": title};
}
