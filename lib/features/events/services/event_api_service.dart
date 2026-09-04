import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';

class EventApiException implements Exception {
  final String message;
  final int? statusCode;

  EventApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class EventApiService {
  final ApiClient _apiClient;

  EventApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<Event>> fetchEvents({
    int page = 1,
    int perPage = 100,
    String sortField = 'starts_at',
    String sortDirection = 'asc',
    String? search,
    String? type,
    String? status,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
      'sort_field': sortField,
      'sort_direction': sortDirection,
    };

    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }
    if (type != null && type.isNotEmpty) {
      queryParams['type'] = type;
    }
    if (status != null && status.isNotEmpty) {
      queryParams['status'] = status;
    }

    try {
      final response = await _apiClient.get(
        'events',
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode;

      if (statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final List<dynamic> eventList = data['data'] as List<dynamic>;
          return eventList.map((json) => Event.fromJson(json as Map<String, dynamic>)).toList();
        } else {
          throw EventApiException('Malformed API response structure.', statusCode);
        }
      } else if (statusCode == 400) {
        throw EventApiException('Bad request. Please check input parameters.', statusCode);
      } else if (statusCode == 401) {
        throw EventApiException('Unauthorized request.', statusCode);
      } else if (statusCode == 403) {
        throw EventApiException('Access forbidden.', statusCode);
      } else if (statusCode == 404) {
        throw EventApiException('Events endpoint not found.', statusCode);
      } else if (statusCode == 422) {
        throw EventApiException('Unprocessable entity.', statusCode);
      } else if (statusCode != null && statusCode >= 500) {
        throw EventApiException('Server error ($statusCode). Please try again later.', statusCode);
      } else {
        throw EventApiException('Unexpected response status code: $statusCode', statusCode);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw EventApiException('Connection timed out. Please check your network connection.');
      } else if (e.type == DioExceptionType.connectionError) {
        throw EventApiException('No internet connection or server unavailable.');
      } else if (e.response != null) {
        final statusCode = e.response?.statusCode;
        final message = e.response?.data is Map && (e.response?.data as Map)['message'] != null
            ? (e.response?.data as Map)['message'].toString()
            : 'Server returned error status code: $statusCode';
        throw EventApiException(message, statusCode);
      } else {
        throw EventApiException('Network error occurred: ${e.message}');
      }
    } catch (e) {
      if (e is EventApiException) rethrow;
      throw EventApiException('Unexpected error while fetching events: $e');
    }
  }
}
