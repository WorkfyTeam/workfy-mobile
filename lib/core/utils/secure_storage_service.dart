import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService({FlutterSecureStorage? storage})
    : _storage =
          storage ?? const FlutterSecureStorage(aOptions: AndroidOptions());

  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'auth_refresh_token';
  static const String _tokenExpirationKey = 'auth_token_expiration';
  static const String _userRoleKey = 'user_role';
  static const String _firstLaunchKey = 'is_first_launch';
  static const String _completingProfileKey = 'is_profile_info_completed';

  // Save Token
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  // Save Refresh Token
  Future<void> saveRefreshToken(String refreshToken) async {
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  // Save Token Expiration Date
  Future<void> saveTokenExpiration(String tokenDate) async {
    await _storage.write(key: _tokenExpirationKey, value: tokenDate);
  }

  // Get Token
  Future<String?> getToken() async {
    try {
      return await _storage.read(key: _tokenKey);
    } catch (_) {
      return null;
    }
  }

  // Get Refresh Token
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _refreshTokenKey);
    } catch (_) {
      return null;
    }
  }

  // Get Token Expiration Date
  Future<String?> getTokenExpiration() async {
    try {
      return await _storage.read(key: _tokenExpirationKey);
    } catch (_) {
      return null;
    }
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  // --- Manage first launch state (First Launch) ---
  Future<bool> isFirstLaunch() async {
    try {
      final value = await _storage.read(key: _firstLaunchKey);
      return value == null;
    } catch (_) {
      return true;
    }
  }

  Future<void> setFirstLaunchCompleted() async {
    try {
      await _storage.write(key: _firstLaunchKey, value: 'false');
    } catch (_) {}
  }

  // --- Manage Profile Info Completion ---
  Future<bool> isProfileInfoCompleted() async {
    try {
      final value = await _storage.read(key: _completingProfileKey);
      return value != null;
    } catch (_) {
      return false;
    }
  }

  Future<void> setProfileInfoCompleted() async {
    try {
      await _storage.write(key: _completingProfileKey, value: 'true');
    } catch (_) {}
  }

  // Check if user logged in
  Future<bool> isLoggedIn() async {
    try {
      final value = await _storage.read(key: _tokenKey);
      return value != null && value.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  // Save User Role (job_seeker, employer, service_requester)
  Future<void> saveUserRole(String role) async {
    await _storage.write(key: _userRoleKey, value: role);
  }

  // Get User Role
  Future<String?> getUserRole() async {
    try {
      return await _storage.read(key: _userRoleKey);
    } catch (_) {
      return null;
    }
  }

  // Clear only auth session data while preserving device/onboarding flags
  Future<void> clearSession() async {
    await Future.wait([
      _storage.delete(key: _tokenKey),
      _storage.delete(key: _refreshTokenKey),
      _storage.delete(key: _tokenExpirationKey),
      _storage.delete(key: _userRoleKey),
    ]);
  }

  // Clear All Storage Data
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
