import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import '../model/user_model.dart';

class ProfileController extends GetxController {
  // User data
  Rx<User> user = User(
    id: '',
    email: '',
    name: '',
    displayName: '',
    role: '',
    bio: '',
    userImageUrl: '',
    userImageBackurl: '',
    heightCm: null,
    weightKg: null,
    birthdate: null,
    gender: null,
    location: null,
    isPremium: false,
    privecySetting: null,
    lastLoginAt: null,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  ).obs;

  final String baseUrl = 'https://embody-michaelcurranmc.onrender.com';

  // Edit profile form controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController feetController = TextEditingController();
  final TextEditingController inchController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  // State variables
  var isPremium = false.obs;
  var selectedBirthday = Rx<DateTime?>(null);
  var selectedGender = Rx<String?>(null);
  var selectedWeightUnit = 'KG'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUser();
  }

  // Fetch user data from backend
  Future<void> fetchUser() async {
    try {
      final userId = await StorageService.userId;
      final token = await StorageService.token;

      if (userId == null || token == null) {
        Get.snackbar('Error', 'User ID or token not found');
        return;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final fetchedUser = User.fromJson(json.decode(response.body));
        user.value = fetchedUser;

        // Prefill form fields
        fullNameController.text = fetchedUser.name;
        usernameController.text = fetchedUser.displayName;
        bioController.text = fetchedUser.bio;
        selectedGender.value = fetchedUser.gender;
        selectedBirthday.value = fetchedUser.birthdate;
        isPremium.value = fetchedUser.isPremium ?? false;

        if (fetchedUser.heightCm != null) {
          double heightInch = fetchedUser.heightCm! / 2.54;
          int feet = (heightInch / 12).floor();
          int inch = (heightInch % 12).round();
          feetController.text = feet.toString();
          inchController.text = inch.toString();
        }
        if (fetchedUser.weightKg != null) {
          weightController.text = fetchedUser.weightKg.toString();
          selectedWeightUnit.value =
              'KG'; // Assume KG; adjust if unit is stored
        }
      } else {
        Get.snackbar(
          'Error',
          'Failed to fetch user data: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    }
  }

  // Update profile image
  Future<void> updateProfileImage(bool isCover, File file) async {
    try {
      final userId = await StorageService.userId;
      final token = await StorageService.token;

      if (userId == null || token == null) {
        Get.snackbar('Error', 'User ID or token not found');
        return;
      }

      var request = http.MultipartRequest(
        'PUT',
        Uri.parse('$baseUrl/users/$userId'),
      );
      request.headers['Authorization'] = 'Bearer $token';

      if (isCover) {
        request.files.add(
          await http.MultipartFile.fromPath('userImageBackurl', file.path),
        );
      } else {
        request.files.add(
          await http.MultipartFile.fromPath('userImageUrl', file.path),
        );
      }

      var response = await request.send();
      if (response.statusCode == 200) {
        await fetchUser();
        Get.snackbar('Success', 'Image updated successfully');
      } else {
        Get.snackbar('Error', 'Failed to update image: ${response.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    }
  }

  // Update profile data
  Future<void> saveProfile({
    required String name,
    required String displayName,
    required String bio,
    required DateTime? birthdate,
    required String? gender,
    required int heightCm,
    required int weightKg,
  }) async {
    try {
      final userId = await StorageService.userId;
      final token = await StorageService.token;

      if (userId == null || token == null) {
        Get.snackbar('Error', 'User ID or token not found');
        return;
      }

      var request = http.MultipartRequest(
        'PUT',
        Uri.parse('$baseUrl/users/$userId'),
      );
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'multipart/form-data';

      request.fields['name'] = name;
      request.fields['displayName'] = displayName;
      request.fields['bio'] = bio;
      if (birthdate != null) {
        request.fields['birthdate'] = birthdate.toIso8601String();
      }
      if (gender != null) {
        request.fields['gender'] = gender;
      }
      request.fields['height_cm'] = heightCm.toString();
      request.fields['weight_kg'] = weightKg.toString();

      var response = await request.send();
      if (response.statusCode == 200) {
        await fetchUser();
        Get.back();
        Get.snackbar('Success', 'Profile updated successfully');
      } else {
        Get.snackbar(
          'Error',
          'Failed to update profile: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    }
  }

  // Update premium status
  Future<void> updatePremiumStatus(bool isPremium) async {
    try {
      final userId = await StorageService.userId;
      final token = await StorageService.token;

      if (userId == null || token == null) {
        Get.snackbar('Error', 'User ID or token not found');
        return;
      }

      var request = http.MultipartRequest(
        'PUT',
        Uri.parse('$baseUrl/users/$userId'),
      );
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Content-Type'] = 'multipart/form-data';

      request.fields['is_premium'] = isPremium.toString();

      var response = await request.send();
      if (response.statusCode == 200) {
        await fetchUser();
        Get.snackbar('Success', 'Premium status updated successfully');
      } else {
        Get.snackbar(
          'Error',
          'Failed to update premium status: ${response.statusCode}',
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    usernameController.dispose();
    bioController.dispose();
    feetController.dispose();
    inchController.dispose();
    weightController.dispose();
    super.onClose();
  }
}
