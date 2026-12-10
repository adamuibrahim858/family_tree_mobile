import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Stores Sanctum Bearer tokens in platform-encrypted storage (Android Keystore,
/// iOS Keychain, Windows Credential Locker, Web Crypto) with an in-memory cache
/// and safe fallback during headless unit/widget tests.
class SecureTokenStorage {
  static const String _tokenKey = 'salman_family_sanctum_token';

  static final SecureTokenStorage instance = SecureTokenStorage._();

  final FlutterSecureStorage _storage;
  String? _cachedToken;
  bool _hasLoaded = false;

  SecureTokenStorage._({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
            );

  @visibleForTesting
  SecureTokenStorage.withStorage(FlutterSecureStorage storage)
      : _storage = storage;

  Future<String?> readToken() async {
    if (_hasLoaded) return _cachedToken;
    try {
      final value = await _storage.read(key: _tokenKey);
      _cachedToken = (value != null && value.trim().isNotEmpty)
          ? value.trim()
          : null;
      _hasLoaded = true;
      return _cachedToken;
    } on MissingPluginException {
      _hasLoaded = true;
      return _cachedToken;
    } catch (_) {
      return _cachedToken;
    }
  }

  Future<void> writeToken(String token) async {
    final cleaned = token.trim();
    _cachedToken = cleaned.isEmpty ? null : cleaned;
    _hasLoaded = true;

    try {
      if (_cachedToken == null) {
        await _storage.delete(key: _tokenKey);
      } else {
        await _storage.write(key: _tokenKey, value: _cachedToken);
      }
    } on MissingPluginException {
      // Headless unit/widget tests without platform channel bindings use memory cache.
    } catch (_) {}
  }

  Future<void> deleteToken() async {
    _cachedToken = null;
    _hasLoaded = true;
    try {
      await _storage.delete(key: _tokenKey);
    } on MissingPluginException {
      // Headless unit/widget tests without platform channel bindings.
    } catch (_) {}
  }

  @visibleForTesting
  void resetForTesting() {
    _cachedToken = null;
    _hasLoaded = false;
  }
}
