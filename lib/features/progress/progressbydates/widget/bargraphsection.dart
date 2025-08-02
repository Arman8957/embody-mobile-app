import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class BarGraphSection extends StatefulWidget {
  const BarGraphSection({Key? key}) : super(key: key);

  @override
  State<BarGraphSection> createState() => _BarGraphSectionState();
}

class _BarGraphSectionState extends State<BarGraphSection> {
  int selectedTab = 0;

  final tabs = ['Duration', 'Volume', 'Reps'];
  final tabColors = [
    Colors.green,  // Duration
    Colors.blue,   // Volume
    Colors.purple, // Reps
  ];

  final barColors = [
    Colors.lightBlue,
    Colors.blue,
    Colors.lightGreen,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.amber,
  ];

  final barValues = [2.0, 2.5, 3.2, 4.0, 3.5, 5.2, 2.8];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343,
      height: 307,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB), // Background color #F9FAFB
        border: Border.all(color: const Color(0xFFD2D6DB)), // Border color #D2D6DB
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '120 hrs ',
                      style: TextStyle(
                        fontWeight: FontWeight.w700, // Bold
                        fontSize: 16,
                        color: Colors.black,         // Set color explicitly for TextSpan
                      ),
                    ),
                    TextSpan(
                      text: 'this week',
                      style: TextStyle(
                        fontWeight: FontWeight.w500, // Medium
                        fontSize: 12,
                        color: Colors.grey,          // Same color for consistency
                      ),
                    ),
                  ],
                ),
              ),
              _buildTabBar(),
            ],
          ),
          const SizedBox(height: 16),
          _buildBarChart(),
        ],
      ),
    );
  }
  Widget _buildTabBar() {
    return Container(

      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF2FDF6),
        borderRadius: BorderRadius.circular(8), // updated from 20 to 8
        border: Border.all(color: const Color(0xFFDEF7E4)), // updated color
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (index) {
          final isActive = selectedTab == index;
          return GestureDetector(
            onTap: () => setState(() => selectedTab = index),
            child: Container(

              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isActive ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(4), // updated from 16 to 8
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  color: isActive ? tabColors[index] : Colors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 10.5,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBarChart() {
    return Container(
      width: 319,
      height: 224,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12.75), // reduced vertical padding
      decoration: BoxDecoration(
        color: const Color(0xFFF6FCF8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          borderData: FlBorderData(
            show: true,
            border: const Border(
              left: BorderSide(color: Color(0xFFE0E0E0)),
              bottom: BorderSide(color: Color(0xFFE0E0E0)),
            ),
          ),
          gridData: FlGridData(
            show: true,
            horizontalInterval: 1,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) => FlLine(
              color: const Color(0xFFE0E0E0),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 30,
                getTitlesWidget: (value, _) => Text(
                  "${value.toInt()} hr",
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      days[value.toInt()],
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          barGroups: List.generate(7, (i) {
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: barValues[i],
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      barColors[i].withOpacity(0.3), // near bottom (whiter)
                      barColors[i].withOpacity(0.6), // middle
                      barColors[i].withOpacity(1.0), // top (darker)
                    ],
                  ),
                  width: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            );
          }),
          maxY: 6,
        ),
      ),
    );
  }
}
