
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/create/controller/post_share_controller.dart';
import 'package:michaelcurranmc/features/create/controller/text_input_field.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/widgets/workout_summary_card.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:video_player/video_player.dart';

class ShareWorkout extends StatefulWidget {
  const ShareWorkout({super.key});

  @override
  State<ShareWorkout> createState() => _ShareWorkoutState();
}

class _ShareWorkoutState extends State<ShareWorkout> {
  late final PostShareController shareController;
  late final Workoutcontroller workoutController;

  @override
  void initState() {
    super.initState();
    shareController = Get.isRegistered<PostShareController>()
        ? Get.find<PostShareController>()
        : Get.put(PostShareController());
    workoutController = Get.isRegistered<Workoutcontroller>()
        ? Get.find<Workoutcontroller>()
        : Get.put(Workoutcontroller());
    if (!Get.isRegistered<WorkoutStatsController>()) {
      Get.put(WorkoutStatsController());
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await shareController.ensureLastWorkoutLoaded();
      if (workoutController.workouts.isEmpty) {
        await workoutController.refreshData();
      }
      // if (mounted && shareController.selectedWorkout.value == null) {
      //   await shareController.prefillLatestWorkout();
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 350,
          height: 700,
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
                            shareController.clearAllImages();
                        
                            shareController.writeSomethingController.clear();
                            shareController.contentController.clear();
                            shareController.captionsController.clear();
                            shareController.tagsController.clear();
                            shareController.clearSelectedWorkout();
                            Get.back();
                             Get.back();
                          },
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Share Workout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Obx(() {
                      final hasWorkout =
                          (shareController.selectedWorkout.value ??
                                  shareController.lastWorkout.value) !=
                              null;
                      final bool canShare =
                          hasWorkout && !shareController.isPosting.value;

                      return GestureDetector(
                        onTap: canShare
                            ? () async {
                                await shareController.uploadworkoutPost();
                                if (!shareController.isPosting.value &&
                                    Get.isSnackbarOpen) {
                                  Get.offNamed(
                                    AppRoute.bottomNavBar,
                                    arguments: {'refresh': true},
                                  );
                                }
                              }
                            : null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: shareController.isPosting.value
                                ? Colors.grey
                                : canShare
                                ? const Color(0xFF4CAF50)
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: shareController.isPosting.value
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Share',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextInputField(
                          controller: shareController.writeSomethingController,
                          hintText: 'Post Title',
                        ),
                        const SizedBox(height: 20),
                        TextInputField(
                          controller: shareController.contentController,
                          hintText: 'Post Content',
                        ),
                        const SizedBox(height: 20),
                        TextInputField(
                          controller: shareController.captionsController,
                          hintText: 'Caption (e.g., #LegDay)',
                        ),
                        const SizedBox(height: 20),
                        Obx(() {
                          final bool showTagsField =
                              shareController.isVideoSelected;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: showTagsField ? 70 : 0,
                            child: showTagsField
                                ? Column(children: const [SizedBox(height: 20)])
                                : const SizedBox.shrink(),
                          );
                        }),
                        _buildMediaSelectionRow(shareController),
                        const SizedBox(height: 30),
                        const Text(
                          'Last Workout Summary',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const WorkoutSummaryCard(),
                      ],
                    ),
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

Widget _buildMediaSelectionRow(PostShareController controller) {
  return Obx(
    () => Row(
      children: [
        Expanded(
          child: controller.pickedImageFromGallery.value != null
              ? GestureDetector(
                  onTap: controller.clearGalleryImage,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: controller.isVideoSelected
                          ? VideoPlayerThumbnail(
                              videoFile: File(
                                controller.pickedImageFromGallery.value!.path,
                              ),
                            )
                          : Image.file(
                              File(
                                controller.pickedImageFromGallery.value!.path,
                              ),
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: controller.pickPhotosVideos,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F8F0),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_outlined,
                          color: Color(0xFF4CAF50),
                          size: 24,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Add Photos/Videos',
                          style: TextStyle(
                            color: Color(0xFF4CAF50),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: controller.pickedImageFromCamera.value != null
              ? GestureDetector(
                  onTap: controller.clearCameraImage,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: controller.isVideoSelected
                          ? VideoPlayerThumbnail(
                              videoFile: File(
                                controller.pickedImageFromCamera.value!.path,
                              ),
                            )
                          : Image.file(
                              File(
                                controller.pickedImageFromCamera.value!.path,
                              ),
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: controller.openCamera,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F8F0),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          color: Color(0xFF4CAF50),
                          size: 24,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Open Camera',
                          style: TextStyle(
                            color: Color(0xFF4CAF50),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    ),
  );
}

class VideoPlayerThumbnail extends StatefulWidget {
  final File videoFile;

  const VideoPlayerThumbnail({super.key, required this.videoFile});

  @override
  _VideoPlayerThumbnailState createState() => _VideoPlayerThumbnailState();
}

class _VideoPlayerThumbnailState extends State<VideoPlayerThumbnail> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.videoFile)
      ..initialize()
          .then((_) {
            setState(() {
              _isInitialized = true;
            });
          })
          .catchError((error) {
            debugPrint('Error initializing video controller: $error');
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isInitialized) {
      return Stack(
        alignment: Alignment.center,
        children: [
          VideoPlayer(_controller),
          const Icon(Icons.play_circle_fill, color: Colors.white, size: 40),
        ],
      );
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }
}
