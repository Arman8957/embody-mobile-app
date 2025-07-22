import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/onboarding_screen_info/onboarding_skills_screen.dart';

class BasicInfoController extends GetxController {
  final nameController = TextEditingController();
  final feetController = TextEditingController();
  final inchController = TextEditingController();
  final weightController = TextEditingController();

  final selectedDate = RxnString();
  final selectedGender = RxnString();

  final currentStep = 1.obs;

  bool get isFormValid {
    return nameController.text.isNotEmpty &&
        selectedDate.value != null &&
        selectedGender.value != null &&
        feetController.text.isNotEmpty &&
        inchController.text.isNotEmpty &&
        weightController.text.isNotEmpty;
  }

  void updateDate(DateTime picked) {
    selectedDate.value = "${picked.day}/${picked.month}/${picked.year}";
    update();
  }

  void updateGender(String gender) {
    selectedGender.value = gender;
    update();
  }

  void incrementWeight() {
    int w = int.tryParse(weightController.text) ?? 0;
    weightController.text = (w + 1).toString();
    update();
  }

  void decrementWeight() {
    int w = int.tryParse(weightController.text) ?? 0;
    if (w > 0) weightController.text = (w - 1).toString();
    update();
  }

  void goToGoalScreen() {
    currentStep.value = 2;
    Get.to(() => const GoalSelectionScreen());
  }

  @override
  void onClose() {
    nameController.dispose();
    feetController.dispose();
    inchController.dispose();
    weightController.dispose();
    super.onClose();
  }
}
