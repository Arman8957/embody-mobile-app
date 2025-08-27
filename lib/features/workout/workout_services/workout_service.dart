// lib/features/workout/services/workout_service.dart

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';

class WorkoutService extends GetxController {
  final String _baseUrl = "https://embody-michaelcurranmc.onrender.com";
  final String token = StorageService.token ?? '';
  RxBool isLoading = false.obs;
  final Map<String, String> _headers = {
    'Authorization': 'Bearer ${StorageService.token}',
    'Content-Type': 'application/json',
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
isLoading.value = true;
    final response = await http.post(url, headers: _headers, body: body);
    final duration = Duration(seconds: 30);

    if (response.statusCode == 200 || response.statusCode == 201) {
      duration;
      
      return {"success": true, "data": json.decode(response.body)};
      
    } else {
      isLoading.value = false;
      return {"success": false, "message": response.body};
      
    }
    
  }
}
