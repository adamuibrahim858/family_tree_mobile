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
  int rsvpCallCount = 0;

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
    String? token,
  }) async {
    fetchCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return eventsToReturn ?? [];
  }

  @override
  Future<void> rsvpEvent({
    required int eventId,
    required String status,
    required String token,
  }) async {
    rsvpCallCount++;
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
      expect(event.location, equals('Heritage Convention Center, Ibadan'));
      expect(event.status, equals('scheduled'));
      expect(event.creator?.name, equals('Dr. Babatunde Adeleke'));
      expect(event.rsvpSummary?.attending, equals(12));
      expect(event.userRsvpStatus, equals('attending'));
    });

    test('2. Event database insertion & retrieval', () async {
      final event = Event.fromJson(sampleJson);
      await db.saveEvents([event], DateTime.now());

      final repository = EventRepository(database: db);
      final cachedEvents = await repository.getCachedEvents();
      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.title, equals(event.title));
    });

    test('3. Successful API synchronization and stale removal', () async {
      final event1 = Event.fromJson(sampleJson);
      final event2 = Event.fromJson(Map<String, dynamic>.from(sampleJson)..['id'] = 2);
      await db.saveEvents([event1, event2], DateTime.now());

      final mockApi = MockEventApiService(eventsToReturn: [event1]);
      final repository = EventRepository(apiService: mockApi, database: db);

      await repository.syncEvents();

      final cachedEvents = await repository.getEvents();
      expect(cachedEvents.length, equals(1));
      expect(cachedEvents.first.id, equals(1));
      expect(mockApi.fetchCallCount, equals(1));
    });

    test('4. Failed API synchronization preserves offline cache', () async {
      final existing = Event.fromJson(sampleJson);
      await db.saveEvents([existing], DateTime.now());

      final mockApi = MockEventApiService(
        exceptionToThrow: EventApiException('No internet connection or server unavailable.'),
      );
      final repository = EventRepository(apiService: mockApi, database: db);

      await expectLater(
        repository.syncEvents(),
        throwsA(isA<EventApiException>()),
      );

      final cached = await repository.getEvents();
      expect(cached.length, equals(1));
    });

    test('5. RSVP updates API when authenticated and updates local SQLite counts', () async {
      final event = Event.fromJson(sampleJson);
      await db.saveEvents([event], DateTime.now());
      await db.setLocalProfile(1, token: 'sanctum_token');

      final mockApi = MockEventApiService();
      final repository = EventRepository(apiService: mockApi, database: db);

      final updated = await repository.rsvpEvent(1, 'maybe');
      expect(mockApi.rsvpCallCount, equals(1));
      expect(updated.userRsvpStatus, equals('maybe'));
      expect(updated.rsvpSummary?.attending, equals(11));
      expect(updated.rsvpSummary?.maybe, equals(5));
    });
  });
}
