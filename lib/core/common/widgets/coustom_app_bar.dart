import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/image_path.dart';

class CoustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CoustomAppbar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryBackground,
      title: Text(
        'My Profile',
        style: getTextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.blackText,
        ),
      ),
      actions: [
        Image.asset(ImagePath.notification, width: 40, height: 40),

        SizedBox(width: 16),
      ],
    );
  }
}
