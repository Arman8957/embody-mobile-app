import 'package:flutter/material.dart';

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.fitness_center, size: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Full Body Strength", style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text("Created By @jamesfisher", style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 8),
                Text("2 exes, 5 sets, 120 reps", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                'assets/icons/homesearchworkout.png',
                width: 32,
                height: 32,
              ),
              const SizedBox(height: 19),
              const Text(
                "Duration: 60 mins",
                style: TextStyle(fontSize: 12, color: Colors.blue),
              ),
            ],

          ),
        ],
      ),
    );
  }
}
