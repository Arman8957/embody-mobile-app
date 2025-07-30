// lib/features/progress/progressbydates/widget/musclegroupbox.dart
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../screen/bodyprogress.dart';

class MuscleGroupProgressCard extends StatelessWidget {
  const MuscleGroupProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.fitness_center, color: Colors.green),
            SizedBox(width: 8),
            Text(
              'Muscle Group Progress',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Color(0xFF18181B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const _MuscleGroupBox(muscleGroup: 'Chest'),
        const _MuscleGroupBox(muscleGroup: 'Back'),
        const _MuscleGroupBox(muscleGroup: 'Leg'),
        const _MuscleGroupBox(muscleGroup: 'Arm'),
      ],
    );
  }
}

class _MuscleGroupBox extends StatelessWidget {
  final String muscleGroup;

  const _MuscleGroupBox({required this.muscleGroup});

  List<FlSpot> _generateRandomProgressData() {
    final random = Random();
    return List.generate(7, (index) => FlSpot(
      index.toDouble(),
      5 + random.nextDouble() * 2,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F4F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                muscleGroup,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF18181B),
                ),
              ),
            ),
            SizedBox(
              width: 150,
              height: 40,
              child: LineChart(
                LineChartData(
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: _generateRandomProgressData(),
                      isCurved: true,
                      barWidth: 2,
                      color: const Color(0xFF22C55E),
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF18181B)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BodyProgressScreen(),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
