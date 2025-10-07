// ignore_for_file: deprecated_member_use, library_private_types_in_public_api, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_indicator/loading_indicator.dart';

import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

// CONTROLLERS
import 'package:michaelcurranmc/features/workout/controllers/exercisse_list_controller.dart';
import 'package:michaelcurranmc/features/workout/controllers/workflow_controler.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';

// MODELS (alias to disambiguate UI vs API types)
import 'package:michaelcurranmc/features/workout/models/workout_model.dart'
    as api; // <- API DTOs
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart'
    as ui; // <- UI model used by ExerciseListController
import 'package:michaelcurranmc/features/workout/models/set_model.dart'
    as ui_set; // <- UI set model

// SCREENS & WIDGETS
import 'package:michaelcurranmc/features/workout/screens/Addexercise.dart';
import 'package:michaelcurranmc/features/workout/widgets/congratulations_card.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/workflow_card.dart';

// SERVICES
import 'package:michaelcurranmc/features/workout/workout_services/workout_service.dart';

class Createplan extends StatefulWidget {
  final api.Workout? prefill; // using API Workout for input
  final String? workoutid;

  const Createplan({super.key, this.prefill, this.workoutid});

  @override
  _CreateplanState createState() => _CreateplanState();
}

class _CreateplanState extends State<Createplan> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final CreateWorkflowController controller = Get.put(
    CreateWorkflowController(),
  );
  final ExerciseListController exercisecontroller = Get.put(
    ExerciseListController(),
    permanent: true,
  );
  final WorkoutService workoutService = Get.put(WorkoutService());
  final Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());

  DateTime? _selectedDate;
  bool _isPublic = false;

  // ---------- Helpers ----------
  // Convert API Exercise -> UI Exercise to fix type mismatch
  ui.Exercise _apiExerciseToUi(api.Exercise ex) {
    final sets = ex.sets.asMap().entries.map((entry) {
      final s = entry.value;
      return ui_set.ExerciseSet(
        setNumber: entry.key + 1,
        id: ex.id,
        //exerciseId: ex.id,
        createdAt: DateTime.now(),
        timerActive: false,
        exerciseId: ex.id,
        weight: s.weight,
        reps: s.reps,
        distanceKm: 0, // default if API lacks distance
        duration: s.duration,
      );
    }).toList();

    return ui.Exercise(
      id: ex.id,
      workoutId: ex.id,
      name: ex.name,
      type: ex.type,
      timerActive: false,
      createdAt: DateTime.now(),
      sets: RxList<ui_set.ExerciseSet>.from(sets),
    );
  }

  void _setSelectedDate(DateTime date) {
    if (!mounted) {
      _selectedDate = date;
      return;
    }
    setState(() {
      _selectedDate = date;
    });
  }

  Future<void> _pickDate() async {
    final initialDate = _selectedDate ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      _setSelectedDate(picked);
    }
  }

  void _prefillFromObject(api.Workout prefillWorkout) {
    _titleController.text = prefillWorkout.title;
    _descriptionController.text = prefillWorkout.description;

    final parsedDate = DateTime.tryParse(prefillWorkout.createdAt.toString());
    if (parsedDate != null) {
      _setSelectedDate(parsedDate);
    }

    _isPublic = prefillWorkout.isPublic;

    final newExercises = prefillWorkout.exercises
        .map(_apiExerciseToUi)
        .toList();
    // FIX: selectedExercises expects UI Exercise items
    exercisecontroller.selectedExercises.assignAll(newExercises);
    Get.find<CreateWorkflowController>().hydrateFromExercises(newExercises);
  }

  Future<void> _loadAndPrefillFromApi() async {
    final workoutId = widget.workoutid ?? '';
    if (workoutId.isEmpty) return;

    try {
      final api.Workout? fetchedWorkout = await workoutService.getWorkoutById(
        workoutId,
      );
      if (fetchedWorkout == null) return;

      _prefillFromObject(fetchedWorkout);
      debugPrint('Prefilled from API with ID: $workoutId');
    } catch (e) {
      debugPrint('Error fetching workout: $e');
    }
  }

  Future<void> _handleSavePlan() async {
    FocusScope.of(context).unfocus();

    if (widget.workoutid == null || widget.workoutid!.isEmpty) {
      Get.snackbar('Error', 'Workout ID is missing.');
      return;
    }

    final title = _titleController.text.trim();
    if (title.isEmpty) {
      Get.snackbar('Error', 'Please add a workout title.');
      return;
    }

    final selectedExercises = exercisecontroller.selectedExercises.toList(
      growable: false,
    );
    if (selectedExercises.isEmpty) {
      Get.snackbar('Error', 'Please add at least one exercise.');
      return;
    }

    final selectedDate = _selectedDate ?? DateTime.now();

    final success = await workoutcontroller.editWorkoutPlan(
      workoutId: widget.workoutid!,
      title: title,
      description: _descriptionController.text.trim(),
      addWorkoutDate: selectedDate,
      exercises: selectedExercises,
      isPublic: _isPublic,
    );

    if (success) {
      if (mounted) {
        Get.snackbar('Success', 'Plan saved successfully');
      }
    }
  }

  void showPlanSummery(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => PlanSummery(workoutid: widget.workoutid.toString()),
    );
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Createpaln Workout ID: ${widget.workoutid}');
    debugPrint('Fetching user prefell ${widget.prefill}');
    debugPrint('Fetching user prefell ${widget.prefill?.exercises.map((e) => e.toJson()).toList()}');

    if (widget.prefill != null) {
      _prefillFromObject(widget.prefill!);
      debugPrint('Prefilled from workout object.');
    } else if (widget.workoutid != null && widget.workoutid!.isNotEmpty) {
      _loadAndPrefillFromApi();
    }

    _selectedDate = _selectedDate ?? DateTime.now();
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
                    final ui.Exercise exercise =
                        exercisecontroller.selectedExercises[index];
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
                    onTap: () => Get.to(AddExercise()),
                    iconcolor: AppColors.greenbutton,
                    textColor: AppColors.greenbutton,
                    title: 'Add Exercise',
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
    backgroundColor: AppColors.plancardsColor,
    elevation: 0,
    leading: IconButton(
      icon: Icon(Icons.close, color: AppColors.textPrimary),
      onPressed: () {
        Get.back();
        workoutcontroller.closetimer();
      },
    ),
    title: TextButton(
      onPressed: _pickDate,
      child: Text(
        _selectedDate != null
            ? DateFormat('MMM dd, yyyy').format(_selectedDate!)
            : 'Select Date',
        style: getTextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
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
                  colors: const [AppColors.orrenge],
                  strokeWidth: 2,
                  backgroundColor: Colors.transparent,
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Container(
                  margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.orrengecontainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: TextButton(
                      onPressed: () async {
                        await _handleSavePlan();
                      },
                      child: Text(
                        'Save Plan',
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
