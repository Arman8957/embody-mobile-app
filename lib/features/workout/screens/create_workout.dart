// ignore_for_file: deprecated_member_use, library_private_types_in_public_api, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/Addexercise.dart';
import 'package:michaelcurranmc/features/workout/widgets/congratulations_card.dart';
import 'package:michaelcurranmc/features/workout/widgets/workflow_card.dart';
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class CreateWorkout extends StatefulWidget {
    final Workout? prefill; // <-- NEW
  const CreateWorkout({super.key, this.prefill});
  @override
  _CreateWorkoutState createState() => _CreateWorkoutState();
}

class _CreateWorkoutState extends State<CreateWorkout> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final CreateWorkflowController controller = Get.put(
    CreateWorkflowController(),
    
  );
  final ExerciseListController exercisecontroller = Get.put(
    permanent: true,
    ExerciseListController(),
  );
  // late final Exercise exercise; // This line seems to be a leftover. I've commented it out.
  final WorkoutService workoutService = Get.put(WorkoutService());
  final Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // Prefill logic if a workout is passed
    if (widget.prefill != null) {
      _titleController.text = widget.prefill!.title;
      _descriptionController.text = widget.prefill!.description;
      // exercisecontroller.selectedExercises.assignAll(widget.prefill!.exercises.));
    }
  }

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
                const SizedBox(height: 10),

                // Selected Exercises
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: exercisecontroller.selectedExercises.length,
                  itemBuilder: (context, index) {
                    final exercise = exercisecontroller.selectedExercises[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Stack(
                        children: [
                          WorkflowCard(index: index),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: InkWell(
                              onTap: () {
                                // Add remove functionality here
                                exercisecontroller.removeExercise(exercise);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                // Add Exercise Button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _buildbutton(
                    onTap: () {
                      Get.to(AddExercise());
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
        workoutcontroller.closetimer();
      },
    ),
    title: Obx(
      () => workoutcontroller.istimeractive.value
          ? Text(
              '${workoutcontroller.hour.value}:${workoutcontroller.minute.value}:${workoutcontroller.second.value}',
              style: getTextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            )
          : Text("0.00"),
    ),
    centerTitle: true,
    actions: [
      Obx(
        () => workoutService.isLoading.value
            ? SizedBox(
                width: 20,
                height: 20,
                child: LoadingIndicator(
                  indicatorType: Indicator.ballPulseSync,
                  colors: [AppColors.greenbutton],
                  strokeWidth: 2,
                  backgroundColor: Colors.transparent,
                ),
              )
            : Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Container(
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
                          Get.snackbar(
                            'Error',
                            'Please add a title and at least one exercise',
                          );
                          return;
                        }
              
                        // Build payload to match your API (duration as String, distance as number)
                        String normalizeDuration(dynamic duration) {
                          try {
                            if (duration == null) return "0";
                            if (duration is int) return duration.toString();
                            final str = duration.toString();
                            if (str.contains(':')) {
                              // mm:ss or hh:mm:ss -> convert to total seconds string
                              final parts = str
                                  .split(':')
                                  .map(int.parse)
                                  .toList();
                              int secs = 0;
                              if (parts.length == 2) {
                                secs = parts[0] * 60 + parts[1];
                              } else if (parts.length == 3) {
                                secs = parts[0] * 3600 + parts[1] * 60 + parts[2];
                              }
                              return secs.toString();
                            }
                            // already numeric string?
                            int.parse(str); // validate
                            return str;
                          } catch (_) {
                            return "0";
                          }
                        }
              
                        final exercisesPayload = exercisecontroller
                            .selectedExercises
                            .map((e) {
                              final setsList = e.sets.map((s) {
                                return {
                                  "setNumber": s.setNumber,
                                  "weight": s.weight, // server can ignore extras
                                  "reps": s.reps, // server can ignore extras
                                  // ignore: unnecessary_type_check
                                  "distanceKm": (s.distanceKm is num)
                                      ? s.distanceKm
                                      : num.tryParse(s.distanceKm.toString()) ??
                                            0,
                                  "duration": normalizeDuration(
                                    s.duration,
                                  ), // <- String like API sample
                                };
                              }).toList();
              
                              return {
                                "name": e.name,
                                "type": e.type ?? '',
                                "sets": setsList,
                              };
                            })
                            .toList();
              
                        // Call service WITHOUT toggling loading, navigation, or clearing fields
                        final response = await workoutService.postWorkout(
                          title: _titleController.text,
                          description: _descriptionController.text,
                          exercises: exercisesPayload,
                        );
              
                        if (response != null) {
                          showCongratulationsDialog(context);
                          workoutcontroller.refreshData();
                          _titleController.clear();
                          _descriptionController.clear();
                          exercisecontroller.selectedExercises.clear();
                          return;
                        }
              
                        // Optionally: light success toast only (no UI change)
                        // Get.snackbar('Success', 'Workout created');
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
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          controller: _titleController,
          decoration: InputDecoration(
            hintText: 'Title',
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
            hintText: 'Describe here...',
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