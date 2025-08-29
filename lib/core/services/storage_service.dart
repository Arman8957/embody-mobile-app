import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // Constants for preference keys
  static String get tokenKey => _tokenKey;
  static String get idKey => _idKey;

  static const String _tokenKey = 'token';
  static const String _idKey = 'userId';

  // Singleton instance for SharedPreferences
  static SharedPreferences? _preferences;

  // Flag to track initialization status
  static bool _isInitialized = false;

  // Initialize SharedPreferences (call this during app startup)
  static Future<void> init() async {
    try {
      if (!_isInitialized) {
        _preferences = await SharedPreferences.getInstance();
        _isInitialized = true;
        debugPrint('✅ SharedPreferences initialized successfully');
      }
    } catch (e) {
      debugPrint('❌ Error initializing SharedPreferences: $e');
      _isInitialized = false;
      rethrow; // Rethrow to allow caller to handle the error
    }
  }

  // Ensure SharedPreferences is initialized before accessing
  static Future<void> _ensureInitialized() async {
    if (!_isInitialized || _preferences == null) {
      await init();
    }
  }

  // Check if a token exists in local storage
  // Check if a token exists in local storage
  static Future<bool> hasToken() async {
    try {
      await _ensureInitialized();
      final token = _preferences?.getString(_tokenKey);
      debugPrint('🔍 Checking token: $token');
      return token != null && token.isNotEmpty; // Safe null check
    } catch (e) {
      debugPrint('❌ Error checking token: $e');
      return false;
    }
  }

  // Save the token and user ID to local storage
  static Future<void> saveToken(String token, String id) async {
    try {
      await _ensureInitialized();
      await _preferences?.setString(_tokenKey, token);
      await _preferences?.setString(_idKey, id);
      debugPrint('✅ Token and User ID saved: token=$token, id=$id');
    } catch (e) {
      debugPrint('❌ Error saving token and user ID: $e');
      rethrow;
    }
  }

  // Remove the token and user ID from local storage (for logout)
  static Future<void> logoutUser() async {
    try {
      await _ensureInitialized();
      await _preferences?.remove(_tokenKey);
      await _preferences?.remove(_idKey);
      debugPrint('✅ Token and User ID removed successfully');
    } catch (e) {
      debugPrint('❌ Error during logout: $e');
      rethrow;
    }
  }

  // Getter for user ID
  static Future<String?> get userId async {
    try {
      await _ensureInitialized();
      final id = _preferences?.getString(_idKey);
      debugPrint('🔍 Retrieved user ID: $id');
      return id;
    } catch (e) {
      debugPrint('❌ Error retrieving user ID: $e');
      return null;
    }
  }

  // Getter for token
  static Future<String?> get token async {
    try {
      await _ensureInitialized();
      final token = _preferences?.getString(_tokenKey);
      debugPrint('🔍 Retrieved token: $token');
      return token!;
    } catch (e) {
      debugPrint('❌ Error retrieving token: $e');
      return null;
    }
  }
}