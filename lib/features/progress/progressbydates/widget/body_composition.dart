import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controller/progress_by_dates_api.dart'; // adjust if path is different

class BodyComposition extends StatelessWidget {
  final List<ActivityData> data;

  const BodyComposition({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 343,
      height: 234,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFD2D6DB),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Activity Breakdown",
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...data.map((activity) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: activity.color,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "${activity.title}: ${activity.percentage.toStringAsFixed(1)}%",
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 120,
                child: PieChart(
                  PieChartData(
                    sections: data
                        .map(
                          (e) => PieChartSectionData(
                        color: e.color,
                        value: e.percentage,
                        title: '',
                        radius: 40,
                      ),
                    )
                        .toList(),
                    sectionsSpace: 2,
                    centerSpaceRadius: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
