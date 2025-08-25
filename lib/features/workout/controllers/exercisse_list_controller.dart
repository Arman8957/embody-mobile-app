
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

class ExerciseListController extends GetxController {
  // Observables
  final isLoading = false.obs;
  final exercises = <Exercise>[].obs;
  final filteredExercises = <Exercise>[].obs;
  final selectedExercises = <Exercise>[].obs;
  final selectedIndices = <int>[].obs;
  final searchQuery = ''.obs;

  // Dropdown options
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
    // Sample data
    exercises.addAll([
      Exercise(
        id: '1',
        workoutId: '1',
        name: "Push Ups",
        type: "strength",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: [],
      ),
      Exercise(
        id: '2',
        workoutId: '2',
        name: "Running",
        type: "cardio",
        timerActive: false,
        createdAt: DateTime.now(),
        sets: [],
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
        sets: [set],
      ),
    );
    filterExercises();

    Get.snackbar(
      'Success',
      'Exercise "$name" added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ➕ Add Set
  void addSetToExercise(
    String exerciseId, {
    int? weight,
    int? reps,
    int? distanceKm,
    String? duration,
  }) {
    final index = exercises.indexWhere((e) => e.id == exerciseId);
    if (index == -1) {
      Get.snackbar(
        'Error',
        'Exercise not found!',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final set = Set(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      exerciseId: exerciseId,
      setNumber: exercises[index].sets.length + 1,
      timerActive: false,
      weight: weight,
      reps: reps,
      distanceKm: distanceKm ?? 0,
      duration: duration ?? '0',
      createdAt: DateTime.now(),
    );

    exercises[index].sets.add(set);
    exercises.refresh();
    Get.snackbar(
      'Success',
      'Set added to ${exercises[index].name}!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ❌ Remove Exercise
  void removeExercise(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    filterExercises();
    Get.snackbar(
      'Removed',
      'Exercise deleted!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // ✅ Selection
  void selectExerciseByIndex(int index) {
    if (index < 0 || index >= exercises.length) {
      Get.snackbar(
        'Error',
        'Invalid exercise selection',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final exercise = exercises[index];
    if (selectedIndices.contains(index)) {
      Get.snackbar(
        'Already Selected',
        '${exercise.name} already selected',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    selectedIndices.add(index);
    selectedExercises.add(exercise);
    Get.snackbar(
      'Selected',
      '${exercise.name} selected!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  bool isExerciseSelected(int index) => selectedIndices.contains(index);

  bool isExerciseSelectedById(String exerciseId) =>
      selectedExercises.any((e) => e.id == exerciseId);

  Exercise? getSelectedExerciseByIndex(int selectionIndex) =>
      (selectionIndex >= 0 && selectionIndex < selectedExercises.length)
      ? selectedExercises[selectionIndex]
      : null;
}
