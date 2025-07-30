import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/bottom_nav_bar/controller/bottom_nav_bar_controller.dart';
import 'package:michaelcurranmc/features/create/create.dart';
import 'package:michaelcurranmc/features/home/home.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_overview.dart';
import 'package:michaelcurranmc/features/progress/progress.dart';
import 'package:michaelcurranmc/features/workout/screens/workout.dart';

class BottomNavbar extends StatelessWidget {
  BottomNavbar({super.key});

  final BottomNavbarController controller = Get.put(BottomNavbarController());

  final List<Widget> screens = [
    Home(),
    Workout_page(),
    Create(),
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
              AppColors.primaryBackground.withValues(alpha: 0.1),
            ),

            indicatorColor: AppColors.primaryBackground,
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
              states,
            ) {
              if (states.contains(WidgetState.selected)) {
                return getTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.logoBg,
                );
              }
              return getTextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.unselected,
              );
            }),
          ),
          child: NavigationBar(
            elevation: 9,
            indicatorColor: AppColors.primaryBackground,
            shadowColor: Colors.black,
            backgroundColor: AppColors.primaryBackground,
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (int index) {
              controller.changeIndex(index);
            },
            destinations: [
              NavigationDestination(
                icon: controller.selectedIndex.value == 0
                    ? Image.asset(activeIcons[0], width: 24)
                    : Image.asset(inactiveIcons[0], width: 24),
                label: 'Home',
              ),
              NavigationDestination(
                icon: controller.selectedIndex.value == 1
                    ? Image.asset(activeIcons[1], width: 24)
                    : Image.asset(inactiveIcons[1], width: 24),
                label: 'Workout',
              ),
              NavigationDestination(
                icon: controller.selectedIndex.value == 2
                    ? Image.asset(activeIcons[2], width: 24)
                    : Image.asset(inactiveIcons[2], width: 24),
                label: 'Create',
              ),
              NavigationDestination(
                icon: controller.selectedIndex.value == 3
                    ? Image.asset(activeIcons[3], width: 24)
                    : Image.asset(inactiveIcons[3], width: 24),
                label: 'Progress',
              ),
              NavigationDestination(
                icon: controller.selectedIndex.value == 4
                    ? Image.asset(activeIcons[4], width: 24)
                    : Image.asset(inactiveIcons[4], width: 24),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
