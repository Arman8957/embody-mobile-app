import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/profile/controllers/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditProfileController());
    double width = MediaQuery.of(context).size.width;

    return FutureBuilder<List<String?>>(
      future: Future.wait([StorageService.token, StorageService.userId]),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final token = snapshot.data?[0];
        final userId = snapshot.data?[1];

        return Obx(() {
          if (token == null ||
              userId == null ||
              controller.profileController.user.value.id.isEmpty) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'No user data available. Please log in again.',
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => Get.toNamed('/login'),
                      child: const Text('Go to Login'),
                    ),
                  ],
                ),
              ),
            );
          }

          return Scaffold(
            // ignore: use_build_context_synchronously
            appBar: _buildAppBar(context, controller),
            backgroundColor: AppColors.primaryBackground,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 21,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 200,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                controller.coverImage.value != null
                                    ? Image.file(
                                        controller.coverImage.value!,
                                        width: double.infinity,
                                        height: 124,
                                        fit: BoxFit.cover,
                                      )
                                    : controller.coverUrl.value.isNotEmpty
                                        ? Image.network(
                                            controller.coverUrl.value,
                                            width: double.infinity,
                                            height: 124,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error,
                                                    stackTrace) =>
                                                Image.asset(
                                              ImagePath.coverpic,
                                              width: double.infinity,
                                              height: 124,
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                        : Image.asset(
                                            ImagePath.coverpic,
                                            width: double.infinity,
                                            height: 124,
                                            fit: BoxFit.cover,
                                          ),
                                Positioned(
                                  top: 65,
                                  left: (width - 120) / 2,
                                  child:
                                      controller.profileImage.value != null
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(60),
                                              child: Image.file(
                                                controller.profileImage.value!,
                                                width: 120,
                                                height: 120,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                          : controller
                                                  .profileUrl.value.isNotEmpty
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          60),
                                                  child: Image.network(
                                                    controller
                                                        .profileUrl.value,
                                                    width: 120,
                                                    height: 120,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(
                                                      ImagePath.profilepic,
                                                      width: 120,
                                                      height: 120,
                                                    ),
                                                  ),
                                                )
                                              : Image.asset(
                                                  ImagePath.profilepic,
                                                  width: 120,
                                                  height: 120,
                                                ),
                                ),
                                Positioned(
                                  right: 10,
                                  bottom: 90,
                                  child: InkWell(
                                    onTap: () => controller.pickImage(
                                        isCoverPhoto: true),
                                    child: Image.asset(
                                      ImagePath.camera,
                                      width: 40,
                                      height: 40,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: (width - 120) / 2 + 90,
                                  top: 60 + 90,
                                  child: InkWell(
                                    onTap: () => controller.pickImage(
                                        isCoverPhoto: false),
                                    child: Image.asset(
                                      ImagePath.camera,
                                      width: 40,
                                      height: 40,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildInputField(
                            'Full Name',
                            'Enter your full name',
                            controller.fullNameController,
                          ),
                          const SizedBox(height: 24),
                          _buildUsernameField(controller),
                          const SizedBox(height: 24),
                          _buildInputField(
                            'Bio',
                            '',
                            controller.bioController,
                            maxLines: 3,
                          ),
                          const SizedBox(height: 24),
                          Obx(
                            () => _buildSelectField(
                              'Birthday',
                              'Select Date',
                              controller.selectedBirthday.value == null
                                  ? null
                                  : '${controller.selectedBirthday.value!.day}/${controller.selectedBirthday.value!.month}/${controller.selectedBirthday.value!.year}',
                              () {
                                _showDatePicker(controller);
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildSelectField(
                            'Gender',
                            'Select Gender',
                            controller.selectedGender.value,
                            () {
                              _showGenderPicker(controller);
                            },
                          ),
                          const SizedBox(height: 24),
                          _buildHeightFields(controller),
                          const SizedBox(height: 24),
                          _buildWeightField(controller),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  Widget _buildInputField(
    String label,
    String hint,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: getTextStyle(color: AppColors.hinttext),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUsernameField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Username',
          style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller.usernameController,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Obx(
          () => Text(
            controller.usernameController.text.isNotEmpty &&
                    controller.usernameController.text !=
                        controller.profileController.user.value.displayName
                ? 'This username is already taken'
                : '',
            style: getTextStyle(color: Colors.red, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectField(
    String label,
    String hint,
    String? value,
    VoidCallback onTap,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value ?? hint,
                  style: getTextStyle(
                    color: value != null ? Colors.black : AppColors.hinttext,
                    fontSize: 16,
                  ),
                ),
                Icon(Icons.info_outline, color: Colors.grey[400], size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeightFields(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Height',
          style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                controller: controller.feetController,
                decoration: InputDecoration(
                  hintText: 'cm',
                  hintStyle: getTextStyle(color: AppColors.hinttext),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.blue),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeightField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Current Weight',
          style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          keyboardType: TextInputType.number,
          controller: controller.weightController,
          decoration: InputDecoration(
            hintText: 'Type weight',
            hintStyle: getTextStyle(color: AppColors.hinttext),
            suffixIcon: Container(
              width: 80,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: DropdownButtonHideUnderline(
                      child: Obx(() {
                        return DropdownButton<String>(
                          value: controller.selectedWeightUnit.value,
                          icon: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.keyboard_arrow_up,
                                size: 12,
                                color: Colors.grey[600],
                              ),
                              Icon(
                                Icons.keyboard_arrow_down,
                                size: 12,
                                color: Colors.grey[600],
                              ),
                            ],
                          ),
                          items: ['KG', 'LB'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: getTextStyle(
                                  color: AppColors.hinttext,
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            controller.updateWeightUnit(newValue!);
                          },
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  void _showDatePicker(EditProfileController controller) async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      controller.updateBirthday(picked);
    }
  }

  void _showGenderPicker(EditProfileController controller) {
    showModalBottomSheet(
      context: Get.context!,
      builder: (BuildContext context) {
        return SizedBox(
          height: 200,
          child: Column(
            children: [
              ListTile(
                title: const Text('Male'),
                onTap: () {
                  controller.updateGender('Male');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Female'),
                onTap: () {
                  controller.updateGender('Female');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Other'),
                onTap: () {
                  controller.updateGender('Other');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    EditProfileController controller,
  ) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColors.primaryBackground,
      elevation: 0.5,
      title: Text(
        "Edit Profile",
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      leading: IconButton(
        onPressed: () {
          Get.back();
        },
        icon: const Icon(CupertinoIcons.back),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(color: AppColors.borderColor, thickness: 0.5),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0, top: 8),
          child: GestureDetector(
            onTap: () {
              controller.saveProfile();
            },
            child: Container(
              alignment: Alignment.center,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.greenbutton,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Save',
                  style: getTextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: AppColors.primaryBackground,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
