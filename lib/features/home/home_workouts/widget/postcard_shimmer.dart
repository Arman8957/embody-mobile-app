import 'package:flutter/material.dart';

/// A placeholder widget that mimics the layout of a post card with a shimmer effect.
class PostCardShimmer extends StatelessWidget {
  const PostCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info (Avatar and Name)
          Row(
            children: [
              const CircleAvatar(backgroundColor: Colors.white, radius: 20),
              const SizedBox(width: 10),
              Container(width: 120, height: 16, color: Colors.white),
            ],
          ),
          const SizedBox(height: 12),
          // Post Content Placeholder
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ),
    );
  }
}