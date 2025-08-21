import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil

class BarGraphSection extends StatefulWidget {
  const BarGraphSection({Key? key}) : super(key: key);

  @override
  State<BarGraphSection> createState() => _BarGraphSectionState();
}

class _BarGraphSectionState extends State<BarGraphSection> {
  int selectedTab = 0;

  final tabs = ['Duration', 'Volume', 'Reps'];
  final tabColors = [
    Colors.green, // Duration
    Colors.blue, // Volume
    Colors.purple, // Reps
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w, // Responsive width
      height: 307.h, // Responsive height
      padding: EdgeInsets.all(16.w), // Responsive padding
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        border: Border.all(color: const Color(0xFFD2D6DB)),
        borderRadius: BorderRadius.circular(16.r), // Responsive border radius
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 6.r, // Responsive blur radius
            offset: Offset(0, 2.h), // Responsive offset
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
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp, // Responsive font size
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: 'this week',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp, // Responsive font size
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              _buildTabBar(),
            ],
          ),
          SizedBox(height: 16.h), // Responsive vertical spacing
          _buildBarChart(),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: EdgeInsets.all(3.w), // Responsive padding
      decoration: BoxDecoration(
        color: const Color(0xFFF2FDF6),
        borderRadius: BorderRadius.circular(8.r), // Responsive border radius
        border: Border.all(color: const Color(0xFFDEF7E4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (index) {
          final isActive = selectedTab == index;
          return GestureDetector(
            onTap: () => setState(() => selectedTab = index),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 4.h,
              ), // Responsive padding
              decoration: BoxDecoration(
                color: isActive ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(
                  4.r,
                ), // Responsive border radius
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  color: isActive ? tabColors[index] : Colors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 10.sp, // Responsive font size
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBarChart() {
    final Map<String, List<double>> tabData = {
      'Duration': [2.0, 2.5, 3.2, 4.0, 3.5, 5.2, 2.8],
      'Volume': [150.0, 180.0, 210.0, 195.0, 250.0, 220.0, 175.0],
      'Reps': [20.0, 25.0, 30.0, 28.0, 35.0, 40.0, 32.0],
    };

    final Map<String, List<Color>> tabBarColors = {
      'Duration': [
        Colors.lightBlue,
        Colors.blue,
        Colors.lightGreen,
        Colors.green,
        Colors.orange,
        Colors.red,
        Colors.amber,
      ],
      'Volume': List.filled(7, Colors.blue),
      'Reps': List.filled(7, Colors.purple),
    };

    final currentTabName = tabs[selectedTab];
    final currentValues = tabData[currentTabName]!;
    final currentColors = tabBarColors[currentTabName]!;
    double maxY;
    String yAxisLabel;
    double horizontalInterval;

    switch (selectedTab) {
      case 0: // Duration
        maxY = 6.0;
        yAxisLabel = 'hr';
        horizontalInterval = 1.0;
        break;
      case 1: // Volume
        maxY = 300.0;
        yAxisLabel = '';
        horizontalInterval = 50.0;
        break;
      case 2: // Reps
        maxY = 50.0;
        yAxisLabel = '';
        horizontalInterval = 10.0;
        break;
      default:
        maxY = 6.0;
        yAxisLabel = 'hr';
        horizontalInterval = 1.0;
    }

    return Container(
      width: 319.w, // Responsive width
      height: 224.h, // Responsive height
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 12.75.h,
      ), // Responsive padding
      decoration: BoxDecoration(
        color: const Color(0xFFF6FCF8),
        borderRadius: BorderRadius.circular(16.r), // Responsive border radius
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6.r, // Responsive blur radius
            offset: Offset(0, 2.h), // Responsive offset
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
            horizontalInterval: horizontalInterval,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) =>
                const FlLine(color: Color(0xFFE0E0E0), strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: horizontalInterval,
                reservedSize: 30.w, // Responsive reserved size
                getTitlesWidget: (value, _) => Text(
                  "${value.toInt()} $yAxisLabel",
                  style: TextStyle(fontSize: 10.sp), // Responsive font size
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = [
                    'Sun',
                    'Mon',
                    'Tue',
                    'Wed',
                    'Thu',
                    'Fri',
                    'Sat',
                  ];
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h), // Responsive padding
                    child: Text(
                      days[value.toInt()],
                      style: TextStyle(fontSize: 10.sp), // Responsive font size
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
                  toY: currentValues[i],
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      currentColors[i].withOpacity(0.3),
                      currentColors[i].withOpacity(0.6),
                      currentColors[i].withOpacity(1.0),
                    ],
                  ),
                  width: 14.w, // Responsive bar width
                  borderRadius: BorderRadius.circular(
                    4.r,
                  ), // Responsive border radius
                ),
              ],
            );
          }),
          maxY: maxY,
        ),
      ),
    );
  }
}
