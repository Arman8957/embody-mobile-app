class User {
  final String id;
  final String email;
  final String name;
  final String displayName;
  final String role;
  final String bio;
  final String userImageUrl;
  final String userImageBackurl;
  final bool isPremium;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? birthdate;
  final String? gender;
  final int? heightCm;
  final int? weightKg;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.role,
    required this.bio,
    required this.userImageUrl,
    required this.userImageBackurl,
    required this.isPremium,
    required this.createdAt,
    required this.updatedAt,
    this.birthdate,
    this.gender,
    this.heightCm,
    this.weightKg,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      displayName: json['displayName'] ?? '',
      role: json['role'] ?? '',
      bio: json['bio'] ?? '',
      userImageUrl: json['userImageUrl'] ?? '',
      userImageBackurl: json['userImageBackurl'] ?? '',
      isPremium: json['is_premium'] ?? false,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
      birthdate: json['birthdate'] != null
          ? DateTime.parse(json['birthdate'])
          : null,
      gender: json['gender'],
      heightCm: json['height_cm'],
      weightKg: json['weight_kg'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'displayName': displayName,
      'role': role,
      'bio': bio,
      'userImageUrl': userImageUrl,
      'userImageBackurl': userImageBackurl,
      'is_premium': isPremium,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'birthdate': birthdate?.toIso8601String(),
      'gender': gender,
      'height_cm': heightCm,
      'weight_kg': weightKg,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? displayName,
    String? role,
    String? bio,
    String? userImageUrl,
    String? userImageBackurl,
    bool? isPremium,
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
      role: role ?? this.role,
      bio: bio ?? this.bio,
      userImageUrl: userImageUrl ?? this.userImageUrl,
      userImageBackurl: userImageBackurl ?? this.userImageBackurl,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
    );
  }
}
