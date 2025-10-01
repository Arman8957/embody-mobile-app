// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:http/http.dart' as http;
// import 'package:michaelcurranmc/core/services/storage_service.dart';
// import 'package:michaelcurranmc/features/progress/model/bmi_model.dart';
// import 'package:michaelcurranmc/features/progress/model/chart_model.dart';
// import 'package:michaelcurranmc/features/progress/model/progress_model.dart';


// class ProgressService {
//   final String _baseUrl = 'embody-michaelcurranmc.onrender.com';

// // ---------- NEW: create BMI entry ----------
//   Future<BmiEntry?> createBmi({
//     required double weightKg,
//     required double heightCm,
//     double? fatPercentage,
//     double? vo2Max,
//     required DateTime recordedAt,
//   }) async {
//     final token = await StorageService.token;
//     final userId = await StorageService.userId;
//     if (token == null || userId == null) {
//       debugPrint('[ProgressService] Missing token or userId');
//       return null;
//     }
//     final Uri uri = Uri.https(_baseUrl, '/progress/$userId/bmi');
//     final authValue = token.startsWith('Bearer ') ? token : 'Bearer $token';
//     final headers = {
//       'Authorization': authValue,
//       'Content-Type': 'application/json',
//     };

//     final body = {
//       'weight_kg': weightKg,
//       'height_cm': heightCm,
//       if (fatPercentage != null) 'fat_percentage': fatPercentage,
//       if (vo2Max != null) 'vo2_max': vo2Max,
//       'recorded_at': recordedAt.toIso8601String(),
//     };

//     debugPrint('[ProgressService] POST $uri body: $body');

//     try {
//       final resp = await http.post(uri, headers: headers, body: jsonEncode(body)).timeout(const Duration(seconds: 15));
//       debugPrint('[ProgressService] Status: ${resp.statusCode}');
//       debugPrint('USER ID:$userId');
//       debugPrint('USER TOKEN:$token');
//       if (kDebugMode) debugPrint('[ProgressService] Body: ${resp.body}');

//       if (resp.statusCode == 200 ) {
//         final decoded = jsonDecode(resp.body);
//         if (decoded is Map<String, dynamic>) {
//           final data = decoded['data'];
//           if (data is Map<String, dynamic>) {
//             debugPrint('[ProgressService] Created BMI entry: $data');
//             try {
//               return BmiEntry.fromJson(data);
//             } catch (e) {
//               debugPrint('[ProgressService] createBmi: parsing error: $e');
//               return null;
//             }
//           } else {
//             debugPrint('[ProgressService] createBmi: data field missing or invalid');
//             return null;
//           }
//         } else {
//           debugPrint('[ProgressService] createBmi: unexpected response format');
//           return null;
//         }
//       } else {
//         debugPrint('[ProgressService] createBmi failed: ${resp.statusCode} ${resp.body}');
//         return null;
//       }
//     } catch (e) {
//       debugPrint('[ProgressService] createBmi error: $e');
//       return null;
//     }
//   }

//   // ---------- NEW: get BMI history ----------
//   Future<List<BmiEntry>> getBmiHistory() async {
//     final token = await StorageService.token;
//     final userId = await StorageService.userId;
//     if (token == null || userId == null) {
//       debugPrint('[ProgressService] Missing token or userId');
//       return [];
//     }

//     final Uri uri = Uri.https(_baseUrl, '/progress/$userId/bmi-history');
//     final headers = {
//       'Authorization': 'Bearer $token',
//     };

//     debugPrint('[ProgressService] GET $uri');

//     try {
//       final resp = await http.get(uri, headers: headers).timeout(const Duration(seconds: 15));
//       debugPrint('[ProgressService] Status: ${resp.statusCode}');
//       if (kDebugMode) {
//         debugPrint('[ProgressService] Body: ${resp.body}');
//       }

//       if (resp.statusCode == 200) {
//         final decoded = jsonDecode(resp.body);
//         final list = decoded['data'] as List<dynamic>? ?? [];
//         return list.map((e) => BmiEntry.fromJson(e as Map<String, dynamic>)).toList();
//       } else {
//         debugPrint('[ProgressService] getBmiHistory failed: ${resp.body}');
//         return [];
//       }
//     } catch (e) {
//       debugPrint('[ProgressService] getBmiHistory error: $e');
//       return [];
//     }
//   }



// /// Fetches weekly fitness metrics for the bar chart.
//   Future<WeeklyMetricsModel> fetchWeeklyMetrics() async {
//     final token = await StorageService.token;
//     final userId = await StorageService.userId;

