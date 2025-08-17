import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class Workoutcontroller extends GetxController {
  RxList<ExerciseCreateModel> selectedExercises = <ExerciseCreateModel>[].obs;
  RxString searchQuery = ''.obs;
  bool isplan = false;
  final RxMap<String, RxList<ExerciseCreateModel>> exercisedata = {
    'Chest (Pectorals)': <ExerciseCreateModel>[
      ExerciseCreateModel(
        name: 'Barbell Bench Press',
        type: 'strength',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Close-Grip Barbell Bench Press',
        type: 'strength',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Dumbbell Bench Press',
        type: 'strength',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 4, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Dumbbell Flyes',
        type: 'isolation',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Dumbbell Pullover',
        type: 'compound',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
        ],
      ),
    ].obs,
    'Back': <ExerciseCreateModel>[
      ExerciseCreateModel(
        name: 'Pull-ups',
        type: 'compound',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Barbell Rows',
        type: 'compound',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 4, distanceKm: 0.0, duration: ''),
        ],
      ),
      ExerciseCreateModel(
        name: 'Lat Pulldowns',
        type: 'isolation',
        timerActive: false,
        sets: [
          SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
          SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
        ],
      ),
    ].obs,
  }.obs;
  final List<Map<String, dynamic>> workouts = [
    {
      'title': 'Full Body Strength',
      'creator': 'Created By @jamesfisher',
      'exercises': 2,
      'sets': 6,
      'reps': 50,
      'duration': '60 mins',
      'volume': '2.78 KG',
    },
    {
      'title': 'Upper Body Power',
      'creator': 'Created By @mikejohnson',
      'exercises': 4,
      'sets': 8,
      'reps': 75,
      'duration': '45 mins',
      'volume': '3.25 KG',
    },
  ];

  void showWorkoutSummaryDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => ShareWorkout(),
    );
  }

  void showPlanSummery(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => PlanSummery(),
    );
  }

  void showSavePlanDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.primaryBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                const SizedBox(height: 16.0),
                Text(
                  'Upgrade to premium to save this workout',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () {
                  
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.greenbutton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                  ),
                  child: FittedBox(
                    child: Text(
                      'Upgrade To Premium',
                      style: getTextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void toggleSelection(ExerciseCreateModel exercise) {
    if (selectedExercises.contains(exercise)) {
      selectedExercises.remove(exercise);
    } else {
      selectedExercises.add(exercise);
    }
  }

  Map<String, List<ExerciseCreateModel>> get filteredExercises {
    if (searchQuery.value.isEmpty) {
      return exercisedata.map((key, value) => MapEntry(key, value.toList()));
    }
    return exercisedata.map((group, exercises) {
      final filteredExerciseList = exercises
          .where(
            (ex) =>
                ex.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
          )
          .toList();
      return MapEntry(group, filteredExerciseList);
    });
  }

  void addExercise({required ExerciseCreateModel exercise}) {
    if (exercisedata.isNotEmpty && exercisedata.isNotEmpty) {
      exercisedata[exercise.name]!.add(exercise);
      exercisedata[exercise.type]!.add(exercise);
    }
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void showRestDayDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.primaryBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    const Text(
                      '24 June 025',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8.0),
                    Flexible(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(Restday());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: FittedBox(child: const Text('Save Rest Day')),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Date',
                    style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
                  ),
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  readOnly: true,
                  initialValue: '24 June 025',
                  decoration: InputDecoration(
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 10.0,
                    ),
                  ),
                  onTap: () async {
                    await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                  },
                ),
                const SizedBox(height: 20.0),
                Row(
                  children: [
                    Checkbox(
                      value: false,
                      onChanged: (bool? newValue) {},
                    ),
                    Text(
                      'Description (Optional)',
                      style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                TextFormField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'e. g., Morning Run, Gym Session',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.all(12.0),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
