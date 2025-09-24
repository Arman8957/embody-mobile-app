import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as p;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/model/user_model.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_overview.dart';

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

  static const String _baseUrl = 'https://embody-michaelcurranmc.onrender.com';

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    if (profileController.user.value.id.isEmpty) {
      Get.snackbar('Error', 'No user data available. Please log in again.');
      Get.toNamed('/login');
      return;
    }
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
          final fileSize = await file.length();
          if (fileSize > 5 * 1024 * 1024) {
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

    if (userId.isEmpty) {
      Get.snackbar('Error', 'No user ID found.');
      Get.toNamed('/login');
      return;
    }

    if (!await imageFile.exists()) {
      Get.snackbar('Error', 'File does not exist at path: ${imageFile.path}');
      return;
    }

    String? token;
    try {
      token = await StorageService.token;
      if (token == null || token.isEmpty) {
        Get.snackbar(
          'Error',
          'No authentication token found. Please log in again.',
        );
        Get.toNamed('/login');
        return;
      }

      String fileName = p.basename(imageFile.path);
      String fieldName = isCoverPhoto ? 'userImageBackurl' : 'userImageUrl';

      FormData formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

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
          final updatedUser = User.fromJson(response.data);
          // Preserve user ID to prevent it from becoming empty
          profileController.user.value = updatedUser.copyWith(id: userId);
          profileUrl.value = updatedUser.userImageUrl;
          coverUrl.value = updatedUser.userImageBackurl;
          Get.snackbar('Success', 'Image updated successfully!');
        } catch (e) {
          Get.snackbar('Error', 'Failed to parse updated user data: $e');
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
          Get.toNamed('/login');
        } else if (e.response!.statusCode == 400) {
          errorMessage =
              'Invalid request: ${e.response!.data['message'] ?? 'Please check the file or server requirements.'}';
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
    if (profileController.user.value.id.isEmpty) {
      Get.snackbar('Error', 'No user ID found.');
      Get.toNamed('/login');
      return;
    }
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
      Get.off(() => const ProfileOverview()); // Navigate to ProfileOverview
    } catch (e) {
      Get.snackbar('Error', 'Failed to save profile: $e');
    }
  }
}
