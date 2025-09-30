// // lib/features/workout/widgets/share_workout.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';

// import 'package:michaelcurranmc/features/workout/controllers/shareworkout_controller.dart';
// import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
// import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
// import 'package:michaelcurranmc/features/workout/widgets/workout_summary_card.dart';

// class ShareWorkout extends StatefulWidget {
//   const ShareWorkout({super.key});

//   @override
//   State<ShareWorkout> createState() => _ShareWorkoutState();
// }

// class _ShareWorkoutState extends State<ShareWorkout> {
//   late final Workoutcontroller workoutController;
//   late final ShareWorkoutController shareController;

//   @override
//   void initState() {
//     super.initState();
//     // Create/resolve controllers ONCE
//     workoutController = Get.put(Workoutcontroller());
//     shareController = Get.put(ShareWorkoutController());
//     Get.put(WorkoutStatsController());

//     // Make sure we have a last workout in memory
//     workoutController.ensureLastWorkoutLoaded();
//   }

//   // Pop only when possible (prevents double-pop crash)
//   void safeClose({int times = 1}) {
//     int popped = 0;
//     while ((Get.key.currentState?.canPop() ?? false) && popped < times) {
//       Get.back();
//       popped++;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // If nothing is loaded at all, show a simple back card
//     if (workoutController.workouts.isEmpty &&
//         workoutController.lastWorkout.value == null) {
//       return Scaffold(
//         backgroundColor: Colors.transparent,
//         body: Center(
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white, borderRadius: BorderRadius.circular(12)),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text('No workout data to share.'),
//                 const SizedBox(height: 16),
//                 ElevatedButton(
//                   onPressed: () => safeClose(times: 1),
//                   child: const Text('Go Back'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: Center(
//         child: Container(
//           width: 350,
//           height: 800,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
//           ),
//           child: Column(
//             children: [
//               // Header
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(children: [
//                       IconButton(
//                         icon: const Icon(Icons.close, size: 20),
//                         onPressed: () => safeClose(times: 1),
//                       ),
//                       const SizedBox(width: 8),
//                       const Text(
//                         'Share Workout',
//                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                       ),
//                     ]),
//                     // Share button: green only when lastWorkout exists and not loading
//                     Obx(() {
//                       final hasLast = workoutController.lastWorkout.value != null;
//                       final isLoading = workoutController.isLoading.value;
//                       final enabled = hasLast && !isLoading;

//                       return InkWell(
//                         onTap: enabled ? _onSharePressed : null,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                           decoration: BoxDecoration(
//                             color: enabled ? const Color(0xFF4CAF50) : Colors.grey,
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: isLoading
//                               ? const SizedBox(
//                                   width: 16,
//                                   height: 16,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                                   ),
//                                 )
//                               : const Text(
//                                   'Share',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                         ),
//                       );
//                     }),
//                   ],
//                 ),
//               ),

//               // Body
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: SingleChildScrollView(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _inputBox(
//                           controller: workoutController.titlecontroller,
//                           hint: 'Title *',
//                         ),
//                         const SizedBox(height: 20),
//                         _inputBox(
//                           controller: workoutController.captioncontroller,
//                           hint: 'Caption',
//                         ),
//                         const SizedBox(height: 20),
//                         _inputBox(
//                           controller: workoutController.contentcontroller,
//                           hint: 'Description *',
//                           maxLines: null,
//                         ),
//                         const SizedBox(height: 20),

//                         // Media row
//                         Obx(() {
//                           return Row(
//                             children: [
//                               _buildMediaContainer(
//                                 onTap: () => shareController.pickMedia(),
//                                 isPreview: shareController.mediaSource.value == MediaSource.gallery &&
//                                     shareController.pickedMedia.value != null,
//                                 color: const Color(0xFFF0F8F0),
//                                 borderColor: const Color(0xFFE0E0E0),
//                                 child: shareController.mediaSource.value == MediaSource.gallery &&
//                                         shareController.pickedMedia.value != null
//                                     ? _buildMediaPreview(shareController.pickedMedia.value!)
//                                     : const _MediaPrompt(
//                                         icon: Icons.image_outlined,
//                                         text: 'Add Photos/Videos',
//                                       ),
//                               ),
//                               const SizedBox(width: 12),
//                               _buildMediaContainer(
//                                 onTap: () => shareController.openCamera(),
//                                 isPreview: shareController.mediaSource.value == MediaSource.camera &&
//                                     shareController.pickedMedia.value != null,
//                                 color: const Color(0xFFF0F8F0),
//                                 borderColor: const Color(0xFFE0E0E0),
//                                 child: shareController.mediaSource.value == MediaSource.camera &&
//                                         shareController.pickedMedia.value != null
//                                     ? _buildMediaPreview(shareController.pickedMedia.value!)
//                                     : const _MediaPrompt(
//                                         icon: Icons.camera_alt_outlined,
//                                         text: 'Open Camera',
//                                       ),
//                               ),
//                             ],
//                           );
//                         }),

//                         const SizedBox(height: 30),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text('Workout Summary:',
//                                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//                             GestureDetector(
//                               onTap: () => safeClose(times: 1),
//                               child: Icon(Icons.close, color: Colors.grey[600], size: 20),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                         const WorkoutSummaryCard(),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------------- helpers ----------------

//   Widget _inputBox({
//     required TextEditingController controller,
//     required String hint,
//     int? maxLines = 1,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           border: InputBorder.none,
//           hintText: hint,
//           hintStyle: TextStyle(color: Colors.grey[600], fontSize: 16),
//         ),
//         style: const TextStyle(fontSize: 16),
//         maxLines: maxLines,
//       ),
//     );
//   }

//   Widget _buildMediaContainer({
//     required Widget child,
//     required bool isPreview,
//     required VoidCallback onTap,
//     required Color color,
//     required Color borderColor,
//   }) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           height: 80,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: isPreview ? Colors.green : borderColor),
//           ),
//           child: child,
//         ),
//       ),
//     );
//   }

//   Widget _buildMediaPreview(XFile media) {
//     final isVideo = media.path.endsWith('.mp4') || media.path.endsWith('.mov');
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         if (isVideo)
//           const Icon(Icons.videocam, color: Color(0xFF4CAF50), size: 24)
//         else
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: Image.file(
//               File(media.path),
//               fit: BoxFit.cover,
//               width: double.infinity,
//               height: double.infinity,
//             ),
//           ),
//         if (isVideo)
//           const Icon(Icons.play_circle_fill, color: Colors.white70, size: 30),
//         Positioned(
//           top: 4,
//           right: 4,
//           child: GestureDetector(
//             onTap: shareController.clearMedia,
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.black54,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               padding: const EdgeInsets.all(2),
//               child: const Icon(Icons.close, color: Colors.white, size: 16),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Future<void> _onSharePressed() async {
//     // Validate inputs
//     if (workoutController.titlecontroller.text.trim().isEmpty) {
//       Get.snackbar('Error', 'Please enter a title',
//           backgroundColor: Colors.red, colorText: Colors.white);
//       return;
//     }
//     if (workoutController.contentcontroller.text.trim().isEmpty) {
//       Get.snackbar('Error', 'Please enter a description',
//           backgroundColor: Colors.red, colorText: Colors.white);
//       return;
//     }

//     try {
//       final last = await workoutController.ensureLastWorkoutLoaded();
//       if (last == null) {
//         Get.snackbar('Error', 'No workout found to share',
//             backgroundColor: Colors.red, colorText: Colors.white);
//         return;
//       }

//       final filePath = shareController.pickedMedia.value?.path;

//       await workoutController.createPost(
//         title: workoutController.titlecontroller.text.trim(),
//         content: workoutController.contentcontroller.text.trim(),
//         caption: workoutController.captioncontroller.text.trim(),
//         isPublic: true,
//         isFeatured: true,
//         filePath: filePath, // may be null
//         // workoutId optional; createPost resolves internally too
//       );

//       Get.snackbar('Success', 'Workout shared successfully!',
//           backgroundColor: Colors.green, colorText: Colors.white);

//       // Clear inputs after share
//       workoutController.titlecontroller.clear();
//       workoutController.captioncontroller.clear();
//       workoutController.contentcontroller.clear();
//       shareController.clearMedia();

//       // Close just this dialog/sheet safely
//       safeClose(times: 1);
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to share workout: $e',
//           backgroundColor: Colors.red, colorText: Colors.white);
//     }
//   }
// }

// class _MediaPrompt extends StatelessWidget {
//   const _MediaPrompt({required this.icon, required this.text});
//   final IconData icon;
//   final String text;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(icon, color: const Color(0xFF4CAF50), size: 24),
//         const SizedBox(height: 4),
//         Text(
//           text,
//           style: const TextStyle(
//             color: Color(0xFF4CAF50),
//             fontSize: 12,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/create/controller/post_share_controller.dart';
import 'package:michaelcurranmc/features/create/controller/text_input_field.dart';
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';
import 'package:michaelcurranmc/features/create/screen/post_history.dart';
import 'package:michaelcurranmc/features/create/screen/post_work_history_card.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:video_player/video_player.dart';

class ShareWorkout extends StatelessWidget {
  const ShareWorkout({super.key});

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
                                      // Uncomment if tags are needed for videos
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
                        _buildMediaSelectionRow(controller),
                        const SizedBox(height: 30),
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
                                    child: PostWorkHistoryCard(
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

