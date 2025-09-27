import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/progress/model/chart_model.dart';
import 'package:michaelcurranmc/features/progress/model/progress_model.dart';


class ProgressService {
  final String _baseUrl = 'embody-michaelcurranmc.onrender.com';
/// Fetches weekly fitness metrics for the bar chart.
  Future<WeeklyMetricsModel> fetchWeeklyMetrics() async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;

    // Use a query parameter for userId as per the API URL provided
    const String path = '/progress/weekly-metrics';
    final Uri uri = Uri.https(_baseUrl, path, {'userId': userId});

    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    debugPrint("[ProgressService] GET $uri");

    try {
      final response = await http.get(uri, headers: headers);
      
      debugPrint("[ProgressService] Status: ${response.statusCode}");
      if (kDebugMode) {
        debugPrint("[ProgressService] Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...");
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return WeeklyMetricsModel.fromJson(decoded);
      } else {
        // Log the reason phrase and status code for debugging
        final errorMsg = 'Failed to load weekly metrics. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}';
        debugPrint("[ProgressService] API Error: $errorMsg");
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint("[ProgressService] Network Error fetching weekly metrics: $e");
      // Re-throw a more user-friendly error
      throw Exception('Could not connect to weekly metrics service: $e');
    }
  }
  Future<ProgressModel> fetchUserProgress(
  ) async {
    // Retrieve token and user ID from the StorageService
    final token = await StorageService.token;
    final userId = await StorageService.userId;
    
     String path = '/progress/user/$userId/progress';
    final Uri uri = Uri.https(_baseUrl, path);

    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    debugPrint("[ProgressService] GET $uri");

    try {
      final response = await http.get(uri, headers: headers);
      
      debugPrint("[ProgressService] Status: ${response.statusCode}");
      // Only debug print the body if not in production to avoid logging sensitive data
      if (kDebugMode) {
        debugPrint("[ProgressService] Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...");
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        debugPrint("Progress data : $decoded");
        return ProgressModel.fromJson(decoded);
      } else {
        // Throw an exception with the error message from the server
        throw Exception('Failed to load user progress. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}');
      }
    } catch (e) {
      debugPrint("[ProgressService] Error fetching progress: $e");
      // Re-throw a more user-friendly error
      throw Exception('Could not connect to progress service: $e');
    }
  }
}
