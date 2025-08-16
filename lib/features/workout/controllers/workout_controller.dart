import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/exercise_model.dart';
import 'package:michaelcurranmc/features/workout/models/set_model.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/saveplan_dialog.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class Workoutcontroller extends GetxController {
  // --- EDITED SECTION 1: Changed from RxList<String> to RxList<ExerciseCreateModel> ---
  RxList<ExerciseCreateModel> selectedExercises = <ExerciseCreateModel>[].obs;
  // ------------------------------------------------------------------------------------

  // Observable search query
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
    {
      'title': 'Leg Day Intense',
      'creator': 'Created By @sarahwilson',
      'exercises': 3,
      'sets': 5,
      'reps': 40,
      'duration': '50 mins',
      'volume': '4.15 KG',
    },
    {
      'title': 'Core & Cardio',
      'creator': 'Created By @alexbrown',
      'exercises': 5,
      'sets': 4,
      'reps': 60,
      'duration': '35 mins',
      'volume': '1.90 KG',
    },
    {
      'title': 'Push Pull Split',
      'creator': 'Created By @chrisdavis',
      'exercises': 6,
      'sets': 7,
      'reps': 85,
      'duration': '55 mins',
      'volume': '3.67 KG',
    },
    {
      'title': 'HIIT Training',
      'creator': 'Created By @lisagarcia',
      'exercises': 8,
      'sets': 3,
      'reps': 30,
      'duration': '25 mins',
      'volume': '2.45 KG',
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
      barrierDismissible: true,
      builder: (_) => SavePlanDialog(),
    );
  }

  // --- EDITED SECTION 2: Changed parameter from String to ExerciseCreateModel ---
  void toggleSelection(ExerciseCreateModel exercise) {
    if (selectedExercises.contains(exercise)) {
      selectedExercises.remove(exercise);
    } else {
      selectedExercises.add(exercise);
    }
  }
  // --------------------------------------------------------------------------

  // --- EDITED SECTION 3: Updated return type and logic to handle ExerciseCreateModel ---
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
  // ------------------------------------------------------------------------------------

  // Method to add a new exercise to a specific muscle group
  void addExercise({required ExerciseCreateModel exercise}) {
    if (exercisedata.isNotEmpty && exercisedata.isNotEmpty) {
      exercisedata[exercise.name]!.add(exercise);
      exercisedata[exercise.type]!.add(exercise);
    }
  }

  // Method to update search query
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
                          backgroundColor: Colors.black, // Background color
                          foregroundColor: Colors.white, // Text color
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
                  readOnly: true, // Make it read-only as it's a date picker
                  initialValue: '24 June 025', // Initial date from the image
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
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                    if (pickedDate != null) {
                      // Update the text field with the selected date
                    }
                  },
                ),
                const SizedBox(height: 20.0),
                Row(
                  children: [
                    Checkbox(
                      value: false, // You'll manage this state
                      onChanged: (bool? newValue) {
                        // Handle checkbox state change
                      },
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
