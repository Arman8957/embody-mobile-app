import 'package:flutter/material.dart';

class BuildSummaryFilter extends StatelessWidget {
  final String filter;

  const BuildSummaryFilter({super.key, required this.filter});

  // Helper method to resolve the display text
  String _getDisplayText(String filterKey) {
    switch (filterKey) {
      case "2W":
        return "Showing summary for the past 2 Weeks";
      case "4W":
      return "Showing summary for the past 4 Weeks";
      case "1M": // Handle the default state of "1M" which corresponds to 4 Weeks
        return "Showing summary for the past 1 Month";
      case "6M":
        return "Showing summary for the past 6 Months";
      case "1Y":
        return "Showing summary for the past 1 Year";
      default:
        return "Showing overall summary";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _getDisplayText(filter),
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
