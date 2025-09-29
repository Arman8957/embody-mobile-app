import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/screens/friends_profile.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/model/friend_following_model.dart';
import 'package:michaelcurranmc/features/profile/widget/profile_list.dart';

class ProfileListScreen extends StatefulWidget {
  ProfileListScreen({super.key});

  @override
  _ProfileListScreenState createState() => _ProfileListScreenState();
}

class _ProfileListScreenState extends State<ProfileListScreen> {
  List<FriendFollowing> profiles = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchFollowing();
  }

  Future<void> fetchFollowing() async {
    try {
      final token = await StorageService.token;
      final userId = await StorageService.userId;

      if (token == null || userId == null) {
        setState(() {
          isLoading = false;
          errorMessage = 'User not authenticated';
        });
        return;
      }

      final response = await http.get(
        Uri.parse('$baseurl/users/$userId/following?page=1&limit=12'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final List<dynamic> data = jsonData['data'];
        setState(() {
          profiles = data
              .map((json) => FriendFollowing.fromJson(json))
              .toList();
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'Failed to load data: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error fetching data: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : ListView.builder(
              itemCount: profiles.length,
              itemBuilder: (context, index) {
                final profile = profiles[index];
                return ProfileListTile(
                  onTap: () {
                    Get.to(FriendsProfile());
                  },
                  name: profile.displayName,
                  status: profile.bio ?? 'No bio available',
                  friends: profile.followingCount.toString(),
                  workouts:
                      '0', // API doesn't provide workout count, default to 0
                  avatarPath:
                      profile.userImageUrl ??
                      'assets/images/default_avatar.jpg', // Fallback image
                );
              },
            ),
    );
  }
}
