import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';

// ignore: must_be_immutable
class WorkflowCard extends StatelessWidget {
  final int index;
  final ExerciseListController workoutController = Get.find<ExerciseListController>();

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
          final exercise = workoutController.getSelectedExerciseByIndex(index);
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
              workoutController.removeSetFromExercise(exercise.id, setIndex);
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
          color: AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEditableBox(
                "SET",
                workoutController.getSetNumberController(exercise.id, setIndex),
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    setNumber: int.tryParse(val),
                  );
                },
                context,
              ),
              _buildEditableBox(
                "KM",
                workoutController.getDistanceController(exercise.id, setIndex),
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    distanceKm: int.tryParse(val),
                  );
                },
                context,
              ),
              _buildEditableBox(
                "Time",
                workoutController.getDurationController(exercise.id, setIndex),
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    duration: val,
                  );
                },
                context,
                isTimeField: true,
                exerciseId: exercise.id,
                setIndex: setIndex,
              ),
              Column(
                children: [
                  SvgPicture.asset(
                    'assets/icons/right.svg',
                    width: 17,
                    height: 12,
                  ),
                  Checkbox(
                    value: set.timerActive,
                    onChanged: (_) {
                      workoutController.updateSet(
                        exercise.id,
                        setIndex,
                        timerActive: !set.timerActive,
                      );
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
    String? exerciseId,
    int? setIndex,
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
            readOnly: isTimeField,
            onTap: isTimeField && exerciseId != null && setIndex != null
                ? () => _showTimePickerDialog(context, exerciseId!, setIndex!)
                : null,
            onSubmitted: isTimeField ? null : onChanged,
          ),
        ),
      ],
    );
  }

  void _showTimePickerDialog(BuildContext context, String exerciseId, int setIndex) {
    final times = [
      {'label': '2 sec', 'value': '2'},
      {'label': '5 sec', 'value': '5'},
      {'label': '10 sec', 'value': '10'},
      {'label': '20 sec', 'value': '20'},
      {'label': '30 sec', 'value': '30'},
      {'label': '1 hour', 'value': '3600'},
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardsColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.buttoncolor),
        ),
        title: Text(
          'Select Time',
          style: getTextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: times.map((time) => ListTile(
              title: Text(
                time['label']!,
                style: getTextStyle(fontSize: 16, color: AppColors.textPrimary),
              ),
              onTap: () {
                workoutController.getDurationController(exerciseId, setIndex).text = time['value']!;
                workoutController.updateSet(exerciseId, setIndex, duration: time['value']!);
                Navigator.pop(context);
              },
            )).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: getTextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddSetButton(String exerciseId) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          workoutController.addSetToExercise(exerciseId);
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
        final timerText = workoutController.getTimerButtonText(exerciseId, setIndex);
        final seconds = workoutController.timerSeconds[exerciseId]?[setIndex]?.value ?? 0;
        final displayText = workoutController.timerRunning[exerciseId]?[setIndex]?.value == true ? '$seconds' : timerText;
        return InkWell(
          onTap: () {
            workoutController.startTimer(exerciseId, setIndex, context);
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
        );
      }),
    );
  }

  Widget _buildDoneButton(Exercise exercise, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          workoutController.saveExerciseSets(exercise.id, context);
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
                const Icon(Icons.check, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  "Done",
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
}