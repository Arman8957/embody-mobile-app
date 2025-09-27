import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:michaelcurranmc/features/progress/model/chart_model.dart';
import 'package:michaelcurranmc/features/progress/progressbydates/widget/progress_shimmer.dart';

import 'package:michaelcurranmc/features/progress/services/progress_services.dart';
import 'package:shimmer/shimmer.dart';

class BarGraphSection extends StatefulWidget {
  const BarGraphSection({super.key});

  @override
  State<BarGraphSection> createState() => _BarGraphSectionState();
}

class _BarGraphSectionState extends State<BarGraphSection> {
  int selectedTab = 0;
  final ProgressService _progressService = ProgressService();
  late Future<WeeklyMetricsModel> _weeklyMetricsFuture;

  final tabs = ['Duration', 'Volume', 'Reps'];
  final tabColors = [
    Colors.green, // Duration
    Colors.blue, // Volume
    Colors.purple, // Reps
  ];
  
  // Day labels used for the X-axis
  final List<String> days = const [
    'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'
  ];

  @override
  void initState() {
    super.initState();
    _weeklyMetricsFuture = _progressService.fetchWeeklyMetrics();
  }

  void _handleTabChange(int index) {
    setState(() {
      selectedTab = index;
    });
  }

  // Helper to extract the list of values for the current selected tab
  List<double> _getCurrentValues(WeeklyMetricsModel data) {
    switch (selectedTab) {
      case 0: // Duration (in minutes)
        return data.weeklyMetrics.map((m) => m.duration).toList();
      case 1: // Volume
        return data.weeklyMetrics.map((m) => m.volume).toList();
      case 2: // Reps
        return data.weeklyMetrics.map((m) => m.reps.toDouble()).toList();
      default:
        return data.weeklyMetrics.map((m) => m.duration).toList();
    }
  }

  // Helper to get the total summary value for the rich text header
  String _getTotalSummary(WeeklyMetricsModel data) {
    switch (selectedTab) {
      case 0: // Duration (in hours)
        return "${data.totalHoursThisWeek.toStringAsFixed(1)} hrs";
      case 1: // Volume
        return "${data.totalVolume.toStringAsFixed(0)} KG";
      case 2: // Reps
        return "${data.totalReps.toStringAsFixed(0)} reps";
      default:
        return "${data.totalHoursThisWeek.toStringAsFixed(1)} hrs";
    }
  }


  @override
  Widget build(BuildContext context) {
    return FutureBuilder<WeeklyMetricsModel>(
      future: _weeklyMetricsFuture,
      builder: (context, snapshot) {
        
        // --- 1. Loading State ---
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: 343.w, 
            height: 318.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFFD2D6DB)),
            ),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              period: const Duration(seconds: 2),
              child: Container(
                width: 343.w,
                height: 318.h,
                color: Colors.white,
              ),
            ),
          );
        }

        // --- 2. Error State ---
        if (snapshot.hasError) {
          return Container(
            width: 343.w, 
            height: 318.h,
            alignment: Alignment.center,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFFD2D6DB)),
            ),
            child: Text(
              'Error loading chart data: ${snapshot.error.toString().split(':')[0]}',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red, fontSize: 14.sp),
            ),
          );
        }

        // --- 3. Success State ---
        if (snapshot.hasData) {
          final data = snapshot.data!;
          final totalSummaryText = _getTotalSummary(data);

          return Container(
            width: 343.w, // Responsive width
            height: 318.h, // Responsive height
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
                            text: totalSummaryText, // Dynamic Total Value
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16.sp, // Responsive font size
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: ' this week',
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
                // Pass the fetched data to the chart builder
                _buildBarChart(data),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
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
            onTap: () => _handleTabChange(index), // Use the new handler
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

  // Updated to accept data
  Widget _buildBarChart(WeeklyMetricsModel data) {
    // 1. Get dynamic values
    final currentValues = _getCurrentValues(data);

    // 2. Determine Max Y and Interval dynamically
    double maxValue = currentValues.reduce((a, b) => a > b ? a : b);
    
    // Ensure maxY is slightly higher than the max value for padding
    double maxY = (maxValue * 1.2).ceilToDouble(); 
    if (maxY == 0) maxY = 50.0; // Prevent division by zero if all values are 0 (e.g., if max is 0, set a default cap)

    // Set intervals based on typical range, but ensure it's not too small
    double horizontalInterval;
    String yAxisLabel;

    if (selectedTab == 0) {
      // Duration (in minutes)
      yAxisLabel = 'min';
      horizontalInterval = (maxY / 4).ceilToDouble(); // 4 intervals
    } else if (selectedTab == 1) {
      // Volume
      yAxisLabel = 'KG';
      horizontalInterval = (maxY / 5).ceilToDouble(); // 5 intervals
    } else {
      // Reps
      yAxisLabel = 'reps';
      horizontalInterval = (maxY / 5).ceilToDouble(); // 5 intervals
    }
    
    // Ensure minimum interval size if calculated is too small
    if (horizontalInterval < 1.0) horizontalInterval = 1.0;


    // Define colors for the bar rod (using the selected tab color)
    final barColor = tabColors[selectedTab];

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
                  // Show whole numbers or one decimal place based on value
                  "${value.toStringAsFixed(0)} $yAxisLabel", // Always show as whole numbers for Volume/Reps
                  style: TextStyle(fontSize: 10.sp), // Responsive font size
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h), // Responsive padding
                    child: Text(
                      data.weeklyMetrics[value.toInt()].day, // Use API day label
                      style: TextStyle(fontSize: 10.sp), // Responsive font size
                    ),
                  );
                },
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          barGroups: List.generate(currentValues.length, (i) {
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: currentValues[i],
                  // Use a consistent gradient based on the selected tab color (e.g., all blue for Volume)
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      barColor.withOpacity(0.3),
                      barColor.withOpacity(0.6),
                      barColor.withOpacity(1.0),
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
