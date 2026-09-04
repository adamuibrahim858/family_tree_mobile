import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient({Dio? dio}) {
    if (dio != null) {
      _dio = dio;
    } else {
      String baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://api.example.com/api';
      if (!baseUrl.endsWith('/')) {
        baseUrl = '$baseUrl/';
      }

      _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 15),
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

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    // Remove leading slash to ensure correct resolution against baseUrl ending with slash
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    return await _dio.get<T>(
      cleanPath,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
