import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/core/security/secure_token_storage.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/events/services/event_api_service.dart';

class EventRepository {
  final EventApiService _apiService;
  final AppDatabase _db;
  final SecureTokenStorage _tokenStorage;

  EventRepository({
    EventApiService? apiService,
    AppDatabase? database,
    SecureTokenStorage? tokenStorage,
  })  : _apiService = apiService ?? EventApiService(),
        _db = database ?? AppDatabase.instance,
        _tokenStorage = tokenStorage ?? SecureTokenStorage.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  Future<String?> _readToken() async {
    final secure = await _tokenStorage.readToken();
    if (secure != null && secure.isNotEmpty) return secure;
    return (await _db.getLocalProfileRow())?.token;
  }

  Future<List<Event>> getCachedEvents() async {
    await _prepare();
    final rows = await _db.getAllEventRows();
    return rows.map((row) => eventDataToEvent(row)).toList();
  }

  Future<List<Event>> getEvents() => getCachedEvents();

  Future<void> syncEvents() async {
    await _prepare();
    final token = await _readToken();
    const perPage = 100;
    final allRemote = <Event>[];

    for (var page = 1; page <= 50; page++) {
      final batch = await _apiService.fetchEvents(
        page: page,
        perPage: perPage,
        sortField: 'starts_at',
        sortDirection: 'asc',
        token: token,
      );
      allRemote.addAll(batch);
      if (batch.length < perPage) break;
    }

    final now = DateTime.now();
    await _db.saveEvents(allRemote, now);
    await _db.removeStaleEvents(allRemote.map((e) => e.id).toList());
  }

  Future<Event> rsvpEvent(
    int eventId,
    String status, {
    String? token,
  }) async {
    await _prepare();
    final effectiveToken = token ?? await _readToken();
    if (effectiveToken != null && effectiveToken.trim().isNotEmpty) {
      await _apiService.rsvpEvent(
        eventId: eventId,
        status: status,
        token: effectiveToken,
      );
    }

    final events = await getCachedEvents();
    final current = events.firstWhere((e) => e.id == eventId);
    final oldStatus = current.userRsvpStatus;
    final oldSummary = current.rsvpSummary ??
        const RsvpSummary(attending: 0, maybe: 0, declined: 0, total: 0);

    int attending = oldSummary.attending;
    int maybe = oldSummary.maybe;
    int declined = oldSummary.declined;

    if (oldStatus == 'attending' && attending > 0) attending--;
    if (oldStatus == 'maybe' && maybe > 0) maybe--;
    if (oldStatus == 'declined' && declined > 0) declined--;

    if (status == 'attending') attending++;
    if (status == 'maybe') maybe++;
    if (status == 'declined') declined++;

    final updated = Event(
      id: current.id,
      title: current.title,
      type: current.type,
      description: current.description,
      startsAt: current.startsAt,
      endsAt: current.endsAt,
      location: current.location,
      status: current.status,
      createdBy: current.createdBy,
      creator: current.creator,
      rsvpSummary: RsvpSummary(
        attending: attending,
        maybe: maybe,
        declined: declined,
        total: attending + maybe + declined,
      ),
      userRsvpStatus: status,
      participants: current.participants,
      createdAt: current.createdAt,
      updatedAt: DateTime.now(),
    );

    await _db.saveEvents([updated], DateTime.now());
    return updated;
  }

  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTime();
  }
}
