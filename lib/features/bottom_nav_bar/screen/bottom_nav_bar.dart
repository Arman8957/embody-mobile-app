// bottom_nav_bar.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/controller/bottom_nav_bar_controller.dart';
import 'package:michaelcurranmc/features/home/home.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_overview.dart';
import 'package:michaelcurranmc/features/progress/progress.dart';
import 'package:michaelcurranmc/features/workout/screens/workout.dart';
import '../../create/screen/threetabbar.dart';

class BottomNavbar extends StatelessWidget {
  BottomNavbar({super.key});

  final BottomNavbarController controller = Get.put(BottomNavbarController());

  final List<Widget> screens = [
    Home(),
    Workout_page(),
    const SizedBox(), // Placeholder for Create
    Progres(),
    ProfileOverview(),
  ];

  final List<String> activeIcons = [
    ImagePath.home1,
    ImagePath.workout1,
    ImagePath.create,
    ImagePath.progress1,
    ImagePath.profile1,
  ];

  final List<String> inactiveIcons = [
    ImagePath.home,
    ImagePath.workout,
    ImagePath.create,
    ImagePath.progress,
    ImagePath.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Obx(() => screens[controller.selectedIndex.value]),
      backgroundColor: AppColors.primaryBackground,
      bottomNavigationBar: Obx(
            () => NavigationBarTheme(
          data: NavigationBarThemeData(
            overlayColor: WidgetStatePropertyAll(
              AppColors.primaryBackground.withOpacity(0.1),
            ),
            indicatorColor: AppColors.primaryBackground,
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
                  (states) {
                return getTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: states.contains(WidgetState.selected)
                      ? AppColors.logoBg
                      : AppColors.unselected,
                );
              },
            ),
          ),
          child: NavigationBar(
            elevation: 9,
            backgroundColor: AppColors.primaryBackground,
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (int index) {
              if (index == 2) {
                showDialog(
                  context: context,
                  builder: (context) => Center(
                    child: CreateNewTabBar(), // Your floating popup
                  ),
                );
              } else {
                controller.changeIndex(index);
              }
            },
            destinations: [
              NavigationDestination(
                icon: Image.asset(
                  controller.selectedIndex.value == 0
                      ? activeIcons[0]
                      : inactiveIcons[0],
                  width: 24,
                ),
                label: 'Home',
              ),
              NavigationDestination(
                
                icon: Image.asset(
                  controller.selectedIndex.value == 1
                      ? activeIcons[1]
                      : inactiveIcons[1],
                  width: 24,
                ),
                label: 'Workout',
              ),
              NavigationDestination(
                icon: Image.asset(
                  activeIcons[2],
                  width: 24,
                ),
                label: 'Create',
              ),
              NavigationDestination(
                icon: Image.asset(
                  controller.selectedIndex.value == 3
                      ? activeIcons[3]
                      : inactiveIcons[3],
                  width: 24,
                ),
                label: 'Progress',
              ),
              NavigationDestination(
                icon: Image.asset(
                  controller.selectedIndex.value == 4
                      ? activeIcons[4]
                      : inactiveIcons[4],
                  width: 24,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
