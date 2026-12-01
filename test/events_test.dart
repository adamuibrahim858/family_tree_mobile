import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/events/repositories/event_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Events Module Tests', () {
    final sampleJson = {
      'id': 1,
      'title': 'Adeyemi Family Annual Reunion 2026',
      'type': 'reunion',
      'description': 'Multi-generational family gathering and cultural celebration.',
      'starts_at': '2026-12-25T10:00:00.000000Z',
      'ends_at': '2026-12-26T18:00:00.000000Z',
      'location': 'Heritage Convention Center, Ibadan',
      'status': 'scheduled',
      'created_by': 1,
      'creator': {
        'id': 1,
        'name': 'Dr. Babatunde Adeleke',
        'email': 'babatunde@familyheritage.com',
      },
      'rsvp_summary': {
        'attending': 12,
        'maybe': 4,
        'declined': 1,
        'total': 17,
      },
      'user_rsvp_status': 'attending',
      'participants': [],
      'created_at': '2026-09-04T12:00:00.000000Z',
      'updated_at': '2026-09-04T12:00:00.000000Z',
    };

    test('1. Event JSON parsing', () {
      final event = Event.fromJson(sampleJson);

      expect(event.id, equals(1));
      expect(event.title, equals('Adeyemi Family Annual Reunion 2026'));
      expect(event.type, equals('reunion'));
      expect(
        event.description,
        equals('Multi-generational family gathering and cultural celebration.'),
      );
      expect(event.startsAt, equals(DateTime.parse('2026-12-25T10:00:00.000000Z')));
      expect(event.endsAt, equals(DateTime.parse('2026-12-26T18:00:00.000000Z')));
      expect(event.location, equals('Heritage Convention Center, Ibadan'));
      expect(event.status, equals('scheduled'));
      expect(event.createdBy, equals(1));
      expect(event.creator?.name, equals('Dr. Babatunde Adeleke'));
      expect(event.rsvpSummary?.attending, equals(12));
      expect(event.rsvpSummary?.total, equals(17));
      expect(event.userRsvpStatus, equals('attending'));
    });

    test('2. Event database insertion', () async {
      final event = Event.fromJson(sampleJson);
      await db.saveEvents([event], DateTime.now());

      final rows = await db.getAllEventRows();
      expect(rows.length, equals(1));
      expect(rows.first.id, equals(1));
      expect(rows.first.title, equals('Adeyemi Family Annual Reunion 2026'));
    });

    test('3. Event database retrieval via repository', () async {
      final event = Event.fromJson(sampleJson);
      await db.saveEvents([event], DateTime.now());

      final repository = EventRepository(database: db);
      final cachedEvents = await repository.getCachedEvents();

      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.id, equals(1));
      expect(cachedEvents.first.title, equals(event.title));
      expect(cachedEvents.first.creator?.name, equals('Dr. Babatunde Adeleke'));
    });

    test('4. Local prototype seed populates events when empty', () async {
      final repository = EventRepository(database: db);
      expect((await repository.getEvents()).isEmpty, isTrue);

      await repository.syncEvents();

      final seededEvents = await repository.getEvents();
      expect(seededEvents.length, equals(PrototypeData.events.length));
      expect(await repository.getLastSyncedAt(), isNotNull);
    });
  });
}
