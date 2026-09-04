import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/events/services/event_api_service.dart';

class EventRepository {
  final EventApiService _apiService;
  final AppDatabase _db;

  EventRepository({
    EventApiService? apiService,
    AppDatabase? database,
  })  : _apiService = apiService ?? EventApiService(),
        _db = database ?? AppDatabase.instance;

  /// Reads events directly from the local SQLite database.
  Future<List<Event>> getCachedEvents() async {
    final rows = await _db.getAllEventRows();
    return rows.map((row) => eventDataToEvent(row)).toList();
  }

  /// Alias for getCachedEvents to ensure UI reads from local database.
  Future<List<Event>> getEvents() async {
    return getCachedEvents();
  }

  /// Synchronizes events from the remote API into the local SQLite database.
  /// 1. Calls GET /api/events
  /// 2. Saves/updates received events into SQLite
  /// 3. Removes stale events no longer returned by API
  /// 4. Updates lastSyncedAt metadata
  Future<void> syncEvents() async {
    final remoteEvents = await _apiService.fetchEvents(
      page: 1,
      perPage: 100,
      sortField: 'starts_at',
      sortDirection: 'asc',
    );

    final now = DateTime.now();

    // 1. Update / Insert all retrieved events into SQLite
    await _db.saveEvents(remoteEvents, now);

    // 2. Remove stale events that exist in local DB but not in latest API result
    final currentApiIds = remoteEvents.map((e) => e.id).toList();
    await _db.removeStaleEvents(currentApiIds);
  }

  /// Retrieves the last successful sync timestamp from the local database.
  Future<DateTime?> getLastSyncedAt() async {
    return await _db.getLastSyncedTime();
  }
}
