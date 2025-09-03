import 'package:flutter/material.dart';

class BuildSummaryFilter extends StatelessWidget {
  final String filter;

  const BuildSummaryFilter({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    switch (filter) {
      case "2W":
        return const Text("Showing summary for the past 2 Weeks");
      case "4W":
        return const Text("Showing summary for the past 4 Weeks");
      case "6M":
        return const Text("Showing summary for the past 6 Months");
      case "1Y":
        return const Text("Showing summary for the past 1 Year");
      default:
        return const SizedBox.shrink();
    }
  }
}
