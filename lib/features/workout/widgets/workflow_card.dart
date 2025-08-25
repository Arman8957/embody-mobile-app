// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';

// ignore: must_be_immutable
class WorkflowCard extends StatelessWidget {
  final int index;
  final ExerciseListController workoutController = Get.put(
    ExerciseListController(),
  );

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
                Obx(()=> _buildSetRow(exercise.sets[i], i, context, exercise)),
              _buildAddSetButton(exercise.id),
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
    Set set,
    int setIndex,
    BuildContext context,
    Exercise exercise,
  ) {
    return Slidable(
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
                set.setNumber.toString(),
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    setNumber: int.tryParse(val),
                  );
                },
              ),
              _buildEditableBox(
                "KM",
                set.distanceKm.toString(),
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    distanceKm: int.tryParse(val),
                  );
                },
              ),
              _buildEditableBox(
                "Time",
                set.duration,
                (val) {
                  workoutController.updateSet(
                    exercise.id,
                    setIndex,
                    duration: val,
                  );
                },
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
    String value,
    Function(String) onChanged,
  ) {
    final controller = TextEditingController(text: value);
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
          workoutController.addSetToExercise(
            exerciseId,
            
          );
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
}
