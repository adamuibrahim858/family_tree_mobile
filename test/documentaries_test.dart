import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/repositories/documentary_repository.dart';
import 'package:family_tree_mobile/screens/documentaries/documentaries_screen.dart';
import 'package:family_tree_mobile/screens/documentaries/documentary_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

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
    'video_url': 'prototype://salman-dynasty',
    'status': 'published',
    'created_at': '2026-09-01T10:00:00.000000Z',
    'updated_at': '2026-09-02T12:00:00.000000Z',
  };

  group('Documentary Model & Database Unit Tests', () {
    test('1. Documentary JSON parsing and getters', () {
      final doc = Documentary.fromJson(sampleJson);

      expect(doc.id, equals(1));
      expect(doc.personId, equals(42));
      expect(doc.title, equals('History of the Salman Dynasty'));
      expect(doc.content, contains('deep dive'));
      expect(doc.photos.length, equals(2));
      expect(doc.videoUrl, equals('prototype://salman-dynasty'));
      expect(doc.status, equals('published'));
      expect(doc.hasVideo, isTrue);
      expect(doc.effectiveCoverPhoto, equals('assets/images/tree_banner.png'));
    });

    test('2. Documentary without photos or video', () {
      final json = {
        'id': 2,
        'title': 'Short Memoir',
        'photos': [],
      };

      final doc = Documentary.fromJson(json);
      expect(doc.hasVideo, isFalse);
      expect(doc.effectiveCoverPhoto, isNull);
      expect(doc.personId, isNull);
      expect(doc.content, isNull);
    });

    test('3. Database insert, query, and single upsert via Drift SQLite', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final rows = await db.getAllDocumentaryRows();
      expect(rows.length, equals(1));
      expect(rows.first.title, equals('History of the Salman Dynasty'));

      final updated = doc.copyWith(title: 'Updated Dynasty History');
      await db.saveDocumentary(updated, DateTime.now());

      final updatedRows = await db.getAllDocumentaryRows();
      expect(updatedRows.length, equals(1));
      expect(updatedRows.first.title, equals('Updated Dynasty History'));
    });

    test('4. Database delete by ID', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());
      expect((await db.getAllDocumentaryRows()).length, equals(1));

      await db.deleteDocumentaryById(1);
      expect((await db.getAllDocumentaryRows()).length, equals(0));
    });
  });

  group('DocumentaryRepository Local Prototype Tests', () {
    test('5. Repository cached reading', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final repository = DocumentaryRepository(database: db);
      final cachedDocs = await repository.getDocumentaries();

      expect(cachedDocs.length, equals(1));
      expect(cachedDocs.first.title, equals(doc.title));
    });

    test('6. Local prototype seed populates documentaries when empty', () async {
      final repository = DocumentaryRepository(database: db);
      await repository.syncDocumentaries();

      final docs = await repository.getDocumentaries();
      expect(docs.length, equals(PrototypeData.documentaries.length));
      expect(await repository.getLastSyncedAt(), isNotNull);
    });

    test('7. Create documentary via Repository persists to local DB', () async {
      final repository = DocumentaryRepository(database: db);

      final created = await repository.createDocumentary({
        'title': 'New Documentary',
        'content': 'Test content',
      });

      expect(created.id, equals(1));
      final cached = await repository.getDocumentaries();
      expect(cached.length, equals(1));
      expect(cached.first.title, equals('New Documentary'));
    });

    test('8. Update documentary via Repository updates local DB', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final repository = DocumentaryRepository(database: db);
      final updated = await repository.updateDocumentary(1, {'title': 'Updated Title'});
      expect(updated.title, equals('Updated Title'));

      final cached = await repository.getDocumentaries();
      expect(cached.first.title, equals('Updated Title'));
    });

    test('9. Delete documentary via Repository removes from local DB', () async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final repository = DocumentaryRepository(database: db);
      await repository.deleteDocumentary(1);

      final cached = await repository.getDocumentaries();
      expect(cached.isEmpty, isTrue);
    });
  });

  group('Documentary UI & Widget Tests', () {
    testWidgets('10. DocumentariesScreen displays cached documentaries on initial open', (tester) async {
      final doc = Documentary.fromJson(sampleJson);
      await db.saveDocumentaries([doc], DateTime.now());

      final repository = DocumentaryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentariesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('History of the Salman Dynasty'), findsOneWidget);
    });

    testWidgets('11. Manual refresh loads prototype documentaries when empty', (tester) async {
      final repository = DocumentaryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: DocumentariesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('No documentaries available'), findsOneWidget);

      await tester.tap(find.byKey(const Key('documentaries_sync_button')));
      await tester.pumpAndSettle();

      expect(find.text('Restoring the Okesuna Homestead'), findsOneWidget);
      expect(find.text('Documentaries refreshed locally.'), findsOneWidget);
    });

    testWidgets('12. DocumentaryDetailScreen renders details and prototype player correctly', (tester) async {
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

      expect(find.text('Documentary Details'), findsOneWidget);
      expect(find.text('History of the Salman Dynasty'), findsAtLeast(1));
      expect(find.text('Watch Video Documentary'), findsOneWidget);
      expect(find.text('Prototype Player'), findsOneWidget);
      expect(find.text('Story & Background'), findsOneWidget);
      expect(find.text('Person #42'), findsOneWidget);
      expect(find.text('PUBLISHED'), findsOneWidget);

      final playButtonFinder = find.byKey(const Key('in_app_play_button'));
      await tester.ensureVisible(playButtonFinder);
      await tester.pumpAndSettle();
      await tester.tap(playButtonFinder);
      await tester.pump();
      expect(find.byKey(const Key('in_app_video_active')), findsOneWidget);
    });
  });
}
