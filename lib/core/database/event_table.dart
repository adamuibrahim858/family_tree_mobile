import 'package:drift/drift.dart';

@DataClassName('EventData')
class Events extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get type => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get startsAt => dateTime()();
  DateTimeColumn get endsAt => dateTime().nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get status => text()();
  IntColumn get createdBy => integer().nullable()();
  IntColumn get creatorId => integer().nullable()();
  TextColumn get creatorName => text().nullable()();
  TextColumn get creatorEmail => text().nullable()();
  IntColumn get attendingCount => integer().withDefault(const Constant(0))();
  IntColumn get maybeCount => integer().withDefault(const Constant(0))();
  IntColumn get declinedCount => integer().withDefault(const Constant(0))();
  IntColumn get totalRsvp => integer().withDefault(const Constant(0))();
  TextColumn get userRsvpStatus => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
