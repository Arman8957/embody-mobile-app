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
  };

  /// Post a new workout
  Future<Map<String, dynamic>> createWorkout({
    required String title,
    required String description,
    required List<Map<String, dynamic>> exercises,
    String? filePath,
    bool useMultipart = false,
    Map<String, String>? additionalFields,
  }) async {
    final url = Uri.parse("$_baseUrl/workout");
    isLoading.value = true;

    try {
      dynamic response;
      if (useMultipart) {
        response = await _sendMultipartRequest(url, title, description, exercises, filePath, additionalFields);
      } else {
        response = await _sendJsonRequest(url, title, description, exercises);
      }

      isLoading.value = false;
      return _processResponse(response);
    } catch (e) {
      isLoading.value = false;
      debugPrint("Network Error: $e");
      return {"success": false, "message": 'Network error: $e'};
    }
  }

  Future<http.Response> _sendJsonRequest(
    Uri url,
    String title,
    String description,
    List<Map<String, dynamic>> exercises,
  ) async {
    final body = json.encode({
      "title": title,
      "description": description,
      "exercises": exercises,
    });
    debugPrint("JSON Request Payload: $body");
    debugPrint("Headers: ${_headers..['Content-Type'] = 'application/json'}");
    return await http.post(
      url,
      headers: _headers..['Content-Type'] = 'application/json',
      body: body,
    ).timeout(const Duration(seconds: 30), onTimeout: () => throw Exception('Request timed out'));
  }

  Future<http.StreamedResponse> _sendMultipartRequest(
    Uri url,
    String title,
    String description,
    List<Map<String, dynamic>> exercises,
    String? filePath,
    Map<String, String>? additionalFields,
  ) async {
    final request = http.MultipartRequest('POST', url);
    request.headers.addAll(_headers);
    request.fields.addAll({
      'title': title,
      'description': description,
      'exercises': json.encode(exercises),
      ...?additionalFields,
    });

    if (filePath != null) {
      try {
        request.files.add(await http.MultipartFile.fromPath('image', filePath));
      } catch (e) {
        debugPrint("File Error: $e");
        throw Exception('Failed to attach file: $e');
      }
    }

    debugPrint("Multipart Request Fields: ${request.fields}");
    debugPrint("Multipart Request Files: ${request.files.map((f) => f.filename).toList()}");
    return await request.send().timeout(const Duration(seconds: 30), onTimeout: () => throw Exception('Request timed out'));
  }

  Map<String, dynamic> _processResponse(dynamic response) {
    late int statusCode;
    late String responseBody;

    if (response is http.Response) {
      statusCode = response.statusCode;
      responseBody = response.body;
    } else if (response is http.StreamedResponse) {
      statusCode = response.statusCode;
      responseBody = response.stream.bytesToString().asStream().first as String;
    } else {
      isLoading.value = false;
      return {"success": false, "message": "Invalid response type"};
    }

    debugPrint("Response Status: $statusCode");
    debugPrint("Response Body: $responseBody");

    dynamic decodedResponse;
    try {
      decodedResponse = json.decode(responseBody);
    } catch (e) {
      decodedResponse = responseBody;
    }

    if (statusCode == 200 || statusCode == 201) {
      if (decodedResponse is List && decodedResponse.isNotEmpty) {
        decodedResponse = decodedResponse[0];
      } else if (decodedResponse is List && decodedResponse.isEmpty) {
        decodedResponse = {};
      }
      return {"success": true, "data": decodedResponse};
    }

    String errorMessage;
    if (decodedResponse is Map<String, dynamic>) {
      final message = decodedResponse['message'];
      if (message is List) {
        errorMessage = message.join(', ');
      } else if (message is String) {
        errorMessage = message;
      } else if (message is Map) {
        errorMessage = message.values.join(', ');
      } else {
        errorMessage = decodedResponse['error'] ?? 'Failed to create workout: $statusCode';
      }
    } else if (decodedResponse is List) {
      errorMessage = decodedResponse.isNotEmpty ? decodedResponse.join(', ') : 'Unknown error: Empty response';
    } else {
      errorMessage = decodedResponse.toString();
    }

    return {"success": false, "message": errorMessage};
  }
}