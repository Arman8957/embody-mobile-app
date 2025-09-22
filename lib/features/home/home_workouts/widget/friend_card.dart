

import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/workout_today.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class FriendsCard extends StatelessWidget {
  const FriendsCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample user IDs (replace with actual user IDs from your app)
    final List<String> userIds = [
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7', // Repeated for demo
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
      '502fb94b-33de-4643-9217-b7f2835b5cd7',
    ];

    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Friends who went to gym today",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: userIds.map((userId) {
                      return FutureBuilder<WorkoutToday?>(
                        future: WorkoutService().fetchWorkoutToday(userId),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: CircularProgressIndicator(
                                color: Colors.green,
                                strokeWidth: 2,
                              ),
                            );
                          } else if (snapshot.hasError || !snapshot.hasData) {
                            return _buildFriendAvatar(null, false, '@Unknown');
                          } else {
                            final data = snapshot.data!;
                            return _buildFriendAvatar(
                              data.userImageUrl,
                              data.hasWorkoutToday,
                              data.displayName,
                            );
                          }
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
              Container(
                width: 100,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF57C773),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Add Friend",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFriendAvatar(
    String? imageUrl,
    bool hasWorkoutToday,
    String displayName,
  ) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: hasWorkoutToday ? Colors.green : Colors.red,
          width: 2,
        ),
      ),
      child: CircleAvatar(
        radius: 20,
        backgroundImage: imageUrl != null && imageUrl.isNotEmpty
            ? NetworkImage(imageUrl)
            : const AssetImage('assets/images/avatarimage.png')
                  as ImageProvider,
        child: imageUrl == null || imageUrl.isEmpty
            ? Center(
                child: Text(
                  displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
