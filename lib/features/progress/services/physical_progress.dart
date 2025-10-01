import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:michaelcurranmc/core/services/storage_service.dart';
import 'package:michaelcurranmc/features/progress/model/physical_interval.dart';
import 'package:michaelcurranmc/features/progress/services/progress_services.dart';

class PhysicalProgress {
  final Map<String, PhysicalInterval> intervals;
  PhysicalProgress({required this.intervals});

  factory PhysicalProgress.fromJson(Map<String, dynamic> json) {
    final Map<String, PhysicalInterval> map = {};
    json.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        map[key] = PhysicalInterval.fromJson(value);
      }
    });
    return PhysicalProgress(intervals: map);
  }

  PhysicalInterval? interval(String key) => intervals[key];
}
 final String _baseUrl = 'embody-michaelcurranmc.onrender.com';
// ---------- NEW: fetch all physical progress ----------
extension ProgressServicePhysical on ProgressService {
  Future<PhysicalProgress?> fetchAllPhysicalProgress() async {
    final token = await StorageService.token;
    final userId = await StorageService.userId;
    if (token == null || userId == null) {
      debugPrint('[ProgressService] Missing token or userId for physical progress');
      return null;
    }

    final Uri uri = Uri.https(_baseUrl, '/progress/$userId/physical-progress');
    // Ensure token is prefixed with Bearer only once
    final authValue = token.startsWith('Bearer ') ? token : 'Bearer $token';
    final headers = {
      'Authorization': authValue,
      'Content-Type': 'application/json',
    };

    debugPrint('[ProgressService] GET $uri');

    try {
      final resp = await http.get(uri, headers: headers).timeout(const Duration(seconds: 15));
      debugPrint('[ProgressService] Status: ${resp.statusCode}');
      if (kDebugMode) debugPrint('[ProgressService] Body: ${resp.body}');

      if (resp.statusCode == 200) {
        final decoded = jsonDecode(resp.body);
        if (decoded is Map<String, dynamic>) {
          final data = decoded['data'];
          if (data is Map<String, dynamic>) {
            return PhysicalProgress.fromJson(data);
          } else {
            debugPrint('[ProgressService] fetchAllPhysicalProgress: data field missing or invalid');
            return null;
          }
        } else {
          debugPrint('[ProgressService] fetchAllPhysicalProgress: unexpected response format');
          return null;
        }
      } else {
        debugPrint('[ProgressService] fetchAllPhysicalProgress failed: ${resp.statusCode} ${resp.body}');
        return null;
      }
    } catch (e) {
      debugPrint('[ProgressService] fetchAllPhysicalProgress error: $e');
      return null;
    }
  }
}