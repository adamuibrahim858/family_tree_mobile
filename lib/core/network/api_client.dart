import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/core/security/secure_token_storage.dart';

class ApiClient {
  late final Dio _dio;
  final SecureTokenStorage _tokenStorage;

  ApiClient({
    Dio? dio,
    SecureTokenStorage? tokenStorage,
  }) : _tokenStorage = tokenStorage ?? SecureTokenStorage.instance {
    if (dio != null) {
      _dio = dio;
    } else {
      String baseUrl = AppConfig.apiBaseUrl;
      if (baseUrl.isNotEmpty && !baseUrl.endsWith('/')) {
        baseUrl = '$baseUrl/';
      }

      _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );

      // Automatically attach the Sanctum Bearer token from encrypted storage
      // whenever a request does not already specify an Authorization header.
      _dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            final hasAuth = options.headers.keys.any(
              (k) => k.toLowerCase() == 'authorization',
            );
            if (!hasAuth) {
              final token = await _tokenStorage.readToken();
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              }
            }
            handler.next(options);
          },
          onError: (error, handler) async {
            final status = error.response?.statusCode;
            final hadAuth = error.requestOptions.headers.keys.any(
              (k) => k.toLowerCase() == 'authorization',
            );
            if (status == 401 && hadAuth) {
              await _tokenStorage.deleteToken();
            }
            handler.next(error);
          },
        ),
      );
    }
  }

  Dio get dio => _dio;

  /// Returns Dio [Options] with a Bearer token attached when [token] is provided.
  Options? _authOptions(String? token, {Options? base}) {
    if (token == null || token.trim().isEmpty) return base;
    final existing = base?.headers ?? {};
    return Options(
      headers: {
        ...existing,
        'Authorization': 'Bearer ${token.trim()}',
      },
    );
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? token,
    CancelToken? cancelToken,
  }) async {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return _dio.get<T>(
      cleanPath,
      queryParameters: queryParameters,
      options: _authOptions(token, base: options),
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? token,
    CancelToken? cancelToken,
  }) async {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return _dio.post<T>(
      cleanPath,
      data: data,
      queryParameters: queryParameters,
      options: _authOptions(token, base: options),
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? token,
    CancelToken? cancelToken,
  }) async {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return _dio.put<T>(
      cleanPath,
      data: data,
      queryParameters: queryParameters,
      options: _authOptions(token, base: options),
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? token,
    CancelToken? cancelToken,
  }) async {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return _dio.patch<T>(
      cleanPath,
      data: data,
      queryParameters: queryParameters,
      options: _authOptions(token, base: options),
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? token,
    CancelToken? cancelToken,
  }) async {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return _dio.delete<T>(
      cleanPath,
      data: data,
      queryParameters: queryParameters,
      options: _authOptions(token, base: options),
      cancelToken: cancelToken,
    );
  }
}
