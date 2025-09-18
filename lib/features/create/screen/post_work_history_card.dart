import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/create/controller/post_workout_controller.dart';
import 'package:michaelcurranmc/features/create/model/post_workout_model.dart';

// Class to hold workout stats
class PostWorkoutStats {
  final int totalExercises;
  final int totalSets;
  final int totalReps;
  final int totalDuration; // in minutes
  final int totalVolume; // e.g., weight * reps

  PostWorkoutStats({
    required this.totalExercises,
    required this.totalSets,
    required this.totalReps,
    required this.totalDuration,
    required this.totalVolume,
  });
}

class PostWorkHistoryCard extends StatelessWidget {
  final Workout workout;

  const PostWorkHistoryCard({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final PostWorkoutcontroller controller = Get.put(PostWorkoutcontroller());

    // Calculate stats
    final PostWorkoutStats stats = _getAllStats(workout);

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
              workout.title.isNotEmpty ? workout.title : 'Untitled Workout',
              style: getTextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              workout.createdAt.isNotEmpty ? workout.createdAt : 'Unknown',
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

  Widget _buildStats(PostWorkoutStats stats) => Row(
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

  PostWorkoutStats _getAllStats(Workout workout) {
    int totalExercises = workout.exercises.length;
    int totalSets = workout.exercises.fold(
      0,
      (sum, exercise) => sum + exercise.sets.length,
    );
    int totalReps = workout.exercises.fold(
      0,
      (sum, exercise) =>
          sum + exercise.sets.fold(0, (setSum, set) => setSum + set.reps),
    );
    int totalVolume = workout.exercises.fold(
      0,
      (sum, exercise) =>
          sum +
          exercise.sets.fold(
            0,
            (setSum, set) => setSum + (set.weight * set.reps),
          ),
    );
    int totalDuration = workout.exercises.fold(
      0,
      (sum, exercise) =>
          sum +
          exercise.sets.fold(
            0,
            (setSum, set) =>
                setSum +
                (int.tryParse(set.duration.replaceAll(RegExp(r'[^0-9]'), '')) ??
                    0),
          ),
    );

    return PostWorkoutStats(
      totalExercises: totalExercises,
      totalSets: totalSets,
      totalReps: totalReps,
      totalDuration: totalDuration ~/ 60, // Convert seconds to minutes
      totalVolume: totalVolume,
    );
  }
}
