import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:michaelcurranmc/features/progress/progressbydates/controller/progress_by_dates_api.dart';

import '../widget/bargraphsection.dart';

class ProgressByDates extends StatefulWidget {
  const ProgressByDates({super.key});

  @override
  State<ProgressByDates> createState() => _ProgressByDatesState();
}

class _ProgressByDatesState extends State<ProgressByDates> {
  late Future<List<ActivityData>> _bodyCompFuture;

  @override
  void initState() {
    super.initState();
    _bodyCompFuture = fetchBodyCompositionData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // <-- Set background color here
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _weekMonthToggle(),
              const SizedBox(height: 16),
              _timeFilter(),
              const SizedBox(height: 16),
              _summaryCards(),
              const SizedBox(height: 16),
              _weightChart(),
              const SizedBox(height: 16),
              BarGraphSection(),
              const SizedBox(height: 16),
              FutureBuilder<List<ActivityData>>(
                future: _bodyCompFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return const Text('Failed to load body composition data.');
                  } else {
                    return _bodyComposition(snapshot.data!);
                  }
                },
              ),
              const SizedBox(height: 16),
              _personalRecords(),
              const SizedBox(height: 16),
              _recentMilestones(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _weekMonthToggle() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: const [
                Text("Week", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Divider(thickness: 2, color: Colors.green, height: 0),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: const [
                Text("Month", style: TextStyle(color: Colors.black54)),
                SizedBox(height: 4),
                Divider(thickness: 2, color: Colors.transparent, height: 0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: ["1M", "3M", "1Y", "All"].map((e) {
        return Chip(
          label: Text(e),
          backgroundColor: e == "1M" ? Colors.green[100] : Colors.grey[200],
        );
      }).toList(),
    );
  }

  Widget _summaryCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _statCard("🏋️‍♂️", "250", "Workouts", Colors.red[100]),
        _statCard("🔥", "12 Days", "Streak", Colors.green[100]),
        _statCard("📦", "120 KG", "Volume", Colors.blue[100]),
        _statCard("📍", "55 KM", "Distance", Colors.orange[100]),
      ],
    );
  }

  Widget _statCard(String emoji, String value, String label, Color? color) {
    return Container(
      width: 80,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _weightChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Weight", style: TextStyle(fontWeight: FontWeight.bold)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("69.0 kg", style: TextStyle(fontSize: 16)),
            Text("Stable", style: TextStyle(color: Colors.blue)),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: LineChart(
            LineChartData(
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(show: false),
              gridData: FlGridData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [FlSpot(0, 69), FlSpot(1, 69.2), FlSpot(2, 69)],
                  isCurved: true,
                  color: Colors.green,
                  dotData: FlDotData(show: false),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _bodyComposition(List<ActivityData> data) {
    return SizedBox(
      width: 343,
      height: 234,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB), // ✅ Updated background color
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFD2D6DB), // ✅ Updated border color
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
                    sections: data.map((e) => PieChartSectionData(
                      color: e.color,
                      value: e.percentage,
                      title: '',
                      radius: 40,
                    )).toList(),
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

  Widget _personalRecords() {
    final records = [
      {"title": "Bench Press", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
      {"title": "Squat", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
      {"title": "Deadlift", "value": "50 KG", "date": "Tuesday, May 27, 2025"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Personal Records",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        ...records.map((rec) {
          return Container(
            width: 343,
            height: 68,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rec['title']!,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rec['date']!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      rec['value']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2CBD50), // ✅ Green color
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "(1 rep)",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500, // Mobile/Medium
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _recentMilestones() {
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
            color: Color(0xFFF6FCF8), // ✅ Background green
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xFFA4E0B3),
            width: 1,
            )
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
                    color: Color(0xFF1C552A), // ✅ Text color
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
            color: Color(0xFFEFF8FF), // ✅ Updated background color
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Color(0xFF84CAFF), // ✅ Border color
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
                    color: Color(0xFF1849A9), // ✅ Text color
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
