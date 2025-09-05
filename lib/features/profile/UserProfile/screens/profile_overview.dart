import 'dart:io';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/editprofile.dart';
import 'package:michaelcurranmc/features/profile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/widget/tab_bar_item.dart';

class ProfileOverview extends StatefulWidget {
  const ProfileOverview({super.key});

  @override
  State<ProfileOverview> createState() => _ProfileOverviewState();
}

class _ProfileOverviewState extends State<ProfileOverview> {
  @override
  void initState() {
    super.initState();
    // Initialize ProfileController
    Get.put(ProfileController());
  }

  final ImagePicker _picker = ImagePicker();
  final ProfileController controller = Get.find<ProfileController>();

  // Unified function to pick an image from the gallery
  Future<void> _pickImage({required bool isCoverPhoto}) async {
    var status = await Permission.photos.request();
    if (status.isGranted) {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        File file = File(pickedFile.path);
        await controller.updateProfileImage(isCoverPhoto, file);
      } else {
        print('No image selected');
      }
    } else {
      print('Gallery permission denied');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please grant gallery access to select photos'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: CoustomAppbar(title: "My Profile"),
        body: SingleChildScrollView(
          dragStartBehavior: DragStartBehavior.down,
          child: Obx(() {
            final user = controller.user.value;
            return Column(
              children: [
                const SizedBox(height: 4),
                SizedBox(
                  height: 200,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Cover Photo Section
                      user.userImageBackurl.isNotEmpty
                          ? Image.network(
                              user.userImageBackurl,
                              width: double.infinity,
                              height: 124,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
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

                      // Profile Picture Section
                      Positioned(
                        top: 65,
                        left: (width - 120) / 2,
                        child: user.userImageUrl.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(60),
                                child: Image.network(
                                  user.userImageUrl,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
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

                      // Cover Photo Image Uploading Camera Icon
                      Positioned(
                        right: 10,
                        bottom: 90,
                        child: InkWell(
                          onTap: () {
                            print('Cover camera icon tapped');
                            _pickImage(isCoverPhoto: true);
                          },
                          child: Image.asset(
                            ImagePath.camera,
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),

                      // Profile Photo Image Uploading Camera Icon
                      Positioned(
                        left: (width - 120) / 2 + 90,
                        top: 60 + 90,
                        child: InkWell(
                          onTap: () {
                            print('Profile camera icon tapped');
                            _pickImage(isCoverPhoto: false);
                          },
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
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.name.isNotEmpty
                                          ? user.name
                                          : 'Unknown User',
                                      style: getTextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.blackColor,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      user.displayName.isNotEmpty
                                          ? '@${user.displayName}'
                                          : '@unknown',
                                      style: getTextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackColor,
                                      ),
                                    ),
                                  ],
                                ),
                                if (user.isPremium ?? false)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Image.asset(
                                      ImagePath.check,
                                      width: 16,
                                      height: 16,
                                    ),
                                  ),
                              ],
                            ),
                            OutlinedButton(
                              onPressed: () {
                                Get.to(const EditProfileScreen());
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.backgroundLight,
                                side: const BorderSide(
                                  color: AppColors.borderColor,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: FittedBox(
                                child: Text(
                                  'Edit Profile',
                                  style: getTextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 24,
                          top: 16,
                        ),
                        child: Text(
                          user.bio.isNotEmpty ? user.bio : 'No bio available',
                          style: getTextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackColor,
                            lineHeight: 1.5,
                          ),
                        ),
                      ),
                      Container(
                        color: AppColors.backgroundLight,
                        child: TabBar(
                          labelColor: AppColors.logoBg,
                          unselectedLabelColor: AppColors.blackText,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.primaryBackground,
                            border: const Border.fromBorderSide(
                              BorderSide(color: AppColors.borderColor),
                            ),
                          ),
                          indicatorPadding: const EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 6,
                          ),
                          indicatorWeight: 2,
                          indicatorSize: TabBarIndicatorSize.tab,
                          tabs: const [
                            Tab(text: 'Overview'),
                            Tab(text: 'Posts'),
                            Tab(text: 'Friends'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const TabBarItem(),
              ],
            );
          }),
        ),
      ),
    );
  }
}
