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
  var page = 1.obs;
  var hasMore = true.obs;
  static const int _limit = 20;

  static const String _baseHost = "embody-michaelcurranmc.onrender.com";

  // Reset pagination state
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

      final url = Uri.parse(
        'https://embody-michaelcurranmc.onrender.com/workout/getWorkout/$workoutId',
      );
      final headers = {'Authorization': 'Bearer $token'};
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
        Get.snackbar(
          'Error',
          'Failed to fetch workout: ${response.reasonPhrase}',
        );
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
      final uri = Uri.https(_baseHost, "/workout/getAllWorkouts", {
        "limit": "$_limit",
        "page": "${page.value}",
      });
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

      var parsed =
          list // <-- Changed to 'var' for mutation (sorting)
              .whereType<Map<String, dynamic>>()
              .map((m) => Workout.fromJson(m))
              .toList();

      // 💥 START OF MODIFICATION: SORTING LOGIC 💥
      if (parsed.isNotEmpty) {
        // Sort the list of workouts by 'createdAt' in descending order (latest first)
        // ASSUMPTION: 'createdAt' is a DateTime property in your Workout model.
        parsed.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      }
      // 💥 END OF MODIFICATION 💥

      if (parsed.isEmpty) {
        hasMore.value = false;
      } else {
        // If this is the first page, replace all. If subsequent, add to end.
        // Since you are appending (workouts.addAll), sorting each page before
        // adding it to the list will ensure the current page is sorted.
        // HOWEVER, for correct *overall* list order with pagination, it's better
        // to have the API return pages already sorted by time DESC.
        // If the API cannot sort, you might need to sort the entire 'workouts' list
        // after the addAll, or load all data at once.

        workouts.addAll(parsed);
        page.value++;
      }
    } catch (e, st) {
      errorMessage.value = "Error: $e";
      debugPrint("[WorkoutService] Error: $e\n$st");
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch workout today for a specific user
  Future<WorkoutToday?> fetchWorkoutToday(String userId) async {
    try {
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

  /// Fetch followers and following users' workout today status
  Future<List<WorkoutToday>> fetchFriendsWorkoutToday() async {
    try {
      await StorageService.init();
      final token = await StorageService.token;
      final userId = await StorageService.userId;
      if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
        print('❌ No token or user ID found');
        return [];
      }

      final response = await http.get(
        Uri.parse('$baseurl/users/$userId/workouts/today'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final List<WorkoutToday> friends = [];

        // Parse followers
        final List<dynamic>? followers = json['followers']?['data'];
        if (followers != null) {
          friends.addAll(
            followers
                .whereType<Map<String, dynamic>>()
                .map((m) => WorkoutToday.fromJson(m))
                .toList(),
          );
        }

        // Parse following
        final List<dynamic>? following = json['following']?['data'];
        if (following != null) {
          friends.addAll(
            following
                .whereType<Map<String, dynamic>>()
                .map((m) => WorkoutToday.fromJson(m))
                .toList(),
          );
        }

        // Remove duplicates based on user ID
        final seenIds = <String>{};
        final uniqueFriends = friends.where((friend) {
          if (seenIds.contains(friend.id)) {
            return false;
          }
          seenIds.add(friend.id);
          return true;
        }).toList();

        return uniqueFriends;
      } else {
        print('Failed to fetch friends workout data: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching friends workout data: $e');
      return [];
    }
  }

  /// Update an existing workout
  Future<Map<String, dynamic>?> editWorkout({
    required String workoutId,
    required String title,
    required String description,
    required String type,
    required String addWorkoutDate,
    required bool isPublic,
    required List<Map<String, dynamic>> exercises,
  }) async {
    errorMessage.value = '';
    isLoading.value = true;

    try {
      final token = await StorageService.token;
      final userId = await StorageService.userId;

      if (token == null) {
        errorMessage.value = 'No authentication token found';
        Get.snackbar('Error', errorMessage.value);
        return null;
      }

      if (userId == null) {
        errorMessage.value = 'No user found for this workout';
        Get.snackbar('Error', errorMessage.value);
        return null;
      }

      final payload = {
        'title': title,
        'description': description,
        'type': type,
        'user_id': userId,
        'addWorkoutDate': addWorkoutDate,
        'is_public': isPublic,
        'exercises': exercises,
      };

      final response = await http
          .put(
            Uri.parse('$baseurl/workout/$workoutId'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return data;
      }

      try {
        final errorBody = jsonDecode(response.body);
        errorMessage.value = errorBody.toString();
      } catch (_) {
        errorMessage.value =
            'Failed: ${response.statusCode} - ${response.reasonPhrase ?? 'Unknown error'}';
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
    }
  }

  /// Post a new workout
  Future<Map<String, dynamic>?> postWorkout({
    required String title,
    required String description,
    required List<Map<String, dynamic>> exercises,
  }) async {
    errorMessage.value = '';
    // --- FIX 1: Set loading to true at the very beginning ---
    isLoading.value = true;

    try {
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
        Get.snackbar("Success", "Workout posted successfully!");
        return data;
      }

      // Handle API errors that are not success codes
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
      // --- FIX 2: Always set loading to false before the function exits ---
      // This `finally` block will run after the try/catch, guaranteeing the loading state is reset.
      isLoading.value = false;
    }
  }
}
