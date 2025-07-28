import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/workout/widgets/custom_calender.dart';

class Workout extends StatelessWidget {
  const Workout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: CustomCalendarWidget());
  }
}
