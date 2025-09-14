import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class FriendsCustomcard extends StatelessWidget {
  final WorkoutStatsController controller = Get.put(WorkoutStatsController());
  
  
   FriendsCustomcard({
    super.key,
    required this.value,
    required this.title,
    this.icon,
    this.width,
    this.subtitle,
    this.iconheight,
    this.iconwidth,
    required this.color,
    required this.borderColor,
    this.workout
  });
  final String title;
  final String? subtitle;
  final double? width;
  final String value;
  final String? icon;
  final double? iconheight;
  final double? iconwidth;
  final Color color;
  final Color borderColor;
  final Workout? workout;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 105,
      height: 72,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (icon != null && icon!.isNotEmpty)
                  SvgPicture.asset(
                    icon!,
                    width: iconwidth ?? 20,
                    height: iconheight ?? 20,
                  ),
                if (icon != null && icon!.isNotEmpty)
                  const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    workout?.title ?? title,
                    style: getTextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blackColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    workout?.createdAt ?? title,
                    style: getTextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Text(
                      subtitle!,
                      style: getTextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
