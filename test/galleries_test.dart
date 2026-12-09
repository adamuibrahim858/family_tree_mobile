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
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return galleriesToReturn ?? [];
  }
}

void main() {
  late AppDatabase db;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://127.0.0.1:8000/api');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Galleries Module Unit & Repository Tests', () {
    final sampleJson = {
      'id': 1,
      'person_id': 10,
      'title': 'Graduation & Career Album',
      'description': 'Photos from Law School Graduation',
      'photos': [
        'assets/images/tree_banner.png',
        'assets/images/tree_logo.png',
      ],
      'cover_photo': 'assets/images/tree_banner.png',
      'created_at': '2026-09-04T12:00:00.000000Z',
      'updated_at': '2026-09-04T12:00:00.000000Z',
    };

    test('1. Gallery JSON parsing and field mapping', () {
      final gallery = Gallery.fromJson(sampleJson);

      expect(gallery.id, equals(1));
      expect(gallery.personId, equals(10));
      expect(gallery.title, equals('Graduation & Career Album'));
      expect(gallery.photos.length, equals(2));
      expect(gallery.effectiveCoverPhoto, equals('assets/images/tree_banner.png'));
    });

    test('2. Gallery fallback effectiveCoverPhoto to first photo when cover is null', () {
      final gallery = Gallery.fromJson({
        'id': 2,
        'person_id': 5,
        'title': 'Family Reunion',
        'photos': ['assets/images/tree_logo.png'],
      });
      expect(gallery.coverPhoto, isNull);
      expect(gallery.effectiveCoverPhoto, equals('assets/images/tree_logo.png'));
    });

    test('3. Successful API synchronization and stale pruning', () async {
      final gallery1 = Gallery.fromJson(sampleJson);
      final gallery2 = Gallery.fromJson(Map<String, dynamic>.from(sampleJson)..['id'] = 2);
      await db.saveGalleries([gallery1, gallery2], DateTime.now());

      final mockApi = MockGalleryApiService(galleriesToReturn: [gallery1]);
      final repository = GalleryRepository(apiService: mockApi, database: db);

      await repository.syncGalleries();

      final cached = await repository.getGalleries();
      expect(cached.length, equals(1));
      expect(cached.first.id, equals(1));
      expect(await repository.getLastSyncedAt(), isNotNull);
    });
  });

  group('GalleriesScreen Widget Tests', () {
    final sampleJson = {
      'id': 1,
      'person_id': 10,
      'title': 'Graduation & Career Album',
      'description': 'Photos from Law School Graduation',
      'photos': ['assets/images/tree_banner.png'],
      'cover_photo': 'assets/images/tree_banner.png',
    };

    testWidgets('1. Displays cached galleries without automatic API call', (tester) async {
      final gallery = Gallery.fromJson(sampleJson);
      await db.saveGalleries([gallery], DateTime.now());

      final mockApi = MockGalleryApiService(galleriesToReturn: []);
      final repository = GalleryRepository(apiService: mockApi, database: db);

      await tester.pumpWidget(
        MaterialApp(home: GalleriesScreen(repository: repository)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Graduation & Career Album'), findsOneWidget);
      expect(mockApi.fetchCallCount, equals(0));
    });

    testWidgets('2. Manual reload icon triggers API synchronization', (tester) async {
      final gallery = Gallery.fromJson(sampleJson);
      final mockApi = MockGalleryApiService(galleriesToReturn: [gallery]);
      final repository = GalleryRepository(apiService: mockApi, database: db);

      await tester.pumpWidget(
        MaterialApp(home: GalleriesScreen(repository: repository)),
      );
      await tester.pumpAndSettle();
      expect(find.text('No galleries available'), findsOneWidget);

      await tester.tap(find.byKey(const Key('galleries_sync_button')));
      await tester.pump();
      expect(mockApi.fetchCallCount, equals(1));

      await tester.pumpAndSettle();
      expect(find.text('Graduation & Career Album'), findsOneWidget);
      expect(find.text('Galleries synchronized successfully.'), findsOneWidget);
    });
  });
}
