// lib/features/workout/controllers/share_workout_controller.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

enum MediaSource { none, gallery, camera }

class ShareWorkoutController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final Rxn<XFile> pickedMedia = Rxn<XFile>();
  final Rx<MediaSource> mediaSource = MediaSource.none.obs;
    /// Returns the selected media absolute path (or null)
  String? get filePath => pickedMedia.value?.path;
  void clearMedia() {
    pickedMedia.value = null;
    mediaSource.value = MediaSource.none;
  } 
  Future<void> pickMedia() async {
    final XFile? media = await _picker.pickMedia();
    if (media != null) {
      if (media.path.endsWith('.mp4') || media.path.endsWith('.mov')) {
        File videoFile = File(media.path);
        int sizeInBytes = videoFile.lengthSync();
        double sizeInMb = sizeInBytes / (1024 * 1024);
        if (sizeInMb > 10) {
          Get.snackbar(
            'Video Too Large',
            'Please select a video less than 10MB',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          clearMedia();
          return;
        }
      }
      pickedMedia.value = media;
      mediaSource.value = MediaSource.gallery;
      Get.snackbar(
        'Media Selected',
        'Type: ${media.mimeType ?? 'unknown'}, Size: ${(File(media.path).lengthSync() / (1024*1024)).toStringAsFixed(2)}MB',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  Future<void> openCamera() async {
    Get.dialog(
      AlertDialog(
        title: const Text('Choose Media Type'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () async {
                Get.back();
                final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                if (image != null) {
                  pickedMedia.value = image;
                  mediaSource.value = MediaSource.camera;
                  Get.snackbar('Image Captured', 'Path: ${image.path}');
                } else {
                  Get.snackbar('Capture Cancelled', 'No image was captured.');
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.videocam),
              title: const Text('Record Video'),
              onTap: () async {
                Get.back();
                final XFile? video = await _picker.pickVideo(
                  source: ImageSource.camera,
                  maxDuration: const Duration(seconds: 30),
                );
                if (video != null) {
                  File videoFile = File(video.path);
                  int sizeInBytes = videoFile.lengthSync();
                  double sizeInMb = sizeInBytes / (1024 * 1024);

                  if (sizeInMb > 10) {
                    Get.snackbar(
                      'Video Too Large',
                      'Recorded video is over 10MB.',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                    clearMedia();
                  } else {
                    pickedMedia.value = video;
                    mediaSource.value = MediaSource.camera;
                    Get.snackbar('Video Recorded', 'Path: ${video.path}');
                  }
                } else {
                  Get.snackbar('Recording Cancelled', 'No video was recorded.');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}