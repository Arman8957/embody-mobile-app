import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as p;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/model/user_model.dart';

class EditProfileController extends GetxController {
  final ProfileController profileController = Get.find<ProfileController>();

  TextEditingController fullNameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController feetController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  Rx<DateTime?> selectedBirthday = Rx<DateTime?>(null);
  RxString selectedGender = ''.obs;
  RxString selectedWeightUnit = 'KG'.obs;
  Rx<File?> profileImage = Rx<File?>(null);
  Rx<File?> coverImage = Rx<File?>(null);
  RxString profileUrl = ''.obs;
  RxString coverUrl = ''.obs;

  final ImagePicker picker = ImagePicker();
  final Dio _dio = Dio();

  // Define the base URL
  static const String _baseUrl = 'https://embody-michaelcurranmc.onrender.com';

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    User user = profileController.user.value;
    fullNameController.text = user.name;
    usernameController.text = user.displayName;
    bioController.text = user.bio;
    profileUrl.value = user.userImageUrl;
    coverUrl.value = user.userImageBackurl;
    selectedBirthday.value = user.birthdate;
    selectedGender.value = user.gender ?? '';

    if (user.heightCm != null) {
      feetController.text = user.heightCm.toString();
    }
    if (user.weightKg != null) {
      weightController.text = user.weightKg.toString();
      selectedWeightUnit.value = 'KG';
    }
  }

  Future<void> pickImage({required bool isCoverPhoto}) async {
    var status = await Permission.photos.request();
    if (status.isGranted) {
      try {
        final pickedFile = await picker.pickImage(source: ImageSource.gallery);
        if (pickedFile != null) {
          File file = File(pickedFile.path);
          // Validate file size and format
          final fileSize = await file.length();
          if (fileSize > 5 * 1024 * 1024) {
            // 5MB limit
            Get.snackbar('Error', 'File size exceeds 5MB limit.');
            return;
          }
          final fileExtension = p.extension(file.path).toLowerCase();
          if (!['.jpg', '.jpeg', '.png'].contains(fileExtension)) {
            Get.snackbar('Error', 'Only JPEG and PNG files are supported.');
            return;
          }
          if (isCoverPhoto) {
            coverImage.value = file;
          } else {
            profileImage.value = file;
          }
          await _uploadImage(file, isCoverPhoto);
        }
      } catch (e) {
        Get.snackbar('Error', 'Failed to pick image: $e');
      }
    } else {
      Get.snackbar('Permission Denied', 'Please grant gallery access.');
    }
  }

  Future<void> _uploadImage(File imageFile, bool isCoverPhoto) async {
    final userId = profileController.user.value.id;
    final url = '$_baseUrl/users/$userId';
    // Test with dedicated endpoints if needed
    // final url = isCoverPhoto ? '$_baseUrl/users/$userId/cover-image' : '$_baseUrl/users/$userId/profile-image';

    if (!await imageFile.exists()) {
      Get.snackbar('Error', 'File does not exist at path: ${imageFile.path}');
      return;
    }

    bool useEmptyFieldName = false;
    String? token;

    try {
      // Retrieve the token from StorageService
      token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar(
          'Error',
          'No authentication token found. Please log in again.',
        );
        return;
      }

      String fileName = p.basename(imageFile.path);
      // Try 'userImage' as the field name
      String fieldName = 'userImage';
      // Fallback to empty field name

      FormData formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

      // Log the raw HTTP request
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
        ),
      );

      Response response = await _dio.put(
        url,
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode == 200) {
        try {
          await profileController.fetchUser();
          Get.snackbar('Success', 'Image updated successfully!');
          if (isCoverPhoto) {
            coverUrl.value =
                response.data['userImageBackurl']?.toString() ?? coverUrl.value;
          } else {
            profileUrl.value =
                response.data['userImageUrl']?.toString() ?? profileUrl.value;
          }
        } catch (e) {
          Get.snackbar('Error', 'Failed to fetch updated user data: $e');
        }
      } else {
        Get.snackbar('Error', 'Failed to upload image: ${response.statusCode}');
      }
    } on DioException catch (e) {
      String errorMessage = 'Failed to update image.';
      if (e.response != null) {
        errorMessage =
            'Failed to update image: ${e.response!.statusCode}. Server response: ${e.response!.data}';
        if (e.response!.statusCode == 401) {
          errorMessage = 'Unauthorized. Please log in again.';
        } else if (e.response!.statusCode == 400) {
          errorMessage =
              'Invalid request: ${e.response!.data['message'] ?? 'Please check the file or server requirements.'}';
          // Try fallback with empty field name if 400 error
          if (!useEmptyFieldName && e.response!.statusCode == 400) {
            useEmptyFieldName = true;
            try {
              FormData fallbackFormData = FormData.fromMap({
                '': await MultipartFile.fromFile(
                  imageFile.path,
                  filename: p.basename(imageFile.path),
                ),
              });
              Response fallbackResponse = await _dio.put(
                url,
                data: fallbackFormData,
                options: Options(
                  headers: {
                    'Authorization': 'Bearer $token',
                    'Content-Type': 'multipart/form-data',
                  },
                ),
              );
              if (fallbackResponse.statusCode == 200) {
                try {
                  await profileController.fetchUser();
                  Get.snackbar(
                    'Success',
                    'Image updated successfully (fallback)!',
                  );
                  if (isCoverPhoto) {
                    coverUrl.value =
                        fallbackResponse.data['userImageBackurl']?.toString() ??
                        coverUrl.value;
                  } else {
                    profileUrl.value =
                        fallbackResponse.data['userImageUrl']?.toString() ??
                        profileUrl.value;
                  }
                } catch (e) {
                  Get.snackbar(
                    'Error',
                    'Failed to fetch updated user data: $e',
                  );
                }
              } else {
                Get.snackbar(
                  'Error',
                  'Fallback failed: ${fallbackResponse.statusCode}',
                );
              }
            } on DioException catch (e) {
              errorMessage =
                  'Fallback failed: ${e.response?.statusCode ?? 'Unknown'}. Server response: ${e.response?.data ?? e.message}';
              Get.snackbar('Error', errorMessage);
            }
          }
        }
      } else {
        errorMessage = 'Network error: ${e.message}';
      }
      Get.snackbar('Error', errorMessage);
    } catch (e) {
      Get.snackbar('Error', 'An unexpected error occurred: $e');
    }
  }

  void updateBirthday(DateTime date) {
    selectedBirthday.value = date;
  }

  void updateGender(String gender) {
    selectedGender.value = gender;
  }

  void updateWeightUnit(String unit) {
    selectedWeightUnit.value = unit;
  }

  Future<void> saveProfile() async {
    try {
      int heightCm = int.tryParse(feetController.text) ?? 0;
      double weight = double.tryParse(weightController.text) ?? 0;
      if (selectedWeightUnit.value == 'LB') {
        weight = weight / 2.205;
      }
      int weightKg = weight.round();

      await profileController.saveProfile(
        name: fullNameController.text,
        displayName: usernameController.text,
        bio: bioController.text,
        birthdate: selectedBirthday.value,
        gender: selectedGender.value,
        heightCm: heightCm,
        weightKg: weightKg,
      );
      Get.snackbar('Success', 'Profile updated successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save profile: $e');
    }
  }
}
