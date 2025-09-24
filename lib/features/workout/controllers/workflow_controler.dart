import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class CreateWorkflowController extends GetxController {
  final exerciseController = Get.put(ExerciseListController());
  final timeController = TextEditingController();

  // Set and timer states
  final setControllers =
      <String, Map<int, Map<String, TextEditingController>>>{};
  final timerSeconds = <String, Map<int, RxInt>>{};
  final timerRunning = <String, Map<int, RxBool>>{};
  final timerButtonText = <String, Map<int, RxString>>{};
  final isSetDone = <String, Map<int, RxBool>>{};

  // Initialize set and timer state
  void _initSetState(String exerciseId, int setIndex, ExerciseSet set) {
    setControllers
        .putIfAbsent(exerciseId, () => {})
        .putIfAbsent(
          setIndex,
          () => {
            'setNumber': TextEditingController(text: set.setNumber.toString()),
            'distanceKm': TextEditingController(
              text: set.distanceKm.toString(),
            ),
            'reps': TextEditingController(text: set.reps.toString()),
            'weight': TextEditingController(
              text: set.weight.toString(),
            ), // ✅ Add this
            'duration': TextEditingController(text: set.duration),
          },
        );
    timerSeconds.putIfAbsent(exerciseId, () => {})[setIndex] = 0.obs;
    timerRunning.putIfAbsent(exerciseId, () => {})[setIndex] = false.obs;
    timerButtonText.putIfAbsent(exerciseId, () => {})[setIndex] =
        'Start Now'.obs;
    isSetDone.putIfAbsent(exerciseId, () => {})[setIndex] = false.obs;
  }

  // Get set controller
  TextEditingController _getController(
    String exerciseId,
    int setIndex,
    String field,
  ) => setControllers[exerciseId]?[setIndex]?[field] ?? TextEditingController();

  TextEditingController getSetNumberController(
    String exerciseId,
    int setIndex,
  ) => _getController(exerciseId, setIndex, 'setNumber');
  TextEditingController getDistanceController(
    String exerciseId,
    int setIndex,
  ) => _getController(exerciseId, setIndex, 'distanceKm');
  TextEditingController getWeightController(String exerciseId, int setIndex) =>
      _getController(exerciseId, setIndex, 'weight');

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
      _showError('Timer not initialized');
      return;
    }

    final seconds =
        int.tryParse(getDurationController(exerciseId, setIndex).text) ?? 0;
    if (seconds <= 0) {
      _showError('Enter a valid time in seconds');
      return;
    }

    final isRunning = timerRunning[exerciseId]![setIndex]!.value;
    timerRunning[exerciseId]![setIndex]!.value = !isRunning;
    timerButtonText[exerciseId]![setIndex]!.value = isRunning
        ? 'Start Now'
        : 'Stop';
    isSetDone[exerciseId]![setIndex]!.value = false;

    if (isRunning) {
      _updateSetData(exerciseId, setIndex);
    } else {
      timerSeconds[exerciseId]![setIndex]!.value = seconds*60;/////dsyadgaygdyaysdgayda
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

      final eIndex = exerciseController.exercises.indexWhere(
        (e) => e.id == exerciseId,
      );
      if (eIndex != -1 &&
          setIndex < exerciseController.exercises[eIndex].sets.length) {
        exerciseController.exercises[eIndex].sets[setIndex] = exerciseController
            .exercises[eIndex]
            .sets[setIndex]
            .copyWith(timerActive: true);
      }

      _updateSetData(exerciseId, setIndex);
      Get.snackbar(
        'Timer Completed',
        'Set ${setIndex + 1} timer finished!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Update set data with validation
void _updateSetData(String exerciseId, int setIndex) {
  final exercise = _getExercise(exerciseId);
  if (exercise == null || setIndex >= exercise.sets.length) return;

  final currentSet = exercise.sets[setIndex];
  final setNumber =
      int.tryParse(getSetNumberController(exerciseId, setIndex).text) ??
      (setIndex + 1);
  final distanceKm =
      int.tryParse(getDistanceController(exerciseId, setIndex).text) ??
      currentSet.distanceKm;
  final reps =
      int.tryParse(getRepsController(exerciseId, setIndex).text) ??
      currentSet.reps;
  final duration = getDurationController(exerciseId, setIndex).text.isEmpty
      ? currentSet.duration
      : getDurationController(exerciseId, setIndex).text;

  if (setNumber <= 0) {
    getSetNumberController(exerciseId, setIndex).text = (setIndex + 1)
        .toString();
    _showError('Set number must be a positive integer');
  }
  
  // Fix: Change this condition to match the logic below
  if (reps < 1) {
    getRepsController(exerciseId, setIndex).text = '1';
    _showError('Reps must be at least 1');
  }
  
  final weight =
      int.tryParse(getWeightController(exerciseId, setIndex).text) ??
      currentSet.weight;

  if (weight < 0) {
    getWeightController(exerciseId, setIndex).text = currentSet.weight
        .toString();
  }
  
  updateSet(
    exerciseId,
    setIndex,
    setNumber: setNumber <= 0 ? setIndex + 1 : setNumber,
    distanceKm: distanceKm,
    weight: weight < 0 ? 0 : weight,
    reps: reps < 1 ? 1 : reps, // Fix: Change to match validation above
    duration: duration,
    timerActive: currentSet.timerActive,
  );
}

  // Save all sets for an exercise
  void saveExerciseSets(String exerciseId, BuildContext context) {
    final exercise = _getExercise(exerciseId);
    if (exercise == null) {
      _showError('Exercise not found');
      return;
    }

    for (var setIndex = 0; setIndex < exercise.sets.length; setIndex++) {
      _updateSetData(exerciseId, setIndex);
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

  // Add set to exercise
  void addSetToExercise(String exerciseId) {
    final exercise = _getExercise(exerciseId);
    if (exercise == null) return;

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
    exerciseController.exercises.refresh();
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
    final exercise = _getExercise(exerciseId);
    if (exercise == null || setIndex < 0 || setIndex >= exercise.sets.length) {
      return;
    }

    final oldSet = exercise.sets[setIndex];
    final updatedSet = oldSet.copyWith(
      setNumber: setNumber ?? oldSet.setNumber,
      weight: weight ?? oldSet.weight,
      reps: reps ?? oldSet.reps,
      distanceKm: distanceKm ?? oldSet.distanceKm,
      duration: duration ?? oldSet.duration,
      timerActive: timerActive ?? oldSet.timerActive,
    );

    exerciseController
            .exercises[exerciseController.exercises.indexOf(exercise)]
            .sets[setIndex] =
        updatedSet;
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
    setControllers[exerciseId]?[setIndex]?['weight']?.text = updatedSet.weight
        .toString();
    exerciseController.exercises.refresh();
  }

  // Remove set from exercise
  void removeSetFromExercise(String exerciseId, int setIndex) {
    final exercise = _getExercise(exerciseId);
    if (exercise == null) return;

    exercise.sets.removeAt(setIndex);
    _disposeSetState(exerciseId, setIndex);

    for (var i = 0; i < exercise.sets.length; i++) {
      exercise.sets[i] = exercise.sets[i].copyWith(setNumber: i + 1);
      setControllers[exerciseId]?[i]?['setNumber']?.text = (i + 1).toString();
    }
    exerciseController.exercises.refresh();
  }

  // Dispose set-specific resources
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

  // Dispose all sets for an exercise
  void disposeExerciseSets(String exerciseId) {
    if (setControllers.containsKey(exerciseId)) {
      setControllers[exerciseId]?.forEach((setIndex, controllers) {
        controllers.forEach((_, controller) => controller.dispose());
      });
      setControllers.remove(exerciseId);
      timerSeconds.remove(exerciseId);
      timerRunning.remove(exerciseId);
      timerButtonText.remove(exerciseId);
      isSetDone.remove(exerciseId);
    }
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Set ${set.setNumber}',
                              style: getTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              '${set.distanceKm} KM',
                              style: getTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),

                        Row(
                          children: [
                            Text(
                              '${set.weight.toString()} Kg',
                              style: getTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              '${set.reps} Reps',
                              style: getTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Time: ${set.duration}',
                              style: getTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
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

  // Helper: Get exercise by ID
  Exercise? _getExercise(String exerciseId) {
    final eIndex = exerciseController.exercises.indexWhere(
      (e) => e.id == exerciseId,
    );
    return eIndex != -1 ? exerciseController.exercises[eIndex] : null;
  }

  // Helper: Show error snackbar
  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  // Dispose resources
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
    timeController.dispose();
    super.onClose();
  }
}
