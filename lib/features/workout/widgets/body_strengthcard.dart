import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';

class BodyStrengthCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onAddToPlan;
  final VoidCallback? onStartNow;

  const BodyStrengthCard({
    super.key,
    required this.workout,
    required this.onAddToPlan,
    required this.onStartNow,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final WorkoutStatsController statsController = Get.put(
      WorkoutStatsController(),
    );

    // Get all stats using the controller
    final WorkoutStats stats = statsController.getAllStats(workout);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardsColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.info, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          _buildStats(stats),
          const SizedBox(height: 16),
          _buildButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              workout.title,
              style: getTextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Created By @${workout.user.displayName} (${workout.exercises.length} Uses)',
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
      Icon(Icons.more_horiz, color: AppColors.textPrimary, size: 32),
    ],
  );

  Widget _buildStats(WorkoutStats stats) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _statItem(stats.totalExercises.toString(), 'Exes'),
      _statItem(stats.totalSets.toString(), 'Sets'),
      _statItem(stats.totalReps.toString(), 'Reps'),
      _statItem("${stats.totalDuration}m", 'Duration'),
      _statItem(stats.totalVolume.toString(), 'Volume'),
    ],
  );

  Widget _statItem(String value, String label) => Column(
    children: [
      Text(
        value,
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      const SizedBox(height: 12),
      Text(
        label,
        style: getTextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );

  Widget _buildButtons() => Row(
    children: [
      Expanded(
        child: Container(
          alignment: Alignment.center,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            border: Border.all(color: AppColors.buttoncolor, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            onTap: onAddToPlan,
            borderRadius: BorderRadius.circular(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: AppColors.buttoncolor,
                  child: Icon(Icons.add, color: AppColors.textWhite, size: 16),
                ),
                const SizedBox(width: 8),
                Text(
                  'Add to Plan',
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.buttoncolor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Container(
          alignment: Alignment.center,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.buttoncolor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            onTap: () {
              Get.to(
                () => CreateWorkout(prefill: workout, workoutid: workout.id),
              );
              debugPrint('Starting workout: ${workout.id}');
            },
            borderRadius: BorderRadius.circular(8),
            child: Text(
              'Start Now',
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textWhite,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
