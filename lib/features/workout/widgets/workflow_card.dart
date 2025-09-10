// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';

import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

// ignore: must_be_immutable
class WorkflowCard extends StatelessWidget {
  final int index;
  final CreateWorkflowController exerciseController = Get.put(CreateWorkflowController());
  final ExerciseListController workflowController = Get.put(ExerciseListController());

  WorkflowCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardsColor,
        border: Border.all(color: AppColors.buttoncolor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Obx(() {
          final exercise = workflowController.getSelectedExerciseByIndex(index);
          if (exercise == null) return const SizedBox();

          return Column(
            children: [
              _buildHeader(exercise),
              for (var i = 0; i < exercise.sets.length; i++)
                Column(
                  children: [
                    _buildSetRow(exercise.sets[i], i, context, exercise),
                    _buildTimerButton(exercise.id, i, context),
                  ],
                ),
              _buildAddSetButton(exercise.id),
              _buildDoneButton(exercise, context),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHeader(Exercise exercise) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            exercise.name,
            style: getTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const Icon(Icons.more_horiz, size: 32, color: AppColors.textPrimary),
        ],
      ),
    );
  }

  Widget _buildSetRow(
    ExerciseSet set,
    int setIndex,
    BuildContext context,
    Exercise exercise,
  ) {
    return Slidable(
      key: ValueKey(set.id),
      endActionPane: ActionPane(
        extentRatio: 0.3,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            borderRadius: BorderRadius.circular(8),
            onPressed: (context) {
              exerciseController.removeSetFromExercise(exercise.id, setIndex);
            },
            backgroundColor: Colors.red,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: exerciseController.isSetDone[exercise.id]?[setIndex]?.value == true
              ? AppColors.greencontainer
              : AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEditableBox(
                "SET",
                exerciseController.getSetNumberController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed <= 0) {
                    Get.snackbar('Error', 'Set number must be a positive integer', snackPosition: SnackPosition.BOTTOM);
                    exerciseController.getSetNumberController(exercise.id, setIndex).text = (setIndex + 1).toString();
                    return;
                  }
                  exerciseController.updateSet(
                    exercise.id,
                    setIndex,
                    setNumber: parsed,
                  );
                },
                context,
              ),
              _buildEditableBox(
                "KM",
                exerciseController.getDistanceController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    Get.snackbar('Error', 'Distance must be a non-negative integer', snackPosition: SnackPosition.BOTTOM);
                    exerciseController.getDistanceController(exercise.id, setIndex).text = set.distanceKm.toString();
                    return;
                  }
                  exerciseController.updateSet(
                    exercise.id,
                    setIndex,
                    distanceKm: parsed,
                  );
                },
                context,
              ),
            _buildEditableBox(
  "KG",
  exerciseController.getWeightController(exercise.id, setIndex),
  (val) {
    final parsed = int.tryParse(val);
    if (parsed == null || parsed < 0) {
      Get.snackbar('Error', 'Weight must be an int value',
          snackPosition: SnackPosition.BOTTOM);
      exerciseController.getWeightController(exercise.id, setIndex).text =
          set.weight.toString();
      return;
    }
    exerciseController.updateSet(
      exercise.id,
      setIndex,
      weight: parsed,
    );
  },
  context,
),

              _buildEditableBox(
                "Reps",
                exerciseController.getRepsController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    Get.snackbar('Error', 'Reps must be a non-negative integer', snackPosition: SnackPosition.BOTTOM);
                    exerciseController.getRepsController(exercise.id, setIndex).text = set.reps.toString();
                    return;
                  }
                  exerciseController.updateSet(
                    exercise.id,
                    setIndex,
                    reps: parsed,
                  );
                },
                context,
              ),
              _buildEditableBox(
                "Time",
                exerciseController.getDurationController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    Get.snackbar('Error', 'Time must be a non-negative integer', snackPosition: SnackPosition.BOTTOM);
                    exerciseController.getDurationController(exercise.id, setIndex).text = set.duration;
                    return;
                  }
                  exerciseController.updateSet(
                    exercise.id,
                    setIndex,
                    duration: val,
                  );
                },
                context,
                isTimeField: true,
              ),
              Column(
                children: [
                  SvgPicture.asset(
                    'assets/icons/right.svg',
                    width: 17,
                    height: 12,
                  ),
                  Checkbox(
                    activeColor: AppColors.greenbutton,
                    value: set.timerActive,
                    onChanged: (_) {
                      // Checkbox only changes via timer completion
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditableBox(
    String label,
    TextEditingController controller,
    Function(String) onChanged,
    BuildContext context, {
    bool isTimeField = false,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: getTextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          alignment: Alignment.center,
          width: 50,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            textAlign: TextAlign.center,
            style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            keyboardType: TextInputType.number,
            onSubmitted: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildAddSetButton(String exerciseId) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          exerciseController.addSetToExercise(exerciseId);
        },
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  "Add Set",
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimerButton(String exerciseId, int setIndex, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Obx(() {
        final timerText = exerciseController.getTimerButtonText(exerciseId, setIndex);
        final seconds = exerciseController.timerSeconds[exerciseId]?[setIndex]?.value ?? 0;
        final displayText = exerciseController.timerRunning[exerciseId]?[setIndex]?.value == true ? '$seconds' : timerText;
        return InkWell(
          onTap: () {
            exerciseController.startTimer(exerciseId, setIndex, context);
          },
          child: Container(
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.timer, size: 18, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Text(
                    displayText,
                    style: getTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );      },
      ),
    );
  }

  Widget _buildDoneButton(Exercise exercise, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          exerciseController.saveExerciseSets(exercise.id, context);
         
        },
        child: Container(
          height: 32,
          decoration: BoxDecoration(
            color: exerciseController.isSetDone[exercise.id]?.values.any((done) => done.value) == true
                ? AppColors.greencontainer
                : AppColors.primaryBackground,
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  "Done",
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: exerciseController.isSetDone[exercise.id]?.values.any((done) => done.value) == true
                        ? AppColors.greenbutton
                        : AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}