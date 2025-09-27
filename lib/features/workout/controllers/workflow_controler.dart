

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

class CreateWorkflowController extends GetxController {
  // Use the existing ExerciseListController (don't create a new one here)
  final ExerciseListController exerciseList = Get.put(ExerciseListController());

  final timeController = TextEditingController();

  /// Controllers per exerciseId -> setIndex -> fieldName
  final Map<String, Map<int, Map<String, TextEditingController>>> setControllers = {};

  /// Timers & flags: exerciseId -> setIndex -> Rx
  final Map<String, Map<int, RxInt>> timerSeconds = {};
  final Map<String, Map<int, RxBool>> timerRunning = {};
  final Map<String, Map<int, RxString>> timerButtonText = {};
  final Map<String, Map<int, RxBool>> isSetDone = {};

  // ------------------------
  // ENSURE HELPERS (always store & return the same instance)
  // ------------------------
  Map<int, Map<String, TextEditingController>> _bagForExercise(String exId) =>
      setControllers.putIfAbsent(exId, () => {});

  Map<int, RxInt> _secBag(String exId) => timerSeconds.putIfAbsent(exId, () => {});
  Map<int, RxBool> _runBag(String exId) => timerRunning.putIfAbsent(exId, () => {});
  Map<int, RxString> _btnBag(String exId) => timerButtonText.putIfAbsent(exId, () => {});
  Map<int, RxBool> _doneBag(String exId) => isSetDone.putIfAbsent(exId, () => {});

  RxInt ensureTimerSeconds(String exId, int idx, {int initial = 0}) =>
      _secBag(exId).putIfAbsent(idx, () => RxInt(initial));

  RxBool ensureTimerRunning(String exId, int idx, {bool initial = false}) =>
      _runBag(exId).putIfAbsent(idx, () => RxBool(initial));

  RxString ensureTimerLabel(String exId, int idx, {String initial = 'Start Now'}) =>
      _btnBag(exId).putIfAbsent(idx, () => RxString(initial));

  RxBool ensureSetDone(String exId, int idx, {bool initial = false}) =>
      _doneBag(exId).putIfAbsent(idx, () => RxBool(initial));

  TextEditingController _ensureFieldCtrl(
    String exId,
    int idx,
    String field, {
    String? initial,
  }) {
    final setMap = _bagForExercise(exId);
    final fieldMap = setMap.putIfAbsent(idx, () => {});
    return fieldMap.putIfAbsent(field, () => TextEditingController(text: initial ?? ''));
  }

  // ------------------------
  // INIT/HYDRATE
  // ------------------------
  void _initSetState(String exerciseId, int setIndex, ExerciseSet set) {
    _ensureFieldCtrl(exerciseId, setIndex, 'setNumber', initial: set.setNumber.toString());
    _ensureFieldCtrl(exerciseId, setIndex, 'distanceKm', initial: set.distanceKm.toString());
    _ensureFieldCtrl(exerciseId, setIndex, 'reps', initial: set.reps.toString());
    _ensureFieldCtrl(exerciseId, setIndex, 'weight', initial: set.weight.toString());
    _ensureFieldCtrl(exerciseId, setIndex, 'duration', initial: set.duration);

    ensureTimerSeconds(exerciseId, setIndex, initial: 0);
    ensureTimerRunning(exerciseId, setIndex, initial: false);
    ensureTimerLabel(exerciseId, setIndex, initial: 'Start Now');
    ensureSetDone(exerciseId, setIndex, initial: set.timerActive == true);
  }

  /// Public: call this immediately after you do
  /// exerciseList.selectedExercises.assignAll(prefilledExercises)
  void hydrateFromExercises(List<Exercise> exercises) {
    // Clear old state for these exercise IDs to avoid leaks/stale values
    clearControllersForExercises(exercises.map((e) => e.id));

    for (final ex in exercises) {
      for (var i = 0; i < ex.sets.length; i++) {
        _initSetState(ex.id, i, ex.sets[i]);
      }
    }
  }

  /// Clear state for a set of exercise IDs
  void clearControllersForExercises(Iterable<String> exerciseIds) {
    for (final exId in exerciseIds) {
      setControllers.remove(exId)?.forEach((_, m) => m.forEach((_, c) => c.dispose()));
      timerSeconds.remove(exId);
      timerRunning.remove(exId);
      timerButtonText.remove(exId);
      isSetDone.remove(exId);
    }
  }

