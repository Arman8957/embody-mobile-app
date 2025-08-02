// ignore_for_file: camel_case_types, non_constant_identifier_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutcontroller.dart';
import 'package:michaelcurranmc/features/workout/screens/create_plan.dart';
import 'package:michaelcurranmc/features/workout/screens/create_restday.dart';
import 'package:michaelcurranmc/features/workout/screens/create_workout.dart';
import 'package:michaelcurranmc/features/workout/widgets/custom_calender.dart';
import 'package:michaelcurranmc/features/workout/widgets/workout_tabbar.dart';

class Workout_page extends StatelessWidget {
  const Workout_page({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: CoustomAppbar(title: "Workout"),

        body: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(child: _CalendarHeaderWidget(context)),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Divider(color: Colors.grey.shade300, height: 1),
                  ),
                  CustomCalendarWidget(),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Text(
                          "Workout",
                          style: getTextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D3748),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _CustomButtonWidget(
                            onTap: () {
                              Get.to(CreateWorkout());
                            },
                            title: "Start An Instant Workout",
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    color: AppColors.backgroundLight,
                    child: TabBar(
                      labelColor: AppColors.logoBg,
                      unselectedLabelColor: AppColors.blackText,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.primaryBackground,
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      indicatorPadding: EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 6,
                      ),
                      indicatorWeight: 2,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: [
                        Tab(text: 'Plans'),
                        Tab(text: 'Tamplates'),
                        Tab(text: 'History'),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.50,

                child: WorkoutTabbar(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _CalendarHeaderWidget(BuildContext context) {
  final Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.fromARGB(255, 248, 250, 248),
          Color.fromARGB(255, 248, 250, 248),
          Color.fromARGB(255, 236, 255, 243),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Calendar',
          style: getTextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2D3748),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF48BB78), Color(0xFF38A169)],
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF38A169).withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: InkWell(
            onTap: () {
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
                position: RelativeRect.fromLTRB(200, 180, 0, 20),
                items: [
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
                        child: Text('Workout'),
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    child: InkWell(
                      onTap: () {
                        Get.to(CreatePlan());
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBackground,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        padding: EdgeInsets.all(8),
                        child: Text('Plan'),
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    child: InkWell(
                      onTap: () {
                        workoutcontroller.showRestDayDialog(context);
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
                ],
                elevation: 8.0,
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'New',
                    style: getTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _CustomButtonWidget({
  required VoidCallback onTap,
  required String title,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      alignment: Alignment.center,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.success, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, size: 18, color: AppColors.success),
          SizedBox(width: 4),
          Text(
            title,
            style: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF48BB78),
            ),
          ),
        ],
      ),
    ),
  );
}
