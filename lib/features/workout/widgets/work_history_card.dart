import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
// Import your new controller
// import 'package:michaelcurranmc/features/workout/controllers/workout_stats_controller.dart';

class WorkHistoryCard extends StatelessWidget {
  final Workout workout;

  const WorkHistoryCard({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final WorkoutStatsController statsController = Get.put(
      WorkoutStatsController(),
    );

    // Get all stats using the controller
    final WorkoutStats stats = statsController.getAllStats(workout);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.containercolor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.greenbutton, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          _buildStats(stats),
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
              workout.createdAt,
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    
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
}
