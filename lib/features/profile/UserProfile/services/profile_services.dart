import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/models/friend_profile_model.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/models/friend_workout_model.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/model/friend_following_model.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/model/user_model.dart';

class ProfileServices {
  ProfileServices({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseurl,
                connectTimeout: const Duration(seconds: 30),
                receiveTimeout: const Duration(seconds: 30),
              ),
            );

  final Dio _dio;

  Options _authorizedOptions(String token) => Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

  Future<List<FriendFollowing>> fetchFollowing({
    required String token,
    required String userId,
    int page = 1,
    int limit = 12,
  }) async {
    final response = await _dio.get(
      '/users/$userId/following',
      queryParameters: {'page': page, 'limit': limit},
      options: _authorizedOptions(token),
    );

    final data = response.data['data'] as List<dynamic>? ?? <dynamic>[];
    debugPrint('Fetched ${data.length} following profiles');
    return data
        .whereType<Map<String, dynamic>>()
        .map(FriendFollowing.fromJson)
        .toList();
  }

  Future<FriendProfile?> fetchFriendProfile({
    required String token,
    required String friendId,
  }) async {
    final response = await _dio.get(
      '/users/$friendId',
      options: _authorizedOptions(token),
    );
    if (response.statusCode == 200) {
           debugPrint('Fetched profile for friendId: $friendId');
      return FriendProfile.fromJson(
        Map<String, dynamic>.from(response.data as Map),
   
      );
    }
    return null;
  }

  Future<FriendWorkoutResponse> fetchFriendWorkouts({
    required String token,
    required String friendId,
  }) async {
    final response = await _dio.get(
      '/workout/user/$friendId/workouts',
      options: _authorizedOptions(token),
    );
    return FriendWorkoutResponse.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<UserPostModel?> fetchUserPosts({
    required String token,
    required String userId,
    int limit = 5,
    String? afterId,
    DateTime? afterCreatedAt,
  }) async {
    final queryParameters = <String, dynamic>{'limit': limit};
    if (afterId != null && afterCreatedAt != null) {
      queryParameters.addAll({
        'after_id': afterId,
        'after_created_at': afterCreatedAt.toIso8601String(),
      });
    }

    final response = await _dio.get(
      '/posts/user/$userId',
      queryParameters: queryParameters,
      options: _authorizedOptions(token),
    );

    if (response.statusCode == 200) {
      return UserPostModel.fromJson(
        Map<String, dynamic>.from(response.data as Map),
      );
    }
    return null;
  }
}
