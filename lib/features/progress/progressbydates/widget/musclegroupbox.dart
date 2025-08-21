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
            SizedBox(width: 8),
            Text(
              'Muscle Group Progress',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: Color(0xFF18181B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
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
    return List.generate(
      7,
      (index) => FlSpot(index.toDouble(), 5 + random.nextDouble() * 2),
    );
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
            // Changed from a Row to a Column to place the icon above the text
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon placed at the top of the column
                Image.asset(
                  'assets/icons/progress${muscleGroup.toLowerCase()}.png',
                  width: 32, // Set the width to 32
                  height: 32, // Set the height to 32
                ),
                const SizedBox(
                  height: 4,
                ), // Small spacing between icon and text
                // Text placed below the icon
                Text(
                  muscleGroup,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12, // Adjusted font size for better fit
                    color: Color(0xFF18181B),
                  ),
                ),
              ],
            ),
            const SizedBox(
              width: 16,
            ), // Spacing between the icon/text column and the chart
            Expanded(
              child: SizedBox(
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
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Color(0xFF18181B),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BodyProgressScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
