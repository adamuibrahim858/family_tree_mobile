import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/galleries/repositories/gallery_repository.dart';
import 'package:family_tree_mobile/screens/galleries/galleries_screen.dart';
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
      expect(gallery.description, equals('Photos from Law School Graduation'));
      expect(gallery.photos.length, equals(2));
      expect(gallery.coverPhoto, equals('assets/images/tree_banner.png'));
      expect(gallery.effectiveCoverPhoto, equals('assets/images/tree_banner.png'));
      expect(gallery.createdAt, equals(DateTime.parse('2026-09-04T12:00:00.000000Z')));
    });

    test('2. Gallery fallback effectiveCoverPhoto to first photo when cover is null', () {
      final jsonWithoutCover = {
        'id': 2,
        'person_id': 5,
        'title': 'Family Reunion',
        'photos': ['assets/images/tree_logo.png'],
      };

      final gallery = Gallery.fromJson(jsonWithoutCover);
      expect(gallery.coverPhoto, isNull);
      expect(gallery.effectiveCoverPhoto, equals('assets/images/tree_logo.png'));
    });

    test('3. Gallery database insertion and retrieval via Drift SQLite', () async {
      final gallery = Gallery.fromJson(sampleJson);
      await db.saveGalleries([gallery], DateTime.now());

      final rows = await db.getAllGalleryRows();
      expect(rows.length, equals(1));
      expect(rows.first.id, equals(1));
      expect(rows.first.title, equals('Graduation & Career Album'));
      expect(rows.first.photos.length, equals(2));
    });

    test('4. Local prototype seed populates galleries when empty', () async {
      final repository = GalleryRepository(database: db);
      await repository.syncGalleries();

      final cachedGalleries = await repository.getGalleries();
      expect(cachedGalleries.length, equals(PrototypeData.galleries.length));
      expect(await repository.getLastSyncedAt(), isNotNull);
    });
  });

  group('GalleriesScreen Widget Tests', () {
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
    };

    testWidgets('1. Displays cached galleries on initial open', (tester) async {
      final gallery = Gallery.fromJson(sampleJson);
      await db.saveGalleries([gallery], DateTime.now());

      final repository = GalleryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: GalleriesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Graduation & Career Album'), findsOneWidget);
      expect(find.text('Photos from Law School Graduation'), findsOneWidget);
    });

    testWidgets('2. Manual refresh loads prototype galleries when empty', (tester) async {
      final repository = GalleryRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: GalleriesScreen(repository: repository),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('No galleries available'), findsOneWidget);

      await tester.tap(find.byKey(const Key('galleries_sync_button')));
      await tester.pumpAndSettle();

      expect(find.text('Graduations & Career Milestones'), findsOneWidget);
      expect(find.text('Galleries refreshed locally.'), findsOneWidget);
    });
  });
}
