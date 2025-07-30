import 'package:flutter/material.dart';

class RecentMilestones extends StatelessWidget {
  const RecentMilestones({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recent Milestone",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Container(
          width: 343,
          height: 48,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF6FCF8),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFA4E0B3),
              width: 1,
            ),
          ),
          child: Row(
            children: const [
              SizedBox(width: 12),
              Icon(Icons.star, color: Color(0xFF1C552A)),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "New PR! Deadlift: 110 KG. Keep it up!",
                  style: TextStyle(
                    color: Color(0xFF1C552A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 343,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF8FF),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFF84CAFF),
              width: 1,
            ),
          ),
          child: Row(
            children: const [
              SizedBox(width: 12),
              Icon(Icons.emoji_events, color: Color(0xFF1849A9)),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Streak! 10 Workout Streak Achieved!",
                  style: TextStyle(
                    color: Color(0xFF1849A9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
