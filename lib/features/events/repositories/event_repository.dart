import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';

class EventRepository {
  final AppDatabase _db;

  EventRepository({AppDatabase? database}) : _db = database ?? AppDatabase.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  /// Reads events directly from the local SQLite database.
  Future<List<Event>> getCachedEvents() async {
    await _prepare();
    final rows = await _db.getAllEventRows();
    return rows.map((row) => eventDataToEvent(row)).toList();
  }

  /// Alias for [getCachedEvents].
  Future<List<Event>> getEvents() => getCachedEvents();

  /// Refreshes local prototype events if the database is empty.
  Future<void> syncEvents() async {
    await _prepare();
    final existing = await _db.getAllEventRows();
    if (existing.isEmpty) {
      await _db.saveEvents(PrototypeData.events, DateTime.now());
    }
  }

  /// Retrieves the last local update timestamp.
  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTime();
  }
}
