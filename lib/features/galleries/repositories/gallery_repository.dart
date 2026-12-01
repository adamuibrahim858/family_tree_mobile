import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';

class GalleryRepository {
  final AppDatabase _db;

  GalleryRepository({AppDatabase? database})
      : _db = database ?? AppDatabase.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  /// Reads galleries directly from the local SQLite database.
  Future<List<Gallery>> getCachedGalleries() async {
    await _prepare();
    final rows = await _db.getAllGalleryRows();
    return rows.map((row) => galleryDataToGallery(row)).toList();
  }

  /// Alias for [getCachedGalleries].
  Future<List<Gallery>> getGalleries() => getCachedGalleries();

  /// Refreshes local prototype galleries if the database is empty.
  Future<void> syncGalleries() async {
    await _prepare();
    final existing = await _db.getAllGalleryRows();
    if (existing.isEmpty) {
      await _db.saveGalleries(PrototypeData.galleries, DateTime.now());
    }
  }

  /// Retrieves the last local update timestamp.
  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForGalleries();
  }
}
