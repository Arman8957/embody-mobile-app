import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:michaelcurranmc/features/create/controller/post_workout_controller.dart';
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';
import 'dart:convert';

class PostShareController extends GetxController {
  final TextEditingController writeSomethingController =
      TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final TextEditingController captionsController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();
  final Rx<XFile?> pickedImageFromGallery = Rx<XFile?>(null);
  final Rx<XFile?> pickedImageFromCamera = Rx<XFile?>(null);
  final Rx<Workout?> selectedWorkout = Rx<Workout?>(null);
  final RxBool isPosting = false.obs;
  final ImagePicker _picker = ImagePicker();
  final bool navigateToHome = false;
  PostWorkoutcontroller? _postWorkoutController;
  final Rxn<Workout> lastWorkout = Rxn<Workout>();
  final RxList<dynamic> workouts = <dynamic>[].obs;
  final RxBool isLoading = false.obs;
  Worker? _lastWorkoutWorker;
  bool _hasPrefilledLatestWorkout = false;


  @override
  void onInit() {
    super.onInit();
    _lastWorkoutWorker = ever<Workout?>(lastWorkout, (workout) {
      if (workout != null) {
        _prefillFromWorkout(workout);
      }
    });
    ensureLastWorkoutLoaded();
  }


  bool get isVideoSelected {
    if (pickedImageFromGallery.value != null) {
      String path = pickedImageFromGallery.value!.path.toLowerCase();
      return path.endsWith('.mp4') ||
          path.endsWith('.mov') ||
          path.endsWith('.avi') ||
          path.endsWith('.wmv') ||
          path.endsWith('.m4v') ||
          path.endsWith('.3gp');
    }
    if (pickedImageFromCamera.value != null) {
      String path = pickedImageFromCamera.value!.path.toLowerCase();
      return path.endsWith('.mp4') ||
          path.endsWith('.mov') ||
          path.endsWith('.avi') ||
          path.endsWith('.wmv') ||
          path.endsWith('.m4v') ||
          path.endsWith('.3gp');
    }
    return false;
  }

  Future<void> prefillLatestWorkout({bool force = false}) async {
    if (!force && _hasPrefilledLatestWorkout) return;
    _hasPrefilledLatestWorkout = true;
    var succeeded = false;

    try {
      final bool controllerAlreadyRegistered =
          Get.isRegistered<PostWorkoutcontroller>();
      _postWorkoutController = controllerAlreadyRegistered
          ? Get.find<PostWorkoutcontroller>()
          : Get.put(PostWorkoutcontroller());

      if (force ||
          _postWorkoutController!.lastWorkout.value == null &&
              _postWorkoutController!.workouts.isEmpty) {
        await _postWorkoutController!.refreshData();
      }

      Workout? latest = _postWorkoutController!.lastWorkout.value;
      latest ??= _postWorkoutController!.workouts.isNotEmpty
          ? _postWorkoutController!.workouts.last
          : null;

      if (latest != null) {
        setSelectedWorkout(latest);
        succeeded = true;
      } else {
        debugPrint('DEBUG: No workout available to auto-select.');
      }
    } catch (e, stackTrace) {
      debugPrint('DEBUG: Failed to auto-select last workout: $e');
      debugPrint('$stackTrace');
    } finally {
      if (!succeeded) {
        _hasPrefilledLatestWorkout = false;
      }
    }
  }

  void setSelectedWorkout(Workout workout) {
    selectedWorkout.value = workout;
    debugPrint(
      'DEBUG: Set selected workout ID: ${workout.id}, Title: ${workout.title}',
    );
  }

  // Cache the async read so we don't re-run the futures on every build
  final Future<List<String?>> _initFuture = Future.wait([
    StorageService.userId,
    StorageService.token,
  ]);

  Future<Workout?> ensureLastWorkoutLoaded() async {
    if (lastWorkout.value != null) {
      _ensureSelectedWorkoutPrefilled();
      return lastWorkout.value;
    }
    try {
      final initData = await _initFuture; // [userId, token]
      final String? userId = initData[0];
      final String? token = initData[1];
      if (userId == null || token == null) return null;
      await fetchlastWorkout(userId, token);
      _ensureSelectedWorkoutPrefilled();
      return lastWorkout.value;
    } catch (_) {
      return null;
    }
  }

