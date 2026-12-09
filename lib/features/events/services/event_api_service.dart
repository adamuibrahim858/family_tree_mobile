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

  EventApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<Event>> fetchEvents({
    int page = 1,
    int perPage = 100,
    String sortField = 'starts_at',
    String sortDirection = 'asc',
    String? search,
    String? type,
    String? status,
    String? token,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
      'sort_field': sortField,
      'sort_direction': sortDirection,
      if (search != null && search.isNotEmpty) 'search': search,
      if (type != null && type.isNotEmpty) 'type': type,
      if (status != null && status.isNotEmpty) 'status': status,
    };

    try {
      final response = await _apiClient.get(
        'events',
        queryParameters: queryParams,
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final List<dynamic> eventList = data['data'] as List<dynamic>;
          return eventList
              .map((json) => Event.fromJson(json as Map<String, dynamic>))
              .toList();
        }
        throw EventApiException('Malformed API response structure.', statusCode);
      }
      throw _httpException('fetching events', statusCode);
    } on DioException catch (e) {
      throw _dioException(e);
    } catch (e) {
      if (e is EventApiException) rethrow;
      throw EventApiException('Unexpected error while fetching events: $e');
    }
  }

  Future<void> rsvpEvent({
    required int eventId,
    required String status,
    required String token,
  }) async {
    try {
      final response = await _apiClient.post(
        'events/$eventId/rsvp',
        data: {'status': status},
        token: token,
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw _httpException('updating RSVP', response.statusCode);
      }
    } on DioException catch (e) {
      throw _dioException(e);
    } catch (e) {
      if (e is EventApiException) rethrow;
      throw EventApiException('Unexpected error while updating RSVP: $e');
    }
  }

  EventApiException _httpException(String action, int? statusCode) {
    switch (statusCode) {
      case 400:
        return EventApiException('Bad request while $action.', statusCode);
      case 401:
        return EventApiException('Please sign in to RSVP to events.', statusCode);
      case 403:
        return EventApiException('Access forbidden.', statusCode);
      case 404:
        return EventApiException('Events endpoint not found.', statusCode);
      case 422:
        return EventApiException('Invalid RSVP status.', statusCode);
      default:
        if (statusCode != null && statusCode >= 500) {
          return EventApiException(
            'Server error ($statusCode). Please try again later.',
            statusCode,
          );
        }
        return EventApiException(
          'Unexpected response status code: $statusCode',
          statusCode,
        );
    }
  }

  EventApiException _dioException(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return EventApiException(
        'Connection timed out. Please check your network connection.',
      );
    }
    if (e.type == DioExceptionType.connectionError) {
      return EventApiException('No internet connection or server unavailable.');
    }
    if (e.response != null) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) {
        return EventApiException('Please sign in to continue.', 401);
      }
      final message =
          e.response?.data is Map && (e.response?.data as Map)['message'] != null
              ? (e.response?.data as Map)['message'].toString()
              : 'Server returned error status code: $statusCode';
      return EventApiException(message, statusCode);
    }
    return EventApiException('Network error occurred: ${e.message}');
  }
}