  // ------------------------
  // Accessors for fields
  // ------------------------
  TextEditingController getSetNumberController(String exerciseId, int setIndex) {
    final s = _getSet(exerciseId, setIndex);
    return _ensureFieldCtrl(exerciseId, setIndex, 'setNumber',
        initial: (s?.setNumber ?? (setIndex + 1)).toString());
  }

  TextEditingController getDistanceController(String exerciseId, int setIndex) {
    final s = _getSet(exerciseId, setIndex);
    debugPrint("Distance controller for $exerciseId set $setIndex: ${s?.distanceKm}");
    return _ensureFieldCtrl(exerciseId, setIndex, 'distanceKm',
        initial: (s?.distanceKm ?? 0).toString());
  }

  TextEditingController getWeightController(String exerciseId, int setIndex) {
    final s = _getSet(exerciseId, setIndex);
    return _ensureFieldCtrl(exerciseId, setIndex, 'weight',
        initial: (s?.weight ?? 0).toString());
  }

  TextEditingController getRepsController(String exerciseId, int setIndex) {
    final s = _getSet(exerciseId, setIndex);
    return _ensureFieldCtrl(exerciseId, setIndex, 'reps',
        initial: (s?.reps ?? 0).toString());
  }

  TextEditingController getDurationController(String exerciseId, int setIndex) {
    final s = _getSet(exerciseId, setIndex);
    return _ensureFieldCtrl(exerciseId, setIndex, 'duration',
        initial: s?.duration ?? '0');
  }

  // ------------------------
  // Timer API
  // ------------------------
  String getTimerButtonText(String exerciseId, int setIndex) =>
      ensureTimerLabel(exerciseId, setIndex).value;

  void startTimer(String exerciseId, int setIndex, BuildContext context) {
    // Ensure Rx exist before using them
    final rxSec = ensureTimerSeconds(exerciseId, setIndex);
    final rxRun = ensureTimerRunning(exerciseId, setIndex);
    final rxLabel = ensureTimerLabel(exerciseId, setIndex);
    ensureSetDone(exerciseId, setIndex);

    final secondsInput = int.tryParse(getDurationController(exerciseId, setIndex).text) ?? 0;
    if (secondsInput <= 0) {
      _showError('Enter a valid time in seconds');
      return;
    }

    final isRunning = rxRun.value;
    rxRun.value = !isRunning;
    rxLabel.value = isRunning ? 'Start Now' : 'Stop';
    isSetDone[exerciseId]![setIndex]!.value = false;

    if (isRunning) {
      _updateSetData(exerciseId, setIndex);
    } else {
      rxSec.value = secondsInput * 60; // minutes -> seconds
      _runTimer(exerciseId, setIndex);
    }
  }

  void _runTimer(String exerciseId, int setIndex) async {
    final rxSec = ensureTimerSeconds(exerciseId, setIndex);
    final rxRun = ensureTimerRunning(exerciseId, setIndex);
    final rxLabel = ensureTimerLabel(exerciseId, setIndex);
    ensureSetDone(exerciseId, setIndex);

    while (rxSec.value > 0 && rxRun.value) {
      await Future.delayed(const Duration(seconds: 1));
      if (rxRun.value) {
        rxSec.value--;
        update();
      }
    }

    if (rxSec.value <= 0 && rxRun.value) {
      rxRun.value = false;
      rxLabel.value = 'Start Now';
      isSetDone[exerciseId]![setIndex]!.value = true;

      // Mark the set's timer as active in the model
      final ex = _getExercise(exerciseId);
      if (ex != null && setIndex < ex.sets.length) {
        ex.sets[setIndex] = ex.sets[setIndex].copyWith(timerActive: true);
      }

      _updateSetData(exerciseId, setIndex);
      Get.snackbar(
        'Timer Completed',
        'Set ${setIndex + 1} timer finished!',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ------------------------
  // Model Update
  // ------------------------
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
    final weight =
        int.tryParse(getWeightController(exerciseId, setIndex).text) ??
            currentSet.weight;

    // Validation & corrections reflected back into controllers
    if (setNumber <= 0) {
      getSetNumberController(exerciseId, setIndex).text = (setIndex + 1).toString();
      _showError('Set number must be a positive integer');
    }
    if (reps < 1) {
      getRepsController(exerciseId, setIndex).text = '1';
      _showError('Reps must be at least 1');
    }
    if (weight < 0) {
      getWeightController(exerciseId, setIndex).text = currentSet.weight.toString();
    }

    updateSet(
      exerciseId,
      setIndex,
      setNumber: setNumber <= 0 ? setIndex + 1 : setNumber,
      distanceKm: distanceKm,
      weight: weight < 0 ? 0 : weight,
      reps: reps < 1 ? 1 : reps,
      duration: duration,
      timerActive: currentSet.timerActive,
    );
  }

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
    exerciseList.selectedExercises.refresh();
    timeController.clear();
  }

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

    exercise.sets[setIndex] = updatedSet;

    // reflect back to controllers
    _ensureFieldCtrl(exerciseId, setIndex, 'setNumber').text = updatedSet.setNumber.toString();
    _ensureFieldCtrl(exerciseId, setIndex, 'distanceKm').text = updatedSet.distanceKm.toString();
    _ensureFieldCtrl(exerciseId, setIndex, 'reps').text = updatedSet.reps.toString();
    _ensureFieldCtrl(exerciseId, setIndex, 'duration').text = updatedSet.duration;
    _ensureFieldCtrl(exerciseId, setIndex, 'weight').text = updatedSet.weight.toString();

    exerciseList.selectedExercises.refresh();
  }

