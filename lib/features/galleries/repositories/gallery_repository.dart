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
    const perPage = 100;
    final allRemote = <Gallery>[];

    for (var page = 1; page <= 50; page++) {
      final batch = await _apiService.fetchGalleries(
        page: page,
        perPage: perPage,
      );
      allRemote.addAll(batch);
      if (batch.length < perPage) break;
    }

    final now = DateTime.now();
    await _db.saveGalleries(allRemote, now);
    await _db.removeStaleGalleries(allRemote.map((g) => g.id).toList());
  }

  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForGalleries();
  }
}
