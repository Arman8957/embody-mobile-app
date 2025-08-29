import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';

class PostShareController extends GetxController {
  final TextEditingController writeSomethingController =
      TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final TextEditingController captionsController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();

  final Rx<XFile?> pickedImageFromGallery = Rx<XFile?>(null);
  final Rx<XFile?> pickedImageFromCamera = Rx<XFile?>(null);

  final RxBool isPosting = false.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickPhotosVideos() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        pickedImageFromCamera.value = null;
        pickedImageFromGallery.value = pickedFile;
        final fileSize = await File(pickedFile.path).length();
        print('Picked file size: $fileSize bytes');
        print('Picked file MIME type: ${pickedFile.mimeType ?? "unknown"}');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Error picking files: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> openCamera() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
      );
      if (pickedFile != null) {
        pickedImageFromGallery.value = null;
        pickedImageFromCamera.value = pickedFile;
        final fileSize = await File(pickedFile.path).length();
        print('Picked file size: $fileSize bytes');
        print('Picked file MIME type: ${pickedFile.mimeType ?? "unknown"}');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Error opening camera: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void clearGalleryImage() {
    pickedImageFromGallery.value = null;
  }

  void clearCameraImage() {
    pickedImageFromCamera.value = null;
  }

  void clearAllImages() {
    pickedImageFromGallery.value = null;
    pickedImageFromCamera.value = null;
  }

  Future<void> uploadPost() async {
    final XFile? file =
        pickedImageFromGallery.value ?? pickedImageFromCamera.value;

    if (writeSomethingController.text.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please write a title for your post.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (contentController.text.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please write content for your post.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (file == null) {
      Get.snackbar(
        'Validation Error',
        'Please select a photo or video to upload.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final fileSize = await File(file.path).length();
    if (fileSize > 10 * 1024 * 1024) {
      Get.snackbar(
        'Validation Error',
        'File size exceeds 10MB limit.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final mimeType = file.mimeType ?? _getMimeType(file.path);
    if (!['image/jpeg', 'image/png', 'video/mp4'].contains(mimeType)) {
      Get.snackbar(
        'Validation Error',
        'Unsupported file type. Please use JPEG, PNG, or MP4.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final token = StorageService.token;
    final userId = StorageService.userId;

    if (token == null || userId == null) {
      Get.snackbar(
        'Authentication Error',
        'Authentication token or user ID not found. Please log in again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isPosting.value = true;
    Get.snackbar(
      'Posting...',
      'Uploading your post now.',
      snackPosition: SnackPosition.BOTTOM,
      showProgressIndicator: true,
      duration: const Duration(seconds: 50),
    );

    const String apiUrl = 'https://embody-michaelcurranmc.onrender.com/posts';

    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      request.headers['Authorization'] = 'Bearer $token';

      request.fields['title'] = writeSomethingController.text;
      request.fields['content'] = contentController.text;
      request.fields['caption'] = captionsController.text;
      request.fields['is_public'] = 'true';
      request.fields['is_featured'] = 'false';
      request.fields['user_id'] = StorageService.idKey;

      print('Uploading post with fields: ${request.fields}');
      print('File path: ${file.path}');
      print('File exists: ${await File(file.path).exists()}');
      print('File size: $fileSize bytes');
      print('File MIME type: $mimeType');

      final http.MultipartFile multipartFile =
          await http.MultipartFile.fromPath(
            'file',
            file.path,
            contentType: mimeType != null ? MediaType.parse(mimeType) : null,
          );
      request.files.add(multipartFile);

      final http.StreamedResponse streamedResponse = await request.send();
      final http.Response response = await http.Response.fromStream(
        streamedResponse,
      );

      print('API Response Status: ${response.statusCode}');
      print('API Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          'Success',
          'Post uploaded successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        clearAllImages();
        writeSomethingController.clear();
        contentController.clear();
        captionsController.clear();
        tagsController.clear();
      } else {
        Get.snackbar(
          'Failed',
          'Post failed with status code: ${response.statusCode}. Details: ${response.body}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error during post: $e');
      Get.snackbar(
        'Error',
        'An error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isPosting.value = false;
      if (Get.isSnackbarOpen) {
        Get.back();
      }
    }
  }

  String? _getMimeType(String path) {
    final extension = path.split('.').last.toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'mp4':
        return 'video/mp4';
      default:
        return null;
    }
  }

  @override
  void onClose() {
    writeSomethingController.dispose();
    contentController.dispose();
    captionsController.dispose();
    tagsController.dispose();
    super.onClose();
  }
}