//     // Use a query parameter for userId as per the API URL provided
//     const String path = '/progress/weekly-metrics';
//     final Uri uri = Uri.https(_baseUrl, path, {'userId': userId});

//     final headers = {
//       'Authorization': 'Bearer $token',
//       'Content-Type': 'application/json',
//     };

//     debugPrint("[ProgressService] GET $uri");

//     try {
//       final response = await http.get(uri, headers: headers);
      
//       debugPrint("[ProgressService] Status: ${response.statusCode}");
//       if (kDebugMode) {
//         debugPrint("[ProgressService] Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...");
//       }

//       if (response.statusCode == 200) {
//         final decoded = jsonDecode(response.body);
//         return WeeklyMetricsModel.fromJson(decoded);
//       } else {
//         // Log the reason phrase and status code for debugging
//         final errorMsg = 'Failed to load weekly metrics. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}';
//         debugPrint("[ProgressService] API Error: $errorMsg");
//         throw Exception(errorMsg);
//       }
//     } catch (e) {
//       debugPrint("[ProgressService] Network Error fetching weekly metrics: $e");
//       // Re-throw a more user-friendly error
//       throw Exception('Could not connect to weekly metrics service: $e');
//     }
//   }
//   Future<ProgressModel> fetchUserProgress(
//   ) async {
//     // Retrieve token and user ID from the StorageService
//     final token = await StorageService.token;
//     final userId = await StorageService.userId;
    
//      String path = '/progress/user/$userId/progress';
//     final Uri uri = Uri.https(_baseUrl, path);

//     final headers = {
//       'Authorization': 'Bearer $token',
//       'Content-Type': 'application/json',
//     };

//     debugPrint("[ProgressService] GET $uri");

//     try {
//       final response = await http.get(uri, headers: headers);
      
//       debugPrint("[ProgressService] Status: ${response.statusCode}");
//       // Only debug print the body if not in production to avoid logging sensitive data
//       if (kDebugMode) {
//         debugPrint("[ProgressService] Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...");
//       }

//       if (response.statusCode == 200) {
//         final decoded = jsonDecode(response.body);
//         debugPrint("Progress data : $decoded");
//         return ProgressModel.fromJson(decoded);
//       } else {
//         // Throw an exception with the error message from the server
//         throw Exception('Failed to load user progress. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}');
//       }
//     } catch (e) {
//       debugPrint("[ProgressService] Error fetching progress: $e");
//       // Re-throw a more user-friendly error
//       throw Exception('Could not connect to progress service: $e');
//     }
//   }
// }


import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/progress/model/bmi_model.dart';
import 'package:michaelcurranmc/features/progress/model/chart_model.dart';
import 'package:michaelcurranmc/features/progress/model/progress_model.dart';

class ProgressService {
  // NOTE: keep host WITHOUT protocol; Uri.https will add https.
  final String _baseHost = 'embody-michaelcurranmc.onrender.com';

  // ---------- FIXED: create BMI entry ----------
  Future<BmiEntry?> createBmi({
    required double weightKg,
    required double heightCm,
    double? fatPercentage,
    double? vo2Max,
    required DateTime recordedAt, // expected local; will be converted to UTC
  }) async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;

    if (token == null || userId == null) {
      debugPrint('[ProgressService] Missing token or userId');
      return null;
    }

    final Uri uri = Uri.https(_baseHost, '/progress/$userId/bmi');

    // Ensure token is Bearer-formatted
    final authValue = token.startsWith('Bearer ') ? token : 'Bearer $token';
    final headers = <String, String>{
      'Authorization': authValue,
      'Content-Type': 'application/json',
    };

    // FIX: Always send UTC to avoid bucket mismatch
    final utcIso = recordedAt.toUtc().toIso8601String();

    final body = <String, dynamic>{
      'weight_kg': weightKg,
      'height_cm': heightCm,
      if (fatPercentage != null) 'fat_percentage': fatPercentage,
      if (vo2Max != null) 'vo2_max': vo2Max,
      'recorded_at': utcIso,
    };

    debugPrint('[ProgressService] POST $uri body: $body');

    try {
      final resp = await http
          .post(uri, headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));

      debugPrint('[ProgressService] Status: ${resp.statusCode}');
      if (kDebugMode) {
        debugPrint('[ProgressService] Body: ${resp.body}');
      }

      // FIX: Accept 200 or 201 as success
      final ok = resp.statusCode == 200 || resp.statusCode == 201;
      if (!ok) {
        debugPrint('[ProgressService] createBmi failed: ${resp.statusCode} ${resp.body}');
        return null;
      }

