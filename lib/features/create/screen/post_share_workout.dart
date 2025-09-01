// File: post_share_workout.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/create/controller/post_share_controller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:video_player/video_player.dart';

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
                        TextFormField(
                          controller: controller.writeSomethingController,
                          decoration: InputDecoration(
                            hintText: 'Post Title',
                            filled: true,
                            fillColor: const Color(0xFFF5F5F5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: controller.contentController,
                          decoration: InputDecoration(
                            hintText: 'Post Content',
                            filled: true,
                            fillColor: const Color(0xFFF5F5F5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: controller.captionsController,
                          decoration: InputDecoration(
                            hintText: 'Caption (e.g., #LegDay)',
                            filled: true,
                            fillColor: const Color(0xFFF5F5F5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(16),
                          ),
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
                                      // TextFormField(
                                      //   controller: controller.tagsController,
                                      //   decoration: InputDecoration(
                                      //     hintText: 'Tags for videos',
                                      //     filled: true,
                                      //     fillColor: const Color(0xFFF5F5F5),
                                      //     border: OutlineInputBorder(
                                      //       borderRadius: BorderRadius.circular(
                                      //         8,
                                      //       ),
                                      //       borderSide: BorderSide.none,
                                      //     ),
                                      //     contentPadding: const EdgeInsets.all(
                                      //       16,
                                      //     ),
                                      //   ),
                                      // ),
                                      const SizedBox(height: 20),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          );
                        }),
                        Row(
                          children: [
                            Expanded(
                              child: Obx(() {
                                if (controller.pickedImageFromGallery.value !=
                                    null) {
                                  // This getter already checks if it's a video
                                  bool isVideo = controller.isVideoSelected;
                                  return GestureDetector(
                                    onTap: controller.clearGalleryImage,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: isVideo
                                            ? VideoPlayerThumbnail(
                                                videoFile: File(
                                                  controller
                                                      .pickedImageFromGallery
                                                      .value!
                                                      .path,
                                                ),
                                              )
                                            : Image.file(
                                                File(
                                                  controller
                                                      .pickedImageFromGallery
                                                      .value!
                                                      .path,
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                  );
                                } else {
                                  return GestureDetector(
                                    onTap: controller.pickPhotosVideos,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0F8F0),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: const Color(0xFFE0E0E0),
                                        ),
                                      ),
                                      child: const Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                  );
                                }
                              }),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Obx(() {
                                if (controller.pickedImageFromCamera.value !=
                                    null) {
                                  // Check if the selected file from camera is a video
                                  bool isVideo = controller.isVideoSelected;
                                  return GestureDetector(
                                    onTap: controller.clearCameraImage,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: isVideo
                                            ? VideoPlayerThumbnail(
                                                videoFile: File(
                                                  controller
                                                      .pickedImageFromCamera
                                                      .value!
                                                      .path,
                                                ),
                                              )
                                            : Image.file(
                                                File(
                                                  controller
                                                      .pickedImageFromCamera
                                                      .value!
                                                      .path,
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ),
                                  );
                                } else {
                                  return GestureDetector(
                                    onTap: controller.openCamera,
                                    child: Container(
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0F8F0),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: const Color(0xFFE0E0E0),
                                        ),
                                      ),
                                      child: const Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                  );
                                }
                              }),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const CreateWorkout(),
                              ),
                            );
                          },
                          child: Container(
                            height: 50,
                            width: 180,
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
                        ),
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
