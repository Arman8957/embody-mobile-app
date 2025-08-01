// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/workout/screens/addplan.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/dropdown_card.dart';

class EmptyTask extends StatelessWidget {
  const EmptyTask({super.key});

  @override
  Widget build(context) => Scaffold(
    backgroundColor: AppColors.primaryBackground,
    appBar: AppBar(
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.chevron_left, color: Colors.black),
        onPressed: () {
          Get.back();
        },
      ),
      title: Row(
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left, color: Colors.black, size: 16),
            onPressed: () {},
          ),
          Text(
            '24 June 025',
            style: getTextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.black, size: 16),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: Container(
            alignment: Alignment.center,
            height: 40,
            width: 69,
          
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greenbutton, width: 1),
          
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Done',
              style: getTextStyle(color: AppColors.greenbutton, fontSize: 14,fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    ),
    body: Column(
      children: [
        // Workout Header
        Container(
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  IconPath.dumbbell,
                  color: Colors.black,
                  height: 20,
                  width: 20,
                )
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Full Body Strength',
                  style: getTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
                  Dropdowncard(),
            ],
          ),
        ),

        SizedBox(height: 8),

        // Add Plan Button
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: InkWell(
            onTap: (){
              showMenu(
                shape: ShapeBorder.lerp(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  0.5,
                ),
                color: AppColors.primaryBackground,
                context: context,
                position: RelativeRect.fromLTRB(0, 250, 0, 0),
                items: [
                  PopupMenuItem(
                    child: InkWell(
                      onTap: () {
                        Get.to(AddPlanScreen());
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBackground,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        padding: EdgeInsets.all(8),
                        child: Text('New Plan'),
                      ),
                    ),
                  ),
                   PopupMenuItem(
                    child: InkWell(
                      onTap: () {
                        Get.to(CreateWorkout());
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBackground,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        padding: EdgeInsets.all(8),
                        child: Text('Rest Day'),
                      ),
                    ),
                  ),
                  
                  
                  
                  ]);
              








            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.add, color: AppColors.textPrimary, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Add Plan',
                    style: getTextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Empty Space
        Expanded(child: Container(color: AppColors.primaryBackground)),
      ],
    ),
  );
}
