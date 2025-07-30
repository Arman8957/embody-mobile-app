import 'package:flutter/material.dart';

class BuildSummaryFilter extends StatelessWidget {
  final String filter;

  const BuildSummaryFilter({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    switch (filter) {
      case "1M":
        return const Text("Showing summary for the past 1 Month");
      case "3M":
        return const Text("Showing summary for the past 3 Months");
      case "1Y":
        return const Text("Showing summary for the past 1 Year");
      case "All":
        return const Text("Showing summary for All Time");
      default:
        return const SizedBox.shrink();
    }
  }
}
