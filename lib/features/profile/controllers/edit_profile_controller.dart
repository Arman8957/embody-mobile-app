import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/model/user_model.dart';

class EditProfileController extends GetxController {
  final ProfileController profileController = Get.find<ProfileController>();

  TextEditingController fullNameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController feetController = TextEditingController();
  TextEditingController inchController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  Rx<DateTime?> selectedBirthday = Rx<DateTime?>(null);
  RxString selectedGender = ''.obs;
  RxString selectedWeightUnit = 'KG'.obs;
  Rx<File?> profileImage = Rx<File?>(null);
  Rx<File?> coverImage = Rx<File?>(null);
  RxString profileUrl = ''.obs;
  RxString coverUrl = ''.obs;

  final ImagePicker picker = ImagePicker();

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
      double heightInch = user.heightCm! / 2.54;
      int feet = (heightInch / 12).floor();
      int inch = (heightInch % 12).round();
      feetController.text = feet.toString();
      inchController.text = inch.toString();
    }
    if (user.weightKg != null) {
      weightController.text = user.weightKg.toString();
      selectedWeightUnit.value = 'KG'; // Assume KG; adjust if unit is stored
    }
  }

  Future<void> pickImage({required bool isCoverPhoto}) async {
    var status = await Permission.photos.request();
    if (status.isGranted) {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        File file = File(pickedFile.path);
        if (isCoverPhoto) {
          coverImage.value = file;
        } else {
          profileImage.value = file;
        }
        // Update image immediately
        await profileController.updateProfileImage(isCoverPhoto, file);
      }
    } else {
      Get.snackbar('Permission Denied', 'Please grant gallery access');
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
    int feet = int.tryParse(feetController.text) ?? 0;
    int inch = int.tryParse(inchController.text) ?? 0;
    int heightCm = (feet * 30.48 + inch * 2.54).round();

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
  }
}
