// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/screens/addplan.dart';
import 'package:michaelcurranmc/features/workout/screens/Addexercise.dart';

class WorkflowCard extends StatelessWidget {
  const WorkflowCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.containercolor,
        border: Border.all(color: AppColors.greenbutton),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Barbell Bench Press",
                  style: getTextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Icon(Icons.more_horiz, color: AppColors.textPrimary, size: 32),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildrowitem(title: "SET"),
              _buildrowitem(title: "KM"),
              _buildrowitem(title: "TIME"),

              _buildrowcheckitem(),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildtimerbutton(),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildrowitem(title: "SET"),
              _buildrowitem(title: "KM"),
              _buildrowitem(title: "TIME"),

              _buildrowcheckitem(),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildbutton(
              onTap: () {
                Get.to(AddPlanScreen());
              },
              iconcolor: AppColors.textSecondary,
              textColor: AppColors.textColor,

              title: "Add Set",
              color: AppColors.textSecondary.withOpacity(0.3),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildbutton(
              onTap: () {
                Get.to(AddExercise());
              },
              iconcolor: AppColors.greenbutton,
              textColor: AppColors.greenbutton,

              title: "Add Exercise",
              color: AppColors.greenbutton,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildrowitem({
  required String? title,
  TextEditingController? titleController,
}) {
  return Column(
    children: [
      Text(
        title!,
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 50,
          height: 48,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: titleController,
            decoration: InputDecoration(
              hintStyle: getTextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              border: InputBorder.none,
            ),
            style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
          ),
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
  required VoidCallback onTap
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
            SizedBox(width: 8),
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

Widget _buildtimerbutton() {
  return Container(
    height: 32,

    decoration: BoxDecoration(
      color: AppColors.button,

      borderRadius: BorderRadius.circular(8),
    ),
    child: Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "0:30:00",
            style: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildrowcheckitem() {
  return Column(
    children: [
      Column(
        children: [
          SvgPicture.asset(
            "assets/icons/right.svg",
            color: AppColors.greenbutton,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.textSecondary.withOpacity(0.3),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: FittedBox(
                  child: Checkbox(
                    activeColor: AppColors.greenbutton,
                    checkColor: AppColors.textWhite,

                    value: true,
                    onChanged: (value) {},
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
