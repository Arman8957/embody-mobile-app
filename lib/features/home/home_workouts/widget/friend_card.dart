import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/workout_today.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class FriendsCard extends StatelessWidget {
  const FriendsCard({super.key});

  @override
  Widget build(BuildContext context) {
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
          FutureBuilder<List<WorkoutToday>>(
            future: WorkoutService().fetchFriendsWorkoutToday(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Colors.green,
                    strokeWidth: 2,
                  ),
                );
              } else if (snapshot.hasError ||
                  !snapshot.hasData ||
                  snapshot.data!.isEmpty) {
                return const Text(
                  "No friends found or an error occurred.",
                  style: TextStyle(color: Colors.grey),
                );
              } else {
                final friends = snapshot.data!;
                return Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: friends.map((friend) {
                            return _buildFriendAvatar(
                              friend.userImageUrl,
                              friend.hasWorkoutToday,
                              friend.displayName,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        borderRadius: BorderRadius.zero,
                      ),
                      child: TextButton(
                        // You can keep TextButton for the onPressed logic
                        onPressed: () {
                          // Your onPressed logic here
                        },
                        child: Image.asset(
                          // Use Image.asset to display the GIF
                          'assets/animation/fast-forward.gif',
                          width:
                              40, // Match the Container's size or adjust as needed
                          height:
                              40, // Match the Container's size or adjust as needed
                          fit: BoxFit
                              .cover, // Ensures the GIF covers the button area
                        ),
                      ),
                    ),
                  ],
                );
              }
            },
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
