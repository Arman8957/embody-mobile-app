import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutcontroller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/body_strengthcard.dart';

class Tamplateslist extends StatelessWidget {
  final Workoutcontroller workoutcontroller =Get.put(Workoutcontroller());

  Tamplateslist({super.key});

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
                  "My Tamplates (1)",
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
              itemCount: workoutcontroller.workouts.length,
              itemBuilder: (context, index) =>
                  BodyStrengthCard(



                    
                    
                    onStartNow: (){
                      Get.to(CreateWorkout());

                    },
                    onAddToPlan: () {
                     workoutcontroller.showSavePlanDialog(context);
                    },
                    
                    workout: workoutcontroller.workouts[index]),
            ),
          ),
        ],
      ),
    );
  }
}
