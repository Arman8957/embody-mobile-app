// 👤 User Model
class User {
  final String id;           // 🆔 User unique ID
  final String name;         // 👤 User name
  final String email;        // 📧 Email address
  final String displayName;  // 🏷️ Display name
  final String role;         // 👔 User role
  final bool isVerified;     // ✅ Verification status

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.displayName,
    required this.role,
    required this.isVerified,
  });

  // 📥 Create User from JSON response
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      displayName: json['displayName'] ?? '',
      role: json['role'] ?? 'user',
      isVerified: json['isVerified'] ?? false,
    );
  }
}