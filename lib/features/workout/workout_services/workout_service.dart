import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';
import 'package:michaelcurranmc/features/home/home_workouts/model/workout_today.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import 'package:michaelcurranmc/features/workout/models/workout_response_model.dart';

class WorkoutService extends GetxController {
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final RxList<Workout> workouts = <Workout>[].obs;
    final _isLoadingWorkout = false.obs;
  bool get isLoadingWorkout => _isLoadingWorkout.value;
  
  // ✅ Pagination variables
  var page = 1.obs;
  var hasMore = true.obs;
  static const int _limit = 20;

  static const String _baseHost = "embody-michaelcurranmc.onrender.com";

  // ✅ New method to reset pagination state
  void resetPagination() {
    workouts.clear();
    page.value = 1;
    hasMore.value = true;
    errorMessage.value = '';
    isLoading.value = false;
  }
// New function to fetch a single workout by ID
  Future<Workout?> getWorkoutById(String workoutId) async {
    _isLoadingWorkout.value = true;
    try {
      final token = await StorageService.token;
      debugPrint("Fetching workout with ID: $workoutId");
      debugPrint("Fetching workout with token: $token");
      if (token == null) {
        throw Exception('Authentication token not found.');
      }

      final url = Uri.parse('https://embody-michaelcurranmc.onrender.com/workout/getWorkout/$workoutId');
      final headers = {
        'Authorization': 'Bearer $token',
      };
      final response = await http.get(url, headers: headers);
      debugPrint("Response Status: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Use the new WorkoutResponse model to correctly parse the nested JSON
        final workoutResponse = WorkoutResponse.fromJson(responseData);
        final workout = workoutResponse.data.data.workout;

        _isLoadingWorkout.value = false;
        debugPrint('Successfully fetched and parsed workout.');
        return workout;
      } else {
        _isLoadingWorkout.value = false;
        Get.snackbar('Error', 'Failed to fetch workout: ${response.reasonPhrase}');
        return null;
      }
    } catch (e) {
      _isLoadingWorkout.value = false;
      Get.snackbar('Error', 'Failed to fetch workout: $e');
      return null;
    }
  }
  /// Fetch workouts from API with pagination
  Future<void> fetchAllWorkouts() async {
    final token = await StorageService.token;
    if (token == null || token.isEmpty) {
      errorMessage.value = 'No auth token.';
      return;
    }

    if (isLoading.value || !hasMore.value) {
      return;
    }

    isLoading.value = true;
    try {
      final uri = Uri.https(
        _baseHost,
        "/workout/getAllWorkouts",
        {"limit": "$_limit", "page": "${page.value}"}, // ✅ Updated query params
      );
      final headers = {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
        "Content-Type": "application/json",
      };

      debugPrint("[WorkoutService] GET $uri");
      final resp = await http.get(uri, headers: headers);
      debugPrint("[WorkoutService] Status: ${resp.statusCode}");

      if (resp.statusCode != 200) {
        errorMessage.value = "Failed: ${resp.body}";
        return;
      }

      final decoded = jsonDecode(resp.body);
      final List<dynamic>? list =
          decoded["data"]?["data"]?["workouts"] ??
          decoded["data"]?["workouts"] ??
          decoded["workouts"] ??
          (decoded["results"]?["workouts"]);

      if (list == null) {
        errorMessage.value = "Workouts key not found.";
        return;
      }

      final parsed = list
          .whereType<Map<String, dynamic>>()
          .map((m) => Workout.fromJson(m))
          .toList();

      if (parsed.isEmpty) {
        hasMore.value = false; // No more data to fetch
      } else {
        workouts.addAll(parsed); // ✅ Use addAll to append new items
        page.value++; // Increment the page for the next request
      }

      debugPrint("[WorkoutService] Loaded ${parsed.length} new workouts.");
    } catch (e, st) {
      errorMessage.value = "Error: $e";
      debugPrint("[WorkoutService] Error: $e\n$st");
    } finally {
      isLoading.value = false;
    }
  }
    Future<WorkoutToday?> fetchWorkoutToday(String userId) async {
    try {
      // Ensure StorageService is initialized
      await StorageService.init();
      final token = await StorageService.token;

      if (token == null || token.isEmpty) {
        print('❌ No token found');
        return null;
      }

      final response = await http.get(
        Uri.parse('$baseurl/users/$userId/workout-today'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WorkoutToday.fromJson(json['data']);
      } else {
        print('Failed to fetch workout data: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching workout data: $e');
      return null;
    }
  }

  // ...existing code...
  Future<Map<String, dynamic>?> postWorkout({
  required String title,
  required String description,
  required List<Map<String, dynamic>> exercises,
}) async {
  // Do NOT flip isLoading if you don’t want UI to change
  errorMessage.value = '';

  try {
    isLoading.value = true;
    final token = await StorageService.token;
    if (token == null) {
      errorMessage.value = 'No authentication token found';
      Get.snackbar('Error', errorMessage.value);
      return null;
    }

    final payload = {
      'user_id': await StorageService.userId,
      'title': title,
      'description': description,
      // Your API example shows this field; include it if server expects it
      'post': <dynamic>[],
      'exercises': exercises,
    };

    final response = await http
        .post(
          Uri.parse('$baseurl/workout'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      // Optional toast; doesn’t change layout/state

      Get.snackbar("Success", "Workout posted successfully!");
   
      return data;
    }

    // Parse server error body for details
    try {
      final errorBody = jsonDecode(response.body);
      errorMessage.value = errorBody.toString();
    } catch (_) {
      errorMessage.value =
          'Failed: ${response.statusCode} - ${response.reasonPhrase}';
    }

    Get.snackbar('Error', errorMessage.value);
    return null;
  } on TimeoutException {
    errorMessage.value = 'Request timed out. Please try again.';
    Get.snackbar('Error', errorMessage.value);
    return null;
  } catch (e) {
    errorMessage.value = 'Error: $e';
    Get.snackbar('Error', errorMessage.value);
    return null;
  } finally {
       isLoading.value = false;
    // Do NOT flip isLoading here either
  }
}

















}
