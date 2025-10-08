class FriendProfile {
  final String id;
  final String email;
  final String name;
  final String displayName;
  final String role;
  final String? bio;
  final String? userImageUrl;
  final String? userImageBackurl;

  const FriendProfile({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.role,
    this.bio,
    this.userImageUrl,
    this.userImageBackurl,
  });

  factory FriendProfile.fromJson(Map<String, dynamic> json) {
    return FriendProfile(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      displayName: json['displayName'] ?? '',
      role: json['role'] ?? '',
      bio: json['bio'],
      userImageUrl: json['userImageUrl'],
      userImageBackurl: json['userImageBackurl'],
    );
  }
}
