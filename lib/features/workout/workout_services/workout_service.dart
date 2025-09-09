import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';

class WorkoutService extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // ...existing code...
  Future<Map<String, dynamic>?> postWorkout({
    required String title,
    required String description,
    required List<Map<String, dynamic>> exercises,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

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

      // Try to parse server error body for details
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
    }
  }
}
