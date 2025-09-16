import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:michaelcurranmc/features/workout/controllers/shareworkout_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart'; // Import WorkoutController
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/widgets/workout_summary_card.dart';

class ShareWorkout extends StatelessWidget {
  // Removed final Workout? workout;
  const ShareWorkout({super.key});

  Widget _buildMediaContainer({
    required Widget child,
    required bool isPreview,
    required VoidCallback onTap,
    required Color color,
    required Color borderColor,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isPreview ? Colors.green : borderColor),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildMediaPreview(XFile media) {
    bool isVideo = media.path.endsWith('.mp4') || media.path.endsWith('.mov');
    return Stack(
      alignment: Alignment.center,
      children: [
        if (isVideo)
          const Icon(
            Icons.videocam,
            color: Color(0xFF4CAF50),
            size: 24,
          )
        else
          Image.file(
            File(media.path),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        if (isVideo)
          const Icon(
            Icons.play_circle_fill,
            color: Colors.white70,
            size: 30,
          ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () => Get.find<ShareWorkoutController>().clearMedia(),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(2),
              child: const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(context) {
    // Initialize controllers
    final shareController = Get.put(ShareWorkoutController());
    final workoutController = Get.put(Workoutcontroller());
    Get.put(WorkoutStatsController());

    // Check if there are any workouts to display
    if (workoutController.workouts.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('No workout data to share.'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 350,
          height: 600,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();}
                        ),
                        const SizedBox(width: 8),
                        const Text('Share Workout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFF4CAF50), borderRadius: BorderRadius.circular(20)),
                      child: const Text('Share', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(8)),
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Write something',
                            hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
                          ),
                          style: const TextStyle(fontSize: 16),
                          maxLines: null,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Obx(() {
                        return Row(
                          children: [
                            _buildMediaContainer(
                              onTap: () => shareController.pickMedia(),
                              isPreview: shareController.mediaSource.value == MediaSource.gallery,
                              color: const Color(0xFFF0F8F0),
                              borderColor: const Color(0xFFE0E0E0),
                              child: shareController.mediaSource.value == MediaSource.gallery
                                  ? _buildMediaPreview(shareController.pickedMedia.value!)
                                  : const Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.image_outlined, color: Color(0xFF4CAF50), size: 24),
                                        SizedBox(height: 4),
                                        Text('Add Photos/Videos', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.w500)),
                                      ],
                                    ),
                            ),
                            const SizedBox(width: 12),
                            _buildMediaContainer(
                              onTap: () => shareController.openCamera(),
                              isPreview: shareController.mediaSource.value == MediaSource.camera,
                              color: const Color(0xFFF0F8F0),
                              borderColor: const Color(0xFFE0E0E0),
                              child: shareController.mediaSource.value == MediaSource.camera
                                  ? _buildMediaPreview(shareController.pickedMedia.value!)
                                  : const Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.camera_alt_outlined, color: Color(0xFF4CAF50), size: 24),
                                        SizedBox(height: 4),
                                        Text('Open Camera', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.w500)),
                                      ],
                                    ),
                            ),
                          ],
                        );
                      }),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Workout Summary:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                          Icon(Icons.close, color: Colors.grey[600], size: 20),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // The WorkoutSummaryCard now handles finding the latest workout itself
                      const WorkoutSummaryCard(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}