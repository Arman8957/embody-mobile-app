// ignore_for_file: library_private_types_in_public_api, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:michaelcurranmc/features/workout/controllers/workout_controller.dart';
import 'package:michaelcurranmc/features/workout/widgets/share_workout.dart';


class CongratulationsDialog extends StatefulWidget {
  const CongratulationsDialog({super.key});

  @override
  _CongratulationsDialogState createState() => _CongratulationsDialogState();
}

class _CongratulationsDialogState extends State<CongratulationsDialog>
    with TickerProviderStateMixin {
      final Workoutcontroller workoutcontroller =Get.put(Workoutcontroller());
  late AnimationController _controller;
  late Animation<double> _scale, _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _controller, curve: Interval(0.5, 1));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: Container(
            width: 300,
            margin: EdgeInsets.all(24),
            padding: EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Add Lottie animation inside the column
            Lottie.asset(
              'assets/icons/congratulations.json', // Path to your Lottie file
              width: 200,  // Customize size
              height: 100, // Customize size
              fit: BoxFit.cover, // Fit the animation within bounds
            ),
                SvgPicture.asset('assets/icons/congratulation.svg', height: 64, width: 64),
                SizedBox(height: 24),
                FadeTransition(
                  opacity: _fade,
                  child: Column(
                    children: [
                      Text(
                        'Congratulations!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Pushing limits and setting new standards. Awesome PB!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF6B7280),
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            workoutcontroller.showWorkoutSummaryDialog(context);
                           
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF4ADE80),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Ok',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

