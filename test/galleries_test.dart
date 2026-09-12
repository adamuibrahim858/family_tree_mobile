import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/galleries/repositories/gallery_repository.dart';
import 'package:family_tree_mobile/features/galleries/services/gallery_api_service.dart';
import 'package:family_tree_mobile/screens/galleries/galleries_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

class MockGalleryApiService extends GalleryApiService {
  List<Gallery>? galleriesToReturn;
  Exception? exceptionToThrow;
  int fetchCallCount = 0;

  MockGalleryApiService({this.galleriesToReturn, this.exceptionToThrow});

  @override
  Future<List<Gallery>> fetchGalleries({
    int page = 1,
    int perPage = 100,
    String? search,
  }) async {
    fetchCallCount++;
    if (exceptionToThrow != null) {
      throw exceptionToThrow!;
    }
    return galleriesToReturn ?? [];
  }
}

void main() {
  late AppDatabase db;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=https://api.example.com/api');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Galleries Module Unit & Repository Tests', () {
    final sampleJson = {
      "id": 1,
      "person_id": 10,
      "title": "Graduation & Career Album",
      "description": "Photos from Law School Graduation",
      "photos": [
        "https://example.com/storage/photos/grad1.jpg",
        "https://example.com/storage/photos/grad2.jpg"
      ],
      "cover_photo": "https://example.com/storage/photos/grad1.jpg",
      "created_at": "2026-09-04T12:00:00.000000Z",
      "updated_at": "2026-09-04T12:00:00.000000Z"
    };

    test('1. Gallery JSON parsing and field mapping', () {
      final gallery = Gallery.fromJson(sampleJson);

      expect(gallery.id, equals(1));
      expect(gallery.personId, equals(10));
      expect(gallery.title, equals("Graduation & Career Album"));
      expect(gallery.description, equals("Photos from Law School Graduation"));
      expect(gallery.photos.length, equals(2));
      expect(gallery.photos[0], equals("https://example.com/storage/photos/grad1.jpg"));
      expect(gallery.photos[1], equals("https://example.com/storage/photos/grad2.jpg"));
      expect(gallery.coverPhoto, equals("https://example.com/storage/photos/grad1.jpg"));
      expect(gallery.effectiveCoverPhoto, equals("https://example.com/storage/photos/grad1.jpg"));
      expect(gallery.createdAt, equals(DateTime.parse("2026-09-04T12:00:00.000000Z")));
    });

    test('2. Gallery fallback effectiveCoverPhoto to first photo when cover is null', () {
      final jsonWithoutCover = {
        "id": 2,
        "person_id": 5,
        "title": "Family Reunion",
        "photos": ["https://example.com/storage/photos/photo1.jpg"],
      };

      final gallery = Gallery.fromJson(jsonWithoutCover);
      expect(gallery.coverPhoto, isNull);
      expect(gallery.effectiveCoverPhoto, equals("https://example.com/storage/photos/photo1.jpg"));
    });

    test('3. Gallery database insertion and retrieval via Drift SQLite', () async {
      final gallery = Gallery.fromJson(sampleJson);
      final syncTime = DateTime.now();

      await db.saveGalleries([gallery], syncTime);

      final rows = await db.getAllGalleryRows();
      expect(rows.length, equals(1));
      expect(rows.first.id, equals(1));
      expect(rows.first.personId, equals(10));
      expect(rows.first.title, equals("Graduation & Career Album"));
      expect(rows.first.photos.length, equals(2));
      expect(rows.first.photos[0], equals("https://example.com/storage/photos/grad1.jpg"));
    });

    test('4. Gallery database retrieval via Repository', () async {
      final gallery = Gallery.fromJson(sampleJson);
      final syncTime = DateTime.now();

      await db.saveGalleries([gallery], syncTime);

      final repository = GalleryRepository(database: db);
      final cachedGalleries = await repository.getCachedGalleries();

      expect(cachedGalleries.length, equals(1));
      expect(cachedGalleries.first.id, equals(1));
      expect(cachedGalleries.first.title, equals(gallery.title));
      expect(cachedGalleries.first.photos, equals(gallery.photos));
    });

    test('5. Successful API synchronization and lastSyncedAt update', () async {
      final remoteGallery = Gallery.fromJson(sampleJson);
      final mockApiService = MockGalleryApiService(galleriesToReturn: [remoteGallery]);
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      await repository.syncGalleries();

      final cachedGalleries = await repository.getGalleries();
      final lastSynced = await repository.getLastSyncedAt();

      expect(cachedGalleries.length, equals(1));
      expect(cachedGalleries.first.id, equals(1));
      expect(lastSynced, isNotNull);
      expect(mockApiService.fetchCallCount, equals(1));
    });

    test('6. Failed API synchronization preserves existing offline cached data', () async {
      final existingGallery = Gallery.fromJson(sampleJson);
      await db.saveGalleries([existingGallery], DateTime.now());

      final mockApiService = MockGalleryApiService(
        exceptionToThrow: GalleryApiException('No internet connection or server unavailable.'),
      );
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      // Verify sync fails with exception
      expect(() => repository.syncGalleries(), throwsA(isA<GalleryApiException>()));

      // Verify existing cached gallery is still intact in SQLite offline
      final cachedGalleries = await repository.getGalleries();
      expect(cachedGalleries.length, equals(1));
      expect(cachedGalleries.first.id, equals(1));
    });

    test('7. Stale gallery removal after successful synchronization', () async {
      // Pre-populate DB with two galleries: ID 1 and ID 2
      final gallery1 = Gallery.fromJson(sampleJson);
      final gallery2Json = Map<String, dynamic>.from(sampleJson)
        ..['id'] = 2
        ..['title'] = 'Old Stale Album';
      final gallery2 = Gallery.fromJson(gallery2Json);

      await db.saveGalleries([gallery1, gallery2], DateTime.now());

      // Verify 2 items exist in local DB
      final initialItems = await db.getAllGalleryRows();
      expect(initialItems.length, equals(2));

      // API sync now returns ONLY Gallery ID 1
      final mockApiService = MockGalleryApiService(galleriesToReturn: [gallery1]);
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      await repository.syncGalleries();

      // Verify Gallery ID 2 was pruned and only Gallery ID 1 remains
      final updatedGalleries = await repository.getGalleries();
      expect(updatedGalleries.length, equals(1));
      expect(updatedGalleries.first.id, equals(1));
    });
  });

  group('GalleriesScreen Widget Tests', () {
    final sampleJson = {
      "id": 1,
      "person_id": 10,
      "title": "Graduation & Career Album",
      "description": "Photos from Law School Graduation",
      "photos": [
        "https://example.com/storage/photos/grad1.jpg",
        "https://example.com/storage/photos/grad2.jpg"
      ],
      "cover_photo": "https://example.com/storage/photos/grad1.jpg",
    };

    testWidgets('1. Displays cached galleries on initial open without automatic API call', (tester) async {
      final gallery = Gallery.fromJson(sampleJson);
      await db.saveGalleries([gallery], DateTime.now());

      final mockApiService = MockGalleryApiService(galleriesToReturn: []);
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: GalleriesScreen(repository: repository),
        ),
      );

      // Wait for initial SQLite load
      await tester.pumpAndSettle();

      // Verify cached gallery is displayed
      expect(find.text("Graduation & Career Album"), findsOneWidget);
      expect(find.text("Photos from Law School Graduation"), findsOneWidget);

      // Verify NO API calls were made on initial open
      expect(mockApiService.fetchCallCount, equals(0));
    });

    testWidgets('2. Displays empty state when no cached data exists', (tester) async {
      final mockApiService = MockGalleryApiService(galleriesToReturn: []);
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: GalleriesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text("No galleries available"), findsOneWidget);
      expect(find.text("Sync Galleries"), findsOneWidget);
      expect(mockApiService.fetchCallCount, equals(0));
    });

    testWidgets('3. Manual reload icon triggers API synchronization', (tester) async {
      final gallery = Gallery.fromJson(sampleJson);
      final mockApiService = MockGalleryApiService(galleriesToReturn: [gallery]);
      final repository = GalleryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: GalleriesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      // Initially empty
      expect(find.text("No galleries available"), findsOneWidget);

      // Tap refresh action icon in AppBar using its stable key
      await tester.tap(find.byKey(const Key('galleries_sync_button')));
      await tester.pump();

      // Verify API was called
      expect(mockApiService.fetchCallCount, equals(1));

      // Settle UI after sync
      await tester.pumpAndSettle();

      // Verify new gallery appears
      expect(find.text("Graduation & Career Album"), findsOneWidget);
      expect(find.text("Galleries synchronized successfully."), findsOneWidget);
    });
  });
}
