import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient({Dio? dio}) {
    if (dio != null) {
      _dio = dio;
    } else {
      String baseUrl =
          dotenv.env['API_BASE_URL'] ?? 'http://127.0.0.1:8000/api';
      if (!baseUrl.endsWith('/')) {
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
