import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/repositories/documentary_repository.dart';
import 'package:family_tree_mobile/features/documentaries/services/documentary_api_service.dart';
import 'package:family_tree_mobile/screens/documentaries/documentaries_screen.dart';
import 'package:family_tree_mobile/screens/documentaries/documentary_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

class MockDocumentaryApiService extends DocumentaryApiService {
  List<Documentary>? docsToReturn;
  Documentary? docToReturnOnCreate;
  Documentary? docToReturnOnUpdate;
  Exception? exceptionToThrow;
  int fetchCallCount = 0;
  int createCallCount = 0;
  int updateCallCount = 0;
  int deleteCallCount = 0;

  MockDocumentaryApiService({
    this.docsToReturn,
    this.docToReturnOnCreate,
    this.docToReturnOnUpdate,
    this.exceptionToThrow,
  });

  @override
  Future<List<Documentary>> fetchDocumentaries({
    int page = 1,
    int perPage = 100,
    String? status,
    int? personId,
  }) async {
    fetchCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return docsToReturn ?? [];
  }

  @override
  Future<Documentary> createDocumentary(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    createCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return docToReturnOnCreate ??
        Documentary(
          id: 99,
          title: data['title'] as String? ?? 'Created Doc',
          content: data['content'] as String?,
          photos: (data['photos'] as List?)?.map((e) => e.toString()).toList() ?? [],
          videoUrl: data['video_url'] as String?,
          status: data['status'] as String? ?? 'published',
          personId: data['person_id'] as int?,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<Documentary> updateDocumentary(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    updateCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return docToReturnOnUpdate ??
        Documentary(
          id: id,
          title: data['title'] as String? ?? 'Updated Doc',
          content: data['content'] as String?,
          photos: (data['photos'] as List?)?.map((e) => e.toString()).toList() ?? [],
          videoUrl: data['video_url'] as String?,
          status: data['status'] as String? ?? 'published',
          personId: data['person_id'] as int?,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<void> deleteDocumentary(int id, {String? token}) async {
    deleteCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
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

  final sampleJson = {
    "id": 1,
    "person_id": 42,
    "title": "History of the Salman Dynasty",
    "content": "A deep dive into five generations of family leadership and heritage.",
    "photos": [
      "https://example.com/photos/doc1.jpg",
      "https://example.com/photos/doc2.jpg"
    ],
    "video_url": "https://www.youtube.com/watch?v=sample123",
    "status": "published",
    "created_at": "2026-09-01T10:00:00.000000Z",
    "updated_at": "2026-09-02T12:00:00.000000Z"
  };

  group('Documentary Model & Database Unit Tests', () {
    test('1. Documentary JSON parsing and getters', () {
      final doc = Documentary.fromJson(sampleJson);

      expect(doc.id, equals(1));
      expect(doc.personId, equals(42));
      expect(doc.title, equals("History of the Salman Dynasty"));
      expect(doc.content, contains("deep dive"));
      expect(doc.photos.length, equals(2));
      expect(doc.photos[0], equals("https://example.com/photos/doc1.jpg"));
      expect(doc.videoUrl, equals("https://www.youtube.com/watch?v=sample123"));
      expect(doc.status, equals("published"));
      expect(doc.hasVideo, isTrue);
      expect(doc.effectiveCoverPhoto, equals("https://example.com/photos/doc1.jpg"));
      expect(doc.createdAt, equals(DateTime.parse("2026-09-01T10:00:00.000000Z")));
      expect(doc.updatedAt, equals(DateTime.parse("2026-09-02T12:00:00.000000Z")));
    });

    test('2. Documentary without photos or video', () {
      final json = {
        "id": 2,
        "title": "Short Memoir",
        "photos": [],
      };

      final doc = Documentary.fromJson(json);
      expect(doc.hasVideo, isFalse);
      expect(doc.effectiveCoverPhoto, isNull);
      expect(doc.personId, isNull);
      expect(doc.content, isNull);
    });

    test('3. Database insert, query, and single upsert via Drift SQLite', () async {
      final doc = Documentary.fromJson(sampleJson);
      final syncTime = DateTime.now();

      await db.saveDocumentaries([doc], syncTime);

      final rows = await db.getAllDocumentaryRows();
      expect(rows.length, equals(1));
      expect(rows.first.id, equals(1));
      expect(rows.first.title, equals("History of the Salman Dynasty"));
      expect(rows.first.photos.length, equals(2));
      expect(rows.first.videoUrl, equals("https://www.youtube.com/watch?v=sample123"));

      // Single upsert update
      final updated = doc.copyWith(title: "Updated Dynasty History");
      await db.saveDocumentary(updated, DateTime.now());

      final updatedRows = await db.getAllDocumentaryRows();
      expect(updatedRows.length, equals(1));
      expect(updatedRows.first.title, equals("Updated Dynasty History"));
    });

    test('4. Database delete by ID', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      expect((await db.getAllDocumentaryRows()).length, equals(1));

      await db.deleteDocumentaryById(1);
      expect((await db.getAllDocumentaryRows()).length, equals(0));
    });
  });

  group('DocumentaryRepository Tests', () {
    test('5. Repository cached reading (offline)', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final repository = DocumentaryRepository(database: db);
      final cachedDocs = await repository.getDocumentaries();

      expect(cachedDocs.length, equals(1));
      expect(cachedDocs.first.id, equals(1));
      expect(cachedDocs.first.title, equals(doc.title));
    });

    test('6. Successful API synchronization and lastSyncedAt update', () async {
      final remoteDoc = Documentary.fromJson(sampleJson);
      final mockApiService = MockDocumentaryApiService(docsToReturn: [remoteDoc]);
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await repository.syncDocumentaries();

      final docs = await repository.getDocumentaries();
      final lastSync = await repository.getLastSyncedAt();

      expect(docs.length, equals(1));
      expect(docs.first.id, equals(1));
      expect(lastSync, isNotNull);
      expect(mockApiService.fetchCallCount, equals(1));
    });

    test('7. Failed API synchronization preserves offline cached data', () async {
      final existingDoc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([existingDoc], DateTime.now());

      final mockApiService = MockDocumentaryApiService(
        exceptionToThrow: DocumentaryApiException('Connection refused'),
      );
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      expect(() => repository.syncDocumentaries(), throwsA(isA<DocumentaryApiException>()));

      // Offline cache still present
      final docs = await repository.getDocumentaries();
      expect(docs.length, equals(1));
      expect(docs.first.title, equals(existingDoc.title));
    });

    test('8. Stale documentary removal after sync', () async {
      final doc1 = Documentary.fromJson(sampleJson);
      final doc2 = Documentary.fromJson(Map<String, dynamic>.from(sampleJson)..['id'] = 2);

      await db.saveDocumentaries([doc1, doc2], DateTime.now());
      expect((await db.getAllDocumentaryRows()).length, equals(2));

      // Sync returns only doc1
      final mockApiService = MockDocumentaryApiService(docsToReturn: [doc1]);
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await repository.syncDocumentaries();

      final current = await repository.getDocumentaries();
      expect(current.length, equals(1));
      expect(current.first.id, equals(1));
    });

    test('9. Create documentary via Repository persists to local DB', () async {
      final mockApiService = MockDocumentaryApiService();
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      final created = await repository.createDocumentary({
        'title': 'New Documentary',
        'content': 'Test content',
      });

      expect(created.id, equals(99));
      expect(mockApiService.createCallCount, equals(1));

      // Verify saved in SQLite
      final cached = await repository.getDocumentaries();
      expect(cached.length, equals(1));
      expect(cached.first.id, equals(99));
    });

    test('10. Update documentary via Repository updates local DB', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final mockApiService = MockDocumentaryApiService(
        docToReturnOnUpdate: doc.copyWith(title: "Updated Title"),
      );
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      final updated = await repository.updateDocumentary(1, {'title': 'Updated Title'});
      expect(updated.title, equals("Updated Title"));
      expect(mockApiService.updateCallCount, equals(1));

      final cached = await repository.getDocumentaries();
      expect(cached.first.title, equals("Updated Title"));
    });

    test('11. Delete documentary via Repository removes from local DB', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final mockApiService = MockDocumentaryApiService();
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await repository.deleteDocumentary(1);
      expect(mockApiService.deleteCallCount, equals(1));

      final cached = await repository.getDocumentaries();
      expect(cached.isEmpty, isTrue);
    });
  });

  group('Documentary UI & Widget Tests', () {
    testWidgets('12. DocumentariesScreen displays cached documentaries on initial open without API call', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final mockApiService = MockDocumentaryApiService(docsToReturn: []);
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentariesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text("History of the Salman Dynasty"), findsOneWidget);
      expect(mockApiService.fetchCallCount, equals(0));
    });

    testWidgets('13. DocumentariesScreen displays empty state when no cached data exists', (tester) async {
      final mockApiService = MockDocumentaryApiService(docsToReturn: []);
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentariesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text("No documentaries available"), findsOneWidget);
      expect(find.text("Sync Documentaries"), findsOneWidget);
      expect(mockApiService.fetchCallCount, equals(0));
    });

