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

  Future<void> _prepare() => _db.ensureSeeded();

  Future<List<Documentary>> getCachedDocumentaries() async {
    await _prepare();
    final rows = await _db.getAllDocumentaryRows();
    return rows.map(documentaryDataToDocumentary).toList();
  }

  Future<List<Documentary>> getDocumentaries() => getCachedDocumentaries();

  Future<Documentary?> getDocumentaryById(int id) async {
    await _prepare();
    final row = await _db.getDocumentaryRowById(id);
    return row != null ? documentaryDataToDocumentary(row) : null;
  }

  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForDocumentaries();
  }

  Future<void> syncDocumentaries() async {
    await _prepare();
    final remote = await _apiService.fetchDocumentaries(page: 1, perPage: 100);
    final now = DateTime.now();
    await _db.saveDocumentaries(remote, now);
    await _db.removeStaleDocumentaries(remote.map((d) => d.id).toList());
  }

  Future<Documentary> createDocumentary(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final effectiveToken = token ?? (await _db.getLocalProfileRow())?.token;
    final created = await _apiService.createDocumentary(
      data,
      token: effectiveToken,
    );
    await _db.saveDocumentary(created, DateTime.now());
    return created;
  }

  Future<Documentary> updateDocumentary(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final effectiveToken = token ?? (await _db.getLocalProfileRow())?.token;
    final updated = await _apiService.updateDocumentary(
      id,
      data,
      token: effectiveToken,
    );
    await _db.saveDocumentary(updated, DateTime.now());
    return updated;
  }

  Future<void> deleteDocumentary(int id, {String? token}) async {
    await _prepare();
    final effectiveToken = token ?? (await _db.getLocalProfileRow())?.token;
    await _apiService.deleteDocumentary(id, token: effectiveToken);
    await _db.deleteDocumentaryById(id);
  }
}
