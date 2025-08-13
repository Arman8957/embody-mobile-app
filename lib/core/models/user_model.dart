class User {
  final String id;
  final String email;
  final String displayName;
  final String role;
  final bool isVerified;
  final String createdAt;

  User({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    required this.isVerified,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      displayName: json['displayName'],
      role: json['role'],
      isVerified: json['isVerified'],
      createdAt: json['createdAt'],
    );
  }

}