import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/controllers/profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // GetX controller binding
    final controller = Get.put(EditProfileController());

    return Scaffold(
      appBar: _buildAppBar(context),
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(left: 16,right: 16,top: 21,bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Full Name
                    _buildInputField('Full Name', 'Enter your full name', controller.fullNameController),
                    SizedBox(height: 24),

                    // Username
                    _buildUsernameField(controller),
                    SizedBox(height: 24),

                    // Bio
                    _buildInputField('Bio', '', controller.bioController, maxLines: 3),
                    SizedBox(height: 24),

                    // Birthday
                    _buildSelectField('Birthday', 'Select Date', controller.selectedBirthday.value, () {
                      _showDatePicker(controller);
                    }),
                    SizedBox(height: 24),

                    // Gender
                    _buildSelectField('Gender', 'Select Gender', controller.selectedGender.value, () {
                      _showGenderPicker(controller);
                    }),
                    SizedBox(height: 24),

                    // Height
                    _buildHeightFields(controller),
                    SizedBox(height: 24),

                    // Current Weight
                    _buildWeightField(controller),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController controller, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: getTextStyle(color: AppColors.hinttext),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildUsernameField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Username', style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        SizedBox(height: 8),
        TextField(
          controller: controller.usernameController,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        SizedBox(height: 4),
        Text('this username is already taken', style: getTextStyle(color: Colors.red, fontSize: 12)),
      ],
    );
  }

  Widget _buildSelectField(String label, String hint, String? value, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
        Text('Height', style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                controller: controller.feetController,
                decoration: InputDecoration(
                  hintText: 'Feet',
                  hintStyle: getTextStyle(color: AppColors.hinttext),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: TextField(
                keyboardType: TextInputType.number,
                controller: controller.inchController,
                decoration: InputDecoration(
                  hintText: 'Inch',
                  hintStyle: getTextStyle(color: AppColors.hinttext),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
        Text('Current Weight', style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        SizedBox(height: 8),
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
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: DropdownButtonHideUnderline(
                      child: Obx(() {
                        return DropdownButton<String>(
                          value: controller.selectedWeightUnit.value,
                          icon: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.keyboard_arrow_up, size: 12, color: Colors.grey[600]),
                              Icon(Icons.keyboard_arrow_down, size: 12, color: Colors.grey[600]),
                            ],
                          ),
                          items: ['KG', 'GM'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value, style: getTextStyle(color: AppColors.hinttext, fontSize: 14)),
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
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                title: Text('Male'),
                onTap: () {
                  controller.updateGender('Male');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Female'),
                onTap: () {
                  controller.updateGender('Female');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Other'),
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

  PreferredSizeWidget _buildAppBar(BuildContext context) {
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
        icon: Icon(CupertinoIcons.back),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(color: AppColors.borderColor, thickness: 0.5),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0, top: 8),
          child: Container(
            alignment: Alignment.center,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.greenbutton,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Save', style: getTextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: AppColors.primaryBackground)),
            ),
          ),
        ),
      ],
    );
  }
}
