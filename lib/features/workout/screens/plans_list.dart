import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/widgets/plan_card.dart';

class PlansList extends StatelessWidget {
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

  PlansList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,

      body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16, top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "My Plans",
                  style: getTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration( 
                border: Border.all(color: AppColors.textPrimary, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.add,
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: workouts.length,
              itemBuilder: (context, index) =>
                  PlanCard(workout: workouts[index]),
            ),
          ),
        ],
      ),
    );
  }
}
