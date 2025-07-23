import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HomePageVideo extends StatelessWidget {
  const HomePageVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Video area (replace with actual video player in real app)
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/gym_sample.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Right side icons (profile, like, comment, share)
          Positioned(
            right: 16,
            bottom: 120,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile icon
                CircleAvatar(
                  backgroundImage: AssetImage('assets/images/profile_sample.png'),
                  radius: 24,
                ),
                const SizedBox(height: 20),

                // Like
                Icon(Iconsax.heart, color: Colors.white, size: 32),
                const SizedBox(height: 4),
                Text('1.3M', style: TextStyle(color: Colors.white)),

                const SizedBox(height: 20),

                // Comment
                Icon(Iconsax.message, color: Colors.white, size: 32),
                const SizedBox(height: 4),
                Text('10.7M', style: TextStyle(color: Colors.white)),

                const SizedBox(height: 20),

                // Share
                Icon(Iconsax.send_2, color: Colors.white, size: 32),
                const SizedBox(height: 4),
                Text('30.9K', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),

          // Bottom video info
          Positioned(
            left: 16,
            bottom: 40,
            right: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Video details
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Morning Workout',
                        style: TextStyle(color: Colors.white),
                      ),
<<<<<<< Updated upstream
                      SizedBox(width: 10),
                      Text(
                        'Time 60 mins',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Volume 2.78 KG',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
=======
                      const SizedBox(height: 4),
                      // Bottom Row: Time + Volume + Add Icon

                      // Added this part
                      SizedBox(
                        width: 187,
                        height: 20,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 81,
                              height: 20,
                              child: const Text(
                                'Time 60 mins',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 15,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            SizedBox(
                              width: 92,
                              height: 20,
                              child: const Text(
                                'Volume 2.78 KG',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.add, size: 14, color: Colors.green),
                          ],
                        ),
>>>>>>> Stashed changes
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Username and description
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '@JaneFisher  ',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: 'Locked in a house together... #time #fyp #quarantine',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Top navigation tabs (Following | For You)
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Following', style: TextStyle(color: Colors.white70)),
                SizedBox(width: 20),
                Text('For You', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
