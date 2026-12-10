import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Centralized runtime configuration supporting `--dart-define` overrides for
/// production releases while keeping safe local defaults during debug sessions.
class AppConfig {
  const AppConfig._();

  static const String _dartDefineApiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  static const String _dartDefineEnableDemoData = String.fromEnvironment(
    'ENABLE_DEMO_DATA',
    defaultValue: '',
  );

  /// Optional test hook to exercise production vs. demo behavior in tests.
  @visibleForTesting
  static bool? enableDemoDataOverride;

  /// Optional test hook to override API base URL in tests.
  @visibleForTesting
  static String? apiBaseUrlOverride;

  /// Active Laravel API base URL (e.g. `https://api.salmanfamily.ng/api`).
  ///
  /// Resolution order:
  /// 1. [apiBaseUrlOverride] (tests only)
  /// 2. `--dart-define=API_BASE_URL=...` (recommended for production builds)
  /// 3. `.env` `API_BASE_URL` (local development)
  /// 4. `http://127.0.0.1:8000/api` (debug fallback only)
  static String get apiBaseUrl {
    if (apiBaseUrlOverride != null && apiBaseUrlOverride!.trim().isNotEmpty) {
      return _trimTrailingSlash(apiBaseUrlOverride!.trim());
    }

    if (_dartDefineApiBaseUrl.trim().isNotEmpty) {
      return _trimTrailingSlash(_dartDefineApiBaseUrl.trim());
    }

    final envUrl = dotenv.isInitialized ? dotenv.env['API_BASE_URL'] : null;
    if (envUrl != null && envUrl.trim().isNotEmpty) {
      return _trimTrailingSlash(envUrl.trim());
    }

    if (kDebugMode) {
      return 'http://127.0.0.1:8000/api';
    }

    return '';
  }

  /// Backend origin without the `/api` suffix (used for resolving `/storage/...` media URLs).
  static String get apiOrigin {
    final base = apiBaseUrl;
    if (base.isEmpty) return '';
    if (base.endsWith('/api')) {
      return base.substring(0, base.length - 4);
    }
    return base;
  }

  /// Whether local prototype/demo data seeding is allowed.
  ///
  /// Automatically `false` in release/production builds unless explicitly enabled
  /// via `--dart-define=ENABLE_DEMO_DATA=true`.
  static bool get enableDemoData {
    if (enableDemoDataOverride != null) {
      return enableDemoDataOverride!;
    }
    if (_dartDefineEnableDemoData.isNotEmpty) {
      return _dartDefineEnableDemoData.toLowerCase() == 'true';
    }
    return kDebugMode;
  }

  /// Resolves a media path (local asset, absolute URL, or relative Laravel storage path)
  /// into a usable image/document URI.
  static String? resolveMediaUrl(String? rawPath) {
    final trimmed = rawPath?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;

    if (trimmed.startsWith('assets/') ||
        trimmed.startsWith('http://') ||
        trimmed.startsWith('https://')) {
      return trimmed;
    }

    final origin = apiOrigin;
    if (origin.isEmpty) return trimmed;

    if (trimmed.startsWith('/')) {
      return '$origin$trimmed';
    }
    if (trimmed.startsWith('storage/')) {
      return '$origin/$trimmed';
    }
    return '$origin/storage/$trimmed';
  }

  static String _trimTrailingSlash(String url) {
    return url.endsWith('/') ? url.substring(0, url.length - 1) : url;
  }
}
