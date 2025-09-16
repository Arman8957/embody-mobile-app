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
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      );

  DateTime? _parseLocal(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      return DateTime.parse(s).toLocal();
    } catch (_) {
      return null;
    }
  }

  dynamic _pickLatestByCreatedAt(List<dynamic> workouts) {
    final anyValid = workouts.any((w) => _parseLocal(w.createdAt) != null);
    if (!anyValid) return workouts.last;

    return workouts.reduce((a, b) {
      final da = _parseLocal(a.createdAt);
      final db = _parseLocal(b.createdAt);
      if (da == null) return b;
      if (db == null) return a;
      return da.isAfter(db) ? a : b;
    });
  }

  @override
  Widget build(BuildContext context) {
    final workoutController = Get.find<Workoutcontroller>();
    final statsController = Get.find<WorkoutStatsController>();

    return Obx(() {
      final workouts = workoutController.workouts;
      if (workouts.isEmpty) return const Center(child: Text('No workouts found.'));

      final latestWorkout = _pickLatestByCreatedAt(workouts);
      final latestDate = _parseLocal(latestWorkout.createdAt);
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
              latestDate != null
                  ? DateFormat('EEEE, MMMM d, yyyy – hh:mm a').format(latestDate)
                  : 'No date',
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