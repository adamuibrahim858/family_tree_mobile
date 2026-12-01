import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';

class DocumentaryRepository {
  final AppDatabase _db;

  DocumentaryRepository({AppDatabase? database})
      : _db = database ?? AppDatabase.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  // ─── Read from local SQLite ────────────────────────────────────────────────

  /// Reads documentaries directly from the local SQLite database.
  Future<List<Documentary>> getCachedDocumentaries() async {
    await _prepare();
    final rows = await _db.getAllDocumentaryRows();
    return rows.map(documentaryDataToDocumentary).toList();
  }

  /// Alias for [getCachedDocumentaries].
  Future<List<Documentary>> getDocumentaries() => getCachedDocumentaries();

  /// Reads a single documentary from local SQLite.
  Future<Documentary?> getDocumentaryById(int id) async {
    await _prepare();
    final row = await _db.getDocumentaryRowById(id);
    return row != null ? documentaryDataToDocumentary(row) : null;
  }

  /// Returns the timestamp of the last local update.
  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForDocumentaries();
  }

  // ─── Local Refresh / Prototype Seed ────────────────────────────────────────

  /// Ensures prototype documentaries are loaded in local storage.
  Future<void> syncDocumentaries() async {
    await _prepare();
    final existing = await _db.getAllDocumentaryRows();
    if (existing.isEmpty) {
      await _db.saveDocumentaries(PrototypeData.documentaries, DateTime.now());
    }
  }

  // ─── Local CRUD operations ─────────────────────────────────────────────────

  Future<int> _nextDocumentaryId() async {
    final rows = await _db.getAllDocumentaryRows();
    if (rows.isEmpty) return 1;
    final maxId = rows.map((r) => r.id).reduce((a, b) => a > b ? a : b);
    return maxId + 1;
  }

  /// Creates a documentary locally and returns it.
  Future<Documentary> createDocumentary(Map<String, dynamic> data) async {
    await _prepare();
    final id = await _nextDocumentaryId();
    final now = DateTime.now();
    final created = Documentary.fromJson({
      ...data,
      'id': id,
      'created_at': now.toIso8601String(),
      'updated_at': now.toIso8601String(),
    });
    await _db.saveDocumentary(created, now);
    return created;
  }

  /// Updates an existing documentary locally and returns the updated model.
  Future<Documentary> updateDocumentary(int id, Map<String, dynamic> data) async {
    await _prepare();
    final existing = await getDocumentaryById(id);
    final now = DateTime.now();
    final updated = Documentary.fromJson({
      ...data,
      'id': id,
      'created_at': (existing?.createdAt ?? now).toIso8601String(),
      'updated_at': now.toIso8601String(),
    });
    await _db.saveDocumentary(updated, now);
    return updated;
  }

  /// Deletes a documentary from local storage.
  Future<void> deleteDocumentary(int id) async {
    await _prepare();
    await _db.deleteDocumentaryById(id);
  }
}
