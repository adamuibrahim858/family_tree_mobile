import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';

class GalleryApiException implements Exception {
  final String message;
  final int? statusCode;

  GalleryApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class GalleryApiService {
  final ApiClient _apiClient;

  GalleryApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<Gallery>> fetchGalleries({
    int page = 1,
    int perPage = 100,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
    };

    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    try {
      final response = await _apiClient.get(
        'galleries',
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode;

      if (statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final dynamic rawList = data['data'];
          if (rawList is List) {
            return rawList
                .map((json) => Gallery.fromJson(json as Map<String, dynamic>))
                .toList();
          }
          return [];
        } else if (data is List) {
          return data
              .map((json) => Gallery.fromJson(json as Map<String, dynamic>))
              .toList();
        } else {
          throw GalleryApiException('Malformed API response structure.', statusCode);
        }
      } else if (statusCode == 400) {
        throw GalleryApiException('Bad request. Please check input parameters.', statusCode);
      } else if (statusCode == 401) {
        throw GalleryApiException('Unauthorized request.', statusCode);
      } else if (statusCode == 403) {
        throw GalleryApiException('Access forbidden.', statusCode);
      } else if (statusCode == 404) {
        throw GalleryApiException('Galleries endpoint not found.', statusCode);
      } else if (statusCode == 422) {
        throw GalleryApiException('Unprocessable entity.', statusCode);
      } else if (statusCode != null && statusCode >= 500) {
        throw GalleryApiException('Server error ($statusCode). Please try again later.', statusCode);
      } else {
        throw GalleryApiException('Unexpected response status code: $statusCode', statusCode);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw GalleryApiException('Connection timed out. Please check your network connection.');
      } else if (e.type == DioExceptionType.connectionError) {
        throw GalleryApiException('No internet connection or server unavailable.');
      } else if (e.response != null) {
        final statusCode = e.response?.statusCode;
        final message = e.response?.data is Map && (e.response?.data as Map)['message'] != null
            ? (e.response?.data as Map)['message'].toString()
            : 'Server returned error status code: $statusCode';
        throw GalleryApiException(message, statusCode);
      } else {
        throw GalleryApiException('Network error occurred: ${e.message}');
      }
    } catch (e) {
      if (e is GalleryApiException) rethrow;
      throw GalleryApiException('Unexpected error while fetching galleries: $e');
    }
  }
}
