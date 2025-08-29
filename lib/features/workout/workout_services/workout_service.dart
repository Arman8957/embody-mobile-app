import 'dart:convert';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/core/utils/constants/api_constants.dart';

class WorkoutService extends GetxController {
  // Observable variables for loading state and error handling
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // Function to post workout data
  Future<Map<String, dynamic>?> postWorkout({
    required String title,
    required String description,
    required List<Map<String, dynamic>> exercises,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      // Get token from StorageServices
      String? token =await  StorageService.token;
      if (token == null) {
        errorMessage.value = 'No authentication token found';
        isLoading.value = false;
        Get.snackbar('Error', errorMessage.value);
        return null;
      }

      // Set up headers
      var headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      // Prepare request body
      var body = json.encode({
        'title': title,
        'description': description,
        'exercises': exercises,
      });

      // Make POST request
      final response = await http.post(
        Uri.parse('$baseurl/workout'),
        headers: headers,
        body: body,
      );

      // Handle response
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = json.decode(response.body);
        debugPrint('Workout posted successfully: ${response.statusCode}');
        Get.snackbar("Success", "Workout posted successfully!");
        return responseData;
      } 
    } catch (e) {
      errorMessage.value = 'Error posting workout: $e';
      Get.snackbar('Error', errorMessage.value);
      return null;
    } finally {
      isLoading.value = false;
    }
    return null;
  }
}
