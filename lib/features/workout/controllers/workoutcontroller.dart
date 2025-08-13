import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/saveplan_dialog.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class Workoutcontroller extends GetxController {


  bool isSetCompleted(int index) => sets[index]['completed'] ?? false;
  TextEditingController getKmController(int index) => sets[index]['km'];
  TextEditingController getTimeController(int index) => sets[index]['time'];




RxList<Map<String, dynamic>> sets = <Map<String, dynamic>>[
    {'km': TextEditingController(), 'time': TextEditingController(), 'completed': false}
  ].obs;

  RxString exerciseName = 'Barbell Bench Press'.obs;
  RxString restTimer = '0:30:00'.obs;

  void addSet() {
    sets.add({'km': TextEditingController(), 'time': TextEditingController(), 'completed': false});
  }

  bool deleteSet(int index) {
    if (sets.length <= 1) {
      Get.snackbar('Cannot Delete', 'At least one set is required', backgroundColor: Colors.orange, colorText: Colors.white);
      return false;
    }
    sets[index]['km'].dispose();
    sets[index]['time'].dispose();
    sets.removeAt(index);
    return true;
  }

  void toggleSetCompletion(int index) {
    sets[index]['completed'] = !sets[index]['completed'];
    sets.refresh();
  }

  

  RxList<String> selectedExercises = <String>[].obs;

  // Observable search query
  RxString searchQuery = ''.obs;

  bool isplan = false;


  // Mapping of muscle groups to exercises
  final Map<String, List<String>> muscleGroups = {
    'Chest (Pectorals)': [
      'Barbell Bench Press',
      'Close-Grip Barbell Bench Press',
      'Dumbbell Bench Press',
      'Dumbbell Flyes',
      'Dumbbell Pullover',
    ],
    // Add more muscle groups if needed
  };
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

  // Method to toggle selection of an exercise
  void toggleSelection(String exercise) {
    if (selectedExercises.contains(exercise)) {
      selectedExercises.remove(exercise);
    } else {
      selectedExercises.add(exercise);
    }
  }

  // Method to filter exercises based on search query
  Map<String, List<String>> get filteredExercises {
    return muscleGroups.map((group, exercises) {
      final filtered = exercises
          .where(
            (ex) => ex.toLowerCase().contains(searchQuery.value.toLowerCase()),
          )
          .toList();
      return MapEntry(group, filtered);
    });
  }

  // Method to update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  //add workout set


  @override
  void onClose() {
    for (var set in sets) {
      set['km']?.dispose();
      set['time']?.dispose();
    }
    super.onClose();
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


