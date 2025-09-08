import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';

class WorkoutService extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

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

      final response = await http.post(
        Uri.parse('$baseurl/workout'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'title': title,
          'description': description,
          'exercises': exercises,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        Get.snackbar("Success", "Workout posted successfully!");
        return data;
      }

      // Generic error handling
      errorMessage.value = 'Failed: ${response.statusCode} - ${response.reasonPhrase}';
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
