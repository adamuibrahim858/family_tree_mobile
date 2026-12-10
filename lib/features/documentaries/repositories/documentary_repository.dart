import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/core/security/secure_token_storage.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/services/documentary_api_service.dart';

class DocumentaryRepository {
  final DocumentaryApiService _apiService;
  final AppDatabase _db;
  final SecureTokenStorage _tokenStorage;

  DocumentaryRepository({
    DocumentaryApiService? apiService,
    AppDatabase? database,
    SecureTokenStorage? tokenStorage,
  })  : _apiService = apiService ?? DocumentaryApiService(),
        _db = database ?? AppDatabase.instance,
        _tokenStorage = tokenStorage ?? SecureTokenStorage.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  Future<String?> _readToken() async {
    final secure = await _tokenStorage.readToken();
    if (secure != null && secure.isNotEmpty) return secure;
    return (await _db.getLocalProfileRow())?.token;
  }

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
    const perPage = 100;
    final allRemote = <Documentary>[];

    for (var page = 1; page <= 50; page++) {
      final batch = await _apiService.fetchDocumentaries(
        page: page,
        perPage: perPage,
      );
      allRemote.addAll(batch);
      if (batch.length < perPage) break;
    }

    final now = DateTime.now();
    await _db.saveDocumentaries(allRemote, now);
    await _db.removeStaleDocumentaries(allRemote.map((d) => d.id).toList());
  }

  Future<Documentary> createDocumentary(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final effectiveToken = token ?? await _readToken();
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
    final effectiveToken = token ?? await _readToken();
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
    final effectiveToken = token ?? await _readToken();
    await _apiService.deleteDocumentary(id, token: effectiveToken);
    await _db.deleteDocumentaryById(id);
  }
}
