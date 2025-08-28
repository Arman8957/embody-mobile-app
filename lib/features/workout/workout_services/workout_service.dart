import 'dart:convert';
import 'package:flutter/foundation.dart';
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
    try {
      final response = await http
          .post(url, headers: _headers, body: body)
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('Request timed out'),
          );

      if (response.statusCode == 200 || response.statusCode == 201) {
        dynamic decodedResponse = json.decode(response.body);
        // Handle List response
        if (decodedResponse is List) {
          if (decodedResponse.isNotEmpty) {
            decodedResponse = decodedResponse[0]; // Take first item if List
          } else {
            return {"success": true, "data": {}}; // Empty list case
          }
        }
        return {"success": true, "data": decodedResponse};
      } else {
        dynamic decodedResponse;
        try {
          decodedResponse = json.decode(response.body);
        } catch (e) {
          decodedResponse = response.body; // Fallback to raw body if not JSON
        }
        debugPrint(' response: $decodedResponse');
        debugPrint(' status code: ${response.statusCode}');
        debugPrint(' User Token: ${StorageService.token}');
        // String errorMessage;
        // if (decodedResponse is List) {
        //   errorMessage = decodedResponse.isNotEmpty
        //       ? decodedResponse[0].toString()
        //       : 'Unknown error: Empty response';
        // } else if (decodedResponse is Map<String, dynamic>) {
        //   errorMessage = decodedResponse['message'] ?? 'Failed to create workout: ${response.statusCode}';
        // } else {
        //   errorMessage = decodedResponse.toString();
        // }

        return {"success": false, "message": "errorMessage"};
      }
    } catch (e) {
      isLoading.value = false;

      return {"success": false, "message": 'Network error: $e'};
    }
  }
}
