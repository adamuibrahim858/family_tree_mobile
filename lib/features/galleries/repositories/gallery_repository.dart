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

  Future<void> _prepare() => _db.ensureSeeded();

  Future<List<Gallery>> getCachedGalleries() async {
    await _prepare();
    final rows = await _db.getAllGalleryRows();
    return rows.map((row) => galleryDataToGallery(row)).toList();
  }

  Future<List<Gallery>> getGalleries() => getCachedGalleries();

  Future<void> syncGalleries() async {
    await _prepare();
    final remoteGalleries = await _apiService.fetchGalleries(
      page: 1,
      perPage: 100,
    );

    final now = DateTime.now();
    await _db.saveGalleries(remoteGalleries, now);
    await _db.removeStaleGalleries(remoteGalleries.map((g) => g.id).toList());
  }

  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForGalleries();
  }
}
