import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';

// Model for the API response
class WorkoutToday {
  final String id;
  final String displayName;
  final String? userImageUrl;
  final bool hasWorkoutToday;

  WorkoutToday({
    required this.id,
    required this.displayName,
    this.userImageUrl,
    required this.hasWorkoutToday,
  });

  factory WorkoutToday.fromJson(Map<String, dynamic> json) {
    return WorkoutToday(
      id: json['id'],
      displayName: json['displayName'],
      userImageUrl: json['userImageUrl'],
      hasWorkoutToday: json['hasWorkoutToday'],
    );
  }
}

// Service to fetch workout data
class WorkoutService {
  Future<WorkoutToday?> fetchWorkoutToday(String userId) async {
    try {
      // Ensure StorageService is initialized
      await StorageService.init();
      final token = await StorageService.token;

      if (token == null || token.isEmpty) {
        print('❌ No token found');
        return null;
      }

      final response = await http.get(
        Uri.parse('$baseurl/users/$userId/workout-today'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WorkoutToday.fromJson(json['data']);
      } else {
        print('Failed to fetch workout data: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching workout data: $e');
      return null;
    }
  }
}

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
