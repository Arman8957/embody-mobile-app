import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WeightChart extends StatelessWidget {
  const WeightChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 343,
      height: 176,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFFF3F4F6), // Background color
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Row(
                  children: [
                    Icon(Icons.monitor_weight, color: Colors.green, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Weight",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color(0xFF3F3F46), // Hex color #3F3F46
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.arrow_forward, color: Colors.blue, size: 14), // Icon comes first
                    SizedBox(width: 4),
                    Text("Stable", style: TextStyle(color: Colors.blue, fontSize: 12)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Weight and Date
            const Text("69.0 kg", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const Text("(Yesterday)", style: TextStyle(color: Colors.grey, fontSize: 12)),

            const SizedBox(height: 16),

            Expanded(
              child: LineChart(
                LineChartData(
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(show: false),
                  gridData: FlGridData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        FlSpot(0, 120.8),
                        FlSpot(1, 69.0),
                        FlSpot(2, 69.2),
                        FlSpot(3, 120.2),
                        FlSpot(4, 20.1),
                        FlSpot(5, 69.0),
                        FlSpot(6, 60.8),
                      ],
                      isCurved: false,
                      color: Colors.blue,
                      barWidth: 2,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 4,
                            color: Colors.white,            // Dot fill color
                            strokeWidth: 3,                 // Border thickness
                            strokeColor: Colors.blue,       // Border color
                          );
                        },
                      ),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Divider
            Container(
              height: 1,
              color: Color(0xFFD2D6DB),
              margin: const EdgeInsets.symmetric(vertical: 4),
            ),

            // Add Today + BMI row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "+ Add Today",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3F3F46), // Hex color #3
                    fontSize: 14,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontFamily: 'default'),
                    children: [
                      const TextSpan(
                        text: "BMI: ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF3F3F46),
                        ),
                      ),
                      const TextSpan(
                        text: "20.1 kg/m² ",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Color(0xFF3F3F46),
                        ),
                      ),
                      const TextSpan(
                        text: "(Normal)",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Color(0xFF289744),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