  void removeSetFromExercise(String exerciseId, int setIndex) {
    final exercise = _getExercise(exerciseId);
    if (exercise == null) return;

    if (setIndex < 0 || setIndex >= exercise.sets.length) return;

    exercise.sets.removeAt(setIndex);
    _disposeSetState(exerciseId, setIndex);

    // re-number sets and sync controllers
    for (var i = 0; i < exercise.sets.length; i++) {
      exercise.sets[i] = exercise.sets[i].copyWith(setNumber: i + 1);
      _ensureFieldCtrl(exerciseId, i, 'setNumber').text = (i + 1).toString();
    }
    exerciseList.selectedExercises.refresh();
  }

  void _disposeSetState(String exerciseId, int setIndex) {
    setControllers[exerciseId]?[setIndex]?.forEach((_, c) => c.dispose());
    setControllers[exerciseId]?.remove(setIndex);
    timerSeconds[exerciseId]?.remove(setIndex);
    timerRunning[exerciseId]?.remove(setIndex);
    timerButtonText[exerciseId]?.remove(setIndex);
    isSetDone[exerciseId]?.remove(setIndex);
  }

  void disposeExerciseSets(String exerciseId) {
    setControllers.remove(exerciseId)?.forEach((_, m) => m.forEach((_, c) => c.dispose()));
    timerSeconds.remove(exerciseId);
    timerRunning.remove(exerciseId);
    timerButtonText.remove(exerciseId);
    isSetDone.remove(exerciseId);
  }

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
            children: exercise.sets.map((set) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [Text('Set ${set.setNumber}', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary))]),
                    const SizedBox(height: 4),
                    Row(children: [Text('${set.distanceKm} KM', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary))]),
                    const SizedBox(height: 4),
                    Row(children: [Text('${set.weight} Kg', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary))]),
                    const SizedBox(height: 4),
                    Row(children: [Text('${set.reps} Reps', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary))]),
                    const SizedBox(height: 4),
                    Row(children: [Text('Time: ${set.duration}', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary))]),
                    const SizedBox(height: 4),
                    Icon(set.timerActive ? Icons.timer : Icons.timer_off, color: AppColors.textSecondary, size: 18),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textColor)),
          ),
        ],
      ),
    );
  }

  // ------------------------
  // Helpers
  // ------------------------
  Exercise? _getExercise(String exerciseId) {
    final idx = exerciseList.selectedExercises.indexWhere((e) => e.id == exerciseId);
    return idx != -1 ? exerciseList.selectedExercises[idx] : null;
  }

  ExerciseSet? _getSet(String exerciseId, int setIndex) {
    final ex = _getExercise(exerciseId);
    if (ex == null || setIndex < 0 || setIndex >= ex.sets.length) return null;
    return ex.sets[setIndex];
  }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    setControllers.forEach((_, setMap) {
      setMap.forEach((_, controllers) {
        controllers.forEach((_, controller) => controller.dispose());
      });
    });
    setControllers.clear();
    timerSeconds.clear();
    timerRunning.clear();
    timerButtonText.clear();
    isSetDone.clear();
    timeController.dispose();
    super.onClose();
  }
}
