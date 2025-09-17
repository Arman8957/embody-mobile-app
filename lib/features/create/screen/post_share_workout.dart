import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/create/controller/post_share_controller.dart';
import 'package:michaelcurranmc/features/create/controller/text_input_field.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/create/screen/post_history.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:video_player/video_player.dart';
import 'package:michaelcurranmc/features/workout/widgets/work_history_card.dart';

class PostShareWorkout extends StatelessWidget {
  const PostShareWorkout({super.key});

  @override
  Widget build(BuildContext context) {
    final PostShareController controller = Get.put(PostShareController());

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
                            controller.clearAllImages();
                            controller.writeSomethingController.clear();
                            controller.contentController.clear();
                            controller.captionsController.clear();
                            controller.tagsController.clear();
                            controller.clearSelectedWorkout();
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
                    Obx(
                      () => GestureDetector(
                        onTap: controller.isPosting.value
                            ? null
                            : () async {
                                await controller.uploadPost();
                                if (!controller.isPosting.value &&
                                    Get.isSnackbarOpen) {
                                  Get.offNamed(
                                    AppRoute.bottomNavBar,
                                    arguments: {'refresh': true},
                                  );
                                }
                              },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: controller.isPosting.value
                                ? Colors.grey
                                : const Color(0xFF4CAF50),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: controller.isPosting.value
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
                      ),
                    ),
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
                          controller: controller.writeSomethingController,
                          hintText: 'Post Title',
                        ),
                        const SizedBox(height: 20),
                        TextInputField(
                          controller: controller.contentController,
                          hintText: 'Post Content',
                        ),
                        const SizedBox(height: 20),
                        TextInputField(
                          controller: controller.captionsController,
                          hintText: 'Caption (e.g., #LegDay)',
                        ),
                        const SizedBox(height: 20),
                        Obx(() {
                          bool showTagsField = controller.isVideoSelected;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: showTagsField ? 70 : 0,
                            child: showTagsField
                                ? Column(
                                    children: [
                                      // Uncomment and use if tags are needed for videos
                                      // TextInputField(
                                      //   controller: controller.tagsController,
                                      //   hintText: 'Tags for videos',
                                      // ),
                                      const SizedBox(height: 20),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          );
                        }),
                        // Image/Video Selection Row
                        _buildMediaSelectionRow(controller),
                        const SizedBox(height: 30),
                        // Workout Selection/Display Section
                        Obx(() {
                          if (controller.selectedWorkout.value == null) {
                            return GestureDetector(
                              onTap: () async {
                                final selectedWorkout = await Get.to(
                                  () => PostHistorylist(),
                                );
                                if (selectedWorkout != null &&
                                    selectedWorkout is Workout) {
                                  debugPrint(
                                    'DEBUG: Selected workout from PostHistorylist: id=${selectedWorkout.id}, title=${selectedWorkout.title}',
                                  );
                                  controller.setSelectedWorkout(
                                    selectedWorkout,
                                  );
                                  Get.snackbar(
                                    'Success',
                                    'Workout "${selectedWorkout.title}" selected',
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                } else {
                                  debugPrint(
                                    'DEBUG: No workout selected or invalid selection',
                                  );
                                  Get.snackbar(
                                    'Info',
                                    'No workout selected',
                                    snackPosition: SnackPosition.BOTTOM,
                                  );
                                }
                              },
                              child: Container(
                                height: 50,
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9FAFB),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: const Color(0xFFE5E7EB),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Add Workout',
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        color: Color(0xFF18181B),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(
                                      Icons.add,
                                      color: Color(0xFF18181B),
                                      size: 20,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Selected Workout:',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        controller.clearSelectedWorkout();
                                        Get.snackbar(
                                          'Info',
                                          'Workout selection cleared',
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                      },
                                      child: const Icon(Icons.close, size: 20),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                GestureDetector(
                                  onTap: () async {
                                    final newSelected = await Get.to(
                                      () => PostHistorylist(),
                                    );
                                    if (newSelected != null &&
                                        newSelected is Workout) {
                                      controller.setSelectedWorkout(
                                        newSelected,
                                      );
                                      Get.snackbar(
                                        'Success',
                                        'Workout "${newSelected.title}" selected',
                                        snackPosition: SnackPosition.BOTTOM,
                                      );
                                    }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 0,
                                    ),
                                    child: WorkHistoryCard(
                                      workout:
                                          controller.selectedWorkout.value!,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                        }),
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
