import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

<<<<<<< HEAD
class profileappbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onTap;

  const profileappbar({super.key, required this.title, required this.onTap});
=======
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback onTap;

  const CustomAppBar({super.key, required this.title, required this.onTap});
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColors.backgroundLight,
      elevation: 0.5,
      title: Text(
        title,
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      leading: IconButton(onPressed: onTap, icon: Icon(CupertinoIcons.back)),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(color: AppColors.containerColor, thickness: 0.5),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
