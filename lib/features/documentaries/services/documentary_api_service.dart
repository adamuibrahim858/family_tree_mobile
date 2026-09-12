import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';

class DocumentaryApiException implements Exception {
  final String message;
  final int? statusCode;
  /// Validation errors keyed by field name, from 422 responses.
  final Map<String, List<String>> validationErrors;

  DocumentaryApiException(this.message, [this.statusCode, this.validationErrors = const {}]);

  @override
  String toString() => message;
}

class DocumentaryApiService {
  final ApiClient _apiClient;

  DocumentaryApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  // ─── READ (public — no token required) ─────────────────────────────────────

  Future<List<Documentary>> fetchDocumentaries({
    int page = 1,
    int perPage = 100,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
    };

    try {
      final response = await _apiClient.get(
        'documentaries',
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        return _parseList(response.data, statusCode);
      } else {
        throw _httpException('fetching documentaries', statusCode);
      }
    } on DioException catch (e) {
      throw _dioException(e, 'fetching documentaries');
    } catch (e) {
      if (e is DocumentaryApiException) rethrow;
      throw DocumentaryApiException('Unexpected error while fetching documentaries: $e');
    }
  }

  // ─── WRITE (protected — Bearer token required) ──────────────────────────────

  Future<Documentary> createDocumentary(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    try {
      final response = await _apiClient.post(
        'documentaries',
        data: data,
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200 || statusCode == 201) {
        return _parseSingle(response.data, statusCode);
      } else if (statusCode == 422) {
        throw _validationException(response.data, statusCode);
      } else {
        throw _httpException('creating documentary', statusCode);
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw _validationException(e.response?.data, 422);
      }
      throw _dioException(e, 'creating documentary');
    } catch (e) {
      if (e is DocumentaryApiException) rethrow;
      throw DocumentaryApiException('Unexpected error while creating documentary: $e');
    }
  }

  Future<Documentary> updateDocumentary(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    try {
      final response = await _apiClient.put(
        'documentaries/$id',
        data: data,
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        return _parseSingle(response.data, statusCode);
      } else if (statusCode == 422) {
        throw _validationException(response.data, statusCode);
      } else {
        throw _httpException('updating documentary', statusCode);
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw _validationException(e.response?.data, 422);
      }
      throw _dioException(e, 'updating documentary');
    } catch (e) {
      if (e is DocumentaryApiException) rethrow;
      throw DocumentaryApiException('Unexpected error while updating documentary: $e');
    }
  }

  Future<void> deleteDocumentary(int id, {String? token}) async {
    try {
      final response = await _apiClient.delete(
        'documentaries/$id',
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode != 200 && statusCode != 204) {
        throw _httpException('deleting documentary', statusCode);
      }
    } on DioException catch (e) {
      throw _dioException(e, 'deleting documentary');
    } catch (e) {
      if (e is DocumentaryApiException) rethrow;
      throw DocumentaryApiException('Unexpected error while deleting documentary: $e');
    }
  }

  // ─── Helpers ────────────────────────────────────────────────────────────────

  List<Documentary> _parseList(dynamic data, int? statusCode) {
    if (data is Map<String, dynamic> && data.containsKey('data')) {
      final rawList = data['data'];
      if (rawList is List) {
        return rawList
            .map((json) => Documentary.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } else if (data is List) {
      return data
          .map((json) => Documentary.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw DocumentaryApiException('Malformed API response structure.', statusCode);
  }

  Documentary _parseSingle(dynamic data, int? statusCode) {
    if (data is Map<String, dynamic>) {
      // Handle {"data": {...}} envelope or bare object
      final obj = data.containsKey('data') && data['data'] is Map<String, dynamic>
          ? data['data'] as Map<String, dynamic>
          : data;
      return Documentary.fromJson(obj);
    }
    throw DocumentaryApiException('Malformed API response structure.', statusCode);
  }

  DocumentaryApiException _httpException(String action, int? statusCode) {
    switch (statusCode) {
      case 400:
        return DocumentaryApiException('Bad request while $action.', statusCode);
      case 401:
        return DocumentaryApiException('Unauthorized. Please provide a valid token.', statusCode);
      case 403:
        return DocumentaryApiException('Access forbidden.', statusCode);
      case 404:
        return DocumentaryApiException('Documentary not found.', statusCode);
      case 422:
        return DocumentaryApiException('Validation failed.', statusCode);
      default:
        if (statusCode != null && statusCode >= 500) {
          return DocumentaryApiException('Server error ($statusCode). Please try again.', statusCode);
        }
        return DocumentaryApiException('Unexpected response status: $statusCode', statusCode);
    }
  }

  DocumentaryApiException _validationException(dynamic responseData, int? statusCode) {
    final Map<String, List<String>> errors = {};
    String message = 'Validation failed.';

    if (responseData is Map) {
      if (responseData['message'] is String) {
        message = responseData['message'] as String;
      }
      if (responseData['errors'] is Map) {
        (responseData['errors'] as Map).forEach((key, value) {
          if (value is List) {
            errors[key.toString()] = value.map((v) => v.toString()).toList();
          }
        });
      }
    }

    return DocumentaryApiException(message, statusCode, errors);
  }

  DocumentaryApiException _dioException(DioException e, String action) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return DocumentaryApiException('Connection timed out. Please check your network connection.');
    }
    if (e.type == DioExceptionType.connectionError) {
      return DocumentaryApiException('No internet connection or server unavailable.');
    }
    if (e.response != null) {
      final statusCode = e.response?.statusCode;
      final message =
          e.response?.data is Map && (e.response?.data as Map)['message'] != null
              ? (e.response?.data as Map)['message'].toString()
              : 'Server returned error $statusCode while $action.';
      return DocumentaryApiException(message, statusCode);
    }
    return DocumentaryApiException('Network error while $action: ${e.message}');
  }
}
