import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class WorkoutStatsController extends GetxController {
  
  /// Calculate total number of exercises in a workout
  int getTotalExercises(Workout workout) {
    return workout.exercises.length;
  }
  
  /// Calculate total number of sets across all exercises
  int getTotalSets(Workout workout) {
    return workout.exercises.fold(
      0,
      (sum, ex) => sum + ex.sets.length,
    );
  }
  
  /// Calculate total number of reps across all sets
  int getTotalReps(Workout workout) {
    return workout.exercises.fold(
      0,
      (sum, ex) => sum + ex.sets.fold(0, (s, set) => s + set.reps),
    );
  }
  
  /// Calculate total duration across all sets (in minutes)
  int getTotalDuration(Workout workout) {
    return workout.exercises.fold(
      0,
      (sum, ex) =>
          sum +
          ex.sets.fold(0, (s, set) => s + (int.tryParse(set.duration) ?? 0)),
    );
  }
  
  /// Calculate total volume (weight × reps) across all sets
  int getTotalVolume(Workout workout) {
    return workout.exercises.fold(
      0,
      (sum, ex) =>
          sum + ex.sets.fold(0, (s, set) => s + (set.weight * set.reps)),
    );
  }
  
  /// Get all workout stats at once
  WorkoutStats getAllStats(Workout workout) {
    return WorkoutStats(
      totalExercises: getTotalExercises(workout),
      totalSets: getTotalSets(workout),
      totalReps: getTotalReps(workout),
      totalDuration: getTotalDuration(workout),
      totalVolume: getTotalVolume(workout),
    );
  }
}

/// Model class to hold all workout statistics
class WorkoutStats {
  final int totalExercises;
  final int totalSets;
  final int totalReps;
  final int totalDuration;
  final int totalVolume;
  
  const WorkoutStats({
    required this.totalExercises,
    required this.totalSets,
    required this.totalReps,
    required this.totalDuration,
    required this.totalVolume,
  });
}