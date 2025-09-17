import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class VideoShimmer extends StatelessWidget {
  const VideoShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background shimmer for video
        Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[500]!,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black,
          ),
        ),
        // Top bar shimmer
        Positioned(
          top: 20,
          left: 16,
          child: Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[500]!,
            child: Row(
              children: [
                Container(
                  width: 70, // Adjusted to match "Following" text width
                  height: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Container(
                  width: 6, // Adjusted for the "|" separator
                  height: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Container(
                  width: 60, // Adjusted to match "For You" text width
                  height: 16,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
        // Action buttons shimmer (right side)
        Positioned(
          right: 16,
          bottom: 136,
          child: Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[500]!,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                Column(
                  children: [
                    Container(width: 32, height: 32, color: Colors.white),
                    const SizedBox(height: 6),
                    Container(
                      width: 20, // Adjusted for like count text
                      height: 12,
                      color: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  children: [
                    Container(width: 32, height: 32, color: Colors.white),
                    const SizedBox(height: 6),
                    Container(
                      width: 20, // Adjusted for comment count text
                      height: 12,
                      color: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  children: [
                    Container(width: 32, height: 32, color: Colors.white),
                    const SizedBox(height: 6),
                    Container(
                      width: 20, // Adjusted for share count text
                      height: 12,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Bottom info shimmer
        Positioned(
          left: 16,
          bottom: 30,
          right: 90,
          child: Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[500]!,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 259,
                  height: 60,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 120, // For "Morning Workout" title
                            height: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                width: 40, // For "Time" label
                                height: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Container(
                                width: 40, // For "60 mins"
                                height: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 50, // For "Volume" label
                                height: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Container(
                                width: 40, // For "2.78 KG"
                                height: 12,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        width: 16, // For the add icon
                        height: 16,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 80, // For username
                      height: 16,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 16, // For verified icon
                      height: 16,
                      color: Colors.white,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Container(
                  width: 180, // For caption
                  height: 14,
                  color: Colors.white,
                ),
                const SizedBox(height: 4),
                Container(
                  width: 100, // For tags
                  height: 14,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
