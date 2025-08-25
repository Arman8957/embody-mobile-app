// lib/features/workout/services/workout_service.dart

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class WorkoutService extends GetxController{
  final String _baseUrl = "https://embody-michaelcurranmc.onrender.com";

  final Map<String, String> _headers = {
    'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyNTVmYjg3Yi02YTc4LTQxYjItOTg4YS1jMWU2YjJkN2Y0YjQiLCJlbWFpbCI6Im1pbGV4MzEyOTZAYml6bXVkLmNvbSIsInJvbGUiOiJ1c2VyIiwiaXNzIjoibXktYXBwIiwiYXVkIjoibXktYXBwLXVzZXJzIiwiaWF0IjoxNzU2MTIwNzEzLCJleHAiOjE3NTYxMjE2MTN9.AxfPGsA_8pTJ640-9T5LJwpnjt3mDoe9VB0aiaYAMsw',
    'Content-Type': 'application/json'
  };

  /// Post a new workout
  Future<Map<String, dynamic>> createWorkout({
    required String title,
    required String description,
    required List<Map<String, dynamic>> exercises,
  }) async {
    final url = Uri.parse("$_baseUrl/workout");

    final body = json.encode({
      "title": title,
      "description": description,
      "exercises": exercises,
    });

    final response = await http.post(url, headers: _headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return {
        "success": true,
        "data": json.decode(response.body),
      };
    } else {
      return {
        "success": false,
        "message": response.body,
      };
    }
  }
}
