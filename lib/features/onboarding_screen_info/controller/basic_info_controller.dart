// BasicInfoController.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
// ⚠️ Add this import statement
import 'package:michaelcurranmc/features/onboarding_screen_info/onboarding_skills_screen.dart';

class BasicInfoController extends GetxController {
  final nameController = TextEditingController();
  final heightController =
      TextEditingController(); // ✅ single height field (cm)
  final weightController = TextEditingController();

  var selectedDate = Rx<String?>(null);
  var selectedGender = Rx<String?>(null);
  var isFormValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    StorageService.init();
    nameController.addListener(checkFormValidity);
    heightController.addListener(checkFormValidity);
    weightController.addListener(checkFormValidity);
  }

  void checkFormValidity() {
    isFormValid.value =
        nameController.text.isNotEmpty &&
        heightController.text.isNotEmpty &&
        weightController.text.isNotEmpty &&
        selectedDate.value != null &&
        selectedGender.value != null;
    update();
  }

  void updateDate(DateTime date) {
    selectedDate.value = date.toIso8601String();
    checkFormValidity();
  }

  void updateGender(String gender) {
    selectedGender.value = gender;
    checkFormValidity();
  }

  void incrementWeight() {
    final currentWeight = int.tryParse(weightController.text) ?? 0;
    weightController.text = (currentWeight + 1).toString();
    checkFormValidity();
  }

  void decrementWeight() {
    final currentWeight = int.tryParse(weightController.text) ?? 0;
    if (currentWeight > 0) {
      weightController.text = (currentWeight - 1).toString();
      checkFormValidity();
    }
  }

  Future<void> saveUserData() async {
    if (!isFormValid.value) {
      Get.snackbar(
        "Incomplete",
        "Please fill all fields",
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    try {
      final userId = await StorageService.userId;
      final authToken = await StorageService.token;

      if (userId == null || authToken == null) {
        Get.snackbar(
          "Error",
          "User authentication data not found. Please log in again.",
          backgroundColor: Colors.red.shade100,
        );
        return;
      }

      final heightCm = int.tryParse(heightController.text) ?? 0;
      final weightKg = int.tryParse(weightController.text) ?? 0;

      final Map<String, dynamic> userData = {
        'name': nameController.text,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'birthdate': selectedDate.value,
        'gender': selectedGender.value,
      };

      final response = await http.put(
        Uri.parse('$baseurl/users/$userId'),
        headers: {
          'Authorization': 'Bearer $authToken',
          'Content-Type': 'application/json',
        },
        body: json.encode(userData),
      );

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "User data saved successfully",
          backgroundColor: Colors.green.shade100,
        );
        goToGoalScreen();
      } else {
        Get.snackbar(
          "Error",
          "Failed to save user data: ${response.statusCode}",
          backgroundColor: Colors.red.shade100,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "An error occurred: $e",
        backgroundColor: Colors.red.shade100,
      );
    }
  }

  // ⚠️ Update this method
  void goToGoalScreen() {
    Get.to(() => const GoalSelectionScreen());
  }

  @override
  void onClose() {
    nameController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.onClose();
  }
}
