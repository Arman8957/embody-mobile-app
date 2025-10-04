import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _tokenKey = 'token';
  static const String _refreshTokenKey = 'refreshToken';
  static const String _idKey = 'userId';
  static const String _isEmailVerifiedKey = 'isEmailVerified';

  static SharedPreferences? _preferences;
  static bool _isInitialized = false;
  static bool _cachedIsEmailVerified = false;

  static String get tokenKey => _tokenKey;
  static String get refreshTokenKey => _refreshTokenKey;
  static String get idKey => _idKey;

  static Future<void> init() async {
    if (_isInitialized && _preferences != null) return;

    try {
      _preferences = await SharedPreferences.getInstance();
      _isInitialized = true;
      _cachedIsEmailVerified =
          _preferences!.getBool(_isEmailVerifiedKey) ?? _cachedIsEmailVerified;
      if (kDebugMode) print('✅ SharedPreferences initialized');
    } catch (e) {
      if (kDebugMode) print('❌ Error initializing SharedPreferences: $e');
      rethrow;
    }
  }

  static Future<void> _ensureInitialized() async {
    if (!_isInitialized || _preferences == null) {
      await init();
    }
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

  static Future<void> saveToken(
    String token,
    String refreshToken,
    String userId,
    bool isEmailVerified,
  ) async {
    try {
      await _ensureInitialized();
      await Future.wait([
        _preferences!.setString(_tokenKey, token),
        _preferences!.setString(_refreshTokenKey, refreshToken),
        _preferences!.setString(_idKey, userId),
        _preferences!.setBool(_isEmailVerifiedKey, isEmailVerified),
      ]);
      _cachedIsEmailVerified = isEmailVerified;
      if (kDebugMode) {
        print(
          '✅ Saved auth data: token=$token, refreshToken=$refreshToken, userId=$userId, verified=$isEmailVerified',
        );
      }
    } catch (e) {
      if (kDebugMode) print('❌ Error saving auth data: $e');
      rethrow;
    }
  }

  static Future<void> logoutUser() async {
    try {
      await _ensureInitialized();
      await Future.wait([
        _preferences!.remove(_tokenKey),
        _preferences!.remove(_refreshTokenKey),
        _preferences!.remove(_idKey),
        _preferences!.remove(_isEmailVerifiedKey),
      ]);
      _cachedIsEmailVerified = false;
      if (kDebugMode) print('✅ Cleared stored auth data');
    } catch (e) {
      if (kDebugMode) print('❌ Error clearing auth data: $e');
      rethrow;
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

  static Future<String?> get refreshToken async {
    try {
      await _ensureInitialized();
      final refreshToken = _preferences!.getString(_refreshTokenKey);
      // if (kDebugMode) print('🔍 Retrieved refresh token: $refreshToken');
      debugPrint('🔍 Retrieved refresh token: $refreshToken');
      return refreshToken;
    } catch (e) {
      if (kDebugMode) print('❌ Error retrieving refresh token: $e');
      return null;
    }
  }

  static Future<String?> get userId async {
    try {
      await _ensureInitialized();
      final id = _preferences!.getString(_idKey);
      if (kDebugMode) print('🔍 Retrieved userId: $id');
      return id;
    } catch (e) {
      if (kDebugMode) print('❌ Error retrieving userId: $e');
      return null;
    }
  }

  static Future<bool> get isEmailVerified async {
    try {
      await _ensureInitialized();
      final stored =
          _preferences!.getBool(_isEmailVerifiedKey) ?? _cachedIsEmailVerified;
      _cachedIsEmailVerified = stored;
      if (kDebugMode) print('🔍 Retrieved isEmailVerified: $stored');
      return stored;
    } catch (e) {
      if (kDebugMode) print('❌ Error retrieving email verification: $e');
      return _cachedIsEmailVerified;
    }
  }

  static Future<void> setEmailVerified(bool value) async {
    try {
      await _ensureInitialized();
      await _preferences!.setBool(_isEmailVerifiedKey, value);
      _cachedIsEmailVerified = value;
      if (kDebugMode) print('✅ Updated email verification: $value');
    } catch (e) {
      if (kDebugMode) print('❌ Error updating email verification: $e');
      rethrow;
    }
  }
}
