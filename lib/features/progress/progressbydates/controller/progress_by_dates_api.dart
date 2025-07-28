import 'package:flutter/material.dart';

class ActivityData {
  final String title;
  final double percentage;
  final Color color;

  ActivityData({
    required this.title,
    required this.percentage,
    required this.color,
  });

  // Example factory method to convert from backend JSON
  factory ActivityData.fromJson(Map<String, dynamic> json) {
    return ActivityData(
      title: json['title'],
      percentage: (json['percentage'] as num).toDouble(),
      color: _parseColor(json['title']),
    );
  }

  static Color _parseColor(String title) {
    switch (title.toLowerCase()) {
      case 'gym':
        return Colors.red;
      case 'run':
        return Colors.blue;
      case 'bike':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

// Simulate backend call
Future<List<ActivityData>> fetchBodyCompositionData() async {
  await Future.delayed(const Duration(seconds: 1)); // simulate network delay

  // Replace with real API response
  final response = [
    {"title": "Gym", "percentage": 35},
    {"title": "Run", "percentage": 25},
    {"title": "Bike", "percentage": 40},
  ];

  return response.map((json) => ActivityData.fromJson(json)).toList();
}
