import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/FriendsProfile/screens/friends_profile.dart';
import 'package:michaelcurranmc/features/profile/widget/profile_list.dart';

class ProfileListScreen extends StatelessWidget {
  // Dummy list of profiles
  final List<Map<String, String>> profiles = [
    {
      'name': 'JaneFisher',
      'status': 'Went to gym yesterday',
      'friends': '855',
      'workouts': '28',
      'avatarPath':
          'assets/images/avatar1.jpg', // Replace with actual image path
    },
    {
      'name': 'JohnDoe',
      'status': 'Loves running!',
      'friends': '1024',
      'workouts': '45',
      'avatarPath':
          'assets/images/avatar2.jpg', // Replace with actual image path
    },
    // Add more profiles here
  ];

  ProfileListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,

      body: ListView.builder(
        itemCount: profiles.length,
        itemBuilder: (context, index) {
          return ProfileListTile(
            onTap: () {
              Get.to(FriendsProfile());
            },
            name: profiles[index]['name']!,
            status: profiles[index]['status']!,
            friends: profiles[index]['friends']!,
            workouts: profiles[index]['workouts']!,
            avatarPath: profiles[index]['avatarPath']!,
          );
        },
      ),
    );
  }
}
