import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _tokenKey = 'token';
  static const String _idKey = 'userId';
  static SharedPreferences? _preferences;
  static bool _isInitialized = false;

  static String get tokenKey => _tokenKey;
  static String get idKey => _idKey;

  static Future<void> init() async {
    if (!_isInitialized) {
      try {
        _preferences = await SharedPreferences.getInstance();
        _isInitialized = true;
        if (kDebugMode) print('✅ SharedPreferences initialized');
      } catch (e) {
        if (kDebugMode) print('❌ Error initializing SharedPreferences: $e');
        rethrow;
      }
    }
  }

  static Future<void> _ensureInitialized() async {
    if (!_isInitialized || _preferences == null) await init();
  }

  static Future<bool> hasToken() async {
    try {
      await _ensureInitialized();
      final token = _preferences!.getString(_tokenKey);
      if (kDebugMode) print('🔍 Checking token: $token');
      return token != null && token.isNotEmpty;
    } catch (e) {
      if (kDebugMode) print('❌ Error checking token: $e');
      return false;
    }
  }

  static Future<void> saveToken(String token, String id) async {
    try {
      await _ensureInitialized();
      await Future.wait([
        _preferences!.setString(_tokenKey, token),
        _preferences!.setString(_idKey, id),
      ]);
      if (kDebugMode) print('✅ Token and User ID saved: token=$token, id=$id');
    } catch (e) {
      if (kDebugMode) print('❌ Error saving token and user ID: $e');
      rethrow;
    }
  }

  static Future<void> logoutUser() async {
    try {
      await _ensureInitialized();
      await Future.wait([
        _preferences!.remove(_tokenKey),
        _preferences!.remove(_idKey),
      ]);
      if (kDebugMode) print('✅ Token and User ID removed');
    } catch (e) {
      if (kDebugMode) print('❌ Error during logout: $e');
      rethrow;
    }
  }

  static Future<String?> get userId async {
    try {
      await _ensureInitialized();
      final id = _preferences!.getString(_idKey);
      if (kDebugMode) print('🔍 Retrieved user ID: $id');
      return id;
    } catch (e) {
      if (kDebugMode) print('❌ Error retrieving user ID: $e');
      return null;
    }
  }

  static Future<String?> get token async {
    try {
      await _ensureInitialized();
      final token = _preferences!.getString(_tokenKey);
      if (kDebugMode) print('🔍 Retrieved token: $token');
      return token;
    } catch (e) {
      if (kDebugMode) print('❌ Error retrieving token: $e');
      return null;
    }
  }

}   
