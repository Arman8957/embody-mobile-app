import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
  // Form controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController(text: 'jamesfisher');
  final TextEditingController bioController = TextEditingController(text: 'Fitness enthusiast. Lover of heavy lifts and morning runs. Join my journey! 💪');
  final TextEditingController feetController = TextEditingController();
  final TextEditingController inchController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  //Premium Subscription
  var isPremium = false.obs;

  // Method to update premium status
  void updatePremiumStatus(bool newValue) {
    isPremium.value = newValue;
  }

  // State variables
  var selectedBirthday = Rx<String?>(null);
  var selectedGender = Rx<String?>(null);
  var selectedWeightUnit = 'KG'.obs;

  // Method to update birthday
  void updateBirthday(DateTime pickedDate) {
    selectedBirthday.value = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
  }

  // Method to update gender
  void updateGender(String gender) {
    selectedGender.value = gender;
  }

  // Method to update weight unit
  void updateWeightUnit(String newValue) {
    selectedWeightUnit.value = newValue;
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