      // Parse typical response: {"statusCode":200,"data":{...}}
      try {
        final decoded = jsonDecode(resp.body);
        if (decoded is Map<String, dynamic> && decoded['data'] is Map<String, dynamic>) {
          final data = decoded['data'] as Map<String, dynamic>;
          debugPrint('[ProgressService] Created BMI entry: $data');
          return BmiEntry.fromJson(data);
        } else {
          // Some APIs may return the created resource directly
          if (decoded is Map<String, dynamic>) {
            return BmiEntry.fromJson(decoded);
          }
          debugPrint('[ProgressService] Unexpected response format on createBmi.');
          return null;
        }
      } catch (e) {
        debugPrint('[ProgressService] createBmi: parsing error: $e');
        return null;
      }
    } catch (e) {
      debugPrint('[ProgressService] createBmi error: $e');
      return null;
    }
  }

  // ---------- Unchanged: get BMI history (list of entries) ----------
  Future<List<BmiEntry>> getBmiHistory() async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;
    if (token == null || userId == null) {
      debugPrint('[ProgressService] Missing token or userId');
      return [];
    }

    final Uri uri = Uri.https(_baseHost, '/progress/$userId/bmi-history');
    final headers = <String, String>{
      'Authorization': token.startsWith('Bearer ') ? token : 'Bearer $token',
    };

    debugPrint('[ProgressService] GET $uri');

    try {
      final resp = await http.get(uri, headers: headers).timeout(const Duration(seconds: 15));
      debugPrint('[ProgressService] Status: ${resp.statusCode}');
      if (kDebugMode) {
        debugPrint('[ProgressService] Body: ${resp.body}');
      }

      if (resp.statusCode == 200) {
        final decoded = jsonDecode(resp.body);
        final list = (decoded is Map && decoded['data'] is List) ? decoded['data'] as List<dynamic> : <dynamic>[];
        return list.map((e) => BmiEntry.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        debugPrint('[ProgressService] getBmiHistory failed: ${resp.body}');
        return [];
      }
    } catch (e) {
      debugPrint('[ProgressService] getBmiHistory error: $e');
      return [];
    }
  }

  /// Fetches weekly fitness metrics for the bar chart (aggregates).
  Future<WeeklyMetricsModel> fetchWeeklyMetrics() async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;

    const String path = '/progress/weekly-metrics';
    final Uri uri = Uri.https(_baseHost, path, {'userId': userId});

    final headers = <String, String>{
      'Authorization': token?.startsWith('Bearer ') == true ? token! : 'Bearer $token',
      'Content-Type': 'application/json',
    };

    debugPrint("[ProgressService] GET $uri");

    try {
      final response = await http.get(uri, headers: headers);
      debugPrint("[ProgressService] Status: ${response.statusCode}");
      if (kDebugMode) {
        final body = response.body;
        debugPrint("[ProgressService] Body: ${body.substring(0, body.length > 500 ? 500 : body.length)}...");
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return WeeklyMetricsModel.fromJson(decoded);
      } else {
        final errorMsg =
            'Failed to load weekly metrics. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}';
        debugPrint("[ProgressService] API Error: $errorMsg");
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint("[ProgressService] Network Error fetching weekly metrics: $e");
      throw Exception('Could not connect to weekly metrics service: $e');
    }
  }

  Future<ProgressModel> fetchUserProgress() async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;

    final String path = '/progress/user/$userId/progress';
    final Uri uri = Uri.https(_baseHost, path);

    final headers = <String, String>{
      'Authorization': token?.startsWith('Bearer ') == true ? token! : 'Bearer $token',
      'Content-Type': 'application/json',
    };

    debugPrint("[ProgressService] GET $uri");

    try {
      final response = await http.get(uri, headers: headers);
      debugPrint("[ProgressService] Status: ${response.statusCode}");
      if (kDebugMode) {
        final body = response.body;
        debugPrint("[ProgressService] Body: ${body.substring(0, body.length > 500 ? 500 : body.length)}...");
      }

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        debugPrint("Progress data : $decoded");
        return ProgressModel.fromJson(decoded);
      } else {
        throw Exception('Failed to load user progress. Status: ${response.statusCode}. Reason: ${response.reasonPhrase}');
      }
    } catch (e) {
      debugPrint("[ProgressService] Error fetching progress: $e");
      throw Exception('Could not connect to progress service: $e');
    }
  }
}