  Future<void> fetchlastWorkout(String userId, String token) async {
    try {
      isLoading.value = true;

      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      var url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/user/$userId/workouts',
      );

      var response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        final List<dynamic>? rawList = decoded["data"] != null
            ? decoded["data"]["workouts"] as List<dynamic>?
            : null;

        if (rawList != null && rawList.isNotEmpty) {
          // Parse the entire list
          final parsed = rawList
              .map((item) => Workout.fromJson(item as Map<String, dynamic>))
              .toList();

          // ✅ Get the last workout from the parsed list
          lastWorkout.value = parsed.last;

          // You can also update the full list if needed
          workouts.value = parsed;
        } else {
          workouts.clear();
          lastWorkout.value = null; // Set to null if no workouts found
        }
      } else {
        workouts.clear();
        lastWorkout.value = null; // Set to null on failure
        debugPrint("Failed: ${response.reasonPhrase}");
      }
    } catch (e) {
      workouts.clear();
      lastWorkout.value = null; // Set to null on exception
      debugPrint("An exception occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }




  void clearSelectedWorkout() {
    selectedWorkout.value = null;
    writeSomethingController.clear();
    contentController.clear();
    captionsController.clear();
    _hasPrefilledLatestWorkout = false;
  }

  Future<void> pickPhotosVideos() async {
    try {
      final XFile? pickedFile = await _picker.pickMedia();
      if (pickedFile != null) {
        pickedImageFromCamera.value = null;
        final fileExtension = p.extension(pickedFile.path).toLowerCase();
        if (fileExtension == '.heic' || fileExtension == '.heif') {
          final result = await FlutterImageCompress.compressAndGetFile(
            pickedFile.path,
            '${pickedFile.path}.jpeg',
            quality: 88,
          );
          if (result != null) {
            pickedImageFromGallery.value = XFile(result.path);
          } else {
            Get.snackbar(
              'Error',
              'Failed to convert HEIC image.',
              snackPosition: SnackPosition.BOTTOM,
            );
            return;
          }
        } else {
          pickedImageFromGallery.value = pickedFile;
        }
        final fileSize = await File(
          pickedImageFromGallery.value!.path,
        ).length();
        debugPrint('DEBUG: Picked file size: $fileSize bytes');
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
        debugPrint('DEBUG: Picked file size: $fileSize bytes');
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
    if (!isVideoSelected) {
      tagsController.clear();
    }
  }

  void clearCameraImage() {
    pickedImageFromCamera.value = null;
    if (!isVideoSelected) {
      tagsController.clear();
    }
  }

  void clearAllImages() {
    pickedImageFromGallery.value = null;
    pickedImageFromCamera.value = null;
    tagsController.clear();
  }

  void clearAllFields() {
    writeSomethingController.clear();
    contentController.clear();
    captionsController.clear();
    tagsController.clear();
    clearAllImages();
    clearSelectedWorkout();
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

    if (selectedWorkout.value == null || selectedWorkout.value!.id.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select a valid workout. ID: ${selectedWorkout.value?.id ?? "null"}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final workoutId = selectedWorkout.value!.id;
    debugPrint('DEBUG: Uploading post with workout_id: $workoutId');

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
    if (![
      'image/jpeg',
      'image/png',
      'video/mp4',
      'video/quicktime',
      'image/heic',
      'image/heif',
    ].contains(mimeType)) {
      Get.snackbar(
        'Validation Error',
        'Use JPEG, PNG, or MP4 files.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final token = await StorageService.token;
    final userId = await StorageService.userId;

    if (token == null || userId == null) {
      Get.snackbar(
        'Authentication Error',
        'Please log in again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isPosting.value = true;
    Get.snackbar(
      'Posting...',
      'Uploading your post.',
      snackPosition: SnackPosition.BOTTOM,
      showProgressIndicator: true,
    );

    const String apiUrl = 'https://embody-michaelcurranmc.onrender.com/posts';
    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl))
        ..headers['Authorization'] = 'Bearer $token'
        ..fields.addAll({
          'title': writeSomethingController.text,
          'content': contentController.text,
          'caption': captionsController.text,
          'is_public': 'true',
          'is_featured': 'false',
          'user_id': userId,
          'workout_id': workoutId,
        });

      if (isVideoSelected && tagsController.text.isNotEmpty) {
        request.fields['tags'] = tagsController.text;
      }

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          file.path,
          contentType: MediaType.parse(mimeType!),
        ),
      );

      debugPrint('DEBUG: Sending POST request with fields: ${request.fields}');
      final response = await http.Response.fromStream(await request.send());

      debugPrint('DEBUG: Post API Status: ${response.statusCode}');
      debugPrint('DEBUG: Post API Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Parse response to check for video_url
        final responseBody = jsonDecode(response.body);
        if (isVideoSelected &&
            (responseBody['data']?['post']?['video_url'] == null ||
                responseBody['data']?['post']?['video_url'].isEmpty)) {
          Get.snackbar(
            'Error',
            'Video upload failed: No video URL returned from server.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }

        Get.snackbar(
          'Success',
          'Post uploaded successfully! Linked to workout.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        clearAllFields();

        // Navigate based on navigateToHome flag
        if (navigateToHome) {
          Get.offAllNamed(AppRoute.bottomNavBar);
        } else {
          Get.back();
        }
      } else {
        Get.snackbar(
          'Failed',
          'Post failed: ${response.body}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('DEBUG: Exception in uploadPost: $e');
      Get.snackbar(
        'Error',
        'Failed to upload post: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isPosting.value = false;
      if (Get.isSnackbarOpen) Get.back();
    }
  }

  String? _getMimeType(String path) {
    final extension = path.split('.').last.toLowerCase();
    return {
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'heic': 'image/heic',
      'heif': 'image/heif',
      'mp4': 'video/mp4',
      'mov': 'video/quicktime',
      'avi': 'video/x-msvideo',
      'wmv': 'video/x-ms-wmv',
      'm4v': 'video/x-m4v',
      '3gp': 'video/3gpp',
    }[extension];
  }

  void _ensureSelectedWorkoutPrefilled() {
    if (selectedWorkout.value != null) return;
    final workoutToPrefill = lastWorkout.value;
    if (workoutToPrefill != null) {
      _prefillFromWorkout(workoutToPrefill);
    }
  }

  void _prefillFromWorkout(Workout workout) {
    if (selectedWorkout.value == null ||
        selectedWorkout.value?.id == workout.id) {
      selectedWorkout.value = workout;
    }
  }

  Future<void> uploadworkoutPost() async {
    final XFile? file =
        pickedImageFromGallery.value ?? pickedImageFromCamera.value;
    final Workout? workoutToShare =
        selectedWorkout.value ?? lastWorkout.value;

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

    final workout = workoutToShare;
    if (workout == null || workout.id.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select a valid workout. ID: ${workout?.id ?? "null"}',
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
    if (![
      'image/jpeg',
      'image/png',
      'video/mp4',
      'video/quicktime',
      'image/heic',
      'image/heif',
    ].contains(mimeType)) {
      Get.snackbar(
        'Validation Error',
        'Use JPEG, PNG, or MP4 files.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
  
    }

    final token = await StorageService.token;
    final userId = await StorageService.userId;

    if (token == null || userId == null) {
      Get.snackbar(
        'Authentication Error',
        'Please log in again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    final workoutId = workout.id;
    isLoading.value = true;
    isPosting.value = true;
    
    Get.snackbar(
      'Posting...',
      'Uploading your post.',
      snackPosition: SnackPosition.BOTTOM,
      showProgressIndicator: true,

    );


    const String apiUrl = 'https://embody-michaelcurranmc.onrender.com/posts';
    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl))
        ..headers['Authorization'] = 'Bearer $token'
        ..fields.addAll({
          'title': writeSomethingController.text,
          'content': contentController.text,
          'caption': captionsController.text,
          'is_public': 'true',
          'is_featured': 'false',
          'user_id': userId,
          'workout_id': workoutId,
        });

      if (isVideoSelected && tagsController.text.isNotEmpty) {
        request.fields['tags'] = tagsController.text;
      }

      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          file.path,
          contentType: MediaType.parse(mimeType!),
        ),
      );

      debugPrint('DEBUG: Sending POST request with fields: ${request.fields}');
      final response = await http.Response.fromStream(await request.send());

      debugPrint('DEBUG: Post API Status: ${response.statusCode}');
      debugPrint('DEBUG: Post API Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Parse response to check for video_url
        final responseBody = jsonDecode(response.body);
        if (isVideoSelected &&
            (responseBody['data']?['post']?['video_url'] == null ||
                responseBody['data']?['post']?['video_url'].isEmpty)) {
          Get.snackbar(
            'Error',
            'Video upload failed: No video URL returned from server.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
       
        }

        Get.snackbar(
          'Success',
          'Post uploaded successfully! Linked to workout.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        clearAllFields();

        // Navigate based on navigateToHome flag
        if (navigateToHome) {
          Get.offAllNamed(AppRoute.bottomNavBar);
        } else {
          Get.back();
        }
      } else {
        Get.snackbar(
          'Failed',
          'Post failed: ${response.body}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('DEBUG: Exception in uploadPost: $e');
      Get.snackbar(
        'Error',
        'Failed to upload post: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
     isLoading.value = false;
    isPosting.value = false;
      if (Get.isSnackbarOpen) Get.back();
    }
  }

  @override
  void onClose() {
    _lastWorkoutWorker?.dispose();
    writeSomethingController.dispose();
    contentController.dispose();
    captionsController.dispose();
    tagsController.dispose();
    super.onClose();
  }
}
