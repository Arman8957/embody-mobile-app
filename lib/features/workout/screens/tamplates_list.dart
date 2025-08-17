import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/subscription.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';

class Tamplateslist extends StatelessWidget {
  final Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());

  Tamplateslist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildheaderrow(context, title: "My Templates (2)"),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.40,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: 2,
                itemBuilder: (context, index) => BodyStrengthCard(
                  onStartNow: () {
                    Get.to(CreateWorkout());
                  },
                  onAddToPlan: () {
                    workoutcontroller.showSavePlanDialog(context);
                  },
                  workout: workoutcontroller.workouts[index],
                ),
              ),
            ),
            SizedBox(height: 16),
            _buildUpgradeMessage(),
            _buildheaderrow(context, title: "Community Template(5)"),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.40,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: 2,
                itemBuilder: (context, index) => BodyStrengthCard(
                  onStartNow: () {
                    Get.to(CreateWorkout());
                  },
                  onAddToPlan: () {
                    workoutcontroller.showSavePlanDialog(context);
                  },
                  workout: workoutcontroller.workouts[index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildheaderrow(BuildContext context, {String? title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title ?? 'My Templates (1)',
            style: getTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.textPrimary, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.add, color: AppColors.textPrimary, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 16, color:AppColors.textSecondary),
          children: [
            const TextSpan(text: 'You have 2 more left. '),
            TextSpan(
              text: 'Upgrade to premium',
              style: TextStyle(
                fontSize: 16,
                color: const Color(0xFFF06A3D),
              ).copyWith(decoration: TextDecoration.underline),
              recognizer: TapGestureRecognizer()..onTap = () {

              Get.to(Subscription());
              },
            ),

            WidgetSpan(
              child: SizedBox(width: 4),
            ),

             TextSpan(text: 'to create '),
             TextSpan(text: 'unlimited templates.'),
          ],
        ),
      ),
    );
  }
}
