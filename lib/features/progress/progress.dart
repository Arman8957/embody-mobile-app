import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:michaelcurranmc/features/progress/progressbydates/progress_by_dates.dart';
=======
import 'package:michaelcurranmc/features/progress/progressbydates/screen/progress_by_dates.dart';
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';

class Progres extends StatelessWidget {
  const Progres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
<<<<<<< HEAD
        child: CoustomAppbar(
          title: "My Progress",

        ), // Always show on top
=======
        child: CoustomAppbar(), // Always show on top
>>>>>>> 269e7278eecb92c3305a7e333be7e09f2ff261ec
      ),
      body: const ProgressByDates(), // Show content only
    );
  }
}
