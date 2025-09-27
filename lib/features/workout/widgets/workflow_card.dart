
//Latest
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';

import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

/// Fully fixed WorkflowCard (design version) with safe timer Rx init
class WorkflowCard extends StatelessWidget {
  final int index;

  WorkflowCard({super.key, required this.index});

  // Use existing controllers
  final CreateWorkflowController exerciseController = Get.find<CreateWorkflowController>();
  final ExerciseListController workflowController = Get.find<ExerciseListController>();

  @override
  Widget build(BuildContext context) {
    // ⬇️ SINGLE Obx that actually reads Rx values so it’s valid
    return Obx(() {
      // Establish dependency on the RxList of selected exercises
      final list = workflowController.selectedExercises; // RxList
      if (index < 0 || index >= list.length) return const SizedBox.shrink();
      final exercise = list[index]; // Exercise with RxList<ExerciseSet> sets

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardsColor,
          border: Border.all(color: AppColors.buttoncolor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              _buildHeader(exercise),

              // Build each set; reading exercise.sets (RxList) keeps this reactive
              for (var i = 0; i < exercise.sets.length; i++) ...[
                _buildSetRow(exercise.sets[i], i, context, exercise),
                _buildTimerButton(exercise.id, i, context),
              ],

              _buildAddSetButton(exercise.id),
            ],
          ),
        ),
      );
    });
  }

  // --- SAFE helpers to ensure Rx entries exist for timer ---
  RxInt _ensureTimerSeconds(String exerciseId, int setIndex) {
    final map = exerciseController.timerSeconds.putIfAbsent(exerciseId, () => <int, RxInt>{});
    return map.putIfAbsent(setIndex, () => 0.obs);
  }

  RxBool _ensureTimerRunning(String exerciseId, int setIndex) {
    final map = exerciseController.timerRunning.putIfAbsent(exerciseId, () => <int, RxBool>{});
    return map.putIfAbsent(setIndex, () => false.obs);
  }
  // ---------------------------------------------------------

  Widget _buildHeader(Exercise exercise) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              exercise.name,
              style: getTextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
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
    // Read RxBool under the parent Obx; still reactive
    final bool isDone = exerciseController.isSetDone[exercise.id]?[setIndex]?.value ?? false;

    return Slidable(
      key: ValueKey('${exercise.id}_$setIndex'),
      endActionPane: ActionPane(
        extentRatio: 0.3,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            borderRadius: BorderRadius.circular(8),
            onPressed: (_) => exerciseController.removeSetFromExercise(exercise.id, setIndex),
            backgroundColor: Colors.red,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: isDone ? AppColors.greencontainer : AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEditableBox(
                'SET',
                exerciseController.getSetNumberController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed <= 0) {
                    exerciseController.getSetNumberController(exercise.id, setIndex).text = (setIndex + 1).toString();
                    return;
                  }
                  exerciseController.updateSet(exercise.id, setIndex, setNumber: parsed);
                },
                context,
              ),
              _buildEditableBox(
                'KM',
                exerciseController.getDistanceController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    exerciseController.getDistanceController(exercise.id, setIndex).text = set.distanceKm.toString();
                    return;
                  }
                  exerciseController.updateSet(exercise.id, setIndex, distanceKm: parsed);
                },
                context,
              ),
              _buildEditableBox(
                'KG',
                exerciseController.getWeightController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    exerciseController.getWeightController(exercise.id, setIndex).text = set.weight.toString();
                    return;
                  }
                  exerciseController.updateSet(exercise.id, setIndex, weight: parsed);
                },
                context,
              ),
              _buildEditableBox(
                'Reps',
                exerciseController.getRepsController(exercise.id, setIndex),
                (val) {
                  final parsed = int.tryParse(val);
                  if (parsed == null || parsed < 0) {
                    exerciseController.getRepsController(exercise.id, setIndex).text = set.reps.toString();
                    return;
                  }
                  exerciseController.updateSet(exercise.id, setIndex, reps: parsed);
                },
                context,
              ),
              _buildEditableBox(
                'Time',
                exerciseController.getDurationController(exercise.id, setIndex),
                (val) {
                  // Keep as raw string; normalization happens on submit
                  if (val.isEmpty) {
                    exerciseController.getDurationController(exercise.id, setIndex).text = set.duration;
                    return;
                  }
                  exerciseController.updateSet(exercise.id, setIndex, duration: val);
                },
                context,
              ),
              Column(
                children: [
                  SvgPicture.asset('assets/icons/right.svg', width: 17, height: 12),
                  Checkbox(
                    activeColor: AppColors.greenbutton,
                    value: set.timerActive,
                    onChanged: (_) {}, // controlled via timer only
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
    Function(String) onSubmitted,
    BuildContext context,
  ) {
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
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            onSubmitted: onSubmitted,
          ),
        ),
      ],
    );
  }

  Widget _buildAddSetButton(String exerciseId) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () => exerciseController.addSetToExercise(exerciseId),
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
                  'Add Set',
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

  Widget _buildTimerButton(
    String exerciseId,
    int setIndex,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Obx(() {
        // ✅ Ensure Rx entries exist so Obx always touches an Rx
        final rxSeconds = _ensureTimerSeconds(exerciseId, setIndex);
        final rxRunning = _ensureTimerRunning(exerciseId, setIndex);

        final seconds = rxSeconds.value;
        final running = rxRunning.value;
        final label = running ? '$seconds' : exerciseController.getTimerButtonText(exerciseId, setIndex);

        return InkWell(
          onTap: () => exerciseController.startTimer(exerciseId, setIndex, context),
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
                    label,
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
        );
      }),
    );
  }
}
