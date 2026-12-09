import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/features/histories/models/family_history.dart';

class HistoryApiService {
  final ApiClient _apiClient;

  HistoryApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<FamilyHistory>> fetchHistories({
    int page = 1,
    int perPage = 50,
    String? search,
  }) async {
    final response = await _apiClient.get(
      'histories',
      queryParameters: {
        'page': page,
        'per_page': perPage,
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      },
    );

    final data = response.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .map((e) => FamilyHistory.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return const [];
  }
}
