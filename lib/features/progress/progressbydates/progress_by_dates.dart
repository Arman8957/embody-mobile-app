import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ProgressByDates extends StatelessWidget {
  const ProgressByDates({super.key});


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
          _bodyComposition(),
          const SizedBox(height: 16),
          _barGraphSection(),
          const SizedBox(height: 16),
          _activityPieChart(),
          const SizedBox(height: 16),
          _personalRecords(),
          const SizedBox(height: 16),
          _recentMilestones(),
        ],
      ),
    );
  }

  Widget _weekMonthToggle() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: const [
                Text(
                  "Week",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Divider(thickness: 2, color: Colors.green, height: 0),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: const [
                Text(
                  "Month",
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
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
      children: ["1M", "3M", "1Y", "All"]
          .map((e) => Chip(
        label: Text(e),
        backgroundColor: e == "1M" ? Colors.green[100] : Colors.grey[200],
      ))
          .toList(),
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

  Widget _bodyComposition() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Body Composition", style: TextStyle(fontWeight: FontWeight.bold)),
        const Text("Gaining Muscle", style: TextStyle(color: Colors.green)),
        const SizedBox(height: 8),
        _lineGraphPlaceholder("Muscle", Colors.blue),
        const SizedBox(height: 8),
        _lineGraphPlaceholder("Fat", Colors.red),
      ],
    );
  }

  Widget _lineGraphPlaceholder(String label, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: color)),
        SizedBox(
          height: 60,
          child: LineChart(
            LineChartData(
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(show: false),
              gridData: FlGridData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [FlSpot(0, 1), FlSpot(1, 2), FlSpot(2, 1.8)],
                  isCurved: true,
                  color: color,
                  dotData: FlDotData(show: false),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _barGraphSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("120 Hrs this week"),
        const Text("Duration • Volume • Reps", style: TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 8),
        SizedBox(
          height: 140,
          child: BarChart(
            BarChartData(
              borderData: FlBorderData(show: false),
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      const days = ["M", "T", "W", "T", "F", "S"];
                      return Text(days[value.toInt()]);
                    },
                  ),
                ),
              ),
              barGroups: List.generate(6, (i) {
                return BarChartGroupData(x: i, barRods: [
                  BarChartRodData(toY: (i + 1) * 1.5, color: Colors.green, width: 12),
                ]);
              }),
            ),
          ),
        ),
      ],
    );
  }

  Widget _activityPieChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Activity Breakdown"),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(value: 35, color: Colors.green, title: "Gym"),
                PieChartSectionData(value: 25, color: Colors.blue, title: "Run"),
                PieChartSectionData(value: 40, color: Colors.red, title: "Bike"),
              ],
              sectionsSpace: 2,
              centerSpaceRadius: 30,
            ),
          ),
        ),
      ],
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
        const Text("Personal Records", style: TextStyle(fontWeight: FontWeight.bold)),
        ...records.map((rec) => ListTile(
          title: Text(rec['title']!),
          subtitle: Text(rec['date']!),
          trailing: Text(rec['value']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        )),
      ],
    );
  }

  Widget _recentMilestones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Recent Milestone", style: TextStyle(fontWeight: FontWeight.bold)),
        ListTile(
          leading: Icon(Icons.star, color: Colors.green),
          title: Text("New PR! Deadlift: 110 KG. Keep it up!"),
        ),
        ListTile(
          leading: Icon(Icons.emoji_events, color: Colors.blue),
          title: Text("Streak! 10 Workout Streak Achieved!"),
        ),
      ],
    );
  }
}
