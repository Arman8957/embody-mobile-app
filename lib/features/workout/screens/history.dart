import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/profile/widget/friends_customcard.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutcontroller.dart';


class Historylist extends StatelessWidget {
  const Historylist({super.key});

  @override
  Widget build(BuildContext context) {
    final Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Activities",
                  style: getTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: workoutcontroller.workouts.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
                child: FriendsCustomcard(
                  subtitle: "Duration: 60 min ",
                  width: double.infinity,
                
                  icon: IconPath.vector,
                  value: '125',
                  title: 'Sunday, May 27, 2024',
                  color: Color(0xffEDFCF2),
                  borderColor: Color(0xff57C773),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
