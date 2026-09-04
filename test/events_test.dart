import 'package:drift/native.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/events/repositories/event_repository.dart';
import 'package:family_tree_mobile/features/events/services/event_api_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

class MockEventApiService extends EventApiService {
  List<Event>? eventsToReturn;
  Exception? exceptionToThrow;
  int fetchCallCount = 0;

  MockEventApiService({this.eventsToReturn, this.exceptionToThrow});

  @override
  Future<List<Event>> fetchEvents({
    int page = 1,
    int perPage = 100,
    String sortField = 'starts_at',
    String sortDirection = 'asc',
    String? search,
    String? type,
    String? status,
  }) async {
    fetchCallCount++;
    if (exceptionToThrow != null) {
      throw exceptionToThrow!;
    }
    return eventsToReturn ?? [];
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

  group('Events Module Tests', () {
    final sampleJson = {
      "id": 1,
      "title": "Adeyemi Family Annual Reunion 2026",
      "type": "reunion",
      "description": "Multi-generational family gathering and cultural celebration.",
      "starts_at": "2026-12-25T10:00:00.000000Z",
      "ends_at": "2026-12-26T18:00:00.000000Z",
      "location": "Heritage Convention Center, Ibadan",
      "status": "scheduled",
      "created_by": 1,
      "creator": {
        "id": 1,
        "name": "Dr. Babatunde Adeleke",
        "email": "babatunde@familyheritage.com"
      },
      "rsvp_summary": {
        "attending": 12,
        "maybe": 4,
        "declined": 1,
        "total": 17
      },
      "user_rsvp_status": "attending",
      "participants": [],
      "created_at": "2026-09-04T12:00:00.000000Z",
      "updated_at": "2026-09-04T12:00:00.000000Z"
    };

    test('1. Event JSON parsing', () {
      final event = Event.fromJson(sampleJson);

      expect(event.id, equals(1));
      expect(event.title, equals("Adeyemi Family Annual Reunion 2026"));
      expect(event.type, equals("reunion"));
      expect(event.description, equals("Multi-generational family gathering and cultural celebration."));
      expect(event.startsAt, equals(DateTime.parse("2026-12-25T10:00:00.000000Z")));
      expect(event.endsAt, equals(DateTime.parse("2026-12-26T18:00:00.000000Z")));
      expect(event.location, equals("Heritage Convention Center, Ibadan"));
      expect(event.status, equals("scheduled"));
      expect(event.createdBy, equals(1));
      expect(event.creator?.name, equals("Dr. Babatunde Adeleke"));
      expect(event.rsvpSummary?.attending, equals(12));
      expect(event.rsvpSummary?.total, equals(17));
      expect(event.userRsvpStatus, equals("attending"));
    });

    test('2. Event database insertion', () async {
      final event = Event.fromJson(sampleJson);
      final syncTime = DateTime.now();

      await db.saveEvents([event], syncTime);

      final rows = await db.getAllEventRows();
      expect(rows.length, equals(1));
      expect(rows.first.id, equals(1));
      expect(rows.first.title, equals("Adeyemi Family Annual Reunion 2026"));
    });

    test('3. Event database retrieval', () async {
      final event = Event.fromJson(sampleJson);
      final syncTime = DateTime.now();

      await db.saveEvents([event], syncTime);

      final repository = EventRepository(database: db);
      final cachedEvents = await repository.getCachedEvents();

      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.id, equals(1));
      expect(cachedEvents.first.title, equals(event.title));
      expect(cachedEvents.first.creator?.name, equals("Dr. Babatunde Adeleke"));
    });

    test('4. Successful API synchronization', () async {
      final remoteEvent = Event.fromJson(sampleJson);
      final mockApiService = MockEventApiService(eventsToReturn: [remoteEvent]);
      final repository = EventRepository(apiService: mockApiService, database: db);

      await repository.syncEvents();

      final cachedEvents = await repository.getEvents();
      final lastSynced = await repository.getLastSyncedAt();

      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.id, equals(1));
      expect(lastSynced, isNotNull);
      expect(mockApiService.fetchCallCount, equals(1));
    });

    test('5. Failed API synchronization & 6. Cached events remaining available offline', () async {
      final existingEvent = Event.fromJson(sampleJson);
      await db.saveEvents([existingEvent], DateTime.now());

      final mockApiService = MockEventApiService(
        exceptionToThrow: EventApiException('No internet connection or server unavailable.'),
      );
      final repository = EventRepository(apiService: mockApiService, database: db);

      // Verify sync fails with exception
      expect(() => repository.syncEvents(), throwsA(isA<EventApiException>()));

      // Verify existing cached event is still preserved in SQLite offline
      final cachedEvents = await repository.getEvents();
      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.id, equals(1));
    });

    test('7. Stale event removal after successful synchronization', () async {
      // Pre-populate DB with two events: ID 1 and ID 2
      final event1 = Event.fromJson(sampleJson);
      final event2Json = Map<String, dynamic>.from(sampleJson)..['id'] = 2..['title'] = 'Old Stale Event';
      final event2 = Event.fromJson(event2Json);

      await db.saveEvents([event1, event2], DateTime.now());

      // Verify 2 items exist in local DB
      final initialItems = await db.getAllEventRows();
      expect(initialItems.length, equals(2));

      // API sync now returns ONLY Event ID 1
      final mockApiService = MockEventApiService(eventsToReturn: [event1]);
      final repository = EventRepository(apiService: mockApiService, database: db);

      await repository.syncEvents();

      // Verify Event ID 2 was removed as stale, and only Event ID 1 remains
      final updatedEvents = await repository.getEvents();
      expect(updatedEvents.length, equals(1));
      expect(updatedEvents.first.id, equals(1));
    });
  });
}
