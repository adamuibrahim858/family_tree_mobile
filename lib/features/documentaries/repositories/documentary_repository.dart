import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/services/documentary_api_service.dart';

class DocumentaryRepository {
  final DocumentaryApiService _apiService;
  final AppDatabase _db;

  DocumentaryRepository({
    DocumentaryApiService? apiService,
    AppDatabase? database,
  })  : _apiService = apiService ?? DocumentaryApiService(),
        _db = database ?? AppDatabase.instance;

  // ─── Read from local SQLite ────────────────────────────────────────────────

  /// Reads documentaries directly from the local SQLite database (no network).
  Future<List<Documentary>> getCachedDocumentaries() async {
    final rows = await _db.getAllDocumentaryRows();
    return rows.map(documentaryDataToDocumentary).toList();
  }

  /// Alias for [getCachedDocumentaries] — UI should always read from local DB.
  Future<List<Documentary>> getDocumentaries() => getCachedDocumentaries();

  /// Reads a single documentary from local SQLite.
  Future<Documentary?> getDocumentaryById(int id) async {
    final row = await _db.getDocumentaryRowById(id);
    return row != null ? documentaryDataToDocumentary(row) : null;
  }

  /// Returns the timestamp of the last successful sync.
  Future<DateTime?> getLastSyncedAt() => _db.getLastSyncedTimeForDocumentaries();

  // ─── Sync (GET all → overwrite local) ─────────────────────────────────────

  /// Fetches the full documentary list from the API and overwrites local cache.
  /// Stale records (no longer on remote) are removed.
  Future<void> syncDocumentaries() async {
    final remote = await _apiService.fetchDocumentaries(page: 1, perPage: 100);
    final now = DateTime.now();
    await _db.saveDocumentaries(remote, now);
    await _db.removeStaleDocumentaries(remote.map((d) => d.id).toList());
  }

  // ─── Write operations (require Sanctum token) ──────────────────────────────

  /// Creates a documentary via POST, persists it locally, returns it.
  Future<Documentary> createDocumentary(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    final created = await _apiService.createDocumentary(data, token: token);
    await _db.saveDocumentary(created, DateTime.now());
    return created;
  }

  /// Updates a documentary via PUT, updates it locally, returns updated model.
  Future<Documentary> updateDocumentary(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    final updated = await _apiService.updateDocumentary(id, data, token: token);
    await _db.saveDocumentary(updated, DateTime.now());
    return updated;
  }

  /// Deletes a documentary via DELETE, removes it from local cache.
  Future<void> deleteDocumentary(int id, {String? token}) async {
    await _apiService.deleteDocumentary(id, token: token);
    await _db.deleteDocumentaryById(id);
  }
}
