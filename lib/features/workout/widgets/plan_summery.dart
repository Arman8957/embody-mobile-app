// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/workout/controllers/workoutcontroller.dart';


class PlanSummery extends StatefulWidget {
  const PlanSummery({super.key});

  @override
  _PlanSummeryState createState() => _PlanSummeryState();
}

class _PlanSummeryState extends State<PlanSummery> {
Workoutcontroller workoutcontroller = Get.put(Workoutcontroller());

  bool _addToPlan = false, _saveAsTemplate = false;
  final _dateController = TextEditingController(text: '24 June 025');

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  Widget _stat(String value, String label) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: 4),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    ],
  );

  Widget _checkbox(String text, bool value, Function(bool?) onChanged) => Row(
    children: [
      Container(
        height: MediaQuery.of(context).size.height * 0.02,
        width: MediaQuery.of(context).size.height * 0.02,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.checkboxColor, // Fixed green border color
            width: 2, // Adjust the thickness of the border
          ),
          borderRadius: BorderRadius.circular(4), // Rounded corners
        ),
        child: Checkbox(
          value: value,
          onChanged: onChanged,
          checkColor:
              AppColors.checkboxColor, // Color of the check mark when checked
          activeColor:
              AppColors.primaryBackground, // Color of the checkbox when checked
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          side: BorderSide.none, // Remove the default border of the checkbox
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    ],
  );
  @override
  Widget build(context) => Dialog(
    backgroundColor: Colors.transparent,
    child: SingleChildScrollView(
      child: Container(

width: double.infinity,
     
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Plan Summary:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close, size: 24, color: Colors.black54),
                ),
              ],
            ),
      
            SizedBox(height: 24),
      
            // Success icon
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.orrengecontainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check, color: Colors.white, size: 32),
            ),
      
            SizedBox(height: 16),
      
            // Text
            Text(
              'Plan Created',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'You have successfully completed your Today\'s first workout',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
      
            SizedBox(height: 24),
      
            // Workout details card
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.greenbutton),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Full Body Strength',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'Tuesday, May 27, 2025',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _stat('2', 'Exes'),
                      _stat('6', 'Sets'),
                      _stat('50', 'Reps'),
                      _stat('50 mins', 'Duration'),
                      _stat('2.78 KG', 'Volume'),
                    ],
                  ),
                ],
              ),
            ),
      
            SizedBox(height: 20),
      
            // Checkboxes
            _checkbox(
              'Add to Plan',
              _addToPlan,
              (value) => setState(() => _addToPlan = value ?? false),
            ),
      
            SizedBox(height: 16),
      
            _checkbox(
              'Save As A Template',
              _saveAsTemplate,
              (value) => setState(() => _saveAsTemplate = value ?? false),
            ),
      
            SizedBox(height: 24),
      
            // Share button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  workoutcontroller.showPlanSummery(context);
      
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Workout shared!')));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.orrengecontainer,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Share',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// Show dialog function
