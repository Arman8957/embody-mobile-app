// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/screens/workout_summery.dart';
import 'package:michaelcurranmc/features/workout/widgets/congratulations_card.dart';
import 'package:michaelcurranmc/features/workout/widgets/workflow_card.dart';

class WorkoutActivityPage extends StatefulWidget {
  const WorkoutActivityPage({super.key});

  @override
  _WorkoutActivityPageState createState() => _WorkoutActivityPageState();
}

class _WorkoutActivityPageState extends State<WorkoutActivityPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  List<Map<String, dynamic>> exercises = [
    {
      'name': 'Barbell Bench Press',
      'sets': [
        {'set': 1, 'km': '10 KM', 'time': '1:00:00', 'completed': true},
        {'set': 2, 'km': '10 KM', 'time': '1:00:00', 'completed': false},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitleSection(),
              SizedBox(height: 20),
              _buildDescriptionSection(),
              SizedBox(height: 30),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: WorkflowCard(
                     
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() => AppBar(
    backgroundColor: AppColors.primaryBackground,
    elevation: 0,
    leading: IconButton(
      icon: Icon(Icons.keyboard_arrow_down, color: AppColors.textPrimary),
      onPressed: () {
        Get.back(); 
      },
    ),
    title: Text(
      '00:00',
      style: getTextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    ),
    centerTitle: true,
    actions: [
      Container(
        margin: EdgeInsets.only(right: 16, top: 8, bottom: 8),
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.success,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
        child: TextButton(
          onPressed: () {
            Get.to(CongratulationsDialog());
          },
          child: Text(
            'Finish',
            style: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        ),
      ),
    ],
  );

  Widget _buildTitleSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Title your activity',
        style: getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      SizedBox(height: 8),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          controller: _titleController,
          decoration: InputDecoration(
            hintText: 'e.g., Morning Run, Gym Session',
            hintStyle: getTextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
            border: InputBorder.none,
          ),
          style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
        ),
      ),
    ],
  );

  Widget _buildDescriptionSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(
            Icons.check_box_outline_blank,
            size: 18,
            color: AppColors.textSecondary,
          ),
          SizedBox(width: 8),
          Text(
            'Description (Optional)',
            style: getTextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
      SizedBox(height: 8),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          controller: _descriptionController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'e.g., Morning Run, Gym Session',
            hintStyle: getTextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
            border: InputBorder.none,
          ),
          style: getTextStyle(fontSize: 14, color: AppColors.textPrimary),
        ),
      ),
    ],
  );
}
