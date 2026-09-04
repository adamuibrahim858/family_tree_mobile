import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';

import 'event_table.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Events])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? _openConnection());

  static AppDatabase? _instance;

  static AppDatabase get instance {
    _instance ??= AppDatabase();
    return _instance!;
  }

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'salman_family_events');
  }

  // Database operations for Events

  Future<List<EventData>> getAllEventRows() {
    return (select(events)..orderBy([(t) => OrderingTerm(expression: t.startsAt, mode: OrderingMode.asc)])).get();
  }

  Future<DateTime?> getLastSyncedTime() async {
    final query = select(events)..orderBy([(t) => OrderingTerm(expression: t.lastSyncedAt, mode: OrderingMode.desc)]);
    query.limit(1);
    final row = await query.getSingleOrNull();
    return row?.lastSyncedAt;
  }

  Future<void> saveEvents(List<Event> newEvents, DateTime syncTime) async {
    await batch((batch) {
      for (final event in newEvents) {
        batch.insert(
          events,
          EventsCompanion(
            id: Value(event.id),
            title: Value(event.title),
            type: Value(event.type),
            description: Value(event.description),
            startsAt: Value(event.startsAt),
            endsAt: Value(event.endsAt),
            location: Value(event.location),
            status: Value(event.status),
            createdBy: Value(event.createdBy),
            creatorId: Value(event.creator?.id),
            creatorName: Value(event.creator?.name),
            creatorEmail: Value(event.creator?.email),
            attendingCount: Value(event.rsvpSummary?.attending ?? 0),
            maybeCount: Value(event.rsvpSummary?.maybe ?? 0),
            declinedCount: Value(event.rsvpSummary?.declined ?? 0),
            totalRsvp: Value(event.rsvpSummary?.total ?? 0),
            userRsvpStatus: Value(event.userRsvpStatus),
            createdAt: Value(event.createdAt),
            updatedAt: Value(event.updatedAt),
            lastSyncedAt: Value(syncTime),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> removeStaleEvents(List<int> currentApiIds) async {
    if (currentApiIds.isEmpty) {
      await delete(events).go();
    } else {
      await (delete(events)..where((t) => t.id.isNotIn(currentApiIds))).go();
    }
  }

  Future<void> clearAllEvents() async {
    await delete(events).go();
  }
}

Event eventDataToEvent(EventData data) {
  return Event(
    id: data.id,
    title: data.title,
    type: data.type,
    description: data.description,
    startsAt: data.startsAt,
    endsAt: data.endsAt,
    location: data.location,
    status: data.status,
    createdBy: data.createdBy,
    creator: (data.creatorId != null || data.creatorName != null || data.creatorEmail != null)
        ? EventCreator(
            id: data.creatorId ?? 0,
            name: data.creatorName ?? '',
            email: data.creatorEmail ?? '',
          )
        : null,
    rsvpSummary: RsvpSummary(
      attending: data.attendingCount,
      maybe: data.maybeCount,
      declined: data.declinedCount,
      total: data.totalRsvp,
    ),
    userRsvpStatus: data.userRsvpStatus,
    createdAt: data.createdAt,
    updatedAt: data.updatedAt,
  );
}
