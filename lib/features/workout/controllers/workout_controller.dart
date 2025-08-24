import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/screens/restday.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class Workoutcontroller extends GetxController {
  RxList<Exercise> selectedExercises = <Exercise>[].obs;
  RxString searchQuery = ''.obs;
  bool isplan = false;
  List<WorkoutModel> allworkouts = [];
  List<Exercise> allExercises = [];
    // Define the addExercise function
  void addExercise(Exercise exercise) {
    selectedExercises.add(exercise);
  }


  // final RxMap<String, RxList<Exercise>> exercisedata = {
  //   'Chest (Pectorals)': <ExerciseCreateModel>[
  //     ExerciseCreateModel(
  //       name: 'Barbell Bench Press',
  //       type: 'strength',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Close-Grip Barbell Bench Press',
  //       type: 'strength',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Dumbbell Bench Press',
  //       type: 'strength',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 4, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Dumbbell Flyes',
  //       type: 'isolation',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Dumbbell Pullover',
  //       type: 'compound',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //   ].obs,
  //   'Back': <ExerciseCreateModel>[
  //     ExerciseCreateModel(
  //       name: 'Pull-ups',
  //       type: 'compound',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Barbell Rows',
  //       type: 'compound',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 4, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //     ExerciseCreateModel(
  //       name: 'Lat Pulldowns',
  //       type: 'isolation',
  //       timerActive: false,
  //       sets: [
  //         SetCreateModel(setNumber: 1, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 2, distanceKm: 0.0, duration: ''),
  //         SetCreateModel(setNumber: 3, distanceKm: 0.0, duration: ''),
  //       ],
  //     ),
  //   ].obs,
  // }.obs;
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
                  onPressed: () {},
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

  void toggleSelection(Exercise exercise) {
    if (selectedExercises.contains(exercise)) {
      selectedExercises.remove(exercise);
    } else {
      selectedExercises.add(exercise);
    }
  }

  // Map<String, List<Exercise>> get filteredExercises {
  //   if (searchQuery.value.isEmpty) {
  //     return generateDummyWorkouts.map((key, value) => MapEntry(key, value.toList()));
  //   }
  //   return exercisedata.map((group, exercises) {
  //     final filteredExerciseList = exercises
  //         .where(
  //           (ex) =>
  //               ex.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
  //         )
  //         .toList();
  //     return MapEntry(group, filteredExerciseList);
  //   });
  // }

  // void addExercise({required Exercise exercise}) {
  //   if (exercisedata.isNotEmpty && exercisedata.isNotEmpty) {
  //     exercisedata[exercise.name]!.add(exercise);
  //     exercisedata[exercise.type]!.add(exercise);
  //   }
  // }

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
                    Checkbox(value: false, onChanged: (bool? newValue) {}),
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

  List<WorkoutModel> generateDummyWorkouts() {
    return [
      // Workout 1: Upper Body Strength
      WorkoutModel(
        status: 200,
        data: Data(
          id: "workout_001",
          title: "Upper Body Strength",
          templateId: "template_001",
          description:
              "Complete upper body workout focusing on chest, shoulders, and arms",
          isPublic: true,
          timerActive: false,
          createdAt: DateTime.parse("2024-08-15T08:00:00Z"),
          updatedAt: DateTime.parse("2024-08-15T09:30:00Z"),
          userId: "user_001",
          postId: null,
          exercises: [
            Exercise(
              id: "exercise_001",
              workoutId: "workout_001",
              name: "Bench Press",
              type: "strength",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-15T08:05:00Z"),
              sets: [
                Set(
                  id: "set_001",
                  exerciseId: "exercise_001",
                  setNumber: 1,
                  timerActive: false,
                  weight: 80.0,
                  reps: 10,
                  distanceKm: 0,
                  duration: "00:02:30",
                  createdAt: DateTime.parse("2024-08-15T08:10:00Z"),
                ),
                Set(
                  id: "set_002",
                  exerciseId: "exercise_001",
                  setNumber: 2,
                  timerActive: false,
                  weight: 85.0,
                  reps: 8,
                  distanceKm: 0,
                  duration: "00:02:45",
                  createdAt: DateTime.parse("2024-08-15T08:15:00Z"),
                ),
                Set(
                  id: "set_003",
                  exerciseId: "exercise_001",
                  setNumber: 3,
                  timerActive: false,
                  weight: 85.0,
                  reps: 6,
                  distanceKm: 0,
                  duration: "00:03:00",
                  createdAt: DateTime.parse("2024-08-15T08:20:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_002",
              workoutId: "workout_001",
              name: "Overhead Press",
              type: "strength",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-15T08:25:00Z"),
              sets: [
                Set(
                  id: "set_004",
                  exerciseId: "exercise_002",
                  setNumber: 1,
                  timerActive: false,
                  weight: 50.0,
                  reps: 10,
                  distanceKm: 0,
                  duration: "00:02:15",
                  createdAt: DateTime.parse("2024-08-15T08:30:00Z"),
                ),
                Set(
                  id: "set_005",
                  exerciseId: "exercise_002",
                  setNumber: 2,
                  timerActive: false,
                  weight: 55.0,
                  reps: 8,
                  distanceKm: 0,
                  duration: "00:02:30",
                  createdAt: DateTime.parse("2024-08-15T08:35:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_003",
              workoutId: "workout_001",
              name: "Pull-ups",
              type: "bodyweight",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-15T08:40:00Z"),
              sets: [
                Set(
                  id: "set_006",
                  exerciseId: "exercise_003",
                  setNumber: 1,
                  timerActive: false,
                  weight: null,
                  reps: 8,
                  distanceKm: 0,
                  duration: "00:01:30",
                  createdAt: DateTime.parse("2024-08-15T08:45:00Z"),
                ),
                Set(
                  id: "set_007",
                  exerciseId: "exercise_003",
                  setNumber: 2,
                  timerActive: false,
                  weight: null,
                  reps: 6,
                  distanceKm: 0,
                  duration: "00:01:45",
                  createdAt: DateTime.parse("2024-08-15T08:50:00Z"),
                ),
              ],
            ),
          ],
        ),
      ),

      // Workout 2: Cardio Session
      WorkoutModel(
        status: 200,
        data: Data(
          id: "workout_002",
          title: "Morning Cardio",
          templateId: null,
          description: "High-intensity cardio session to boost metabolism",
          isPublic: false,
          timerActive: true,
          createdAt: DateTime.parse("2024-08-16T06:00:00Z"),
          updatedAt: DateTime.parse("2024-08-16T07:00:00Z"),
          userId: "user_001",
          postId: "post_001",
          exercises: [
            Exercise(
              id: "exercise_004",
              workoutId: "workout_002",
              name: "Treadmill Running",
              type: "cardio",
              timerActive: true,
              createdAt: DateTime.parse("2024-08-16T06:05:00Z"),
              sets: [
                Set(
                  id: "set_008",
                  exerciseId: "exercise_004",
                  setNumber: 1,
                  timerActive: true,
                  weight: null,
                  reps: null,
                  distanceKm: 5,
                  duration: "00:25:30",
                  createdAt: DateTime.parse("2024-08-16T06:10:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_005",
              workoutId: "workout_002",
              name: "Burpees",
              type: "hiit",
              timerActive: true,
              createdAt: DateTime.parse("2024-08-16T06:40:00Z"),
              sets: [
                Set(
                  id: "set_009",
                  exerciseId: "exercise_005",
                  setNumber: 1,
                  timerActive: true,
                  weight: null,
                  reps: 15,
                  distanceKm: 0,
                  duration: "00:01:00",
                  createdAt: DateTime.parse("2024-08-16T06:45:00Z"),
                ),
                Set(
                  id: "set_010",
                  exerciseId: "exercise_005",
                  setNumber: 2,
                  timerActive: true,
                  weight: null,
                  reps: 12,
                  distanceKm: 0,
                  duration: "00:01:15",
                  createdAt: DateTime.parse("2024-08-16T06:50:00Z"),
                ),
              ],
            ),
          ],
        ),
      ),

      // Workout 3: Lower Body Focus
      WorkoutModel(
        status: 200,
        data: Data(
          id: "workout_003",
          title: "Leg Day Destroyer",
          templateId: "template_002",
          description:
              "Intense lower body workout targeting quads, hamstrings, and glutes",
          isPublic: true,
          timerActive: false,
          createdAt: DateTime.parse("2024-08-17T17:00:00Z"),
          updatedAt: DateTime.parse("2024-08-17T18:45:00Z"),
          userId: "user_002",
          postId: null,
          exercises: [
            Exercise(
              id: "exercise_006",
              workoutId: "workout_003",
              name: "Squats",
              type: "strength",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-17T17:05:00Z"),
              sets: [
                Set(
                  id: "set_011",
                  exerciseId: "exercise_006",
                  setNumber: 1,
                  timerActive: false,
                  weight: 100.0,
                  reps: 12,
                  distanceKm: 0,
                  duration: "00:02:00",
                  createdAt: DateTime.parse("2024-08-17T17:10:00Z"),
                ),
                Set(
                  id: "set_012",
                  exerciseId: "exercise_006",
                  setNumber: 2,
                  timerActive: false,
                  weight: 110.0,
                  reps: 10,
                  distanceKm: 0,
                  duration: "00:02:15",
                  createdAt: DateTime.parse("2024-08-17T17:15:00Z"),
                ),
                Set(
                  id: "set_013",
                  exerciseId: "exercise_006",
                  setNumber: 3,
                  timerActive: false,
                  weight: 120.0,
                  reps: 8,
                  distanceKm: 0,
                  duration: "00:02:30",
                  createdAt: DateTime.parse("2024-08-17T17:20:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_007",
              workoutId: "workout_003",
              name: "Romanian Deadlifts",
              type: "strength",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-17T17:25:00Z"),
              sets: [
                Set(
                  id: "set_014",
                  exerciseId: "exercise_007",
                  setNumber: 1,
                  timerActive: false,
                  weight: 80.0,
                  reps: 10,
                  distanceKm: 0,
                  duration: "00:02:00",
                  createdAt: DateTime.parse("2024-08-17T17:30:00Z"),
                ),
                Set(
                  id: "set_015",
                  exerciseId: "exercise_007",
                  setNumber: 2,
                  timerActive: false,
                  weight: 85.0,
                  reps: 8,
                  distanceKm: 0,
                  duration: "00:02:10",
                  createdAt: DateTime.parse("2024-08-17T17:35:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_008",
              workoutId: "workout_003",
              name: "Walking Lunges",
              type: "bodyweight",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-17T17:40:00Z"),
              sets: [
                Set(
                  id: "set_016",
                  exerciseId: "exercise_008",
                  setNumber: 1,
                  timerActive: false,
                  weight: null,
                  reps: 20,
                  distanceKm: 0,
                  duration: "00:02:30",
                  createdAt: DateTime.parse("2024-08-17T17:45:00Z"),
                ),
              ],
            ),
          ],
        ),
      ),

      // Workout 4: Quick Core Session
      WorkoutModel(
        status: 200,
        data: Data(
          id: "workout_004",
          title: "Core Blast",
          templateId: null,
          description: "Quick but effective core strengthening routine",
          isPublic: false,
          timerActive: true,
          createdAt: DateTime.parse("2024-08-18T12:00:00Z"),
          updatedAt: DateTime.parse("2024-08-18T12:20:00Z"),
          userId: "user_003",
          postId: null,
          exercises: [
            Exercise(
              id: "exercise_009",
              workoutId: "workout_004",
              name: "Plank",
              type: "isometric",
              timerActive: true,
              createdAt: DateTime.parse("2024-08-18T12:02:00Z"),
              sets: [
                Set(
                  id: "set_017",
                  exerciseId: "exercise_009",
                  setNumber: 1,
                  timerActive: true,
                  weight: null,
                  reps: null,
                  distanceKm: 0,
                  duration: "00:01:00",
                  createdAt: DateTime.parse("2024-08-18T12:05:00Z"),
                ),
                Set(
                  id: "set_018",
                  exerciseId: "exercise_009",
                  setNumber: 2,
                  timerActive: true,
                  weight: null,
                  reps: null,
                  distanceKm: 0,
                  duration: "00:00:45",
                  createdAt: DateTime.parse("2024-08-18T12:08:00Z"),
                ),
              ],
            ),
            Exercise(
              id: "exercise_010",
              workoutId: "workout_004",
              name: "Russian Twists",
              type: "core",
              timerActive: false,
              createdAt: DateTime.parse("2024-08-18T12:10:00Z"),
              sets: [
                Set(
                  id: "set_019",
                  exerciseId: "exercise_010",
                  setNumber: 1,
                  timerActive: false,
                  weight: 10.0,
                  reps: 30,
                  distanceKm: 0,
                  duration: "00:01:30",
                  createdAt: DateTime.parse("2024-08-18T12:12:00Z"),
                ),
              ],
            ),
          ],
        ),
      ),
    ];
  }
}
