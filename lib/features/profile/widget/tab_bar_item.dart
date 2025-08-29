import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/auth/screen/login_page.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/friends.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/posts.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_settings.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/subscription.dart';
import 'package:michaelcurranmc/features/profile/controllers/profile_controller.dart';
import 'package:michaelcurranmc/features/profile/widget/coustom_card.dart';
import 'package:michaelcurranmc/features/profile/widget/premium_button.dart';
import 'package:michaelcurranmc/routes/app_routes.dart';

class TabBarItem extends StatelessWidget {
  const TabBarItem({super.key});

  @override
  Widget build(BuildContext context) {
    final EditProfileController controller = Get.put(EditProfileController());
    return Obx(
      () => SizedBox(
        height: MediaQuery.of(context).size.height * 0.80,
        width: double.infinity,
        child: TabBarView(
          children: [
            ListView(
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CoustomCard(
                      value: '125',
                      title: 'Workouts',
                      color: Color(0xffEDFCF2),
                      borderColor: Color(0xff57C773),
                    ),
                    CoustomCard(
                      value: '15 days',
                      title: 'Streaks',
                      color: Color(0xffEFF8FF),
                      borderColor: Color(0xff1570EF),
                    ),
                    CoustomCard(
                      value: '11',
                      title: 'PRs',
                      color: Color(0xffFEF6EE),
                      borderColor: Color(0xffF04438),
                    ),
                  ],
                ),

                // Padding(
                //   padding: const EdgeInsets.all(16),
                //   child: Column(
                //     children: [
                //       CoustomCard(
                //         width: double.infinity,
                //         value: '125',
                //         title: 'Workouts',
                //         color: Color(0xffEDFCF2),
                //         borderColor: Color(0xff57C773),
                //         subtitle: "sdgyssdgsdsudusd",
                //       ),
                //     ],
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Row(
                    children: [
                      Image.asset(ImagePath.medal, width: 24, height: 24),
                      SizedBox(width: 6),
                      Text(
                        'Achievements',
                        style: getTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff4D5761),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.25,
                  child: ListView.builder(
                    shrinkWrap: true,

                    itemCount: 15,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Image.asset(
                          ImagePath.done,
                          width: 24,
                          height: 24,
                        ),
                        title: Text(
                          'Achievements',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff27272A),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Account Status',
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blackText,
                      ),
                    ),

                    controller.isPremium.value
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              PremiumButton(
                                onTap: () {
                                  Get.to(Subscription());
                                },
                              ),
                              SizedBox(height: 8),

                              InkWell(
                                onTap: () {
                                  Get.to(Subscription());
                                },
                                child: Text(
                                  "Manage Subscription",
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,

                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.greenbutton,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : InkWell(
                            onTap: () {
                              Get.to(Subscription());
                            },
                            child: Card(
                              // margin: EdgeInsets.only(top: 16, right: 16),
                              color: Color(0xff6C737F),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: SizedBox(
                                width: 60,
                                height: 24,
                                child: Center(
                                  child: Text(
                                    'Basic',
                                    style: getTextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryBackground,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),

                Row(
                  children: [
                    Icon(Icons.settings_outlined, size: 24),
                    SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        Get.to(ProfileSettings());
                      },
                      child: Text(
                        'Settings',
                        style: getTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff27272A),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Divider(height: 1, thickness: 1, color: Color(0xffE5E5E5)),
                SizedBox(height: 20),
                Row(
                  children: [
                    Icon(Icons.logout_outlined, size: 24),
                    SizedBox(width: 8),
                    TextButton(
                      onPressed: () async {
                        StorageService.logoutUser();
                        if (await StorageService.token == null) {
                          Get.snackbar(
                            'Logged Out',
                            'You have been logged out successfully.',
                            backgroundColor: Colors.green,
                            colorText: Colors.white,
                          );
                          Get.to(LoginPage());
                        }
                      },
                      child: Text(
                        'Logout',
                        style: getTextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff27272A),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Posts(),
            ProfileListScreen(),
          ],
        ),
      ),
    );
  }
}
