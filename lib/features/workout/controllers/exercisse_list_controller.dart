import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class ExerciseListController extends GetxController {
  // Controllers for input (optional)
  final measurementController = TextEditingController();
  final timeController = TextEditingController();
  final repsController = TextEditingController();

  // Observables
  final isLoading = false.obs;
  final exercises = <Exercise>[].obs;
  final filteredExercises = <Exercise>[].obs;
  final selectedExercises = <Exercise>[].obs;
  final selectedIndices = <int>[].obs;
  final searchQuery = ''.obs;

  final exerciseTypes = [
    'strength',
    'cardio',
    'flexibility',
    'balance',
    'plyometric',
    'powerlifting',
    'olympic_lifting',
  ];

  final exerciseMeasurements = ['km', 'Kg'];

  @override
  void onInit() {
    super.onInit();

    exercises.addAll([
      Exercise(
        id: '1',
        workoutId: '1',
        name: "Push Ups",
        type: "strength",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
      Exercise(
        id: '2',
        workoutId: '2',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '3',
        workoutId: '3',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '4',
        workoutId: '4',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '5',
        workoutId: '5',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '6',
        workoutId: '6',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '7',
        workoutId: '7',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
            Exercise(
        id: '8',
        workoutId: '8',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
                  Exercise(
        id: '9',
        workoutId: '9',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: <Set>[].obs,
      ),
      
    ]);

    filteredExercises.assignAll(exercises);

    debounce(
      searchQuery,
      (_) => filterExercises(),
      time: const Duration(milliseconds: 300),
    );
  }

  // 🔍 Search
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

  // ➕ Add Exercise
  void addExercise({
    required String name,
    required String type,
    int? distance,
    String? duration,
    int? reps,
    required String unit,
  }) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final set = Set(
      id: '${id}_set',
      exerciseId: id,
      setNumber: 1,
      timerActive: false,
      weight: unit.toLowerCase() == 'km' ? null : distance,
      reps: reps,
      distanceKm: distance ?? 0,
      duration: duration ?? '0',
      createdAt: DateTime.now(),
    );

    exercises.add(
      Exercise(
        id: id,
        workoutId: id,
        name: name,
        type: type,
        timerActive: false,
        createdAt: DateTime.now(),
        sets: [set].obs, // reactive sets
      ),
    );

    filteredExercises.assignAll(exercises);
    Get.snackbar(
      'Success',
      'Exercise "$name" added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ➕ Add Set
 void addSetToExercise(String exerciseId) {
  // Find exercise index
  final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
  if (eIndex == -1) return;

  final exercise = exercises[eIndex];

  // Parse values from input controllers; default to 0 or '0'
  final weight = int.tryParse(measurementController.text) ?? 0;
  final reps = int.tryParse(repsController.text) ?? 0;
  final duration = timeController.text.isNotEmpty ? timeController.text : '0';

  // Create new set
  final newSet = Set(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    exerciseId: exerciseId,
    setNumber: exercise.sets.length + 1,
    weight: weight,
    reps: reps,
    distanceKm: weight, // assuming distance is same as weight if km, adjust if needed
    duration: duration,
    timerActive: false,
    createdAt: DateTime.now(),


    // controller.addExercise(
    //             unit: selectedUnit,
    //             distance: int.tryParse(distanceController.text) ?? 0,
    //             reps: int.tryParse(repsController.text) ?? 0,
    //             name: nameController.text.trim(),
    //             type: selectedType,
               
    //             duration: durationController.text.trim().isEmpty
    //                 ? "00:00:00"
    //                 : durationController.text.trim(),
    //           );
  );

  // Add to exercise sets
  exercise.sets.add(newSet);

  // Reassign exercise in main list to trigger UI
  exercises[eIndex] = exercise;

  // Refresh to update UI
  exercises.refresh();

  // Optional: clear input fields
  measurementController.clear();
  repsController.clear();
  timeController.clear();
}


  // 🔄 Update existing set field
  void updateSet(
    String exerciseId,
    int setIndex, {
    int? setNumber,
    int? weight,
    int? reps,
    int? distanceKm,
    String? duration,
    bool? timerActive,
  }) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    if (eIndex == -1) return;
    if (setIndex < 0 || setIndex >= exercises[eIndex].sets.length) return;

    final oldSet = exercises[eIndex].sets[setIndex];
    exercises[eIndex].sets[setIndex] = oldSet.copyWith(
      setNumber: setNumber ?? oldSet.setNumber,
      weight: weight ?? oldSet.weight,
      reps: reps ?? oldSet.reps,
      distanceKm: distanceKm ?? oldSet.distanceKm,
      duration: duration ?? oldSet.duration,
      timerActive: timerActive ?? oldSet.timerActive,
    );

    exercises.refresh();
  }

  // ❌ Remove Set
  void removeSetFromExercise(String exerciseId, int setIndex) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    if (eIndex == -1) return;
    if (exercises[eIndex].sets.length <= 1) {
      Get.snackbar(
        'Error',
        'Cannot delete the last set',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    exercises[eIndex].sets.removeAt(setIndex);

    // Re-number sets
    for (int i = 0; i < exercises[eIndex].sets.length; i++) {
      exercises[eIndex].sets[i] = exercises[eIndex].sets[i].copyWith(
        setNumber: i + 1,
      );
    }

    exercises.refresh();
  }

  // ❌ Remove Exercise
  void removeExerciseById(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    filteredExercises.assignAll(exercises);
    exercises.refresh();
  }

  // ✅ Selection helpers
  void selectExerciseByIndex(int index) {
    if (index < 0 || index >= exercises.length) return;
    final exercise = exercises[index];
    if (selectedIndices.contains(index)) return;

    selectedIndices.add(index);
    selectedExercises.add(exercise);
  }

  bool isExerciseSelected(int index) => selectedIndices.contains(index);

  Exercise? getSelectedExerciseByIndex(int selectionIndex) =>
      (selectionIndex >= 0 && selectionIndex < selectedExercises.length)
      ? selectedExercises[selectionIndex]
      : null;
}
