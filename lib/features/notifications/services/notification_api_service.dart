import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/notifications/models/system_notification.dart';

class NotificationApiService {
  final ApiClient _apiClient;

  NotificationApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<SystemNotification>> fetchNotifications({
    String? token,
    int page = 1,
    int perPage = 30,
  }) async {
    final response = await _apiClient.get(
      'notifications',
      token: token,
      queryParameters: {'page': page, 'per_page': perPage},
    );

    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .map((e) => SystemNotification.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return const [];
  }

  Future<void> markAsRead(int id, {required String token}) async {
    await _apiClient.post('notifications/$id/read', token: token);
  }
}
