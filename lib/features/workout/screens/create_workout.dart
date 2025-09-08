// ignore_for_file: deprecated_member_use, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';
import 'package:michaelcurranmc/features/workout/screens/Addexercise.dart';
import 'package:michaelcurranmc/features/workout/widgets/congratulations_card.dart';
import 'package:michaelcurranmc/features/workout/widgets/workflow_card.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class CreateWorkout extends StatefulWidget {
  const CreateWorkout({super.key});
  @override
  _CreateWorkoutState createState() => _CreateWorkoutState();
}

class _CreateWorkoutState extends State<CreateWorkout> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final CreateWorkflowController controller = Get.put(CreateWorkflowController());
  final ExerciseListController exercisecontroller = Get.put(
    permanent: true,
    ExerciseListController(),
  );
  final WorkoutService workoutService = Get.put(WorkoutService());
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitleSection(),
                const SizedBox(height: 20),
                _buildDescriptionSection(),
                const SizedBox(height: 30),

                // Selected Exercises
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: exercisecontroller.selectedExercises.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: WorkflowCard(index: index),
                    );
                  },
                ),

                // Add Exercise Button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _buildbutton(
                    onTap: () {
                      Get.to( AddExercise());
                    },
                    iconcolor: AppColors.greenbutton,
                    textColor: AppColors.greenbutton,
                    title: "Add Exercise",
                    color: AppColors.greenbutton,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
        backgroundColor: AppColors.primaryBackground,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.textPrimary),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          '00:00',
          style: getTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.success,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: TextButton(
                onPressed: () async {
                  if (_titleController.text.isEmpty ||
                      exercisecontroller.selectedExercises.isEmpty) {
                    Get.snackbar('Error', 'Please add a title and at least one exercise');
                    return;
                  }

                  // ✅ Clean payload mapping
                  final exercisesPayload = exercisecontroller.selectedExercises.map((e) {
                    return {
                      "name": e.name,
                      "type": e.type,
                      "sets": e.sets.map((s) {
                        return {
                          "setNumber": s.setNumber,
                          "reps": s.reps,
                          "weight": s.weight,
                          "distanceKm": s.distanceKm,
                          "duration": s.duration,
                        };
                      }).toList(),
                    };
                  }).toList();

                  final response = await workoutService.postWorkout(
                    title: _titleController.text,
                    description: _descriptionController.text,
                    exercises: exercisesPayload,
                  );

                  if (response != null) {
                    showCongratulationsDialog(context);
                    _titleController.clear();
                    _descriptionController.clear();
                    exercisecontroller.selectedExercises.clear();
                  }
                },
                child: Text(
                  'Finish',
                  style: getTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      );

  Widget _buildTitleSection() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Title your activity',
            style: getTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'e.g., Morning Run, Gym Session',
                hintStyle: getTextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
              ),
              style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
            ),
          ),
        ],
      );

  Widget _buildDescriptionSection() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.check_box_outline_blank,
                size: 18,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                'Description (Optional)',
                style: getTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'e.g., Morning Run, Gym Session',
                hintStyle: getTextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
              ),
              style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
            ),
          ),
        ],
      );
}

Widget _buildbutton({
  required String title,
  required Color color,
  required Color textColor,
  required Color iconcolor,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: iconcolor, size: 18),
            const SizedBox(width: 8),
            Text(
              title,
              style: getTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void showCongratulationsDialog(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    pageBuilder: (context, animation, secondaryAnimation) =>
        const CongratulationsDialog(),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    transitionDuration: const Duration(milliseconds: 200),
  );
}
