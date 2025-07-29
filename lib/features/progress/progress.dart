import 'package:flutter/material.dart';


import 'package:michaelcurranmc/features/progress/progressbydates/screen/progress_by_dates.dart';

import 'package:michaelcurranmc/features/bottom_nav_bar/screen/bottom_nav_bar.dart';
import 'package:michaelcurranmc/core/common/widgets/coustom_app_bar.dart';

class Progres extends StatelessWidget {
  const Progres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CoustomAppbar(
          title: "My Progress",
        ), // Always show on top
      ),
      body: const ProgressByDates(), // Show content only
    );
  }
}
