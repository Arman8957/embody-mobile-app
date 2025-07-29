import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
<<<<<<< HEAD
import 'package:michaelcurranmc/features/profile/UserProfile/screens/editprofile.dart';
=======
import 'package:michaelcurranmc/features/profile/FriendsProfile/screens/friends_profile.dart';
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
import 'package:michaelcurranmc/features/profile/widget/tab_bar_item.dart';

class ProfileOverview extends StatelessWidget {
  const ProfileOverview({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
<<<<<<< HEAD
        appBar: CoustomAppbar(
          title: "My Profile",
        ),
=======
        appBar: CoustomAppbar(),
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 4),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    ImagePath.coverpic,
                    width: double.infinity,
                    height: 124,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 65,
                    left:
                        (width - 120) /
                        2, // Centering the profile image dynamically
                    child: Image.asset(
                      ImagePath.profilepic,
                      width: 120,
                      height: 120,
                    ),
                  ),

                  Positioned(
                    right: 16,
                    bottom: 14,
                    child: InkWell(
                      onTap: () {},
                      child: Image.asset(
                        ImagePath.camera,
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ),
                  Positioned(
                    left: width / 1.8, // Centering the camera icon dynamically
                    bottom: -60,
                    child: InkWell(
                      onTap: () {},
                      child: Image.asset(
                        ImagePath.camera,
                        width: 40,
                        height: 40,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 82),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              'James David',
                              style: getTextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.blackColor,
                              ),
                            ),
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
                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () {
<<<<<<< HEAD
                                Get.to(EditProfileScreen());
=======
                                Get.to(FriendsProfile());
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.backgroundLight,
                                side: BorderSide(color: AppColors.borderColor),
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
                      ],
                    ),
                    Text(
                      '@jamesfisher',
                      style: getTextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 24),
                      child: Text(
                        'Fitness enthusiast. Lover of heavy lifts and morning runs. Join my journey! ',
                        style: getTextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blackColor,
                          lineHeight: 9,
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
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        indicatorPadding: EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 6,
                        ),
                        indicatorWeight: 2,
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabs: [
                          Tab(text: 'Overview'),
                          Tab(text: 'Posts'),
                          Tab(text: 'Friends'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              TabBarItem(),
            ],
          ),
        ),
      ),
    );
  }
}
