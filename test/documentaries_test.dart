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
  Exception? exceptionToThrow;
  int fetchCallCount = 0;
  int createCallCount = 0;
  int updateCallCount = 0;
  int deleteCallCount = 0;

  MockDocumentaryApiService({this.docsToReturn, this.exceptionToThrow});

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
    return Documentary.fromJson({...data, 'id': 99});
  }

  @override
  Future<Documentary> updateDocumentary(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    updateCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return Documentary.fromJson({...data, 'id': id});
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
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://127.0.0.1:8000/api');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  final sampleJson = {
    'id': 1,
    'person_id': 42,
    'title': 'History of the Salman Dynasty',
    'content': 'A deep dive into five generations of family leadership and heritage.',
    'photos': [
      'assets/images/tree_banner.png',
      'assets/images/tree_logo.png',
    ],
    'video_url': 'https://www.youtube.com/watch?v=sample123',
    'document': 'https://example.com/salman-dynasty.pdf',
    'published_date': '2026-09-01',
    'status': 'published',
    'created_at': '2026-09-01T10:00:00.000000Z',
    'updated_at': '2026-09-02T12:00:00.000000Z',
  };

  group('Documentary Model & Database Unit Tests', () {
    test('1. Documentary JSON parsing including document and published_date', () {
      final doc = Documentary.fromJson(sampleJson);

      expect(doc.id, equals(1));
      expect(doc.personId, equals(42));
      expect(doc.title, equals('History of the Salman Dynasty'));
      expect(doc.document, equals('https://example.com/salman-dynasty.pdf'));
      expect(doc.publishedDate, equals('2026-09-01'));
      expect(doc.hasVideo, isTrue);

      final body = doc.toRequestBody();
      expect(body['person_id'], equals(42));
      expect(body['document'], equals('https://example.com/salman-dynasty.pdf'));
      expect(body['published_date'], equals('2026-09-01'));
    });

    test('2. Database insert, query, and single upsert via Drift SQLite', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final rows = await db.getAllDocumentaryRows();
      expect(rows.length, equals(1));
      expect(rows.first.document, equals('https://example.com/salman-dynasty.pdf'));
      expect(rows.first.publishedDate, equals('2026-09-01'));

      await db.saveDocumentary(doc.copyWith(title: 'Updated Dynasty'), DateTime.now());
      final updatedRows = await db.getAllDocumentaryRows();
      expect(updatedRows.length, equals(1));
      expect(updatedRows.first.title, equals('Updated Dynasty'));
    });
  });

  group('DocumentaryRepository Tests', () {
    test('3. Successful API sync and stale removal', () async {
      final doc1 = Documentary.fromJson(sampleJson);
      final doc2 = Documentary.fromJson(Map<String, dynamic>.from(sampleJson)..['id'] = 2);
      await db.saveDocumentaries([doc1, doc2], DateTime.now());

      final mockApi = MockDocumentaryApiService(docsToReturn: [doc1]);
      final repository = DocumentaryRepository(apiService: mockApi, database: db);

      await repository.syncDocumentaries();
      final current = await repository.getDocumentaries();
      expect(current.length, equals(1));
      expect(current.first.id, equals(1));
    });

    test('4. Create, update, and delete persist via API and local DB', () async {
      final mockApi = MockDocumentaryApiService();
      final repository = DocumentaryRepository(apiService: mockApi, database: db);

      final created = await repository.createDocumentary({
        'person_id': 42,
        'title': 'New Documentary',
        'content': 'Test content',
        'status': 'published',
      });
      expect(created.id, equals(99));
      expect(mockApi.createCallCount, equals(1));

      final updated = await repository.updateDocumentary(99, {
        'title': 'Edited Documentary',
        'content': 'Updated content',
      });
      expect(updated.title, equals('Edited Documentary'));
      expect(mockApi.updateCallCount, equals(1));

      await repository.deleteDocumentary(99);
      expect(mockApi.deleteCallCount, equals(1));
      expect((await repository.getDocumentaries()).isEmpty, isTrue);
    });
  });

  group('Documentary UI & Widget Tests', () {
    testWidgets('5. Manual reload triggers API synchronization', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      final mockApi = MockDocumentaryApiService(docsToReturn: [doc]);
      final repository = DocumentaryRepository(apiService: mockApi, database: db);

      await tester.pumpWidget(
        MaterialApp(home: DocumentariesScreen(repository: repository)),
      );
      await tester.pumpAndSettle();
      expect(find.text('No documentaries available'), findsOneWidget);

      await tester.tap(find.byKey(const Key('documentaries_sync_button')));
      await tester.pump();
      expect(mockApi.fetchCallCount, equals(1));

      await tester.pumpAndSettle();
      expect(find.text('History of the Salman Dynasty'), findsOneWidget);
      expect(find.text('Documentaries synchronized successfully.'), findsOneWidget);
    });

    testWidgets('6. DocumentaryDetailScreen renders details and in-app player', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      final repository = DocumentaryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentaryDetailScreen(documentary: doc, repository: repository),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Documentary Details'), findsOneWidget);
      expect(find.text('Open Attached Document'), findsOneWidget);
      expect(find.text('2026-09-01'), findsOneWidget);

      final playButtonFinder = find.byKey(const Key('in_app_play_button'));
      await tester.ensureVisible(playButtonFinder);
      await tester.pumpAndSettle();
      await tester.tap(playButtonFinder);
      await tester.pump();
      expect(find.byKey(const Key('in_app_video_active')), findsOneWidget);
    });
  });
}
