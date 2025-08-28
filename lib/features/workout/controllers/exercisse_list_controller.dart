import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class ExerciseListController extends GetxController {
  // Input controllers
  final measurementController = TextEditingController();
  final timeController = TextEditingController();
  final repsController = TextEditingController();
  final nameController = TextEditingController();

  // Set controllers and timer states
  final Map<String, Map<int, Map<String, TextEditingController>>>
  setControllers = {};
  final Map<String, Map<int, RxInt>> timerSeconds = {};
  final Map<String, Map<int, RxBool>> timerRunning = {};
  final Map<String, Map<int, RxString>> timerButtonText = {};
  final Map<String, Map<int, RxBool>> isSetDone = {};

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
  final exerciseMeasurements = ['KM', 'KG',];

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

  // Initialize set controllers and timer state
  void _initSetState(String exerciseId, int setIndex, ExerciseSet set) {
    setControllers.putIfAbsent(exerciseId, () => {})[setIndex] = {
      'setNumber': TextEditingController(text: set.setNumber.toString()),
      'distanceKm': TextEditingController(text: set.distanceKm.toString()),
      'reps': TextEditingController(text: set.reps.toString()),
      'duration': TextEditingController(text: set.duration),
    };
    timerSeconds.putIfAbsent(exerciseId, () => {})[setIndex] = 0.obs;
    timerRunning.putIfAbsent(exerciseId, () => {})[setIndex] = false.obs;
    timerButtonText.putIfAbsent(exerciseId, () => {})[setIndex] =
        'Start Now'.obs;
    isSetDone.putIfAbsent(exerciseId, () => {})[setIndex] = false.obs;
  }

  // Get set controllers
  TextEditingController _getController(
    String exerciseId,
    int setIndex,
    String field,
  ) {
    return setControllers[exerciseId]?[setIndex]?[field] ??
        TextEditingController();
  }

  TextEditingController getSetNumberController(
    String exerciseId,
    int setIndex,
  ) => _getController(exerciseId, setIndex, 'setNumber');
  TextEditingController getDistanceController(
    String exerciseId,
    int setIndex,
  ) => _getController(exerciseId, setIndex, 'distanceKm');
  TextEditingController getRepsController(String exerciseId, int setIndex) =>
      _getController(exerciseId, setIndex, 'reps');
  TextEditingController getDurationController(
    String exerciseId,
    int setIndex,
  ) => _getController(exerciseId, setIndex, 'duration');

  // Get timer button text
  String getTimerButtonText(String exerciseId, int setIndex) =>
      timerButtonText[exerciseId]?[setIndex]?.value ?? 'Start Now';

  // Start or stop timer
  void startTimer(String exerciseId, int setIndex, BuildContext context) {
    if (!timerSeconds.containsKey(exerciseId) ||
        !timerSeconds[exerciseId]!.containsKey(setIndex)) {
      Get.snackbar(
        'Error',
        'Timer not initialized',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final durationController = getDurationController(exerciseId, setIndex);
    final seconds = int.tryParse(durationController.text) ?? 0;

    if (seconds <= 0) {
      Get.snackbar(
        'Error',
        'Enter a valid time in seconds',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final isRunning = timerRunning[exerciseId]![setIndex]!.value;
    timerRunning[exerciseId]![setIndex]!.value = !isRunning;
    timerButtonText[exerciseId]![setIndex]!.value = isRunning
        ? 'Start Now'
        : 'Stop';
    isSetDone[exerciseId]![setIndex]!.value = false;

    if (isRunning) {
      _saveSetData(exerciseId, setIndex);
    } else {
      timerSeconds[exerciseId]![setIndex]!.value = seconds;
      _runTimer(exerciseId, setIndex);
    }
  }

  // Run timer countdown
  void _runTimer(String exerciseId, int setIndex) async {
    while (timerSeconds[exerciseId]![setIndex]!.value > 0 &&
        timerRunning[exerciseId]![setIndex]!.value) {
      await Future.delayed(const Duration(seconds: 1));
      if (timerRunning[exerciseId]![setIndex]!.value) {
        timerSeconds[exerciseId]![setIndex]!.value--;
        update();
      }
    }

    if (timerSeconds[exerciseId]![setIndex]!.value <= 0 &&
        timerRunning[exerciseId]![setIndex]!.value) {
      timerRunning[exerciseId]![setIndex]!.value = false;
      timerButtonText[exerciseId]![setIndex]!.value = 'Start Now';
      isSetDone[exerciseId]![setIndex]!.value = true;
      final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
      if (eIndex != -1 && setIndex < exercises[eIndex].sets.length) {
        exercises[eIndex].sets[setIndex] = exercises[eIndex].sets[setIndex]
            .copyWith(timerActive: true);
      }
      _saveSetData(exerciseId, setIndex);
      Get.snackbar(
        'Timer Completed',
        'Set ${setIndex + 1} timer finished!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Save set data
  void _saveSetData(String exerciseId, int setIndex) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    if (eIndex == -1 || setIndex >= exercises[eIndex].sets.length) return;

    final currentSet = exercises[eIndex].sets[setIndex];
    final durationValue = getDurationController(exerciseId, setIndex).text;
    final setNumber =
        int.tryParse(getSetNumberController(exerciseId, setIndex).text) ??
        (setIndex + 1);
    final distanceKm =
        int.tryParse(getDistanceController(exerciseId, setIndex).text) ??
        currentSet.distanceKm;
    final reps =
        int.tryParse(getRepsController(exerciseId, setIndex).text) ??
        currentSet.reps;

    if (setNumber <= 0) {
      getSetNumberController(exerciseId, setIndex).text = (setIndex + 1)
          .toString();
    }
    updateSet(
      exerciseId,
      setIndex,
      setNumber: setNumber <= 0 ? setIndex + 1 : setNumber,
      distanceKm: distanceKm,
      reps: reps,
      duration: durationValue.isEmpty ? currentSet.duration : durationValue,
      timerActive: currentSet.timerActive,
    );
  }

  // Save all sets for an exercise
  void saveExerciseSets(String exerciseId, BuildContext context) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    if (eIndex == -1) {
      Get.snackbar(
        'Error',
        'Exercise not found',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final exercise = exercises[eIndex];
    for (var setIndex = 0; setIndex < exercise.sets.length; setIndex++) {
      final currentSet = exercise.sets[setIndex];
      final durationValue = getDurationController(exerciseId, setIndex).text;
      final setNumber =
          int.tryParse(getSetNumberController(exerciseId, setIndex).text) ??
          (setIndex + 1);
      final distanceKm =
          int.tryParse(getDistanceController(exerciseId, setIndex).text) ??
          currentSet.distanceKm;
      final reps =
          int.tryParse(getRepsController(exerciseId, setIndex).text) ??
          currentSet.reps;

      if (setNumber <= 0) {
        getSetNumberController(exerciseId, setIndex).text = (setIndex + 1)
            .toString();
      }
      updateSet(
        exerciseId,
        setIndex,
        setNumber: setNumber <= 0 ? setIndex + 1 : setNumber,
        distanceKm: distanceKm,
        reps: reps,
        duration: durationValue.isEmpty ? currentSet.duration : durationValue,
        timerActive: currentSet.timerActive,
      );
    }

    Get.snackbar(
      'Success',
      'All values for ${exercise.name} saved!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.primaryBackground,
      colorText: AppColors.textPrimary,
    );
    showWorkoutSummary(exercise, context);
  }

  // Dispose set controllers and timer state
  void _disposeSetState(String exerciseId, int setIndex) {
    setControllers[exerciseId]?[setIndex]?.forEach(
      (_, controller) => controller.dispose(),
    );
    setControllers[exerciseId]?.remove(setIndex);
    timerSeconds[exerciseId]?.remove(setIndex);
    timerRunning[exerciseId]?.remove(setIndex);
    timerButtonText[exerciseId]?.remove(setIndex);
    isSetDone[exerciseId]?.remove(setIndex);
  }

  // Show workout summary
  void showWorkoutSummary(Exercise exercise, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardsColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.buttoncolor),
        ),
        title: Text(
          '${exercise.name} Summary',
          style: getTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: exercise.sets
                .map(
                  (set) => Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBackground,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Set ${set.setNumber}',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${set.distanceKm} KM',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${set.reps} Reps',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Time: ${set.duration}',
                          style: getTextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Icon(
                          set.timerActive ? Icons.timer : Icons.timer_off,
                          color: AppColors.textSecondary,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ),
          ),
        ],
      ),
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
  void addExercise({
    required String name,
    required String type,
    int? distanceKm,
    int? reps,
    String? duration,
    required String unit,
  }) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final set = ExerciseSet(
      id: '${id}_set',
      exerciseId: id,
      setNumber: 1,
      timerActive: false,
      weight: 0,
      reps: reps ?? 0,
      distanceKm: distanceKm ?? 0,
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
        sets: [set].obs,
      ),
    );
    _initSetState(id, 0, set);
    filteredExercises.assignAll(exercises);
    Get.snackbar(
      'Success',
      'Exercise "$name" added!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Add set
  void addSetToExercise(String exerciseId) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    if (eIndex == -1) return;

    final exercise = exercises[eIndex];
    final newSet = ExerciseSet(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      exerciseId: exerciseId,
      setNumber: exercise.sets.length + 1,
      weight: 0,
      reps: 0,
      distanceKm: 0,
      duration: '0',
      timerActive: false,
      createdAt: DateTime.now(),
    );

    exercise.sets.add(newSet);
    _initSetState(exerciseId, exercise.sets.length - 1, newSet);
    exercises[eIndex] = exercise;
    exercises.refresh();

    measurementController.clear();
    repsController.clear();
    timeController.clear();
  }

  // Update set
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
    if (eIndex == -1 ||
        setIndex < 0 ||
        setIndex >= exercises[eIndex].sets.length) {
      return;
    }

    final oldSet = exercises[eIndex].sets[setIndex];
    final updatedSet = oldSet.copyWith(
      setNumber: setNumber != null && setNumber > 0
          ? setNumber
          : oldSet.setNumber,
      weight: weight ?? oldSet.weight,
      reps: reps ?? oldSet.reps,
      distanceKm: distanceKm ?? oldSet.distanceKm,
      duration: duration ?? oldSet.duration,
      timerActive: timerActive ?? oldSet.timerActive,
    );

    exercises[eIndex].sets[setIndex] = updatedSet;
    setControllers[exerciseId]?[setIndex]?['setNumber']?.text = updatedSet
        .setNumber
        .toString();
    setControllers[exerciseId]?[setIndex]?['distanceKm']?.text = updatedSet
        .distanceKm
        .toString();
    setControllers[exerciseId]?[setIndex]?['reps']?.text = updatedSet.reps
        .toString();
    setControllers[exerciseId]?[setIndex]?['duration']?.text =
        updatedSet.duration;
    exercises.refresh();
  }

  // Remove set
  void removeSetFromExercise(String exerciseId, int setIndex) {
    final eIndex = exercises.indexWhere((e) => e.id == exerciseId);
    
    exercises[eIndex].sets.removeAt(setIndex);
    _disposeSetState(exerciseId, setIndex);

    for (var i = 0; i < exercises[eIndex].sets.length; i++) {
      exercises[eIndex].sets[i] = exercises[eIndex].sets[i].copyWith(
        setNumber: i + 1,
      );
      setControllers[exerciseId]?[i]?['setNumber']?.text = (i + 1).toString();
    }
    exercises.refresh();
  }

  // Remove exercise
  void removeExerciseById(String exerciseId) {
    exercises.removeWhere((e) => e.id == exerciseId);
    setControllers[exerciseId]?.forEach(
      (_, controllers) =>
          controllers.forEach((_, controller) => controller.dispose()),
    );
    setControllers.remove(exerciseId);
    timerSeconds.remove(exerciseId);
    timerRunning.remove(exerciseId);
    timerButtonText.remove(exerciseId);
    isSetDone.remove(exerciseId);
    filteredExercises.assignAll(exercises);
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
    setControllers.forEach(
      (_, setMap) => setMap.forEach(
        (_, controllers) =>
            controllers.forEach((_, controller) => controller.dispose()),
      ),
    );
    setControllers.clear();
    timerSeconds.clear();
    timerRunning.clear();
    timerButtonText.clear();
    isSetDone.clear();
    measurementController.dispose();
    timeController.dispose();
    repsController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
