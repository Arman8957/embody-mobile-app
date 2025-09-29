import 'dart:convert';

class FriendFollowing {
  final String id;
  final String email;
  final String? bio;
  final String displayName;
  final String? userImageUrl;
  final String privacySetting;
  final bool hasWorkoutToday;
  final int followingCount;

  FriendFollowing({
    required this.id,
    required this.email,
    this.bio,
    required this.displayName,
    this.userImageUrl,
    required this.privacySetting,
    required this.hasWorkoutToday,
    required this.followingCount,
  });

  factory FriendFollowing.fromJson(Map<String, dynamic> json) {
    return FriendFollowing(
      id: json['id'] as String,
      email: json['email'] as String,
      bio: json['bio'] as String?,
      displayName: json['displayName'] as String,
      userImageUrl: json['userImageUrl'] as String?,
      privacySetting: json['privacy_setting'] as String,
      hasWorkoutToday: json['hasWorkoutToday'] as bool,
      followingCount: json['followingCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'bio': bio,
      'displayName': displayName,
      'userImageUrl': userImageUrl,
      'privacy_setting': privacySetting,
      'hasWorkoutToday': hasWorkoutToday,
      'followingCount': followingCount,
    };
  }
}
