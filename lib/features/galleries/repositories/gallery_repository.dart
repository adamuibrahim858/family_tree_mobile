import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/galleries/services/gallery_api_service.dart';

class GalleryRepository {
  final GalleryApiService _apiService;
  final AppDatabase _db;

  GalleryRepository({
    GalleryApiService? apiService,
    AppDatabase? database,
  })  : _apiService = apiService ?? GalleryApiService(),
        _db = database ?? AppDatabase.instance;

  /// Reads galleries directly from the local SQLite database.
  Future<List<Gallery>> getCachedGalleries() async {
    final rows = await _db.getAllGalleryRows();
    return rows.map((row) => galleryDataToGallery(row)).toList();
  }

  /// Alias for getCachedGalleries to ensure UI reads from local database.
  Future<List<Gallery>> getGalleries() async {
    return getCachedGalleries();
  }

  /// Synchronizes galleries from the remote API into the local SQLite database.
  /// 1. Calls GET /api/galleries
  /// 2. Saves/updates received galleries into SQLite
  /// 3. Removes stale galleries no longer returned by API
  /// 4. Updates lastSyncedAt metadata
  Future<void> syncGalleries() async {
    final remoteGalleries = await _apiService.fetchGalleries(
      page: 1,
      perPage: 100,
    );

    final now = DateTime.now();

    // 1. Update / Insert all retrieved galleries into SQLite
    await _db.saveGalleries(remoteGalleries, now);

    // 2. Remove stale galleries that exist in local DB but not in latest API result
    final currentApiIds = remoteGalleries.map((g) => g.id).toList();
    await _db.removeStaleGalleries(currentApiIds);
  }

  /// Retrieves the last successful sync timestamp from the local database.
  Future<DateTime?> getLastSyncedAt() async {
    return await _db.getLastSyncedTimeForGalleries();
  }
}
