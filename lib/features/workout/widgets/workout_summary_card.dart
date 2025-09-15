// lib/features/workout/widgets/workout_summary_card.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutstate_controller.dart';

class WorkoutSummaryCard extends StatelessWidget {
  const WorkoutSummaryCard({super.key});

  Widget _stat(String label, String value) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
    ],
  );

  DateTime? _parse(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      return DateTime.parse(s).toLocal();
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final workoutController = Get.find<Workoutcontroller>();
    final statsController = Get.find<WorkoutStatsController>();

    return Obx(() {
      final workouts = workoutController.workouts;
      if (workouts.isEmpty) {
        return const Center(child: Text('No workouts found.'));
      }

      // filter only workouts with valid createdAt
      final dated = workouts.where((w) => _parse(w.createdAt) != null).toList();
      if (dated.isEmpty)
        return const Center(child: Text('No valid workout dates.'));

      // sort by createdAt (latest first)
      dated.sort(
        (a, b) => _parse(b.createdAt)!.compareTo(_parse(a.createdAt)!),
      );
      final latestWorkout = dated.first;
      final latestDate = _parse(latestWorkout.createdAt!)!;

      // get stats
      final s = statsController.getAllStats(latestWorkout);

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.containercolor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.greenbutton),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              latestWorkout.title ?? 'Workout',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              DateFormat('EEEE, MMMM d, yyyy – hh:mm a').format(latestDate),
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('Exercises', '${s.totalExercises}'),
                _stat('Sets', '${s.totalSets}'),
                _stat('Reps', '${s.totalReps}'),
                _stat('Duration', '${s.totalDuration} min'),
                _stat('Volume', '${s.totalVolume} kg'),
              ],
            ),
          ],
        ),
      );
    });
  }
}
