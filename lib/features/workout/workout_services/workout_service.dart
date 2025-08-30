import 'dart:convert';
import 'package:flutter/rendering.dart';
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
      // Get token from StorageService
      String? token = await StorageService.token;
      debugPrint('Retrieved token: ${token != null ? 'Token present' : 'No token'}');
      if (token == null) {
        errorMessage.value = 'No authentication token found';
        Get.snackbar('Authentication Error', errorMessage.value);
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

      debugPrint('Posting to $baseurl/workout with body: $body');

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
      } else if (response.statusCode == 401) {
        debugPrint('401 Unauthorized: Headers: ${response.headers}');
        debugPrint('401 Unauthorized: Body: ${response.body}');
        final wwwAuthenticate = response.headers['www-authenticate'];
        errorMessage.value = 'Authentication failed: Invalid or expired token${wwwAuthenticate != null ? ' (WWW-Authenticate: $wwwAuthenticate)' : ''}';
        Get.snackbar('Authentication Error', errorMessage.value);
        return null;
      } else if (response.statusCode == 400) {
        debugPrint('400 Bad Request: Body: ${response.body}');
        final errorData = json.decode(response.body);
        final messages = errorData['message'] as List<dynamic>?;
        if (messages != null && messages.any((msg) => msg.toString().contains('setNumber'))) {
          errorMessage.value = 'Invalid set number: Must be a positive integer';
          Get.snackbar('Error', errorMessage.value);
        } else {
          errorMessage.value = 'Failed to post workout: ${response.reasonPhrase}';
          Get.snackbar('Error', errorMessage.value);
        }
        return null;
      } else {
        errorMessage.value = 'Failed to post workout: ${response.statusCode} - ${response.reasonPhrase}';
        debugPrint('Error response: ${response.body}');
        Get.snackbar('Error', errorMessage.value);
        return null;
      }
    } catch (e) {
      errorMessage.value = 'Error posting workout: $e';
      debugPrint('Exception: $e');
      Get.snackbar('Error', errorMessage.value);
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}