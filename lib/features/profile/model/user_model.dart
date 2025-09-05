import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
  String id;
  String email;
  String name;
  String displayName;
  String role;
  String bio;
  String userImageUrl;
  String userImageBackurl;
  int? heightCm;
  int? weightKg;
  DateTime? birthdate;
  String? gender;
  String? location;
  bool? isPremium;
  String? privecySetting;
  DateTime? lastLoginAt;
  DateTime createdAt;
  DateTime updatedAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.role,
    required this.bio,
    required this.userImageUrl,
    required this.userImageBackurl,
    this.heightCm,
    this.weightKg,
    this.birthdate,
    this.gender,
    this.location,
    this.isPremium,
    this.privecySetting,
    this.lastLoginAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"] ?? '',
    email: json["email"] ?? '',
    name: json["name"] ?? '',
    displayName: json["displayName"] ?? '',
    role: json["role"] ?? '',
    bio: json["bio"] ?? '',
    userImageUrl: json["userImageUrl"] ?? '',
    userImageBackurl: json["userImageBackurl"] ?? '',
    heightCm: json["height_cm"],
    weightKg: json["weight_kg"],
    birthdate: json["birthdate"] != null
        ? DateTime.parse(json["birthdate"])
        : null,
    gender: json["gender"],
    location: json["location"],
    isPremium: json["is_premium"],
    privecySetting: json["privecy_setting"],
    lastLoginAt: json["last_login_at"] != null
        ? DateTime.parse(json["last_login_at"])
        : null,
    createdAt: json["createdAt"] != null
        ? DateTime.parse(json["createdAt"])
        : DateTime.now(),
    updatedAt: json["updatedAt"] != null
        ? DateTime.parse(json["updatedAt"])
        : DateTime.now(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "displayName": displayName,
    "role": role,
    "bio": bio,
    "userImageUrl": userImageUrl,
    "userImageBackurl": userImageBackurl,
    "height_cm": heightCm,
    "weight_kg": weightKg,
    "birthdate": birthdate?.toIso8601String(),
    "gender": gender,
    "location": location,
    "is_premium": isPremium,
    "privecy_setting": privecySetting,
    "last_login_at": lastLoginAt?.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}
