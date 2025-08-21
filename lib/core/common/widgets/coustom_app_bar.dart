import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';
import 'package:michaelcurranmc/features/home/home_notification/screen/home_notification.dart'; // Import the new screen

class CoustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CoustomAppbar({super.key, required this.title});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      excludeHeaderSemantics: false,
      backgroundColor: AppColors.primaryBackground,
      title: Text(
        title,
        style: getTextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.blackText,
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            // Navigate to the HomeNotification screen
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeNotificationPage()),
            );
          },
          child: Image.asset(ImagePath.notification, width: 40, height: 40),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
