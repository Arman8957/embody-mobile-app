import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
<<<<<<< HEAD
=======
import 'package:michaelcurranmc/features/home/home_search/widget/workout_card.dart';
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
import 'package:michaelcurranmc/features/profile/UserProfile/screens/friends.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/posts.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/settings.dart';
import 'package:michaelcurranmc/features/profile/widget/coustom_card.dart';
import 'package:michaelcurranmc/features/profile/widget/custom_button.dart';
import 'package:michaelcurranmc/features/profile/widget/friends_customcard.dart';
import 'package:michaelcurranmc/features/profile/widget/strength_card.dart';

class FriendsTabbaritem extends StatelessWidget {
  const FriendsTabbaritem({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.80,
      width: double.infinity,
      child: TabBarView(
        children: [
          ListView(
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
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    FriendsCustomcard(
                      subtitle: "Duration: 60 min ",
                      width: double.infinity,

                      icon: IconPath.dumbbell,
                      value: '125',
                      title: 'Sunday, May 27, 2024',
                      color: Color(0xffEDFCF2),
                      borderColor: Color(0xff57C773),
                    ),
                    SizedBox(height: 16),
                    FriendsCustomcard(
                      subtitle: "Duration: 60 min ",
                      width: double.infinity,

                      icon: IconPath.vector,
                      value: '125',
                      title: 'Sunday, May 27, 2024',
                      color: Color(0xffEDFCF2),
                      borderColor: Color(0xff57C773),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Row(
                  children: [
                    SvgPicture.asset(IconPath.calender, width: 24, height: 24),
                    SizedBox(width: 6),
                    Text(
                      'Workout Plans',
                      style: getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff4D5761),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Strengthcard(
                date: 'Sunday, May 27, 2024',
                duration: "60",
                exes: "12",
                reps: "12",
                sets: "12",
                title: "Full Body Strength",
                volume: "12",
                onAdd: () {},
                onClose: () {},
<<<<<<< HEAD
              ),
              SizedBox(height: 16),
              CustomAddButton(text: "Powerlifting"),
              SizedBox(height: 16),
              CustomAddButton(text: "Adavanced Push Day"),

=======
                
              ),
              SizedBox(height: 16),
              CustomAddButton(
                text:"Powerlifting"
              ),
              SizedBox(height: 16),
               CustomAddButton(
                text:"Adavanced Push Day"
              ),
              
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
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

              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 15,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.asset(ImagePath.done, width: 24, height: 24),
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
                  Card(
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
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Upgrade to Premium',
                      style: getTextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffE04F16),
                      ),
                    ),
                  ],
                ),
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
                  Text(
                    'Logout',
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff27272A),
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
    );
  }
}
