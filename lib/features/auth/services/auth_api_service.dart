import 'package:dio/dio.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';

class AuthException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, List<String>> validationErrors;

  AuthException(this.message, [this.statusCode, this.validationErrors = const {}]);

  @override
  String toString() => message;
}

class AuthSessionResult {
  final int userId;
  final String name;
  final String email;
  final String role;
  final String accessToken;
  final Person? linkedPerson;

  const AuthSessionResult({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    required this.accessToken,
    this.linkedPerson,
  });
}

class AuthApiService {
  final ApiClient _apiClient;

  AuthApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<AuthSessionResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        'auth/login',
        data: {'email': email.trim(), 'password': password},
      );
      return _parseAuthResponse(response.data, response.statusCode);
    } on DioException catch (e) {
      throw _handleDioException(e, 'signing in');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Unexpected error while signing in: $e');
    }
  }

  Future<AuthSessionResult> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _apiClient.post(
        'auth/register',
        data: {
          'name': name.trim(),
          'email': email.trim(),
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      return _parseAuthResponse(response.data, response.statusCode);
    } on DioException catch (e) {
      throw _handleDioException(e, 'creating account');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Unexpected error while registering: $e');
    }
  }

  Future<void> logout(String token) async {
    try {
      await _apiClient.post('auth/logout', token: token);
    } on DioException catch (e) {
      throw _handleDioException(e, 'signing out');
    }
  }

  Future<Map<String, dynamic>> getProfile(String token) async {
    try {
      final response = await _apiClient.get('auth/profile', token: token);
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
      throw AuthException('Invalid profile response.');
    } on DioException catch (e) {
      throw _handleDioException(e, 'fetching auth profile');
    }
  }

  AuthSessionResult _parseAuthResponse(dynamic body, int? statusCode) {
    if (body is! Map<String, dynamic>) {
      throw AuthException('Malformed authentication response.', statusCode);
    }

    final userMap = body['data'] as Map<String, dynamic>? ?? const {};
    final token = body['access_token'] as String? ?? '';
    if (token.isEmpty) {
      throw AuthException('Server did not return an access token.', statusCode);
    }

    final personJson = body['person'];
    final Person? linkedPerson = personJson is Map<String, dynamic>
        ? Person.fromJson(personJson)
        : null;

    return AuthSessionResult(
      userId: (userMap['id'] as num?)?.toInt() ?? 0,
      name: userMap['name'] as String? ?? '',
      email: userMap['email'] as String? ?? '',
      role: userMap['role'] as String? ?? 'editor',
      accessToken: token,
      linkedPerson: linkedPerson,
    );
  }

  AuthException _handleDioException(DioException e, String action) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return AuthException('Connection timed out while $action.');
    }
    if (e.type == DioExceptionType.connectionError) {
      return AuthException('Cannot reach family-app server.');
    }
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;
    if (data is Map) {
      final msg = data['message']?.toString() ?? 'Error $statusCode while $action.';
      final Map<String, List<String>> errors = {};
      if (data['errors'] is Map) {
        (data['errors'] as Map).forEach((k, v) {
          if (v is List) {
            errors[k.toString()] = v.map((item) => item.toString()).toList();
          }
        });
      }
      return AuthException(msg, statusCode, errors);
    }
    return AuthException('Network error while $action: ${e.message}', statusCode);
  }
}
