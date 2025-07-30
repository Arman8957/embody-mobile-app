import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/saveplan_dialog.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';

class Workoutcontroller extends GetxController{
      bool isplan = false;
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















}