    testWidgets('14. Manual reload icon triggers API synchronization', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      final mockApiService = MockDocumentaryApiService(docsToReturn: [doc]);
      final repository = DocumentaryRepository(apiService: mockApiService, database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentariesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text("No documentaries available"), findsOneWidget);

      await tester.tap(find.byKey(const Key('documentaries_sync_button')));
      await tester.pump();

      expect(mockApiService.fetchCallCount, equals(1));

      await tester.pumpAndSettle();

      expect(find.text("History of the Salman Dynasty"), findsOneWidget);
      expect(find.text("Documentaries synchronized successfully."), findsOneWidget);
    });

    testWidgets('15. DocumentaryDetailScreen renders details and video chip correctly', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      final repository = DocumentaryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentaryDetailScreen(
            documentary: doc,
            repository: repository,
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text("Documentary Details"), findsOneWidget);
      expect(find.text("History of the Salman Dynasty"), findsAtLeast(1));
      expect(find.text("Watch Video Documentary"), findsOneWidget);
      expect(find.text("In-App Player"), findsOneWidget);
      expect(find.text("Story & Background"), findsOneWidget);
      expect(find.text("Person #42"), findsOneWidget);
      expect(find.text("PUBLISHED"), findsOneWidget);

      // Verify in-app player play button triggers in-app playback
      final playButtonFinder = find.byKey(const Key('in_app_play_button'));
      await tester.ensureVisible(playButtonFinder);
      await tester.pumpAndSettle();
      await tester.tap(playButtonFinder);
      await tester.pump();
      expect(find.byKey(const Key('in_app_video_active')), findsOneWidget);
    });
  });
}
