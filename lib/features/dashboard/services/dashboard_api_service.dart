import 'package:family_tree_mobile/core/network/api_client.dart';

class DashboardStatistics {
  final int totalPersons;
  final int alivePersons;
  final int deceasedPersons;
  final int totalMarriages;
  final int activeMarriages;
  final int totalChildren;
  final int totalGalleries;
  final int totalDocumentaries;
  final int upcomingEvents;

  const DashboardStatistics({
    required this.totalPersons,
    required this.alivePersons,
    required this.deceasedPersons,
    required this.totalMarriages,
    required this.activeMarriages,
    required this.totalChildren,
    required this.totalGalleries,
    required this.totalDocumentaries,
    required this.upcomingEvents,
  });

  factory DashboardStatistics.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    return DashboardStatistics(
      totalPersons: (data['total_persons'] as num?)?.toInt() ?? 0,
      alivePersons: (data['alive_persons'] as num?)?.toInt() ?? 0,
      deceasedPersons: (data['deceased_persons'] as num?)?.toInt() ?? 0,
      totalMarriages: (data['total_marriages'] as num?)?.toInt() ?? 0,
      activeMarriages: (data['active_marriages'] as num?)?.toInt() ?? 0,
      totalChildren: (data['total_children'] as num?)?.toInt() ?? 0,
      totalGalleries: (data['total_galleries'] as num?)?.toInt() ?? 0,
      totalDocumentaries: (data['total_documentaries'] as num?)?.toInt() ?? 0,
      upcomingEvents: (data['upcoming_events'] as num?)?.toInt() ?? 0,
    );
  }
}

class DashboardApiService {
  final ApiClient _apiClient;

  DashboardApiService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<DashboardStatistics> fetchStatistics() async {
    final response = await _apiClient.get('dashboard/statistics');
    return DashboardStatistics.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
