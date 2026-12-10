import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';

class PersonApiException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, List<String>> validationErrors;

  PersonApiException(
    this.message, [
    this.statusCode,
    this.validationErrors = const {},
  ]);

  @override
  String toString() => message;
}

class PersonApiService {
  final ApiClient _apiClient;

  PersonApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<Person>> fetchPersons({
    int page = 1,
    int perPage = 50,
    String? search,
    String? gender,
    String? status,
    String? maritalStatus,
    String? state,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'per_page': perPage,
      if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      if (gender != null && gender.trim().isNotEmpty) 'gender': gender.trim(),
      if (status != null && status.trim().isNotEmpty) 'status': status.trim(),
      if (maritalStatus != null && maritalStatus.trim().isNotEmpty)
        'marital_status': maritalStatus.trim(),
      if (state != null && state.trim().isNotEmpty) 'state': state.trim(),
    };

    try {
      final response = await _apiClient.get(
        'persons',
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        return _parseList(response.data, statusCode);
      }
      throw _httpException('fetching persons', statusCode);
    } on DioException catch (e) {
      throw _dioException(e, 'fetching persons');
    } catch (e) {
      if (e is PersonApiException) rethrow;
      throw PersonApiException('Unexpected error while fetching persons: $e');
    }
  }

  Future<Person> getPersonById(int id) async {
    try {
      final response = await _apiClient.get('persons/$id');

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        return _parseSingle(response.data, statusCode);
      } else if (statusCode == 404) {
        throw PersonApiException('Person not found on remote server.', 404);
      }
      throw _httpException('fetching person details', statusCode);
    } on DioException catch (e) {
      throw _dioException(e, 'fetching person details');
    } catch (e) {
      if (e is PersonApiException) rethrow;
      throw PersonApiException('Unexpected error while fetching person: $e');
    }
  }

  Future<Person> createPerson(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    try {
      final response = await _apiClient.post(
        'persons',
        data: data,
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200 || statusCode == 201) {
        return _parseSingle(response.data, statusCode);
      } else if (statusCode == 422) {
        throw _validationException(response.data, statusCode);
      }
      throw _httpException('creating person', statusCode);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw _validationException(e.response?.data, 422);
      }
      throw _dioException(e, 'creating person');
    } catch (e) {
      if (e is PersonApiException) rethrow;
      throw PersonApiException('Unexpected error while creating person: $e');
    }
  }

  Future<Person> updatePerson(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    try {
      final response = await _apiClient.put(
        'persons/$id',
        data: data,
        token: token,
      );

      final statusCode = response.statusCode;
      if (statusCode == 200) {
        return _parseSingle(response.data, statusCode);
      } else if (statusCode == 422) {
        throw _validationException(response.data, statusCode);
      }
      throw _httpException('updating person', statusCode);
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        throw _validationException(e.response?.data, 422);
      }
      throw _dioException(e, 'updating person');
    } catch (e) {
      if (e is PersonApiException) rethrow;
      throw PersonApiException('Unexpected error while updating person: $e');
    }
  }

  Future<void> deletePerson(int id, {String? token}) async {
    try {
      final response = await _apiClient.delete('persons/$id', token: token);
      final statusCode = response.statusCode;
      if (statusCode != 200 && statusCode != 204) {
        throw _httpException('deleting person', statusCode);
      }
    } on DioException catch (e) {
      throw _dioException(e, 'deleting person');
    } catch (e) {
      if (e is PersonApiException) rethrow;
      throw PersonApiException('Unexpected error while deleting person: $e');
    }
  }

  Future<Map<String, dynamic>?> fetchRelationship(
    int personAId,
    int personBId, {
    String? token,
  }) async {
    try {
      final response = await _apiClient.get(
        'persons/relationship',
        queryParameters: {'person_a': personAId, 'person_b': personBId},
        token: token,
      );
      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        final map = response.data as Map<String, dynamic>;
        final data = map['data'];
        if (data is Map<String, dynamic>) {
          return data;
        }
      }
      return null;
    } on DioException catch (e) {
      throw _dioException(e, 'fetching relationship');
    }
  }

  List<Person> _parseList(dynamic data, int? statusCode) {
    if (data is Map<String, dynamic> && data.containsKey('data')) {
      final rawList = data['data'];
      if (rawList is List) {
        return rawList
            .map((json) => Person.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return const [];
    } else if (data is List) {
      return data
          .map((json) => Person.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw PersonApiException('Malformed API response structure.', statusCode);
  }

  Person _parseSingle(dynamic data, int? statusCode) {
    if (data is Map<String, dynamic>) {
      final obj =
          data.containsKey('data') && data['data'] is Map<String, dynamic>
              ? data['data'] as Map<String, dynamic>
              : data;
      return Person.fromJson(obj);
    }
    throw PersonApiException('Malformed API response structure.', statusCode);
  }

  PersonApiException _httpException(String action, int? statusCode) {
    switch (statusCode) {
      case 400:
        return PersonApiException('Bad request while $action.', statusCode);
      case 401:
        return PersonApiException(
          'Sign in required to complete this action.',
          statusCode,
        );
      case 403:
        return PersonApiException('Access forbidden.', statusCode);
      case 404:
        return PersonApiException('Person not found on server.', statusCode);
      case 422:
        return PersonApiException('Validation failed.', statusCode);
      default:
        if (statusCode != null && statusCode >= 500) {
          return PersonApiException(
            'Server error ($statusCode). Please try again later.',
            statusCode,
          );
        }
        return PersonApiException(
          'Unexpected response status: $statusCode',
          statusCode,
        );
    }
  }

  PersonApiException _validationException(dynamic responseData, int? statusCode) {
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

    return PersonApiException(message, statusCode, errors);
  }

  PersonApiException _dioException(DioException e, String action) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return PersonApiException('Connection timed out. Please check your network.');
    }
    if (e.type == DioExceptionType.connectionError) {
      return PersonApiException('No internet connection or server unavailable.');
    }
    if (e.response != null) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) {
        return PersonApiException(
          'Authentication required. Please sign in on your Profile screen.',
          401,
        );
      }
      final message =
          e.response?.data is Map && (e.response?.data as Map)['message'] != null
              ? (e.response?.data as Map)['message'].toString()
              : 'Server returned error $statusCode while $action.';
      return PersonApiException(message, statusCode);
    }
    return PersonApiException('Network error while $action: ${e.message}');
  }
}
