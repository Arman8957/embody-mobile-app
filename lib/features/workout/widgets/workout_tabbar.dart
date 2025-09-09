import 'package:flutter/material.dart';
import 'package:michaelcurranmc/features/workout/screens/history.dart';
import 'package:michaelcurranmc/features/workout/screens/plans_list.dart';
import 'package:michaelcurranmc/features/workout/screens/tamplates_list.dart';

class WorkoutTabbar extends StatelessWidget {
  const WorkoutTabbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.80,
      width: double.infinity,
      child: TabBarView(
        children: [Tamplateslist(), Tamplateslist(), Historylist()],
      ),
    );
  }
}
