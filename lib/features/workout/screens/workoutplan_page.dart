import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class WorkoutPlanScreen extends StatelessWidget {
  const WorkoutPlanScreen({super.key});

  @override
  Widget build(context) => Scaffold(
    backgroundColor: Color(0xFFF5F5F5),
    appBar: AppBar(
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Icon(Icons.chevron_left, color: Colors.black),
      title: Row(children: [
        Icon(Icons.chevron_left, color: Colors.black, size: 16),
        Text('24 June 025', style: getTextStyle(color: Colors.black, fontSize: 16)),
        Icon(Icons.chevron_right, color: Colors.black, size: 16),
      ]),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 16, top: 8, bottom: 8),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.greenbutton, width: 1),
        
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text('Done', style: getTextStyle(color: AppColors.greenbutton, fontSize: 14)),
        ),
      ],
    ),
    body: Column(children: [
      // Workout Header
      Container(
        color: Colors.white,
        padding: EdgeInsets.all(16),
        child: Row(children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.fitness_center, color: Colors.black54, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(child: Text('Full Body Strength', style: getTextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
          Icon(Icons.more_vert, color: Colors.black54),
        ]),
      ),
      
      SizedBox(height: 8),
      
      // Add Plan Button
      Container(
        color: Colors.white,
        padding: EdgeInsets.all(16),
        child: Row(children: [
          Icon(Icons.add, color: AppColors.greenbutton, size: 20),
          SizedBox(width: 8),
          Text('Add Plan', style: getTextStyle(color: AppColors.greenbutton, fontSize: 16, fontWeight: FontWeight.w500)),
        ]),
      ),
      
      // Empty Space
      Expanded(child: Container(color: Color(0xFFF5F5F5))),
    ]),
  );
}