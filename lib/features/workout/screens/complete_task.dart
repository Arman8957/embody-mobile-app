// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/widgets/dropdown_card.dart';

class CompleteTask extends StatelessWidget {
  const CompleteTask({super.key});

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
              style: getTextStyle(
                color: AppColors.greenbutton,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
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
              Icon(Icons.check_circle, color: Colors.green, size: 24),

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

        // Empty Space
        Expanded(child: Container(color: AppColors.primaryBackground)),
      ],
    ),
  );
}
