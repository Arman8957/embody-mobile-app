import 'package:flutter/material.dart';

class WorkoutStep extends StatelessWidget {
  final String title;
  const WorkoutStep({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Row(
        children: [
          Image.asset('assets/icons/gym.png', width: 32, height: 32),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
