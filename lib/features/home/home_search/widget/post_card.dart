// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 164,
      height: 292,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section with Overlay
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 214, // ✅ Slightly reduced for safe space
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/gymimage.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Locked in a house together time...",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Feb 13",
                            style: TextStyle(color: Colors.white60, fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 6), // Slightly reduced spacing

          // Bottom Meta Info
          Row(
            children: const [
              CircleAvatar(
                radius: 10,
                backgroundImage: AssetImage('assets/icons/gym.png'),
              ),
              SizedBox(width: 6),
              Text(
                "JaneFisher",
                style: TextStyle(color: Colors.black, fontSize: 12),
              ),
              SizedBox(width: 4),
              Icon(Icons.verified, color: Colors.blue, size: 12),
              Spacer(),
              Icon(Icons.favorite_border, color: Colors.black54, size: 16),
              SizedBox(width: 4),
              Text(
                "12k",
                style: TextStyle(color: Colors.black, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
