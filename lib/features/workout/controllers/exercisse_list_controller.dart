import 'package:flutter/material.dart';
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
  ];
  final exerciseMeasurements = ['KM', 'KG'];

  @override
  void onInit() {
    super.onInit();
    selectedType.value = exerciseTypes.first;
    selectedUnit.value = exerciseMeasurements.first;

    exercises.addAll([
      Exercise(
        id: '1',
        workoutId: '1',
        name: 'Push Ups',
        type: 'strength',
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <ExerciseSet>[].obs,
      ),
      Exercise(
        id: '2',
        workoutId: '2',
        name: 'Running',
        type: 'cardio',
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <ExerciseSet>[].obs,
      ),
    ]);
    filteredExercises.assignAll(exercises);

    debounce(
      searchQuery,
      (_) => filterExercises(),
      time: const Duration(milliseconds: 300),
    );
  }

  // Search
  void updateSearchQuery(String query) => searchQuery.value = query;

  void filterExercises() {
    filteredExercises.assignAll(
      searchQuery.isEmpty
          ? exercises
          : exercises.where(
              (e) =>
                  e.name.toLowerCase().contains(
                    searchQuery.value.toLowerCase(),
                  ) ||
                  e.type.toLowerCase().contains(
                    searchQuery.value.toLowerCase(),
                  ),
            ),
    );
  }

  void clearSearch() {
    searchQuery.value = '';
    filterExercises();
  }

  // Add exercise
  void addExercise({required String name, required String type, String? unit,
    String? measurement, int? reps, int? duration,List<ExerciseSet>?sets}) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    exercises.add(
      Exercise(
        id: id,
        workoutId: id,
        name: name,
        type: type,
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <ExerciseSet>[
          ExerciseSet(
            weight: 12,
            duration: 45.toString(),
            timerActive: false,
            distanceKm: 45,
            setNumber: 3,
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            exerciseId: id,
            reps: reps ?? 0,
        
            createdAt: DateTime.now(),
          ),
        ].obs,
      ),
    );
    filteredExercises.assignAll(exercises);
    Get.snackbar(
      'Success',
      'Exercise "$name" added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Remove exercise
  void removeExerciseById(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    filteredExercises.assignAll(exercises);
    selectedExercises.removeWhere((e) => e.id == exerciseId);
    selectedIndices.removeWhere(
      (index) => index < exercises.length && exercises[index].id == exerciseId,
    );
    exercises.refresh();
  }

  // Selection helpers
  void selectExerciseByIndex(int index) {
    if (index < 0 ||
        index >= exercises.length ||
        selectedIndices.contains(index)) {
      return;
    }
    selectedIndices.add(index);
    selectedExercises.add(exercises[index]);
  }

  bool isExerciseSelected(int index) => selectedIndices.contains(index);

  Exercise? getSelectedExerciseByIndex(int selectionIndex) =>
      (selectionIndex >= 0 && selectionIndex < selectedExercises.length)
      ? selectedExercises[selectionIndex]
      : null;

  @override
  void onClose() {
    measurementController.dispose();
    repsController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
