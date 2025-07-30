import 'package:flutter/material.dart';
import 'stat_card.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        SizedBox(
          width: 163.5,
          height: 120,
          child: StatCard(
            emoji: "🏋️‍♂️",
            value: "250",
            label: "Workouts",
            color: Colors.redAccent,
          ),
        ),
        SizedBox(
          width: 163.5,
          height: 120,
          child: StatCard(
            emoji: "🔥",
            value: "12 Days",
            label: "Streak",
            color: Colors.greenAccent,
          ),
        ),
        SizedBox(
          width: 163.5,
          height: 120,
          child: StatCard(
            emoji: "📦",
            value: "120 KG",
            label: "Volume",
            color: Colors.blueAccent,
          ),
        ),
        SizedBox(
          width: 163.5,
          height: 120,
          child: StatCard(
            emoji: "📍",
            value: "55 KM",
            label: "Distance",
            color: Colors.orangeAccent,
          ),
        ),
      ],
    );
  }
}
