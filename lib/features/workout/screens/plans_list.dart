import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_card.dart';

class PlansList extends StatelessWidget {
  // Use Get.find() to get the existing controller instance
  final Workoutcontroller workoutcontroller = Get.find<Workoutcontroller>();

  PlansList({super.key});

  @override
  Widget build(BuildContext context) {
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
                  "My Plans(${workoutcontroller.workouts.length})",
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
            child: Obx(() {
              // Show a loading indicator while data is being fetched
              if (workoutcontroller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              // Show a message if there are no workouts
              if (workoutcontroller.workouts.isEmpty) {
                return Center(
                  child: Text(
                    "No plans found",
                    style: getTextStyle(color: AppColors.textSecondary),
                  ),
                );
              }

              // Display the list of workouts
              return ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 8),
                itemCount: workoutcontroller.workouts.length,
                itemBuilder: (context, index) {
                  final workout = workoutcontroller.workouts[index];
                  return PlanCard(
                    onStartNow: () {
                      Get.to(() => CreateWorkout(prefill: workout));
                    },
                    workout: workout, // Pass the Workout model directly
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}