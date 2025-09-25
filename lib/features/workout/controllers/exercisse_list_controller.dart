import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class ExerciseListController extends GetxController {
  // Input controllers
  final measurementController = TextEditingController();
  final repsController = TextEditingController();
  final nameController = TextEditingController();
  final timecontroller = TextEditingController();

  // Observables
  final isLoading = false.obs;
  final exercises = <Exercise>[].obs;
  final filteredExercises = <Exercise>[].obs;
  final selectedExercises = <Exercise>[].obs;
  final selectedIndices = <int>[].obs;
  final searchQuery = ''.obs;
  final selectedType = ''.obs;
  final selectedUnit = 'KM'.obs;

  final exerciseTypes = [
    'strength',
    'cardio',
    'flexibility',
    'balance',
    'plyometric',
    'powerlifting',
    'olympic_lifting',
    'bodyweight',
    'core',
    'plyometrics',
    'hybrid',
    'isometric',
  ];

  final exerciseMeasurements = ['KM', 'KG'];

  @override
  void onInit() {
    super.onInit();
    selectedType.value = exerciseTypes.first;
    selectedUnit.value = exerciseMeasurements.first;

    loadExercisesFromAsset();

    debounce(
      searchQuery,
      (_) => filterExercises(),
      time: const Duration(milliseconds: 300),
    );
  }
  /// Remove exercise
void removeExercise(Exercise exercise) {
  // Remove from the main list of all exercises
  exercises.removeWhere((e) => e.id == exercise.id);
  // Remove from the currently displayed filtered list
  filteredExercises.removeWhere((e) => e.id == exercise.id);
  // Remove from the list of exercises selected for the current workout
  selectedExercises.removeWhere((e) => e.id == exercise.id);
  // Optional: Refresh the main list to trigger an update in Obx widgets.
  // This is good practice to ensure all dependent widgets are notified.
  exercises.refresh();
}

  /// Get selected exercise by index
  Exercise? getSelectedExerciseByIndex(int selectionIndex) {
    if (selectionIndex < 0 || selectionIndex >= selectedExercises.length) {
      return null;
    }
    return selectedExercises[selectionIndex];
  }

  /// Load exercises from JSON asset
  Future<void> loadExercisesFromAsset() async {
    try {
      final jsonStr = await rootBundle.loadString(
        'lib/features/workout/jsons/exerciseList.json',
      );
      final List<dynamic> data = json.decode(jsonStr);

      exercises.clear();
      int counter = 0;

      for (final item in data) {
        if (item is Map<String, dynamic>) {
          final name = (item['name'] ?? '').toString().trim();
          final type = (item['type'] ?? 'bodyweight').toString().trim();
          if (name.isEmpty) continue;

          final id = '${DateTime.now().millisecondsSinceEpoch}_$counter';
          exercises.add(
            Exercise(
              id: id,
              workoutId: id,
              name: name,
              type: type,
              timerActive: false,
              createdAt: DateTime.now(),
              sets: <ExerciseSet>[].obs,
            ),
          );
          counter++;
        }
      }

      filteredExercises.assignAll(exercises);
    } catch (e) {
      debugPrint('Failed to load exercises json: $e');
    }
  }

  /// Search
  void updateSearchQuery(String query) => searchQuery.value = query;

  void filterExercises() {
    final q = searchQuery.value.trim().toLowerCase();
    final selType = selectedType.value.trim().toLowerCase();

    Iterable<Exercise> list = exercises;

    if (selType.isNotEmpty) {
      list = list.where((e) => e.type.toLowerCase() == selType);
    }

    if (q.isNotEmpty) {
      list = list.where(
        (e) =>
            e.name.toLowerCase().contains(q) ||
            e.type.toLowerCase().contains(q),
      );
    }

    filteredExercises.assignAll(list.toList());
  }

  void clearSearch() {
    searchQuery.value = '';
    filterExercises();
  }

  /// Add exercise
  void addExercise({required String name, required String type}) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final exercise = Exercise(
      id: id,
      workoutId: id,
      name: name,
      type: type,
      timerActive: false,
      createdAt: DateTime.now(),
      sets: <ExerciseSet>[].obs,
    );

    exercises.add(exercise);
    filteredExercises.assignAll(exercises);

    Get.snackbar(
      'Success',
      'Exercise "$name" added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Remove exercise
  void removeExerciseById(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    filteredExercises.assignAll(exercises);
    selectedExercises.removeWhere((e) => e.id == exerciseId);
    exercises.refresh();
  }

  /// Selection helpers
  void toggleExerciseSelection(Exercise exercise) {
    if (selectedExercises.contains(exercise)) {
      selectedExercises.remove(exercise);
    } else {
      selectedExercises.add(exercise);
    }
  }

  bool isExerciseSelected(Exercise exercise) =>
      selectedExercises.contains(exercise);

  @override
  void onClose() {
    measurementController.dispose();
    repsController.dispose();
    nameController.dispose();
    timecontroller.dispose();
    super.onClose();
  }
}
