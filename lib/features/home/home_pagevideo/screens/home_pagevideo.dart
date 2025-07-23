import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../widget/video_action_column.dart';
import '../widget/workout_info_container.dart';
import '../widget/username_verified_row.dart';

class HomePageVideo extends StatelessWidget {
  const HomePageVideo({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> videoData = [
      {
        'image': 'assets/images/image1.png',
        'avatar': 'assets/images/avatarimage.png',
        'likes': '1.3M',
        'comments': '10.7M',
        'shares': '30.9K',
        'username': 'JaneFisher',
        'caption': 'Locked in a house together ....',
        'tags': 'time #fyp #quarantine',
      },
      {
        'image': 'assets/images/gymimage.png',
        'avatar': 'assets/images/avatarimage.png',
        'likes': '530K',
        'comments': '2.3M',
        'shares': '12.5K',
        'username': 'JohnDoe',
        'caption': 'The grind never stops 💪',
        'tags': '#motivation #workout #life',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: videoData.length,
        itemBuilder: (context, index) {
          final data = videoData[index];
          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(data['image']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const Positioned(
                top: 20,
                left: 16,
                child: Row(
                  children: [
                    Text(
                      'Following',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      '|',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white38,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'For You',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 16,
                bottom: 120,
                child: VideoActionColumn(
                  avatar: data['avatar'],
                  likes: data['likes'],
                  comments: data['comments'],
                  shares: data['shares'],
                ),
              ),
              Positioned(
                left: 16,
                bottom: 36,
                right: 90,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const WorkoutInfoContainer(),
                    const SizedBox(height: 8),
                    UsernameVerifiedRow(username: data['username']),
                    const SizedBox(height: 4),
                    Text(
                      data['caption'],
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      data['tags'],
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}