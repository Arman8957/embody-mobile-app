import 'package:flutter/material.dart';
import 'time_filter.dart';

class TimeFilterDemo extends StatefulWidget {
  const TimeFilterDemo({super.key});

  @override
  State<TimeFilterDemo> createState() => _TimeFilterDemoState();
}

class _TimeFilterDemoState extends State<TimeFilterDemo> {
  String _selected = "1M";

  void _onTimeFilterTap(String value) {
    setState(() {
      _selected = value;
    });
  }

  String getSummary(String range) {
    switch (range) {
      case "1M":
        return "Summary for the past 1 month: 📅\n- Revenue: \$5,000\n- Users: 1,200\n- Growth: +8%";
      case "3M":
        return "Summary for the past 3 months: 📊\n- Revenue: \$14,000\n- Users: 3,800\n- Growth: +15%";
      case "1Y":
        return "Summary for the past 1 year: 📆\n- Revenue: \$50,000\n- Users: 15,000\n- Growth: +45%";
      case "All":
        return "All-time summary: 🌐\n- Revenue: \$120,000\n- Users: 40,000\n- Growth: +120%";
      default:
        return "No summary available.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final summary = getSummary(_selected);

    return Scaffold(
      appBar: AppBar(title: const Text("Time Filter Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: TimeFilter(
                selected: _selected,
                onTap: _onTimeFilterTap,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              summary,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
